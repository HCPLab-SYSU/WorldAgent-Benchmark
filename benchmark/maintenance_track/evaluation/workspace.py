#!/usr/bin/env python3
"""Run-local workspaces for one DSH evaluation attempt.

DSH is the trusted semantic judge. ``manifest.json`` exposes the current
Round's frozen Snapshot Data and only the operation Log prefix through that
Round's ``log_position``. Later-Round state and operations are deliberately not
listed. It also enumerates every Markdown document in the Case's read-only GT
directory as authored context. DSH may write only inside the per-attempt Round
directory used as its cwd. No compact or model-oriented evidence copy is
generated. The explicit inventories are needed because the Judge profile has
``read`` but no Shell or file-search tool. Deterministic evidence and GT
fingerprints are checked before and after judging.

Layout::

    Evaluation/
      Rounds/round_NNN/          reusable, deterministically regenerated input
        manifest.json
        worksheet.template.yaml
        # no model-authored appearance worksheet; bindings are derived from A
      Attempts/<evaluation_id>/  one immutable attempt record
        round_NNN/
          manifest.json
          worksheet.yaml
          model.patch.yml
          result.json
        status.json
        score.json
      current.json               published only after all Rounds pass
      latest_attempt.json
"""

from __future__ import annotations

import shutil
from pathlib import Path
from typing import Any, Dict, Iterable, Mapping, Tuple

from ..common import (
    hash_directory,
    read_json,
    require,
    require_mapping,
    safe_case_path,
    sha256_json,
    sha256_text,
    write_json,
)
from ..authoring.yaml_subset import write_yaml


def evidence_fingerprint(run_root: Path) -> Dict[str, str]:
    """Hash authoritative evidence; Evaluation and score.json are excluded."""
    run_root = run_root.resolve()
    return {
        "Initial": hash_directory(run_root / "Initial"),
        "Data": hash_directory(run_root / "Data"),
        "Inputs": hash_directory(run_root / "Inputs"),
        "Snapshots": hash_directory(run_root / "Snapshots"),
    }


def gt_fingerprint(case_root: Path, gt_directory_ref: str) -> str:
    """Hash the authoritative split GT directory without copying it into a Run."""
    gt_root = safe_case_path(case_root.resolve(), gt_directory_ref, "GT directory")
    require(gt_root.is_dir(), "GT directory does not exist: %s" % gt_root)
    return hash_directory(gt_root)


def _gt_inventory(case_root: Path, gt_directory_ref: str) -> list[Dict[str, str]]:
    """List every authored GT Markdown file as an explicit read-only DSH input."""
    case_root = case_root.resolve()
    gt_root = safe_case_path(case_root, gt_directory_ref, "GT directory")
    require(gt_root.is_dir(), "GT directory does not exist: %s" % gt_root)
    result = []
    for path in sorted(gt_root.iterdir()):
        require(
            path.is_file() and path.suffix == ".md",
            "GT may contain only its canonical top-level Markdown documents",
        )
        resolved = path.resolve()
        require(
            gt_root in resolved.parents,
            "GT document escapes the GT directory: %s" % path,
        )
        result.append({
            "ref": resolved.relative_to(case_root).as_posix(),
            "path": str(resolved),
            "sha256": sha256_text(resolved.read_text(encoding="utf-8")),
        })
    require(bool(result), "GT directory contains no Markdown documents")
    return result


def _worksheet(
    round_id: str,
    contract: Mapping[str, Any],
    current_triggers: Iterable[Tuple[int, int]],
) -> Dict[str, Any]:
    """Create the form DSH fills; scoring IDs come only from authored Round GT."""
    return {
        "round_id": round_id,
        "events": {
            event_id: {
                "behavior_matched": None,
                "result_matched": None,
                "trigger_refs": [],
                "reason": "",
            }
            for event_id in contract["events"]
        },
        "availability": {
            availability_id: {
                "kind": definition["kind"],
                "status": None,
                "structure_ids": [],
                "usages": (
                    {
                        event_id: []
                        for event_id, event in contract["events"].items()
                        if availability_id in event.get("availability", [])
                    }
                    if definition["kind"] == "logic" else {}
                ),
                "reason": "",
            }
            for availability_id, definition in contract["availability"].items()
        },
        "probes": {
            probe_id: {
                "entry_violation": None,
                "violations": {},
                "reason": "",
            }
            for probe_id in contract["probes"]
        },
        "trigger_dispositions": {
            "ref_%09d_%03d" % (sequence, index): {
                "operation_sequence": sequence,
                "trigger_index": index,
                "disposition": None,
                "event_ids": [],
            }
            for sequence, index in sorted(current_triggers)
        },
    }


