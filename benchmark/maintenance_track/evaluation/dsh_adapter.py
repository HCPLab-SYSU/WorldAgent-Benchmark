#!/usr/bin/env python3
"""DSH subprocess adapter for the isolated WorldAgent Judge profile.

DSH is a trusted semantic judge. Its cwd is one writable Round attempt; its
world evidence is limited by protocol to the current-Round Snapshot Data files
and operation Log prefix listed in ``manifest.json``. The same manifest exposes
the Case's complete split GT directory as read-only authored context. A fresh
DSH_HOME under the same Evaluation attempt prevents personal settings, plugins
and sessions from affecting the result. The model can see only DSH's ordinary
``read``, ``write`` and ``edit`` tools plus the read-only Judge ``help`` and
``verify`` tools, exposed through an attempt-local stdio MCP server.
"""

from __future__ import annotations

import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Dict, Mapping, Optional

from ..common import BenchmarkError, hash_directory, require, sha256_text, write_text, write_json
from ..authoring.yaml_subset import read_yaml


OUTPUT_FILENAME = "worksheet.yaml"
DEFAULT_TIMEOUT_SECONDS = 900.0
PROFILE_TEMPLATE = Path(__file__).resolve().parent / "dsh_profile"
PROFILE_NAME_PATTERN = re.compile(r"[a-z][a-z0-9_-]*")
REASONING_EFFORTS = {"minimal", "low", "medium", "high", "xhigh", "max"}


class DshError(BenchmarkError):
    """DSH invocation failed; a failed judge must never fabricate a score."""


class DshTimeout(DshError):
    pass


class DshMissingArtifact(DshError):
    pass


@dataclass(frozen=True)
class DshResult:
    value: Dict[str, Any]
    model: str
    provider: str
    exit_code: int
    duration_seconds: float
    stdout_tail: str
    stderr_tail: str
    artifact_sha256: str
    task_sha256: str
    profile: str
    profile_sha256: str
    model_patch_sha256: str
    reasoning_effort: str
    max_output_tokens: int
    context_window_tokens: int
    stream_idle_timeout_seconds: int
    # Judge-side measured token usage, from this Run's DSH session records; a
    # pure audit field that never scores, None when unreadable.
    usage: Optional[Dict[str, Any]] = None


def _usage_int(value: Any) -> int:
    return value if isinstance(value, int) and not isinstance(value, bool) else 0


def _session_text(path: Path) -> Optional[str]:
    """Read one DSH session record, decompressing .zstd automatically."""
    if path.suffix != ".zstd":
        try:
            return path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            return None
    try:
        import zstandard  # type: ignore
    except ImportError:
        zstandard = None
    if zstandard is not None:
        try:
            with path.open("rb") as handle:
                reader = zstandard.ZstdDecompressor().stream_reader(handle)
                return reader.read().decode("utf-8", "replace")
        except Exception:
            return None
    executable = shutil.which("zstd")
    if executable is None:
        return None
    try:
        completed = subprocess.run(
            [executable, "-dc", str(path)],
            capture_output=True,
            check=False,
            timeout=300,
        )
    except (OSError, subprocess.SubprocessError):
        return None
    if completed.returncode != 0:
        return None
    return completed.stdout.decode("utf-8", "replace")


