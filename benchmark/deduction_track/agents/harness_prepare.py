"""Prepare a credential-free container Run for a Mode_B episode (dsh/paos).

Pure standard library: this tool only *builds* files, so Mode_B keeps its
copy-and-run property for everything at runtime. dsh reuses the trunk's
benchmark/common/deploy/dsh profile template; paos reuses the trunk PAOS container, whose
single image (benchmark/common/deploy/paos/Dockerfile) also installs the Mode-B adapter
(benchmark/deduction_track/agents/paos_agent.py as /opt/worldagent/deduction_agent.py; the
Mode-B compose below overrides the entrypoint to select it).
Both read the matching benchmark/common/config/api_request.json harness section — no S import, no
secret on disk. See HARNESS.md for the full flow.

Usage (from benchmark/deduction_track/):
  CASE=orbit python3 agents/harness_prepare.py Runs/orbit_dsh --harness dsh
  CASE=orbit python3 agents/harness_prepare.py Runs/orbit_paos --harness paos
"""
from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import sys
from pathlib import Path
from typing import Any, Dict, Optional

MODE_B_ROOT = Path(__file__).resolve().parent.parent
PROJECT_ROOT = MODE_B_ROOT.parent.parent
PROFILE_TEMPLATE = PROJECT_ROOT / "benchmark" / "common" / "deploy" / "dsh" / "profile"
DEFAULT_PORT = 8100

AGENTS_MD_M2 = """# Mode-B Tested Agent Protocol (M2 closed loop)

You are the tested agent of a WorldAgent Mode-B episode. The world lives in
a host-side engine; you reach it only through the MCP tools
(`mcp__worldagent__get_brief`, `mcp__worldagent__get_obs`,
`mcp__worldagent__whatif`, `mcp__worldagent__submit_decision`). Everything
else you see is your own workspace memory, never world state.

## Loop

1. Call `get_brief` once: background, map, rules, initial fields, the action
   surface and the exact decision JSON protocol.
2. Call `get_obs`: clock, your state, the previous step's result (rejections
   include a reason — use it), pending counterfactual questions.
3. (Optional) Call `whatif` with a candidate command before committing: it
   runs the command on a discarded copy of the world and returns the
   `delta`/`fired`/`outcome` it would cause. This is a simulation only — the
   real clock and state never change — so use it to verify an action before
   submitting it.
4. Reply with exactly one decision JSON via `submit_decision`:
   `{"text": ..., "predict": {...}, "lookahead": {...}, "cf": {...}}`.
   `predict` is mandatory every step; `lookahead` predicts the next window
   under your plan; answer every pending `cf` question in the same decision.
5. Repeat 2-4 until `get_obs` returns `terminal: true`. Never stop early and
   never fabricate world state — only the engine's observations are real.

## Rules

- Do not read or write anything outside this workspace; the world cannot be
  changed from files.
- A `whatif` result is a simulation of a discarded copy; never treat it as
  the current world state, and never submit the same action just because you
  simulated it.
- Rejected actions still advance the clock; correct your understanding from
  the rejection reason instead of retrying blindly.
- Predict changes only (`delta`), using the paths from the brief; report
   every change you expect, including `arrive` on movement.
"""

TASK_TXT_M2 = """Execute this WorldAgent Mode-B episode now.
Start with mcp__worldagent__get_brief, then loop get_obs -> submit_decision
(one JSON decision per observation) until get_obs reports terminal true.
You may call mcp__worldagent__whatif to simulate a candidate command before
submitting it; it never advances the real world. Follow AGENTS.md exactly; do
not stop at explaining a plan."""

AGENTS_MD_M1 = """# Mode-B Tested Agent Protocol (M1 pure rollout)

You are the tested agent of a WorldAgent Mode-B M1 episode. The world lives
in a host-side engine you never act on and never observe: you reach it only
through the MCP tools (`mcp__worldagent__get_brief`,
`mcp__worldagent__submit_segment`, read-only
`mcp__worldagent__get_progress`). Everything else you see is your own
workspace memory, never world state.

## Loop

1. Call `get_brief` once: background, map, rules, initial fields, the
   horizon, the segment length and the exact per-segment prediction JSON
   protocol.
2. Predict the zero-intervention world evolution segment by segment, in
   order, with `submit_segment`: exactly one JSON per segment
   `{"delta": [[path, value], ...], "fired": [...], "outcome": null}`.
   `delta` lists only fields that CHANGE by the end of that segment
   compared with the previous segment end (paths from the brief).
3. Receipts carry NO feedback — the server never confirms or denies a
   prediction while the episode runs. Never fabricate observations.
4. Fill `outcome` only in the segment where you believe the story-ending
   outcome occurs; submitting it ends the episode. Exhausting the public
   bound horizon/segment_length also ends it.

## Rules

- Do not read or write anything outside this workspace; the world cannot be
  changed or queried from files.
- Segments are strictly sequential and server-side auto-advanced; there is
  no segment index to pass and no way to revise an earlier segment.
"""

