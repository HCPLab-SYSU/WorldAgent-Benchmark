#!/usr/bin/env python3
"""Read-only replay and inspection of Engine operation logs."""

from __future__ import annotations

import argparse
import json
import shutil
import tempfile
from pathlib import Path
from typing import Any, Dict, List, Mapping, Optional, Sequence, Tuple

from ..common import (
    BenchmarkError,
    DIFFICULTIES,
    clone_json,
    hash_directory,
    nested_get,
    nested_set,
    read_json,
    require,
    require_mapping,
    write_json,
)
from ..runtime.data import index_records, record_path, validate_data


def load_operations(run_root: Path, through: Optional[int] = None) -> List[Dict[str, Any]]:
    operations: List[Dict[str, Any]] = []
    directory = run_root / "Data" / "Log" / "operations"
    for expected, path in enumerate(sorted(directory.glob("*.json")), 1):
        value = dict(require_mapping(read_json(path), str(path)))
        require(value.get("operation_sequence") == expected and path.stem == "%09d" % expected, "operation sequence is not contiguous")
        if through is not None and expected > through:
            break
        operations.append(value)
    return operations


def _write_record(root: Path, target_kind: str, target_id: str, value: Any) -> None:
    if target_kind == "connection":
        path = root / "Graph" / "connections.json"
        container = dict(require_mapping(read_json(path), "connections"))
        if value is None:
            container["connections"].pop(target_id, None)
        else:
            container["connections"][target_id] = clone_json(value)
        write_json(path, container)
        return
    if target_kind == "graph_root":
        path = root / "Graph" / "meta.json"
    elif target_kind == "first_level_graph":
        path = root / "Graph" / target_id / "meta.json"
    elif target_kind == "second_level_graph":
        require(isinstance(value, dict) and isinstance(value.get("parent_id"), str), "second-level replay value is invalid")
        path = root / "Graph" / value["parent_id"] / (target_id + ".json")
    else:
        path = record_path(root, target_kind, target_id, value if isinstance(value, dict) else None)
    if value is None:
        require(path.exists(), "replay deletion target is missing")
        path.unlink()
        if target_kind == "item_type" and path.parent.exists() and not any(path.parent.iterdir()):
            path.parent.rmdir()
    else:
        write_json(path, value)


def apply_change(root: Path, change: Mapping[str, Any]) -> None:
    """Apply one recorded change to a staged Data tree.

    This is a replay primitive, not an Engine mutation API.  Callers must stage
    their own copy of Initial and must not pass a live Run/Data directory.
    """
    target_kind = change["target_kind"]
    target_id = change["target_id"]
    path = change["path"]
    if path == "$record":
        _write_record(root, target_kind, target_id, change["after"])
        return
    records = index_records(root)
    record = records.get((target_kind, target_id))
    require(record is not None, "replay target is missing")
    if target_kind == "connection":
        container_path = root / "Graph" / "connections.json"
        container = dict(require_mapping(read_json(container_path), "connections"))
        nested_set(container["connections"][target_id], path, change["after"])
        write_json(container_path, container)
    else:
        document = clone_json(record.data)
        nested_set(document, path, change["after"])
        write_json(record.path, document)


def resolve_item_locations(
    items: Sequence[Mapping[str, Any]], cells: Sequence[Mapping[str, Any]]
) -> Dict[str, Dict[str, Any]]:
    """Resolve actual holder chains without inventing world positions."""
    item_index = {str(item["id"]): item for item in items}
    cell_ids = {str(cell["id"]) for cell in cells}
    locations: Dict[str, Dict[str, Any]] = {}
    for item_id, item in item_index.items():
        holder = item.get("holder")
        seen = {item_id}
        chain: List[Dict[str, Any]] = []
        cell_id: Optional[str] = None
        reason: Optional[str] = "no_graph_holder"
        while isinstance(holder, dict):
            chain.append(clone_json(holder))
            holder_kind = holder.get("kind")
            holder_id = holder.get("id")
            if holder_kind == "second_level_graph":
                if holder_id in cell_ids:
                    cell_id, reason = str(holder_id), None
                else:
                    reason = "missing_graph_holder"
                break
            if holder_kind != "item":
                reason = "unsupported_holder_kind"
                break
            if not isinstance(holder_id, str) or holder_id not in item_index:
                reason = "missing_item_holder"
                break
            if holder_id in seen:
                reason = "holder_cycle"
                break
            seen.add(holder_id)
            holder = item_index[holder_id].get("holder")
        locations[item_id] = {
            "cell_id": cell_id,
            "holder_chain": chain,
            "unplaced_reason": reason,
        }
    return locations


