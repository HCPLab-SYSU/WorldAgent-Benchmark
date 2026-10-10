"""M2 closed-loop mode (authoring archive EVALUATION.md §2): play + three mandatory
deduction readings.

Per decision point the agent returns:
  {"text": command,                       # as in the plain closed loop
   "predict": {"delta","fired","outcome"} # interval prediction, mandatory
                                          # (missing = empty prediction,
                                          # coverage records it)
   "lookahead": {"plan": [command, ...],  # predicted state change k units
                 "delta": [[path, value]]}# from now under the plan (wait
                                          # after exhaustion)
   "cf": {qid: [[path, value]], ...}}     # answers to pending
                                          # counterfactual questions

Counterfactual questions are generated mechanically: after any milestone
event, and every cf_every decision points. The question intervenes at
the most recent decision point s; the alternative X is the
lexicographically first legal candidate command at s that differs from
the actual one (authoring archive EVALUATION.md §6.4). obs["cf_questions"] carries the
pending questions; the agent answers with the fields that would differ
from the actual current state.

Oracle invariant (M3): oracle_agent scores exactly 1.0 on all three
readings — the regression test of this file end to end.
"""
import itertools

from core.engine import Engine
from core.grammar import parse, submit_text
from core.predict import fields, diff, _f1, score_step, score_run, oracle_predict
from scoring.counterfactual import divergence, _to_dict
from scoring.evaluate import evaluate_run

K = 48
CF_EVERY = 10


def _candidate_texts(case, eng):
    """All commands the case grammar can express with bounded slots
    (coord -> every cell, actor -> every actor, item -> every item,
    mode -> both), sorted. int slots are skipped (unbounded)."""
    cells = sorted(eng.cells)
    actors = sorted(n for n in eng.actors if n != eng.agent)
    items = sorted(case.ITEMS)
    texts = set()
    for template, _builder in case.VERBS:
        options = []
        for tok in template:
            if isinstance(tok, str):
                options.append([tok])
                continue
            kind, _key = tok
            if kind == "coord":
                options.append(["(%d,%d)" % c for c in cells])
            elif kind == "actor":
                options.append(actors)
            elif kind == "actor_self":
                options.append(actors + ["self"])
            elif kind == "item":
                options.append(items)
            elif kind == "mode":
                options.append(["direct", "step"])
            else:
                options.append([])
        if not all(options):
            continue
        for combo in itertools.product(*options):
            texts.add(" ".join(combo))
    return sorted(texts)


def choose_alternative(actions, s, case=None):
    """Replay to just before step s; return the lexicographically first
    legal candidate command different from the actual one, or None."""
    eng = Engine(case)
    for text in actions[:s]:
        submit_text(eng, text)
    actual = actions[s].strip().lower()
    for text in _candidate_texts(eng.case, eng):
        if text == actual:
            continue
        status, payload = parse(text, eng.case)
        if status != "ok":
            continue
        if eng.legal_check(payload) is None:
            return text
    return None


def _score_lookahead(eng, plan, k, claim):
    """Roll the declared plan on a clone (capped at now + k, wait after
    exhaustion) and score the claimed [[path, value]] delta from now."""
    clone = eng.clone()
    before = fields(clone)
    target = clone.clock + k
    for text in plan:
        if clone.outcome is not None or clone.clock >= target:
            break
        clone.submit_capped(_to_dict(text), target)
    while clone.outcome is None and clone.clock < target:
        clone.advance_unit()
    actual = diff(before, fields(clone))
    claim = [list(e) for e in claim]
    hits = sum(1 for e in claim if e in actual)
    return {"field_f1": _f1(hits, len(claim), len(actual)),
            "field_hits": hits, "field_predicted": len(claim),
            "field_actual": len(actual)}


