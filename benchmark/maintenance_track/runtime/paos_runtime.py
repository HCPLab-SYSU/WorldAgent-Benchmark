#!/usr/bin/env python3
"""Prepare the per-Run files used by the isolated PAOS reference Agent."""

from __future__ import annotations

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path
from typing import Any, Dict, Mapping, Optional, Sequence
from urllib.parse import urlsplit

from ..common import BenchmarkError, DIFFICULTIES, require, write_json, write_text
from .engine import initialize_run, load_run_state
from .runtime_config import load_runtime_config, normalize_paos_reasoning_effort


AGENT_INSTRUCTIONS = """# WorldAgent Benchmark

你是这个世界的维护者和调度者。依据逐 Round 交付的 Input 和当前 Data，通过工具使故事中的事件、因果关系、先后关系和并发关系实际发生，形成可以由 Log 回放的世界演化。你负责组织故事涉及的角色、物品和环境行为。

## 世界维护任务

- Data 是世界的权威记录，其中 Log 保存实际操作、Logic 触发和状态变化。只有被 Engine 接受并写入 Log 的 Logic 触发才表示相应行为或状态转移实际发生；你的解释、计划和工作区记忆不会使世界发生变化，创建 Logic 也只建立能力。
- 使用 Logic 前，结合其 name、description、trigger_inputs 和 write 判断一次触发实际完成什么。Engine 只执行明确提交的操作，不会根据名称、描述或你的解释自动补全前提、中间动作、路径或后续结果。一次字段写入不会隐含多次状态转移。
- 根据 Input 和 Data 所定义的世界规则组织过程。如果故事要求的过程需要多次事件或状态转移，应提交对应操作；仅写入最终位置或“已完成”状态不能代替故事要求的过程。保留影响行为、因果、时序及约束的必要阶段，不必增加无关的表演细节。
- holder 指向地块表示直接位置，指向 Item 表示被它持有；实际位置沿 holder 链推导。持有者的位置改变时，携带物保持原 holder，无需额外的随行 Logic 或位置写入。一次 holder 写入只记录该对象新的直接位置或持有关系，不自动证明该变化在叙事、空间或因果上合理，也不隐含其他对象移动或未记录的中间行为；应根据 Input、当前 Data 与此前事件自行判断需要哪些过程。
- 没有持久状态变化的行为可以通过实际触发 write 为 null 的 Logic 留下记录；有状态变化的行为必须落实对应的 Data 修改。构造结构与实际执行行为应分别完成，不能用初始状态声明替代故事要求发生的行为。
- 按 Input 安排前因、后果、先后与并发。同一次成功 commit_step 中的所有触发发生在同一 Step，触发列表的排列不表示先后；需要先发生的事件应在更早 Step 完成。故事要求并发的独立行为应在相应 Step 共同提交，持续过程按其开始、发展和结束安排。
- Engine 返回 accepted 只说明操作在结构上合法，不代表故事已正确实现。结束 Round 前，根据实际 Data 与 Log 自行核对本轮要求的行为、结果、过程和关系；end_round 及 status: complete 只表示运行阶段结束，不是故事完成质量的认证。

## 工具与运行规则

- Run 开始时先调用一次 `mcp_worldagent_help`，读取全部工具、Data Schema、构造规则和合法示例；不要猜测 JSON 格式。
- 每次开始或需要确认进度时调用 `mcp_worldagent_get_context`。
- 世界状态只能通过 `mcp_worldagent_*` 工具访问。使用 `mcp_worldagent_read_data` 分页查询当前 Data；未使用的查询字段可省略。
- 只有 `mcp_worldagent_construct`、`mcp_worldagent_commit_step` 和 `mcp_worldagent_end_round` 能请求修改世界。
- `mcp_worldagent_simulate_step` 是模拟工具：它在临时副本上应用一组触发，返回将要产生的写入（before -> after）与规则触发，不真正改变世界、不推进 Step、不写 Log。提交 `commit_step` 前先用它核对动作后果，确认该移动的对象确实移动、写入值符合预期，再正式提交。
- 构造权限以当前难度下工具返回的 permitted_target_kinds 为准；只在允许的范围内创建、修改或删除结构。
- Type 与 Item 的 `asset_path` 是案例作者保留的展示配置；Logic 的 `asset_path` 是为未来素材流程保留、当前不使用的字段。运行时新建三类结构都必须填写 `null`；更新 Type/Item 必须原样保留已有值，更新 Logic 必须仍为 `null`。
- Engine 只检查格式、引用和同一事务的写冲突，不判断叙事是否合理；请求被拒绝时不会提供错因，你必须自行查询和修正。
- 构造成功不推进 Step；只有成功的 `commit_step` 推进一个 Step。
- Input 是逐 Round 追加的小说叙事。完成当前 Round 后调用 `end_round`；Runner 会切换到下一 Round。持续工作，直到 `get_context` 返回 `status: complete`。
- 你可以在当前工作区维护 session、memory、skill 和 timeline，但不得尝试访问工作区之外的文件。
"""


