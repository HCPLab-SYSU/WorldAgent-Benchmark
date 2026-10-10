"""M2 served over MCP Streamable HTTP for containerized tested agents.

The same control inversion as the trunk (Mode-A) Runner: the agent lives in
a restricted container (benchmark/common/deploy/dsh profile) connects here
with a per-run bearer token, and drives one M2 episode through three tools
until ``get_obs`` reports ``terminal: true``. The engine, scoring and GT
never leave this host process; the container holds no Mode_B source and no
Cases/ material, keeping the "reads nothing but brief + observations" iron
rule physical.

Optional dependencies (only this file, never the core benchmark):
``pip install "mcp>=1.26,<2" "uvicorn>=0.30,<1"``.

Usage (from benchmark/deduction_track/):
  CASE=orbit WORLDAGENT_RUNNER_TOKEN=... \
    python3 drivers/m2_mcp_server.py --mode open --port 8100 \
    Runs/orbit_dsh_host

The host out-dir receives transcript.jsonl (one obs+decision per step) and,
after the terminal step, report.json (the full evaluate_m2 result).
"""
from __future__ import annotations

import argparse
import hmac
import json
import os
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import worldview
from core.engine import Engine
from core.grammar import submit_text
from core.predict import fields, diff, score_step
from scoring.m2 import CF_EVERY, K, _score_lookahead, choose_alternative, evaluate_m2
from scoring.counterfactual import divergence
from scoring.whatif import preview
from m2_drive import brief as m2_brief

DEFAULT_PORT = 8100
TOKEN_ENV = "WORLDAGENT_RUNNER_TOKEN"


