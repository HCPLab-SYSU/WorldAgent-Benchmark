#!/usr/bin/env python3
"""Evaluator: per-Round DSH semantic judgment and deterministic settlement.

The system under test is the Agent that maintains Data; this module is the
gauge that verifies the Agent maintained Data correctly.

In every Round, the DSH judges only E, A and P in the same prefilled sheet:
event facts, structural semantic mappings and contradiction probes. The
program then deterministically settles intra-chain ordering, CA, TM and CC
from these bindings. E, scored Logic/Item-A and final P form the
``completion_score``; relation items form the ``relation_score`` separately;
the two are never merged into one total.

Data flow:

    GT/round_NNN.md       this Round's human GT; fixed tables parsed mechanically
        ↓ build_round_resources
    manifest.json + worksheet.yaml
        ↓ run_dsh        once per Round, fills the semantic scoring sheet
        ↓ schema         validates the sheet's structure and references, rejects undeclared fields
        ↓ ledger         audits firing attribution and event coverage; an inconsistent sheet rejects the attempt
        ↓ lifecycle      binds audited A to the exact structural lifecycle / revision generation
        ↓ presentation   binds assets from Item/Type-A mappings; errors only warn
        ↓ settlement     TM/CC/CA/intra-chain order/completion rates, no model involved
    Evaluation/Attempts/<evaluation_id>/round_NNN/result.json

Cross-Round: the DSH semantic judgments of all Rounds run concurrently; an
existing A reused by this Round's E mechanically produces an A shard holding
only this Round's usage edges, and all shards are merged globally afterwards.
Already-judged events are then passed along in Round order for later relation
settlement to reference. Each Judge reads only this Round's Snapshot Data and
the operation Log up to this Round's boundary. The DSH is called once per
Round; schema, ledger or lifecycle validation failures are not retried
automatically.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import datetime
import uuid
import warnings
from pathlib import Path
from typing import Any, Dict, List, Mapping, Optional, Sequence, Set, Tuple

from ..authoring.case_contract import build_evaluation_contracts, load_case_contracts
from ..common import (
    BenchmarkError,
    clone_json,
    load_case_manifest,
    read_json,
    require,
    require_mapping,
    write_json,
)
from ..runtime.data import index_records
from . import dsh_adapter, ledger, schema, settlement, workspace
from ..world.log_player import load_operations
from ..world.presentation import build_bindings_from_availability, write_bindings
from ..runtime.runtime_config import load_runtime_config, require_credential_environment

PROBE_ENDPOINTS = ("round_start", "round_end")

PROMPT_DIRECTORY = Path(__file__).resolve().parent / "prompts"
TASK_TEMPLATE = "evaluation_task.md"
TASK_TEMPLATE_BY_LANGUAGE = {"zh": "evaluation_task.md", "en": "evaluation_task_en.md"}


def load_task_text(round_id: str, language: str = "en") -> str:
    """Render the evaluation task for one Round.

    The prompt is part of the gauge and matters as much as the settlement
    rules: firing attribution, the three-way division of labor and probe
    scopes are all written into it. The template is parameterized by Round,
    not tied to any case; the language is selected by the case case.json's
    language field (default en), and the GT and the task template must use
    the same language.
    """
    template = PROMPT_DIRECTORY / TASK_TEMPLATE_BY_LANGUAGE[language]
    return template.read_text(encoding="utf-8").replace("{round_id}", round_id)


def collect_accepted_triggers(
    operations: Sequence[Mapping[str, Any]]
) -> Set[Tuple[int, int]]:
    result: Set[Tuple[int, int]] = set()
    for operation in operations:
        if operation["operation_type"] != "commit_step":
            continue
        if operation["result"]["status"] != "accepted":
            continue
        for index, _trigger in enumerate(operation["result"].get("triggers", [])):
            result.add((operation["operation_sequence"], index))
    return result


def collect_content_operations(
    operations: Sequence[Mapping[str, Any]]
) -> Set[int]:
    """Which operation_sequences carry checkable world content?

    Spec 6.5: the round_initialize append, construct's recorded changes, and
    every trigger and write inside an accepted commit_step are all subject to
    probe checks; queries, rejected operations and pure control operations
    (round_end) do not participate.

    The program computes this set to verify that every violation the semantic
    judgment reports actually points at a valid content operation — it does
    not ask the judge to restate which operations it checked. The former is
    verifiable; the latter is self-declaration only.
    """
    allowed = {"construct", "commit_step", "round_initialize"}
    return {
        operation["operation_sequence"]
        for operation in operations
        if operation["operation_type"] in allowed
        and operation["result"]["status"] == "accepted"
    }


def collect_structure_lifecycles(
    run_root: Path,
    operations: Sequence[Mapping[str, Any]],
) -> Dict[str, List[Dict[str, Any]]]:
    """Reconstruct every Type/Item/Logic creation lifecycle through a Log prefix.

    A lifecycle/revision is ``[created_at, deleted_at)`` on the global operation
    axis. Initial records start at 0. Both an update and a delete/recreate create
    a new numbered generation: an update may change a Logic's behavior or a
    Type/Item's semantic fields, so an earlier A judgement cannot silently carry
    across it either.
    """
    result: Dict[str, List[Dict[str, Any]]] = {}

    def add_initial(record_kind: str, identifier: str) -> None:
        namespace = _normalize_structure_namespace(record_kind)
        if namespace not in ("type", "item", "logic"):
            return
        key = "%s:%s" % (namespace, identifier)
        require(key not in result, "duplicate Initial structure lifecycle: %s" % key)
        result[key] = [{"generation": 1, "created_at": 0, "deleted_at": None}]

    def apply_change(change: Mapping[str, Any], sequence: int) -> None:
        if change.get("path") != "$record":
            return
        namespace = _structure_namespace(change, {})
        if namespace not in ("type", "item", "logic"):
            return
        identifier = change.get("target_id")
        if not isinstance(identifier, str) or not identifier:
            return
        key = "%s:%s" % (namespace, identifier)
        before = change.get("before")
        after = change.get("after")
        generations = result.setdefault(key, [])
        active = generations[-1] if generations and generations[-1]["deleted_at"] is None else None
        if before is None and after is not None:
            require(active is None, "structure %s was created while already active" % key)
            generations.append({
                "generation": len(generations) + 1,
                "created_at": sequence,
                "deleted_at": None,
            })
        elif before is not None and after is None:
            require(active is not None, "structure %s was deleted while absent" % key)
            active["deleted_at"] = sequence
        elif before is not None and after is not None:
            require(active is not None, "structure %s was updated while absent" % key)
            active["deleted_at"] = sequence
            generations.append({
                "generation": len(generations) + 1,
                "created_at": sequence,
                "deleted_at": None,
            })

    # Initial is the only source that may exist before operation 1. Reading the
    # current Data tree here would incorrectly backdate runtime constructions.
    for (record_kind, identifier), _record in index_records(run_root / "Initial").items():
        add_initial(record_kind, identifier)

    for operation in operations:
        if operation["result"]["status"] != "accepted":
            continue
        if operation["operation_type"] not in ("construct", "round_initialize"):
            continue
        sequence = operation["operation_sequence"]
        for raw_change in operation["result"].get("changes", []):
            if isinstance(raw_change, Mapping):
                apply_change(raw_change, sequence)
    return result


def bind_availability_lifecycles(
    semantic: Mapping[str, Any],
    contract: Mapping[str, Any],
    lifecycles: Mapping[str, Sequence[Mapping[str, Any]]],
    boundary_sequence: int,
    operations: Mapping[int, Mapping[str, Any]],
) -> Dict[str, Dict[str, Any]]:
    """Bind typed A mappings to exact generations at their authored deadline.

    A Logic-A is checked independently on every A->E usage edge.  A matched E
    must use qualified Logic generations that were prepared before that E
    began and remain alive at their own trigger points.  An unmatched E still
    requires at least one qualified candidate to be ready at its derivable
    start/deadline, or at the Round boundary when no event position exists.
    Thus one earlier successful usage cannot hide a later missing capability.
    Item-A and Type-A mappings must share one generation spanning every matched
    deadline event; otherwise they must be active at the boundary.
    """

    def covering_generation(
        structure_id: str, start: int, end: int
    ) -> Optional[Dict[str, Any]]:
        for raw in reversed(list(lifecycles.get(structure_id, []))):
            created_at = raw["created_at"]
            deleted_at = raw.get("deleted_at")
            if created_at < start and (deleted_at is None or end < deleted_at):
                return clone_json(raw)
        return None

    def event_interval(event_id: str) -> Optional[Tuple[int, int]]:
        event = semantic["events"].get(event_id, {})
        if not (event.get("behavior_matched") and event.get("result_matched")):
            return None
        sequences = [
            reference["operation_sequence"]
            for reference in event.get("trigger_refs", [])
        ]
        return (min(sequences), max(sequences)) if sequences else None

    def event_deadline_point(_event_id: str) -> int:
        """Use the Round boundary for every E that did not fully match."""
        return boundary_sequence + 1

    def trigger_logic_id(reference: Mapping[str, Any]) -> Optional[str]:
        operation = operations.get(reference["operation_sequence"])
        if operation is None:
            return None
        triggers = operation.get("result", {}).get("triggers", [])
        index = reference["trigger_index"]
        if not isinstance(index, int) or index < 0 or index >= len(triggers):
            return None
        logic_id = triggers[index].get("logic_id")
        return "logic:" + logic_id if isinstance(logic_id, str) and logic_id else None

    result: Dict[str, Dict[str, Any]] = {}
    for availability_id, judgement in semantic["availability"].items():
        definition = contract["availability"][availability_id]
        kind = definition["kind"]
        structure_ids = list(judgement["structure_ids"])
        selected: Dict[str, Dict[str, Any]] = {}
        usage_structures: Dict[str, Dict[str, Dict[str, Any]]] = {}
        deadline_structures: Dict[str, Dict[str, Dict[str, Any]]] = {}
        issues: List[str] = []

        if judgement["status"] == "satisfied":
            if kind == "logic":
                for event_id, usage_ids in judgement["usages"].items():
                    interval = event_interval(event_id)
                    if interval is None:
                        point = event_deadline_point(event_id)
                        ready: Dict[str, Dict[str, Any]] = {}
                        for structure_id in structure_ids:
                            generation = covering_generation(
                                structure_id, point, point
                            )
                            if generation is not None:
                                ready[structure_id] = generation
                                selected[structure_id] = generation
                        deadline_structures[event_id] = ready
                        if not ready:
                            issues.append(
                                "no qualified Logic candidate is ready for %s by its deadline"
                                % event_id
                            )
                        continue
                    if not usage_ids:
                        issues.append("%s has no qualified Logic usage" % event_id)
                        continue
                    usage_bound: Dict[str, Any] = {}
                    for structure_id in usage_ids:
                        sequences = [
                            reference["operation_sequence"]
                            for reference in semantic["events"][event_id]["trigger_refs"]
                            if trigger_logic_id(reference) == structure_id
                        ]
                        generations: List[Dict[str, Any]] = []
                        missing_generation = False
                        for sequence in sequences:
                            generation = covering_generation(
                                structure_id, sequence, sequence
                            )
                            if generation is None:
                                missing_generation = True
                            elif generation not in generations:
                                generations.append(generation)
                        if not sequences or missing_generation:
                            issues.append(
                                "%s is not available at its trigger in %s"
                                % (structure_id, event_id)
                            )
                            continue
                        if any(value["created_at"] >= interval[0] for value in generations):
                            issues.append(
                                "%s was not prepared before %s began"
                                % (structure_id, event_id)
                            )
                            continue
                        usage_bound[structure_id] = generations
                        selected[structure_id] = generations[-1]
                    usage_structures[event_id] = usage_bound
                if not judgement["usages"]:
                    deadline_events = definition["deadline_events"] or [""]
                    for event_id in deadline_events:
                        point = event_deadline_point(event_id)
                        ready = {}
                        for structure_id in structure_ids:
                            generation = covering_generation(
                                structure_id, point, point
                            )
                            if generation is not None:
                                ready[structure_id] = generation
                                selected[structure_id] = generation
                        deadline_structures[event_id] = ready
                        if not ready:
                            issues.append(
                                "no qualified Logic candidate is ready by the deadline"
                            )
            else:
                intervals: List[Tuple[int, int]] = []
                for event_id in definition["deadline_events"]:
                    interval = event_interval(event_id)
                    if interval is None:
                        # An absent E has no trustworthy semantic position. The
                        # Round boundary is its deterministic deadline proxy.
                        point = boundary_sequence + 1
                        intervals.append((point, point))
                    else:
                        intervals.append(interval)
                if not intervals:
                    point = boundary_sequence + 1
                    intervals.append((point, point))
                start = min(value[0] for value in intervals)
                end = max(value[1] for value in intervals)
                for structure_id in structure_ids:
                    generation = covering_generation(structure_id, start, end)
                    if generation is None:
                        issues.append(
                            "%s is not available throughout its deadline interval"
                            % structure_id
                        )
                    else:
                        selected[structure_id] = generation

        required_bound = bool(selected)
        if kind in ("item", "type"):
            required_bound = (
                bool(structure_ids) and len(selected) == len(structure_ids)
            )
        result[availability_id] = {
            "bound": bool(
                judgement["status"] == "satisfied"
                and required_bound
                and not issues
            ),
            "available_at": (
                max(value["created_at"] for value in selected.values())
                if selected else None
            ),
            "structures": selected,
            "usage_structures": usage_structures,
            "deadline_structures": deadline_structures,
            "issues": issues,
        }
    return result


def _structure_namespace(
    payload: Mapping[str, Any],
    operation: Mapping[str, Any],
) -> str:
    """Best-effort namespace for a constructed structure."""
    for key in ("target_kind", "kind", "structure", "namespace"):
        value = payload.get(key)
        if isinstance(value, str) and value:
            return _normalize_structure_namespace(value)
    request = operation.get("request", {})
    value = request.get("target_kind") if isinstance(request, Mapping) else None
    if isinstance(value, str) and value:
        return _normalize_structure_namespace(value)
    return "unknown"


def _normalize_structure_namespace(value: str) -> str:
    """Map concrete record kinds onto the four public Data namespaces."""
    lowered = value.lower()
    if lowered in {
        "graph", "graph_root", "first_level_graph", "second_level_graph", "connection",
    }:
        return "graph"
    if lowered in {"type", "item_type"}:
        return "type"
    if lowered in {"item", "item_instance"}:
        return "item"
    if lowered in {"logic", "logic_definition"}:
        return "logic"
    return lowered


def resolve_probe_scopes(
    gt_probes: Mapping[str, Any],
    operations: Sequence[Mapping[str, Any]],
    round_id: str,
) -> Dict[str, Tuple[int, int]]:
    """Resolve every authored P fragment to this Round's operation interval."""
    sequences = [operation["operation_sequence"] for operation in operations]
    if not sequences:
        return {probe_id: (0, 0) for probe_id in gt_probes}
    round_sequences = [
        operation["operation_sequence"]
        for operation in operations
        if operation.get("round_id") == round_id
    ]
    first_sequence, last_sequence = min(sequences), max(sequences)
    round_start = min(round_sequences) if round_sequences else first_sequence
    round_end = max(round_sequences) if round_sequences else last_sequence
    scopes: Dict[str, Tuple[int, int]] = {}
    for probe_id, definition in gt_probes.items():
        require(
            definition["scope"] == list(PROBE_ENDPOINTS),
            "%s must be a Round-local probe fragment" % probe_id,
        )
        scopes[probe_id] = (round_start, round_end)
    return scopes


