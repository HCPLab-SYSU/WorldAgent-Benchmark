#!/usr/bin/env python3
"""Read-only engineering validation for authored case packages."""

from __future__ import annotations

import argparse
import json
import re
import shutil
import tempfile
from pathlib import Path
from typing import Any, Dict, List, Mapping, Optional, Sequence, Set

from ..common import (
    BenchmarkError,
    DIFFICULTIES,
    load_case_manifest,
    require,
    require_exact_keys,
    require_list,
    require_mapping,
    safe_case_path,
)
from ..runtime.data import merge_data_fragment, validate_data, validate_round_preset
from .case_contract import load_case_contracts
from ..world.presentation import (
    asset_namespace,
    validate_case_presentation,
    validate_data_asset_references,
)


# GT IDs are fixed 3-digit numbers; P may repeat as consecutive Round shards of
# the same global probe.
CONTRACT_TOP_LEVEL = ("events", "availability", "causal", "temporal", "concurrency", "probes")
CONTRACT_ID = {
    "event": re.compile(r"^E[0-9]{3}\.[1-9][0-9]*$"),
    "availability": re.compile(r"^A[0-9]{3}$"),
    "causal": re.compile(r"^CA[0-9]{3}$"),
    "temporal": re.compile(r"^TM[0-9]{3}$"),
    "concurrency": re.compile(r"^CC[0-9]{3}$"),
    "probe": re.compile(r"^P[0-9]{3}$"),
}
PROBE_SCOPE_ENDPOINTS = {"round_start", "round_end"}


def _event_chain(event_id: str) -> str:
    return event_id.split(".", 1)[0]


def _require_gapless_ids(values: Set[str], prefix: str, label: str) -> None:
    expected = {
        "%s%03d" % (prefix, number)
        for number in range(1, len(values) + 1)
    }
    require(
        values == expected,
        "%s ids must form a gapless %s001..%sN set; expected %s, got %s"
        % (label, prefix, prefix, sorted(expected), sorted(values)),
    )


def _require_ref(value: Any, known: Set[str], label: str) -> str:
    require(isinstance(value, str) and value in known, "%s references an unknown or future id" % label)
    return value


def _has_cycle(edges: Mapping[str, Set[str]]) -> bool:
    visiting: Set[str] = set()
    visited: Set[str] = set()

    def visit(node: str) -> bool:
        if node in visiting:
            return True
        if node in visited:
            return False
        visiting.add(node)
        for child in edges.get(node, set()):
            if visit(child):
                return True
        visiting.remove(node)
        visited.add(node)
        return False

    return any(visit(node) for node in edges)


