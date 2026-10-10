#!/usr/bin/env python3
"""Mechanical Data executor, operation Log writer and Round snapshot owner."""

from __future__ import annotations

import argparse
import json
import shutil
import tempfile
from pathlib import Path
from typing import Any, Dict, List, Mapping, MutableMapping, Optional, Sequence, Tuple

from ..common import (
    BenchmarkError,
    DIFFICULTIES,
    canonical_json,
    clone_json,
    hash_directory,
    load_case_manifest,
    nested_get,
    nested_set,
    read_json,
    read_text,
    require,
    require_exact_keys,
    require_list,
    require_mapping,
    safe_case_path,
    sha256_json,
    write_json,
    write_text,
)
from .data import (
    index_records,
    is_value_type,
    merge_data_fragment,
    record_path,
    validate_agent_construct_record,
    validate_data,
    validate_field_specs,
    validate_round_preset,
)
from ..world.presentation import freeze_presentation


CONSTRUCT_PERMISSIONS = {
    "easy": set(),
    "hard": {"logic"},
    "extreme": {"item_type", "item", "logic"},
}


def _state_path(run_root: Path) -> Path:
    return run_root / "run_state.json"


def load_run_state(run_root: Path) -> Dict[str, Any]:
    return dict(require_mapping(read_json(_state_path(run_root)), "run state"))


def _save_state(run_root: Path, state: Mapping[str, Any]) -> None:
    write_json(_state_path(run_root), state)


def _world_root(run_root: Path) -> Path:
    return run_root / "Data"


def _copy_world(source: Path, destination: Path) -> None:
    for domain in ("Graph", "Item", "Logic"):
        shutil.copytree(str(source / domain), str(destination / domain))


def _replace_world(run_root: Path, staged: Path) -> None:
    live = _world_root(run_root)
    for domain in ("Graph", "Item", "Logic"):
        target = live / domain
        backup = live / (".%s.previous" % domain)
        if backup.exists():
            shutil.rmtree(str(backup))
        target.rename(backup)
        (staged / domain).rename(target)
        shutil.rmtree(str(backup))


def _operation_path(run_root: Path, sequence: int) -> Path:
    return _world_root(run_root) / "Log" / "operations" / ("%09d.json" % sequence)


def _append_operation(
    run_root: Path,
    state: Mapping[str, Any],
    sequence: int,
    request: Mapping[str, Any],
    step_before: int,
    step_after: int,
    result: Mapping[str, Any],
) -> None:
    write_json(_operation_path(run_root, sequence), {
        "kind": "log",
        "type": "operation_record",
        "operation_sequence": sequence,
        "round_id": request.get("round_id"),
        "step_before": step_before,
        "step_after": step_after,
        "operation_type": request["operation_type"],
        "request": clone_json(request),
        "result": clone_json(result),
    })


def _response(request: Mapping[str, Any], status: str, sequence: int, before: int, after: int, result: Optional[Mapping[str, Any]]) -> Dict[str, Any]:
    return {
        "request_id": request["request_id"],
        "status": status,
        "operation_sequence": sequence,
        "step_before": before,
        "step_after": after,
        "result": clone_json(result),
    }


def _stage_world(run_root: Path) -> Tuple[tempfile.TemporaryDirectory, Path]:
    temporary = tempfile.TemporaryDirectory(prefix="worldagent-transaction-", dir=str(run_root))
    staged = Path(temporary.name) / "Data"
    staged.mkdir()
    _copy_world(_world_root(run_root), staged)
    return temporary, staged


