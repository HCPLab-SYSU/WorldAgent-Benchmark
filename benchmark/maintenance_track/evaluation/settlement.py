#!/usr/bin/env python3
"""Layer two: deterministic settlement of temporal and causal logic.

The middle layer of the three-layer scoring model. This layer never calls a
model — what runs concurrently, in which order, and what must fire
immediately after what are all derived by the program from the bound trigger
positions.

    (1) event binding       LLM       one score per event node
    (2) temporal & causal   program   one score per CA/TM/CC   <- this module
    (3) contradiction probe LLM       one score per P

Relation failure semantics (confirmed): a missing node invalidates one or two
adjacent relations. For E001.A -> E001.B -> E001.C, a missing E001.B fails
both A->B and B->C; this is the intended behavior. The event nodes themselves
keep scoring independently — "skipped the middle step" and "did nothing"
must stay distinguishable, otherwise the gauge loses resolving power.
"""

from __future__ import annotations

import copy
import re
from typing import Any, Dict, List, Mapping, Sequence, Set, Tuple

from ..common import BenchmarkError, require


EVENT_NODE_PATTERN = re.compile(r"^E[0-9]{3}\.[1-9][0-9]*$")


def derive_event_steps(
    events: Mapping[str, Any],
    operations: Mapping[int, Mapping[str, Any]],
) -> Dict[str, Any]:
    """Derive each event's Step interval from its bound triggers.

    Steps are never reported by the model -- they are read off the operations
    the model bound to. An event with no binding has no interval.
    """
    result: Dict[str, Any] = {}
    for event_id, event in events.items():
        refs = event.get("trigger_refs") or []
        steps = []
        for reference in refs:
            operation = operations.get(reference["operation_sequence"])
            if operation is None:
                continue
            steps.append(operation["step_after"])
        matched = bool(event.get("behavior_matched")) and bool(event.get("result_matched"))
        result[event_id] = {
            "status": "satisfied" if (matched and steps) else "unsatisfied",
            "start_step": min(steps) if steps else None,
            "end_step": max(steps) if steps else None,
            "trigger_refs": list(refs),
            "reason": event.get("reason", ""),
        }
    return result


def apply_bundled_failures(
    events: Dict[str, Any], bundled_event_ids: Sequence[str]
) -> None:
    """A semantic macro covering several independent E nodes fails them all."""
    for event_id in bundled_event_ids:
        if event_id in events:
            events[event_id]["status"] = "unsatisfied"
            events[event_id]["reason"] = _append(
                events[event_id]["reason"],
                "one trigger bundled multiple independent event nodes",
            )


def settle_chain_order(
    current_event_ids: Sequence[str], all_events: Mapping[str, Any]
) -> Dict[str, Any]:
    """Score adjacent nodes in each E chain without changing factual E scores."""
    chains: Dict[str, List[Tuple[int, str]]] = {}
    for event_id in all_events:
        if EVENT_NODE_PATTERN.match(event_id):
            chain, number = event_id.split(".")
            chains.setdefault(chain, []).append((int(number), event_id))
    current = set(current_event_ids)
    results: Dict[str, Any] = {}
    for nodes in chains.values():
        nodes.sort()
        for (_earlier_number, earlier_id), (_later_number, later_id) in zip(
            nodes, nodes[1:]
        ):
            if later_id not in current:
                continue
            earlier = all_events[earlier_id]
            later = all_events[later_id]
            endpoints_hold = (
                earlier["status"] == "satisfied"
                and later["status"] == "satisfied"
            )
            ordered = bool(
                endpoints_hold and earlier["end_step"] < later["start_step"]
            )
            results["%s->%s" % (earlier_id, later_id)] = {
                "status": "passed" if ordered else "failed",
                "earlier": earlier_id,
                "later": later_id,
                "reason": (
                    "" if ordered else (
                        "endpoint event is absent"
                        if not endpoints_hold
                        else "event-chain order is not strictly increasing"
                    )
                ),
            }
    return results


