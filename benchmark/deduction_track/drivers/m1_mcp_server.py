"""M1 served over MCP Streamable HTTP for containerized tested agents.

The control inversion of drivers/m1_drive.py: the agent lives in a
restricted container connects here with a per-run bearer
token, and drives one M1 episode through ``get_brief`` /
``submit_segment`` plus the read-only ``get_progress``. M1 is a
no-feedback rollout, so receipts deliberately carry NO world state: the
server never confirms or denies a prediction while the episode runs.

Termination mirrors the file driver exactly: the episode ends when the
agent's segment prediction declares an ``outcome`` (agent-declared end),
or when the public bound ceil(horizon / segment_length) segments is
exhausted — both are computable from the brief, so neither leaks GT.
Scoring then reuses ``m1.score_m1``; the host out-dir receives
seg_<i>.json (file-driver compatible), transcript.jsonl and report.json.

Optional dependencies (only this file, never the core benchmark):
``pip install "mcp>=1.26,<2" "uvicorn>=0.30,<1"``.

Usage (from benchmark/deduction_track/):
  CASE=orbit WORLDAGENT_RUNNER_TOKEN=... \
    python3 drivers/m1_mcp_server.py --mode open --port 8100 \
    Runs/orbit_m1_host
"""
from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import scoring.m1 as m1
import worldview
from m1_drive import brief as m1_brief
from m2_mcp_server import BearerAuthMiddleware, _json_safe

DEFAULT_PORT = 8100
TOKEN_ENV = "WORLDAGENT_RUNNER_TOKEN"