def world_view(root: Path) -> Dict[str, Any]:
    """Project a Data tree into the renderer's read-only world vocabulary."""
    records = index_records(root)

    def values(kind: str) -> List[Dict[str, Any]]:
        return [
            clone_json(record.data)
            for key, record in sorted(records.items())
            if key[0] == kind
        ]

    roots = values("graph_root")
    cells = values("second_level_graph")
    items = values("item")
    return {
        "root": roots[0] if roots else None,
        "firstLevels": values("first_level_graph"),
        "cells": cells,
        "connections": values("connection"),
        "types": values("item_type"),
        "items": items,
        "logics": values("logic"),
        "itemLocations": resolve_item_locations(items, cells),
    }


def _request_summary(operation: Mapping[str, Any]) -> Dict[str, Any]:
    request = require_mapping(operation.get("request"), "operation request")
    payload = require_mapping(request.get("payload"), "operation payload")
    # Never forward arbitrary request metadata, Input summaries, or constructed
    # documents. Accepted constructions are already represented by changes.
    result = {
        key: clone_json(payload[key])
        for key in ("action", "target_kind", "target_id")
        if key in payload
    }
    if operation["operation_type"] == "commit_step":
        result["triggers"] = [
            {
                key: clone_json(trigger[key])
                for key in ("logic_id", "inputs")
                if key in trigger
            }
            for trigger in payload.get("triggers", [])
            if isinstance(trigger, dict)
        ]
    return result


def _operation_effects(
    staged: Path, operation: Mapping[str, Any]
) -> Tuple[List[Dict[str, Any]], List[Dict[str, Any]]]:
    result = require_mapping(operation["result"], "operation result")
    if result.get("status") != "accepted":
        return [], []
    operation_type = operation["operation_type"]
    if operation_type in ("round_initialize", "construct"):
        return clone_json(result.get("changes", [])), []
    if operation_type != "commit_step":
        return [], []

    # Logic labels describe the definition that existed immediately before the
    # atomic operation. They are display text only; writes still come from Log.
    records = index_records(staged)
    triggers: List[Dict[str, Any]] = []
    changes: List[Dict[str, Any]] = []
    for index, raw in enumerate(result.get("triggers", [])):
        trigger = clone_json(require_mapping(raw, "trigger"))
        record = records.get(("logic", trigger["logic_id"]))
        require(record is not None, "trigger Logic is missing at its operation")
        trigger.update(
            {
                "trigger_index": index,
                "name": record.data["name"],
                "description": record.data["description"],
            }
        )
        triggers.append(trigger)
        if trigger.get("write") is not None:
            changes.append(clone_json(trigger["write"]))
    return changes, triggers


def _apply_verified_change(staged: Path, change: Mapping[str, Any]) -> None:
    records = index_records(staged)
    record = records.get((change["target_kind"], change["target_id"]))
    if change["path"] == "$record":
        before = None if record is None else record.data
    else:
        require(record is not None, "change target is missing")
        before = nested_get(record.data, change["path"])
    require(before == change["before"], "change before-value does not match replay state")
    apply_change(staged, change)


def _frame_summary(
    operation: Mapping[str, Any], triggers: Sequence[Mapping[str, Any]]
) -> str:
    operation_type = operation["operation_type"]
    labels = {
        "round_initialize": "Round 初始化",
        "construct": "结构维护",
        "commit_step": "世界事务",
        "round_end": "Round 结束",
        "run_end": "运行完成",
    }
    summary = labels[operation_type]
    request = _request_summary(operation)
    if operation_type == "construct":
        target_kind = request.get("target_kind", "?")
        target_id = request.get("target_id", "?")
        action = request.get("action")
        summary += "：%s:%s" % (target_kind, target_id)
        if action is not None:
            summary += "（%s）" % action
    elif operation_type == "commit_step" and triggers:
        summary += "：" + " / ".join(str(trigger["name"]) for trigger in triggers)
    result = require_mapping(operation["result"], "operation result")
    if result["status"] == "rejected":
        summary += "（拒绝，世界未改变）"
    return summary