def collect_session_usage(dsh_home: Path) -> Optional[Dict[str, Any]]:
    """Aggregate the Judge's own measured token usage.

    DSH writes one ``assistant/chunk`` usage record per model request (with
    inputTokens/outputTokens/cacheReadTokens). This is audit data: any failure
    returns None and keeps the rest of the evaluation results; usage statistics
    must never cause a valid score to be rejected. Decompression needs the
    zstandard module or a zstd executable; with neither present usage is None.
    """
    totals = {"calls": 0, "input_tokens": 0, "output_tokens": 0, "cache_read_tokens": 0}
    sessions = 0
    try:
        paths = sorted(path for path in dsh_home.rglob("session*.jsonl*") if path.is_file())
    except OSError:
        return None
    for path in paths:
        text = _session_text(path)
        if text is None:
            continue
        sessions += 1
        # One request first writes a streaming assistant/chunk usage record,
        # then repeats it inside assistant/message; trust the message record and
        # only fill in a missing chunk (truncated stream), otherwise every usage
        # would be counted twice.
        messages: Dict[Any, Dict[str, int]] = {}
        chunks: Dict[Any, Dict[str, int]] = {}
        for index, line in enumerate(text.splitlines()):
            line = line.strip()
            if not line:
                continue
            try:
                record = json.loads(line)
            except ValueError:
                continue
            if not isinstance(record, dict):
                continue
            data = record.get("data")
            if not isinstance(data, dict):
                continue
            usage: Any = None
            bucket: Optional[Dict[Any, Dict[str, int]]] = None
            if record.get("type") == "assistant/message":
                if isinstance(data.get("usage"), dict):
                    usage, bucket = data["usage"], messages
            elif record.get("type") == "assistant/chunk":
                chunk = data.get("chunk")
                if (
                    isinstance(chunk, dict)
                    and chunk.get("type") == "usage"
                    and isinstance(chunk.get("usage"), dict)
                ):
                    usage, bucket = chunk["usage"], chunks
            if usage is None or bucket is None:
                continue
            input_tokens = usage.get("inputTokens")
            if not isinstance(input_tokens, int) or isinstance(input_tokens, bool):
                continue
            turn, step = data.get("turn"), data.get("step")
            key: Any = (
                (turn, step)
                if isinstance(turn, int) and isinstance(step, int)
                else ("record", index)
            )
            bucket[key] = {
                "input_tokens": input_tokens,
                "output_tokens": _usage_int(usage.get("outputTokens")),
                "cache_read_tokens": _usage_int(usage.get("cacheReadTokens")),
            }
        for key, entry in {**chunks, **messages}.items():
            totals["calls"] += 1
            totals["input_tokens"] += entry["input_tokens"]
            totals["output_tokens"] += entry["output_tokens"]
            totals["cache_read_tokens"] += entry["cache_read_tokens"]
    if totals["calls"] == 0:
        return None
    return {
        **totals,
        "total_tokens": totals["input_tokens"] + totals["output_tokens"],
        "sessions": sessions,
    }


