#!/usr/bin/env python3
"""Semi-automatic case review checks beyond ``case_validator``.

The validator guarantees the case package is mechanically well-formed.  This
reviewer adds the author-side consistency checks from the detailed design doc,
§6.7/§7, that are deterministic enough to automate:

* ``input-verbatim``     the master document chapter 1 and chapter 2 section
                         2.N.1 match the shipped Input files verbatim
* ``leak-scan``          Input contains no GT IDs, structure IDs, paths, JSON
                         fields or protocol words (§7.3)
* ``cc-conflict``        no TM/CA strict ordering edge exists between the two
                         ends of a starts_together
* ``graph-edge``         every N_E* edge of the timing graph is supported by a
                         TM row, a direct CA predecessor or same-chain order
* ``difficulty-layout``  three-difficulty preset boundaries: hard has empty
                         Logic, extreme has empty Item/Logic, easy/hard Items
                         are byte-identical, Initial is Graph-only and equal
                         across difficulties
* ``stats``              per-Round E/CA/TM/CC/P/A scale statistics

Semantic judgement (narrative provenance, probe plausibility, tension between
CC and narrative order) is intentionally
NOT automated here; see docs/08-llm-case-authoring.md for the full flow.
This tool never modifies case files.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, List, Mapping, Sequence, Set, Tuple

from .case_contract import (
    _validate_probe_fragments,
    load_case_contracts,
    parse_round_contract,
)
from ..common import (
    DIFFICULTIES,
    load_case_manifest,
    read_json,
    read_text,
    require,
    require_exact_keys,
    require_id,
    require_list,
    require_mapping,
    safe_case_path,
    sha256_text,
)


BLOCKQUOTE = re.compile(r"^> ?(.*)$")
GT_ID = re.compile(r"\b(?:E[0-9]{3}\.[0-9]+|CA[0-9]{3}|TM[0-9]{3}|CC[0-9]{3}|P[0-9]{3}|A[0-9]{3})\b")
STRUCT_ID = re.compile(r"\b[a-z][a-z0-9]*(?:_[a-z0-9]+)+\b")
JSON_FIELD = re.compile(
    r"\b(?:holder|item_type_id|trigger_inputs|commit_step|state\.[a-z_]+|write\.|target_id|value_type)\b"
)
PROTOCOL_WORD = re.compile(
    r"\b(?:EventGroup|PointEvent|Activity|Anchor|operation_sequence|snapshot_id|validator|evaluator|DSH)\b"
)
PATH_LIKE = re.compile(r"(?:[A-Za-z0-9_.-]+/){1,}[A-Za-z0-9_.-]+")
MERMAID_EDGE = re.compile(r"N_(E[0-9]{3})_([0-9]+)\s*-->\s*N_(E[0-9]{3})_([0-9]+)")
MERMAID_EDGE_V3 = re.compile(
    r"(?:N_)?(E[0-9]{3})_([0-9]+)\s*-->\s*(?:\|[^|\n]*\|\s*)?(?:N_)?(E[0-9]{3})_([0-9]+)"
)


def _gitkeep_only(directory: Path) -> bool:
    entries = [p for p in directory.rglob("*") if p.is_file()]
    return all(p.name == ".gitkeep" for p in entries)


def _tree_fingerprint(directory: Path) -> Dict[str, str]:
    result: Dict[str, str] = {}
    for path in sorted(directory.rglob("*")):
        if path.is_file():
            result[str(path.relative_to(directory))] = sha256_text(read_text(path))
    return result


def _blockquote_after_heading(text: str, heading: str) -> str:
    start = text.find(heading)
    if start < 0:
        return ""
    lines: List[str] = []
    for line in text[start + len(heading):].splitlines()[1:]:
        if line.startswith("#"):
            break
        match = BLOCKQUOTE.match(line)
        if match is None:
            if line.strip() == "":
                continue
            break
        lines.append(match.group(1))
    return "\n".join(lines).strip("\n")


def _normalize_prose(text: str) -> str:
    lines = [
        line.rstrip()
        for line in text.strip("\n").splitlines()
        if not line.lstrip().startswith("#")
    ]
    return "\n".join(lines).strip("\n")


def _load_v2_manifest(case_root: Path) -> Dict[str, Any]:
    """Mechanical reader for legacy format v2 packages.

    ``benchmark.maintenance_track.common.load_case_manifest`` now accepts format 3 only.  This keeps the
    reviewer able to open format v2 cases with the exact structural checks that
    loader used before the split-GT rewrite.  It only reads case files.
    """
    case_root = case_root.resolve()
    document = dict(require_mapping(read_json(case_root / "case.json"), "case.json"))
    require_exact_keys(
        document,
        (
            "format_version", "id", "title", "case_document",
            "presentation", "interaction_budget", "initials", "rounds",
        ),
        "case.json",
    )
    require(
        isinstance(document["format_version"], int)
        and not isinstance(document["format_version"], bool)
        and document["format_version"] == 2,
        "unsupported case format_version",
    )
    require_id(document["id"], "case id")
    require(isinstance(document["title"], str) and bool(document["title"]), "case title is empty")
    require(
        safe_case_path(case_root, document["case_document"], "case document").is_file(),
        "case document is missing",
    )
    presentation = safe_case_path(case_root, document["presentation"], "presentation")
    require(
        presentation == (case_root / "Presentation" / "scene.json").resolve()
        and presentation.is_file(),
        "presentation must reference Presentation/scene.json",
    )
    require(
        isinstance(document["interaction_budget"], int) and document["interaction_budget"] > 0,
        "interaction_budget must be positive",
    )
    initials = require_mapping(document["initials"], "initials")
    require_exact_keys(initials, DIFFICULTIES, "initials")
    for difficulty in DIFFICULTIES:
        require(
            safe_case_path(case_root, initials[difficulty], "initial path").is_dir(),
            "initial directory is missing",
        )
    rounds = require_list(document["rounds"], "rounds")
    require(bool(rounds), "case must contain at least one Round")
    for index, value in enumerate(rounds, 1):
        round_value = require_mapping(value, "round %d" % index)
        require_exact_keys(round_value, ("id", "input", "graph", "presets"), "round %d" % index)
        require(round_value["id"] == "round_%03d" % index, "Round ids must be contiguous")
        for field in ("input", "graph"):
            require(
                safe_case_path(case_root, round_value[field], "round %s" % field).exists(),
                "round %s is missing" % field,
            )
        presets = require_mapping(round_value["presets"], "round presets")
        require_exact_keys(presets, DIFFICULTIES, "round presets")
        for difficulty in DIFFICULTIES:
            require(
                safe_case_path(case_root, presets[difficulty], "preset path").is_dir(),
                "preset directory is missing",
            )
    return document


def _round_section(text: str, round_index: int) -> str:
    """Slice one ``### 2.N Round N`` section out of a v2 single-file manuscript."""
    heading = "### 2.%d Round %d" % (round_index, round_index)
    start = text.find(heading)
    require(start >= 0, "case manuscript is missing %s" % heading)
    next_heading = re.search(r"^### 2\.[0-9]+ Round [0-9]+\s*$", text[start + len(heading):], re.M)
    if next_heading is None:
        return text[start:]
    return text[start:start + len(heading) + next_heading.start()]