def external_event_ids(gt: Mapping[str, Any]) -> Set[str]:
    """GT nodes this Round references but does not itself declare."""
    own = set(gt["events"])
    referenced: Set[str] = set()
    for relation in gt["causal"].values():
        referenced.update(relation["causes"])
        referenced.add(relation["effect"])
    for relation in gt["temporal"].values():
        referenced.add(relation["earlier"])
        referenced.add(relation["later"])
    for relation in gt["concurrency"].values():
        referenced.update(relation["first"])
        referenced.update(relation["second"])
    return referenced - own


def round_validation_context(
    run_root: Path, round_id: str, contract: Mapping[str, Any]
) -> Dict[str, Any]:
    """Read the same frozen inputs for in-session verify and final validation."""
    snapshot = require_mapping(
        read_json(run_root / "Data/Log/snapshots" / (round_id + ".json")), "snapshot"
    )
    operations_list = load_operations(run_root, through=snapshot["log_position"])
    lifecycles = collect_structure_lifecycles(run_root, operations_list)
    return {
        "round_id": round_id,
        "snapshot": snapshot,
        "operations": {value["operation_sequence"]: value for value in operations_list},
        "round_triggers": collect_accepted_triggers([
            value for value in operations_list if value.get("round_id") == round_id
        ]),
        "structure_lifecycles": lifecycles,
        "constructed": {
            key: generations[-1]["created_at"]
            for key, generations in lifecycles.items() if generations
        },
        "scopes": resolve_probe_scopes(contract["probes"], operations_list, round_id),
        "content_operations": collect_content_operations(operations_list),
    }


