"""White tie, pique waistcoat and nickel silver tray for the butler."""

from math import cos, pi, sin, tau

import numpy as np
from kit import Costume, Profile, materials, ring, smooth, spline

C = 0.129


def dress_coat(s):
    # Move only the upper wool and shoulders below the lapels and gather a softer sleeve head.
    pts = s.positions()
    for i, (x, y, z) in enumerate(pts):
        u = abs(x - C)
        top = smooth(1.46, 1.585, y)
        # Gather the old bevel into the new folded cuff.
        if x < -0.14 and 1.186 < y < 1.336 and -0.036 < z < 0.119:
            gather = 0.142 * smooth(-0.036, 0.023, z) * (1.0 - smooth(0.075, 0.119, z))
            pts[i, 1] = y + (1.266 - y) * gather
            pts[i, 0] = x + (-0.211 - 0.268 * z - x) * gather
        # Two rows of shoulder seams on the source asset were collapsed at the neck cut.
        pts[i, 1] -= 0.033 * top * smooth(0.15, 0.275, u)
        pts[i, 1] += 0.013 * top * (1 - smooth(0.075, 0.172, u))
        if y > 1.327 and z > -0.175 and u < 0.152:
            pts[i, 2] -= 0.006 * smooth(1.327, 1.543, y) * (1 - smooth(0.106, 0.155, u))
    # The source has an open 85-edge shoulder cut hidden in the front view.
    # Weld coincident UV seams solely for boundary discovery. The new underlay
    # then shares the exact source positions, normals and texture coordinates.
    faces = s.triangles()
    _, identity = np.unique(np.round(pts, 5), axis=0, return_inverse=True)
    edges = faces[:, [[0, 1], [1, 2], [2, 0]]].reshape(-1, 2)
    _, keys, uses = np.unique(np.sort(identity[edges], axis=1), axis=0, return_index=True, return_counts=True)
    rim = edges[keys[uses == 1]]
    assert len(rim) == 85 and min(pts[rim[:, 0], 1]) > 1.55
    ids, remap = np.unique(rim, return_inverse=True)
    remap = remap.reshape(-1, 2)
    attrs = s.prim()["attributes"]
    uv = s.array(attrs["TEXCOORD_0"])
    N = s.array(attrs["NORMAL"])
    lower = rim
    for j, r in enumerate([0.27, 0.55, 0.8, 1.0]):
        old = pts[ids].copy()
        x, y, z = old.T
        a = np.arctan2(x - C, z + 0.219)
        target = np.stack(
            (C + 0.049 * np.sin(a), 1.609 - 0.014 * np.cos(a), -0.19 + 0.055 * np.cos(a)), axis=1
        )
        upper = remap + len(pts)
        extra = old + (target - old) * r
        pts = np.concatenate([pts, extra])
        uv = np.concatenate([uv, uv[ids]])
        N = np.concatenate([N, N[ids]])
        a, b = lower.T
        c, d = upper.T
        faces = np.concatenate([faces, np.stack((b, a, c), axis=1), np.stack((b, c, d), axis=1)])
        lower = upper
    attrs["TEXCOORD_0"] = s.acc(uv, kind="VEC2")
    attrs["NORMAL"] = s.acc(N)
    s.replace(pts, faces)
    s.outside("Tailcoat", "171C27", 0.659)
    s.outside("Satin roll", "252632", 0.537, 0.049)
    s.outside("Homburg", "16161E", 0.45)
    s.outside("Marcella", "F3EBDD", 0.689)
    s.outside("Collar fold", "FDF8F0", 0.589)
    s.outside("Silk band", "282430", 0.43)
    s.outside("Silk bow", "191C29", 0.468)
    s.outside("Ebonite", "141526", 0.19, 0.155)
    # Shirts support the jacket from inside along the entire V.
    hip = spline(
        [
            (1.079, 0.016, -0.019, -0.008),
            (1.105, 0.05, -0.019, -0.006),
            (1.155, 0.082, -0.021, -0.005),
            (1.297, 0.094, -0.026, -0.007),
            (1.36, 0.101, -0.021, -0.003),
            (1.423, 0.105, -0.03, -0.022),
            (1.49, 0.098, -0.051, -0.047),
            (1.529, 0.096, -0.068, -0.065),
            (1.572, 0.072, -0.09, -0.073),
            (1.585, 0.071, -0.11, -0.064),
        ],
        4,
    )
    rows = []
    sh = []
    for h, w, a, b in hip:
        row = []
        col = []
        for k in range(41):
            u = k / 20.0 - 1.0
            r = 0.00076 * cos(u * 12 * pi)
            row.append((C + w * u, h, a + (b - a) * (1 - u * u) + r))
            col.append(0.885 + 0.047 * cos(u * 12 * pi))
        rows.append(row)
        sh.append(col)
    s.sheet("Chest", "Marcella", rows, sh, False)
    for n in [19, 21]:
        s.line("Chest", "Collar fold", [q[n] for q in rows], 0.00133)
    # Golden onyx studs on the shirt.
    for h in (1.248, 1.32, 1.397, 1.468):
        z = float(np.interp(h, hip[:, 0], hip[:, 3])) + 0.003
        s.bead("Chest", "gold", (C, h, z), (0.0091, 0.0091, 0.0053))
        s.bead("Chest", "Ebonite", (C, h, z + 0.003), (0.0066, 0.0066, 0.0047))

    # Raised linen collar. The inside sweeps over the cut at the nape. Its front
    # is tangent to the shirt so the bow need only stand out by a few millimetres.
    def collar(x, h, z, a, i):
        return (x, h + smooth(1.503, 1.616, h) * (0.005 - 0.034 * cos(a)), z)

    rows = [
        (1.495, 0.07, 0.102, C, -0.181),
        (1.524, 0.088, 0.117, C, -0.176),
        (1.564, 0.095, 0.119, C, -0.175),
        (1.599, 0.09, 0.11, C, -0.177),
        (1.622, 0.083, 0.11, C, -0.176),
        (1.631, 0.075, 0.102, C, -0.176),
        (1.63, 0.063, 0.086, C, -0.173),
        (1.624, 0.046, 0.071, C, -0.168),
        (1.616, 0.027, 0.047, C, -0.163),
        (1.607, 0.013, 0.018, C, -0.161),
    ]
    s.lathe(
        "Chest", "Marcella", spline(rows, 4), 76, collar, dye=lambda x, h, z, a, i: 0.875 + 0.106 * cos(2 * a)
    )
    s.bead("Chest", "Marcella", (C, 1.573, -0.123), (0.073, 0.039, 0.069), 26)
    for y, w, r, _, z in (rows[4], rows[5]):
        s.line(
            "Chest",
            "Collar fold",
            [collar(C + w * sin(a), y, z + r * cos(a), a, 0) for a in np.linspace(0, tau, 72)],
            0.00112,
        )
    # Sit the lower lining *inside* the original shoulder, then close all the way
    # along the nape. The outer roll is the visible hem.
    s.lathe(
        "Chest",
        "Tailcoat",
        [
            (1.488, 0.123, 0.112, C, -0.202),
            (1.552, 0.139, 0.119, C, -0.211),
            (1.588, 0.11, 0.103, C, -0.211),
            (1.622, 0.094, 0.095, C, -0.201),
            (1.646, 0.079, 0.086, C, -0.197),
            (1.631, 0.064, 0.074, C, -0.197),
        ],
        76,
        warp=lambda x, h, z, a, i: (x, h - 0.089 * max(cos(a), 0) + 0.004, z - 0.019 * max(cos(a), 0)),
        dye=lambda x, h, z, a, i: 0.785 + 0.157 * sin(2 * a),
    )
    # The jacket lapel follows a continuous roll line rather than rectangular strips.
    for side in (-1, 1):
        profile = spline(
            [
                (1.091, 0.018, 0.021, -0.001, -0.001),
                (1.133, 0.031, 0.062, -0.001, -0.011),
                (1.236, 0.048, 0.098, -0.001, -0.025),
                (1.354, 0.067, 0.137, -0.001, -0.041),
                (1.462, 0.084, 0.163, -0.036, -0.072),
                (1.49, 0.086, 0.157, -0.047, -0.081),
                (1.54, 0.078, 0.144, -0.062, -0.097),
                (1.573, 0.068, 0.136, -0.069, -0.119),
                (1.598, 0.073, 0.126, -0.081, -0.145),
                (1.623, 0.082, 0.128, -0.117, -0.17),
                (1.642, 0.084, 0.13, -0.162, -0.213),
                (1.647, 0.081, 0.133, -0.201, -0.245),
                (1.651, 0.068, 0.126, -0.247, -0.334),
                (1.654, 0.039, 0.065, -0.276, -0.358),
                (1.654, 0.0, 0.0, -0.284, -0.368),
            ],
            5,
        )
        row = []
        dye = []
        for h, inner, outer, inner_z, r in profile:
            blend_back = float(
                np.interp(
                    -r,
                    [0.096, 0.119, 0.145, 0.17, 0.213, 0.245, 0.334, 0.358, 0.368],
                    [0.0, 0.034, 0.059, 0.266, 0.568, 0.625, 0.757, 0.932, 0.979],
                )
            )
            row.append(
                [
                    (
                        C + (inner + (outer - inner) * i) * side,
                        h - 0.095 * i * blend_back + 0.003 * sin(i * pi),
                        r * i + inner_z * (1 - i) + 0.009 * sin(i * pi) * (1 - 1.5 * blend_back),
                    )
                    for i in np.linspace(0.0, 1.0, 15)
                ]
            )
            dye.append([0.749 + 0.23 * sin(i * pi) for i in np.linspace(0.0, 1.0, 15)])
        s.sheet("Chest", "Satin roll", row, dye, False, reverse=side < 0)
        for i in (0, 14):
            s.line("Chest", "Tailcoat", [p[i] for p in row], 0.00197)
        s.line("Chest", "Homburg", [p[12] for p in row], 0.00106)
        # Return both outer edges to the body instead of leaving the lapel paper thin.
        return_seam = []
        for x, y, z in [p[-1] for p in row]:
            curve = smooth(-0.116, -0.333, z)
            return_seam.append(
                [
                    (x, y, z),
                    (x - 0.003 * side, y - 0.003, z - 0.007 * (1.0 - 2 * curve)),
                    (x - 0.018 * side, y - 0.03, z - 0.042 * (1.0 - 2 * curve)),
                ]
            )
        s.sheet("Chest", "Homburg", return_seam, closed=False, reverse=side > 0)
        # Double breasted waistcoat buttons with a fine milled brass rim.
        for h, x, z in [(1.149, 0.084, -0.028), (1.218, 0.099, -0.031)]:
            s.bead("Chest", "gold", (C + side * x, h, z), (0.0097, 0.0097, 0.006))
            s.bead("Chest", "Ebonite", (C + side * x, h, z + 0.003), (0.0079, 0.0079, 0.005))
        # The bow is one soft pleated loop on each side. Top and bottom
        # turn into the lining of the fold, seen when looking downwards.
        bow = []
        dye = []
        for t in np.linspace(0, 1.0, 27):
            arc = []
            color = []
            for i in range(36):
                a = i * tau / 36
                u = sin(a)
                h = 0.009 + t * 0.021
                x = C + side * (0.005 + 0.059 * t - 0.002 * t * t * u * u)
                y = 1.562 + h * u + side * 0.0023 * t
                z = (
                    -0.041
                    - 0.01 * t * t
                    + 0.011 * cos(a)
                    + 0.0039 * cos(u * pi * 1.47) * (1 - t)
                    + 0.002 * cos(u * 6.97 + 3 * t)
                    + 0.007 * sin(t * pi)
                )
                arc.append((x, y, z))
                color.append(0.811 + 0.114 * cos(u * pi * 1.47) + 0.061 * sin(3 * a))
            bow.append(arc)
            dye.append(color)
        s.sheet("Chest", "Silk bow", bow, dye, reverse=side > 0, cap=True)
        s.line("Chest", "Silk band", bow[-1], 0.00154, closed=True)
        # White wings of the stand collar, tucked into the shirt.
        rows = []
        for q in np.linspace(0, 1, 15):
            rows.append(
                [
                    (
                        C + side * (0.009 + 0.062 * u),
                        1.601 + 0.012 * u - q * (0.021 + 0.029 * u),
                        -0.064 - 0.028 * u + 0.012 * q + 0.003 * sin(pi * u),
                    )
                    for u in np.linspace(0.0, 1.0, 12)
                ]
            )
        s.sheet("Chest", "Collar fold", rows, closed=False, reverse=side > 0)
    s.lathe(
        "Chest",
        "Silk band",
        spline(
            [
                (1.547, 0.009, 0.012, C, -0.04),
                (1.549, 0.015, 0.017, C, -0.04),
                (1.559, 0.013, 0.018, C, -0.039),
                (1.572, 0.015, 0.017, C, -0.04),
                (1.579, 0.011, 0.015, C, -0.041),
            ],
            3,
        ),
        25,
        dye=lambda x, y, z, a, i: 0.91 + 0.071 * cos(6 * a),
    )
    # Project the three folded handkerchief corners onto the real left-front panel.
    panel = Profile(s)

    def front(x, h, lift=0):
        return (x, h, panel.cast(x, h, -0.151, cap=0.033) + lift)

    for i in range(3):
        x = 0.282 + i * 0.017
        rows = []
        for v in np.linspace(0, 1, 12):
            row = []
            for u in np.linspace(-1, 1, 8):
                xx = x + 0.003 * v + 0.019 * u * (1 - v + 0.018)
                yy = 1.45 + 0.004 * i + (0.043 - 0.006 * i) * v + 0.002 * u
                row.append(front(xx, yy, 0.006 + 0.003 * i + 0.0031 * cos(u * 2)))
            rows.append(row)
        s.sheet("Chest", "Collar fold", rows, closed=False)
    top = [front(x, 1.455 + 0.178 * (x - 0.277), 0.019) for x in np.linspace(0.277, 0.34, 21)]
    base = [front(x, h - 0.02, 0.015) for x, h, _ in top]
    s.ribbon("Chest", "Satin roll", list(zip(base, top)), 0.003)
    s.line("Chest", "Tailcoat", top, 0.0031)
    # Gold vest chain and watch fob
    pts = [
        (
            0.168 + 0.104 * i / 38.0,
            1.198 + 0.033 * i / 38.0 - 0.052 * sin(pi * i / 38.0),
            -0.006 - 0.045 * (i / 38.0) ** 1.65,
        )
        for i in range(39)
    ]
    for j in [1, -1]:
        x, h, z = pts[j]
        s.bead("Chest", "gold", (x, h, z), (0.0058, 0.0052, 0.0046))
        s.bead("Chest", "Ebonite", (x, h, z + 0.0035), 0.0032)
    s.line("Chest", "gold", pts, 0.0018)
    for p in pts[::2]:
        s.bead("Chest", "gold", p, 0.002, 6, 4)
    # The back seam of the tailcoat follows the real upper back.
    profile = Profile(s)
    seam = []
    for h in np.linspace(0.648, 1.531, 60):
        z = profile.cast(C, h, far=True)
        if z < -0.15:
            seam.append((C, h, z - 0.002))
    if seam:
        s.line("Tail", "Tailcoat", seam, 0.00253)
    for side in [-1, 1]:
        x = C + side * 0.061
        h = 1.04
        z = profile.cast(x, h, far=True)
        s.bead("Tail", "Ebonite", (x, h, z - 0.004), (0.01, 0.01, 0.006))


