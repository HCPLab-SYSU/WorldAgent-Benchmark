#!/usr/bin/env python3
"""Prepare the per-Run files for containerized tested agents (any harness).

``--harness paos`` delegates to :mod:`benchmark.maintenance_track.runtime.paos_runtime` unchanged; the
PAOS path keeps its own CLI and artifacts (``Run/PAOS/``). ``--harness dsh``
creates ``Run/Harness/`` with the same discipline: credential-free generated
files, the Runner MCP URL baked into the profile patch, secrets arriving only
through environment variables named by ``benchmark/common/config/api_request.json``.

The harness contract itself is documented in ``benchmark/common/deploy/README.md``:
connect to the Runner's streamable-HTTP MCP endpoint with the per-Run bearer
token, drive the Run until ``get_context`` reports ``status: complete``, keep
all writes inside the mounted workspace.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import sys
from pathlib import Path
from typing import Any, Dict, Mapping, Optional, Sequence

from ..common import BenchmarkError, DIFFICULTIES, hash_directory, require, write_json, write_text
from .engine import initialize_run, load_run_state
from .paos_runtime import (
    AGENT_INSTRUCTIONS_BY_LANGUAGE,
    case_language,
    _compose_project_name,
    _image_digest,
    _runner_subnet,
    prepare_paos_run,
)
from .runtime_config import DEFAULT_LIMITS, MAX_OUTPUT_TOKENS_LIMIT, load_runtime_config

PROJECT_ROOT = Path(__file__).resolve().parents[3]
DSH_PROFILE_TEMPLATE = PROJECT_ROOT / "benchmark" / "common" / "deploy" / "dsh" / "profile"
DSH_PROFILE_NAME = "worldagent-agent"
API_PROTOCOLS = ("openai-completions", "openai-responses", "anthropic-messages")
AGENT_REASONING_EFFORTS = {"minimal", "low", "medium", "high", "xhigh", "max"}

# Same wake-up semantics as INITIAL_TASK in benchmark/common/deploy/paos/benchmark_agent.py:
# read help and get_context first, then keep actually calling tools until status=complete.
DSH_TASK_TEXT = (
    "Execute the current WorldAgent Benchmark Run. Start by calling "
    "mcp_worldagent_help for the full tool surface, Data schema and atomic-"
    "behavior boundaries, then mcp_worldagent_get_context for the current "
    "Round and permissions. Query Data with mcp_worldagent_read_data, "
    "construct missing structures with mcp_worldagent_construct and make "
    "world events actually happen with mcp_worldagent_commit_step, following "
    "AGENTS.md. Do not guess JSON formats, do not wrap several ordered or "
    "independent behaviors into one macro trigger, and do not stop at "
    "explaining a plan. Call mcp_worldagent_end_round after finishing each "
    "Round and continue until get_context returns status=complete."
)

DSH_COMPOSE_TEMPLATE = """name: __PROJECT_NAME__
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


def _effective_behavior_limits(limits: Optional[Mapping[str, Any]]) -> Dict[str, Any]:
    """Validate the dsh container-behavior limits (model tokens live in request).

    runner_interaction_budget has no global default (null = use the value
    declared in the case manifest) and is passed through as optional; the other
    three default to DEFAULT_LIMITS.
    """
    defaulted = ("max_tool_iterations", "max_outer_turns", "mcp_tool_timeout_seconds")
    effective = {
        key: (limits or {}).get(key, DEFAULT_LIMITS[key]) for key in defaulted
    }
    budget = (limits or {}).get("runner_interaction_budget")
    if budget is not None:
        effective["runner_interaction_budget"] = budget
    for key, value in effective.items():
        require(
            isinstance(value, int) and not isinstance(value, bool) and value > 0,
            "limits.%s must be a positive integer" % key,
        )
    return effective


def _ensure_run(
    case_root: Path,
    run_root: Path,
    difficulty: str,
    run_id: Optional[str],
    interaction_budget: int,
) -> Dict[str, Any]:
    """Load or initialize the Run; identical acceptance for every harness."""
    case_root = case_root.resolve()
    run_root = run_root.resolve()
    require(difficulty in DIFFICULTIES, "unknown difficulty")
    if (run_root / "run_state.json").exists():
        state = load_run_state(run_root)
        require(Path(state["case_root"]).resolve() == case_root, "Run belongs to another case")
        require(state["difficulty"] == difficulty, "Run uses another difficulty")
    else:
        initialize_run(
            case_root,
            run_root,
            difficulty,
            run_id=run_id,
            interaction_budget=interaction_budget,
        )
        state = load_run_state(run_root)
    return state