def initialize_run(
    case_root: Path,
    run_root: Path,
    difficulty: str,
    run_id: Optional[str] = None,
    interaction_budget: Optional[int] = None,
) -> Dict[str, Any]:
    """Create a fresh Run: copy Initial data and open Round one.

    interaction_budget defaults to the audit budget declared in the case
    manifest (case.json); an explicit value overrides it (the agent section of
    benchmark/common/config/api_request.json allows tuning the Runner
    interaction cap per machine).
    """
    case_root = case_root.resolve()
    run_root = run_root.resolve()
    require(difficulty in DIFFICULTIES, "unknown difficulty")
    if run_root.exists():
        require(run_root.is_dir() and not any(run_root.iterdir()), "run directory must not exist or must be empty")
    else:
        run_root.mkdir(parents=True)
    manifest = load_case_manifest(case_root)
    freeze_presentation(case_root, run_root, manifest)
    initial_source = safe_case_path(case_root, manifest["initials"][difficulty], "initial")
    validate_data(initial_source)
    initial_copy = run_root / "Initial"
    shutil.copytree(str(initial_source), str(initial_copy))
    data_root = _world_root(run_root)
    data_root.mkdir()
    _copy_world(initial_copy, data_root)
    (data_root / "Log" / "operations").mkdir(parents=True)
    (data_root / "Log" / "snapshots").mkdir(parents=True)
    (run_root / "Inputs").mkdir()
    (run_root / "Snapshots").mkdir()
    (run_root / "Interactions").mkdir()
    actual_run_id = run_id or run_root.name
    initial_ref = manifest["initials"][difficulty]
    initial_hash = hash_directory(initial_copy)
    write_json(data_root / "Log" / "meta.json", {
        "kind": "log", "type": "log_meta", "case_id": manifest["id"], "run_id": actual_run_id,
        "difficulty": difficulty, "initial": {"ref": initial_ref, "hash": initial_hash},
    })
    state: Dict[str, Any] = {
        "case_root": str(case_root), "case_id": manifest["id"], "run_id": actual_run_id,
        "difficulty": difficulty, "initial_ref": initial_ref, "initial_hash": initial_hash,
        "round_index": -1, "round_id": None, "round_open": False, "completed_rounds": [],
        "cumulative_input_refs": [], "step": 0, "operation_sequence": 0,
        "interaction_count": 0,
        "interaction_budget": (
            interaction_budget
            if interaction_budget is not None
            else manifest["interaction_budget"]
        ),
        "request_cache": {}, "run_complete": False,
    }
    _save_state(run_root, state)
    initialize_next_round(run_root)
    return load_run_state(run_root)


def initialize_next_round(run_root: Path) -> Dict[str, Any]:
    run_root = run_root.resolve()
    state = load_run_state(run_root)
    require(not state["round_open"], "current Round is still open")
    require(not state["run_complete"], "Run is complete")
    manifest = load_case_manifest(Path(state["case_root"]))
    next_index = state["round_index"] + 1
    require(next_index < len(manifest["rounds"]), "no remaining Round")
    round_value = manifest["rounds"][next_index]
    case_root = Path(state["case_root"])
    input_path = safe_case_path(case_root, round_value["input"], "Input")
    graph_path = safe_case_path(case_root, round_value["graph"], "Graph preset")
    preset_path = safe_case_path(case_root, round_value["presets"][state["difficulty"]], "difficulty preset")
    validate_round_preset(preset_path, state["difficulty"])
    temporary, staged = _stage_world(run_root)
    try:
        changes = merge_data_fragment(staged, graph_path)
        changes.extend(merge_data_fragment(staged, preset_path))
        validate_data(staged)
        _replace_world(run_root, staged)
    finally:
        temporary.cleanup()
    input_ref = round_value["input"]
    input_text = read_text(input_path)
    write_text(run_root / "Inputs" / (round_value["id"] + ".md"), input_text)
    sequence = state["operation_sequence"] + 1
    request = {
        "request_id": "runner_initialize_%s" % round_value["id"],
        "round_id": round_value["id"],
        "operation_type": "round_initialize",
        "payload": {
            "input": {"ref": input_ref, "summary": input_text.strip()[:240]},
            "graph": {"ref": round_value["graph"]},
            "preset": {"ref": round_value["presets"][state["difficulty"]]},
        },
    }
    log_result = {"status": "accepted", "changes": changes}
    _append_operation(run_root, state, sequence, request, state["step"], state["step"], log_result)
    state.update({
        "round_index": next_index, "round_id": round_value["id"], "round_open": True,
        "operation_sequence": sequence, "interaction_count": 0,
    })
    state["cumulative_input_refs"].append(input_ref)
    _save_state(run_root, state)
    return _response(request, "accepted", sequence, state["step"], state["step"], {"changes": changes})