def tray(s):
    # Raised silver lip and a shallow inner ledge. Keep one node per rigid material.
    x, y, z = -0.25, 1.366, 0.125
    s.outside("Nickel", "AAB4BD", 0.31, 0.725)
    s.outside("Tea glaze", "F7EEDC", 0.21)
    s.outside("Azure twill", "21416B", 0.258)
    s.outside("Ceylon", "5D2114", 0.14)
    s.lathe(
        "Tray",
        "Nickel",
        [
            (-0.02 + y, 0.016, 0.016, x, z),
            (-0.019 + y, 0.122, 0.122, x, z),
            (-0.007 + y, 0.176, 0.176, x, z),
            (0.004 + y, 0.198, 0.198, x, z),
            (0.012 + y, 0.199, 0.199, x, z),
            (0.015 + y, 0.193, 0.193, x, z),
            (0.007 + y, 0.176, 0.176, x, z),
            (0.005 + y, 0.025, 0.025, x, z),
        ],
        80,
    )
    # Match the inherited plate's slightly oblate rim.
    s.lathe(
        "Tray",
        "Nickel",
        [
            (y, 0.001, 0.001, x, z),
            (y + 0.003, 0.22, 0.208, x, z),
            (y + 0.001, 0.253, 0.247, x, z),
            (y + 0.007, 0.256, 0.249, x, z),
            (y + 0.011, 0.251, 0.241, x, z),
            (y + 0.006, 0.218, 0.212, x, z),
            (y + 0.006, 0.166, 0.166, x, z),
        ],
        86,
    )
    ring(s, "Tray", "gold", (x, y + 0.01, z), 0.252, 0.245, 0.0025, 88)
    ring(s, "Tray", "Nickel", (x, y + 0.011, z), 0.181, 0.181, 0.0017, 76)
    for side in [-1, 1]:
        xx = x + side * 0.088
        yy = y + 0.01
        zz = z + 0.042

        def prof(rows, mat):
            s.lathe("Tray", mat, [(yy + b, a, a, xx, zz) for b, a in rows], 36)

        prof(
            [(0, 0.026), (0.002, 0.047), (0.009, 0.073), (0.013, 0.071), (0.006, 0.045), (0.004, 0.02)],
            "Tea glaze",
        )
        ring(s, "Tray", "gold", (xx, yy + 0.012, zz), 0.071, 0.071, 0.0014, 36)
        prof(
            [
                (0.005, 0.019),
                (0.009, 0.023),
                (0.013, 0.021),
                (0.02, 0.03),
                (0.038, 0.042),
                (0.064, 0.044),
                (0.068, 0.046),
                (0.068, 0.043),
                (0.063, 0.042),
                (0.041, 0.039),
                (0.039, 0.02),
            ],
            "Tea glaze",
        )
        ring(s, "Tray", "gold", (xx, yy + 0.067, zz), 0.0453, 0.0453, 0.0013, 36)
        ring(s, "Tray", "Azure twill", (xx, yy + 0.056, zz), 0.0444, 0.0444, 0.0024, 36)
        ring(s, "Tray", "gold", (xx, yy + 0.052, zz), 0.0437, 0.0437, 0.00073, 36)
        prof([(0.058, 0.041), (0.059, 0.04), (0.059, 0.001)], "Ceylon")
        s.line(
            "Tray",
            "Tea glaze",
            [
                (xx + side * (0.041 + 0.018 * cos(a)), yy + 0.042 + 0.016 * sin(a), zz)
                for a in np.linspace(-2.23, 1.65, 24)
            ],
            0.0038,
        )
    # True barrel cuff tangent to the supporting forearm. Use the rigid tray group.
    cuff = []
    for z, w, d, h in [
        (-0.048, 0.057, 0.058, 1.261),
        (-0.036, 0.063, 0.063, 1.261),
        (-0.027, 0.064, 0.064, 1.262),
        (0.008, 0.064, 0.064, 1.264),
        (0.038, 0.064, 0.064, 1.267),
        (0.046, 0.064, 0.064, 1.269),
        (0.049, 0.061, 0.062, 1.27),
        (0.05, 0.057, 0.059, 1.27),
        (0.092, 0.054, 0.054, 1.27),
        (0.103, 0.053, 0.051, 1.271),
        (0.106, 0.049, 0.048, 1.272),
        (0.103, 0.043, 0.041, 1.276),
        (0.094, 0.036, 0.032, 1.282),
    ]:
        row = []
        for a in np.arange(36) * tau / 36:
            row.append((-0.211 - 0.259 * z + w * cos(a), h + d * sin(a), z + 0.012 * cos(a) - 0.006 * sin(a)))
        cuff.append(row)
    s.sheet("Tray", "Tailcoat", cuff[:8])
    s.sheet("Tray", "Collar fold", cuff[7:])
    for i in [2, 4, 6, 9]:
        s.line("Tray", "Homburg" if i < 9 else "Marcella", cuff[i], 0.0017, closed=True)
    for i in [2, 3, 4]:
        x, h, z = cuff[i][19]
        s.bead("Tray", "gold", (x, h, z), (0.0039, 0.0082, 0.008))
        s.bead("Tray", "Ebonite", (x - 0.003, h, z), (0.0027, 0.0066, 0.0064))
    # Four tucked fingertips supporting the tray. The thumb rests against the near rim.
    s.bead("Tray", "glacé gloves", (-0.264, 1.324, 0.148), (0.048, 0.027, 0.058))
    for j in range(4):
        p1 = (-0.236 - 0.014 * j, 1.312, 0.173)
        p2 = (-0.232 - 0.015 * j, 1.333, 0.217)
        p3 = (-0.232 - 0.016 * j, 1.338, 0.238 - 0.005 * abs(1.5 - j))
        s.line("Tray", "glacé gloves", spline([p1, p2, p3], 5), 0.0088, n=9)
        s.bead("Tray", "glacé gloves", p3, 0.0087, 9, 5)


def build():
    s = Costume("butler")
    materials(s)
    dress_coat(s)
    tray(s)
    s.save()


if __name__ == "__main__":
    build()
