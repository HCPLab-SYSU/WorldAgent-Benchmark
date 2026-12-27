"""按每道门的实测半宽，保守检查双扇移门与演员的净距。

固定门框由 skin.py 检查。按单人开门量计算，旁人或观众只会扩大开口。
"""

import json
import sys
from pathlib import Path

import numpy as np
from skin import actor


def bounds(folder, record):
    stream = np.memmap(folder / "triangles.dat", mode="r")
    doors = []
    for room, kind, tag, item, _, off, n, count in record["parts"]:
        if kind != "door":
            continue
        p = np.frombuffer(stream, "<f4", offset=off, count=n * 3).reshape(-1, 3)[:, [0, 2]]
        mid = (p.max(0) + p.min(0)) * 0.5
        center, side = min(
            ((np.array(v)[[0, 2]], int(s)) for r, s, v in record["doors"] if r == room),
            key=lambda k: np.linalg.norm(k[0] - mid),
        )
        normal = 1 - side % 2
        lo, hi = p[:, normal].min(), p[:, normal].max()
        tangent = p[:, 1 - normal] - center[1 - normal]
        triangles = np.frombuffer(stream, "<i4", count=count, offset=off + n * 12).reshape(-1, 3)
        sides = np.sign(tangent[triangles])
        if np.any(sides == 0) or np.any(sides != sides[:, :1]):
            raise ValueError(f"{room}/{tag} 含跨过中缝的三角形，滑动会拉伸门扇")
        half_width = np.ptp(tangent) * 0.5
        doors.append((room, tag, center, normal, lo, hi, half_width))
    return doors


def run(folder):
    record = json.loads((folder / "measurements.json").read_text())
    panels = bounds(folder, record)
    centers = np.stack([p[2] for p in panels])
    warnings = []
    tested = 0
    clipped = 0
    for line in (folder / "bones.jsonl").open():
        r = json.loads(line)
        if len(r) == 2:
            who, names = r
            rig, skin, _, _ = actor(folder / "art/people" / (who + "_rig.glb"))
            order = [names.index(k) for k in rig]
            continue
        t, x, z, _, _, status, values = r
        if status in ("dead", "out"):
            continue
        d = np.linalg.norm(centers - [x, z], axis=1)
        # All the actors are less than one metre in horizontal radius while
        # standing. No need to evaluate a detailed skin beyond the pivot zone.
        close = np.flatnonzero(d <= 1.9)
        if not len(close):
            continue
        world = None
        for i in close:
            room, tag, c, axis, lo, hi, half = panels[i]
            u = np.clip((d[i] - 0.83) / (1.9 - 0.83), 0, 1)
            opening = 1.0 - u * u * (3.0 - 2.0 * u)
            tested += 1
            gap = opening * (half + 0.014)
            if gap > half + 0.001:
                clipped += 1
                continue
            if world is None:
                world = skin(np.asarray(values, "f4").reshape(-1, 3, 4)[order])[:, [0, 2]]
            if world[:, axis].min() > hi or world[:, axis].max() < lo:
                continue
            if np.max(abs(world[:, 1 - axis] - c[1 - axis])) < gap:
                continue
            warnings.append((who, room, tag, round(t, 2), round(float(opening), 4)))
    print(
        "Actors within door radius:",
        tested,
        "fully clipped:",
        clipped,
        "potential leaf conflicts:",
        len(warnings),
    )
    if warnings:
        print(warnings[:20])
        (folder / "leaf_candidates.json").write_text(json.dumps(warnings, indent=1))


if __name__ == "__main__":
    run(Path(sys.argv[1]))