def build_round_resources(
    run_root: Path,
    case_root: Path,
    gt_directory_ref: str,
    round_id: str,
    contract: Mapping[str, Any],
    current_triggers: Iterable[Tuple[int, int]],
) -> Tuple[Path, Dict[str, Any]]:
    """Regenerate the small reusable manifest and blank worksheet for a Round."""
    run_root = run_root.resolve()
    case_root = case_root.resolve()
    snapshot_ref = "Data/Log/snapshots/%s.json" % round_id
    snapshot_path = (run_root / snapshot_ref).resolve()
    snapshot = require_mapping(read_json(snapshot_path), "snapshot")
    log_position = snapshot["log_position"]
    snapshot_data = require_mapping(snapshot["data"], "snapshot.data")
    snapshot_data_root = (run_root / snapshot_data["ref"]).resolve()
    expected_snapshot_root = (run_root / "Snapshots" / round_id / "Data").resolve()
    require(
        snapshot_data_root == expected_snapshot_root,
        "snapshot Data ref does not match its Round: %s" % snapshot_data["ref"],
    )
    snapshot_data_sha256 = hash_directory(snapshot_data_root)
    require(
        snapshot_data_sha256 == snapshot_data["hash"],
        "snapshot Data hash does not match metadata: %s" % round_id,
    )

    snapshot_data_files = []
    listed_paths = set()
    for domain in ("Graph", "Item", "Logic"):
        domain_root = snapshot_data_root / domain
        require(domain_root.is_dir(), "snapshot Data domain is missing: %s" % domain)
        for path in sorted(domain_root.rglob("*.json")):
            resolved = path.resolve()
            try:
                resolved.relative_to(snapshot_data_root)
            except ValueError:
                require(False, "Snapshot inventory path escapes Snapshot Data: %s" % path)
            require(
                str(resolved) not in listed_paths,
                "Snapshot inventory resolves the same file more than once: %s" % resolved,
            )
            listed_paths.add(str(resolved))
            snapshot_data_files.append(str(resolved))

    operation_root = (run_root / "Data" / "Log" / "operations").resolve()
    operations = []
    for path in sorted(operation_root.glob("*.json")):
        resolved = path.resolve()
        try:
            resolved.relative_to(operation_root)
        except ValueError:
            require(False, "operation Log path escapes Data/Log/operations: %s" % path)
        operation = require_mapping(read_json(resolved), str(resolved))
        sequence = operation.get("operation_sequence")
        require(
            isinstance(sequence, int) and not isinstance(sequence, bool),
            "operation Log has an invalid operation_sequence: %s" % resolved,
        )
        if sequence > log_position:
            continue
        require(
            str(resolved) not in listed_paths,
            "evidence inventory resolves the same file more than once: %s" % resolved,
        )
        listed_paths.add(str(resolved))
        operations.append(str(resolved))
    gt_files = _gt_inventory(case_root, gt_directory_ref)
    source_ref = "%s/%s.md" % (gt_directory_ref, round_id)
    source_path = safe_case_path(case_root, source_ref, "%s GT" % round_id)
    require(source_path.is_file(), "%s GT document is missing" % round_id)
    run_state = require_mapping(read_json(run_root / "run_state.json"), "run state")
    manifest: Dict[str, Any] = {
        "format_version": 7,
        "run_id": run_state["run_id"],
        "case_id": run_state["case_id"],
        "round_id": round_id,
        "log_position": log_position,
        "contract": dict(contract),
        "contract_source": {
            "ref": source_ref,
            "sha256": sha256_text(source_path.read_text(encoding="utf-8")),
            "contract_sha256": sha256_json(contract),
        },
        "ground_truth": {
            "directory_ref": gt_directory_ref,
            "directory_sha256": gt_fingerprint(case_root, gt_directory_ref),
            "files": gt_files,
        },
        "evidence": {
            "snapshot_data_sha256": snapshot_data_sha256,
            "snapshot_data_files": snapshot_data_files,
            "operations": operations,
        },
        "round_boundary": {
            "snapshot_ref": snapshot_ref,
            "log_position": log_position,
        },
        "write_boundary": "This Round directory only; fill worksheet.yaml",
    }

    resource = run_root / "Evaluation" / "Rounds" / round_id
    resource.mkdir(parents=True, exist_ok=True)
    write_json(resource / "manifest.json", manifest)
    write_yaml(resource / "worksheet.template.yaml", _worksheet(
        round_id, contract, current_triggers
    ))
    return resource, manifest


def create_attempt_round(resource: Path, destination: Path) -> Path:
    """Create one writable Round attempt from the small reusable resources."""
    destination.mkdir(parents=True, exist_ok=False)
    shutil.copy2(str(resource / "manifest.json"), str(destination / "manifest.json"))
    shutil.copy2(
        str(resource / "worksheet.template.yaml"),
        str(destination / "worksheet.yaml"),
    )
    return destination
