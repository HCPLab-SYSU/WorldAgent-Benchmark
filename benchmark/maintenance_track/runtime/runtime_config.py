#!/usr/bin/env python3
"""Credential-free external model routing, per harness and for the Evaluator.

The JSON file stores provider/model choices and the *name* of the environment
variable carrying each secret.  API keys are never copied into Run artifacts.
``benchmark/common/config/api_request.json`` is the single keyless configuration file: every agent
harness gets one self-contained top-level section (``paos``, ``dsh``, …) with
its full parameter set — model route, Runner URL, container parameters and
limits — and the Evaluator has its own ``evaluator`` section.  A harness never
borrows another section's fields.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any, Dict, Mapping, Optional

from ..common import (
    BenchmarkError,
    read_json,
    require,
    require_allowed_keys,
    require_exact_keys,
    require_mapping,
)

# DMXAPI rejects any max_tokens
# request above 393216.  The previous default of 1,000,000 made every LLM call
# fail before the Agent could invoke a single tool.  Kept as a hard ceiling
# here so that mistake cannot silently reappear; lower it per provider/model.
MAX_OUTPUT_TOKENS_LIMIT = 393216

# Defaults used when a harness ``limits`` block omits a field.  Each one is a
# safe, adjustable value; every limit can also be overridden per Run later.
DEFAULT_LIMITS: Dict[str, Any] = {
    "max_output_tokens": 65536,
    "context_window_tokens": 131072,
    "max_tool_iterations": 1000,
    "max_outer_turns": 8,
    "mcp_tool_timeout_seconds": 60,
}

EVALUATOR_REQUEST_KEYS = (
    "reasoning_effort",
    "max_output_tokens",
    "context_window_tokens",
    "stream_idle_timeout_seconds",
)
EVALUATOR_REASONING_EFFORTS = {
    "minimal", "low", "medium", "high", "xhigh", "max",
}

LIMIT_LABELS = {
    "max_output_tokens": "per-output token limit",
    "context_window_tokens": "context window",
    "max_tool_iterations": "tool iteration limit (per outer invocation)",
    "max_outer_turns": "number of outer invocations (container agent turns)",
    "mcp_tool_timeout_seconds": "MCP tool timeout (seconds)",
    "runner_interaction_budget": "Runner interaction budget (per Round; null = use the case manifest)",
}


def _text(value: Any, label: str) -> str:
    require(isinstance(value, str) and bool(value.strip()), "%s must be set" % label)
    return value.strip()


def _provider(value: Any, label: str) -> str:
    result = _text(value, label)
    require(bool(re.fullmatch(r"[a-z][a-z0-9_-]*", result)), "%s is invalid" % label)
    return result


def _environment_name(value: Any, label: str) -> str:
    result = _text(value, label)
    require(
        bool(re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", result)),
        "%s must be an environment variable name" % label,
    )
    return result


def _positive_int(value: Any, label: str, maximum: Optional[int] = None) -> int:
    require(
        isinstance(value, int) and not isinstance(value, bool) and value > 0,
        "%s must be a positive integer" % label,
    )
    if maximum is not None:
        require(value <= maximum, "%s must not exceed %d" % (label, maximum))
    return value


def _parse_limits(section: Mapping[str, Any], label_prefix: str) -> Dict[str, Any]:
    """Parse a harness ``limits`` block; every field is optional with a default.

    These limits are **separate** dimensions; do not conflate them:
      - max_output_tokens: token cap for one LLM output (gateway hard cap 393216);
      - context_window_tokens: the AgentLoop context window (used for the memory
        compaction threshold);
      - max_tool_iterations: tool iterations allowed within one outer invocation;
      - max_outer_turns: how many times the agent under test is woken inside the
        container;
      - mcp_tool_timeout_seconds: timeout for a single MCP tool call;
      - runner_interaction_budget: the Runner's per-Round interaction audit
        budget; when unset (null) the value declared in the case manifest
        case.json applies.
    """
    limits_value = section.get("limits", {})
    if limits_value is None:
        limits_value = {}
    require(
        isinstance(limits_value, Mapping) and not isinstance(limits_value, str),
        "%s.limits must be an object" % label_prefix,
    )
    require_allowed_keys(
        limits_value,
        (),
        tuple(LIMIT_LABELS),
        "%s.limits" % label_prefix,
    )
    max_output_tokens = _positive_int(
        limits_value.get("max_output_tokens", DEFAULT_LIMITS["max_output_tokens"]),
        "%s.limits.max_output_tokens" % label_prefix,
        maximum=MAX_OUTPUT_TOKENS_LIMIT,
    )
    context_window_tokens = _positive_int(
        limits_value.get(
            "context_window_tokens", DEFAULT_LIMITS["context_window_tokens"]
        ),
        "%s.limits.context_window_tokens" % label_prefix,
    )
    max_tool_iterations = _positive_int(
        limits_value.get("max_tool_iterations", DEFAULT_LIMITS["max_tool_iterations"]),
        "%s.limits.max_tool_iterations" % label_prefix,
    )
    max_outer_turns = _positive_int(
        limits_value.get("max_outer_turns", DEFAULT_LIMITS["max_outer_turns"]),
        "%s.limits.max_outer_turns" % label_prefix,
    )
    mcp_tool_timeout_seconds = _positive_int(
        limits_value.get(
            "mcp_tool_timeout_seconds", DEFAULT_LIMITS["mcp_tool_timeout_seconds"]
        ),
        "%s.limits.mcp_tool_timeout_seconds" % label_prefix,
    )
    runner_budget = limits_value.get("runner_interaction_budget")
    result: Dict[str, Any] = {
        "max_output_tokens": max_output_tokens,
        "context_window_tokens": context_window_tokens,
        "max_tool_iterations": max_tool_iterations,
        "max_outer_turns": max_outer_turns,
        "mcp_tool_timeout_seconds": mcp_tool_timeout_seconds,
    }
    if runner_budget is not None:
        result["runner_interaction_budget"] = _positive_int(
            runner_budget, "%s.limits.runner_interaction_budget" % label_prefix
        )
    return result


def _parse_route(section: Mapping[str, Any], label_prefix: str) -> Dict[str, Any]:
    """Parse the model route shared by every harness section."""
    return {
        "provider": _provider(section["provider"], "%s.provider" % label_prefix),
        "model": _text(section["model"], "%s.model" % label_prefix),
        "api_base": _text(section["api_base"], "%s.api_base" % label_prefix),
        "api_key_env": _environment_name(
            section["api_key_env"], "%s.api_key_env" % label_prefix
        ),
        "runner_url": _text(
            section.get("runner_url", "http://host.docker.internal:8000/mcp"),
            "%s.runner_url" % label_prefix,
        ),
        "limits": _parse_limits(section, label_prefix),
    }


def _optional_text(section: Mapping[str, Any], key: str, label_prefix: str) -> Optional[str]:
    value = section.get(key)
    if value is None:
        return None
    return _text(value, "%s.%s" % (label_prefix, key))


def normalize_paos_reasoning_effort(value: Any) -> Optional[str]:
    """None leaves provider defaults intact; strings are provider-specific.

    Do not reuse the DSH effort enum here: PAOS routes to multiple providers,
    and the literal string "none" is an explicit value, not an omitted field.
    """
    if value is None:
        return None
    return _text(value, "paos.reasoning_effort")


def _parse_paos(document: Mapping[str, Any]) -> Dict[str, Any]:
    section = require_mapping(document["paos"], "runtime config.paos")
    require_allowed_keys(
        section,
        ("provider", "model", "api_base", "api_key_env"),
        ("runner_url", "limits", "version", "commit", "reasoning_effort"),
        "runtime config.paos",
    )
    result = {
        **_parse_route(section, "paos"),
        "version": _optional_text(section, "version", "paos"),
        "commit": _optional_text(section, "commit", "paos"),
    }
    # Preserve the shape of legacy frozen batch configs when the field is absent.
    if "reasoning_effort" in section:
        result["reasoning_effort"] = normalize_paos_reasoning_effort(section["reasoning_effort"])
    return result


def _parse_dsh(document: Mapping[str, Any]) -> Dict[str, Any]:
    """Parse the self-contained ``dsh`` harness section.

    Structurally mirrors the ``evaluator`` section — both drive the same kind of
    dsh process and share the "routing quartet + api_protocol + request{}"
    shape; the agent-under-test side additionally carries runner_url, version
    and container behavior limits. Token parameters appear only in request{}
    and are never mixed into limits{}.
    """
    section = require_mapping(document["dsh"], "runtime config.dsh")
    require_allowed_keys(
        section,
        ("provider", "model", "api_base", "api_key_env", "version", "api_protocol", "request"),
        ("runner_url", "limits"),
        "runtime config.dsh",
    )
    protocol = _text(section["api_protocol"], "dsh.api_protocol")
    require(
        protocol in ("openai-completions", "openai-responses", "anthropic-messages"),
        "unsupported dsh.api_protocol",
    )
    behavior_limits = _parse_behavior_limits(section, "dsh")
    return {
        **_parse_route(section, "dsh"),
        "version": _text(section["version"], "dsh.version"),
        "api_protocol": protocol,
        "request": _parse_model_request(section, "dsh", allow_none_effort=True),
        "limits": behavior_limits,
    }


def _parse_behavior_limits(section: Mapping[str, Any], label_prefix: str) -> Dict[str, Any]:
    """Container-behavior limits for harness sections that carry a request{}.

    max_output_tokens / context_window_tokens describe the model request and
    belong in request{}; they are rejected inside limits{} so the same
    parameter cannot be written in two places.
    """
    limits_value = section.get("limits", {})
    if limits_value is None:
        limits_value = {}
    require(
        isinstance(limits_value, Mapping) and not isinstance(limits_value, str),
        "%s.limits must be an object" % label_prefix,
    )
    behavior_keys = (
        "max_tool_iterations", "max_outer_turns",
        "mcp_tool_timeout_seconds", "runner_interaction_budget",
    )
    require_allowed_keys(
        limits_value, (), behavior_keys, "%s.limits" % label_prefix
    )
    result = {key: DEFAULT_LIMITS[key] for key in behavior_keys if key in DEFAULT_LIMITS}
    for key in behavior_keys:
        if key in limits_value:
            result[key] = _positive_int(
                limits_value[key], "%s.limits.%s" % (label_prefix, key)
            )
    return result


def _parse_model_request(
    section: Mapping[str, Any], label_prefix: str, allow_none_effort: bool = False
) -> Dict[str, Any]:
    """Parse the complete model request written into a DSH route patch.

    The dsh agent-under-test section allows ``request.reasoning_effort: null``
    (JSON null, unquoted) meaning the reasoning effort is not forced; the
    evaluator section must state it explicitly.
    """
    request_value = require_mapping(
        section["request"], "runtime config.%s.request" % label_prefix
    )
    require_exact_keys(
        request_value, EVALUATOR_REQUEST_KEYS, "%s.request" % label_prefix
    )
    raw_effort = request_value["reasoning_effort"]
    if raw_effort is None:
        require(
            allow_none_effort,
            "%s.request.reasoning_effort must be an explicit effort" % label_prefix,
        )
        reasoning_effort = None
    else:
        require(
            isinstance(raw_effort, str),
            "%s.request.reasoning_effort must be a string or null "
            "(write null without quotes, not \"null\")" % label_prefix,
        )
        reasoning_effort = raw_effort
        require(
            reasoning_effort in EVALUATOR_REASONING_EFFORTS,
            "unsupported %s.request.reasoning_effort" % label_prefix,
        )
    max_output_tokens = _positive_int(
        request_value["max_output_tokens"],
        "%s.request.max_output_tokens" % label_prefix,
        maximum=MAX_OUTPUT_TOKENS_LIMIT,
    )
    context_window_tokens = _positive_int(
        request_value["context_window_tokens"],
        "%s.request.context_window_tokens" % label_prefix,
    )
    require(
        max_output_tokens <= context_window_tokens,
        "%s.request.max_output_tokens must not exceed context_window_tokens" % label_prefix,
    )
    stream_idle_timeout_seconds = _positive_int(
        request_value["stream_idle_timeout_seconds"],
        "%s.request.stream_idle_timeout_seconds" % label_prefix,
    )
    return {
        "reasoning_effort": reasoning_effort,
        "max_output_tokens": max_output_tokens,
        "context_window_tokens": context_window_tokens,
        "stream_idle_timeout_seconds": stream_idle_timeout_seconds,
    }


def load_runtime_config(path: Path) -> Dict[str, Any]:
    document = require_mapping(read_json(path), "runtime config")
    require_exact_keys(document, ("paos", "dsh", "evaluator"), "runtime config")

    evaluator = require_mapping(document["evaluator"], "runtime config.evaluator")
    require_allowed_keys(
        evaluator,
        (
            "executable", "profile", "provider", "model", "api_base",
            "api_key_env", "api_protocol", "request", "timeout_seconds",
        ),
        (),
        "runtime config.evaluator",
    )
    timeout = evaluator["timeout_seconds"]
    require(
        isinstance(timeout, (int, float)) and not isinstance(timeout, bool) and timeout > 0,
        "evaluator.timeout_seconds must be positive",
    )
    protocol = _text(evaluator["api_protocol"], "evaluator.api_protocol")
    require(
        protocol in ("openai-completions", "openai-responses", "anthropic-messages"),
        "unsupported evaluator.api_protocol",
    )
    normalized_evaluator = {
        "executable": _text(evaluator["executable"], "evaluator.executable"),
        "profile": _provider(evaluator["profile"], "evaluator.profile"),
        "provider": _provider(evaluator["provider"], "evaluator.provider"),
        "model": _text(evaluator["model"], "evaluator.model"),
        "api_base": _text(evaluator["api_base"], "evaluator.api_base"),
        "api_key_env": _environment_name(
            evaluator["api_key_env"], "evaluator.api_key_env"
        ),
        "api_protocol": protocol,
        "timeout_seconds": float(timeout),
        "request": _parse_model_request(evaluator, "evaluator"),
    }
    return {
        "paos": _parse_paos(document),
        "dsh": _parse_dsh(document),
        "evaluator": normalized_evaluator,
    }


def require_credential_environment(config: Mapping[str, Any], label: str) -> str:
    """Return the configured environment variable name, without exposing its value."""
    import os

    name = str(config["api_key_env"])
    if not os.environ.get(name):
        raise BenchmarkError("environment variable %s is not set for %s" % (name, label))
    return name