def run_m2(agent, case=None, k=K, cf_every=CF_EVERY, max_steps=400):
    """Run an M2 episode. agent(obs) -> decision dict (see module doc).
    An agent factory with needs_engine=True is first called with the
    live engine and the run's action list (oracle use). Returns the run
    record used by evaluate_m2."""
    eng = Engine(case)
    milestone_names = {e for _at, e in eng.milestones}
    steps = []
    actions = []
    if getattr(agent, "needs_engine", False):
        agent = agent(eng, actions)
    cf_records = []
    cf_pending = []
    cf_skipped = 0
    cf_counter = 0
    while eng.outcome is None and len(steps) < max_steps:
        obs = {"clock": eng.clock, "outcome": eng.outcome,
               "you": eng.actors[eng.agent],
               "last": steps[-1]["result"] if steps else None,
               "cf_questions": cf_pending}
        decision = agent(obs) or {}
        text = (decision.get("text") or "wait").strip().lower()
        lookahead = decision.get("lookahead") or {}
        la_score = _score_lookahead(eng, lookahead.get("plan") or [], k,
                                    lookahead.get("delta") or [])
        cf_answers = decision.get("cf") or {}
        for q in cf_pending:
            claim = [list(e) for e in cf_answers.get(q["id"]) or []]
            delta, alt_outcome, orig_outcome = divergence(
                actions, q["s"], q["alt"], case)
            hits = sum(1 for e in claim if e in delta)
            cf_records.append({"id": q["id"], "s": q["s"], "alt": q["alt"],
                               "actual": actions[q["s"]],
                               "field_f1": _f1(hits, len(claim), len(delta)),
                               "field_hits": hits,
                               "field_predicted": len(claim),
                               "field_actual": len(delta),
                               "alt_outcome": alt_outcome,
                               "original_outcome": orig_outcome})
        cf_pending = []
        predict = decision.get("predict")
        before = fields(eng)
        res = submit_text(eng, text)
        after = fields(eng)
        step_score = score_step(
            predict or {"delta": [], "fired": [], "outcome": None},
            diff(before, after),
            [e for _t, e, _d in res["events"] if e != "rejected"],
            res["outcome"])
        steps.append({"text": text, "predict": predict, "result": res,
                      "has_predict": predict is not None,
                      "step_score": step_score,
                      "lookahead_score": la_score})
        actions.append(text)
        if eng.outcome is not None:
            break
        new_milestone = any(e in milestone_names
                            for _t, e, _d in res["events"])
        if new_milestone or len(actions) % cf_every == 0:
            s = len(actions) - 1
            alt = choose_alternative(actions, s, case)
            if alt is None:
                cf_skipped += 1
            else:
                cf_counter += 1
                cf_pending = [{"id": "cf_%d" % cf_counter, "s": s,
                               "alt": alt, "actual": text}]
    return {"engine": eng, "steps": steps, "actions": actions,
            "cf_records": cf_records, "cf_pending": cf_pending,
            "cf_unanswered": len(cf_pending),
            "cf_skipped": cf_skipped}


def oracle_factory(k=K):
    """M3 oracle entry point for run_m2: plays wait forever, computes
    every reading exactly from the live engine. Must score 1.0 on all
    three readings."""
    def factory(eng, actions):
        return oracle_agent(eng, actions, k)
    factory.needs_engine = True
    return factory


def oracle_agent(eng, actions, k=K):
    def agent(obs):
        pred, _res = oracle_predict(eng, "wait")
        clone = eng.clone()
        before = fields(clone)
        target = clone.clock + k
        while clone.outcome is None and clone.clock < target:
            clone.advance_unit()
        la_delta = diff(before, fields(clone))
        cf = {}
        for q in obs["cf_questions"]:
            cf[q["id"]], _ao, _oo = divergence(actions, q["s"], q["alt"],
                                               eng.case)
        return {"text": "wait", "predict": pred,
                "lookahead": {"plan": [], "delta": la_delta}, "cf": cf}
    return agent


def evaluate_m2(run):
    """Layered M2 report: B1/B2/ledger (via evaluate_run), interval
    prediction, lookahead, counterfactual. No total score."""
    eng = run["engine"]
    steps = run["steps"]
    base = evaluate_run({"engine": eng, "steps": [
        {"text": s["text"], "predict": s["predict"], "result": s["result"],
         "actual_delta": [], "actual_fired": [],
         "step_score": s["step_score"]} for s in steps]})
    coverage = round(sum(1 for s in steps if s["has_predict"]) / len(steps),
                     4) if steps else 0.0
    la = [s["lookahead_score"] for s in steps]
    la_hits = sum(s["field_hits"] for s in la)
    la_pred = sum(s["field_predicted"] for s in la)
    la_act = sum(s["field_actual"] for s in la)
    la_vacuous = sum(1 for s in la
                     if not s["field_predicted"] and not s["field_actual"])
    cf = run["cf_records"]
    cf_hits = sum(r["field_hits"] for r in cf)
    cf_pred = sum(r["field_predicted"] for r in cf)
    cf_act = sum(r["field_actual"] for r in cf)
    return {
        "b1": base["b1"],
        "b2": base["b2"],
        "interval": {**base["prediction"], "coverage": coverage}
        if base["prediction"] else None,
        "lookahead": {"steps": len(la), "vacuous": la_vacuous,
                      "field_f1": _f1(la_hits, la_pred, la_act)},
        "counterfactual": {"questions": len(cf),
                           "skipped_no_alternative": run["cf_skipped"],
                           "unanswered": run["cf_unanswered"],
                           "field_f1": _f1(cf_hits, cf_pred, cf_act),
                           "detail": cf},
    }
