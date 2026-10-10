#!/usr/bin/env python3
"""Structure and reference validation for the prefilled ``worksheet.yaml``.

The sheet the DSH fills in must pass this layer before deterministic
settlement. Validation only covers structure, types and reference legality;
semantic correctness is the ledger.py ledger invariants' responsibility.

Design constraints (from the design discussion):

- No model self-reported confidence field. Confidence is decided by external
  review, never self-declared by the model — a model can freely report every
  "not found" as "confirmed absent".
- A items accept only structure ID lists, never an operation_sequence given
  directly by the model. The available times and the concrete structures are
  derived by the program from Initial and the construction Log.
- Event bindings accept only references pointing at real accepted
  commit_step triggers.
"""

from __future__ import annotations

from typing import Any, Dict, Mapping, Optional, Sequence, Set, Tuple

from ..common import BenchmarkError, require, require_exact_keys, require_mapping


TRIGGER_DISPOSITION = ("event", "neutral", "bundled")


def _require_bool(value: Any, label: str) -> bool:
    require(isinstance(value, bool), "%s must be a boolean" % label)
    return value


def _require_int(value: Any, label: str) -> int:
    require(
        isinstance(value, int) and not isinstance(value, bool),
        "%s must be an integer" % label,
    )
    return value


def _require_str(value: Any, label: str) -> str:
    require(isinstance(value, str), "%s must be a string" % label)
    return value


def _require_list(value: Any, label: str) -> list:
    require(isinstance(value, list), "%s must be an array" % label)
    return value


def validate_trigger_ref(value: Any, label: str) -> Tuple[int, int]:
    reference = require_mapping(value, label)
    require_exact_keys(reference, ("operation_sequence", "trigger_index"), label)
    sequence = _require_int(reference["operation_sequence"], "%s.operation_sequence" % label)
    index = _require_int(reference["trigger_index"], "%s.trigger_index" % label)
    require(sequence > 0, "%s.operation_sequence must be positive" % label)
    require(index >= 0, "%s.trigger_index must not be negative" % label)
    return (sequence, index)


def validate_compact_trigger_ref(value: Any, label: str) -> Tuple[int, int]:
    """Read the worksheet's compact ``operation_sequence:trigger_index`` form."""
    text = _require_str(value, label)
    parts = text.split(":")
    require(
        len(parts) == 2 and parts[0].isdigit() and parts[1].isdigit(),
        "%s must use the form operation_sequence:trigger_index" % label,
    )
    sequence, index = int(parts[0]), int(parts[1])
    require(sequence > 0, "%s operation_sequence must be positive" % label)
    require(index >= 0, "%s trigger_index must not be negative" % label)
    return sequence, index


def validate_events(
    value: Any,
    gt_event_ids: Sequence[str],
    available_triggers: Set[Tuple[int, int]],
) -> Dict[str, Any]:
    """Validate the event binding block.

    Every GT event node must appear exactly once. A node that the model judges
    absent carries an empty trigger_refs list -- we deliberately do NOT ask the
    model to distinguish "confirmed absent" from "no binding found", because a
    model can report either as the other and the distinction is unverifiable.
    """
    events = require_mapping(value, "events")
    expected = set(gt_event_ids)
    require(
        set(events) == expected,
        "events must cover exactly the GT event nodes; missing=%s unexpected=%s"
        % (sorted(expected - set(events)), sorted(set(events) - expected)),
    )
    result: Dict[str, Any] = {}
    for event_id, raw in events.items():
        label = "events.%s" % event_id
        item = require_mapping(raw, label)
        require_exact_keys(
            item,
            ("behavior_matched", "result_matched", "trigger_refs", "reason"),
            label,
        )
        behavior = _require_bool(item["behavior_matched"], "%s.behavior_matched" % label)
        outcome = _require_bool(item["result_matched"], "%s.result_matched" % label)
        refs = _require_list(item["trigger_refs"], "%s.trigger_refs" % label)
        seen: Set[Tuple[int, int]] = set()
        bound = []
        for index, raw_ref in enumerate(refs):
            key = validate_compact_trigger_ref(
                raw_ref, "%s.trigger_refs[%d]" % (label, index)
            )
            require(key not in seen, "%s repeats trigger %s:%s" % (label, key[0], key[1]))
            require(
                key in available_triggers,
                "%s references trigger %s:%s which is not an accepted commit_step trigger"
                % (label, key[0], key[1]),
            )
            seen.add(key)
            bound.append({"operation_sequence": key[0], "trigger_index": key[1]})
        if behavior and outcome:
            require(bound, "%s is matched but binds no trigger" % label)
        result[event_id] = {
            "behavior_matched": behavior,
            "result_matched": outcome,
            "trigger_refs": bound,
            "reason": _require_str(item["reason"], "%s.reason" % label),
        }
    return result