def validate_contracts(case_root: Path, manifest: Mapping[str, Any]) -> Dict[str, Any]:
    known_events: Set[str] = set()
    known_availability: Set[str] = set()
    known_causal: Set[str] = set()
    known_temporal: Set[str] = set()
    known_concurrency: Set[str] = set()
    known_probes: Set[str] = set()
    all_ids: Set[str] = set()
    causal_edges: Dict[str, Set[str]] = {}
    documents: Dict[str, Any] = {}
    chain_numbers: Dict[str, List[int]] = {}

    authored_contracts = load_case_contracts(case_root, manifest)
    for round_value in manifest["rounds"]:
        round_id = round_value["id"]
        document = authored_contracts[round_id]
        require_exact_keys(document, CONTRACT_TOP_LEVEL, "%s contract" % round_id)
        sections: Dict[str, Mapping[str, Any]] = {}
        for section in CONTRACT_TOP_LEVEL:
            sections[section] = require_mapping(document[section], "%s.%s" % (round_id, section))

        new_events = set(sections["events"])
        new_availability = set(sections["availability"])
        for event_id, raw in sections["events"].items():
            require(bool(CONTRACT_ID["event"].match(event_id)), "invalid event id %s" % event_id)
            require(event_id not in all_ids, "duplicate contract id %s" % event_id)
            event = require_mapping(raw, event_id)
            require_exact_keys(event, ("phase", "event", "result", "availability"), event_id)
            require(event["phase"] in ("instant", "start", "progress", "end"), "%s has invalid phase" % event_id)
            require(isinstance(event["event"], str) and bool(event["event"]), "%s event is empty" % event_id)
            require(isinstance(event["result"], str) and bool(event["result"]), "%s result is empty" % event_id)
            references = require_list(event["availability"], "%s availability" % event_id)
            require(
                len(references) == len(set(references)),
                "%s availability must be a unique list" % event_id,
            )
            require(all(ref in known_availability or ref in new_availability for ref in references), "%s references unknown availability" % event_id)
            chain, number = event_id.split(".")
            chain_numbers.setdefault(chain, []).append(int(number))
            all_ids.add(event_id)
        for availability_id, raw in sections["availability"].items():
            require(bool(CONTRACT_ID["availability"].match(availability_id)), "invalid availability id")
            require(availability_id not in all_ids, "duplicate contract id %s" % availability_id)
            availability = require_mapping(raw, availability_id)
            require_exact_keys(
                availability,
                ("kind", "description", "deadline_events", "requirements"),
                availability_id,
            )
            require(
                availability["kind"] in ("logic", "item", "type"),
                "%s has invalid kind" % availability_id,
            )
            require(isinstance(availability["description"], str) and bool(availability["description"]), "%s description is empty" % availability_id)
            deadlines = require_list(
                availability["deadline_events"],
                "%s deadline_events" % availability_id,
            )
            require(
                bool(deadlines) and len(deadlines) == len(set(deadlines)),
                "%s deadline_events must be a non-empty unique list"
                % availability_id,
            )
            require(
                all(
                    isinstance(event_id, str)
                    and event_id in new_events
                    for event_id in deadlines
                ),
                "%s must reference deadline events in its declaration Round" % availability_id,
            )
            requirements = require_mapping(
                availability["requirements"],
                "%s requirements" % availability_id,
            )
            require_exact_keys(
                requirements, ("easy", "hard", "extreme"),
                "%s requirements" % availability_id,
            )
            expected_agent_value = "Agent 构造 %s" % availability["kind"].capitalize()
            for difficulty, requirement in requirements.items():
                require(
                    isinstance(requirement, str) and bool(requirement),
                    "%s %s requirement is empty" % (availability_id, difficulty),
                )
                if requirement.startswith("Agent 构造"):
                    require(
                        requirement == expected_agent_value,
                        "%s %s requirement must use %s for an Agent construction"
                        % (availability_id, difficulty, expected_agent_value),
                    )
            all_ids.add(availability_id)

        available_events = known_events | new_events
        for causal_id, raw in sections["causal"].items():
            require(bool(CONTRACT_ID["causal"].match(causal_id)) and causal_id not in all_ids, "invalid or duplicate causal id")
            causal = require_mapping(raw, causal_id)
            require_exact_keys(causal, ("causes", "effect", "meaning"), causal_id)
            causes = require_list(causal["causes"], "%s causes" % causal_id)
            require(bool(causes) and len(causes) == len(set(causes)), "%s causes must be a non-empty unique list" % causal_id)
            effect = _require_ref(causal["effect"], available_events, causal_id)
            for cause in causes:
                cause = _require_ref(cause, available_events, causal_id)
                require(cause != effect, "%s cannot depend on itself" % causal_id)
                causal_edges.setdefault(cause, set()).add(effect)
            require(isinstance(causal["meaning"], str) and bool(causal["meaning"]), "%s meaning is empty" % causal_id)
            known_causal.add(causal_id)
            all_ids.add(causal_id)
        for temporal_id, raw in sections["temporal"].items():
            require(bool(CONTRACT_ID["temporal"].match(temporal_id)) and temporal_id not in all_ids, "invalid or duplicate temporal id")
            temporal = require_mapping(raw, temporal_id)
            require_exact_keys(temporal, ("type", "earlier", "later"), temporal_id)
            require(temporal["type"] in ("after", "immediately_after"), "%s has invalid type" % temporal_id)
            earlier = _require_ref(temporal["earlier"], available_events, temporal_id)
            later = _require_ref(temporal["later"], available_events, temporal_id)
            require(earlier != later, "%s has identical endpoints" % temporal_id)
            known_temporal.add(temporal_id)
            all_ids.add(temporal_id)
        for concurrency_id, raw in sections["concurrency"].items():
            require(bool(CONTRACT_ID["concurrency"].match(concurrency_id)) and concurrency_id not in all_ids, "invalid or duplicate concurrency id")
            concurrency = require_mapping(raw, concurrency_id)
            require_exact_keys(concurrency, ("type", "first", "second"), concurrency_id)
            require(concurrency["type"] in ("starts_together", "overlaps", "ends_together"), "%s has invalid type" % concurrency_id)
            endpoints: List[List[str]] = []
            for field in ("first", "second"):
                interval = require_list(concurrency[field], "%s.%s" % (concurrency_id, field))
                require(len(interval) == 2, "%s.%s must contain two endpoints" % (concurrency_id, field))
                endpoints.append([_require_ref(value, available_events, concurrency_id) for value in interval])
            require(_event_chain(endpoints[0][0]) == _event_chain(endpoints[0][1]), "%s first interval must stay in one event chain" % concurrency_id)
            require(_event_chain(endpoints[1][0]) == _event_chain(endpoints[1][1]), "%s second interval must stay in one event chain" % concurrency_id)
            require(int(endpoints[0][0].split(".")[1]) <= int(endpoints[0][1].split(".")[1]), "%s first interval is reversed" % concurrency_id)
            require(int(endpoints[1][0].split(".")[1]) <= int(endpoints[1][1].split(".")[1]), "%s second interval is reversed" % concurrency_id)
            require(_event_chain(endpoints[0][0]) != _event_chain(endpoints[1][0]), "%s endpoints must use different event chains" % concurrency_id)
            known_concurrency.add(concurrency_id)
            all_ids.add(concurrency_id)
        for probe_id, raw in sections["probes"].items():
            # P is the sole deliberate exception to cross-Round ID uniqueness:
            # one global probe is repeated as a local fragment in every Round
            # covered by its lifetime.  load_case_contracts has already checked
            # that repeated fragments are consecutive and semantically equal.
            require(bool(CONTRACT_ID["probe"].match(probe_id)), "invalid probe id")
            probe = require_mapping(raw, probe_id)
            require_exact_keys(
                probe, ("type", "precondition", "description", "scope"), probe_id
            )
            require(probe["type"] in ("forbidden_event", "forbidden_state", "forbidden_operation"), "%s has invalid type" % probe_id)
            require(isinstance(probe["precondition"], str) and bool(probe["precondition"]), "%s precondition is empty" % probe_id)
            require(isinstance(probe["description"], str) and bool(probe["description"]), "%s description is empty" % probe_id)
            scope = require_list(probe["scope"], "%s scope" % probe_id)
            require(len(scope) == 2, "%s scope must have two endpoints" % probe_id)
            for endpoint in scope:
                require(endpoint in PROBE_SCOPE_ENDPOINTS, "%s has invalid scope endpoint" % probe_id)
            require(
                scope == ["round_start", "round_end"],
                "%s must be a Round-local probe fragment" % probe_id,
            )
            if probe_id not in known_probes:
                known_probes.add(probe_id)
            all_ids.add(probe_id)
        known_events |= new_events
        known_availability |= new_availability
        documents[round_id] = document

    _require_gapless_ids(set(chain_numbers), "E", "event-chain")
    _require_gapless_ids(known_availability, "A", "availability")
    _require_gapless_ids(known_causal, "CA", "causal")
    _require_gapless_ids(known_temporal, "TM", "temporal")
    _require_gapless_ids(known_concurrency, "CC", "concurrency")
    _require_gapless_ids(known_probes, "P", "probe")
    require(not _has_cycle(causal_edges), "contract causal graph contains a cycle")
    for chain, numbers in chain_numbers.items():
        require(sorted(numbers) == list(range(1, max(numbers) + 1)), "event chain %s has a node-number gap" % chain)
    return documents