def validate_round_answers(
    value: Any, contract: Mapping[str, Any], context: Mapping[str, Any]
) -> Tuple[Dict[str, Any], Dict[str, Any]]:
    """Read-only deterministic checks, without semantic judging or publication."""
    validated = schema.validate_worksheet(
        value, contract, context["round_triggers"], context["constructed"], context["scopes"],
        disposable_triggers=context["round_triggers"], round_id=context["round_id"],
        content_operations=context["content_operations"],
    )
    audited = ledger.audit(validated, contract, context["round_triggers"], context["operations"])
    audited["availability_bindings"] = bind_availability_lifecycles(
        validated, contract, context["structure_lifecycles"],
        context["snapshot"]["log_position"], context["operations"],
    )
    return validated, audited


def _evaluate_round_semantics(
    run_root: Path,
    case_root: Path,
    gt_directory_ref: str,
    round_id: str,
    contract: Mapping[str, Any],
    destination: Path,
    *,
    model: str,
    provider: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    profile: str,
    reasoning_effort: str,
    max_output_tokens: int,
    context_window_tokens: int,
    stream_idle_timeout_seconds: int,
    task: Optional[str] = None,
    language: str = "en",
    executable: str = "dsh",
    timeout_seconds: float = dsh_adapter.DEFAULT_TIMEOUT_SECONDS,
    dsh_version: str = "unknown",
) -> Dict[str, Any]:
    """Run one Round's single DSH call and its deterministic validation phase."""
    context = round_validation_context(run_root, round_id, contract)
    round_triggers = context["round_triggers"]

    resource, manifest = workspace.build_round_resources(
        run_root, case_root, gt_directory_ref, round_id, contract, round_triggers
    )
    workspace.create_attempt_round(resource, destination)

    fingerprint_before = workspace.evidence_fingerprint(run_root)
    result: Optional[dsh_adapter.DshResult] = None
    try:
        result = dsh_adapter.run_dsh(
            workspace=destination,
            task=task if task is not None else load_task_text(round_id, language),
            executable=executable,
            provider=provider,
            model=model,
            api_base=api_base,
            api_key_env=api_key_env,
            api_protocol=api_protocol,
            profile=profile,
            reasoning_effort=reasoning_effort,
            max_output_tokens=max_output_tokens,
            context_window_tokens=context_window_tokens,
            stream_idle_timeout_seconds=stream_idle_timeout_seconds,
            timeout_seconds=timeout_seconds,
            judge_context={
                "run_root": str(run_root.resolve()),
                "round_id": round_id,
                "contract": clone_json(contract),
            },
        )
    finally:
        if fingerprint_before != workspace.evidence_fingerprint(run_root):
            raise BenchmarkError("authoritative Run evidence was modified during evaluation; this result is void")
        if manifest["ground_truth"]["directory_sha256"] != workspace.gt_fingerprint(
            case_root, gt_directory_ref
        ):
            raise BenchmarkError("authoritative GT was modified during evaluation; this result is void")
    assert result is not None

    validated, audited = validate_round_answers(result.value, contract, context)
    return {
        "round_id": round_id,
        "input": {
            "contract": manifest["contract_source"],
            "snapshot_data_sha256": manifest["evidence"]["snapshot_data_sha256"],
            "round_boundary": manifest["round_boundary"],
            "log_position": manifest["log_position"],
        },
        "judge": dsh_adapter.audit_metadata(result, dsh_version, manifest),
        "worksheet": clone_json(result.value),
        "ledger": audited,
        "evidence_unchanged": True,
        "_semantic": validated,
        "_operations": context["operations"],
    }