def settle_causal(
    gt_causal: Mapping[str, Any],
    all_events: Mapping[str, Any],
) -> Dict[str, Any]:
    """CA: every authored cause must hold and precede the effect.

    CA is already an authored logical-causal edge.  DSH resolves the endpoint
    E nodes; the program then settles endpoint presence and order without a
    second, unverifiable model vote.  A missing joint cause fails the whole CA.
    """
    results: Dict[str, Any] = {}
    for causal_id, relation in gt_causal.items():
        causes = [all_events.get(value) for value in relation["causes"]]
        effect = all_events.get(relation["effect"])
        endpoints_hold = bool(
            effect
            and effect["status"] == "satisfied"
            and all(value and value["status"] == "satisfied" for value in causes)
        )
        ordered = endpoints_hold and all(
            value["end_step"] < effect["start_step"] for value in causes if value
        )
        passed = bool(ordered)
        reason = ""
        if not endpoints_hold:
            reason = _append(reason, "prerequisite or effect endpoints not satisfied")
        elif not ordered:
            reason = _append(reason, "not all causes precede the effect")
        results[causal_id] = {
            "status": "passed" if passed else "failed",
            "reason": reason,
        }
    return results


def settle_temporal(
    gt_temporal: Mapping[str, Any],
    all_events: Mapping[str, Any],
) -> Dict[str, Any]:
    """TM: after / immediately_after. No model involvement at all."""
    results: Dict[str, Any] = {}
    for temporal_id, relation in gt_temporal.items():
        earlier = all_events.get(relation["earlier"])
        later = all_events.get(relation["later"])
        passed = bool(
            earlier and later
            and earlier["status"] == "satisfied"
            and later["status"] == "satisfied"
        )
        reason = ""
        if not passed:
            reason = "endpoint events not satisfied"
        else:
            distance = later["start_step"] - earlier["end_step"]
            if relation["type"] == "after":
                passed = distance > 0
                if not passed:
                    reason = "the later node did not start after the earlier node ended"
            else:
                passed = distance == 1
                if not passed:
                    reason = "the later node is not in the Step right after the earlier node ends"
        results[temporal_id] = {"status": "passed" if passed else "failed", "reason": reason}
    return results


def settle_concurrency(
    gt_concurrency: Mapping[str, Any],
    all_events: Mapping[str, Any],
) -> Dict[str, Any]:
    """CC: starts_together / overlaps / ends_together over [start, end] intervals."""
    results: Dict[str, Any] = {}
    for concurrency_id, relation in gt_concurrency.items():
        endpoints = [
            all_events.get(event_id)
            for interval in (relation["first"], relation["second"])
            for event_id in interval
        ]
        passed = all(value and value["status"] == "satisfied" for value in endpoints)
        reason = "" if passed else "endpoint events not satisfied"
        if passed:
            first_start, first_end, second_start, second_end = endpoints
            first = (first_start["start_step"], first_end["end_step"])
            second = (second_start["start_step"], second_end["end_step"])
            if relation["type"] == "starts_together":
                passed = first[0] == second[0]
                reason = "" if passed else "the two intervals do not start in the same Step"
            elif relation["type"] == "ends_together":
                passed = first[1] == second[1]
                reason = "" if passed else "the two intervals do not end in the same Step"
            else:
                passed = max(first[0], second[0]) <= min(first[1], second[1])
                reason = "" if passed else "the two intervals share no Step"
        results[concurrency_id] = {"status": "passed" if passed else "failed", "reason": reason}
    return results


def settle_probes(
    gt_probes: Mapping[str, Any],
    semantic_probes: Mapping[str, Any],
) -> Dict[str, Any]:
    """P: one probe is always exactly one scored item, however many hits.

    status is produced by the program, not decided directly by the semantic
    judgment: as long as an entry violation or any violation exists, the probe
    is failed.
    """
    results: Dict[str, Any] = {}
    for probe_id in gt_probes:
        semantic = semantic_probes.get(probe_id, {})
        violations = list(semantic.get("violations", []))
        entry = semantic.get("entry_violation")
        failed = bool(entry) or bool(violations)
        results[probe_id] = {
            "status": "failed" if failed else "passed",
            "entry_violation": entry,
            "violations": violations,
            "reason": semantic.get("reason", ""),
        }
    return results