def _quoted(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def write_model_patch(
    destination: Path,
    provider: str,
    model: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    reasoning_effort: str,
    max_output_tokens: int,
    context_window_tokens: int,
    stream_idle_timeout_seconds: int,
) -> Path:
    """Write a credential-free DSH provider/model overlay."""
    for label, value in (
        ("provider", provider), ("model", model), ("api_base", api_base),
        ("api_key_env", api_key_env), ("api_protocol", api_protocol),
    ):
        require(isinstance(value, str) and bool(value), "%s must be set" % label)
    require(
        bool(re.fullmatch(r"[a-z][a-z0-9_-]*", provider)),
        "provider is invalid",
    )
    require(
        bool(re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", api_key_env)),
        "api_key_env must be an environment variable name",
    )
    require(
        api_protocol in ("openai-completions", "openai-responses", "anthropic-messages"),
        "unsupported api_protocol",
    )
    require(
        reasoning_effort is None or reasoning_effort in REASONING_EFFORTS,
        "unsupported evaluator reasoning_effort",
    )
    for label, number in (
        ("max_output_tokens", max_output_tokens),
        ("context_window_tokens", context_window_tokens),
        ("stream_idle_timeout_seconds", stream_idle_timeout_seconds),
    ):
        require(
            isinstance(number, int) and not isinstance(number, bool) and number > 0,
            "%s must be a positive integer" % label,
        )
    require(
        max_output_tokens <= context_window_tokens,
        "max_output_tokens must not exceed context_window_tokens",
    )
    compat_block = ""
    if api_protocol in ("openai-completions", "openai-responses"):
        # Private OpenAI-compatible gateways cannot be inferred from their URL.
        # DMXAPI rejects the OpenAI-native `developer` role, so keep the system
        # prompt on the broadly supported `system` role without changing the
        # selected reasoning effort.
        compat_block = (
            "        compat:\n"
            "          supportsDeveloperRole: false\n"
        )
    # reasoning_effort=None (e.g. the agent-under-test dsh section's
    # request.reasoning_effort: null) means the reasoning effort is not forced:
    # neither reasoning line is written, leaving the dsh/model defaults.
    reasoning_block = ""
    efforts_block = ""
    if reasoning_effort is not None:
        reasoning_block = "        reasoning: %s\n" % _quoted(reasoning_effort)
        efforts_block = (
            "            reasoningEfforts:\n"
            "              %s: %s\n" % (_quoted(reasoning_effort), _quoted(reasoning_effort))
        )
    value = """# Generated for one WorldAgent evaluation attempt; contains no secret.
- id: llm-pi-ai
  config:
    providers:
      {provider_key}:
        displayName: {provider}
        apiKeyEnv: {api_key_env}
        api: {api_protocol}
        baseURL: {api_base}
{compat_block}\
{reasoning_block}\
        streamIdleTimeoutMs: {stream_idle_timeout_ms}
        models:
          - id: {model}
            name: {model}
            contextWindow: {context_window_tokens}
            maxTokens: {max_output_tokens}
{efforts_block}\
- id: agent-default-model
  config:
    provider: {provider}
    model: {model}
""".format(
        provider_key=provider,
        provider=_quoted(provider),
        model=_quoted(model),
        api_key_env=_quoted(api_key_env),
        api_protocol=_quoted(api_protocol),
        api_base=_quoted(api_base),
        compat_block=compat_block,
        reasoning_block=reasoning_block,
        efforts_block=efforts_block,
        stream_idle_timeout_ms=stream_idle_timeout_seconds * 1000,
        context_window_tokens=context_window_tokens,
        max_output_tokens=max_output_tokens,
    )
    write_text(destination, value)
    return destination


def prepare_profile_home(
    workspace: Path, profile: str, judge_context: Mapping[str, Any]
) -> tuple[Path, str]:
    """Materialize the fixed Judge profile in an attempt-local DSH_HOME.

    The home is a sibling of the Round cwd, so DSH can persist its own session
    for audit without putting user-level ``~/.dsh`` settings in the execution
    chain or exposing those support files as normal Judge outputs.
    """
    require(bool(PROFILE_NAME_PATTERN.fullmatch(profile)), "invalid DSH profile")
    require(PROFILE_TEMPLATE.is_dir(), "DSH Judge profile template is missing")
    home = workspace.parent / ".dsh" / workspace.name
    destination = home / "profiles" / profile
    destination.mkdir(parents=True, exist_ok=True)
    for source in sorted(PROFILE_TEMPLATE.iterdir()):
        if source.is_file():
            shutil.copy2(str(source), str(destination / source.name))
    patch = destination / "cordis.patch.yml"
    require(patch.is_file(), "DSH Judge profile patch is missing")
    # The context is outside the model's writable Round directory. No tool
    # accepts a model-selected path, contract, Run or Round as an argument.
    context_path = destination / "judge-context.json"
    write_json(context_path, {
        **judge_context,
        "workspace": str(workspace.resolve()),
        "manifest_sha256": sha256_text((workspace / "manifest.json").read_text(encoding="utf-8")),
    })
    context_sha256 = sha256_text(context_path.read_text(encoding="utf-8"))
    server = Path(__file__).resolve().parent / "judge_tools.py"
    # DSH composes profile cordis.patch.yml (not the legacy cordis.yml). JSON
    # flow objects are valid YAML, so append the generated entry to the same
    # layer without widening the worksheet-only YAML parser.
    bridge = {
        "id": "worldagent-judge-tools",
        "name": "@deepseek-ai/dsh-mcp-client",
        "config": {
            "serverName": "judge",
            "transport": "stdio",
            "command": sys.executable,
            "args": ["-B", str(server), "--context", str(context_path),
                     "--context-sha256", context_sha256],
            "cwd": str(workspace.resolve()),
            "failOnStartupError": True,
            "toolCallTimeoutMs": 120000,
        },
    }
    write_text(patch, patch.read_text(encoding="utf-8") + "\n- "
               + json.dumps({"insert": [bridge]}, ensure_ascii=False) + "\n")
    return home, hash_directory(destination)


def _tail(value: str, limit: int = 4000) -> str:
    value = value or ""
    return value if len(value) <= limit else value[-limit:]


# DSH 0.1.1-rc.2 session persistence imports ``zlib.createZstdDecompress`` at
# module load; that export only exists on Node >= 22.15 (and >= 23.8). Booting
# with an older Node aborts profile startup before the Judge runs, so the
# launcher must pick a Node that can load it.
_NODE_ZSTD_PROBE = (
    "process.stdout.write("
    "typeof require('node:zlib').createZstdDecompress === 'function' ? '1' : '0')"
)


def _node_supports_zstd(node: str) -> bool:
    try:
        completed = subprocess.run(
            [node, "-e", _NODE_ZSTD_PROBE],
            capture_output=True, text=True, timeout=30,
        )
    except (OSError, subprocess.SubprocessError):
        return False
    return completed.returncode == 0 and completed.stdout.strip() == "1"


def _node_candidates(preferred: Optional[str]) -> list[str]:
    """Node binaries to probe: explicit overrides first, then nvm installs."""
    candidates: list[str] = []

    def add(value: Optional[str]) -> None:
        if value and value not in candidates:
            candidates.append(value)

    add(os.environ.get("DSH_NODE"))
    add(preferred)
    roots = []
    nvm_dir = os.environ.get("NVM_DIR")
    if nvm_dir:
        roots.append(Path(nvm_dir) / "versions" / "node")
    roots.append(Path.home() / ".nvm" / "versions" / "node")
    for root in roots:
        if not root.is_dir():
            continue
        for child in sorted(root.iterdir(), reverse=True):
            add(str(child / "bin" / "node"))
    return candidates


def _select_node(preferred: Optional[str]) -> Optional[str]:
    """First Node that can load DSH's persistence plugin, else the preferred one."""
    candidates = _node_candidates(preferred)
    for candidate in candidates:
        if _node_supports_zstd(candidate):
            return candidate
    return candidates[0] if candidates else None


def _dsh_entrypoint(node: Optional[str], fallback: Optional[Path]) -> Optional[Path]:
    """Prefer the ``dsh`` install that belongs to the selected Node."""
    if node is not None:
        prefix = Path(node).resolve().parent.parent
        candidate = (prefix / "lib" / "node_modules" / "@deepseek-ai" / "dsh"
                     / "lib" / "bin.js")
        if candidate.is_file():
            return candidate
    return fallback


def _executable_command(executable: str) -> list[str]:
    """Boot DSH with Node's internal-module access, preserving long/multiline arguments.

    DSH's Cordis HMR service hard-requires ``--expose-internals``; a bare shim
    (``dsh`` / npm's .cmd) dies at profile boot on every platform, so both
    branches resolve the package's real ``bin.js`` and run it through node.
    """
    launcher = Path(executable)
    resolved = launcher.resolve()
    preferred = shutil.which("node")
    if os.name == "nt" and launcher.suffix.lower() in (".cmd", ".bat"):
        entrypoint = launcher.parent / "node_modules" / "@deepseek-ai" / "dsh" / "lib" / "bin.js"
        if entrypoint.is_file():
            local_node = launcher.parent / "node.exe"
            preferred = str(local_node) if local_node.is_file() else preferred
    elif resolved.name == "bin.js":
        entrypoint = resolved
    else:
        entrypoint = None
    node = _select_node(preferred)
    if node is not None:
        entrypoint = _dsh_entrypoint(node, entrypoint)
    if entrypoint is not None and entrypoint.is_file() and node:
        return [node, "--expose-internals", str(entrypoint)]
    if node is None and (os.name != "nt" or launcher.suffix.lower() in (".cmd", ".bat")):
        raise DshError("Node.js required to run the DSH was not found")
    return [executable]


def run_dsh(
    workspace: Path,
    task: str,
    executable: str,
    provider: str,
    model: str,
    api_base: str,
    api_key_env: str,
    api_protocol: str,
    profile: str,
    reasoning_effort: str,
    max_output_tokens: int,
    context_window_tokens: int,
    stream_idle_timeout_seconds: int,
    judge_context: Mapping[str, Any],
    timeout_seconds: float = DEFAULT_TIMEOUT_SECONDS,
    patch_path: Optional[Path] = None,
    env: Optional[Mapping[str, str]] = None,
) -> DshResult:
    """Fill one precreated worksheet using a single headless DSH process."""
    workspace = Path(workspace).resolve()
    require(workspace.is_dir(), "evaluation workspace does not exist: %s" % workspace)
    artifact = workspace / OUTPUT_FILENAME
    require(artifact.is_file(), "prefilled evaluation sheet does not exist: %s" % artifact)

    if patch_path is None:
        patch_path = workspace / "model.patch.yml"
    write_model_patch(
        patch_path, provider, model, api_base, api_key_env, api_protocol,
        reasoning_effort, max_output_tokens, context_window_tokens,
        stream_idle_timeout_seconds,
    )
    # Record the exact route loaded at process start.  The Round workspace is
    # writable so DSH can fill the worksheet; hashing only after the process
    # exits could accidentally audit a later edit instead of the active route.
    model_patch_sha256 = sha256_text(patch_path.read_text(encoding="utf-8"))
    dsh_home, profile_sha256 = prepare_profile_home(workspace, profile, judge_context)
    command = _executable_command(executable) + [
        "--profile", profile, "--patch", str(patch_path), task,
    ]
    process_env = dict(os.environ if env is None else env)
    # These deployment boundaries are deliberately not caller-configurable.
    process_env["DSH_PERMISSION_MODE"] = "workspace-write"
    process_env["DSH_HOME"] = str(dsh_home)
    process_env["DSH_TELEMETRY_DISABLED"] = "1"
    process_env.pop("DSH_TOOLS_MODE", None)

    started = time.monotonic()
    try:
        completed = subprocess.run(
            command,
            cwd=str(workspace),
            env=process_env,
            capture_output=True,
            text=True,
            timeout=timeout_seconds,
        )
    except subprocess.TimeoutExpired:
        raise DshTimeout(
            "DSH still running after %.0f seconds; subprocess terminated" % timeout_seconds
        ) from None
    except (OSError, ValueError) as exc:
        raise DshError("failed to start the DSH: %s" % exc) from None
    duration = time.monotonic() - started
    stdout_tail = _tail(completed.stdout)
    stderr_tail = _tail(completed.stderr)
    if completed.returncode != 0:
        raise DshError(
            "DSH exit code %s; stderr tail: %s" % (completed.returncode, stderr_tail)
        )
    if (
        not patch_path.is_file()
        or sha256_text(patch_path.read_text(encoding="utf-8"))
        != model_patch_sha256
    ):
        raise DshError("the DSH modified the model.patch.yml used for this launch")
    if not artifact.is_file():
        raise DshMissingArtifact(
            "the DSH deleted %s; stdout tail: %s" % (OUTPUT_FILENAME, stdout_tail)
        )
    raw = artifact.read_text(encoding="utf-8")
    try:
        value = read_yaml(artifact)
    except BenchmarkError as exc:
        raise DshError("failed to parse the DSH worksheet YAML: %s" % exc) from None
    return DshResult(
        value=value,
        model=model,
        provider=provider,
        exit_code=completed.returncode,
        duration_seconds=duration,
        stdout_tail=stdout_tail,
        stderr_tail=stderr_tail,
        artifact_sha256=sha256_text(raw),
        task_sha256=sha256_text(task),
        profile=profile,
        profile_sha256=profile_sha256,
        model_patch_sha256=model_patch_sha256,
        reasoning_effort=reasoning_effort,
        max_output_tokens=max_output_tokens,
        context_window_tokens=context_window_tokens,
        stream_idle_timeout_seconds=stream_idle_timeout_seconds,
        usage=collect_session_usage(dsh_home),
    )


def audit_metadata(
    result: DshResult,
    dsh_version: str,
    workspace_manifest: Mapping[str, Any],
) -> Dict[str, Any]:
    """Compact metadata; evidence is referenced, never copied into the report."""
    return {
        "provider": result.provider,
        "model": result.model,
        "profile": result.profile,
        "profile_sha256": result.profile_sha256,
        "model_patch_sha256": result.model_patch_sha256,
        "request": {
            "reasoning_effort": result.reasoning_effort,
            "max_output_tokens": result.max_output_tokens,
            "context_window_tokens": result.context_window_tokens,
            "stream_idle_timeout_seconds": result.stream_idle_timeout_seconds,
        },
        "dsh_version": dsh_version,
        "exit_code": result.exit_code,
        "duration_seconds": round(result.duration_seconds, 3),
        "usage": result.usage,
        "task_sha256": result.task_sha256,
        "artifact_sha256": result.artifact_sha256,
        "workspace": {
            "run_id": workspace_manifest.get("run_id"),
            "round_id": workspace_manifest.get("round_id"),
            "log_position": workspace_manifest.get("log_position"),
            "contract_sha256": (
                workspace_manifest.get("contract_source") or {}
            ).get("contract_sha256"),
        },
    }


def resolve_executable(candidate: str = "dsh") -> str:
    resolved = shutil.which(candidate)
    if resolved is None:
        raise DshError("DSH executable not found: %s" % candidate)
    return resolved


def probe_version(executable: str) -> str:
    """Read the DSH version without using the repository as its cwd."""
    try:
        with tempfile.TemporaryDirectory(prefix="worldagent-dsh-version-") as scratch:
            completed = subprocess.run(
                _executable_command(executable) + ["--version"], cwd=scratch,
                capture_output=True, text=True, timeout=60,
            )
        if completed.returncode == 0:
            return completed.stdout.strip() or "unknown"
    except (OSError, subprocess.SubprocessError):
        pass
    return "unknown"
