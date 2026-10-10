#!/usr/bin/env python3
"""Restricted one-Run PAOS adapter used inside the reference container (world-maintenance track,
world maintenance). The shared bootstrap lives in paos_adapter_core.py."""

from __future__ import annotations

import json
import os
from pathlib import Path

import paos_adapter_core as core

RUNNER_TOOLS = {
    "mcp_worldagent_help",
    "mcp_worldagent_get_context",
    "mcp_worldagent_read_data",
    "mcp_worldagent_construct",
    "mcp_worldagent_commit_step",
    "mcp_worldagent_simulate_step",
    "mcp_worldagent_end_round",
}

INITIAL_TASK = """执行当前 WorldAgent Benchmark Run。
先调用 mcp_worldagent_help 获取完整工具、Data 构造规范和原子行为边界，再调用 mcp_worldagent_get_context 获取累计 Input、当前 Round 和权限；严格按照 help 返回的完整 Schema 查询 Data、构造缺失结构并提交世界事务。不要猜测 JSON 格式，不要把多个有序或独立行为包装成一次宏触发，也不要只解释方案；必须实际调用工具完成故事。每轮完成后调用 mcp_worldagent_end_round，然后继续下一轮，直到 get_context 返回 status=complete。"""

CONTINUE_TASK = """继续执行同一个 WorldAgent Benchmark Run。调用 get_context 核对当前 Round 和剩余工作，实际完成它；不要停留在总结或解释。只有 get_context 返回 status=complete 后才结束。"""

INITIAL_TASK_EN = """Execute the current WorldAgent Benchmark Run.
First call mcp_worldagent_help for the full tools, the Data construction spec and the atomic behavior boundaries, then call mcp_worldagent_get_context for the accumulated Input, the current Round and your permissions; query Data, construct missing structures and submit world transactions strictly following the complete Schema returned by help. Never guess JSON formats, never bundle multiple ordered or independent behaviors into one macro trigger, and never stop at explaining a plan; you must actually call the tools to carry out the story. After each Round call mcp_worldagent_end_round, then continue with the next Round until get_context returns status=complete."""

CONTINUE_TASK_EN = """Continue executing the same WorldAgent Benchmark Run. Call get_context to check the current Round and the remaining work, then actually complete it; do not stop at summaries or explanations. Only finish after get_context returns status=complete."""

TASKS_BY_LANGUAGE = {
    "zh": (INITIAL_TASK, CONTINUE_TASK),
    "en": (INITIAL_TASK_EN, CONTINUE_TASK_EN),
}


async def _completion(agent):
    context = core.json_object(
        await agent.tools.execute("mcp_worldagent_get_context", {}))
    if context.get("status") == "complete":
        return True, "benchmark Run complete"
    return False, None


def _build_contract():
    try:
        raw_config = json.loads(
            Path(os.environ.get("PAOS_CONFIG", "/etc/paos/config.json"))
            .read_text(encoding="utf-8"))
        task_language = str(raw_config.get("agents", {}).get(
            "defaults", {}).get("taskLanguage", "en"))
    except (OSError, ValueError):
        task_language = "zh"
    initial_task, continue_task = TASKS_BY_LANGUAGE.get(
        task_language, TASKS_BY_LANGUAGE["en"])
    return core.AdapterContract(
        runner_tools=frozenset(RUNNER_TOOLS),
        initial_task=initial_task,
        continue_task=continue_task,
        session_key="worldagent:run",
        chat_id="worldagent",
        run_noun="Run",
        completion_probe=_completion,
    )


if __name__ == "__main__":
    raise SystemExit(core.main(_build_contract))
