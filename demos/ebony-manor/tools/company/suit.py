"""Generate named limb influences offline. Coordinates use a fraction of bind height."""
from __future__ import annotations

import numpy as np

GOWNS = {"old_lady", "pianist"}
APRONS = {"maid", "nurse", "cook", "doctor", "gardener"}
CLASPED = {"maid", "doctor", "old_lady", "pianist", "hunter"}
FIT = {"pianist": 1.752, "butler": 1.856}


def fade(lo, hi, value):
    u = np.clip((value - lo) / (hi - lo), 0.0, 1.0)
    return u * u * (3.0 - 2.0 * u)


def foot_anchor(positions, h, side):
    """Joint centre of the rear third of each shoe, in bind metres."""
    x, y, z = positions.T
    points = positions[(y < .027 * h) & (x * side > .004) & (abs(x) < .175 * h)]
    if len(points):
        lo = points.min(axis=0)
        hi = points.max(axis=0)
        length = hi[2] - lo[2]
        if .06*h < length < .24*h and hi[0]-lo[0] < .17*h:
            rear = points[points[:, 2] < lo[2]+length*.38]
            return np.array((rear[:, 0].mean(), .055*h, lo[2]+.295*length))
    return h * np.array((side * .055, .055, -.006))


def rig(name, points):
    """All rests share world axes. Retain the source GLB coordinates and all UVs."""
    low = points.min(axis=0)
    high = points.max(axis=0)
    h = high[1] - low[1]
    origin = np.zeros(3)
    if name in FIT:
        origin = (low+high)*.5
        if name == "butler":
            # The visible tray moves the bounds off the standing mark.
            origin += np.array((.134, 0., -.197))
    origin[1] = low[1]
    p = points - origin
    joints = {}

    def hinge(key, parent, xyz):
        joints[key] = (len(joints), parent, origin+np.array(xyz))

    hinge("Pelvis", "", (0, .515*h, 0))
    hinge("Chest", "Pelvis", (0, .6*h, 0))
    hinge("Neck", "Chest", (0, (.801 if name=="cook" else .846)*h, .006))
    for side in (-1, 1):
        key = "R" if side < 0 else "L"
        ankle = foot_anchor(p, h, side)
        hip = np.array((side*.053*h, .515*h, ankle[2]*.25))
        hinge("Thigh"+key, "Pelvis", hip)
        hinge("Knee"+key, "Thigh"+key, ((hip[0]+ankle[0])*.5, h*.283, ankle[2]*.6+.022))
        hinge("Shoe"+key, "Knee"+key, ankle)
        hinge("Arm"+key, "Chest", (side*.106*h, h*.782, 0))
        hinge("Elbow"+key, "Arm"+key, (side*.138*h, h*.624, 0))
        hinge("Hem"+key, "Pelvis", (side*.047*h, h*.53, 0))
        # Store rest contacts below the heel and ball of this particular shoe.
        # No output vertex is weighted to the support landmarks.
        outsole = p[(p[:, 1] < .048*h) & (p[:, 0]*side > .001)
                    & (np.abs(p[:, 0]) < .16*h)]
        if len(outsole) == 0:
            raise ValueError(f"{name}: missing shoe on side {key}")
        for label, tilt in (("Heel",-.087), ("Toe",.294)):
            low = np.argmin(outsole[:,1]*np.cos(tilt) - outsole[:,2]*np.sin(tilt))
            hinge(label+key, "Shoe"+key, outsole[low])

    return joints, origin, h


def sections(xyz, faces, cut):
    """Components below a horizontal cut. Weld UV seams in this graph only."""
    p, key = np.unique(xyz.T.round(5), axis=0, return_inverse=True)
    key = key.ravel()
    triangles = key[faces]
    a = triangles.ravel()
    b = np.roll(triangles, 1, axis=1).ravel()
    valid = (p[a,1] < cut) & (p[b,1] < cut)
    a, b = a[valid], b[valid]
    roots = np.arange(len(p))
    while True:
        left, right = roots[a], roots[b]
        if np.array_equal(left, right):
            break
        np.minimum.at(roots, np.maximum(left, right), np.minimum(left, right))
        roots = roots[roots]
    return roots[key]