def load_v2_contracts(case_root: Path, manifest: Mapping[str, Any]) -> Dict[str, Dict[str, Any]]:
    """Load per-Round contracts from a v2 manuscript, reusing the v3 table parser.

    Only the container differs: v2 keeps every Round's tables in one manuscript,
    so each ``### 2.N Round N`` section is sliced first and then handed to the
    authoritative ``parse_round_contract``.  The cross-Round checks reproduce the
    pre-split behavior (global deadline lookup plus probe fragment rules).
    """
    manuscript = safe_case_path(case_root, manifest["case_document"], "case document")
    text = read_text(manuscript)
    contracts = {
        round_value["id"]: parse_round_contract(_round_section(text, index))
        for index, round_value in enumerate(manifest["rounds"], 1)
    }
    all_events = {
        event_id
        for contract in contracts.values()
        for event_id in contract["events"]
    }
    event_availability = {
        event_id: set(event.get("availability", []))
        for contract in contracts.values()
        for event_id, event in contract["events"].items()
    }
    for round_id, contract in contracts.items():
        for availability_id, definition in contract["availability"].items():
            unknown = set(definition["deadline_events"]) - all_events
            require(
                not unknown,
                "%s in %s references unknown deadline events: %s"
                % (availability_id, round_id, sorted(unknown)),
            )
            missing_reverse_refs = [
                event_id
                for event_id in definition["deadline_events"]
                if availability_id not in event_availability[event_id]
            ]
            require(
                not missing_reverse_refs,
                "%s deadline events must reference it as a structural prerequisite: %s"
                % (availability_id, missing_reverse_refs),
            )
    _validate_probe_fragments(contracts)
    return contracts