def build_operation_replay(run_root: Path) -> Dict[str, Any]:
    """Return one verified, static world frame per Engine operation.

    The result deliberately contains no Input text, authored GT, evaluation
    worksheet, score, or provider/test metadata.
    """
    run_root = run_root.resolve()
    verification = verify_run(run_root)
    operations = load_operations(run_root)
    state = require_mapping(read_json(run_root / "run_state.json"), "run state")
    log_meta = require_mapping(
        read_json(run_root / "Data" / "Log" / "meta.json"), "Log metadata"
    )
    expected_position = operations[-1]["operation_sequence"] if operations else 0
    require(
        state["operation_sequence"] == expected_position,
        "Run is changing or run state does not match Log",
    )
    round_ids = list(
        dict.fromkeys(
            operation["round_id"]
            for operation in operations
            if operation["operation_type"] == "round_initialize"
        )
    )
    frames: List[Dict[str, Any]] = []
    step = 0
    with tempfile.TemporaryDirectory(prefix="worldagent-operation-replay-") as temporary:
        staged = Path(temporary) / "Data"
        shutil.copytree(run_root / "Initial", staged)
        validate_data(staged)
        frames.append(
            {
                "operation_sequence": 0,
                "round_id": None,
                "step": 0,
                "step_before": 0,
                "operation_type": "initial",
                "status": "accepted",
                "summary": "运行起点",
                "message": None,
                "request": {},
                "triggers": [],
                "changes": [],
                "world": world_view(staged),
            }
        )
        for operation in operations:
            operation_type = operation["operation_type"]
            result = require_mapping(operation["result"], "operation result")
            status = result.get("status")
            require(
                operation_type
                in ("round_initialize", "construct", "commit_step", "round_end", "run_end"),
                "unknown operation type",
            )
            require(status in ("accepted", "rejected"), "unknown operation status")
            require(operation["step_before"] == step, "operation Step is not contiguous")
            expected_step = step + (
                1 if operation_type == "commit_step" and status == "accepted" else 0
            )
            require(
                operation["step_after"] == expected_step,
                "operation has an invalid Step transition",
            )
            changes, triggers = _operation_effects(staged, operation)
            for change in changes:
                _apply_verified_change(staged, require_mapping(change, "change"))
            # Validation happens only after all writes. No intermediate state is
            # emitted, preserving commit_step atomicity for the renderer.
            validate_data(staged)
            step = expected_step
            frames.append(
                {
                    "operation_sequence": operation["operation_sequence"],
                    "round_id": operation["round_id"],
                    "step": step,
                    "step_before": operation["step_before"],
                    "operation_type": operation_type,
                    "status": status,
                    "summary": _frame_summary(operation, triggers),
                    "message": result.get("message"),
                    "request": _request_summary(operation),
                    "triggers": triggers,
                    "changes": changes,
                    "world": world_view(staged),
                }
            )
        require(step == state["step"], "Run is changing or final Step does not match Log")
        require(
            frames[-1]["world"] == world_view(run_root / "Data"),
            "replayed world does not match current Data",
        )
        require(
            load_operations(run_root) == operations,
            "Run changed while replaying; pause it and retry",
        )
    return {
        "meta": {
            "run_id": log_meta["run_id"],
            "case_id": log_meta["case_id"],
            "difficulty": log_meta["difficulty"],
            "status": "complete" if state["run_complete"] else "in_progress",
            "round_ids": round_ids,
            "frame_count": len(frames),
            "operation_count": len(operations),
            "final_step": step,
        },
        "verification": verification,
        "frames": frames,
    }


def replay(run_root: Path, through: Optional[int] = None, destination: Optional[Path] = None) -> Dict[str, Any]:
    run_root = run_root.resolve()
    owns_temporary = destination is None
    temporary = tempfile.TemporaryDirectory(prefix="worldagent-replay-") if owns_temporary else None
    target = Path(temporary.name) / "Data" if temporary is not None else destination.resolve()  # type: ignore[union-attr]
    require(not target.exists(), "replay destination already exists")
    shutil.copytree(str(run_root / "Initial"), str(target))
    step = 0
    position = 0
    try:
        for operation in load_operations(run_root, through=through):
            position = operation["operation_sequence"]
            result = require_mapping(operation["result"], "operation result")
            if result.get("status") != "accepted":
                require(operation["step_after"] == operation["step_before"], "rejected operation advanced Step")
                continue
            if operation["operation_type"] in ("round_initialize", "construct"):
                for change in result.get("changes", []):
                    apply_change(target, require_mapping(change, "change"))
            elif operation["operation_type"] == "commit_step":
                for trigger in result.get("triggers", []):
                    write = require_mapping(trigger, "trigger")["write"]
                    if write is not None:
                        apply_change(target, require_mapping(write, "trigger write"))
            step = operation["step_after"]
        validate_data(target)
        result_value = {"operation_sequence": position, "step": step, "data_hash": hash_directory(target)}
        if destination is not None:
            result_value["destination"] = str(target)
        return result_value
    finally:
        if temporary is not None:
            temporary.cleanup()