TASK_TXT_M1 = """Execute this WorldAgent Mode-B M1 episode now.
Start with mcp__worldagent__get_brief, then submit every segment prediction
in order via mcp__worldagent__submit_segment until you declare the outcome
segment. Follow AGENTS.md exactly; do not stop at explaining a rollout."""

COMPOSE_TEMPLATE = """name: __PROJECT_NAME__
services:
  dsh-agent:
    image: __DSH_IMAGE__
    user: "__EPISODE_UID__:__EPISODE_GID__"
    init: true
    read_only: true
    working_dir: /agent-workspace
    environment:
      HOME: /tmp/dsh-home
      DSH_PERMISSION_MODE: workspace-write
      DSH_TELEMETRY_DISABLED: "1"
      __API_KEY_ENV__: ${__API_KEY_ENV__:?set __API_KEY_ENV__}
      WORLDAGENT_RUNNER_TOKEN: ${WORLDAGENT_RUNNER_TOKEN:?set WORLDAGENT_RUNNER_TOKEN}
    volumes:
      - ./profile:/etc/worldagent-dsh:ro
      - ./Workspace:/agent-workspace:rw
    tmpfs:
      - /tmp:rw,noexec,nosuid,size=512m
    extra_hosts:
      - host.docker.internal:host-gateway
    networks:
      - default
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
networks:
  default:
    ipam:
      config:
        - subnet: __SUBNET__
"""

PAOS_COMPOSE_TEMPLATE = """name: __PROJECT_NAME__
services:
  paos:
    image: __PAOS_IMAGE__
    entrypoint: ["python", "/opt/worldagent/deduction_agent.py"]
    user: "__EPISODE_UID__:__EPISODE_GID__"
    init: true
    read_only: true
    working_dir: /agent-workspace
    environment:
      HOME: /tmp/paos-home
      XDG_CACHE_HOME: /tmp/paos-cache
      PYTHONDONTWRITEBYTECODE: "1"
      PYTHONUNBUFFERED: "1"
      PAOS_CONFIG: /etc/paos/config.json
      PAOS_WORKSPACE: /agent-workspace
      PAOS_API_KEY: ${__API_KEY_ENV__:?set __API_KEY_ENV__}
      PAOS_RUNNER_URL: __RUNNER_URL__
      PAOS_MAX_TURNS: ${PAOS_MAX_TURNS:-__MAX_OUTER_TURNS__}
      DEDUCTION_PROTOCOL: "__PROTOCOL__"
      MODE_B_WHATIF: ${MODE_B_WHATIF:-}
      WORLDAGENT_RUNNER_TOKEN: ${WORLDAGENT_RUNNER_TOKEN:?set WORLDAGENT_RUNNER_TOKEN}
    volumes:
      - ./config.json:/etc/paos/config.json:ro
      - ./Workspace:/agent-workspace:rw
    tmpfs:
      - /tmp:rw,noexec,nosuid,size=512m
    extra_hosts:
      - host.docker.internal:host-gateway
    networks:
      - default
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
networks:
  default:
    ipam:
      config:
        - subnet: __SUBNET__
"""

PROTOCOLS = ("openai-completions", "openai-responses", "anthropic-messages")
HARNESSES = ("dsh", "paos")
EPISODE_PROTOCOLS = ("m1", "m2")


def _require(condition: Any, message: str) -> None:
    if not condition:
        raise SystemExit("rejected: %s" % message)


