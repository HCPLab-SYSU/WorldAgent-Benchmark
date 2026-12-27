"""Open the fused underarm of the detective's static coat along existing edges."""

import numpy as np


def _boundaries(points, faces, hand):
    # The forearms are separate below the cuff. Above y=1.09 the remeshed
    # garment closes the gap between upper arm and ribcage at both sides.
    # Follow the minima along these two seams, ending below the shoulder.
    x, y, z = points[faces].mean(axis=1).T
    width = np.interp(
        y, [1.064, 1.09, 1.13, 1.17, 1.21, 1.29, 1.37], [0.217, 0.206, 0.201, 0.194, 0.191, 0.191, 0.193]
    )
    nose = np.interp(y, [1.105, 1.16, 1.22, 1.28, 1.34], [0.008, 0.003, 0.002, 0.015, 0.025])
    width += np.maximum(0, z - nose) * 0.264 * np.clip((y - 1.096) / 0.029, 0.0, 1.0)
    arm = np.where(points[faces, 1].min(1) < 1.075, hand[faces].any(1), (abs(x) > width) & (y < 1.366))
    vertices, weld = np.unique(points.round(4), axis=0, return_inverse=True)
    weld = weld.reshape(-1)
    boundary = set()
    for a, b, c in weld[faces[arm]]:
        for i, j in ((a, b), (b, c), (c, a)):
            if min(vertices[i, 1], vertices[j, 1]) < 1.055:
                continue
            if max(vertices[i, 1], vertices[j, 1]) > 1.33:
                continue
            if (j, i) in boundary:
                boundary.remove((j, i))
            else:
                boundary.add((i, j))
    edge = dict(boundary)
    starts = sorted(set(edge) - set(edge.values()))
    if len(starts) != 2 or len(edge) != len(boundary):
        raise ValueError("Both sleeves must have one open seam")
    paths = []
    for a in starts:
        path = [a]
        while path[-1] in edge:
            path.append(edge.pop(path[-1]))
        if min(vertices[path[0], 1], vertices[path[-1], 1]) < 1.29:
            raise ValueError("Armpit seam ends below shoulder")
        paths.append(path)
    if edge:
        raise ValueError("Unexpected cut in coat")
    return arm, weld, paths


def _stitch(path):
    # The opening is almost planar in yz. Triangulate along existing edges,
    # respecting the nonconvex seam below the elbow so it cannot flip triangles.
    sign = np.sign(path[0, 0])
    yz = path[:, 1:].astype("float64")
    yz[:, 1] *= sign
    border = list(range(len(yz)))

    def edges(a, b, points):
        return (b[0] - a[0]) * (points[:, 1] - a[1]) - (b[1] - a[1]) * (points[:, 0] - a[0])

    while len(border) > 2:
        best = None
        for i, k in enumerate(border):
            j, l = border[i - 1], border[(i + 1) % len(border)]
            a, b, c = yz[[j, k, l]]
            if edges(a, b, c[None])[0] <= 0.0:
                continue
            q = yz[[index for index in border if index not in (j, k, l)]]
            if ((edges(a, b, q) >= 0.0) & (edges(b, c, q) >= 0.0) & (edges(c, a, q) >= 0.0)).any():
                continue
            score = np.sum((c - a) ** 2)
            if best is None or score < best[0]:
                best = score, i, (j, k, l)
        if best is None:
            raise ValueError("Invalid sleeve seam")
        yield best[2]
        del border[best[1]]


def separate(attributes, faces, hand):
    p = attributes["POSITION"]
    sleeve, weld, paths = _boundaries(p, faces, hand)
    ids = {k for loop in paths for k in loop}
    arm = np.zeros(len(p), dtype=bool)
    arm[faces[sleeve]] = True
    source = np.flatnonzero(arm & np.isin(weld, sorted(ids)))
    dup = np.arange(len(p))
    dup[source] = np.arange(len(source)) + len(p)
    arm[source] = False
    faces = faces.copy()
    faces[sleeve] = dup[faces[sleeve]]
    keys = [np.arange(len(p)), source]
    sides = [arm, np.ones(len(source), dtype=bool)]
    triangles = [faces]
    at = len(p) + len(source)
    patches = []
    for path in paths:
        ix = np.array([np.flatnonzero(weld == k)[0] for k in path])
        join = np.array(list(_stitch(p[ix])))
        for part in [True, False]:
            keys.append(ix)
            sides.append(np.full(len(ix), part))
            patches.append(slice(at, at + len(ix)))
            triangles.append(at + join[:, ::-1] if part else at + join)
            at += len(ix)
    indices = np.concatenate(keys)
    out = {name: buf[indices] for name, buf in attributes.items()}
    for patch in patches:
        # Map the hidden lining to an uninterrupted swatch of the source fabric.
        yz = out["POSITION"][patch, 1:]
        out["TEXCOORD_0"][patch] = [0.6167, 0.2012] + 0.1 * (yz - [1.214, -0.044])
    result = np.vstack(triangles)
    sides = np.concatenate(sides)
    x, y, z = out["POSITION"].T
    sign = np.sign(x)
    # Smooth normals independently on both sides of the old armpit crease.
    t = np.clip((y - 1.065) / 0.055, 0.0, 1.0) * np.clip((1.292 - y) / 0.055, 0.0, 1.0)
    t *= (
        np.clip((abs(x) - 0.150) / 0.031, 0.0, 1.0)
        * np.clip((z + 0.158) / 0.047, 0.0, 1.0)
        * np.clip((0.095 - z) / 0.051, 0.0, 1.0)
    )
    t *= ~sides
    normal = out["NORMAL"]
    u = (z - 0.011) / 0.224
    delta = np.stack([sign, np.zeros_like(z), np.sign(u) * abs(u) ** 1.5], axis=1)
    normal += t[:, None] * (delta - normal)
    seam = np.isin(weld[indices], sorted(ids))
    front = np.clip((z + 0.043) / 0.096, -1.0, 1.0)
    sleeve_edge = seam & sides
    normal[sleeve_edge] = np.stack([-sign, np.zeros_like(z), front], axis=1)[sleeve_edge]
    normal[seam & ~sides] = delta[seam & ~sides]
    altered = seam | (t > 0)
    normal[altered] /= np.maximum(np.linalg.norm(normal[altered], axis=1, keepdims=True), 1.0e-9)
    return out, result, sides
