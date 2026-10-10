#!/usr/bin/env python3
"""Shared trunk for the restricted PAOS tested-agent adapters.

Both contract entrypoints — benchmark/common/deploy/paos/benchmark_agent.py
(world-maintenance track) and benchmark/deduction_track/agents/paos_agent.py
(deduction track, world-model) — import this module from the image directory
(/opt/worldagent) and drive the same bootstrap: load the restricted PAOS
config, wrap the provider with a usage audit, prune the tool surface to the
contract whitelist, then run the turn loop until the contract's completion
probe reports the Run/episode done. Credentials arrive only via environment
variables; nothing secret is written to disk.
"""

from __future__ import annotations

import asyncio
import json
import os
import sys
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Awaitable, Callable, Mapping

LOCAL_TOOLS = {"read_file", "list_dir", "write_file", "edit_file"}


@dataclass(frozen=True)
class AdapterContract:
    """One harness contract: tool whitelist, task texts, completion probe."""

    runner_tools: frozenset
    initial_task: str
    continue_task: str
    session_key: str
    chat_id: str
    run_noun: str
    completion_probe: Callable[[Any], Awaitable[tuple]]


def required_env(name: str) -> str:
    value = os.environ.get(name, "")
    if not value:
        raise RuntimeError("missing environment variable %s" % name)
    return value


def json_object(value: str) -> dict[str, Any]:
    try:
        document = json.loads(value)
    except json.JSONDecodeError:
        start = value.find("{")
        end = value.rfind("}")
        if start < 0 or end <= start:
            raise RuntimeError("worldagent MCP returned non-JSON content")
        document = json.loads(value[start:end + 1])
    if not isinstance(document, dict):
        raise RuntimeError("worldagent MCP returned a non-object")
    return document


def _usage_value(source: Any, *names: str) -> int:
    """Take the first usable integer field from the provider-returned usage."""
    if not isinstance(source, Mapping):
        return 0
    for name in names:
        value = source.get(name)
        if isinstance(value, int) and not isinstance(value, bool):
            return value
    return 0


def empty_usage() -> dict[str, Any]:
    return {"calls": 0, "input_tokens": 0, "output_tokens": 0, "cache_read_tokens": 0}


def record_usage(usage: dict[str, Any], response: Any) -> None:
    """Accumulate one model call's usage into usage (audit only; never affects scoring)."""
    raw = getattr(response, "usage", None)
    usage["calls"] += 1
    usage["input_tokens"] += _usage_value(raw, "prompt_tokens", "input_tokens")
    usage["output_tokens"] += _usage_value(raw, "completion_tokens", "output_tokens")
    cached = _usage_value(raw, "prompt_cache_hit_tokens", "cache_read_tokens")
    if not cached and isinstance(raw, Mapping):
        cached = _usage_value(raw.get("prompt_tokens_details"), "cached_tokens")
    usage["cache_read_tokens"] += cached


