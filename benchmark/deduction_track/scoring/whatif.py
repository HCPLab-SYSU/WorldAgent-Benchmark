"""Pre-submit what-if preview for the deduction track (M2).

The tested model may ask what a candidate command would do *before* it
commits to it. ``preview`` submits the command on a clone of the live engine,
lets it settle at the next decision point (plus an optional ``extra_units`` of
further world time), and reports the before -> after scorable delta, the rule
ids / events it fired, and the outcome. The clone is then discarded, so the
real engine's clock, state and log never change.

It is a read-only projection of the engine's own mechanics: no scorer, no
ground truth, no counterfactual replay, no case knowledge. Scoring never calls
it, so merely enabling the tool cannot move any reading by itself.
"""
from __future__ import annotations

from typing import Any, Dict

from core.grammar import submit_text
from core.predict import diff, fields

__all__ = ["preview"]

MAX_EXTRA_UNITS = 400


def preview(eng: Any, text: Any, extra_units: Any = 0) -> Dict[str, Any]:
    """Simulate ``text`` on a clone of ``eng``; return the observed diff.

    ``extra_units`` advances the clone past the action's own interval so the
    model can also peek at the near future, not only the action itself. The
    real engine ``eng`` is never submitted to or advanced.
    """
    command = str(text or "wait").strip().lower() or "wait"
    try:
        extra = int(extra_units)
    except (TypeError, ValueError):
        extra = 0
    extra = max(0, min(extra, MAX_EXTRA_UNITS))
    clone = eng.clone()
    clock_before = clone.clock
    before = fields(clone)
    result = submit_text(clone, command)
    target = clone.clock + extra
    while clone.outcome is None and clone.clock < target:
        clone.advance_unit()
    events = [event for event in clone.log if event[0] > clock_before]
    fired = sorted({name for _t, name, _d in events if name != "rejected"})
    return {
        "simulated": True,
        "action": command,
        "simulated_accepted": result["accepted"],
        "code": result.get("code"),
        "reason": result.get("reason"),
        "clock_before": clock_before,
        "clock_after": clone.clock,
        "advanced_units": clone.clock - clock_before,
        "delta": diff(before, fields(clone)),
        "fired": fired,
        "outcome": clone.outcome,
        "note": ("simulation only: the candidate action ran on a discarded "
                 "copy; the real world did not advance or change"),
    }