def verify_run(run_root: Path) -> Dict[str, Any]:
    run_root = run_root.resolve()
    state = require_mapping(read_json(run_root / "run_state.json"), "run state")
    completed = state.get("completed_rounds")
    require(
        isinstance(completed, list)
        and all(isinstance(round_id, str) for round_id in completed),
        "completed_rounds must be an array of Round ids",
    )
    completed_rounds = list(completed)
    require(isinstance(state.get("run_complete"), bool), "run_complete must be boolean")

    meta = require_mapping(read_json(run_root / "Data" / "Log" / "meta.json"), "Log meta")
    require(
        isinstance(state.get("case_id"), str)
        and bool(state["case_id"])
        and meta.get("case_id") == state.get("case_id"),
        "Log case_id does not match run state",
    )
    run_id = state.get("run_id")
    require(
        isinstance(run_id, str)
        and bool(run_id)
        and meta.get("run_id") == run_id,
        "Log run_id does not match run state",
    )
    difficulty = state.get("difficulty")
    require(
        isinstance(difficulty, str)
        and difficulty in DIFFICULTIES
        and meta.get("difficulty") == difficulty,
        "Log difficulty does not match run state",
    )
    initial_meta = require_mapping(meta.get("initial"), "Log Initial reference")
    initial_hash = hash_directory(run_root / "Initial")
    require(
        isinstance(state.get("initial_ref"), str)
        and bool(state["initial_ref"])
        and initial_meta.get("ref") == state.get("initial_ref"),
        "Log Initial reference does not match run state",
    )
    require(
        state.get("initial_hash") == initial_hash
        and initial_meta.get("hash") == initial_hash,
        "Initial hash mismatch",
    )
    operations = load_operations(run_root)
    require(
        state.get("operation_sequence") == len(operations),
        "run state operation_sequence does not match Log",
    )

    initialized_rounds = [
        operation.get("round_id")
        for operation in operations
        if operation.get("operation_type") == "round_initialize"
        and require_mapping(operation.get("result"), "operation result").get("status")
        == "accepted"
    ]
    require(
        initialized_rounds
        == ["round_%03d" % index for index in range(1, len(initialized_rounds) + 1)],
        "accepted Round initializations are not contiguous",
    )

    accepted_round_ends = [
        operation
        for operation in operations
        if operation.get("operation_type") == "round_end"
        and require_mapping(operation.get("result"), "operation result").get("status")
        == "accepted"
    ]
    require(
        [operation.get("round_id") for operation in accepted_round_ends]
        == completed_rounds,
        "accepted Round boundaries do not match completed_rounds",
    )

    require(isinstance(state.get("round_open"), bool), "round_open must be boolean")
    if state["run_complete"]:
        require(
            bool(initialized_rounds)
            and initialized_rounds == completed_rounds
            and not state["round_open"]
            and state.get("round_id") == completed_rounds[-1],
            "complete Run does not close every initialized Round",
        )
    elif state["round_open"]:
        require(
            initialized_rounds == completed_rounds + [state.get("round_id")],
            "open Round does not match accepted Round initializations",
        )
    else:
        require(
            initialized_rounds == completed_rounds
            and (
                (not completed_rounds and state.get("round_id") is None)
                or (bool(completed_rounds) and state.get("round_id") == completed_rounds[-1])
            ),
            "closed Run state does not match accepted Round initializations",
        )

    run_end_operations = [
        operation
        for operation in operations
        if operation.get("operation_type") == "run_end"
    ]
    if state["run_complete"]:
        require(bool(operations), "complete Run has no operations")
        final_operation = operations[-1]
        require(
            len(run_end_operations) == 1
            and run_end_operations[0] is final_operation
            and final_operation.get("operation_type") == "run_end"
            and final_operation.get("round_id") is None
            and require_mapping(final_operation.get("result"), "operation result").get("status")
            == "accepted",
            "complete Run must end with an accepted run_end operation",
        )
    else:
        require(
            not run_end_operations,
            "incomplete Run contains run_end",
        )

    log_snapshot_root = run_root / "Data" / "Log" / "snapshots"
    require(log_snapshot_root.is_dir(), "Log snapshot directory is missing")
    expected_log_snapshot_names = [round_id + ".json" for round_id in completed_rounds]
    actual_log_snapshot_names = sorted(path.name for path in log_snapshot_root.iterdir())
    require(
        actual_log_snapshot_names == sorted(expected_log_snapshot_names),
        "Log snapshot files do not match completed_rounds",
    )

    frozen_snapshot_root = run_root / "Snapshots"
    require(frozen_snapshot_root.is_dir(), "frozen snapshot directory is missing")
    actual_frozen_rounds = sorted(path.name for path in frozen_snapshot_root.iterdir())
    require(
        actual_frozen_rounds == sorted(completed_rounds)
        and all((frozen_snapshot_root / round_id).is_dir() for round_id in completed_rounds),
        "frozen snapshot directories do not match completed_rounds",
    )

    snapshots = []
    previous_log_position = 0
    for index, round_id in enumerate(completed_rounds):
        path = log_snapshot_root / (round_id + ".json")
        snapshot = require_mapping(read_json(path), str(path))
        require(snapshot.get("round_id") == round_id, "snapshot Round id mismatch")
        log_position = snapshot.get("log_position")
        require(
            isinstance(log_position, int)
            and not isinstance(log_position, bool)
            and previous_log_position < log_position <= len(operations),
            "snapshot Log position is invalid or out of order",
        )
        boundary = operations[log_position - 1]
        require(
            boundary.get("operation_sequence")
            == accepted_round_ends[index].get("operation_sequence")
            and boundary.get("round_id") == round_id,
            "snapshot does not identify its accepted Round boundary",
        )
        previous_log_position = log_position

        snapshot_directory = frozen_snapshot_root / round_id
        frozen = snapshot_directory / "Data"
        require(frozen.is_dir(), "snapshot %s frozen Data is missing" % round_id)
        snapshot_data = require_mapping(snapshot.get("data"), "snapshot Data")
        require(
            snapshot_data.get("ref") == "Snapshots/%s/Data" % round_id,
            "snapshot %s Data reference is invalid" % round_id,
        )
        frozen_metadata_path = snapshot_directory / "snapshot.json"
        require(frozen_metadata_path.is_file(), "snapshot %s metadata is missing" % round_id)
        require(
            read_json(frozen_metadata_path) == snapshot,
            "snapshot %s metadata copies differ" % round_id,
        )
        replayed = replay(run_root, through=snapshot["log_position"])
        frozen_hash = hash_directory(frozen)
        require(frozen_hash == snapshot_data["hash"] == replayed["data_hash"], "snapshot %s does not replay" % snapshot["round_id"])
        require(replayed["step"] == snapshot["step"], "snapshot Step mismatch")
        snapshots.append(round_id)
    return {"status": "verified", "operations": len(operations), "snapshots": snapshots}