def register_interaction(run_root: Path) -> int:
    state = load_run_state(run_root)
    require(state["round_open"], "Round is not open")
    state["interaction_count"] += 1
    _save_state(run_root, state)
    return state["interaction_count"]


def _construct(run_root: Path, state: Mapping[str, Any], payload: Any) -> Dict[str, Any]:
    value = require_mapping(payload, "construct payload")
    require_exact_keys(value, ("action", "target_kind", "target_id", "data"), "construct payload")
    require(value["action"] in ("create", "update", "delete"), "invalid construct action")
    target_kind = value["target_kind"]
    require(target_kind in CONSTRUCT_PERMISSIONS[state["difficulty"]], "construct target is not permitted")
    target_id = value["target_id"]
    require(isinstance(target_id, str) and bool(target_id), "construct target_id is invalid")
    data = value["data"]
    if value["action"] == "delete":
        require(data is None, "delete data must be null")
    else:
        data = dict(require_mapping(data, "construct data"))
        require(data.get("id") == target_id, "construct data id mismatch")
    temporary, staged = _stage_world(run_root)
    try:
        records = index_records(staged)
        existing = records.get((target_kind, target_id))
        if value["action"] == "create":
            require(existing is None, "constructed record already exists")
            validate_agent_construct_record(target_kind, data)
            path = record_path(staged, target_kind, target_id, data)
            before = None
            write_json(path, data)
        elif value["action"] == "update":
            require(existing is not None, "constructed record does not exist")
            validate_agent_construct_record(target_kind, data, existing.data)
            path = existing.path
            before = clone_json(existing.data)
            require(target_kind != "item" or data.get("item_type_id") == before.get("item_type_id"), "Item Type cannot change")
            if target_kind == "item":
                require(data.get("state") == before.get("state") and data.get("holder") == before.get("holder"), "Item state and holder can only be changed by Logic")
            write_json(path, data)
        else:
            require(existing is not None, "constructed record does not exist")
            path = existing.path
            before = clone_json(existing.data)
            path.unlink()
            if target_kind == "item_type" and path.parent.exists() and not any(path.parent.iterdir()):
                path.parent.rmdir()
            data = None
        validate_data(staged)
        _replace_world(run_root, staged)
    finally:
        temporary.cleanup()
    return {"changes": [{
        "target_kind": target_kind, "target_id": target_id, "path": "$record",
        "before": before, "after": clone_json(data),
    }]}


def _substitute(value: Any, inputs: Mapping[str, Any]) -> Any:
    if isinstance(value, str) and value.startswith("$") and value[1:] in inputs:
        return clone_json(inputs[value[1:]])
    if isinstance(value, list):
        return [_substitute(item, inputs) for item in value]
    if isinstance(value, dict):
        return {key: _substitute(item, inputs) for key, item in value.items()}
    return clone_json(value)


def _validate_trigger_inputs(specs: Mapping[str, Any], values: Any, records: Mapping[Tuple[str, str], Any]) -> Dict[str, Any]:
    inputs = dict(require_mapping(values, "trigger inputs"))
    require(set(inputs) == set(specs), "trigger inputs do not match Logic")
    for name, raw_spec in specs.items():
        spec = require_mapping(raw_spec, "trigger input spec")
        value = inputs[name]
        require((value is None and spec["nullable"]) or is_value_type(value, spec["value_type"]), "trigger input has invalid type")
        if value is None:
            continue
        base = spec["value_type"].replace("_list", "")
        expected = {
            "item_ref": "item", "first_level_graph_ref": "first_level_graph",
            "second_level_graph_ref": "second_level_graph", "connection_ref": "connection",
        }.get(base)
        if expected:
            values_to_check = value if spec["value_type"].endswith("_list") else [value]
            require(all((expected, item) in records for item in values_to_check), "trigger input reference does not exist")
    return inputs


