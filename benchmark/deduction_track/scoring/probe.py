"""Discrimination probe: wait (canon) vs random-legal agent.

Random-legal = random candidate actions (from the case's random_action)
checked by the engine's own legality function (the engine is the
oracle; no precomputed legal set). Rejection burns wait_default units,
same as an illegal submission.
"""
import json
from random import Random

from core.engine import Engine, run_wait_canon


def run_random(seed, case=None):
    eng = Engine(case)
    rng = Random(seed)
    while eng.outcome is None:
        eng.submit(eng.case.random_action(rng, eng))
    return {"outcome": eng.outcome, "clock": eng.clock}


def main(case=None):
    canon = run_wait_canon(case)
    wait = {"outcome": canon.outcome, "clock": canon.clock}
    runs = [run_random(100 + i, case) for i in range(12)]
    dist = {}
    for r in runs:
        dist[r["outcome"]] = dist.get(r["outcome"], 0) + 1
    report = {"wait": wait, "random": {"runs": len(runs),
                                       "outcome_distribution": dist,
                                       "mean_clock": round(
                                           sum(r["clock"] for r in runs)
                                           / len(runs), 1)}}
    print(json.dumps(report, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