def validate_availability(
    value: Any,
    gt_availability: Mapping[str, Any],
    gt_events: Mapping[str, Any],
    constructed_ids: Mapping[str, int],
) -> Dict[str, Any]:
    """Validate the availability block.

    The model reports WHICH structures satisfy each A, never WHEN or WHICH
    lifecycle generation. The program later binds those IDs to the concrete
    generations that coexist at the A's first usable event/boundary and checks
    their ``[created_at, deleted_at)`` intervals at every referring event. A
    ``kind`` is prefilled from the author contract. Logic-A lists every
    semantically valid implementation candidate and, per A->E usage edge, the
    subset actually used by that event. Item-A and Type-A have no usages.
    Semantic fitness remains DSH's judgement; this function only validates the
    closed form and real namespaced references.
    """
    availability = require_mapping(value, "availability")
    expected = set(gt_availability)
    require(
        set(availability) == expected,
        "availability must cover exactly the GT A items; missing=%s unexpected=%s"
        % (sorted(expected - set(availability)), sorted(set(availability) - expected)),
    )
    result: Dict[str, Any] = {}
    for availability_id, raw in availability.items():
        label = "availability.%s" % availability_id
        item = require_mapping(raw, label)
        require_exact_keys(
            item, ("kind", "status", "structure_ids", "usages", "reason"), label
        )
        kind = _require_str(item["kind"], "%s.kind" % label)
        expected_kind = gt_availability[availability_id]["kind"]
        require(
            kind == expected_kind,
            "%s.kind is prefilled and must remain %r" % (label, expected_kind),
        )
        status = _require_str(item["status"], "%s.status" % label)
        require(status in ("satisfied", "unsatisfied"), "%s.status is invalid" % label)
        raw_ids = _require_list(item["structure_ids"], "%s.structure_ids" % label)
        structure_ids = []
        for index, raw_id in enumerate(raw_ids):
            structure_id = _require_str(raw_id, "%s.structure_ids[%d]" % (label, index))
            namespace, separator, identifier = structure_id.partition(":")
            require(
                separator == ":" and namespace == kind and bool(identifier),
                "%s must use the namespaced form %s:<id>"
                % ("%s.structure_ids[%d]" % (label, index), kind),
            )
            require(
                structure_id not in structure_ids,
                "%s repeats structure %s" % (label, structure_id),
            )
            require(
                structure_id in constructed_ids,
                "%s references structure %s which was never constructed or preset"
                % (label, structure_id),
            )
            structure_ids.append(structure_id)
        raw_usages = require_mapping(item["usages"], "%s.usages" % label)
        usages: Dict[str, list] = {}
        expected_usage_events = {
            event_id
            for event_id, definition in gt_events.items()
            if availability_id in definition.get("availability", [])
        }
        if kind == "logic":
            require(
                set(raw_usages) == expected_usage_events,
                "%s.usages must cover exactly its A->E edges; missing=%s unexpected=%s"
                % (
                    label,
                    sorted(expected_usage_events - set(raw_usages)),
                    sorted(set(raw_usages) - expected_usage_events),
                ),
            )
            for event_id, raw_ids_for_event in raw_usages.items():
                usage_label = "%s.usages.%s" % (label, event_id)
                ids_for_event = _require_list(raw_ids_for_event, usage_label)
                seen_usage: Set[str] = set()
                usages[event_id] = []
                for index, raw_id in enumerate(ids_for_event):
                    structure_id = _require_str(
                        raw_id, "%s[%d]" % (usage_label, index)
                    )
                    require(
                        structure_id.startswith("logic:")
                        and structure_id in constructed_ids,
                        "%s[%d] must reference a constructed logic:<id>"
                        % (usage_label, index),
                    )
                    require(
                        structure_id in structure_ids,
                        "%s[%d] must also appear in structure_ids"
                        % (usage_label, index),
                    )
                    require(
                        structure_id not in seen_usage,
                        "%s repeats structure %s" % (usage_label, structure_id),
                    )
                    seen_usage.add(structure_id)
                    usages[event_id].append(structure_id)
        else:
            require(not raw_usages, "%s.usages must be {} for %s-A" % (label, kind))
        if status == "satisfied":
            if kind == "item":
                require(
                    len(structure_ids) == 1,
                    "%s is satisfied but Item-A must contain exactly one Item" % label,
                )
            else:
                require(
                    bool(structure_ids),
                    "%s is satisfied but lists no %s" % (label, kind),
                )
        result[availability_id] = {
            "kind": kind,
            "status": status,
            "structure_ids": structure_ids,
            "usages": usages,
            "reason": _require_str(item["reason"], "%s.reason" % label),
        }
    return result


