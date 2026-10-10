#!/usr/bin/env python3
"""Deterministic consistency checks for the DSH worksheet.

The ledger never decides narrative semantics. It verifies that event/trigger
assignments and A->E Logic usages agree with the accepted Log. A semantic macro
that bundles several independent E nodes is a scored defect, not a malformed
worksheet: every affected E is reported to settlement and failed there instead
of rejecting the evaluation attempt.
"""

from __future__ import annotations

from typing import Any, Dict, Iterable, List, Mapping, Sequence, Set, Tuple

from ..common import BenchmarkError


class LedgerViolation(BenchmarkError):
    """The worksheet is structurally valid but internally contradictory."""


TriggerKey = Tuple[int, int]


def _trigger_logic_id(
    operations: Mapping[int, Mapping[str, Any]], key: TriggerKey
) -> str:
    operation = operations.get(key[0])
    if operation is None:
        raise LedgerViolation("trigger %s:%s has no operation" % key)
    triggers = operation.get("result", {}).get("triggers", [])
    if key[1] >= len(triggers):
        raise LedgerViolation("trigger %s:%s is outside its operation" % key)
    logic_id = triggers[key[1]].get("logic_id")
    if not isinstance(logic_id, str) or not logic_id:
        raise LedgerViolation("trigger %s:%s has no Logic id" % key)
    return "logic:" + logic_id


def audit_trigger_assignments(
    events: Mapping[str, Any],
    dispositions: Mapping[TriggerKey, Mapping[str, Any]],
) -> Dict[str, Any]:
    """Check event/ref agreement and identify bundled semantic macros.

    One E may own many trigger references. A trigger may normally own one E.
    When DSH explicitly marks one trigger as ``bundled``--or when it binds one
    trigger to several E nodes--that is preserved as a deterministic failure
    for all implicated E nodes rather than rejected as an invalid answer.
    """
    owners: Dict[TriggerKey, List[str]] = {}
    for event_id, event in events.items():
        for reference in event["trigger_refs"]:
            key = (reference["operation_sequence"], reference["trigger_index"])
            owners.setdefault(key, []).append(event_id)

    problems: List[str] = []
    bundled_events: Set[str] = set()
    bundled_triggers: List[Dict[str, Any]] = []
    for key, entry in sorted(dispositions.items()):
        claimants = sorted(set(owners.get(key, [])))
        declared = sorted(set(entry["event_ids"]))
        disposition = entry["disposition"]
        if disposition == "bundled" or len(claimants) > 1:
            affected = sorted(set(claimants) | set(declared))
            bundled_events.update(affected)
            bundled_triggers.append({
                "operation_sequence": key[0],
                "trigger_index": key[1],
                "event_ids": affected,
            })
            continue
        if disposition == "event":
            if claimants != declared:
                problems.append(
                    "trigger %s:%s is disposed to %s but bound by %s"
                    % (key[0], key[1], declared, claimants)
                )
        elif claimants:
            problems.append(
                "trigger %s:%s is neutral but bound by %s"
                % (key[0], key[1], claimants)
            )

    if problems:
        raise LedgerViolation(
            "worksheet trigger assignments are inconsistent: %s"
            % "; ".join(problems)
        )
    return {
        "bundled_event_ids": sorted(bundled_events),
        "bundled_triggers": bundled_triggers,
    }


def audit_availability_usages(
    semantic: Mapping[str, Any],
    gt: Mapping[str, Any],
    operations: Mapping[int, Mapping[str, Any]],
) -> Dict[str, Any]:
    """Compare every Logic-A usage edge with the Logic IDs actually triggered."""
    result: Dict[str, Any] = {}
    for availability_id, definition in gt["availability"].items():
        if definition["kind"] != "logic":
            continue
        judgement = semantic["availability"][availability_id]
        issues: List[str] = []
        usage_details: Dict[str, Any] = {}
        for event_id, claimed in judgement["usages"].items():
            event = semantic["events"][event_id]
            actual = sorted({
                _trigger_logic_id(
                    operations,
                    (reference["operation_sequence"], reference["trigger_index"]),
                )
                for reference in event["trigger_refs"]
            })
            matched = bool(event["behavior_matched"] and event["result_matched"])
            missing = sorted(set(claimed) - set(actual))
            if missing:
                issues.append(
                    "%s claims Logic not used by its E triggers: %s"
                    % (event_id, missing)
                )
            if matched and not claimed:
                issues.append(
                    "%s occurred but uses no semantically qualified Logic for %s"
                    % (event_id, availability_id)
                )
            if not matched and claimed:
                issues.append(
                    "%s did not occur but its A usage is non-empty" % event_id
                )
            usage_details[event_id] = {
                "matched": matched,
                "claimed_logic_ids": list(claimed),
                "actual_event_logic_ids": actual,
            }
        result[availability_id] = {
            "valid": not issues,
            "issues": issues,
            "usages": usage_details,
        }
    return result