def check_input_verbatim(case_root: Path, manifest: Mapping[str, Any], text: str) -> List[str]:
    failures: List[str] = []
    for index, round_value in enumerate(manifest["rounds"], 1):
        label = "Round %d" % index
        chapter_one = _normalize_prose(_blockquote_after_heading(text, "### 1.%d %s" % (index, label)))
        chapter_two = _normalize_prose(
            _blockquote_after_heading(text, "#### 2.%d.1 本轮 Input" % index)
        )
        actual = _normalize_prose(
            read_text(safe_case_path(case_root, round_value["input"], "input"))
        )
        if chapter_one != chapter_two:
            failures.append("%s: chapter 1 and section 2.%d.1 disagree on the Input text" % (label, index))
        if chapter_two != actual:
            diff_at = next(
                (n for n, pair in enumerate(zip(chapter_two.splitlines(), actual.splitlines()), 1) if pair[0] != pair[1]),
                None,
            )
            failures.append(
                "%s: master document and %s disagree (first differing line %s)"
                % (label, round_value["input"], diff_at or "line count differs")
            )
    return failures


ROUND_INPUT_HEADING = "## Round Input"
LEGACY_ROUND_INPUT_HEADING = "## 本轮 Input"


def _blockquote_after_round_heading(text: str) -> str:
    """Round-Input blockquote; accepts the English canonical and legacy
    Chinese headings while the catalog migrates."""
    for heading in (ROUND_INPUT_HEADING, LEGACY_ROUND_INPUT_HEADING):
        block = _blockquote_after_heading(text, heading)
        if block:
            return block
    return ""


def check_input_verbatim_v3(case_root: Path, manifest: Mapping[str, Any]) -> List[str]:
    """v3 Input consistency: GT per-Round blockquote vs the shipped Input file.

    The v2 first-chapter/second-chapter cross-check becomes the GT overview
    ``### 1.N Round N`` blockquote vs the same Round's ``GT/round_NNN.md``
    ``## Round Input`` blockquote vs ``Input/round_NNN.md``.
    """
    failures: List[str] = []
    overview = read_text(
        safe_case_path(case_root, "GT/case_%s.md" % manifest["id"], "GT overview")
    )
    for index, round_value in enumerate(manifest["rounds"], 1):
        label = "Round %d" % index
        round_id = round_value["id"]
        round_text = read_text(safe_case_path(case_root, "GT/%s.md" % round_id, "%s GT" % round_id))
        round_input = _normalize_prose(_blockquote_after_round_heading(round_text))
        overview_input = _normalize_prose(
            _blockquote_after_heading(overview, "### 1.%d %s" % (index, label))
        )
        actual = _normalize_prose(
            read_text(safe_case_path(case_root, round_value["input"], "input"))
        )
        if not round_input:
            failures.append(
                "%s: GT/%s.md is missing the `%s` blockquote"
                % (label, round_id, ROUND_INPUT_HEADING)
            )
            continue
        if overview_input != round_input:
            failures.append(
                "%s: GT/case_%s.md section 1.%d disagrees with the Round Input in GT/%s.md"
                % (label, manifest["id"], index, round_id)
            )
        if round_input != actual:
            diff_at = next(
                (n for n, pair in enumerate(zip(round_input.splitlines(), actual.splitlines()), 1) if pair[0] != pair[1]),
                None,
            )
            failures.append(
                "%s: the Round Input in GT/%s.md disagrees with %s (first differing line %s)"
                % (label, round_id, round_value["input"], diff_at or "line count differs")
            )
    return failures


