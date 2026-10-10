"""M1 pure-rollout driver: the agent predicts the zero-intervention
world evolution segment by segment (48 units each), with no feedback.

Usage:
  CASE=<name> python3 m1_drive.py MODE --brief     (CASE default: maplebrook)
  python3 m1_drive.py MODE RUN_DIR        -> {"next_segment": i, ...}
  python3 m1_drive.py MODE RUN_DIR --score -> full M1 report

The agent writes RUN_DIR/seg_<i>.json: {"delta": [[path, value], ...],
"fired": [...], "outcome": null | {"id": ..., "at": ...}}.
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import worldview
import scoring.m1 as m1

W = worldview.load()
CASE_MOD = worldview.load_case()


def brief(mode):
    gt = m1.canon_gt(CASE_MOD)
    b = {"task": W.M1_TASK,
         "map": W.M1_MAP_DESC, "actors": W.M1_ACTORS_DESC,
         "initial_fields": gt["fields0"],
         "fired_candidates": sorted(set(CASE_MOD.RULE_IDS) | {"arrive", "outcome"}),
         "fired_note": "The fired candidates include the engine's spontaneous events: arrive = arrival from movement "
                       "(fired once for each actor entering each cell); outcome = the ending event; "
                       "the rest are case rule ids.",
         "horizon": CASE_MOD.HORIZON, "segment_length": 48,
         "prediction_format": {
             "delta": [["<path>", "<value at segment end>"], "..."],
             "fired": ["<rule id or event id>", "..."],
             "outcome": "null or {\"id\": ..., \"at\": ...} (fill in only for the segment where you believe the ending occurs)"},
         "field_paths_note": "delta lists only fields that changed within the segment "
                             "(compared with the end of the previous segment); "
                             "paths use the keys from initial_fields."}
    b["rules"] = W.M1_RULES_OPEN if mode == "open" else W.M1_RULES_NAMING
    return b


def main():
    mode = sys.argv[1]
    if sys.argv[2] == "--brief":
        print(json.dumps(brief(mode), ensure_ascii=False, indent=1))
        return
    run_dir = sys.argv[2]
    if len(sys.argv) > 3 and sys.argv[3] == "--score":
        import os
        gt = m1.canon_gt(CASE_MOD)
        preds = []
        i = 0
        while os.path.exists("%s/seg_%d.json" % (run_dir, i)):
            with open("%s/seg_%d.json" % (run_dir, i)) as f:
                preds.append(json.load(f))
            i += 1
        report = m1.score_m1(gt, preds)
        report["static_baseline"] = {k: v for k, v in
                                     m1.static_baseline(gt).items()
                                     if k != "per_segment"}
        print(json.dumps(report, ensure_ascii=False, indent=1, default=str))
        return
    import os
    i = 0
    while os.path.exists("%s/seg_%d.json" % (run_dir, i)):
        i += 1
    print(json.dumps({"next_segment": i, "segment_start": i * 48,
                      "segment_length": 48}))


if __name__ == "__main__":
    main()