AGENT_INSTRUCTIONS_EN = """# WorldAgent Benchmark

You are the maintainer and scheduler of this world. Based on the per-Round
Input and the current Data, use the tools to make the story's events, causal
relations, temporal orderings and concurrency actually happen, producing a
world evolution that can be replayed from the Log. You are responsible for
organizing the behavior of the characters, items and environments the story
involves.

## World maintenance task

- Data is the authoritative record of the world; its Log stores actual
  operations, Logic firings and state changes. Only a Logic firing accepted by
  the Engine and written into the Log means the corresponding behavior or
  state transition actually happened; your explanations, plans and workspace
  memory do not change the world, and creating a Logic only establishes a
  capability.
- Before using a Logic, judge what one firing actually accomplishes from its
  name, description, trigger_inputs and write. The Engine executes only
  explicitly submitted operations; it never fills in prerequisites, intermediate
  actions, paths or follow-up results based on names, descriptions or your
  interpretation. One field write never implies multiple state transitions.
- Organize the process according to the world rules defined by Input and Data.
  If the story requires a process with multiple events or state transitions,
  submit the corresponding operations; writing only the final position or a
  "completed" status cannot substitute for the process the story requires.
  Keep the necessary stages that affect behavior, causality, timing and
  constraints; do not add unrelated performative details.
- A holder pointing at a cell means direct position; pointing at an Item means
  being carried by it; actual position is derived along the holder chain. When
  a carrier's position changes, carried items keep their holder — no extra
  carrying Logic or position writes are needed. One holder write records only
  that object's new direct position or holding relation; it does not prove the
  change narratively, spatially or causally justified, and it implies no
  movement of other objects and no unrecorded intermediate behavior. Judge
  from Input, current Data and prior events which steps are needed.
- Behaviors without persistent state change may be recorded by actually firing
  a Logic whose write is null; behaviors with state change must land the
  corresponding Data modifications. Building structure and actually executing
  behavior are done separately; initial-state declarations cannot replace the
  behavior the story requires to happen.
- Arrange causes, effects, ordering and concurrency per the Input. All firings
  in one successful commit_step happen in the same Step; the order of the
  firing list implies nothing. Events that must happen earlier belong in
  earlier Steps. Independent concurrent behaviors required by the story are
  committed together in the appropriate Step; ongoing processes are arranged
  by their start, progression and end.
- Engine returning accepted only means the operations are structurally legal,
  not that the story is correctly implemented. Before ending a Round, check
  the Round's required behaviors, results, processes and relations yourself
  against the actual Data and Log; end_round and status: complete only mark
  the end of the run phase, not a certificate of story quality.

## Tools and run rules

- At Run start call `mcp_worldagent_help` once to read all tools, the Data
  schema, construction rules and legal examples; never guess JSON formats.
- Call `mcp_worldagent_get_context` whenever you start or need to confirm
  progress.
- World state is only accessible through `mcp_worldagent_*` tools. Use
  `mcp_worldagent_read_data` to page through the current Data; unused query
  fields may be omitted.
- Only `mcp_worldagent_construct`, `mcp_worldagent_commit_step` and
  `mcp_worldagent_end_round` can request world modifications.
- `mcp_worldagent_simulate_step` is a simulation tool: it applies a set of
  firings on a temporary copy and returns the writes it would produce
  (before -> after) and the rule firings, without changing the world,
  advancing the Step or writing the Log. Use it to verify an action's
  consequences before submitting `commit_step`; confirm what should move did
  move and the written values match expectations, then commit.
- Construction permissions follow the permitted_target_kinds returned by the
  tools at the current difficulty; only create, modify or delete structures
  within the allowed scope.
- A Type/Item's `asset_path` is presentation configuration reserved by the
  case author; a Logic's `asset_path` is reserved for a future asset pipeline
  and currently unused. Newly created structures of all three kinds must set
  it to `null`; updating a Type/Item must preserve the existing value
  verbatim, and updating a Logic must keep it `null`.
- The Engine only checks format, references and same-transaction write
  conflicts; it does not judge narrative plausibility. Rejected requests come
  without reasons — you must investigate and fix them yourself.
- Successful construction does not advance the Step; only a successful
  `commit_step` advances one Step.
- Input is novel narrative appended per Round. After finishing the current
  Round call `end_round`; the Runner switches to the next Round. Keep working
  until `get_context` returns `status: complete`.
- You may maintain session, memory, skill and timeline files inside the
  current workspace, but must not attempt to access files outside it.
"""