def v3_timing_text(case_root: Path, manifest: Mapping[str, Any]) -> str:
    """Concatenate the per-Round GT files that carry the event timing mermaid."""
    parts = [
        read_text(safe_case_path(case_root, "GT/%s.md" % round_value["id"], "%s GT" % round_value["id"]))
        for round_value in manifest["rounds"]
    ]
    return "\n".join(parts)


def check_leak_scan(case_root: Path, manifest: Mapping[str, Any]) -> Tuple[List[str], List[str]]:
    hard: List[str] = []
    soft: List[str] = []
    scanners = (
        (hard, "GT ID", GT_ID),
        (hard, "protocol word", PROTOCOL_WORD),
        (hard, "path", PATH_LIKE),
        (soft, "structure ID", STRUCT_ID),
        (soft, "JSON field", JSON_FIELD),
    )
    for round_value in manifest["rounds"]:
        path = safe_case_path(case_root, round_value["input"], "input")
        for lineno, line in enumerate(read_text(path).splitlines(), 1):
            for bucket, label, pattern in scanners:
                hit = pattern.search(line)
                if hit:
                    bucket.append("%s:%d contains %s `%s`" % (round_value["input"], lineno, label, hit.group(0)))
    return hard, soft


def _order_edges(contracts: Mapping[str, Mapping[str, Any]]) -> Set[Tuple[str, str]]:
    edges: Set[Tuple[str, str]] = set()
    for contract in contracts.values():
        for temporal in contract["temporal"].values():
            edges.add((temporal["earlier"], temporal["later"]))
        for causal in contract["causal"].values():
            for cause in causal["causes"]:
                edges.add((cause, causal["effect"]))
    return edges


def check_cc_conflict(contracts: Mapping[str, Mapping[str, Any]]) -> List[str]:
    edges = _order_edges(contracts)
    failures: List[str] = []
    for round_id, contract in contracts.items():
        for cc_id, cc in contract["concurrency"].items():
            if cc["type"] != "starts_together":
                continue
            first, second = cc["first"][0], cc["second"][0]
            if (first, second) in edges or (second, first) in edges:
                failures.append(
                    "%s %s: a TM/CA strict ordering edge exists between starts_together ends %s and %s; they are mutually exclusive"
                    % (round_id, cc_id, first, second)
                )
    return failures


def check_graph_edges(
    text: str, contracts: Mapping[str, Mapping[str, Any]], pattern: "re.Pattern[str]" = MERMAID_EDGE
) -> List[str]:
    backed = _order_edges(contracts)
    warnings: List[str] = []
    for match in pattern.finditer(text):
        earlier = "%s.%s" % (match.group(1), match.group(2))
        later = "%s.%s" % (match.group(3), match.group(4))
        if (earlier, later) in backed:
            continue
        if match.group(1) == match.group(3) and int(match.group(2)) < int(match.group(4)):
            continue
        warnings.append("timing-graph edge %s -> %s has no TM row, direct CA predecessor or same-chain order behind it" % (earlier, later))
    return warnings


def check_difficulty_layout(case_root: Path, manifest: Mapping[str, Any]) -> List[str]:
    failures: List[str] = []
    initials: Dict[str, Path] = {}
    for difficulty, rel in manifest["initials"].items():
        root = safe_case_path(case_root, rel, "initial")
        initials[difficulty] = root / "Graph"
        for subdomain in ("Item", "Logic"):
            if not _gitkeep_only(root / subdomain):
                failures.append("Initial/%s/%s is not empty (must be a Graph-only initial)" % (difficulty, subdomain))
    fingerprints = {d: _tree_fingerprint(p) for d, p in initials.items()}
    if len(set(map(str, fingerprints.values()))) > 1:
        failures.append("the three difficulties' Initial Graphs disagree")
    for round_value in manifest["rounds"]:
        presets = round_value["presets"]
        hard = safe_case_path(case_root, presets["hard"], "hard preset")
        extreme = safe_case_path(case_root, presets["extreme"], "extreme preset")
        easy = safe_case_path(case_root, presets["easy"], "easy preset")
        if not _gitkeep_only(hard / "Logic"):
            failures.append("%s hard/Logic is not empty (axis A requires hard to ship empty Logic)" % round_value["id"])
        for subdomain in ("Item", "Logic"):
            if not _gitkeep_only(extreme / subdomain):
                failures.append("%s extreme/%s is not empty (axis A requires extreme to ship empty)" % (round_value["id"], subdomain))
        if _tree_fingerprint(easy / "Item") != _tree_fingerprint(hard / "Item"):
            failures.append("%s easy and hard disagree on the Item presets" % round_value["id"])
    return failures


