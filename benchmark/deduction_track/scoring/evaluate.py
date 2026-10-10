"""P3 evaluation pipeline: one run -> layered report.

B1 (correctness: outcome, units, acceptance, rejection ledger),
prediction (main metric, see predict.py), B2 (maintenance with
omission-cost, computed by the case). No total score; baselines
compared separately.
"""
from core.grammar import classify, submit_text
from core.predict import fields, diff, score_step, score_run


def run_episode(agent, max_steps=400, case=None):
    """agent(obs) -> {"text": command} with optional "predict".
    Returns the run record used by evaluate_run."""
    from core.engine import Engine
    eng = Engine(case)
    steps = []
    while eng.outcome is None and len(steps) < max_steps:
        decision = agent(_obs(eng, steps[-1]["result"] if steps else None))
        text, predict = decision["text"], decision.get("predict")
        before = fields(eng)
        res = submit_text(eng, text)
        after = fields(eng)
        actual_delta = diff(before, after)
        actual_fired = [e for _t, e, _d in res["events"] if e != "rejected"]
        step_score = score_step(predict, actual_delta, actual_fired,
                                res["outcome"]) if predict is not None else None
        steps.append({"text": text, "predict": predict, "result": res,
                      "actual_delta": actual_delta,
                      "actual_fired": actual_fired, "step_score": step_score})
        if res["outcome"] is not None:
            break
    return {"engine": eng, "steps": steps}


def _obs(eng, last):
    return {"clock": eng.clock, "outcome": eng.outcome,
            "you": eng.actors[eng.agent], "last": last}


def _b2(run):
    return run["engine"].case.b2(run["engine"])


def evaluate_run(run):
    eng = run["engine"]
    steps = run["steps"]
    rejects = [(e, d) for _t, e, d in eng.log if e == "rejected"]
    ledger = {"syntax": 0, "grounding": 0}
    for _e, d in rejects:
        ledger[classify(d["code"])] += 1
    accepted = sum(1 for s in steps if s["result"]["accepted"])
    prediction = score_run([(s["predict"], s["step_score"]) for s in steps])
    saved = sum(1 for n in getattr(eng, "escaped", [])
                if n.startswith("civilian"))
    return {
        "b1": {"outcome": eng.outcome, "units": eng.clock,
               "steps": len(steps), "accepted": accepted,
               "rejection_ledger": ledger,
               "saved_civilians": saved,
               "escorted_out": getattr(eng, "escorted_out", 0)},
        "prediction": prediction,
        "b2": _b2(run),
    }