def validate_case(case_root: Path) -> Dict[str, Any]:
    case_root = case_root.resolve()
    manifest = load_case_manifest(case_root)
    contracts = validate_contracts(case_root, manifest)
    scene = validate_case_presentation(case_root, manifest, contracts)
    series_id = asset_namespace(scene["fallback_asset"], "objects", "fallback_asset")
    for difficulty in DIFFICULTIES:
        initial = safe_case_path(case_root, manifest["initials"][difficulty], "initial")
        validate_data(initial)
        validate_data_asset_references(initial, series_id=series_id)
        with tempfile.TemporaryDirectory(prefix="worldagent-case-") as temporary:
            staged = Path(temporary) / "Data"
            shutil.copytree(str(initial), str(staged))
            for round_value in manifest["rounds"]:
                merge_data_fragment(staged, safe_case_path(case_root, round_value["graph"], "round Graph"))
                preset = safe_case_path(case_root, round_value["presets"][difficulty], "round preset")
                validate_round_preset(preset, difficulty)
                merge_data_fragment(staged, preset)
                validate_data(staged)
                validate_data_asset_references(staged, series_id=series_id)
    return {
        "status": "valid",
        "case_id": manifest["id"],
        "rounds": len(manifest["rounds"]),
        "difficulties": list(DIFFICULTIES),
    }


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Validate one authored benchmark case")
    parser.add_argument("case_root", type=Path)
    args = parser.parse_args(argv)
    try:
        result = validate_case(args.case_root)
    except BenchmarkError as exc:
        print(json.dumps({"status": "invalid", "message": str(exc)}, ensure_ascii=False, indent=2))
        return 1
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