EVENT_NODE_ID = re.compile(r"(E[0-9]{3})\.([0-9]+)$")
DAG_MIN_NODES = 8
DAG_MAX_CHAIN_RATIO = 0.9


def _intra_round_shape_edges(contract: Mapping[str, Any]) -> Set[Tuple[str, str]]:
    events = set(contract["events"])
    edges: Set[Tuple[str, str]] = set()
    for temporal in contract["temporal"].values():
        if temporal["earlier"] in events and temporal["later"] in events:
            edges.add((temporal["earlier"], temporal["later"]))
    for causal in contract["causal"].values():
        if causal["effect"] not in events:
            continue
        for cause in causal["causes"]:
            if cause in events:
                edges.add((cause, causal["effect"]))
    chains: Dict[str, List[int]] = {}
    for event_id in events:
        match = EVENT_NODE_ID.match(event_id)
        if match:
            chains.setdefault(match.group(1), []).append(int(match.group(2)))
    for chain_id, suffixes in chains.items():
        ordered = sorted(suffixes)
        for low, high in zip(ordered, ordered[1:]):
            edges.add(("%s.%d" % (chain_id, low), "%s.%d" % (chain_id, high)))
    return edges


def _longest_chain(nodes: Set[str], edges: Set[Tuple[str, str]]) -> int:
    indegree = {node: 0 for node in nodes}
    outgoing: Dict[str, List[str]] = {node: [] for node in nodes}
    for earlier, later in edges:
        outgoing[earlier].append(later)
        indegree[later] += 1
    dist = {node: 1 for node in nodes}
    queue = [node for node in nodes if indegree[node] == 0]
    seen = 0
    while queue:
        node = queue.pop()
        seen += 1
        for nxt in outgoing[node]:
            dist[nxt] = max(dist[nxt], dist[node] + 1)
            indegree[nxt] -= 1
            if indegree[nxt] == 0:
                queue.append(nxt)
    if seen < len(nodes):
        return len(nodes) + 1
    return max(dist.values(), default=0)


def check_dag_shape(contracts: Mapping[str, Mapping[str, Any]]) -> List[str]:
    failures: List[str] = []
    for round_id, contract in contracts.items():
        nodes = set(contract["events"])
        if len(nodes) < DAG_MIN_NODES:
            continue
        edges = _intra_round_shape_edges(contract)
        out_degree: Dict[str, int] = {}
        in_degree: Dict[str, int] = {}
        for earlier, later in edges:
            out_degree[earlier] = out_degree.get(earlier, 0) + 1
            in_degree[later] = in_degree.get(later, 0) + 1
        fan_out = sum(1 for degree in out_degree.values() if degree >= 2)
        fan_in = sum(1 for degree in in_degree.values() if degree >= 2)
        longest = _longest_chain(nodes, edges)
        ratio = longest / len(nodes)
        if fan_out < 1:
            failures.append("%s: no fan-out node with out-degree >= 2; the event graph degenerates into a list" % round_id)
        if fan_in < 1:
            failures.append("%s: no convergence node with in-degree >= 2; the event graph degenerates into a list" % round_id)
        if ratio > DAG_MAX_CHAIN_RATIO:
            failures.append(
                "%s: longest chain %d/%d nodes (%.2f > %.2f); the round is almost fully linear"
                % (round_id, longest, len(nodes), ratio, DAG_MAX_CHAIN_RATIO)
            )
    return failures