def sleeves(name, xyz, faces, arm):
    """Trace the free sleeves below the elbows, even beside a wide coat.

    Duplicates along UV seams are welded in this temporary graph only.
    Any side touching the jacket below this cut keeps its fitted weights.
    """
    sides = {
        "writer": (-1,), "gardener": (-1, 1), "nurse": (-1, 1),
        "host": (1,), "merchant": (1,), "cook": (1,), "butler": (1,)
    }.get(name)
    if sides is None or faces is None:
        return
    cut = .613
    roots = sections(xyz, faces, cut)
    x, y, _ = xyz
    for side in sides:
        tips = (x*side > .133) & (y > .433) & (y < .547)
        labels = np.unique(roots[tips])
        # Skip welded sections such as a hand that is in a pocket.
        if not len(labels) or np.isin(roots[y < .18], labels).any():
            continue
        mask = (x*side > 0) & (y < cut)
        free = np.isin(roots, labels)
        blend = fade(cut-.038, cut, y)
        arm[mask] = (free*(1.-blend)+arm*blend)[mask]


def ease_sleeve(xyz, faces, arm):
    """Spread a large shoulder turn over the fabric, preserving a rigid cuff."""
    p, back, key = np.unique(xyz.T.round(5), axis=0, return_index=True, return_inverse=True)
    key = key.ravel()
    triangles = key[faces]
    edges = np.column_stack((triangles.ravel(), np.roll(triangles, 1, axis=1).ravel()))
    edges = np.vstack((edges, edges[:,::-1]))
    a, b = np.unique(edges, axis=0).T
    zone = fade(.492, .563, p[:,1]) * fade(.048, .101, -p[:,0]) * (1.-fade(.747,.821,p[:,1]))
    mask = (zone[a] > 0.) & (a != b)
    a, b = a[mask], b[mask]
    coeff = 1./np.maximum(.003, np.linalg.norm(p[a]-p[b], axis=1))
    support = np.maximum(1., np.bincount(a, weights=coeff, minlength=len(p)))
    values = arm[back]
    for _ in range(24):
        adjacent = np.bincount(a, weights=coeff*values[b], minlength=len(p))
        values += .68*zone*(adjacent/support-values)
    arm[:] = values[key]