def _commit_step(run_root: Path, payload: Any, apply_writes: bool = True) -> Dict[str, Any]:
    value = require_mapping(payload, "commit_step payload")
    require_exact_keys(value, ("triggers",), "commit_step payload")
    triggers = require_list(value["triggers"], "triggers")
    require(bool(triggers), "commit_step requires at least one trigger")
    temporary, staged = _stage_world(run_root)
    expanded: List[Dict[str, Any]] = []
    try:
        records = validate_data(staged)
        writes = set()
        documents: Dict[Path, Dict[str, Any]] = {}
        for raw_trigger in triggers:
            trigger = require_mapping(raw_trigger, "trigger")
            require_exact_keys(trigger, ("logic_id", "inputs"), "trigger")
            logic_id = trigger["logic_id"]
            require(("logic", logic_id) in records, "Logic does not exist")
            logic = records[("logic", logic_id)].data
            specs = validate_field_specs(logic["trigger_inputs"], "Logic trigger_inputs")
            inputs = _validate_trigger_inputs(specs, trigger["inputs"], records)
            if logic["write"] is None:
                expanded.append({
                    "logic_id": logic_id, "inputs": clone_json(inputs), "write": None,
                })
                continue
            write = require_mapping(logic["write"], "Logic write")
            target_kind = write["target_kind"]
            target_id = _substitute(write["target_id"], inputs)
            require(isinstance(target_id, str) and (target_kind, target_id) in records, "Logic target does not exist")
            path = write["path"]
            write_key = (target_kind, target_id, path)
            require(write_key not in writes, "conflicting writes")
            writes.add(write_key)
            record = records[(target_kind, target_id)]
            if target_kind == "connection":
                container_path = staged / "Graph" / "connections.json"
                container = documents.setdefault(container_path, dict(require_mapping(read_json(container_path), "connections")))
                target = container["connections"][target_id]
            else:
                container_path = record.path
                target = documents.setdefault(container_path, clone_json(record.data))
            before = nested_get(target, path)
            after = _substitute(write["value"], inputs)
            nested_set(target, path, after)
            expanded.append({
                "logic_id": logic_id, "inputs": clone_json(inputs),
                "write": {"target_kind": target_kind, "target_id": target_id, "path": path, "before": clone_json(before), "after": clone_json(after)},
            })
        for path, document in documents.items():
            write_json(path, document)
        validate_data(staged)
        if apply_writes:
            _replace_world(run_root, staged)
    finally:
        temporary.cleanup()
    return {"triggers": expanded}


def simulate_commit_step(run_root: Path, payload: Any) -> Dict[str, Any]:
    """Preview a commit_step on a throwaway clone of the live world.

    The trigger transaction runs the exact ``_commit_step`` validation and
    staging, but the staged world is discarded instead of replacing the live
    one.  The Run's Data, Log, run_state and request_cache are never written.
    """
    run_root = run_root.resolve()
    result = _commit_step(run_root, payload, apply_writes=False)
    triggers = result["triggers"]
    fired = [
        {"logic_id": item["logic_id"], "inputs": clone_json(item["inputs"]),
         "write": item["write"] is not None}
        for item in triggers
    ]
    changes = []
    for item in triggers:
        write = item["write"]
        if write is None:
            continue
        changes.append({
            "target_kind": write["target_kind"], "target_id": write["target_id"],
            "path": write["path"], "before": write["before"], "after": write["after"],
        })
    return {"triggers": triggers, "changes": changes, "fired": fired}