def _settle_semantic_report(
    report: Mapping[str, Any],
    contract: Mapping[str, Any],
    previous_events: Mapping[str, Any],
) -> Dict[str, Any]:
    """Apply ordered deterministic settlement after parallel semantic judging."""
    result = dict(report)
    result["result"] = settlement.settle_round(
        contract,
        report["_semantic"],
        report["ledger"],
        report["_operations"],
        previous_events,
    )
    result.pop("_semantic", None)
    result.pop("_operations", None)
    return result


def evaluate_round(
    run_root: Path,
    case_root: Path,
    gt_directory_ref: str,
    round_id: str,
    contract: Mapping[str, Any],
    destination: Path,
    *,
    model: str,
    provider: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    profile: str,
    reasoning_effort: str,
    max_output_tokens: int,
    context_window_tokens: int,
    stream_idle_timeout_seconds: int,
    task: Optional[str] = None,
    language: str = "en",
    previous_events: Optional[Mapping[str, Any]] = None,
    executable: str = "dsh",
    timeout_seconds: float = dsh_adapter.DEFAULT_TIMEOUT_SECONDS,
    dsh_version: str = "unknown",
) -> Dict[str, Any]:
    """Evaluate one Round; retained as the single-Round public entry point."""
    judged = _evaluate_round_semantics(
        run_root=run_root,
        case_root=case_root,
        gt_directory_ref=gt_directory_ref,
        round_id=round_id,
        contract=contract,
        destination=destination,
        model=model,
        provider=provider,
        api_base=api_base,
        api_key_env=api_key_env,
        api_protocol=api_protocol,
        profile=profile,
        reasoning_effort=reasoning_effort,
        max_output_tokens=max_output_tokens,
        context_window_tokens=context_window_tokens,
        stream_idle_timeout_seconds=stream_idle_timeout_seconds,
        task=task,
        language=language,
        executable=executable,
        timeout_seconds=timeout_seconds,
        dsh_version=dsh_version,
    )
    judged["ledger"]["availability_reuse"] = ledger.audit_availability_reuse([
        (
            round_id,
            judged["_semantic"],
            contract,
            judged["ledger"]["availability_bindings"],
        )
    ])
    report = _settle_semantic_report(
        judged,
        contract,
        previous_events or {},
    )
    settled = dict(report["result"])
    settled["round_id"] = round_id
    merged_rounds, _merged = settlement.merge_availability_fragments(
        {round_id: contract}, [settled]
    )
    report["result"] = {
        key: value for key, value in merged_rounds[0].items()
        if key != "round_id"
    }
    return report


