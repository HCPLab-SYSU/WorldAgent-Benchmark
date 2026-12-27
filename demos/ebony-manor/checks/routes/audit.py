"""Ground-trajectory check against actual room surfaces captured by capture.gd.

Use CPython 3.11+, NumPy and Shapely 2.1. Project the part of every triangle
between two heights into XZ. A projected vertical wall is a line, not an
empty triangle. All linear intervals of the sampled Godot movement are used.
"""

import json
import math
import sys
from collections import defaultdict
from pathlib import Path

import numpy as np
import shapely as sh
from shapely.geometry import LineString, Point

FOOT, CROWN = 0.10, 1.86
SEARCH = 0.85


def time_for(row, offset):
    # Inverse of Leg.travel in game/world/motion.gd; each endpoint time belongs
    # to the original movement. Also handles the partial end-of-recording walk.
    _, _, _, t0, t1, _, length, first, last = row
    if length == 0:
        return t0
    span = t1 - t0
    a = min(0.15 * span, 190.0) if first else 0
    b = min(0.15 * span, 190.0) if last else 0
    run = span - (a + b) * 0.5
    distance = offset * run / length
    if distance < a * 0.5:
        return t0 + math.sqrt(2 * a * distance)
    if run - distance < b * 0.5:
        return t1 - math.sqrt(max(0, 2 * b * (run - distance)))
    return t0 + distance + 0.5 * a


def geometry(directory, parts):
    data = np.memmap(directory / "triangles.dat", mode="r")
    for region, kind, tag, item, material, offset, n, m in parts:
        if kind == "tree":
            continue
        vertices = np.frombuffer(data, "<f4", count=n * 3, offset=offset).reshape(n, 3)
        indices = np.frombuffer(data, "<i4", count=m, offset=offset + 12 * n) if m else np.arange(n)
        assert len(indices) % 3 == 0 and np.isfinite(vertices).all()
        yield (
            "/".join(x for x in [region, kind, tag if tag == item else item, material] if x),
            vertices[indices.reshape(-1, 3)],
        )


def projection(tri, lo, hi):
    # Split along each clip plane. Convex hull also preserves zero-area vertical faces.
    y = tri[:, :, 1]
    xz = tri[:, :, [0, 2]]
    kept = (y >= lo) & (y <= hi)
    regular = kept.all(axis=1)
    if regular.any():
        yield sh.convex_hull(sh.polygons(xz[regular]))
    z = ~regular
    if not z.any():
        return
    y = y[z]
    xz = xz[z]
    sets = [np.where(kept[z, :, None], xz, np.nan)]
    for plane in (lo, hi):
        e = np.roll(y, 1, axis=1)
        edge = ((y < plane) & (e > plane)) | ((y > plane) & (e < plane))
        u = (plane - y) / np.where(edge, e - y, 1.0)
        points = xz + u[:, :, None] * (np.roll(xz, 1, axis=1) - xz)
        sets.append(np.where(edge[:, :, None], points, np.nan))
    cloud = np.concatenate(sets, axis=1)
    # Replace absent corners with a duplicate of the first valid one.
    indices = np.argmax(np.isfinite(cloud[:, :, 0]), axis=1)
    first = cloud[np.arange(len(indices)), indices]
    cloud = np.where(np.isfinite(cloud), cloud, first[:, None, :])
    yield sh.convex_hull(sh.multipoints(cloud))


def crossing(row, ds):
    points = np.array(row[5])
    a, b = points[:-1], points[1:]
    lengths = np.hypot(*(b - a).T)
    starts = np.r_[0, lengths.cumsum()[:-1]]
    result = []
    for (axis, x, y), size in ds.items():
        mask = (a[:, axis] < x) != (b[:, axis] < x)
        for i in np.flatnonzero(mask):
            t = (x - a[i, axis]) / (b[i, axis] - a[i, axis])
            lateral = abs(a[i, 1 - axis] + (b[i, 1 - axis] - a[i, 1 - axis]) * t - y)
            if lateral > size + 1.0:
                continue
            p = tuple(np.round(a[i] + (b[i] - a[i]) * t, 5))
            moment = time_for(row, starts[i] + t * lengths[i])
            result.append(
                dict(
                    who=row[0],
                    edge=row[1] + ">" + row[2],
                    point=p,
                    t=round(moment, 3),
                    axis="xz"[axis],
                    centre=(x, y),
                    half=size,
                    clearance=round(size - lateral, 5),
                )
            )
    return result