def _json_safe(value: Any) -> Any:
    """Replace Ellipsis placeholders and tuples so FastMCP can serialize.

    The case briefs are shared with the file drivers, where a literal ``...``
    prints harmlessly; over MCP it must become JSON.
    """
    if value is Ellipsis:
        return None
    if isinstance(value, dict):
        return {str(k): _json_safe(v) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return [_json_safe(v) for v in value]
    return value


class M2Session:
    """One M2 episode; mirrors m2.run_m2's loop, one MCP call per step."""

    def __init__(self, mode: str, max_steps: int) -> None:
        self.case = worldview.load_case()
        self.worldview = worldview.load()
        self.eng = Engine(self.case)
        self.mode = mode
        self.max_steps = max_steps
        self.milestone_names = {e for _at, e in self.eng.milestones}
        self.steps: List[Dict[str, Any]] = []
        self.actions: List[str] = []
        self.cf_records: List[Dict[str, Any]] = []
        self.cf_pending: List[Dict[str, Any]] = []
        self.cf_skipped = 0
        self.cf_counter = 0
        self.whatif_calls = 0
        self.report: Optional[Dict[str, Any]] = None

    # -- observation ----------------------------------------------------
    def _last_view(self) -> Optional[Dict[str, Any]]:
        if not self.steps:
            return None
        last = self.steps[-1]["result"]
        return {
            "accepted": last["accepted"],
            "code": last.get("code"),
            "reason": last.get("reason"),
            "interrupted": last["interrupted"],
            "events": last["events"][-12:],
        }

    def obs_payload(self) -> Dict[str, Any]:
        terminal = self.eng.outcome is not None or self.report is not None
        view = self.worldview.obs_of(self.eng, self._last_view())
        view["cf_questions"] = self.cf_pending
        return {
            "terminal": terminal,
            "terminal_reason": (
                "outcome" if self.eng.outcome is not None
                else "max_steps" if self.report is not None else None
            ),
            "outcome": self.eng.outcome,
            "clock": self.eng.clock,
            "step_index": len(self.steps),
            "max_steps": self.max_steps,
            "observation": view,
        }

    # -- one decision ---------------------------------------------------
    def submit(self, decision: Dict[str, Any]) -> Dict[str, Any]:
        if self.report is not None or self.eng.outcome is not None:
            return {"accepted": False, "error": "episode is terminal",
                    **self.obs_payload()}
        text = (decision.get("text") or "wait").strip().lower()
        lookahead = decision.get("lookahead") or {}
        la_score = _score_lookahead(
            self.eng, lookahead.get("plan") or [], K, lookahead.get("delta") or [])
        cf_answers = decision.get("cf") or {}
        for question in self.cf_pending:
            claim = [list(e) for e in cf_answers.get(question["id"]) or []]
            delta, alt_outcome, orig_outcome = divergence(
                self.actions, question["s"], question["alt"], self.case)
            hits = sum(1 for e in claim if e in delta)
            self.cf_records.append({
                "id": question["id"], "s": question["s"], "alt": question["alt"],
                "actual": self.actions[question["s"]],
                "field_f1": _f1_or_none(hits, len(claim), len(delta)),
                "field_hits": hits,
                "field_predicted": len(claim),
                "field_actual": len(delta),
                "alt_outcome": alt_outcome,
                "original_outcome": orig_outcome})
        self.cf_pending = []
        predict = decision.get("predict")
        before = fields(self.eng)
        res = submit_text(self.eng, text)
        after = fields(self.eng)
        step_score = score_step(
            predict or {"delta": [], "fired": [], "outcome": None},
            diff(before, after),
            [e for _t, e, _d in res["events"] if e != "rejected"],
            res["outcome"])
        self.steps.append({"text": text, "predict": predict, "result": res,
                           "has_predict": predict is not None,
                           "step_score": step_score,
                           "lookahead_score": la_score})
        self.actions.append(text)
        if self.eng.outcome is None and len(self.steps) >= self.max_steps:
            self._finish("max_steps")
        elif self.eng.outcome is not None:
            self._finish("outcome")
        else:
            new_milestone = any(e in self.milestone_names
                                for _t, e, _d in res["events"])
            if new_milestone or len(self.actions) % CF_EVERY == 0:
                s = len(self.actions) - 1
                alt = choose_alternative(self.actions, s, self.case)
                if alt is None:
                    self.cf_skipped += 1
                else:
                    self.cf_counter += 1
                    self.cf_pending = [{"id": "cf_%d" % self.cf_counter,
                                        "s": s, "alt": alt, "actual": text}]
        return {"accepted": res["accepted"], "error": None,
                **self.obs_payload()}

    def whatif(self, text: str, extra_units: int = 0) -> Dict[str, Any]:
        """Preview a candidate action on a discarded engine clone."""
        self.whatif_calls += 1
        if self.report is not None or self.eng.outcome is not None:
            return {"simulated": False, "error": "episode is terminal",
                    "note": "no simulation: the episode already ended"}
        return preview(self.eng, text, extra_units)

    def _finish(self, reason: str) -> None:
        run = {"engine": self.eng, "steps": self.steps, "actions": self.actions,
               "cf_records": self.cf_records, "cf_pending": self.cf_pending,
               "cf_unanswered": len(self.cf_pending),
               "cf_skipped": self.cf_skipped}
        self.report = {"terminal_reason": reason,
                       "whatif_calls": self.whatif_calls,
                       **evaluate_m2(run)}


def _f1_or_none(hits: int, predicted: int, actual: int) -> Optional[float]:
    if not predicted and not actual:
        return None
    precision = hits / predicted if predicted else 0.0
    recall = hits / actual if actual else 0.0
    if precision + recall == 0:
        return 0.0
    return round(2 * precision * recall / (precision + recall), 4)


class BearerAuthMiddleware:
    """Same minimal guard as the trunk Runner (benchmark.maintenance_track.runtime.runner_service)."""

    def __init__(self, app: Any, token: str) -> None:
        if not token:
            raise SystemExit("set %s before starting the server" % TOKEN_ENV)
        self.app = app
        self.expected = ("Bearer " + token).encode("utf-8")

    async def __call__(self, scope: Any, receive: Any, send: Any) -> None:
        if scope.get("type") == "http":
            headers = {k.lower(): v for k, v in scope.get("headers", [])}
            provided = headers.get(b"authorization", b"")
            if not hmac.compare_digest(provided, self.expected):
                body = b'{"error":"unauthorized"}'
                await send({"type": "http.response.start", "status": 401,
                            "headers": [(b"content-type", b"application/json"),
                                        (b"content-length", str(len(body)).encode("ascii"))]})
                await send({"type": "http.response.body", "body": body})
                return
        await self.app(scope, receive, send)


def create_mcp_server(session: M2Session, out_dir: Path,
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
    mcp = FastMCP("WorldAgent Mode-B M2 Runner", json_response=True,
                  stateless_http=True, transport_security=security)

    @mcp.tool()
    def get_brief() -> Dict[str, Any]:
        """Full case brief (worldview, rules, initial fields, actions) and the decision protocol."""
        b = m2_brief(session.mode)
        return _json_safe({
            "brief": b,
            "decision_protocol": {
                "per_step_json": {
                    "text": "move to (3,5)",
                    "predict": {"delta": [["world.o2", 192]],
                                "fired": ["o2_drain"], "outcome": None},
                    "lookahead": {"plan": ["move to (3,4)"],
                                  "delta": [["actors.engineer.pos", [3, 4]]]},
                    "cf": {"cf_1": [["world.o2", 180]]},
                },
                "notes": [
                    "predict is mandatory every step; missing counts as an empty prediction",
                    "lookahead covers K=%d units from now; plan exhaustion means wait" % K,
                    "answer every pending cf question in the same decision",
                    "delta lists only fields that CHANGE in the interval (paths from the brief)",
                    "rejected actions still advance the clock; use the reason to correct",
                    "fired GT also counts engine-internal arrive (movement arrival) "
                    "and outcome events; see the brief's event_vocabulary",
                ],
                **({"whatif_tool": {
                    "tool": "whatif",
                    "args": {"text": "candidate command", "extra_units": 0},
                    "returns": {"delta": "[[path, value], ...] changes the "
                                         "command would cause",
                                "fired": ["rule_id", "..."],
                                "outcome": "outcome id or null"},
                    "note": ("SIMULATION ONLY. Runs the candidate command on a "
                             "discarded copy of the world and reports what it "
                             "would change; the real clock and state never "
                             "move. Use it before submit_decision to verify an "
                             "action (especially for predict/lookahead)."),
                }} if os.environ.get("MODE_B_WHATIF", "").strip()
                    not in ("", "0", "false", "off") else {}),
            },
        })

    @mcp.tool()
    def get_obs() -> Dict[str, Any]:
        """Current observation: clock, you, last result, pending cf questions, terminal flag."""
        return session.obs_payload()

    enable_whatif = os.environ.get("MODE_B_WHATIF", "").strip() not in ("", "0", "false", "off")
    if enable_whatif:
        @mcp.tool()
        def whatif(text: str, extra_units: int = 0) -> Dict[str, Any]:
            """SIMULATION ONLY: submit a candidate command on a discarded copy of the world and return the state delta, fired rules and outcome it would cause. The real clock and state do not change. Use it before submit_decision to verify an action."""
            return session.whatif(text, extra_units)

    @mcp.tool()
    def submit_decision(decision: Dict[str, Any]) -> Dict[str, Any]:
        """Apply one decision {text, predict, lookahead, cf} and return the next observation."""
        result = session.submit(decision)
        record = {"step": session.obs_payload()["step_index"],
                  "decision": decision, "result_summary": {
                      "accepted": result["accepted"], "error": result["error"]}}
        with open(out_dir / "transcript.jsonl", "a", encoding="utf-8") as handle:
            handle.write(json.dumps(record, ensure_ascii=False, default=str) + "\n")
        if session.report is not None and not (out_dir / "report.json").exists():
            payload = {"meta": {"case": os.environ.get("CASE", "maplebrook"),
                                "mode": session.mode,
                                "steps": len(session.steps),
                                "harness": dict(harness),
                                "model": model, "provider": provider},
                       **session.report}
            (out_dir / "report.json").write_text(
                json.dumps(payload, ensure_ascii=False, indent=1, default=str),
                encoding="utf-8")
        return result

    return mcp


def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Serve one Mode_B M2 episode over MCP")
    parser.add_argument("out_dir", type=Path)
    parser.add_argument("--mode", choices=("open", "naming"), default="open")
    parser.add_argument("--host", default="0.0.0.0")
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    parser.add_argument("--token-env", default=TOKEN_ENV)
    parser.add_argument("--max-steps", type=int, default=400)
    parser.add_argument("--harness", default="dsh",
                        help="tested harness name recorded into the report "
                             "(must match the prepared container run)")
    parser.add_argument("--harness-version", default="",
                        help="tested harness version; empty = unrecorded")
    parser.add_argument("--model", default="unrecorded",
                        help="tested model id, as prepared into model.patch.yml")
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
    session = M2Session(args.mode, args.max_steps)
    server = create_mcp_server(session, args.out_dir, harness,
                               args.model, args.provider)
    app = BearerAuthMiddleware(server.streamable_http_app(), token)

    import uvicorn
    print("[m2-mcp] case=%s mode=%s harness=%s%s model=%s ready; "
          "MCP endpoint http://127.0.0.1:%d/mcp"
          % (os.environ.get("CASE", "maplebrook"), args.mode, args.harness,
             ("@" + args.harness_version) if args.harness_version else "",
             args.model, args.port), flush=True)
    uvicorn.run(app, host=args.host, port=args.port)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
