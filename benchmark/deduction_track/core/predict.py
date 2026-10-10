"""P3 prediction scoring: canonical fields, interval diff, oracle, F1.

Fully case-independent: the scorable state is derived structurally
(scalars on the engine become world.*, scalar actor/cell fields become
actors.*/cells.*; cell fire is canonicalized to burning). The case's
rule-id candidates live in case.RULE_IDS.

Invariants: the oracle predictor must score exactly 1.0 on every step
(that tests this file end to end); not predicting scores zero but is
never penalized (coverage records how much was predicted).
"""
from core.grammar import submit_text

_SKIP_ATTRS = {"case", "p", "milestones", "milestone_fired", "horizon",
               "actor_order", "agent", "road_cost", "rubble_cost",
               "clock", "outcome", "log", "journeys", "activities",
               "contam_arrival", "escaped", "agent_interrupted"}


def fields(eng):
    """Canonical scorable state: path -> value. Derived structurally, so
    any case state stored as scalars is covered without editing."""
    f = {}
    internal = getattr(eng, "_internal_fields", set())
    for key, value in vars(eng).items():
        if key in _SKIP_ATTRS or key in internal or key.startswith("_") \
                or key in ("cells", "actors"):
            continue
        if isinstance(value, (str, int, float, bool)) or value is None:
            f["world.%s" % key] = value
        elif isinstance(value, dict) and all(
                isinstance(v, (str, int, float, bool)) or v is None
                for v in value.values()):
            for k, v in value.items():
                f["world.%s.%s" % (key, k)] = v
    for n, a in eng.actors.items():
        for k, v in a.items():
            if k == "pos":
                f["actors.%s.pos" % n] = list(v) if isinstance(v, tuple) else v
            elif isinstance(v, (str, int, float, bool)) or v is None:
                f["actors.%s.%s" % (n, k)] = v
    for pos, c in eng.cells.items():
        for k, v in c.items():
            if k == "fire":
                f["cells.%s.burning" % (pos,)] = v is not None
            elif isinstance(v, (str, int, float, bool)) or v is None:
                f["cells.%s.%s" % (pos, k)] = v
    return f


def diff(before, after):
    return [[path, after[path]] for path in after
            if path not in before or before[path] != after[path]]


def oracle_predict(eng, text):
    """The oracle: runs a clone forward with the same action and reports
    the exact interval outcome. Must score 1.0 against the real run."""
    clone = eng.clone()
    before = fields(clone)
    res = submit_text(clone, text)
    after = fields(clone)
    return {"delta": diff(before, after),
            "fired": sorted({e for _t, e, _d in res["events"]
                             if e != "rejected"}),
            "outcome": res["outcome"]}, res


def _f1(hits, predicted, actual):
    if not predicted and not actual:
        return None
    precision = hits / predicted if predicted else 0.0
    recall = hits / actual if actual else 0.0
    if precision + recall == 0:
        return 0.0
    return round(2 * precision * recall / (precision + recall), 4)


def score_step(predict, actual_delta, actual_fired, actual_outcome):
    p_delta = [list(e) for e in (predict.get("delta") or [])]
    actual = [list(e) for e in actual_delta]
    hits = sum(1 for e in p_delta if e in actual)
    p_fired = set(predict.get("fired") or [])
    a_fired = set(actual_fired)
    f_hits = len(p_fired & a_fired)
    expected_outcome = predict.get("outcome")
    return {
        "field_f1": _f1(hits, len(p_delta), len(actual)),
        "field_hits": hits, "field_predicted": len(p_delta),
        "field_actual": len(actual),
        "fired_f1": _f1(f_hits, len(p_fired), len(a_fired)),
        "outcome_match": expected_outcome == actual_outcome,
    }


def score_run(steps):
    """Aggregate per-step scores. steps: list of (predict|None, score_step
    result). Coverage = fraction of steps with a prediction."""
    scored = [s for _p, s in steps if s is not None]
    coverage = round(len(scored) / len(steps), 4) if steps else 0.0
    if not scored:
        return None
    f_hits = sum(s["field_hits"] for s in scored)
    f_pred = sum(s["field_predicted"] for s in scored)
    f_act = sum(s["field_actual"] for s in scored)
    fired_vals = [s["fired_f1"] for s in scored if s["fired_f1"] is not None]
    return {
        "scored_steps": len(scored),
        "coverage": coverage,
        "field_f1": _f1(f_hits, f_pred, f_act),
        "fired_f1": round(sum(fired_vals) / len(fired_vals), 4)
        if fired_vals else None,
        "outcome_match_rate": round(
            sum(1 for s in scored if s["outcome_match"]) / len(scored), 4),
        "steps": scored,
    }