def settle_availability(
    semantic: Mapping[str, Any], audited: Mapping[str, Any]
) -> Tuple[Dict[str, Any], Dict[str, Any]]:
    """Settle typed A independently from E.

    Logic-A and Item-A are completion items. Type-A is retained as a mapping
    report only. No A result gates or changes the factual result of an E.
    """
    results: Dict[str, Any] = {}
    audit_results: Dict[str, Any] = {}
    bindings = audited.get("availability_bindings", {})
    usage_audits = audited.get("availability_usages", {})
    conflicts = audited.get("availability_reuse", {}).get(
        "conflicts_by_availability", {}
    )
    bundled = set(audited.get("bundled_event_ids", []))
    for availability_id, judgement in semantic.items():
        binding = bindings.get(availability_id, {})
        issues = list(binding.get("issues", []))
        if judgement["kind"] == "logic":
            usage = usage_audits.get(availability_id, {})
            issues.extend(usage.get("issues", []))
            affected = sorted(
                event_id
                for event_id, _detail in usage.get("usages", {}).items()
                if event_id in bundled
            )
            if affected:
                issues.append(
                    "usage depends on bundled macro events: %s" % affected
                )
        issues.extend(conflicts.get(availability_id, []))
        satisfied = bool(
            judgement["status"] == "satisfied"
            and binding.get("bound")
            and not issues
        )
        reason = judgement.get("reason", "")
        for issue in issues:
            reason = _append(reason, issue)
        result = {
            "kind": judgement["kind"],
            "status": "satisfied" if satisfied else "unsatisfied",
            "structure_ids": list(judgement["structure_ids"]),
            "usages": copy.deepcopy(judgement["usages"]),
            "reason": reason,
        }
        results[availability_id] = result
        audit_results[availability_id] = {
            **copy.deepcopy(dict(binding)),
            "kind": judgement["kind"],
            "status": result["status"],
            "issues": issues,
        }
    return results, audit_results


def _count(statuses: Sequence[str]) -> Dict[str, Any]:
    passed = sum(value in ("satisfied", "passed") for value in statuses)
    total = len(statuses)
    return {
        "passed": passed,
        "total": total,
        "score": passed / total if total else 1.0,
    }


def _score_round(result: Dict[str, Any]) -> None:
    """Write separate completion and relation metrics onto one Round result."""
    scored_availability = set(result.get("availability_score_ids", []))
    completion_sections: Dict[str, List[str]] = {
        "events": [value["status"] for value in result["events"].values()],
        "logic_availability": [
            value["status"]
            for availability_id, value in result["availability"].items()
            if availability_id in scored_availability and value["kind"] == "logic"
        ],
        "item_availability": [
            value["status"]
            for availability_id, value in result["availability"].items()
            if availability_id in scored_availability and value["kind"] == "item"
        ],
        "probes": [value["status"] for value in result["probes"].values()],
    }
    relation_sections: Dict[str, List[str]] = {
        section: [value["status"] for value in result[section].values()]
        for section in ("chain_order", "causal", "temporal", "concurrency")
    }
    completion = _count([
        status for statuses in completion_sections.values() for status in statuses
    ])
    relation = _count([
        status for statuses in relation_sections.values() for status in statuses
    ])
    result["completion_passed"] = completion["passed"]
    result["completion_total"] = completion["total"]
    result["completion_score"] = completion["score"]
    result["relation_passed"] = relation["passed"]
    result["relation_total"] = relation["total"]
    result["relation_score"] = relation["score"]
    result["score_breakdown"] = {
        "completion": {
            key: _count(value) for key, value in completion_sections.items()
        },
        "relation": {
            key: _count(value) for key, value in relation_sections.items()
        },
    }