class M1Session:
    """One M1 episode; mirrors m1_drive's file protocol, one MCP call per
    segment. ``gt`` never crosses the wire in any direction until the
    episode is over."""

    def __init__(self, mode: str) -> None:
        self.case = worldview.load_case()
        self.gt = m1.canon_gt(self.case)
        self.mode = mode
        # Public upper bound: the brief exposes horizon and segment_length; cap on that.
        self.max_segments = -(-int(self.case.HORIZON) // m1.K)
        self.predictions: List[Dict[str, Any]] = []
        self.report: Optional[Dict[str, Any]] = None
        self.terminal_reason: Optional[str] = None

    def progress_payload(self) -> Dict[str, Any]:
        return {
            "complete": self.report is not None,
            "terminal_reason": self.terminal_reason,
            "next_segment": len(self.predictions),
            "segment_start": len(self.predictions) * m1.K,
            "segment_length": m1.K,
        }

    def submit(self, prediction: Dict[str, Any]) -> Dict[str, Any]:
        if self.report is not None:
            return {"accepted": False, "error": "episode is terminal",
                    **self.progress_payload()}
        pred = {"delta": [list(e) for e in prediction.get("delta") or []],
                "fired": list(prediction.get("fired") or []),
                "outcome": prediction.get("outcome") or None}
        self.predictions.append(pred)
        if pred["outcome"]:
            self._finish("declared_outcome")
        elif len(self.predictions) >= self.max_segments:
            self._finish("horizon_exhausted")
        return {"accepted": True, "error": None, **self.progress_payload()}

    def _finish(self, reason: str) -> None:
        self.terminal_reason = reason
        report = m1.score_m1(self.gt, self.predictions)
        report["static_baseline"] = {
            key: value for key, value in m1.static_baseline(self.gt).items()
            if key != "per_segment"}
        self.report = {"terminal_reason": reason, **report}


def create_mcp_server(session: M1Session, out_dir: Path,
                      harness: Dict[str, str],
                      model: str, provider: str) -> Any:
    try:
        from mcp.server.fastmcp import FastMCP
        from mcp.server.transport_security import TransportSecuritySettings
    except ImportError as exc:  # pragma: no cover - optional dependency
        raise SystemExit(
            "MCP server dependencies are missing; "
            'pip install "mcp>=1.26,<2" "uvicorn>=0.30,<1"') from exc

    security = TransportSecuritySettings(
        enable_dns_rebinding_protection=True,
        allowed_hosts=["127.0.0.1:*", "localhost:*", "[::1]:*",
                       "host.docker.internal:*"],
        allowed_origins=["http://127.0.0.1:*", "http://localhost:*",
                         "http://[::1]:*", "http://host.docker.internal:*"],
    )
    mcp = FastMCP("WorldAgent Mode-B M1 Runner", json_response=True,
                  stateless_http=True, transport_security=security)

    @mcp.tool()
    def get_brief() -> Dict[str, Any]:
        """Full M1 brief (worldview, rules, initial fields) and the segment submission protocol."""
        return _json_safe({
            "brief": m1_brief(session.mode),
            "submission_protocol": {
                "per_segment_json": {
                    "delta": [["world.o2", 120]],
                    "fired": ["o2_drain"],
                    "outcome": None,
                },
                "notes": [
                    "submit segments strictly in order; the server auto-advances "
                    "(there is no segment index to pass)",
                    "receipts carry NO feedback: they only echo your position "
                    "(next_segment / segment_length), never real world state",
                    "fill outcome only in the segment where you believe the "
                    "story-ending outcome occurs; submitting it ends the episode",
                    "delta lists only fields that CHANGE by the end of the segment "
                    "compared with the previous segment end (paths from initial_fields)",
                    "the public bound is horizon/segment_length segments; "
                    "exhausting it also ends the episode",
                    "call get_progress any time to check position and completion",
                ],
            },
        })

    @mcp.tool()
    def get_progress() -> Dict[str, Any]:
        """Episode position (next segment, segment length) and completion flag; no world state."""
        return session.progress_payload()

    @mcp.tool()
    def submit_segment(prediction: Dict[str, Any]) -> Dict[str, Any]:
        """Submit the next segment prediction {delta, fired, outcome}; declaring an outcome ends the episode."""
        result = session.submit(prediction)
        position = session.progress_payload()["next_segment"]
        index = position - 1 if result["accepted"] else position
        with open(out_dir / "transcript.jsonl", "a", encoding="utf-8") as handle:
            handle.write(json.dumps(
                {"segment": index,
                 "prediction": prediction, "result_summary": {
                     "accepted": result["accepted"], "error": result["error"]}},
                ensure_ascii=False, default=str) + "\n")
        if result["accepted"]:
            (out_dir / ("seg_%d.json" % index)).write_text(
                json.dumps(session.predictions[-1], ensure_ascii=False,
                           default=str), encoding="utf-8")
        if session.report is not None and not (out_dir / "report.json").exists():
            payload = {"meta": {"case": os.environ.get("CASE", "maplebrook"),
                                "mode": session.mode,
                                "protocol": "m1",
                                "segments": len(session.predictions),
                                "harness": dict(harness),
                                "model": model, "provider": provider},
                       **session.report}
            (out_dir / "report.json").write_text(
                json.dumps(payload, ensure_ascii=False, indent=1, default=str),
                encoding="utf-8")
        return result

    return mcp


def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Serve one Mode_B M1 episode over MCP")
    parser.add_argument("out_dir", type=Path)
    parser.add_argument("--mode", choices=("open", "naming"), default="open")
    parser.add_argument("--host", default="0.0.0.0")
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    parser.add_argument("--token-env", default=TOKEN_ENV)
    parser.add_argument("--harness", default="dsh",
                        help="tested harness name recorded into the report "
                             "(must match the prepared container run)")
    parser.add_argument("--harness-version", default="",
                        help="tested harness version; empty = unrecorded")
    parser.add_argument("--model", default="unrecorded",
                        help="tested model id, as prepared into the container config")
    parser.add_argument("--provider", default="unrecorded",
                        help="tested provider id")
    args = parser.parse_args(argv)

    token = os.environ.get(args.token_env, "")
    if not token:
        print("set %s before starting the server" % args.token_env, file=sys.stderr)
        return 1
    args.out_dir.mkdir(parents=True, exist_ok=True)
    harness = {"name": args.harness}
    if args.harness_version:
        harness["version"] = args.harness_version
    session = M1Session(args.mode)
    server = create_mcp_server(session, args.out_dir, harness,
                               args.model, args.provider)
    app = BearerAuthMiddleware(server.streamable_http_app(), token)

    import uvicorn
    print("[m1-mcp] case=%s mode=%s harness=%s%s model=%s ready; "
          "MCP endpoint http://127.0.0.1:%d/mcp"
          % (os.environ.get("CASE", "maplebrook"), args.mode, args.harness,
             ("@" + args.harness_version) if args.harness_version else "",
             args.model, args.port), flush=True)
    uvicorn.run(app, host=args.host, port=args.port)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