def _model_patch(section: Dict[str, Any]) -> str:
    """Mirror benchmark.maintenance_track.evaluation.dsh_adapter.write_model_patch (no secret)."""
    provider = section["provider"]
    model = section["model"]
    api_base = section["api_base"]
    api_key_env = section["api_key_env"]
    api_protocol = section["api_protocol"]
    request = section["request"]
    effort = request.get("reasoning_effort")
    compat = ""
    if api_protocol in ("openai-completions", "openai-responses"):
        compat = "        compat:\n          supportsDeveloperRole: false\n"
    reasoning_block = ""
    efforts_block = ""
    if effort is not None:
        q = json.dumps(effort, ensure_ascii=False)
        reasoning_block = "        reasoning: %s\n" % q
        efforts_block = ("            reasoningEfforts:\n              %s: %s\n" % (q, q))
    return (
        "# Generated for one Mode_B episode; contains no secret.\n"
        "- id: llm-pi-ai\n"
        "  config:\n"
        "    providers:\n"
        "      %s:\n"
        "        displayName: %s\n"
        "        apiKeyEnv: %s\n"
        "        api: %s\n"
        "        baseURL: %s\n"
        "%s%s"
        "        streamIdleTimeoutMs: %d\n"
        "        models:\n"
        "          - id: %s\n"
        "            name: %s\n"
        "            contextWindow: %d\n"
        "            maxTokens: %d\n"
        "%s"
        "- id: agent-default-model\n"
        "  config:\n"
        "    provider: %s\n"
        "    model: %s\n"
        % (provider,
           json.dumps(provider, ensure_ascii=False),
           json.dumps(api_key_env, ensure_ascii=False),
           json.dumps(api_protocol, ensure_ascii=False),
           json.dumps(api_base, ensure_ascii=False),
           compat, reasoning_block,
           request["stream_idle_timeout_seconds"] * 1000,
           json.dumps(model, ensure_ascii=False),
           json.dumps(model, ensure_ascii=False),
           request["context_window_tokens"],
           request["max_output_tokens"],
           efforts_block,
           json.dumps(provider, ensure_ascii=False),
           json.dumps(model, ensure_ascii=False))
    )


def _runner_bridge(url: str, tool_timeout_seconds: int) -> str:
    """The insert-form MCP bridge (block YAML keeps the !!js token tag)."""
    return (
        "\n# Generated by benchmark/deduction_track/agents/harness_prepare for this episode; no secret here.\n"
        "- insert:\n"
        "    - id: worldagent-runner\n"
        '      name: "@deepseek-ai/dsh-mcp-client"\n'
        "      config:\n"
        "        serverName: worldagent\n"
        "        transport: streamable-http\n"
        "        url: %s\n"
        "        headers:\n"
        "          Authorization: !!js '`Bearer ${process.env.WORLDAGENT_RUNNER_TOKEN}`'\n"
        "        toolCallTimeoutMs: %d\n"
        "        failOnStartupError: true\n"
        % (url, tool_timeout_seconds * 1000)
    )


def _paos_config(section: Dict[str, Any], runner_url: str) -> Dict[str, Any]:
    """Mirror benchmark.maintenance_track.runtime.paos_runtime._config (PAOS container config format)."""
    effort = section.get("reasoning_effort")
    if effort is not None:
        # Keep Mode_B standalone; mirror the trunk's optional-string validation.
        _require(isinstance(effort, str) and bool(effort.strip()),
                 "paos.reasoning_effort must be a non-empty string or null")
        effort = effort.strip()
    limits = section.get("limits") or {}
    provider_value: Dict[str, Any] = {"apiKey": ""}
    if section.get("api_base"):
        provider_value["apiBase"] = section["api_base"]
    return {
        "agents": {
            "defaults": {
                "workspace": "/agent-workspace",
                "model": section["model"],
                "provider": section["provider"],
                "maxTokens": limits.get("max_output_tokens", 65536),
                "contextWindowTokens": limits.get("context_window_tokens", 131072),
                "temperature": 0.1,
                "maxToolIterations": limits.get("max_tool_iterations", 1000),
                **({"reasoningEffort": effort} if effort is not None else {}),
            },
            "verification": {"serviceEnabled": False},
        },
        "providers": {section["provider"]: provider_value},
        "tools": {
            "restrictToWorkspace": True,
            "mcpServers": {
                "worldagent": {
                    "type": "streamableHttp",
                    "url": runner_url,
                    "headers": {},
                    "toolTimeout": limits.get("mcp_tool_timeout_seconds", 60),
                },
            },
        },
        "runtime": {"enabled": False, "autostartWatchdog": False},
        "gateway": {"heartbeat": {"enabled": False}},
    }


