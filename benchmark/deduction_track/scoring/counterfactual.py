"""P3 counterfactual and plan-conditioned lookahead.

Counterfactual: "if at decision point s you had done X instead, what
would the world be now?" — the only mechanically answerable form is
intervention at s plus the agent's actual subsequent actions (DESIGN
§3.6). The engine replays exactly; the model's claim is scored by
field F1 against the actual divergence from the original run.

Lookahead: the model submits a plan (action texts) and the predicted
state at +k units; the engine rolls the plan (wait after exhaustion)
and scores the divergence from now.
"""
from core.engine import Engine
from core.grammar import submit_text
from core.predict import fields, diff, _f1


def _replay(actions, case=None):
    eng = Engine(case)
    for text in actions:
        if eng.outcome is not None:
            break
        submit_text(eng, text)
    return eng


def divergence(actions, s, alt_text, case=None):
    """Replay the original run and the counterfactual one (intervention at
    s, the agent's actual actions after), the counterfactual capped at the
    original run's final clock so both states are read at the same
    instant. Returns (delta, alt_outcome, original_outcome)."""
    original = _replay(actions, case)
    target = original.clock
    counter = Engine(case)
    for text in list(actions[:s]) + [alt_text]:
        if counter.outcome is not None or counter.clock >= target:
            break
        submit_text(counter, text)
    for text in list(actions[s + 1:]):
        if counter.outcome is not None or counter.clock >= target:
            break
        counter.submit_capped(_to_dict(text), target)
    while counter.outcome is None and counter.clock < target:
        counter.advance_unit()
    return (diff(fields(original), fields(counter)),
            counter.outcome, original.outcome)


def counterfactual(actions, s, alt_text, claim_delta, case=None):
    """actions: the actual run's commands. s: intervention index.
    alt_text: the hypothetical command at s. claim_delta: the model's
    claimed [[path, value]] fields that would differ from the original
    run's final state."""
    actual_delta, alt_outcome, original_outcome = \
        divergence(actions, s, alt_text, case)
    hits = sum(1 for e in claim_delta if list(e) in actual_delta)
    return {"field_f1": _f1(hits, len(claim_delta), len(actual_delta)),
            "field_hits": hits, "field_predicted": len(claim_delta),
            "field_actual": len(actual_delta),
            "alt_outcome": alt_outcome,
            "original_outcome": original_outcome}


def lookahead(actions, plan, k, claim_delta):
    """Roll actions to establish 'now', then roll plan (capped, wait after
    exhaustion) to exactly +k units. claim_delta: predicted [[path,
    value]] changes from now to +k. Returns the score."""
    eng = _replay(actions)
    before = fields(eng)
    target = eng.clock + k
    for text in plan:
        if eng.outcome is not None or eng.clock >= target:
            break
        eng.submit_capped(_to_dict(text), target)
    while eng.outcome is None and eng.clock < target:
        eng.advance_unit()
    actual_delta = diff(before, fields(eng))
    hits = sum(1 for e in claim_delta if list(e) in actual_delta)
    return {"field_f1": _f1(hits, len(claim_delta), len(actual_delta)),
            "field_hits": hits, "field_predicted": len(claim_delta),
            "field_actual": len(actual_delta),
            "outcome": eng.outcome}


def _to_dict(text):
    from core.grammar import parse
    result = parse(text)
    if result[0] == "error":
        return {"action": "wait"}
    return result[1]