def report_usage(workspace: Path, usage: Mapping[str, Any]) -> None:
    """Write this Run's model usage to the log (stderr -> agent.log) and the Workspace.

    Called from finally, so the ledger survives even when the Run breaks on
    quota exhaustion or spent turns.
    """
    total = int(usage.get("input_tokens", 0)) + int(usage.get("output_tokens", 0))
    summary = {
        "calls": int(usage.get("calls", 0)),
        "input_tokens": int(usage.get("input_tokens", 0)),
        "output_tokens": int(usage.get("output_tokens", 0)),
        "cache_read_tokens": int(usage.get("cache_read_tokens", 0)),
        "total_tokens": total,
    }
    print(
        "[PAOS] usage: calls=%d input_tokens=%d output_tokens=%d "
        "cache_read_tokens=%d total_tokens=%d"
        % (
            summary["calls"],
            summary["input_tokens"],
            summary["output_tokens"],
            summary["cache_read_tokens"],
            summary["total_tokens"],
        ),
        file=sys.stderr,
        flush=True,
    )
    try:
        (workspace / "usage.json").write_text(
            json.dumps(summary, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
    except OSError:
        pass


async def run(build_contract: Callable[[], AdapterContract]) -> int:
    from PhyAgentOS.agent.loop import AgentLoop
    from PhyAgentOS.bus.queue import MessageBus
    from PhyAgentOS.cli.commands import _load_runtime_config, _make_provider

    config_path = Path(os.environ.get("PAOS_CONFIG", "/etc/paos/config.json"))
    workspace = Path(os.environ.get("PAOS_WORKSPACE", "/agent-workspace"))
    config = _load_runtime_config(str(config_path), str(workspace))
    config.runtime.enabled = False
    config.tools.restrict_to_workspace = True

    provider_name = config.agents.defaults.provider
    provider_config = getattr(config.providers, provider_name, None)
    if provider_config is None:
        raise RuntimeError("unknown configured provider %s" % provider_name)
    provider_config.api_key = required_env("PAOS_API_KEY")
    if os.environ.get("PAOS_API_BASE"):
        provider_config.api_base = os.environ["PAOS_API_BASE"]

    runner = config.tools.mcp_servers.get("worldagent")
    if runner is None:
        raise RuntimeError("config does not define the worldagent MCP server")
    if os.environ.get("PAOS_RUNNER_URL"):
        runner.url = os.environ["PAOS_RUNNER_URL"]
    runner.headers = {"Authorization": "Bearer " + required_env("WORLDAGENT_RUNNER_TOKEN")}

    workspace.mkdir(parents=True, exist_ok=True)
    provider = _make_provider(config)

    # Token usage audit: wrap the provider's chat entry point and accumulate per
    # call. Reads only response.usage, changes no request parameters, and does
    # not affect the Run's success judgment.
    usage = empty_usage()
    original_chat = provider.chat_with_retry

    async def audited_chat(*args: Any, **kwargs: Any) -> Any:
        response = await original_chat(*args, **kwargs)
        try:
            record_usage(usage, response)
        except Exception:  # an audit failure must never affect the Run
            pass
        return response

    provider.chat_with_retry = audited_chat

    agent = AgentLoop(
        bus=MessageBus(),
        provider=provider,
        workspace=workspace,
        model=config.agents.defaults.model,
        max_iterations=config.agents.defaults.max_tool_iterations,
        context_window_tokens=config.agents.defaults.context_window_tokens,
        exec_config=config.tools.exec,
        restrict_to_workspace=True,
        mcp_servers=config.tools.mcp_servers,
        runtime_enabled=False,
    )

    for name in list(agent.tools.tool_names):
        if name not in LOCAL_TOOLS:
            agent.tools.unregister(name)

    contract = build_contract()

    try:
        await agent._connect_mcp()
        for name in list(agent.tools.tool_names):
            if name not in LOCAL_TOOLS and name not in contract.runner_tools:
                agent.tools.unregister(name)
        missing = contract.runner_tools - set(agent.tools.tool_names)
        if missing:
            raise RuntimeError("required MCP tools are unavailable: %s" % sorted(missing))

        max_turns = int(os.environ.get("PAOS_MAX_TURNS", "8"))
        if max_turns < 1:
            raise RuntimeError("PAOS_MAX_TURNS must be positive")
        message = contract.initial_task
        for turn in range(1, max_turns + 1):
            print("[PAOS] agent turn %d/%d" % (turn, max_turns), file=sys.stderr, flush=True)
            response = await agent.process_direct(
                message,
                session_key=contract.session_key,
                channel="cli",
                chat_id=contract.chat_id,
            )
            if response:
                print(response, flush=True)
            done, completion = await contract.completion_probe(agent)
            if done:
                if completion:
                    print("[PAOS] %s" % completion, file=sys.stderr, flush=True)
                return 0
            message = contract.continue_task
        raise RuntimeError(
            "PAOS stopped before the %s completed after %d turns"
            % (contract.run_noun, max_turns)
        )
    finally:
        report_usage(workspace, usage)
        await agent.close_mcp()


def main(build_contract: Callable[[], AdapterContract]) -> int:
    try:
        return asyncio.run(run(build_contract))
    except Exception as exc:
        print("[PAOS] fatal: %s: %s" % (type(exc).__name__, exc), file=sys.stderr, flush=True)
        return 1