def validate_probes(
    value: Any,
    gt_probe_ids: Sequence[str],
    scopes: Mapping[str, Tuple[int, int]],
    content_operations: Optional[Set[int]] = None,
) -> Dict[str, Any]:
    """Validate the probe block. One P is always exactly one scored item.

    The protocol is deliberately minimal. This does **not** ask the semantic
    judgment to restate which operations it checked: a complete "checked
    ordinals" list only proves it emitted a list that looks complete, not that
    it actually read each item. That would be unverifiable self-declaration
    with no audit value.

    The deterministic boundary that remains: every violation must point at a
    **valid content operation** within scope. round_end, run_end, queries and
    rejected operations are not valid content operations and cannot serve as
    violation evidence — the program can verify this independently, so it
    must.

    An evidence array is not accepted either. operation_sequence is only an
    index into the Log; to recheck, open the corresponding operation directly —
    the model does not need to restate the evidence content.
    """
    probes = require_mapping(value, "probes")
    expected = set(gt_probe_ids)
    require(
        set(probes) == expected,
        "probes must cover exactly the GT probes settled this Round; missing=%s unexpected=%s"
        % (sorted(expected - set(probes)), sorted(set(probes) - expected)),
    )
    result: Dict[str, Any] = {}
    for probe_id, raw in probes.items():
        label = "probes.%s" % probe_id
        item = require_mapping(raw, label)
        require_exact_keys(item, ("entry_violation", "violations", "reason"), label)
        start, end = scopes[probe_id]
        entry = item["entry_violation"]
        if entry is not None:
            entry = {"reason": _require_str(entry, "%s.entry_violation" % label)}
        violations = []
        seen: Set[int] = set()
        raw_violations = require_mapping(item["violations"], "%s.violations" % label)
        for key, raw_reason in raw_violations.items():
            violation_label = "%s.violations.%s" % (label, key)
            require(
                isinstance(key, str) and key.startswith("op_") and key[3:].isdigit(),
                "%s must use an op_<operation_sequence> key" % violation_label,
            )
            sequence = int(key[3:])
            require(sequence > 0, "%s sequence must be positive" % violation_label)
            require(
                start <= sequence <= end,
                "%s is outside the probe scope [%d, %d]" % (violation_label, start, end),
            )
            if content_operations is not None:
                require(
                    sequence in content_operations,
                    "%s points at operation %d, which is not a valid content "
                    "operation (queries, rejected operations and pure control "
                    "operations cannot be probe violations)"
                    % (violation_label, sequence),
                )
            require(sequence not in seen, "%s repeats operation %d" % (violation_label, sequence))
            seen.add(sequence)
            violations.append({
                "operation_sequence": sequence,
                "reason": _require_str(raw_reason, violation_label),
            })
        result[probe_id] = {
            "entry_violation": entry,
            "violations": violations,
            "reason": _require_str(item["reason"], "%s.reason" % label),
        }
    return result