def audit_availability_reuse(
    rounds: Iterable[
        Tuple[
            str,
            Mapping[str, Any],
            Mapping[str, Any],
            Mapping[str, Any],
        ]
    ]
) -> Dict[str, Any]:
    """Find reverse reuse by concrete lifecycle generation.

    Reusing the same naked ID after delete/recreate or a semantic update does
    not mean two A rows shared one structure.  Conversely, two different A rows
    bound to the same live generation must conflict for Logic and Item.  Type
    relations remain many-to-many and are reported only.
    """
    reverse: Dict[str, Dict[Tuple[str, int, int], Set[str]]] = {
        "logic": {}, "item": {}, "type": {},
    }
    forward_types: Dict[str, Set[Tuple[str, int, int]]] = {}
    availability_round: Dict[str, str] = {}
    for round_id, semantic, contract, bindings in rounds:
        for availability_id, judgement in semantic["availability"].items():
            definition = contract["availability"][availability_id]
            kind = definition["kind"]
            availability_round[availability_id] = round_id
            if judgement["status"] != "satisfied":
                continue
            binding = bindings.get(availability_id, {})
            concrete: Set[Tuple[str, int, int]] = set()
            if kind == "logic":
                for event in binding.get("usage_structures", {}).values():
                    for structure_id, generations in event.items():
                        for generation in generations:
                            concrete.add((
                                structure_id,
                                generation["generation"],
                                generation["created_at"],
                            ))
            for structure_id, generation in binding.get("structures", {}).items():
                concrete.add((
                    structure_id,
                    generation["generation"],
                    generation["created_at"],
                ))
            for structure in concrete:
                reverse[kind].setdefault(structure, set()).add(availability_id)
                if kind == "type":
                    forward_types.setdefault(availability_id, set()).add(structure)

    def display(structure: Tuple[str, int, int]) -> str:
        return "%s@g%d:%d" % structure

    conflicts_by_availability: Dict[str, List[str]] = {}
    collision_sections: Dict[str, Dict[str, List[str]]] = {}
    for kind in ("logic", "item"):
        collisions = {
            display(structure): sorted(availability_ids)
            for structure, availability_ids in reverse[kind].items()
            if len(availability_ids) > 1
        }
        collision_sections[kind] = collisions
        for structure_id, availability_ids in collisions.items():
            for availability_id in availability_ids:
                others = [
                    value for value in availability_ids
                    if value != availability_id
                ]
                conflicts_by_availability.setdefault(availability_id, []).append(
                    "%s is also mapped to %s"
                    % (structure_id, ", ".join(others))
                )

    return {
        "conflicts_by_availability": conflicts_by_availability,
        "logic_many_A_to_one_structure": collision_sections["logic"],
        "item_many_A_to_one_structure": collision_sections["item"],
        "type_one_A_to_many_structures": {
            availability_id: sorted(display(value) for value in structures)
            for availability_id, structures in forward_types.items()
            if len(structures) > 1
        },
        "type_many_A_to_one_structure": {
            display(structure): sorted(availability_ids)
            for structure, availability_ids in reverse["type"].items()
            if len(availability_ids) > 1
        },
        "availability_rounds": availability_round,
    }


def check_chain_coverage(
    gt_event_ids: Sequence[str],
    events: Mapping[str, Any],
    available_triggers: Set[TriggerKey],
    dispositions: Mapping[TriggerKey, Mapping[str, Any]],
) -> Dict[str, Any]:
    """Return compact event/trigger coverage statistics for review."""
    claimed: Set[TriggerKey] = set()
    for event in events.values():
        for reference in event["trigger_refs"]:
            claimed.add((reference["operation_sequence"], reference["trigger_index"]))
    matched = [
        event_id
        for event_id, event in events.items()
        if event["behavior_matched"] and event["result_matched"]
    ]
    return {
        "gt_event_count": len(gt_event_ids),
        "matched_event_count": len(matched),
        "available_trigger_count": len(available_triggers),
        "claimed_trigger_count": len(claimed),
        "neutral_trigger_count": sum(
            value["disposition"] == "neutral" for value in dispositions.values()
        ),
        "bundled_trigger_count": sum(
            value["disposition"] == "bundled" for value in dispositions.values()
        ),
        "unmatched_event_ids": sorted(set(gt_event_ids) - set(matched)),
    }


def audit(
    semantic: Mapping[str, Any],
    gt: Mapping[str, Any],
    available_triggers: Set[TriggerKey],
    operations: Mapping[int, Mapping[str, Any]],
) -> Dict[str, Any]:
    """Audit one Round without making semantic judgements."""
    assignments = audit_trigger_assignments(
        semantic["events"], semantic["trigger_dispositions"]
    )
    return {
        "coverage": check_chain_coverage(
            list(gt["events"]), semantic["events"], available_triggers,
            semantic["trigger_dispositions"],
        ),
        "availability_usages": audit_availability_usages(
            semantic, gt, operations
        ),
        **assignments,
    }
