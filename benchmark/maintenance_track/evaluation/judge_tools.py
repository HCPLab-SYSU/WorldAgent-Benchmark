#!/usr/bin/env python3
"""Read-only help/verify tools for a single pinned DSH Round worksheet.

This stdio service is not the Agent Runner. It never calls a model, submits an
Engine operation, rewrites answers, computes scores or publishes an attempt.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import sys
from typing import Any, Dict, Literal, Mapping

# DSH starts this file by absolute path; do not depend on its Round cwd or on
# a PYTHONPATH inherited through the MCP client's scrubbed environment.
if __package__ in (None, ""):
    sys.path.insert(0, str(Path(__file__).resolve().parents[3]))

from benchmark.maintenance_track.common import BenchmarkError, read_json, require, sha256_text
from benchmark.maintenance_track.evaluation.evaluator import load_task_text, round_validation_context, validate_round_answers
from benchmark.maintenance_track.evaluation.workspace import _worksheet
from benchmark.maintenance_track.authoring.yaml_subset import read_yaml

Section = Literal["all", "events", "availability", "probes", "trigger_dispositions"]


class JudgeTools:
    def __init__(self, config: Mapping[str, Any]):
        self.workspace = Path(config["workspace"]).resolve()
        self.run_root = Path(config["run_root"]).resolve()
        self.round_id = config["round_id"]
        self.contract = config["contract"]
        self.manifest_sha256 = config["manifest_sha256"]
        self.instructions = load_task_text(self.round_id)
        self.context = None

    def help(self, section: Section = "all") -> Dict[str, Any]:
        """Return the authoritative fill rules, field shapes and fixed A kinds."""
        require(section in ("all", "events", "availability", "probes", "trigger_dispositions"),
                "unknown help section")
        # Examples use the SAME template generator as the evaluator, not a
        # separately maintained output schema that could silently drift.
        template = _worksheet(self.round_id, self.contract, [(1, 0)])
        examples = {}
        for key in ("events", "availability", "probes", "trigger_dispositions"):
            if section not in ("all", key):
                continue
            rows = list(template[key].items())
            if key == "availability":
                seen = set()
                chosen = []
                for name, row in rows:
                    if row["kind"] not in seen:
                        chosen.append((name, row))
                        seen.add(row["kind"])
                examples[key] = dict(chosen)
            else:
                examples[key] = dict(rows[:1])
        rules = self.instructions
        if section != "all":
            marker = "### " + section + "\n"
            rules = rules.split(marker, 1)[1]
            # Keep #### subheadings (Logic/Item/Type), stop at the next section.
            rules = rules.split("\n### ", 1)[0].split("\n## ", 1)[0].strip()
        response = {
            "round_id": self.round_id,
            "section": section,
            "rules": rules,
            "row_examples": examples,
            "note": "A null in the examples means an unfilled answer, not a value you may submit; "
                    "the ordinal numbers in trigger examples are not evidence. "
                    "Keep every fixed row of the current worksheet; when an entry violates no rule use null, not false. "
                    "Call verify before finishing; it does not judge semantic correctness or guarantee the cross-Round settlement passes.",
        }
        if section in ("all", "availability"):
            response["fixed_availability_kinds"] = {
                key: row["kind"] for key, row in self.contract["availability"].items()
            }
            response["fixed_usage_events"] = {
                key: list(row["usages"]) for key, row in template["availability"].items()
            }
        return response

    def verify(self) -> Dict[str, Any]:
        """Check only this worksheet via the final schema/ledger/lifecycle path."""
        try:
            manifest = self.workspace / "manifest.json"
            require(manifest.resolve().parent == self.workspace, "manifest path escapes this Round")
            require(sha256_text(manifest.read_text(encoding="utf-8")) == self.manifest_sha256,
                    "manifest.json was changed; it is prefilled and must not be edited")
            path = self.workspace / "worksheet.yaml"
            require(path.resolve().parent == self.workspace, "worksheet path escapes this Round")
            artifact_sha256 = sha256_text(path.read_text(encoding="utf-8"))
            value = read_yaml(path)
            if self.context is None:
                self.context = round_validation_context(self.run_root, self.round_id, self.contract)
            validate_round_answers(value, self.contract, self.context)
            require(sha256_text(path.read_text(encoding="utf-8")) == artifact_sha256,
                    "worksheet changed during verify; verify again after finishing edits")
            return {
                "valid": True,
                "round_id": self.round_id,
                "worksheet_sha256": artifact_sha256,
                "message": "This Round's format, reference, ledger and lifecycle checks passed; this does not "
                           "prove semantic correctness, excludes cross-Round merge checks, and has not "
                           "written answers or published scores.",
            }
        except (BenchmarkError, OSError, ValueError, KeyError, TypeError) as exc:
            return {
                "valid": False, "round_id": self.round_id, "error": str(exc),
                "next": "Use help to look up the rules for the offending fields; fix only worksheet.yaml, "
                        "then verify again. Do not fabricate bindings or semantic judgments to pass "
                        "format validation.",
            }


def create_server(judge: JudgeTools) -> Any:
    from mcp.server.fastmcp import FastMCP
    from mcp.types import ToolAnnotations

    server = FastMCP("WorldAgent Judge Tools")
    readonly = ToolAnnotations(readOnlyHint=True, destructiveHint=False, idempotentHint=True, openWorldHint=False)

    @server.tool(annotations=readonly)
    def help(section: Section = "all") -> Dict[str, Any]:
        """Retrieve worksheet schema/rules any time, including after compaction.

        Sections: all, events, availability, probes, trigger_dispositions.
        Preserves fixed A kinds and usage rows. Use this instead of guessing.
        """
        return judge.help(section)

    @server.tool(annotations=readonly)
    def verify() -> Dict[str, Any]:
        """Read-only validation of this Round's worksheet.yaml; call before finishing.

        Returns valid/error using evaluator schema, ledger and lifecycle checks.
        Does not judge semantics, modify answers, compute scores or run an API.
        Fix reported formatting/binding errors and call again before submitting.
        """
        return judge.verify()

    return server


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--context", type=Path, required=True)
    parser.add_argument("--context-sha256", required=True)
    args = parser.parse_args()
    require(sha256_text(args.context.read_text(encoding="utf-8")) == args.context_sha256,
            "Judge tool startup context was modified")
    create_server(JudgeTools(read_json(args.context))).run(transport="stdio")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