def summarize(run_root: Path) -> Dict[str, Any]:
    timeline = []
    for operation in load_operations(run_root.resolve()):
        result = operation["result"]
        timeline.append({
            "operation_sequence": operation["operation_sequence"], "round_id": operation["round_id"],
            "operation_type": operation["operation_type"], "status": result["status"],
            "step_before": operation["step_before"], "step_after": operation["step_after"],
            "logic_ids": [value["logic_id"] for value in result.get("triggers", [])],
        })
    return {"timeline": timeline}


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Replay or inspect one benchmark Run")
    subparsers = parser.add_subparsers(dest="command", required=True)
    verify_parser = subparsers.add_parser("verify")
    verify_parser.add_argument("run_root", type=Path)
    summary_parser = subparsers.add_parser("summary")
    summary_parser.add_argument("run_root", type=Path)
    replay_parser = subparsers.add_parser("replay")
    replay_parser.add_argument("run_root", type=Path)
    replay_parser.add_argument("destination", type=Path)
    replay_parser.add_argument("--through", type=int)
    args = parser.parse_args(argv)
    try:
        if args.command == "verify":
            result = verify_run(args.run_root)
        elif args.command == "summary":
            result = summarize(args.run_root)
        else:
            result = replay(args.run_root, through=args.through, destination=args.destination)
    except BenchmarkError as exc:
        print(json.dumps({"status": "rejected", "message": str(exc)}, ensure_ascii=False, indent=2))
        return 1
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
