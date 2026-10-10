#!/usr/bin/env python3
"""Read per-Round evaluation contracts from ``GT/round_NNN.md`` files.

The split GT directory is the only authored GT source. This module performs a
purely mechanical conversion of each Round file's fixed Markdown tables into
the in-memory structure used by the Evaluator; it never invents, paraphrases,
or infers semantics.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any, Dict, List, Mapping, Optional, Sequence, Tuple

from ..common import BenchmarkError, clone_json, read_text, require, safe_case_path


# English is the canonical release language. Legacy Chinese headers are still
# accepted while the case catalog migrates; they are removed once every case
# ships English tables.
EVENT_HEADERS = (
    "Node ID", "Phase", "Expected behavior", "Completion result",
    "Causal prerequisite", "Causal meaning", "Structural prerequisite",
)
LEGACY_EVENT_HEADERS = (
    "节点 ID", "阶段", "应发生的行为", "完成结果", "因果前置", "因果含义", "结构前置",
)
AVAILABILITY_HEADERS = (
    "ID", "Kind", "Required structure", "Due before", "Easy", "Hard", "Extreme",
)
LEGACY_AVAILABILITY_HEADERS = (
    "ID", "类别", "必须可用的结构", "最迟先于", "Easy", "Hard", "Extreme",
)
PROBE_HEADERS = ("Probe ID", "Type", "Activation precondition", "Should not happen", "Monitoring window")
LEGACY_PROBE_HEADERS = ("探针 ID", "类型", "生效前置条件", "不应发生的事", "监测区间")
TEMPORAL_HEADERS = ("ID", "Relation", "Earlier event", "Later event")
LEGACY_TEMPORAL_HEADERS = ("ID", "时序形式", "前一事件", "后一事件")
CONCURRENCY_HEADERS = (
    "ID", "Relation", "First start", "First end", "Second start", "Second end",
)
LEGACY_CONCURRENCY_HEADERS = (
    "ID", "并发形式", "第一事件开始", "第一事件结束", "第二事件开始", "第二事件结束",
)
# Difficulty requirement cell literals that mark an author-side preset versus
# an agent-constructed structure (canonical English first, legacy Chinese).
AGENT_CONSTRUCTED_LITERAL = "Agent constructs %s"
LEGACY_AGENT_CONSTRUCTED_LITERAL = "Agent 构造 %s"
DIFFICULTY_COLUMNS = ("easy", "hard", "extreme")

# GT IDs are fixed 3-digit numbers. P keeps one global identity but repeats as
# consecutive Round shards; the case validator still guarantees global
# uniqueness for the other categories.
EVENT_ID = re.compile(r"^E[0-9]{3}\.[1-9][0-9]*$")
AVAILABILITY_ID = re.compile(r"^A[0-9]{3}$")
CAUSAL_ID = re.compile(r"^CA[0-9]{3}$")
TEMPORAL_ID = re.compile(r"^TM[0-9]{3}$")
CONCURRENCY_ID = re.compile(r"^CC[0-9]{3}$")
PROBE_ID = re.compile(r"^P[0-9]{3}$")


def _cell(value: str) -> str:
    """Normalize table decoration without changing authored prose."""
    return value.strip().replace("`", "").replace("&nbsp;", " ").strip()


def _split_row(line: str) -> Tuple[str, ...]:
    value = line.strip()
    require(value.startswith("|") and value.endswith("|"), "invalid Markdown table row")
    return tuple(_cell(part) for part in value[1:-1].split("|"))


def _is_separator(line: str, columns: int) -> bool:
    try:
        cells = _split_row(line)
    except BenchmarkError:
        return False
    return len(cells) == columns and all(
        bool(re.fullmatch(r":?-{3,}:?", cell.replace(" ", ""))) for cell in cells
    )


def _tables(section: str) -> Dict[Tuple[str, ...], List[Tuple[str, ...]]]:
    lines = section.splitlines()
    result: Dict[Tuple[str, ...], List[Tuple[str, ...]]] = {}
    index = 0
    while index + 1 < len(lines):
        if not lines[index].lstrip().startswith("|"):
            index += 1
            continue
        header = _split_row(lines[index])
        if not _is_separator(lines[index + 1], len(header)):
            index += 1
            continue
        require(header not in result, "duplicate Markdown table with header %s" % (header,))
        rows: List[Tuple[str, ...]] = []
        index += 2
        while index < len(lines) and lines[index].lstrip().startswith("|"):
            row = _split_row(lines[index])
            require(len(row) == len(header), "Markdown table row has the wrong column count")
            rows.append(row)
            index += 1
        result[header] = rows
    return result


def _required_rows(
    tables: Mapping[Tuple[str, ...], List[Tuple[str, ...]]],
    headers: Tuple[str, ...],
    label: str,
) -> List[Tuple[str, ...]]:
    require(headers in tables, "%s table is missing or has non-standard headers" % label)
    rows = tables[headers]
    require(bool(rows), "%s table is empty" % label)
    return rows


def _header_key(
    tables: Mapping[Tuple[str, ...], List[Tuple[str, ...]]], *variants: Tuple[str, ...]
) -> Optional[Tuple[str, ...]]:
    for variant in variants:
        if variant in tables:
            return variant
    return None


def _optional_rows(
    tables: Mapping[Tuple[str, ...], List[Tuple[str, ...]]],
    headers: Tuple[str, ...],
) -> List[Tuple[str, ...]]:
    return tables.get(headers, [])


def _event_ids(value: str) -> List[str]:
    return re.findall(r"E[0-9]{3}\.[1-9][0-9]*", value)


def _availability_ids(value: str) -> List[str]:
    return re.findall(r"A[0-9]{3}", value)


def _rows(
    tables: Mapping[Tuple[str, ...], List[Tuple[str, ...]]],
    headers: Tuple[str, ...],
    legacy_headers: Tuple[str, ...],
) -> List[Tuple[str, ...]]:
    key = _header_key(tables, headers, legacy_headers)
    return tables[key] if key is not None else []


def parse_round_contract(text: str) -> Dict[str, Any]:
    """Parse one fixed-table contract from one ``GT/round_NNN.md`` file."""
    tables = _tables(text)
    events: Dict[str, Any] = {}
    causal: Dict[str, Any] = {}
    for row in _rows(tables, EVENT_HEADERS, LEGACY_EVENT_HEADERS):
        event_id, phase, event, result, causal_cell, causal_meaning, availability_cell = row
        require(bool(EVENT_ID.fullmatch(event_id)), "invalid event id in Round GT: %s" % event_id)
        require(event_id not in events, "duplicate event id in Round GT: %s" % event_id)
        require(phase in ("instant", "start", "progress", "end"), "%s has invalid phase" % event_id)
        require(bool(event) and bool(result), "%s has an empty event or result" % event_id)
        availability = _availability_ids(availability_cell)
        events[event_id] = {
            "phase": phase,
            "event": event,
            "result": result,
            "availability": availability,
        }
        if causal_cell in ("", "—", "-"):
            require(causal_meaning in ("", "—", "-"), "%s has causal meaning without a CA id" % event_id)
            continue
        causal_ids = re.findall(r"CA[0-9]{3}", causal_cell)
        causes = _event_ids(causal_cell)
        require(len(causal_ids) == 1 and bool(causes), "%s has an invalid causal cell" % event_id)
        causal_id = causal_ids[0]
        require(bool(causal_meaning) and causal_meaning not in ("—", "-"), "%s causal meaning is empty" % causal_id)
        require(causal_id not in causal, "duplicate causal id in Round GT: %s" % causal_id)
        causal[causal_id] = {"causes": causes, "effect": event_id, "meaning": causal_meaning}

    availability: Dict[str, Any] = {}
    for row in _rows(tables, AVAILABILITY_HEADERS, LEGACY_AVAILABILITY_HEADERS):
        availability_id, kind, description, deadline_cell = row[:4]
        require(bool(AVAILABILITY_ID.fullmatch(availability_id)), "invalid availability id: %s" % availability_id)
        require(availability_id not in availability, "duplicate availability id: %s" % availability_id)
        require(kind in ("logic", "item", "type"), "%s has invalid availability kind" % availability_id)
        require(bool(description), "%s description is empty" % availability_id)
        deadline_events = _event_ids(deadline_cell)
        require(bool(deadline_events), "%s has no deadline event" % availability_id)
        require(
            len(deadline_events) == len(set(deadline_events)),
            "%s repeats a deadline event" % availability_id,
        )
        availability[availability_id] = {
            "kind": kind,
            "description": description,
            "deadline_events": deadline_events,
            "requirements": dict(zip(DIFFICULTY_COLUMNS, row[4:])),
        }

    temporal: Dict[str, Any] = {}
    for row in _rows(tables, TEMPORAL_HEADERS, LEGACY_TEMPORAL_HEADERS):
        temporal_id, relation_type, earlier, later = row
        relation_type = {"之后发生": "after", "下一 Step": "immediately_after"}.get(
            relation_type, relation_type
        )
        require(bool(TEMPORAL_ID.fullmatch(temporal_id)), "invalid temporal id: %s" % temporal_id)
        require(relation_type in ("after", "immediately_after"), "%s has invalid type" % temporal_id)
        temporal[temporal_id] = {"type": relation_type, "earlier": earlier, "later": later}

    concurrency: Dict[str, Any] = {}
    for row in _rows(tables, CONCURRENCY_HEADERS, LEGACY_CONCURRENCY_HEADERS):
        concurrency_id, relation_type, first_start, first_end, second_start, second_end = row
        require(bool(CONCURRENCY_ID.fullmatch(concurrency_id)), "invalid concurrency id: %s" % concurrency_id)
        require(relation_type in ("starts_together", "overlaps", "ends_together"), "%s has invalid type" % concurrency_id)
        concurrency[concurrency_id] = {
            "type": relation_type,
            "first": [first_start, first_end],
            "second": [second_start, second_end],
        }

    probes: Dict[str, Any] = {}
    for row in _rows(tables, PROBE_HEADERS, LEGACY_PROBE_HEADERS):
        probe_id, probe_type, precondition, description, scope_cell = row
        require(bool(PROBE_ID.fullmatch(probe_id)), "invalid probe id: %s" % probe_id)
        require(probe_id not in probes, "duplicate probe id in Round: %s" % probe_id)
        require(bool(precondition), "%s precondition is empty" % probe_id)
        require(bool(description), "%s description is empty" % probe_id)
        scope = re.findall(r"round_(?:start|end)", scope_cell)
        require(len(scope) == 2, "%s has invalid scope" % probe_id)
        probes[probe_id] = {
            "type": probe_type,
            "precondition": precondition,
            "description": description,
            "scope": scope,
        }

    return {
        "events": events,
        "availability": availability,
        "causal": causal,
        "temporal": temporal,
        "concurrency": concurrency,
        "probes": probes,
    }


def _validate_probe_fragments(contracts: Mapping[str, Mapping[str, Any]]) -> None:
    """Validate the authored, per-Round fragments of every global probe.

    A probe that remains active across several Rounds keeps one global P ID but
    is written once in every covered Round.  Every row is a local
    ``round_start -> round_end`` judgement; the Evaluator merges those local
    judgements after all Rounds finish.  Requiring consecutive declarations and
    identical semantics prevents an author from silently changing or skipping
    part of one global probe.
    """
    round_ids = list(contracts)
    occurrences: Dict[str, List[Tuple[int, str, Mapping[str, Any]]]] = {}
    for index, (round_id, contract) in enumerate(contracts.items()):
        for probe_id, definition in contract["probes"].items():
            require(
                definition["scope"] == ["round_start", "round_end"],
                "%s in %s must use round_start -> round_end; repeat the same "
                "P ID in every covered Round for a cross-Round probe"
                % (probe_id, round_id),
            )
            occurrences.setdefault(probe_id, []).append((index, round_id, definition))

    for probe_id, declarations in occurrences.items():
        first_definition = declarations[0][2]
        expected_semantics = (
            first_definition["type"], first_definition["precondition"],
            first_definition["description"],
        )
        for _index, round_id, definition in declarations[1:]:
            require(
                (
                    definition["type"], definition["precondition"],
                    definition["description"],
                ) == expected_semantics,
                "%s changes type, precondition or description in %s"
                % (probe_id, round_id),
            )
        declared_indexes = [value[0] for value in declarations]
        require(
            declared_indexes
            == list(range(declared_indexes[0], declared_indexes[-1] + 1)),
            "%s must be repeated in every covered Round from %s through %s"
            % (
                probe_id,
                round_ids[declared_indexes[0]],
                round_ids[declared_indexes[-1]],
            ),
        )

    probe_ids = set(occurrences)
    expected_ids = {"P%03d" % number for number in range(1, len(probe_ids) + 1)}
    require(
        probe_ids == expected_ids,
        "global probe ids must form a gapless P001..Pn set after repeated "
        "cross-Round fragments are de-duplicated; expected %s, got %s"
        % (sorted(expected_ids), sorted(probe_ids)),
    )


def _validate_availability_declarations(
    contracts: Mapping[str, Mapping[str, Any]],
) -> None:
    """An A is declared where it is first required, regardless of preload time.

    Every authored deadline must be a local E that uses this A. Later E uses
    become independent local fragments; they cannot justify a premature
    declaration or an earlier E referring to an A declared in the future.
    """
    known_availability = set()
    for round_id, contract in contracts.items():
        current_events = contract["events"]
        for availability_id, definition in contract["availability"].items():
            require(
                availability_id not in known_availability,
                "availability id is declared in more than one Round: %s"
                % availability_id,
            )
            deadlines = definition["deadline_events"]
            require(bool(deadlines), "%s has no deadline event" % availability_id)
            nonlocal_deadlines = set(deadlines) - set(current_events)
            require(
                not nonlocal_deadlines,
                "%s in %s has deadline events outside its declaration Round: %s; "
                "declare A in its first-use Round and keep authored deadlines local"
                % (availability_id, round_id, sorted(nonlocal_deadlines)),
            )
            missing_reverse_refs = [
                event_id for event_id in deadlines
                if availability_id not in current_events[event_id].get("availability", [])
            ]
            require(
                not missing_reverse_refs,
                "%s deadline events must reference it as a structural prerequisite: %s"
                % (availability_id, missing_reverse_refs),
            )
            known_availability.add(availability_id)
        for event_id, event in current_events.items():
            unknown = set(event.get("availability", [])) - known_availability
            require(
                not unknown,
                "%s in %s references unknown or future availability: %s"
                % (event_id, round_id, sorted(unknown)),
            )


def load_case_contracts(case_root: Path, manifest: Mapping[str, Any]) -> Dict[str, Dict[str, Any]]:
    gt_directory = safe_case_path(case_root, manifest["gt_directory"], "GT directory")
    contracts: Dict[str, Dict[str, Any]] = {}
    for round_value in manifest["rounds"]:
        round_id = round_value["id"]
        source = safe_case_path(
            case_root,
            "%s/%s.md" % (manifest["gt_directory"], round_id),
            "%s GT" % round_id,
        )
        require(
            source.parent == gt_directory and source.is_file(),
            "%s GT document is missing" % round_id,
        )
        contracts[round_id] = parse_round_contract(read_text(source))
    _validate_availability_declarations(contracts)
    _validate_probe_fragments(contracts)
    return contracts


def build_evaluation_contracts(
    contracts: Mapping[str, Mapping[str, Any]],
    difficulty: str,
) -> Dict[str, Dict[str, Any]]:
    """Build independent per-Round A fragments for semantic evaluation.

    An authored A is declared exactly once, but a later Round may reuse it from
    one of that Round's E nodes.  Earlier judges cannot be asked to predict a
    future use, and judges still run concurrently.  Consequently each Round's
    evaluation contract contains its newly declared A rows plus a mechanical
    fragment for every earlier A referenced by a current E.  ``deadline_events``
    is local to that fragment; the authored definition and score ownership stay
    globally identifiable through ``origin_round_id``.

    ``scored`` expresses the current difficulty only.  A contributes to
    completion when the author says the Agent must construct it and its kind is
    Logic or Item.  Type-A and preloaded requirements remain fully audited but
    never enter the denominator.
    """
    require(difficulty in DIFFICULTY_COLUMNS, "invalid evaluation difficulty")
    _validate_availability_declarations(contracts)
    result: Dict[str, Dict[str, Any]] = {}
    catalog: Dict[str, Dict[str, Any]] = {}
    origin_by_availability: Dict[str, str] = {}

    for round_id, raw_contract in contracts.items():
        contract = clone_json(raw_contract)
        current_events = contract["events"]
        declared = contract["availability"]
        for availability_id, definition in declared.items():
            catalog[availability_id] = clone_json(definition)
            origin_by_availability[availability_id] = round_id

        referenced = {
            availability_id
            for event in current_events.values()
            for availability_id in event.get("availability", [])
        }
        fragments: Dict[str, Any] = {}
        for availability_id in sorted(set(declared) | referenced):
            authored = catalog[availability_id]
            local_edges = sorted(
                event_id
                for event_id, event in current_events.items()
                if availability_id in event.get("availability", [])
            )
            if availability_id in declared:
                authored_here = [
                    event_id
                    for event_id in authored["deadline_events"]
                    if event_id in current_events
                ]
                local_deadlines = sorted(set(authored_here) | set(local_edges))
            else:
                # A later use is itself the boundary that the reused structure
                # must cover.  The original Round did not and must not foresee it.
                local_deadlines = list(local_edges)
            require(
                bool(local_deadlines) and set(local_deadlines) <= set(current_events),
                "%s must have only local deadlines in evaluation fragment %s"
                % (availability_id, round_id),
            )
            requirement = authored["requirements"][difficulty]
            fragments[availability_id] = {
                "kind": authored["kind"],
                "description": authored["description"],
                "deadline_events": local_deadlines,
                "requirements": clone_json(authored["requirements"]),
                "origin_round_id": origin_by_availability[availability_id],
                "scored": bool(
                    authored["kind"] in ("logic", "item")
                    and requirement in (
                        AGENT_CONSTRUCTED_LITERAL % authored["kind"].capitalize(),
                        LEGACY_AGENT_CONSTRUCTED_LITERAL % authored["kind"].capitalize(),
                    )
                ),
            }
        contract["availability"] = fragments
        result[round_id] = contract
    return result


def load_round_contract(
    case_root: Path,
    manifest: Mapping[str, Any],
    round_id: str,
) -> Dict[str, Any]:
    contracts = load_case_contracts(case_root, manifest)
    require(round_id in contracts, "unknown Round contract: %s" % round_id)
    return contracts[round_id]