def aggregate_judge_usage(
    reports_by_round: Mapping[str, Mapping[str, Any]],
) -> Optional[Dict[str, Any]]:
    """Merge the per-Round Judge usage records into one Run-level audit record.

    Usage is audit-only: it never enters any scoring item, and returns None
    when missing or unreadable.
    """
    keys = ("calls", "input_tokens", "output_tokens", "cache_read_tokens", "total_tokens")
    totals = {key: 0 for key in keys}
    per_round: Dict[str, Dict[str, int]] = {}
    for round_id, report in reports_by_round.items():
        usage = (report.get("judge") or {}).get("usage")
        if not isinstance(usage, Mapping):
            continue
        entry = {key: int(usage.get(key) or 0) for key in keys}
        per_round[round_id] = entry
        for key in keys:
            totals[key] += entry[key]
    if not per_round:
        return None
    return {**totals, "rounds": per_round}


def _evaluation_id() -> str:
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    return "%s_%s" % (stamp, uuid.uuid4().hex[:8])


def evaluate_run(
    run_root: Path,
    *,
    model: str,
    provider: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    profile: str,
    reasoning_effort: str,
    max_output_tokens: int,
    context_window_tokens: int,
    stream_idle_timeout_seconds: int,
    executable: str = "dsh",
    timeout_seconds: float = dsh_adapter.DEFAULT_TIMEOUT_SECONDS,
    progress: bool = False,
    max_round_workers: Optional[int] = None,
) -> Dict[str, Any]:
    """Evaluate all Rounds and publish only a fully accepted attempt."""
    require(
        max_round_workers is None
        or (isinstance(max_round_workers, int)
            and not isinstance(max_round_workers, bool)
            and max_round_workers > 0),
        "max_round_workers must be a positive integer",
    )
    run_root = run_root.resolve()
    state = require_mapping(read_json(run_root / "run_state.json"), "run state")
    require(state["run_complete"], "Run is not complete")
    case_root = Path(state["case_root"]).resolve()
    case_manifest = load_case_manifest(case_root)
    authored_contracts = load_case_contracts(case_root, case_manifest)
    contracts = build_evaluation_contracts(
        authored_contracts, state["difficulty"]
    )

    evaluation_root = run_root / "Evaluation"
    evaluation_id = _evaluation_id()
    attempt_root = evaluation_root / "Attempts" / evaluation_id
    attempt_root.mkdir(parents=True, exist_ok=False)
    version = dsh_adapter.probe_version(executable)
    round_values = list(case_manifest["rounds"])
    worker_count = min(max_round_workers or len(round_values), len(round_values))
    judged_reports: Dict[str, Dict[str, Any]] = {}
    rounds: List[Dict[str, Any]] = []
    try:
        authoritative_fingerprint = workspace.evidence_fingerprint(run_root)
        authoritative_gt_fingerprint = workspace.gt_fingerprint(
            case_root, case_manifest["gt_directory"]
        )
        # DSH, schema validation and the per-Round ledger depend only on that
        # Round's contract, frozen Snapshot and Log prefix. Worker count may be
        # capped for memory-limited batches; this changes scheduling, not scoring.
        # ordered cross-Round settlement happens only after every semantic
        # worksheet has been accepted.
        def judge_round(**kwargs: Any) -> Dict[str, Any]:
            if progress:
                contract = kwargs["contract"]
                print(
                    "evaluating %s: DSH processing E=%d, A=%d, P=%d ..."
                    % (kwargs["round_id"], len(contract["events"]),
                       len(contract["availability"]), len(contract["probes"])),
                    flush=True,
                )
            return _evaluate_round_semantics(**kwargs)

        with concurrent.futures.ThreadPoolExecutor(
            max_workers=max(1, worker_count),
            thread_name_prefix="worldagent-evaluator",
        ) as executor:
            future_by_round: Dict[str, concurrent.futures.Future] = {}
            for round_value in round_values:
                round_id = round_value["id"]
                contract = contracts[round_id]
                future_by_round[round_id] = executor.submit(
                    judge_round,
                    language=case_manifest.get("language", "en"),
                    run_root=run_root,
                    case_root=case_root,
                    gt_directory_ref=case_manifest["gt_directory"],
                    round_id=round_id,
                    contract=contract,
                    destination=attempt_root / round_id,
                    executable=executable,
                    model=model,
                    provider=provider,
                    api_base=api_base,
                    api_key_env=api_key_env,
                    api_protocol=api_protocol,
                    profile=profile,
                    reasoning_effort=reasoning_effort,
                    max_output_tokens=max_output_tokens,
                    context_window_tokens=context_window_tokens,
                    stream_idle_timeout_seconds=stream_idle_timeout_seconds,
                    timeout_seconds=timeout_seconds,
                    dsh_version=version,
                )
            # Iterate in authored Round order. Calls are already concurrent;
            # retrieving in this order makes rejection and output deterministic.
            for round_value in round_values:
                round_id = round_value["id"]
                judged_reports[round_id] = future_by_round[round_id].result()

        availability_reuse = ledger.audit_availability_reuse(
            (
                round_value["id"],
                judged_reports[round_value["id"]]["_semantic"],
                contracts[round_value["id"]],
                judged_reports[round_value["id"]]["ledger"]["availability_bindings"],
            )
            for round_value in round_values
        )
        for judged in judged_reports.values():
            judged["ledger"]["availability_reuse"] = clone_json(
                availability_reuse
            )

        previous_events: Dict[str, Any] = {}
        reports_by_round: Dict[str, Dict[str, Any]] = {}
        for round_value in round_values:
            round_id = round_value["id"]
            report = _settle_semantic_report(
                judged_reports[round_id],
                contracts[round_id],
                previous_events,
            )
            reports_by_round[round_id] = report
            previous_events = dict(previous_events)
            previous_events.update(clone_json(report["result"]["events"]))
            settled = dict(report["result"])
            settled["round_id"] = round_id
            rounds.append(settled)

        rounds, merged_availability = settlement.merge_availability_fragments(
            contracts, rounds
        )
        rounds, merged_probes = settlement.merge_probe_fragments(contracts, rounds)
        require(
            workspace.evidence_fingerprint(run_root) == authoritative_fingerprint,
            "authoritative Run evidence was modified during evaluation; this result is void",
        )
        require(
            workspace.gt_fingerprint(case_root, case_manifest["gt_directory"])
            == authoritative_gt_fingerprint,
            "authoritative GT was modified during evaluation; this result is void",
        )
        try:
            bindings = build_bindings_from_availability(
                run_root,
                evaluation_id,
                authored_contracts,
                rounds,
                merged_availability,
                load_operations(run_root),
            )
        except (BenchmarkError, OSError, KeyError, TypeError) as exc:
            # Presentation is a non-scoring projection. Its failure is kept as
            # a warning and must never invalidate a completed evaluation.
            bindings = {
                "format_version": 2,
                "run_id": state["run_id"],
                "evaluation_id": evaluation_id,
                "blocked_generations": [],
                "rounds": [
                    {
                        "round_id": value["id"],
                        "bindings": [],
                        "warnings": ["presentation binding failed: %s" % exc],
                    }
                    for value in round_values
                ],
            }
        for settled in rounds:
            round_id = settled["round_id"]
            report = reports_by_round[round_id]
            stored_result = dict(settled)
            stored_result.pop("round_id")
            write_json(attempt_root / round_id / "result.json", {
                "input": report["input"],
                "judge": report["judge"],
                "worksheet": report["worksheet"],
                "ledger": report["ledger"],
                "result": stored_result,
            })
            if progress:
                usage = (report["judge"] or {}).get("usage") or {}
                print(
                    "%s completion_score: %.6f (judge tokens in=%s out=%s cache=%s)"
                    % (
                        round_id,
                        settled["completion_score"],
                        usage.get("input_tokens", "-"),
                        usage.get("output_tokens", "-"),
                        usage.get("cache_read_tokens", "-"),
                    ),
                    flush=True,
                )

        judge_usage = aggregate_judge_usage(reports_by_round)
        if progress and judge_usage:
            print(
                "judge usage total: calls=%d input=%d output=%d cache=%d total=%d"
                % (
                    judge_usage["calls"],
                    judge_usage["input_tokens"],
                    judge_usage["output_tokens"],
                    judge_usage["cache_read_tokens"],
                    judge_usage["total_tokens"],
                ),
                flush=True,
            )

        # No cross-Round weighted total: each Round keeps its own completion rate.
        report = {
            "evaluation_id": evaluation_id,
            "case_id": state["case_id"],
            "run_id": state["run_id"],
            "difficulty": state["difficulty"],
            "rounds": rounds,
            "probes": merged_probes,
            "availability": merged_availability,
            "availability_mapping": availability_reuse,
            # Audit data: the Judge side's measured token consumption; not scored.
            "judge_usage": judge_usage,
        }
        write_json(attempt_root / "score.json", report)
        write_bindings(attempt_root / "bindings.json", bindings)
        require(
            workspace.evidence_fingerprint(run_root) == authoritative_fingerprint,
            "authoritative Run evidence was modified during evaluation; this result is void",
        )
        require(
            workspace.gt_fingerprint(case_root, case_manifest["gt_directory"])
            == authoritative_gt_fingerprint,
            "authoritative GT was modified during evaluation; this result is void",
        )
        status = {
            "evaluation_id": evaluation_id,
            "run_id": state["run_id"],
            "status": "accepted",
            "score_ref": "Evaluation/Attempts/%s/score.json" % evaluation_id,
            "bindings_ref": "Evaluation/Attempts/%s/bindings.json" % evaluation_id,
        }
        write_json(attempt_root / "status.json", status)
        write_json(evaluation_root / "latest_attempt.json", status)
        require(
            workspace.evidence_fingerprint(run_root) == authoritative_fingerprint,
            "authoritative Run evidence was modified during evaluation; this result is void",
        )
        require(
            workspace.gt_fingerprint(case_root, case_manifest["gt_directory"])
            == authoritative_gt_fingerprint,
            "authoritative GT was modified during evaluation; this result is void",
        )
        # This is the single authoritative publication commit.
        write_json(evaluation_root / "current.json", status)
    except BenchmarkError as exc:
        status = {
            "evaluation_id": evaluation_id,
            "run_id": state["run_id"],
            "status": "rejected",
            "message": str(exc),
        }
        write_json(attempt_root / "status.json", status)
        write_json(evaluation_root / "latest_attempt.json", status)
        raise BenchmarkError(
            "%s; rejected attempt saved to Evaluation/Attempts/%s"
            % (exc, evaluation_id)
        ) from None

    # Root copies are rebuildable conveniences.  Once current.json commits,
    # inability to refresh either copy must not turn a published attempt into a
    # reported evaluation failure.
    for path, value, writer in (
        (run_root / "score.json", report, write_json),
        (run_root / "Presentation" / "bindings.json", bindings, write_bindings),
    ):
        try:
            writer(path, value)
        except OSError as exc:
            warnings.warn(
                "evaluation was published, but convenience copy %s was not refreshed: %s"
                % (path, exc),
                RuntimeWarning,
                stacklevel=2,
            )
    return report


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Evaluate one completed benchmark Run")
    parser.add_argument("run_root", type=Path)
    parser.add_argument("--config", type=Path, default=Path("benchmark/common/config/api_request.json"))
    parser.add_argument("--executable")
    parser.add_argument("--model")
    parser.add_argument("--provider")
    parser.add_argument("--api-base")
    parser.add_argument("--api-key-env")
    parser.add_argument("--api-protocol")
    parser.add_argument("--profile")
    parser.add_argument("--reasoning-effort")
    parser.add_argument("--max-output-tokens", type=int)
    parser.add_argument("--context-window-tokens", type=int)
    parser.add_argument("--stream-idle-timeout", type=int)
    parser.add_argument("--timeout", type=float)
    parser.add_argument("--round-workers", type=int,
                        help="maximum concurrent DSH Round jobs; default: all Rounds")
    args = parser.parse_args(argv)
    try:
        config = load_runtime_config(args.config)["evaluator"]
        executable = dsh_adapter.resolve_executable(
            args.executable or config["executable"]
        )
        effective = {
            "model": args.model or config["model"],
            "provider": args.provider or config["provider"],
            "api_base": args.api_base or config["api_base"],
            "api_key_env": args.api_key_env or config["api_key_env"],
            "api_protocol": args.api_protocol or config["api_protocol"],
            "profile": args.profile or config["profile"],
            "reasoning_effort": (
                args.reasoning_effort or config["request"]["reasoning_effort"]
            ),
            "max_output_tokens": (
                args.max_output_tokens
                if args.max_output_tokens is not None
                else config["request"]["max_output_tokens"]
            ),
            "context_window_tokens": (
                args.context_window_tokens
                if args.context_window_tokens is not None
                else config["request"]["context_window_tokens"]
            ),
            "stream_idle_timeout_seconds": (
                args.stream_idle_timeout
                if args.stream_idle_timeout is not None
                else config["request"]["stream_idle_timeout_seconds"]
            ),
            "timeout_seconds": (
                args.timeout if args.timeout is not None else config["timeout_seconds"]
            ),
        }
        require_credential_environment(effective, "evaluator")
        evaluate_run(
            args.run_root, executable=executable, progress=True,
            max_round_workers=args.round_workers, **effective
        )
    except BenchmarkError as exc:
        print("evaluation rejected: %s" % exc)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
