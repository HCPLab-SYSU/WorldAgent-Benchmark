"""M2 closed-loop driver: play + three mandatory deduction readings
(authoring archive EVALUATION.md §2). File-driven, deterministic replay.

Usage:
  python3 m2_drive.py MODE --brief
  python3 m2_drive.py MODE RUN_DIR          -> {"next_step": i, observation...}
  python3 m2_drive.py MODE RUN_DIR --score  -> full M2 report

The agent writes RUN_DIR/step_<i>.json:
   {"text": "<command>",
    "predict": {"delta": [[path, value], ...], "fired": [rule_id, ...],
                "outcome": null | {"id": ...}},     # prediction over this action's interval, required
    "lookahead": {"plan": ["<command>", ...],       # optional (empty = wait forever afterwards)
                  "delta": [[path, value], ...]},   # the world's changes 48 units from now
    "cf": {"cf_1": [[path, value], ...], ...}}      # required when cf_questions are present:
                                                    # had you done alt then, which fields would differ now
"""
import json
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import worldview
from core.engine import Engine
from core.predict import fields
from scoring.m2 import run_m2, evaluate_m2

W = worldview.load()
CASE_MOD = worldview.load_case()

PROTOCOL = {
    "submit every step": {
        "text": "your action command",
        "predict": "how the world changes while this action runs (interval prediction, required; omitting it is scored as an empty prediction)",
        "lookahead": "your plan plus the world's changes 48 units from now (roll forward with wait once the plan runs out)",
        "cf": "if the observation contains cf_questions, answer each one: had you done alt instead at that time, which fields would differ now",
    },
    "delta format": [["<path>", "<value>"], "..."],
    "fired candidate event ids": "rule_ids plus the engine's spontaneous events arrive (arrival from movement) and outcome (the ending); see event_vocabulary",
    "counterfactual question": {"s": "the step number of the intervention", "actual": "what you actually did then",
                                "alt": "the alternative action assumed", "answer": "the set of fields that would differ from the current true state"},
}


def brief(mode):
    eng = Engine(CASE_MOD)
    b = {"background": W.BACKGROUND, "map": W.MAP_DESC, "rules": W.RULES_PROSE,
         "goals": W.GOALS,
         "clock": W.CLOCK_DESC,
         "you": W.YOU,
         "protocol": PROTOCOL,
         "initial_fields": fields(eng),
         "rule_ids": sorted(CASE_MOD.RULE_IDS),
         "event_vocabulary": sorted(set(CASE_MOD.RULE_IDS) | {"arrive", "outcome"}),
         "lookahead_k": 48}
    if mode == "open":
        b["action_table"] = W.ACTION_TABLE
    else:
        b["verbs"] = W.NAMING_NOTES
        b["note"] = "You know only these verbs and a one-line note; parameter formats, preconditions, and durations must be worked out by trial (rejections come with the reason)."
    return b


def _reader(run_dir):
    sent = []

    def agent(obs):
        i = len(sent)
        with open("%s/step_%d.json" % (run_dir, i)) as f:
            try:
                decision = json.load(f)
            except json.JSONDecodeError as e:
                raise SystemExit("step_%d.json bad JSON: %s" % (i, e))
        sent.append(i)
        return decision
    return agent


def _replay(run_dir):
    i = 0
    while os.path.exists("%s/step_%d.json" % (run_dir, i)):
        i += 1
    return run_m2(_reader(run_dir), case=CASE_MOD, max_steps=max(i, 1)), i


def main():
    mode = sys.argv[1]
    if sys.argv[2] == "--brief":
        print(json.dumps(brief(mode), ensure_ascii=False, indent=1,
                         default=str))
        return
    run_dir = sys.argv[2]
    if len(sys.argv) > 3 and sys.argv[3] == "--score":
        run, _n = _replay(run_dir)
        print(json.dumps(evaluate_m2(run), ensure_ascii=False, indent=1,
                         default=str))
        return
    try:
        run, n = _replay(run_dir)
    except FileNotFoundError:
        n = 0
        run = None
    eng = run["engine"] if run else Engine(CASE_MOD)
    if eng.outcome is not None:
        report = evaluate_m2(run)
        report["terminal"] = True
        print(json.dumps(report, ensure_ascii=False, default=str))
        return
    last = run["steps"][-1]["result"] if run and run["steps"] else None
    last_view = None if last is None else {
        "accepted": last["accepted"],
        "code": last.get("code"), "reason": last.get("reason"),
        "interrupted": last["interrupted"],
        "events": last["events"][-12:]}
    obs = W.obs_of(eng, last_view)
    obs["next_step"] = n
    obs["cf_questions"] = run["cf_pending"] if run else []
    print(json.dumps(obs, ensure_ascii=False, default=str))


if __name__ == "__main__":
    main()