def skin(name, positions, label, skeleton, faces=None):
    """Choose up to four influences. Compute transitions by position on both sides
    of a UV seam, keeping equal weights for duplicated seam vertices.
    """
    joints, origin, h = skeleton
    x, y, z = ((positions-origin)/h).T
    ax = np.abs(x)
    w = np.zeros((len(x), len(joints)), dtype=float)

    def put(bone, value):
        w[:, joints[bone][0]] += value

    def pair(bone, value, left=None):
        if left is None:
            left = (x >= 0).astype(float)
        put(bone+"R", value*(1-left))
        put(bone+"L", value*left)

    if ("portrait" in label or "headstud" in label or "_head" in label or "_opacity" in label
            or name == "pianist" and min(y) > .88):
        put("Neck", 1)
    elif "shoe_l" in label or "shoe_r" in label:
        side = "L" if "shoe_l" in label else "R"
        ankle = fade(.055, .102, y) if "hose" in label else 0.
        put("Shoe"+side, 1.-ankle)
        put("Knee"+side, ankle)
    elif 'hands' in label:
        pair('Elbow', 1.)
    elif name == "butler" and ("tray." in label or "chest." in label):
        put("Chest", 1.)
    elif name == "pianist" and ("cuffs_" in label or "bag." in label or "wing." in label):
        put("Chest", 1.)
    elif name == "old_lady":
        # This figure is stationary. A free hip roll lifts the cane from the floor.
        put("Pelvis", 1)
    else:
        # Crossed arms, held towels and the serving hand share chest movement.
        seam = .35 if name == "writer" else .38 if name == "butler" else .36
        side = .138 if name == "butler" else .133 if name == "merchant" else .122
        arm = fade(seam, seam+.038, y)*(1-fade(.767, .833, y))*fade(side-.028, side, ax)
        if name in CLASPED or "skirt" in label:
            arm[:] = 0
        if name in ("merchant", "host"):
            # Right hand in pocket, open left hand at the edge of the jacket.
            wrist = fade(.113, .138, x)*fade(.448, .483, y)
            forearm = fade(.521, .554, y)
            arm = wrist*(1.-forearm) + arm*(x > 0)*forearm
        elif name == "writer":
            # Share strain across the upper sleeve at full arm extension.
            arm = np.where((x < 0) & (y > .558),
                           fade(.080, .141, ax)*(1-fade(.753, .831, y)), arm)
            # The book and the hand holding it form one component.
            arm = np.maximum(arm, fade(.050, .094, x)*fade(.044, .074, z)
                             * fade(.40, .441, y)*(1-fade(.58, .634, y)))
        elif name == "gardener":
            arm = np.maximum(arm, (x < -.162) & (y > .301) & (y < .49))
        elif name in ("butler", "cook"):
            arm[x < 0] = 0
        if name == "butler" and ("cuffs_l" in label or "glove_l" in label):
            arm[:] = 1
        if "material_0" in label:
            xyz = np.array((x, y, z))
            sleeves(name, xyz, faces, arm)
            if name == "writer" and faces is not None:
                ease_sleeve(xyz, faces, arm)
        elif "tailoring" in label and name in ("merchant", "host", "writer", "nurse", "cook"):
            # Keep rigid cuffs and their metal trim with the replacement hands.
            cuffs = (y > .471) & (y < .525) & (ax > .108)
            if name != "nurse":
                cuffs &= x < 0. if name == "writer" else x > 0.
            arm[cuffs] = 1.
        head = fade(.852, .882, y)
        if name == 'cook':
            # A raised spoon shares the arm, not the toque.
            head *= (x > -.12)
        elbow = fade(.584, .67, y)
        pair("Arm", arm*elbow)
        pair("Elbow", arm*(1-elbow))
        trunk = fade(.494, .674, y)
        if name in CLASPED:
            trunk = fade(.436, .505, y)
        elif name in ("butler", "cook"):
            trunk = np.maximum(trunk, (x<-.106)*fade(.433, .506, y))
        other = (1-arm)
        put("Neck", head*other)
        put("Chest", (1-head)*trunk*other)
        legs = (1-trunk)*other

        if name in GOWNS:
            # Fallback for a closed dress; separate pumps bind above by mesh name.
            shoe = 0 if "skirt" in label else (1-fade(.024,.051,y))*(1-fade(.063,.102,ax))
            pair("Shoe", legs*shoe, fade(-.025,.025,x))
            seat = fade(.352,.501,y)
            put("Pelvis", legs*(1-shoe)*seat)
            pair("Hem", legs*(1-shoe)*(1-seat), fade(-.117,.117,x))
        elif name in APRONS:
            # Use a continuous knee-length skirt shell, independent moving calves.
            crease = .301 if name == "gardener" else .235
            drape = fade(crease-.063, crease+.032, y)
            shin = fade(.053, .112, y)
            seat = fade(.314, .487, y)
            pair("Shoe", legs*(1-shin))
            pair("Knee", legs*shin*(1-drape))
            put("Pelvis", legs*drape*seat)
            pair("Hem", legs*drape*(1-seat), fade(-.11, .11, x))
        else:
            bend = fade(.225,.318,y)
            shin = fade(.057,.118,y)
            hips = fade(.316,.482,y)
            split = fade(.282,.392,y)*(1-fade(0,.052,ax))
            tails = 0
            if name == "butler":
                if "tail." in label:
                    tails = 1.-fade(.395, .53, y)
                elif "material_0" in label and faces is not None:
                    # Trousers and coat overlap in the side view. Only the
                    # section joined to the rear coat seam gets cloth motion.
                    roots = sections(np.array((x,y,z)), faces, .426)
                    coat = np.isin(roots, roots[(z < -.069) & (y < .42)])
                    tails = coat*(1.-fade(.399, .426, y))
                pair("Hem", legs*tails, fade(-.092, .092, x))
            active = legs*(1-split)*(1-hips)*(1-tails)
            pair("Shoe", active*(1-shin))
            pair("Knee", active*shin*(1-bend))
            pair("Thigh", active*bend)
            put("Pelvis", legs*(1-tails)-active)

    order = np.argsort(-w, axis=1, kind="stable")[:, :4]
    weights = np.take_along_axis(w, order, axis=1)
    weights /= np.sum(weights, axis=1, keepdims=True)
    if not np.isfinite(weights).all() or (weights < -1.e-7).any():
        raise ValueError(f"{name}: invalid weights on {label}")
    return order.astype("u1"), np.maximum(weights,0).astype("<f4")