def run(path):
    directory = Path(path)
    capture = json.loads((directory / "measurements.json").read_text())
    # Deduplicate geometric paths, not the list of times they were used.
    ids = {}
    curves = []
    records = defaultdict(list)
    for row in capture["tracks"]:
        key = tuple(map(tuple, row[5]))
        if key not in ids:
            ids[key] = len(curves)
            curves.append(LineString(key) if len(key) > 1 else Point(*key[0]))
        records[ids[key]].append(row)
    tree = sh.STRtree(curves)
    curves = np.array(curves)
    boxes = sh.bounds(curves)
    doors = {}
    count = 0
    closest = {}
    seen = 0
    for name, tri in geometry(directory, capture["parts"]):
        count += len(tri)
        if name.split("/")[1] == "door":
            pts = tri.reshape(-1, 3)[:, [0, 2]]
            ext = np.ptp(pts, axis=0)
            axis = int(np.argmin(ext))
            axis0, axis1 = (pts.min(axis=0) + pts.max(axis=0)) / 2
            # Recover exact centre and orientation from each leaf's authored transform.
            room = name.split("/")[0]
            anchor, side = min(
                ((np.array(p)[[0, 2]], int(s)) for r, s, p in capture["doors"] if r == room),
                key=lambda c: np.linalg.norm(c[0] - [axis0, axis1]),
            )
            assert axis == 1 - side % 2
            key = (axis, round(anchor[axis], 3), round(anchor[1 - axis], 3))
            doors[key] = min(doors.get(key, math.inf), float(ext[1 - axis] / 2))
            continue
        y = tri[:, :, 1]
        tri = tri[(y.min(axis=1) <= CROWN) & (y.max(axis=1) >= FOOT)]
        if len(tri) == 0:
            continue
        lo = tri.min(axis=1)[:, [0, 2]]
        hi = tri.max(axis=1)[:, [0, 2]]
        broad = tree.query(sh.box(*lo.min(axis=0) - SEARCH, *hi.max(axis=0) + SEARCH))
        if len(broad) == 0:
            continue
        nearby = np.zeros(len(tri), bool)
        for i in broad:
            x, z, xx, zz = boxes[i]
            nearby |= (
                (lo[:, 0] <= xx + SEARCH)
                & (hi[:, 0] >= x - SEARCH)
                & (lo[:, 1] <= zz + SEARCH)
                & (hi[:, 1] >= z - SEARCH)
            )
        seen += nearby.sum()
        for faces in projection(tri[nearby], FOOT, CROWN) if nearby.any() else []:
            fids, cids = tree.query(faces, predicate="dwithin", distance=SEARCH)
            if not len(fids):
                continue
            d = sh.distance(faces[fids], curves[cids])
            for i in np.unique(cids):
                pick = np.flatnonzero(cids == i)
                pos = pick[d[pick].argmin()]
                key = (name, int(i))
                if key in closest and d[pos] >= closest[key][0]:
                    continue
                near = sh.shortest_line(curves[i], faces[fids[pos]])
                xy = sh.get_coordinates(near)
                s = curves[i].project(Point(xy[0])) if curves[i].geom_type == "LineString" else 0.0
                closest[key] = (float(d[pos]), s, xy.tolist())
    hazards = []
    for (name, i), (d, s, pts) in sorted(closest.items(), key=lambda pair: pair[1][0]):
        for row in records[i]:
            hazards.append(
                dict(
                    who=row[0],
                    edge=row[1] + ">" + row[2],
                    t=round(time_for(row, s), 2),
                    point=np.round(pts[0], 4).tolist(),
                    nearest=np.round(pts[1], 4).tolist(),
                    gap=round(d, 5),
                    object=name,
                )
            )
    crossings = []
    for row in capture["tracks"]:
        if len(row[5]) > 1:
            crossings.extend(crossing(row, doors))
    out = dict(
        foot=FOOT,
        crown=CROWN,
        trace_count=len(curves),
        triangles=count,
        candidates=int(seen),
        doors=crossings,
        hazards=hazards,
    )
    (directory / "audit.json").write_text(json.dumps(out, indent=1, ensure_ascii=False))
    print(
        len(capture["tracks"]),
        "track spans,",
        len(curves),
        "geometric tracks,",
        count,
        "triangles,",
        seen,
        "inside broad phase",
    )
    print(
        "Crossings",
        len(crossings),
        "min clearance",
        min((d["clearance"] for d in crossings), default=None),
    )
    shown = set()
    for h in hazards:
        key = h["who"], h["edge"], h["object"]
        if key not in shown and len(shown) < 12:
            print(
                round(h["t"] / 3600, 4),
                h["who"],
                h["edge"],
                h["gap"],
                h["point"],
                h["nearest"],
                h["object"],
            )
            shown.add(key)
    print("Broad-phase candidates", len(hazards), "at or below", SEARCH, "m")
    if not hazards or not crossings:
        raise SystemExit("Missing scene geometry or trajectory samples")
    if any(h["gap"] == 0.0 for h in hazards) or any(c["clearance"] < 0.0 for c in crossings):
        raise SystemExit("Centreline meets a static surface or misses a doorway. Check audit.json.")


if __name__ == "__main__":
    run(sys.argv[1])