def _snapshot_round(run_root: Path, state: Mapping[str, Any], sequence: int, end_reason: str) -> Dict[str, Any]:
    round_id = state["round_id"]
    snapshot_root = run_root / "Snapshots" / round_id
    require(not snapshot_root.exists(), "Round snapshot already exists")
    data_copy = snapshot_root / "Data"
    data_copy.mkdir(parents=True)
    _copy_world(_world_root(run_root), data_copy)
    data_hash = hash_directory(data_copy)
    metadata = {
        "kind": "snapshot", "type": "round_snapshot", "case_id": state["case_id"],
        "run_id": state["run_id"], "difficulty": state["difficulty"], "round_id": round_id,
        "initial": {"ref": state["initial_ref"], "hash": state["initial_hash"]},
        "cumulative_input_refs": clone_json(state["cumulative_input_refs"]),
        "data": {"ref": "Snapshots/%s/Data" % round_id, "hash": data_hash},
        "log_position": sequence, "step": state["step"], "end_reason": end_reason,
    }
    write_json(snapshot_root / "snapshot.json", metadata)
    write_json(_world_root(run_root) / "Log" / "snapshots" / (round_id + ".json"), metadata)
    return metadata


def _normalize_request(value: Any) -> Dict[str, Any]:
    request = dict(require_mapping(value, "Engine request"))
    require_exact_keys(request, ("request_id", "round_id", "operation_type", "payload"), "Engine request")
    require(isinstance(request["request_id"], str) and bool(request["request_id"]), "request_id is invalid")
    require(isinstance(request["round_id"], str) and bool(request["round_id"]), "round_id is invalid")
    require(request["operation_type"] in ("construct", "commit_step", "round_end"), "invalid operation_type")
    require_mapping(request["payload"], "request payload")
    return request


def apply_request(run_root: Path, request_value: Any) -> Dict[str, Any]:
    run_root = run_root.resolve()
    request = _normalize_request(request_value)
    state = load_run_state(run_root)
    request_hash = sha256_json(request)
    cached = state["request_cache"].get(request["request_id"])
    if cached is not None and cached["hash"] == request_hash:
        return clone_json(cached["response"])
    sequence = state["operation_sequence"] + 1
    step_before = state["step"]
    accepted_result: Optional[Dict[str, Any]] = None
    try:
        require(cached is None, "request_id was already used for another request")
        require(state["round_open"] and request["round_id"] == state["round_id"], "request does not belong to the open Round")
        if request["operation_type"] == "construct":
            accepted_result = _construct(run_root, state, request["payload"])
        elif request["operation_type"] == "commit_step":
            accepted_result = _commit_step(run_root, request["payload"])
            state["step"] += 1
        else:
            require(set(request["payload"]) <= {"end_reason"}, "round_end payload has unknown fields")
            end_reason = request["payload"].get("end_reason", "agent_declared")
            require(end_reason in ("agent_declared", "budget_exhausted"), "invalid end_reason")
            metadata = _snapshot_round(run_root, state, sequence, end_reason)
            accepted_result = {"snapshot_id": state["round_id"], "snapshot": metadata}
            state["round_open"] = False
            state["completed_rounds"].append(state["round_id"])
        log_result = {"status": "accepted"}
        log_result.update(clone_json(accepted_result))
        response = _response(request, "accepted", sequence, step_before, state["step"], accepted_result)
    except BenchmarkError:
        log_result = {"status": "rejected"}
        response = _response(request, "rejected", sequence, step_before, step_before, None)
    _append_operation(run_root, state, sequence, request, step_before, response["step_after"], log_result)
    state["operation_sequence"] = sequence
    state["request_cache"][request["request_id"]] = {"hash": request_hash, "response": clone_json(response)}
    _save_state(run_root, state)
    return response


def finalize_run(run_root: Path) -> Dict[str, Any]:
    state = load_run_state(run_root)
    manifest = load_case_manifest(Path(state["case_root"]))
    require(not state["round_open"] and len(state["completed_rounds"]) == len(manifest["rounds"]), "not all Rounds are complete")
    if state["run_complete"]:
        return {"status": "accepted", "operation_sequence": state["operation_sequence"], "step": state["step"]}
    sequence = state["operation_sequence"] + 1
    request = {"request_id": "runner_end_run", "round_id": None, "operation_type": "run_end", "payload": {}}
    result = {"status": "accepted"}
    _append_operation(run_root, state, sequence, request, state["step"], state["step"], result)
    state["operation_sequence"] = sequence
    state["run_complete"] = True
    _save_state(run_root, state)
    return {"status": "accepted", "operation_sequence": sequence, "step": state["step"]}


