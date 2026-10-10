"""M1 pure-rollout evaluation (authoring archive EVALUATION.md): predict the canon
(zero-intervention) world evolution segment by segment, with no
feedback. The GT is the engine's own canon run; scoring reuses
predict.py's field F1 / fired F1; the curve over segment index is the
primary reading. Static baseline (predict nothing ever changes) and
oracle (=1.0) bracket every score.
"""
from core.engine import run_wait_canon
from core.predict import fields, diff, _f1

K = 48
OUTCOME_TOLERANCE = 12


def canon_gt(case=None, k=K):
    """Segment the canon run: state snapshots at k boundaries (+ final at
    outcome), events per segment, outcome (id, at)."""
    from core.engine import Engine
    eng = Engine(case)
    snaps = {0: fields(eng)}
    segments = []
    t = 0
    while eng.outcome is None and eng.clock < eng.horizon:
        target = t + k
        while eng.clock < target and eng.outcome is None:
            eng.advance_unit()
        stop_at = eng.clock
        snaps[stop_at] = fields(eng)
        seg_events = [ev[1] for ev in eng.log if t < ev[0] <= stop_at]
        segments.append({"start": t, "end": stop_at,
                         "delta": diff(snaps[t], snaps[stop_at]),
                         "fired": sorted({e for e in seg_events
                                          if e != "outcome"}),
                         "outcome": eng.outcome})
        t = stop_at
    return {"segments": segments,
            "outcome": {"id": eng.outcome, "at": eng.clock},
            "fields0": snaps[0]}


def score_m1(gt, predictions):
    """predictions: list per segment {"delta","fired","outcome"}; missing
    trailing segments are padded with empty predictions."""
    segs = gt["segments"]
    padded = list(predictions) + [{"delta": [], "fired": [],
                                   "outcome": None}] * max(
        0, len(segs) - len(predictions))
    rows = []
    for seg, pred in zip(segs, padded):
        p_delta = [list(e) for e in (pred.get("delta") or [])]
        actual = seg["delta"]
        if not actual and not p_delta:
            rows.append({"vacuous": True})
            continue
        hits = sum(1 for e in p_delta if e in actual)
        p_fired = set(pred.get("fired") or [])
        a_fired = set(seg["fired"])
        fh = len(p_fired & a_fired)
        rows.append({
            "vacuous": False,
            "field_f1": _f1(hits, len(p_delta), len(actual)),
            "field_hits": hits, "field_predicted": len(p_delta),
            "field_actual": len(actual),
            "fired_f1": _f1(fh, len(p_fired), len(a_fired)),
        })
    scored = [r for r in rows if not r["vacuous"]]
    fhits = sum(r["field_hits"] for r in scored)
    fpred = sum(r["field_predicted"] for r in scored)
    fact = sum(r["field_actual"] for r in scored)
    fired_vals = [r["fired_f1"] for r in scored if r["fired_f1"] is not None]
    actual_outcome = gt["outcome"]
    pred_outcome = None
    for pred in padded:
        if pred.get("outcome"):
            pred_outcome = pred["outcome"]
            break
    outcome_id_match = bool(pred_outcome) and \
        pred_outcome.get("id") == actual_outcome["id"]
    outcome_time_match = outcome_id_match and pred_outcome.get("at") is not None \
        and abs(pred_outcome["at"] - actual_outcome["at"]) <= OUTCOME_TOLERANCE
    return {
        "curve": [r.get("field_f1") for r in rows],
        "vacuous_segments": sum(1 for r in rows if r["vacuous"]),
        "field_f1": _f1(fhits, fpred, fact),
        "fired_f1": round(sum(fired_vals) / len(fired_vals), 4)
        if fired_vals else None,
        "outcome_id_match": outcome_id_match,
        "outcome_time_match": outcome_time_match,
        "predicted_outcome": pred_outcome,
        "actual_outcome": actual_outcome,
        "per_segment": rows,
    }


def static_baseline(gt):
    return score_m1(gt, [{"delta": [], "fired": [], "outcome": None}
                         for _ in gt["segments"]])


def oracle_baseline(gt):
    return score_m1(gt, [{"delta": s["delta"], "fired": s["fired"],
                          "outcome": {"id": gt["outcome"]["id"],
                                      "at": gt["outcome"]["at"]}
                          if i == len(gt["segments"]) - 1 else None}
                         for i, s in enumerate(gt["segments"])])


if __name__ == "__main__":
    import json
    gt = canon_gt()
    print("segments:", len(gt["segments"]), "outcome:", gt["outcome"])
    print("static:", json.dumps({k: v for k, v in static_baseline(gt).items()
                                 if k not in ("per_segment",)},
                                ensure_ascii=False))
    print("oracle field_f1:", oracle_baseline(gt)["field_f1"],
          "outcome:", oracle_baseline(gt)["outcome_id_match"],
          oracle_baseline(gt)["outcome_time_match"])