def _runner_bridge(runner_url: str, tool_timeout_seconds: int) -> str:
    """The Runner MCP entry appended to the generated profile patch.

    dsh patch entries override existing bundle entries by id; adding a NEW
    plugin requires the ``insert`` directive (same form the Judge bridge in
    benchmark.maintenance_track.evaluation.dsh_adapter uses). Emitted as block YAML so the
    Authorization header can carry a real ``!!js`` tag — the token is
    interpolated from the process environment inside the container instead
    of being written to disk.
    """
    return (
        "\n# Generated by benchmark.maintenance_track.runtime.harness_runtime for this Run; no secret here.\n"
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
        % (runner_url, tool_timeout_seconds * 1000)
    )


def prepare_dsh_run(
    case_root: Path,
    run_root: Path,
    difficulty: str,
    model: str,
    provider: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    model_request: Mapping[str, Any],
    runner_url: str,
    dsh_version: str,
    image: str,
    image_digest: Optional[str] = None,
    run_id: Optional[str] = None,
    limits: Optional[Mapping[str, Any]] = None,
) -> Dict[str, Any]:
    """Initialize a Run if needed, then create its credential-free dsh files.

    model_request mirrors evaluator.request (reasoning_effort /
    max_output_tokens / context_window_tokens / stream_idle_timeout_seconds)
    and is the complete model request written into model.patch.yml; limits
    carries only the container behavior limits.
    """
    from ..evaluation.dsh_adapter import write_model_patch

    effective_limits = _effective_behavior_limits(limits)
    require(bool(model), "model is empty")
    require(bool(provider), "provider is empty")
    require(bool(api_base), "api_base is empty")
    require(bool(dsh_version), "dsh_version is required")
    require(api_protocol in API_PROTOCOLS, "unsupported agent api_protocol")
    require(
        model_request.get("reasoning_effort") is None
        or model_request["reasoning_effort"] in AGENT_REASONING_EFFORTS,
        "unsupported agent reasoning_effort",
    )
    for key in ("max_output_tokens", "context_window_tokens", "stream_idle_timeout_seconds"):
        value = model_request.get(key)
        require(
            isinstance(value, int) and not isinstance(value, bool) and value > 0,
            "model_request.%s must be a positive integer" % key,
        )
    require(
        model_request["max_output_tokens"] <= MAX_OUTPUT_TOKENS_LIMIT,
        "model_request.max_output_tokens must not exceed %d (gateway cap)"
        % MAX_OUTPUT_TOKENS_LIMIT,
    )
    require(
        bool(re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", api_key_env)),
        "api_key_env must be an environment variable name",
    )
    require(DSH_PROFILE_TEMPLATE.is_dir(), "dsh harness profile template is missing")
    resolved_digest = _image_digest(image, image_digest)

    state = _ensure_run(
        case_root, run_root, difficulty, run_id,
        interaction_budget=effective_limits.get("runner_interaction_budget"),
    )

    harness_root = run_root / "Harness"
    require(not harness_root.exists(), "Harness runtime files already exist for this Run")
    workspace = harness_root / "Workspace"
    workspace.mkdir(parents=True)
    profile = harness_root / "profile"
    shutil.copytree(DSH_PROFILE_TEMPLATE, profile)

    write_text(workspace / "AGENTS.md",
               AGENT_INSTRUCTIONS_BY_LANGUAGE[case_language(case_root)])
    write_text(workspace / "TASK.txt", DSH_TASK_TEXT)
    (workspace / ".dsh").mkdir()

    write_model_patch(
        harness_root / "profile" / "model.patch.yml",
        provider, model, api_base, api_key_env, api_protocol,
        model_request["reasoning_effort"],
        model_request["max_output_tokens"],
        model_request["context_window_tokens"],
        model_request["stream_idle_timeout_seconds"],
    )
    write_text(
        profile / "cordis.patch.yml",
        (profile / "cordis.patch.yml").read_text(encoding="utf-8")
        + _runner_bridge(runner_url, effective_limits["mcp_tool_timeout_seconds"]),
    )

    compose = DSH_COMPOSE_TEMPLATE.replace("__DSH_IMAGE__", json.dumps(image))
    compose = compose.replace("__PROJECT_NAME__", json.dumps(_compose_project_name(state["run_id"])))
    compose = compose.replace("__API_KEY_ENV__", api_key_env)
    compose = compose.replace("__SUBNET__", _runner_subnet(runner_url))
    # cap_drop:ALL strips CAP_DAC_OVERRIDE, so a root container cannot create
    # .dsh/ inside the host-owned Workspace it mounts. Run as the caller.
    compose = compose.replace("__EPISODE_UID__", str(os.getuid()))
    compose = compose.replace("__EPISODE_GID__", str(os.getgid()))
    write_text(harness_root / "compose.yaml", compose)

    runtime = {
        "kind": "agent_runtime",
        "type": "dsh_docker_runtime",
        "case_id": state["case_id"],
        "run_id": state["run_id"],
        "difficulty": difficulty,
        "harness": {"name": "dsh", "version": dsh_version},
        "image": {"name": image, "digest": resolved_digest},
        "agent": {
            "model": model,
            "provider": provider,
            "api_key_env": api_key_env,
            "api_protocol": api_protocol,
            "request": dict(model_request),
        },
        "runner": {"protocol": "mcp_streamable_http", "url": runner_url},
        "configuration": {
            "workspace": "/agent-workspace",
            "limits": dict(effective_limits),
            "profile": DSH_PROFILE_NAME,
            "profile_sha256": hash_directory(profile),
            "runner_tools": ["help", "get_context", "read_data", "construct", "commit_step", "simulate_step", "end_round"],
        },
        "paths": {
            "profile": "Harness/profile",
            "compose": "Harness/compose.yaml",
            "workspace": "Harness/Workspace",
        },
        "compose_project": _compose_project_name(state["run_id"]),
        "credentials_archived": False,
    }
    write_json(harness_root / "runtime.json", runtime)
    return runtime


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(
        description="Prepare an isolated container runtime for one Run (multi-harness)"
    )
    parser.add_argument("case_root", type=Path)
    parser.add_argument("run_root", type=Path)
    parser.add_argument("difficulty", choices=DIFFICULTIES)
    parser.add_argument("--harness", choices=("paos", "dsh"), default="paos")
    parser.add_argument("--config", type=Path, default=Path("benchmark/common/config/api_request.json"))
    parser.add_argument("--model")
    parser.add_argument("--provider")
    parser.add_argument("--api-base")
    parser.add_argument("--api-key-env")
    parser.add_argument("--runner-url")
    parser.add_argument("--image")
    parser.add_argument("--image-digest")
    parser.add_argument("--run-id")
    parser.add_argument("--dsh-version")
    parser.add_argument("--api-protocol", choices=API_PROTOCOLS)
    parser.add_argument("--reasoning-effort", help="override the selected harness's reasoning effort")
    parser.add_argument("--stream-idle-seconds", type=int)
    parser.add_argument("--paos-version")
    parser.add_argument("--paos-commit")
    args = parser.parse_args(argv)

    try:
        full_config = load_runtime_config(args.config)
        if args.harness == "paos":
            config = full_config["paos"]
            paos_version = args.paos_version or config["version"]
            paos_commit = args.paos_commit or config["commit"]
            if not (paos_version and paos_commit):
                raise BenchmarkError(
                    "harness paos requires --paos-version/--paos-commit or "
                    "version/commit fields in the benchmark/common/config/api_request.json paos section"
                )
            result = prepare_paos_run(
                args.case_root,
                args.run_root,
                args.difficulty,
                args.model or config["model"],
                args.provider or config["provider"],
                api_base=args.api_base or config["api_base"],
                api_key_env=args.api_key_env or config["api_key_env"],
                runner_url=args.runner_url or config["runner_url"],
                image=args.image or "worldagent-paos:local",
                image_digest=args.image_digest,
                paos_version=paos_version,
                paos_commit=paos_commit,
                run_id=args.run_id,
                limits=config["limits"],
                reasoning_effort=(args.reasoning_effort if args.reasoning_effort is not None
                                  else config.get("reasoning_effort")),
            )
        else:
            config = full_config["dsh"]
            model_request = dict(config["request"])
            if args.reasoning_effort is not None:
                model_request["reasoning_effort"] = args.reasoning_effort
            if args.stream_idle_seconds:
                model_request["stream_idle_timeout_seconds"] = args.stream_idle_seconds
            result = prepare_dsh_run(
                args.case_root,
                args.run_root,
                args.difficulty,
                args.model or config["model"],
                args.provider or config["provider"],
                args.api_base or config["api_base"],
                args.api_key_env or config["api_key_env"],
                api_protocol=args.api_protocol or config["api_protocol"],
                model_request=model_request,
                runner_url=args.runner_url or config["runner_url"],
                dsh_version=args.dsh_version or config["version"],
                image=args.image or "worldagent-dsh:local",
                image_digest=args.image_digest,
                run_id=args.run_id,
                limits=config["limits"],
            )
    except BenchmarkError as exc:
        print("rejected: %s" % exc, file=sys.stderr)
        return 1
    print("prepared %s (%s)" % (result["run_id"], result["type"]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