def query_data(run_root: Path, query_value: Any) -> Dict[str, Any]:
    query = dict(require_mapping(query_value, "Data query"))
    require_exact_keys(query, ("scope", "mode", "id", "path", "query", "cursor", "limit"), "Data query")
    require(query["scope"] in ("graph", "item_type", "item", "logic", "log"), "invalid query scope")
    require(query["mode"] in ("list", "get", "search"), "invalid query mode")
    require(isinstance(query["limit"], int) and 1 <= query["limit"] <= 50, "query limit must be 1..50")
    try:
        offset = int(query["cursor"] or 0)
    except (TypeError, ValueError):
        raise BenchmarkError("invalid query cursor")
    require(offset >= 0, "invalid query cursor")
    state = load_run_state(run_root)
    records = list(index_records(_world_root(run_root), include_log=True).values())
    graph_kinds = {"graph_root", "first_level_graph", "second_level_graph", "connection"}
    selected = [record for record in records if (record.target_kind in graph_kinds if query["scope"] == "graph" else record.target_kind == query["scope"])]
    selected.sort(key=lambda record: (record.target_kind, record.id))
    items: List[Dict[str, Any]] = []
    if query["mode"] == "get":
        require(isinstance(query["id"], str) and bool(query["id"]), "get requires id")
        selected = [record for record in selected if record.id == query["id"]]
        require(bool(selected), "query id does not exist")
    elif query["mode"] == "search":
        require(isinstance(query["query"], str) and bool(query["query"]), "search requires text")
        needle = query["query"].casefold()
        selected = [record for record in selected if needle in canonical_json(record.data).casefold()]
    for record in selected:
        if query["mode"] == "list":
            value: Any = {"kind": record.target_kind}
            path = None
        else:
            path = query["path"]
            value = nested_get(record.data, path)
        items.append({"source": record.relative, "id": record.id, "path": path, "value": clone_json(value)})
    page = items[offset:offset + query["limit"]]
    next_cursor = str(offset + len(page)) if offset + len(page) < len(items) else None
    return {"observed_operation_sequence": state["operation_sequence"], "items": page, "next_cursor": next_cursor}


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="WorldAgent mechanical Engine")
    subparsers = parser.add_subparsers(dest="command", required=True)
    create = subparsers.add_parser("create")
    create.add_argument("case_root", type=Path)
    create.add_argument("run_root", type=Path)
    create.add_argument("difficulty", choices=DIFFICULTIES)
    create.add_argument("--run-id")
    apply_parser = subparsers.add_parser("apply")
    apply_parser.add_argument("run_root", type=Path)
    apply_parser.add_argument("request", type=Path)
    next_parser = subparsers.add_parser("next-round")
    next_parser.add_argument("run_root", type=Path)
    query_parser = subparsers.add_parser("query")
    query_parser.add_argument("run_root", type=Path)
    query_parser.add_argument("request", type=Path)
    end_parser = subparsers.add_parser("finish")
    end_parser.add_argument("run_root", type=Path)
    args = parser.parse_args(argv)
    try:
        if args.command == "create":
            result = initialize_run(args.case_root, args.run_root, args.difficulty, args.run_id)
        elif args.command == "apply":
            result = apply_request(args.run_root, read_json(args.request))
        elif args.command == "next-round":
            result = initialize_next_round(args.run_root)
        elif args.command == "query":
            result = query_data(args.run_root, read_json(args.request))
        else:
            result = finalize_run(args.run_root)
    except BenchmarkError as exc:
        print(json.dumps({"status": "rejected", "message": str(exc)}, ensure_ascii=False, indent=2))
        return 1
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