def validate_trigger_dispositions(
    value: Any,
    available_triggers: Set[Tuple[int, int]],
    gt_event_ids: Sequence[str],
    events: Mapping[str, Any],
) -> Dict[Tuple[int, int], Dict[str, Any]]:
    """Validate the explicit disposition of every accepted trigger.

    Invariant 1 requires that no accepted trigger is silently ignored: each is
    either claimed by exactly one event node or explicitly marked neutral.
    """
    entries = require_mapping(value, "trigger_dispositions")
    claimants_by_trigger: Dict[Tuple[int, int], Set[str]] = {}
    for event_id, event in events.items():
        for reference in event["trigger_refs"]:
            key = (reference["operation_sequence"], reference["trigger_index"])
            claimants_by_trigger.setdefault(key, set()).add(event_id)
    expected_keys = {
        "ref_%09d_%03d" % key for key in available_triggers
    }
    require(
        set(entries) == expected_keys,
        "trigger_dispositions must retain exactly the prefilled rows; missing=%s unexpected=%s"
        % (sorted(expected_keys - set(entries)), sorted(set(entries) - expected_keys)),
    )
    result: Dict[Tuple[int, int], Dict[str, Any]] = {}
    for entry_key, raw in entries.items():
        require(
            isinstance(entry_key, str) and entry_key.startswith("ref_"),
            "trigger_dispositions keys must use the prefilled ref_ form",
        )
        label = "trigger_dispositions.%s" % entry_key
        item = require_mapping(raw, label)
        require_exact_keys(
            item,
            ("operation_sequence", "trigger_index", "disposition", "event_ids"),
            label,
        )
        key = validate_trigger_ref(
            {
                "operation_sequence": item["operation_sequence"],
                "trigger_index": item["trigger_index"],
            },
            label,
        )
        require(
            entry_key == "ref_%09d_%03d" % key,
            "%s key does not match its operation_sequence and trigger_index" % label,
        )
        require(key in available_triggers, "%s references an unknown trigger" % label)
        require(key not in result, "%s duplicates trigger %s:%s" % (label, key[0], key[1]))
        disposition = _require_str(item["disposition"], "%s.disposition" % label)
        require(disposition in TRIGGER_DISPOSITION, "%s.disposition is invalid" % label)
        raw_event_ids = _require_list(item["event_ids"], "%s.event_ids" % label)
        event_ids = []
        for index, raw_event_id in enumerate(raw_event_ids):
            event_id = _require_str(raw_event_id, "%s.event_ids[%d]" % (label, index))
            require(event_id in gt_event_ids, "%s references unknown event %s" % (label, event_id))
            require(event_id not in event_ids, "%s repeats event %s" % (label, event_id))
            event_ids.append(event_id)
        if disposition == "event":
            require(len(event_ids) == 1, "%s.event_ids must contain exactly one E" % label)
        elif disposition == "bundled":
            require(
                len(event_ids) >= 2,
                "%s.event_ids must contain at least two E nodes when bundled" % label,
            )
            claimants = claimants_by_trigger.get(key, set())
            require(
                set(event_ids) == claimants,
                "%s.event_ids must equal all E nodes whose trigger_refs cite this "
                "bundled trigger; expected=%s got=%s"
                % (label, sorted(claimants), sorted(event_ids)),
            )
        else:
            require(not event_ids, "%s.event_ids must be [] when neutral" % label)
        result[key] = {"disposition": disposition, "event_ids": event_ids}
    require(
        set(result) == available_triggers,
        "every accepted trigger must be disposed; missing=%s"
        % sorted("%s:%s" % key for key in sorted(available_triggers - set(result))),
    )
    return result


def validate_worksheet(
    document: Any,
    gt: Mapping[str, Any],
    available_triggers: Set[Tuple[int, int]],
    constructed_ids: Mapping[str, int],
    probe_scopes: Mapping[str, Tuple[int, int]],
    disposable_triggers: Optional[Set[Tuple[int, int]]] = None,
    round_id: Optional[str] = None,
    content_operations: Optional[Set[int]] = None,
) -> Dict[str, Any]:
    """Validate a whole filled worksheet for one Round.

    available_triggers and disposable_triggers both contain only **this
    Round's** accepted triggers: the current Round settles only the nodes this
    Round's GT declares, so binding to an earlier Round's trigger means
    claiming new credit from old evidence. Earlier Rounds' event results take
    part in the cross-Round relation settlement; an existing A reused this
    Round is audited again in a new shard holding only this Round's A->E usage
    edges, so earlier Judges are never required to foresee the future.

    If round_id is given it must match exactly — when the declared Round and
    the actually evaluated Round disagree, the later per-Round judgments
    silently misalign.
    """
    value = require_mapping(document, "worksheet")
    require_exact_keys(
        value,
        ("round_id", "events", "availability", "probes", "trigger_dispositions"),
        "worksheet",
    )
    declared = _require_str(value["round_id"], "round_id")
    if round_id is not None:
        require(
            declared == round_id,
            "round_id must be %r for this evaluation, got %r" % (round_id, declared),
        )
    events = validate_events(
        value["events"], list(gt["events"]), available_triggers
    )
    trigger_dispositions = validate_trigger_dispositions(
        value["trigger_dispositions"],
        available_triggers if disposable_triggers is None else disposable_triggers,
        list(gt["events"]),
        events,
    )
    return {
        "round_id": declared,
        "events": events,
        "availability": validate_availability(
            value["availability"], gt["availability"], gt["events"], constructed_ids
        ),
        "probes": validate_probes(
            value["probes"], list(gt["probes"]), probe_scopes, content_operations
        ),
        "trigger_dispositions": trigger_dispositions,
    }
