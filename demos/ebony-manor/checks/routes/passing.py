"""Narrow phase for the opposing butler/writer crossing in the study."""

import json
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np
from embreex.mesh_construction import TriangleMesh
from embreex.rtcore_scene import EmbreeScene
from scipy.spatial import cKDTree
from skin import actor


def check(directory: Path):
    posed = defaultdict(dict)
    meta = json.loads((directory / "measurements.json").read_text())
    intervals = [
        (max(a[3], b[3]), min(a[4], b[4]))
        for a in meta["tracks"]
        if a[:3] == ["butler", "c1_1", "c2_1"]
        for b in meta["tracks"]
        if b[:3] == ["writer", "c2_1", "c1_1"] and a[3] <= b[4] and b[3] <= a[4]
    ]
    indices = {}
    for text in (directory / "bones.jsonl").open():
        r = json.loads(text)
        if len(r) == 2:
            who, bones = r
            if who in ("butler", "writer"):
                names, apply, edges, tri = actor(directory / "art/people" / (who + "_rig.glb"))
                order = [bones.index(k) for k in names]
                indices[who] = edges, tri
            continue
        if who not in ("butler", "writer"):
            continue
        t, x, z, yaw, cell, status, values = r
        if any(lo <= t <= hi for lo, hi in intervals) and t % 4 == 0 and abs(x + 10.48) < 1.18:
            posed[t][who] = (np.asarray([x, z]), apply(np.asarray(values, "f4").reshape(-1, 3, 4)[order]))
    horizontal = []
    near = []
    intersections = []
    for t, people in sorted(posed.items()):
        if len(people) != 2:
            continue
        point, a = people["butler"]
        point2, b = people["writer"]
        separation = np.linalg.norm(point - point2)
        horizontal.append((separation, t))
        if separation > 1.28:
            continue
        # Distances between vertices provide an approximate margin only.
        # Verify direct body interpenetration by testing edges in both directions.
        first = a[
            (a[:, 2] < b[:, 2].max() + 0.26)
            & (a[:, 0] < b[:, 0].max() + 0.26)
            & (a[:, 0] > b[:, 0].min() - 0.26)
        ]
        other = b[b[:, 2] > a[:, 2].min() - 0.26]
        if len(first) and len(other):
            nearest = cKDTree(first).query(other, distance_upper_bound=0.26)[0].min()
            near.append((nearest, t))
        for left, right in [("butler", "writer"), ("writer", "butler")]:
            v = people[left][1]
            w = people[right][1]
            ed = indices[left][0]
            wlo = w.min(0)
            whi = w.max(0)
            pts = v[ed]
            vis = (pts.max(1) >= wlo).all(1) & (pts.min(1) <= whi).all(1)
            if not vis.any():
                continue
            pts = pts[vis]
            scene = EmbreeScene()
            _mesh = TriangleMesh(scene, w, indices[right][1].astype("i4"))
            hits = scene.run(pts[:, 0].copy(), pts[:, 1] - pts[:, 0], dists=np.ones(len(pts), "f4"))
            if (hits >= 0).any():
                intersections.append((t, left, int((hits >= 0).sum())))
    assert horizontal and near, "Need simultaneous actor poses around the study pass"
    print(
        "Samples",
        len(horizontal),
        "minimum root distance",
        float(min(horizontal)[0]),
        "minimum vertex estimate",
        float(min(near)[0]),
    )
    print("Crossing intersections", len(intersections), intersections[:5])
    if intersections:
        raise SystemExit(1)


if __name__ == "__main__":
    check(Path(sys.argv[1]))
