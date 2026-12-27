"""Choose concrete confirmation poses from exact horizontal geometry.

Sample around every door crossing and every nearby physical feature, densifying
the butler's tray checks. Include all rest points, transition boundaries and
both sides of the recorded collapse. No modification of path data.
"""

from __future__ import annotations

import json
import math
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np
from audit import time_for


def choose(folder: Path):
    recording = json.loads((folder / "measurements.json").read_text())
    audit = json.loads((folder / "audit.json").read_text())
    duration = recording["duration"]
    actors = defaultdict(set)

    def sample(who, t):
        actors[who].add(round(max(0.0, min(duration, t)), 3))

    for row in recording["tracks"]:
        who, _, _, t0, t1, points, length, first, last = row
        sample(who, t0)
        sample(who, t1)
        if len(points) == 1:
            sample(who, (t0 + t1) / 2.0)
            continue
        distance = sum(math.dist(a, b) for a, b in zip(points, points[1:]))
        # Even the fastest movement receives a sample at least every 0.60 m.
        for x in np.linspace(0.0, distance, 1 + math.ceil(distance / 0.60)):
            sample(who, time_for(row, x))
    for visit in audit["doors"] + audit["hazards"]:
        who = visit["who"]
        before = visit["t"]
        width = visit.get("gap", visit.get("clearance", 1.0))
        if width <= 0.62 or who == "butler":
            step = 38 if who == "butler" else 66
            for i in range(-6, 7):
                sample(who, before + step * i)
        sample(who, before)
    # Simultaneous passage in the study. Never shift an event, even by one tick.
    for a in recording["tracks"]:
        if a[:3] != ["butler", "c1_1", "c2_1"]:
            continue
        for t in range(int(a[3]), int(a[4]) + 1, 12):
            sample("butler", t)
        for b in recording["tracks"]:
            if b[:3] != ["writer", "c2_1", "c1_1"]:
                continue
            lo, hi = int(max(a[3], b[3])), int(min(a[4], b[4]))
            for t in range(lo, hi + 1, 4):
                sample("writer", t)
                sample("butler", t)
    for row in json.loads((folder / "data" / "story.json").read_text())["events"]:
        for who in ["host", "merchant", "writer", "detective"]:
            for delta in [-1.0, 0.0, 64.0, 211.0]:
                sample(who, row[0] + delta)
    result = {k: sorted(v) for k, v in actors.items()}
    print("Pose request", sum(map(len, result.values())), {k: len(v) for k, v in result.items()})
    (folder / "times.json").write_text(json.dumps(result))


if __name__ == "__main__":
    choose(Path(sys.argv[1]))