def prepare(run_dir: Path, config_path: Path, mode: str, port: int,
            image: Optional[str], run_id: Optional[str], harness: str = "dsh",
            protocol: str = "m2",
            model: Optional[str] = None, provider: Optional[str] = None,
            api_base: Optional[str] = None,
            api_key_env: Optional[str] = None,
            reasoning_effort: Optional[str] = None) -> Dict[str, Any]:
    _require(harness in HARNESSES, "unknown harness %r (choose dsh/paos)" % harness)
    _require(protocol in EPISODE_PROTOCOLS,
             "unknown episode protocol %r (choose m1/m2)" % protocol)
    if harness == "dsh":
        _require(PROFILE_TEMPLATE.is_dir(),
                 "dsh profile template missing at %s" % PROFILE_TEMPLATE)
    _require(not run_dir.exists(), "run dir already exists: %s" % run_dir)
    if image is None:
        image = "worldagent-dsh:local" if harness == "dsh" else "worldagent-paos:local"
    document = json.loads(config_path.read_text(encoding="utf-8"))
    section = dict(document.get(harness) or {})
    if reasoning_effort is not None:
        _require(harness == "paos", "--reasoning-effort only supports --harness paos in Mode_B; use dsh.request for DSH")
        section["reasoning_effort"] = reasoning_effort
    # CLI explicit arguments only override once, same convention as the trunk harness_runtime.
    for key, value in (("model", model), ("provider", provider),
                       ("api_base", api_base), ("api_key_env", api_key_env)):
        if value:
            section[key] = value
    _require(isinstance(section, dict), "benchmark/common/config/api_request.json has no %s section" % harness)
    for key in ("provider", "model", "api_base", "api_key_env"):
        _require(section.get(key), "%s.%s is missing" % (harness, key))
    if harness == "dsh":
        for key in ("version", "api_protocol", "request"):
            _require(section.get(key), "dsh.%s is missing" % key)
        _require(section["api_protocol"] in PROTOCOLS, "unsupported dsh.api_protocol")
    limits = section.get("limits") or {}
    tool_timeout = limits.get("mcp_tool_timeout_seconds", 60)
    _require(run_id is None or re.fullmatch(r"[A-Za-z0-9_-]+", run_id),
             "run id must be url/project safe")

    case = __import__("os").environ.get("CASE", "maplebrook")
    project = "deduction-%s-%s" % (case, run_id or run_dir.name)
    # The dsh section's runner_url points at the trunk (Mode-A) Runner; the
    # Mode-B episode server is its own endpoint, built from --port only.
    runner_url = "http://host.docker.internal:%d/mcp" % port
    # Validate before creating any Run artifacts, including Workspace.
    paos_config = _paos_config(section, runner_url) if harness == "paos" else None

    workspace = run_dir / "Workspace"
    workspace.mkdir(parents=True)
    agents_md, task_txt = ((AGENTS_MD_M1, TASK_TXT_M1) if protocol == "m1"
                           else (AGENTS_MD_M2, TASK_TXT_M2))
    (workspace / "AGENTS.md").write_text(agents_md, encoding="utf-8")
    (workspace / "TASK.txt").write_text(task_txt, encoding="utf-8")

    if harness == "dsh":
        profile = run_dir / "profile"
        shutil.copytree(PROFILE_TEMPLATE, profile)
        (profile / "model.patch.yml").write_text(_model_patch(section), encoding="utf-8")
        (profile / "cordis.patch.yml").write_text(
            (profile / "cordis.patch.yml").read_text(encoding="utf-8")
            + _runner_bridge(runner_url, tool_timeout), encoding="utf-8")
        (workspace / ".dsh").mkdir()
        compose = (COMPOSE_TEMPLATE
                   .replace("__DSH_IMAGE__", json.dumps(image))
                   .replace("__PROJECT_NAME__", json.dumps(project[:63].rstrip("-_")))
                   .replace("__API_KEY_ENV__", section["api_key_env"])
                   .replace("__EPISODE_UID__", str(os.getuid()))
                   .replace("__EPISODE_GID__", str(os.getgid()))
                   .replace("__SUBNET__", "10.213.%d.0/24" % (port % 256)))
    else:
        (run_dir / "config.json").write_text(
            json.dumps(paos_config, ensure_ascii=False, indent=1),
            encoding="utf-8")
        limits = section.get("limits") or {}
        compose = (PAOS_COMPOSE_TEMPLATE
                   .replace("__PAOS_IMAGE__", json.dumps(image))
                   .replace("__PROJECT_NAME__", json.dumps(project[:63].rstrip("-_")))
                   .replace("__API_KEY_ENV__", section["api_key_env"])
                   .replace("__RUNNER_URL__", runner_url)
                   .replace("__PROTOCOL__", protocol)
                   .replace("__MAX_OUTER_TURNS__",
                            str(limits.get("max_outer_turns", 8)))
                   .replace("__EPISODE_UID__", str(os.getuid()))
                   .replace("__EPISODE_GID__", str(os.getgid()))
                   .replace("__SUBNET__", "10.213.%d.0/24" % (port % 256)))
    (run_dir / "compose.yaml").write_text(compose, encoding="utf-8")

    agent_record = {"model": section["model"], "provider": section["provider"],
                    "api_key_env": section["api_key_env"]}
    if harness == "dsh":
        agent_record.update({"api_protocol": section["api_protocol"],
                             "request": section["request"]})
    elif "reasoningEffort" in paos_config["agents"]["defaults"]:
        agent_record["reasoning_effort"] = paos_config["agents"]["defaults"]["reasoningEffort"]
    runtime = {
        "kind": "deduction_agent_runtime",
        "type": "%s_docker_runtime" % harness,
        "case": case,
        "mode": mode,
        "protocol": protocol,
        "harness": {"name": harness, "version": section.get("version", "unrecorded")},
        "image": {"name": image},
        "agent": agent_record,
        "runner": {"protocol": "mcp_streamable_http", "url": runner_url},
        "configuration": {"limits": section.get("limits") or {}, "server_port": port},
        "paths": {"compose": "compose.yaml", "workspace": "Workspace",
                  **({"profile": "profile"} if harness == "dsh" else {"config": "config.json"})},
        "credentials_archived": False,
    }
    (run_dir / "runtime.json").write_text(
        json.dumps(runtime, ensure_ascii=False, indent=1), encoding="utf-8")
    return runtime


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="Prepare a container Run for Mode_B (dsh/paos)")
    parser.add_argument("run_dir", type=Path)
    parser.add_argument("--config", type=Path,
                        default=PROJECT_ROOT / "benchmark/common/config/api_request.json")
    parser.add_argument("--harness", choices=HARNESSES, default="dsh")
    parser.add_argument("--protocol", choices=EPISODE_PROTOCOLS, default="m2",
                        help="episode contract: m2 closed loop (default) or m1 pure rollout")
    parser.add_argument("--mode", choices=("open", "naming"), default="open")
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    parser.add_argument("--image", help="default: worldagent-dsh:local / worldagent-paos:local")
    parser.add_argument("--run-id")
    parser.add_argument("--model", help="override <harness>.model for this run only")
    parser.add_argument("--provider")
    parser.add_argument("--api-base")
    parser.add_argument("--api-key-env")
    parser.add_argument("--reasoning-effort", help="override paos.reasoning_effort (PAOS only)")
    args = parser.parse_args(argv)
    result = prepare(args.run_dir, args.config, args.mode, args.port,
                     args.image, args.run_id, harness=args.harness,
                     protocol=args.protocol,
                     model=args.model, provider=args.provider,
                     api_base=args.api_base, api_key_env=args.api_key_env,
                     reasoning_effort=args.reasoning_effort)
    print("prepared %s (case=%s mode=%s protocol=%s url=%s)"
          % (args.run_dir, result["case"], result["mode"], result["protocol"],
             result["runner"]["url"]))
    server_script = ("drivers/m1_mcp_server.py" if args.protocol == "m1"
                     else "drivers/m2_mcp_server.py")
    print("server hint: CASE=%s python3 %s <host_dir> "
          "--mode %s --port %d --harness %s --harness-version %s "
          "--model %s --provider %s"
          % (result["case"], server_script, result["mode"], args.port,
             args.harness, result["harness"]["version"],
             result["agent"]["model"], result["agent"]["provider"]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