def merge_availability_fragments(
    contracts: Mapping[str, Mapping[str, Any]],
    round_results: Sequence[Mapping[str, Any]],
) -> Tuple[List[Dict[str, Any]], Dict[str, Any]]:
    """Merge every global A after concurrent per-Round semantic judgement.

    A is authored once but may have later A->E usage fragments.  It contributes
    at most one completion item, placed in its final fragment Round so all
    earlier and later uses are known.  Every fragment must pass.  Logic-A and
    Type-A may map to several structures; Item-A must keep one global Item.
    Preloaded A and every Type-A remain visible in the report but are not scored.
    """
    supplied = [copy.deepcopy(dict(value)) for value in round_results]
    require(
        len(supplied) == len(contracts),
        "availability merge requires exactly one result for every Round contract",
    )
    by_round = {value.get("round_id"): value for value in supplied}
    require(
        len(by_round) == len(supplied) and set(by_round) == set(contracts),
        "availability merge Round ids do not match the evaluation contracts",
    )
    results = [by_round[round_id] for round_id in contracts]
    fragments: Dict[str, List[Tuple[str, Mapping[str, Any], Mapping[str, Any]]]] = {}
    for round_id, contract in contracts.items():
        result = by_round[round_id]
        local = result.get("availability", {})
        require(
            set(local) == set(contract["availability"]),
            "%s availability fragments do not match its contract" % round_id,
        )
        result["availability_score_ids"] = []
        for availability_id, value in local.items():
            fragments.setdefault(availability_id, []).append(
                (round_id, value, contract["availability"][availability_id])
            )

    merged: Dict[str, Any] = {}
    for availability_id, values in fragments.items():
        kinds = {definition["kind"] for _round_id, _value, definition in values}
        origins = {
            definition.get("origin_round_id", values[0][0])
            for _round_id, _value, definition in values
        }
        require(
            len(kinds) == 1 and len(origins) == 1,
            "%s changes kind or origin across fragments" % availability_id,
        )
        kind = next(iter(kinds))
        structure_ids = sorted({
            structure_id
            for _round_id, value, _definition in values
            for structure_id in value.get("structure_ids", [])
        })
        issues: List[str] = []
        concrete_generations: Set[Tuple[str, int, int]] = set()
        for round_id, value, _definition in values:
            if value.get("status") != "satisfied":
                issues.append("%s fragment is unsatisfied" % round_id)
            audit = by_round[round_id].get("availability_audit", {}).get(
                availability_id, {}
            )
            generations_by_id: Dict[str, List[Mapping[str, Any]]] = {
                structure_id: [generation]
                for structure_id, generation in audit.get("structures", {}).items()
            }
            if kind == "logic":
                for usage in audit.get("usage_structures", {}).values():
                    for structure_id, generations in usage.items():
                        generations_by_id.setdefault(structure_id, []).extend(generations)
            for structure_id, generations in generations_by_id.items():
                for generation in generations:
                    concrete_generations.add((
                        structure_id,
                        generation["generation"],
                        generation["created_at"],
                    ))
        if kind == "item":
            if len(structure_ids) != 1 or len(concrete_generations) != 1:
                issues.append(
                    "Item-A must map to one identical Item generation across all fragments"
                )
        status = "unsatisfied" if issues else "satisfied"
        owner_round_id, owner_value, _owner_definition = values[-1]
        scored = bool(
            kind in ("logic", "item")
            and any(
                definition.get("scored", False)
                for _round_id, _value, definition in values
            )
        )
        if issues:
            owner_value["status"] = "unsatisfied"
            for issue in issues:
                owner_value["reason"] = _append(owner_value.get("reason", ""), issue)
        if scored:
            by_round[owner_round_id]["availability_score_ids"].append(
                availability_id
            )
        merged[availability_id] = {
            "kind": kind,
            "status": status,
            "scored": scored,
            "owner_round_id": owner_round_id,
            "origin_round_id": next(iter(origins)),
            "fragment_rounds": [round_id for round_id, _value, _definition in values],
            "structure_ids": structure_ids,
            "structure_generations": [
                {
                    "structure_id": value[0],
                    "generation": value[1],
                    "created_at": value[2],
                }
                for value in sorted(concrete_generations)
            ],
            "reason": "；".join(issues),
        }

    for result in results:
        result["availability_score_ids"].sort()
        _score_round(result)
    return results, merged