def collect_world_depth(case_root: Path, manifest: Mapping[str, Any]) -> List[str]:
    numeric_fields = 0
    param_writes = 0
    literal_writes = 0
    for round_value in manifest["rounds"]:
        easy = safe_case_path(case_root, round_value["presets"]["easy"], "easy preset")
        for type_path in sorted(easy.glob("Item/*/type.json")):
            data = json.loads(read_text(type_path))
            for field in data.get("state", {}).values():
                if field.get("value_type") not in ("string", "boolean"):
                    numeric_fields += 1
        for logic_path in sorted(easy.glob("Logic/*.json")):
            write = json.loads(read_text(logic_path)).get("write")
            if not write:
                continue
            if isinstance(write.get("value"), str) and write["value"].startswith("$"):
                param_writes += 1
            else:
                literal_writes += 1
    return [
        "numeric state fields: %d" % numeric_fields,
        "parameterized-write Logic: %d / literal-write Logic: %d" % (param_writes, literal_writes),
    ]


def collect_stats(contracts: Mapping[str, Mapping[str, Any]]) -> List[str]:
    lines: List[str] = []
    totals: Dict[str, int] = {}
    for round_id, contract in contracts.items():
        counts = {
            "E": len(contract["events"]),
            "CA": len(contract["causal"]),
            "TM": len(contract["temporal"]),
            "CC": len(contract["concurrency"]),
            "P": len(contract["probes"]),
            "A": len(contract["availability"]),
        }
        for key, value in counts.items():
            totals[key] = totals.get(key, 0) + value
        lines.append("%s: %s" % (round_id, "  ".join("%s=%d" % pair for pair in counts.items())))
    lines.append("total: %s" % "  ".join("%s=%d" % pair for pair in totals.items()))
    lines.append("scoring items total (E+CA+TM+CC+P): %d" % sum(v for k, v in totals.items() if k != "A"))
    return lines


def review_case(case_root: Path) -> int:
    case_root = case_root.resolve()
    version = read_json(case_root / "case.json").get("format_version")
    if isinstance(version, int) and not isinstance(version, bool) and version >= 3:
        manifest = load_case_manifest(case_root)
        contracts = load_case_contracts(case_root, manifest)
        input_verbatim = check_input_verbatim_v3(case_root, manifest)
        timing_text = v3_timing_text(case_root, manifest)
        mermaid_edge = MERMAID_EDGE_V3
    else:
        manifest = _load_v2_manifest(case_root)
        text = read_text(safe_case_path(case_root, manifest["case_document"], "case document"))
        contracts = load_v2_contracts(case_root, manifest)
        input_verbatim = check_input_verbatim(case_root, manifest, text)
        timing_text = text
        mermaid_edge = MERMAID_EDGE

    leak_hard, leak_soft = check_leak_scan(case_root, manifest)
    sections: List[Tuple[str, str, List[str]]] = [
        ("input-verbatim", "FAIL", input_verbatim),
        ("leak-scan", "FAIL", leak_hard),
        ("leak-scan", "WARN", leak_soft),
        ("cc-conflict", "FAIL", check_cc_conflict(contracts)),
        ("graph-edge", "WARN", check_graph_edges(timing_text, contracts, mermaid_edge)),
        ("difficulty-layout", "FAIL", check_difficulty_layout(case_root, manifest)),
        ("dag-shape", "FAIL", check_dag_shape(contracts)),
    ]
    failed = False
    print("case %s" % manifest["id"])
    for name, level, problems in sections:
        if not problems:
            print("  [PASS] %s" % name)
            continue
        if level == "FAIL":
            failed = True
        print("  [%s] %s" % (level, name))
        for problem in problems:
            print("    - %s" % problem)
    print("  [INFO] stats")
    for line in collect_stats(contracts):
        print("    %s" % line)
    print("  [INFO] world-depth")
    for line in collect_world_depth(case_root, manifest):
        print("    %s" % line)
    return 1 if failed else 0


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="semi-automatic case review checks")
    parser.add_argument("case_root", type=Path, help="case directory containing case.json")
    args = parser.parse_args(argv)
    return review_case(args.case_root)


if __name__ == "__main__":
    sys.exit(main())