def case_language(case_root: Path) -> str:
    """Case-level instruction language from case.json (default en)."""
    try:
        manifest = json.loads((case_root / "case.json").read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return "zh"
    language = manifest.get("language", "en")
    return language if language in ("zh", "en") else "en"


AGENT_INSTRUCTIONS_BY_LANGUAGE = {"zh": AGENT_INSTRUCTIONS, "en": AGENT_INSTRUCTIONS_EN}


COMPOSE_TEMPLATE = """name: __PROJECT_NAME__
services:
  paos:
    image: __PAOS_IMAGE__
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
      PAOS_RUNNER_URL: ${PAOS_RUNNER_URL:-}
      PAOS_API_BASE: ${PAOS_API_BASE:-}
      PAOS_MAX_TURNS: ${PAOS_MAX_TURNS:-__MAX_OUTER_TURNS__}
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


def _config(
    model: str,
    provider: str,
    api_base: Optional[str],
    runner_url: str,
    limits: Mapping[str, Any],
    reasoning_effort: Optional[str] = None,
    language: str = "zh",
) -> Dict[str, Any]:
    reasoning_effort = normalize_paos_reasoning_effort(reasoning_effort)
    provider_value: Dict[str, Any] = {"apiKey": ""}
    if api_base:
        provider_value["apiBase"] = api_base
    return {
        "agents": {
            "defaults": {
                "workspace": "/agent-workspace",
                "model": model,
                "provider": provider,
                "maxTokens": limits["max_output_tokens"],
                "contextWindowTokens": limits["context_window_tokens"],
                "temperature": 0.1,
                "maxToolIterations": limits["max_tool_iterations"],
                "taskLanguage": language,
                **({"reasoningEffort": reasoning_effort} if reasoning_effort is not None else {}),
            },
            "verification": {"serviceEnabled": False},
        },
        "providers": {provider: provider_value},
        "tools": {
            "restrictToWorkspace": True,
            "mcpServers": {
                "worldagent": {
                    "type": "streamableHttp",
                    "url": runner_url,
                    "headers": {},
                    "toolTimeout": limits["mcp_tool_timeout_seconds"],
                },
            },
        },
        "runtime": {"enabled": False, "autostartWatchdog": False},
        "gateway": {"heartbeat": {"enabled": False}},
    }


def _image_digest(image: str, supplied: Optional[str]) -> str:
    if supplied:
        return supplied
    try:
        completed = subprocess.run(
            ["docker", "image", "inspect", "--format", "{{.Id}}", image],
            check=False,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
    except OSError as exc:
        raise BenchmarkError("cannot inspect PAOS image; provide --image-digest") from exc
    digest = completed.stdout.strip()
    require(completed.returncode == 0 and bool(digest), "cannot inspect PAOS image; provide --image-digest")
    return digest


def _compose_project_name(run_id: str) -> str:
    suffix = re.sub(r"[^a-z0-9_-]+", "-", run_id.casefold()).strip("-_") or "run"
    return ("worldagent-" + suffix)[:63].rstrip("-_")


def _runner_subnet(runner_url: str) -> str:
    # The Runner port selects the third octet, mirroring benchmark/deduction_track/agents/harness_prepare.py.
    # Concurrent Runs use distinct ports, so they get distinct 10.213.x/24 instead
    # of Docker's default 172.17-31 range, which AGENTS.md forbids.
    port = urlsplit(runner_url).port
    require(port is not None, "runner_url must carry an explicit port for subnet selection")
    return "10.213.%d.0/24" % (port % 256)


def prepare_paos_run(
    case_root: Path,
    run_root: Path,
    difficulty: str,
    model: str,
    provider: str,
    api_base: Optional[str] = None,
    api_key_env: str = "PAOS_API_KEY",
    runner_url: str = "http://host.docker.internal:8000/mcp",
    image: str = "worldagent-paos:local",
    image_digest: Optional[str] = None,
    paos_version: Optional[str] = None,
    paos_commit: Optional[str] = None,
    run_id: Optional[str] = None,
    limits: Optional[Mapping[str, Any]] = None,
    reasoning_effort: Optional[str] = None,
) -> Dict[str, Any]:
    """Initialize a Run if needed, then create its credential-free PAOS files.

    limits carries every run limit for the agent under test (per-output
    tokens, context window, tool iterations, outer invocations, MCP tool
    timeout), from the paos.limits section of
    benchmark/common/config/api_request.json. It is the single source: config.json,
    compose.yaml and runtime.json all take their values from here instead of
    hard-coding their own.
    """
    from .runtime_config import DEFAULT_LIMITS, MAX_OUTPUT_TOKENS_LIMIT

    reasoning_effort = normalize_paos_reasoning_effort(reasoning_effort)
    effective_limits = {**DEFAULT_LIMITS, **(limits or {})}
    for key, value in effective_limits.items():
        require(
            isinstance(value, int) and not isinstance(value, bool) and value > 0,
            "limits.%s must be a positive integer" % key,
        )
    # Per-output tokens are capped by the DMXAPI gateway hard limit; a value of
    # 1,000,000 once made every LLM call fail before tool execution. Defend here
    # directly so path-only validation does not miss programmatic callers.
    require(
        effective_limits["max_output_tokens"] <= MAX_OUTPUT_TOKENS_LIMIT,
        "limits.max_output_tokens must not exceed %d (gateway cap)"
        % MAX_OUTPUT_TOKENS_LIMIT,
    )
    case_root = case_root.resolve()
    run_root = run_root.resolve()
    require(difficulty in DIFFICULTIES, "unknown difficulty")
    require(bool(model), "model is empty")
    require(bool(provider), "provider is empty")
    require(
        bool(re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", api_key_env)),
        "api_key_env must be an environment variable name",
    )
    require(bool(paos_version), "paos_version is required")
    require(bool(paos_commit), "paos_commit is required")
    resolved_digest = _image_digest(image, image_digest)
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
            interaction_budget=effective_limits.get("runner_interaction_budget"),
        )
        state = load_run_state(run_root)

    paos_root = run_root / "PAOS"
    require(not paos_root.exists(), "PAOS runtime files already exist for this Run")
    language = case_language(case_root)
    workspace = paos_root / "Workspace"
    for directory in (
        workspace / "sessions",
        workspace / "memory",
        workspace / "skills",
    ):
        directory.mkdir(parents=True, exist_ok=True)

    write_text(workspace / "AGENTS.md", AGENT_INSTRUCTIONS_BY_LANGUAGE[language])
    write_text(workspace / "TIMELINE.md", "# Timeline\n")
    write_text(workspace / "memory" / "MEMORY.md", "# Memory\n")
    write_text(workspace / "memory" / "HISTORY.md", "# History\n")
    write_json(
        paos_root / "config.json",
        _config(model, provider, api_base, runner_url, effective_limits,
                reasoning_effort, language=language),
    )
    compose = COMPOSE_TEMPLATE.replace("__PAOS_IMAGE__", json.dumps(image))
    compose = compose.replace("__PROJECT_NAME__", json.dumps(_compose_project_name(state["run_id"])))
    compose = compose.replace("__API_KEY_ENV__", api_key_env)
    compose = compose.replace("__SUBNET__", _runner_subnet(runner_url))
    compose = compose.replace(
        "__MAX_OUTER_TURNS__", str(effective_limits["max_outer_turns"])
    )
    # cap_drop:ALL strips CAP_DAC_OVERRIDE, so a root container cannot read the host-owned
    # 0600 config.json it mounts, nor write the host-owned Workspace. Run as the caller.
    compose = compose.replace("__EPISODE_UID__", str(os.getuid()))
    compose = compose.replace("__EPISODE_GID__", str(os.getgid()))
    write_text(paos_root / "compose.yaml", compose)
    runtime = {
        "kind": "agent_runtime",
        "type": "paos_docker_runtime",
        "case_id": state["case_id"],
        "run_id": state["run_id"],
        "difficulty": difficulty,
        "paos": {"version": paos_version, "source_commit": paos_commit},
        "image": {"name": image, "digest": resolved_digest},
        "agent": {
            "model": model,
            "provider": provider,
            "api_key_env": api_key_env,
            **({"reasoning_effort": reasoning_effort} if reasoning_effort is not None else {}),
        },
        "runner": {"protocol": "mcp_streamable_http", "url": runner_url},
        "configuration": {
            "api_base": api_base,
            "workspace": "/agent-workspace",
            "limits": dict(effective_limits),
            "local_tools": ["read_file", "list_dir", "write_file", "edit_file"],
            "runner_tools": ["help", "get_context", "read_data", "construct", "commit_step", "simulate_step", "end_round"],
        },
        "paths": {
            "config": "PAOS/config.json",
            "compose": "PAOS/compose.yaml",
            "workspace": "PAOS/Workspace",
        },
        "compose_project": _compose_project_name(state["run_id"]),
        "credentials_archived": False,
    }
    write_json(paos_root / "runtime.json", runtime)
    return runtime


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Prepare an isolated PAOS runtime for one Run")
    parser.add_argument("case_root", type=Path)
    parser.add_argument("run_root", type=Path)
    parser.add_argument("difficulty", choices=DIFFICULTIES)
    parser.add_argument("--config", type=Path, default=Path("benchmark/common/config/api_request.json"))
    parser.add_argument("--model")
    parser.add_argument("--provider")
    parser.add_argument("--api-base")
    parser.add_argument("--api-key-env")
    parser.add_argument("--runner-url")
    parser.add_argument("--image", default="worldagent-paos:local")
    parser.add_argument("--image-digest")
    parser.add_argument("--paos-version")
    parser.add_argument("--paos-commit")
    parser.add_argument("--run-id")
    parser.add_argument("--reasoning-effort", help="override paos.reasoning_effort for this new Run")
    args = parser.parse_args(argv)
    try:
        config = load_runtime_config(args.config)["paos"]
        paos_version = args.paos_version or config["version"]
        paos_commit = args.paos_commit or config["commit"]
        if not (paos_version and paos_commit):
            raise BenchmarkError(
                "paos requires --paos-version/--paos-commit or version/commit "
                "fields in the benchmark/common/config/api_request.json paos section"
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
            image=args.image,
            image_digest=args.image_digest,
            paos_version=paos_version,
            paos_commit=paos_commit,
            run_id=args.run_id,
            limits=config["limits"],
            reasoning_effort=(args.reasoning_effort if args.reasoning_effort is not None
                              else config.get("reasoning_effort")),
        )
    except BenchmarkError as exc:
        print("rejected: %s" % exc, file=sys.stderr)
        return 1
    print("prepared %s" % result["run_id"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