def merge_probe_fragments(
    contracts: Mapping[str, Mapping[str, Any]],
    round_results: Sequence[Mapping[str, Any]],
) -> Tuple[List[Dict[str, Any]], Dict[str, Any]]:
    """Merge per-Round P judgements and place each global P score once.

    Every occurrence of a P ID is a Round-local audit fragment.  A global P
    fails when any fragment reports an entry violation or operation violation.
    Its single scored result is placed in the last Round that declares that P;
    earlier fragments remain available under ``probe_fragments`` but do not
    enter those Rounds' denominators.  ``operation_sequence`` is globally
    increasing, so it is also the deterministic key for violation de-duplication.
    """
    supplied: List[Dict[str, Any]] = [copy.deepcopy(dict(value)) for value in round_results]
    require(
        len(supplied) == len(contracts),
        "probe merge requires exactly one result for every Round contract",
    )
    supplied_by_round = {value.get("round_id"): value for value in supplied}
    require(
        len(supplied_by_round) == len(supplied)
        and set(supplied_by_round) == set(contracts),
        "probe merge Round ids do not match the case contract",
    )
    # Concurrent judges may finish out of order.  The public result always
    # follows the authored case order.
    results = [supplied_by_round[round_id] for round_id in contracts]
    by_round = {
        value["round_id"]: (index, value) for index, value in enumerate(results)
    }

    fragments: Dict[str, List[Tuple[str, Mapping[str, Any]]]] = {}
    owners: Dict[str, str] = {}
    for round_id, contract in contracts.items():
        _index, result = by_round[round_id]
        local = result.get("probes", {})
        require(
            set(local) == set(contract["probes"]),
            "%s probe fragments do not match its contract" % round_id,
        )
        result["probe_fragments"] = copy.deepcopy(local)
        result["probes"] = {}
        for probe_id, value in local.items():
            fragments.setdefault(probe_id, []).append((round_id, value))
            owners[probe_id] = round_id

    merged: Dict[str, Any] = {}
    for probe_id, values in fragments.items():
        entry_reasons = [
            "%s: %s" % (round_id, value["entry_violation"]["reason"])
            for round_id, value in values
            if value.get("entry_violation")
        ]
        violation_by_sequence: Dict[int, Dict[str, Any]] = {}
        reasons: List[str] = []
        for round_id, value in values:
            if value.get("reason"):
                reasons.append("%s: %s" % (round_id, value["reason"]))
            for violation in value.get("violations", []):
                sequence = violation["operation_sequence"]
                violation_by_sequence.setdefault(sequence, copy.deepcopy(violation))
        violations = [violation_by_sequence[key] for key in sorted(violation_by_sequence)]
        failed = bool(entry_reasons) or bool(violations)
        merged_value = {
            "status": "failed" if failed else "passed",
            "entry_violation": (
                {"reason": "；".join(entry_reasons)} if entry_reasons else None
            ),
            "violations": violations,
            "reason": "；".join(reasons),
            "fragment_rounds": [round_id for round_id, _value in values],
        }
        merged[probe_id] = merged_value
        by_round[owners[probe_id]][1]["probes"][probe_id] = copy.deepcopy(merged_value)

    for result in results:
        _score_round(result)
    return results, merged


def settle_round(
    gt: Mapping[str, Any],
    semantic: Mapping[str, Any],
    audited: Mapping[str, Any],
    operations: Mapping[int, Mapping[str, Any]],
    previous_events: Mapping[str, Any],
) -> Dict[str, Any]:
    """Settle one Round before global probe-fragment placement.

    Each global P is scored only in its final declaring Round. E, scored A and
    P form completion_score; chain order, CA, TM and CC form relation_score.
    """
    events = derive_event_steps(semantic["events"], operations)
    apply_bundled_failures(events, audited.get("bundled_event_ids", []))
    coverage = copy.deepcopy(dict(audited["coverage"]))
    matched_event_ids = sorted(
        event_id
        for event_id, event in events.items()
        if event["status"] == "satisfied"
    )
    coverage["matched_event_count"] = len(matched_event_ids)
    coverage["unmatched_event_ids"] = sorted(
        set(events) - set(matched_event_ids)
    )
    all_events: Dict[str, Any] = dict(previous_events)
    all_events.update(events)
    chain_order = settle_chain_order(list(events), all_events)
    availability, availability_audit = settle_availability(
        semantic["availability"], audited
    )
    causal = settle_causal(gt["causal"], all_events)
    temporal = settle_temporal(gt["temporal"], all_events)
    concurrency = settle_concurrency(gt["concurrency"], all_events)
    probes = settle_probes(gt["probes"], semantic["probes"])

    result = {
        "events": events,
        "availability": availability,
        "availability_audit": availability_audit,
        "availability_score_ids": [],
        "chain_order": chain_order,
        "causal": causal,
        "temporal": temporal,
        "concurrency": concurrency,
        "probes": probes,
        "coverage": coverage,
    }
    _score_round(result)
    return result


def _append(current: str, addition: str) -> str:
    current = str(current or "").strip()
    return "%s；%s" % (current, addition) if current else addition
