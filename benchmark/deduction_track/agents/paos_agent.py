#!/usr/bin/env python3
"""Restricted one-episode PAOS adapter for WorldAgent Mode-B.

The shared bootstrap lives in
benchmark/common/deploy/paos/paos_adapter_core.py. ``DEDUCTION_PROTOCOL`` selects
the episode contract:
- ``m2`` (default): ``get_brief`` once, then ``get_obs`` ->
  ``submit_decision`` until the observation reports ``terminal: true``;
- ``m1``: ``get_brief`` once, then ``submit_segment`` strictly in order
  (no feedback) until the adapter declares the outcome segment.
Credentials arrive only via environment; nothing secret is written to disk.

Image: the shared PAOS image built from benchmark/common/deploy/paos/Dockerfile,
which installs this file as /opt/worldagent/deduction_agent.py; the deduction-track compose
file overrides the container entrypoint to select it.
"""

from __future__ import annotations

import os

import paos_adapter_core as core

PROTOCOL = os.environ.get("DEDUCTION_PROTOCOL", "m2").strip().lower()

_WHATIF_ON = os.environ.get("MODE_B_WHATIF", "").strip() not in ("", "0", "false", "off")

M2_TOOLS = {
    "mcp_worldagent_get_brief",
    "mcp_worldagent_get_obs",
    "mcp_worldagent_submit_decision",
} | ({"mcp_worldagent_whatif"} if _WHATIF_ON else set())
M1_TOOLS = {
    "mcp_worldagent_get_brief",
    "mcp_worldagent_get_progress",
    "mcp_worldagent_submit_segment",
}
RUNNER_TOOLS = M2_TOOLS if PROTOCOL == "m2" else M1_TOOLS

INITIAL_TASK_M2 = """Execute this WorldAgent Mode-B episode.
Start by calling mcp_worldagent_get_brief once for the world rules, the action
surface and the exact decision JSON protocol, then loop
mcp_worldagent_get_obs -> mcp_worldagent_submit_decision: exactly one decision
JSON per observation, following AGENTS.md in the workspace. predict is
mandatory every step; answer every pending cf question in the same decision;
keep working until mcp_worldagent_get_obs reports terminal true.""" + ("""
Before submitting a decision you may call mcp_worldagent_whatif to simulate the
candidate command on a discarded copy of the world: it reports what the action
would change (delta/fired/outcome) and never advances the real world. Do not
stop at explaining a plan.""" if _WHATIF_ON else """
Do not stop at explaining a plan.""")

CONTINUE_TASK_M2 = """Continue the same Mode-B episode. Call mcp_worldagent_get_obs,
submit exactly one decision JSON via mcp_worldagent_submit_decision, and repeat
until mcp_worldagent_get_obs reports terminal true."""

INITIAL_TASK_M1 = """Execute this WorldAgent Mode-B M1 episode (pure rollout, no feedback).
Start by calling mcp_worldagent_get_brief once for the world rules, initial
fields and the exact per-segment prediction JSON protocol, then call
mcp_worldagent_submit_segment strictly in order: exactly one JSON per segment
({"delta", "fired", "outcome"}), predicting the zero-intervention world
evolution from the rules alone. Receipts never echo real world state. Fill
outcome only in the segment where you believe the story-ending outcome
occurs; submitting it ends the episode. Do not stop at explaining; submit
every segment in order."""

CONTINUE_TASK_M1 = """Continue the same Mode-B M1 episode. Call
mcp_worldagent_get_progress to confirm your position, then keep calling
mcp_worldagent_submit_segment in order until you declare the outcome
segment."""

if PROTOCOL == "m2":
    INITIAL_TASK, CONTINUE_TASK = INITIAL_TASK_M2, CONTINUE_TASK_M2
elif PROTOCOL == "m1":
    INITIAL_TASK, CONTINUE_TASK = INITIAL_TASK_M1, CONTINUE_TASK_M1
else:
    raise SystemExit("[PAOS] fatal: DEDUCTION_PROTOCOL must be m1 or m2, got %r" % PROTOCOL)


async def _completion(agent):
    if PROTOCOL == "m2":
        obs = core.json_object(
            await agent.tools.execute("mcp_worldagent_get_obs", {}))
        if obs.get("terminal") is True:
            return True, "Mode-B episode complete (outcome=%s)" % obs.get("outcome")
    else:
        progress = core.json_object(
            await agent.tools.execute("mcp_worldagent_get_progress", {}))
        if progress.get("complete") is True:
            return True, "Mode-B M1 episode complete (%s)" % progress.get(
                "terminal_reason")
    return False, None


def _build_contract():
    return core.AdapterContract(
        runner_tools=frozenset(RUNNER_TOOLS),
        initial_task=INITIAL_TASK,
        continue_task=CONTINUE_TASK,
        session_key="worldagent:deduction",
        chat_id="worldagent-deduction",
        run_noun="episode",
        completion_probe=_completion,
    )


if __name__ == "__main__":
    raise SystemExit(core.main(_build_contract))
