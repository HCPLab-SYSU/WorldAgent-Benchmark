"""The travelling detective. A double-breasted belted gabardine, a Windsor scarf, and a riveted case."""

from math import cos, pi, sin, tau

import numpy as np
from kit import Costume, Profile, arr, blend, loft, materials, sat, smooth, spline, unit


def scarf(s):
    c = s.outside("Wine twill", "742037", 0.61)
    m = s.outside("Ox-blood silk", "501321", 0.527)
    gold = s.outside("Jacquard", "D4A55B", 0.411, 0.42)
    auburn = s.outside("Deep silk", "391522", 0.664)

    # The wrap rises at the nape. The loose folded end, tucked throat and timbre
    # stripes all share the same surface. No floating ornament at the neck.
    def tilt(x, y, z, a, i):
        return (x, y - 0.013 * cos(a) + 0.0055 * sin(3 * a + y * 16), z + 0.004 * sin(a * 9 + 0.036 * i))

    rows = spline(
        [
            (1.502, 0.071, 0.086, 0, -0.012),
            (1.532, 0.091, 0.117, 0, -0.003),
            (1.562, 0.108, 0.117, 0, -0.006),
            (1.586, 0.111, 0.115, 0, -0.003),
            (1.602, 0.102, 0.109, 0, -0.002),
            (1.616, 0.102, 0.112, 0, -0.002),
            (1.637, 0.098, 0.101, 0, -0.01),
            (1.658, 0.087, 0.094, 0, -0.013),
            (1.662, 0.079, 0.082, 0, -0.015),
            (1.657, 0.054, 0.068, 0, -0.018),
            (1.619, 0.012, 0.025, 0, -0.018),
        ],
        3,
    )
    s.lathe(
        "ChestWrap", c, rows, 56, tilt, lambda x, y, z, a, i: 0.83 + 0.135 * cos(a * 9) + 0.03 * sin(19 * a)
    )
    for row in (12, 14, 19):
        y, w, d, x, z = rows[row]
        pts = [
            tilt(x + (w + 0.001) * sin(a), y, z + (d + 0.001) * cos(a), a, row)
            for a in np.linspace(0, tau, 88)
        ]
        s.line("ChestWrap", gold if row == 12 else m, pts, 0.0011, n=5)

    def cut(rows, cloth):
        grid = []
        tint = []
        for i, (x, y, z, w, dz, slant) in enumerate(spline(rows, 4)):
            strip = []
            shade = []
            for u in np.linspace(-1.0, 1.0, 21):
                strip.append(
                    (x + w * u, y + u * slant, z + 0.005 * cos(u * 5.3 + 0.124 * i) - 0.006 * u * u + dz * u)
                )
                shade.append(0.798 + 0.163 * cos(u * 5.3 + 0.124 * i) + 0.038 * sin(u * 45))
            grid.append(strip)
            tint.append(shade)
        s.sheet("ChestFold", cloth, grid, tint, False)
        for k in (1, 3, 10, 17, 19):
            s.line(
                "ChestFold",
                gold if k != 10 else auburn,
                [(r[k][0], r[k][1], r[k][2] + 0.0006) for r in grid],
                0.00108 if k in (1, 19) else 0.00057,
                n=6,
            )
        s.line("ChestFold", auburn, grid[0], 0.00192)
        for i in range(0, 21, 2):
            x, y, z = grid[0][i]
            s.line(
                "ChestFold",
                cloth,
                [
                    (x, y, z),
                    (x + 0.00174 * sin(i), y - 0.006, z - 0.0012),
                    (x + 0.0028 * sin(i), y - 0.014 + 0.0023 * cos(i), z - 0.0017),
                ],
                0.0016,
                n=5,
            )

    cut(
        [
            (0.014, 1.207, 0.2, 0.029, -0.003, 0.012),
            (0.018, 1.23, 0.204, 0.031, -0.003, 0.012),
            (0.011, 1.262, 0.212, 0.031, -0.002, 0.003),
            (0.008, 1.312, 0.212, 0.031, 0.0, 0.0),
            (0.002, 1.384, 0.2, 0.036, 0.007, 0.004),
            (-0.019, 1.448, 0.175, 0.036, 0.001, -0.006),
            (-0.018, 1.522, 0.142, 0.042, -0.004, 0.01),
            (-0.02, 1.567, 0.122, 0.036, -0.004, 0.008),
            (-0.019, 1.591, 0.08, 0.028, -0.008, 0.001),
        ],
        m,
    )
    cut(
        [
            (-0.002, 1.344, 0.229, 0.029, 0.004, 0.016),
            (-0.004, 1.359, 0.219, 0.032, 0.006, 0.015),
            (0.012, 1.407, 0.205, 0.034, -0.002, 0.018),
            (0.018, 1.466, 0.189, 0.036, -0.005, 0.009),
            (0.014, 1.533, 0.163, 0.036, -0.006, -0.009),
            (0.013, 1.567, 0.128, 0.032, -0.003, -0.005),
            (0.02, 1.594, 0.081, 0.031, -0.006, 0.003),
        ],
        c,
    )
    # Knot drapes across both ends.
    knot = spline(
        [
            (1.528, 0.024, 0.021, 0.009, 0.146),
            (1.537, 0.034, 0.031, 0.008, 0.15),
            (1.55, 0.043, 0.031, 0.005, 0.144),
            (1.579, 0.048, 0.03, 0.003, 0.133),
            (1.605, 0.039, 0.024, 0.005, 0.114),
            (1.612, 0.025, 0.023, 0.011, 0.09),
        ],
        4,
    )

    def windsor(x, y, z, a, i):
        return (x, y - 0.006 * sin(a), z + 0.0032 * cos(a * 6 + 0.077 * i) + 0.0013 * cos(a * 12 - 0.191 * i))

    s.lathe("ChestKnot", c, knot, 44, windsor, lambda x, y, z, a, i: 0.821 + 0.155 * cos(a * 6 + 0.077 * i))
    for t in [4, 6]:
        h, w, d, x, z = knot[t]
        pts = [
            windsor(x + (w + 0.0011) * sin(a), h, z + (d + 0.0014) * cos(a), a, t)
            for a in np.linspace(-pi, pi, 64)
        ]
        s.line("ChestKnot", m if t == 4 else gold, pts, 0.0015 if t == 4 else 0.00069)
    s.bead("ChestKnot", "gold", (0.02, 1.48, 0.19), (0.0076, 0.0076, 0.006))
    s.bead("ChestKnot", "jade", (0.02, 1.48, 0.195), (0.0056, 0.0056, 0.003))


def trench(s, fit):
    coat = s.outside("Tobacco wool", "B16D35", 0.74)
    welt = s.outside("Wool binding", "804121", 0.696)
    thread = s.outside("Fine seam", "DAA36B", 0.797)
    button = s.outside("Horn", "351F1D", 0.358)
    facing = s.outside("Under collar", "6A3425", 0.647)

    def fold_collar(*p):
        x, y, z, a, i = p
        return (x, y - 0.047 * cos(a), z - 0.009 * cos(a))

    s.lathe(
        "ChestCollar",
        facing,
        [
            (1.55, 0.113, 0.1, 0, -0.031),
            (1.558, 0.132, 0.11, 0, -0.033),
            (1.573, 0.131, 0.119, 0, -0.031),
            (1.593, 0.124, 0.12, 0, -0.027),
            (1.621, 0.104, 0.115, 0, -0.022),
            (1.624, 0.098, 0.105, 0, -0.024),
            (1.613, 0.081, 0.095, 0, -0.029),
        ],
        76,
        fold_collar,
        cap=False,
    )
    # High-cut lapels with folded returns. Each stays within millimetres of the
    # original right and left front surfaces.
    for k in [-1, 1]:
        grid = []
        sh = []
        panel = spline(
            [
                (1.376, 0.052, 0.053, 0.19, 0.19),
                (1.391, 0.057, 0.083, 0.183, 0.177),
                (1.425, 0.065, 0.138, 0.168, 0.136),
                (1.489, 0.077, 0.158, 0.126, 0.103),
                (1.531, 0.076, 0.129, 0.113, 0.089),
                (1.575, 0.077, 0.12, 0.097, 0.045),
                (1.608, 0.084, 0.096, 0.052, 0.041),
            ],
            5,
        )
        for h, inner, outer, inner_z, outer_z in panel:
            strip = []
            shade = []
            for i in range(12):
                u = i / 11.0
                x = k * (inner + (outer - inner) * u)
                z = max(inner_z * (1 - u) + outer_z * u, fit.cast(x, h) + 0.003)
                # Lengthwise convex roll.
                strip.append((x, h, z + 0.007 * sin(pi * u) + 0.004))
                shade.append(0.871 + 0.123 * sin(pi * u))
            grid.append(strip)
            sh.append(shade)
        s.sheet("ChestLapel", coat, grid, sh, False, reverse=k < 0)
        for col in (0, 11):
            s.line("ChestLapel", welt, [r[col] for r in grid], 0.0019, n=6)
        for col in (1, 10):
            s.line("ChestLapel", thread, [arr(r[col]) + arr((0, 0, 0.0009)) for r in grid], 0.00068, n=5)
        # Collar leaf; the inner fold slips behind the scarf.
        folds = []
        for i in range(23):
            t = i / 22.0
            u0 = (0.066, 1.558, 0.146)
            u1 = (0.169, 1.477, 0.132)
            u2 = (0.132, 1.603, 0.029)
            u3 = (0.077, 1.641, 0.069)
            a = blend(u0, u3, t)
            b = blend(u1, u2, t)
            row = []
            for u in np.linspace(0.0, 1.0, 14):
                x, h, z = blend(a, b, u)
                x *= k
                z = max(fit.cast(x, h) + 0.021, z + 0.019 * sin(pi * t) + 0.008 * cos(u * 3.4))
                row.append((x, h, z))
            folds.append(row)
        s.sheet("ChestNotch", coat, folds, closed=False, reverse=k < 0)
        s.line("ChestNotch", welt, folds[0] + [q[-1] for q in folds[1:]], 0.00177)
        s.line("ChestNotch", thread, folds[1], 0.00083)
        # A turned-in collar edge covers the exposed lining as the camera orbits.
        for edge in ([row[-1] for row in folds],):
            roll = []
            for x, h, z in edge:
                roll.append(
                    [
                        (x, h, z),
                        (x - 0.002 * k, h - 0.0007, z - 0.003),
                        (x - 0.004 * k, h - 0.004, z - 0.011),
                        (
                            x - 0.015 * k,
                            h - 0.008,
                            max(z - 0.024, fit.cast(x - 0.015 * k, h - 0.008) + 0.001),
                        ),
                    ]
                )
            s.sheet("ChestNotch", coat, roll, closed=False, reverse=k < 0)
        # Continuous collar from the notch to the back, curved along the shoulder.
        seam = folds[-1]
        bands = spline(
            [
                (seam[0][0] * k, seam[0][1], seam[0][2], seam[-1][0] * k, seam[-1][1], seam[-1][2]),
                (0.092, 1.646, 0.042, 0.154, 1.6, -0.013),
                (0.112, 1.649, -0.014, 0.166, 1.594, -0.059),
                (0.104, 1.657, -0.071, 0.141, 1.573, -0.129),
                (0.075, 1.664, -0.117, 0.082, 1.561, -0.164),
                (0.0, 1.667, -0.139, 0.0, 1.557, -0.183),
            ],
            6,
        )
        collar = [seam]
        for i, (a, b, c, d, e, f) in enumerate(bands[1:], 1):
            col = []
            for r in np.linspace(0.0, 1.0, 14):
                x, h, z = blend((a, b, c), (d, e, f), r)
                u = smooth(0, 7, i) * sin(r * pi)
                x += 0.009 * u * sat(1.0 - (i - 12) / 18)
                z -= 0.008 * u * smooth(9, 24, i)
                col.append((k * x, h + 0.004 * u, z))
            collar.append(col)
        s.sheet("ChestNotch", coat, collar, closed=False, reverse=k < 0)
        for j in [0, -1]:
            s.line("ChestNotch", welt, [s[j] for s in collar], 0.00169)
        s.line("ChestNotch", thread, [s[-2] for s in collar], 0.00071)
        for yn, base in [(1.332, 0.077), (1.205, 0.076), (1.084, 0.071), (0.956, 0.072)]:
            x = k * base
            z = fit.cast(x, yn) + 0.003
            bind = "ChestButtons" if yn >= 1.15 else "BeltButtons"
            s.bead(bind, button, (x, yn, z), (0.0141, 0.0141, 0.0045), 16)
            s.loop(bind, "gold thread", x, yn, z + 0.003, 0.0113, 0.0113, 0.00077, 22)
            for dx in [-0.002, 0.002]:
                s.bead(bind, thread, (x + dx, yn, z + 0.0047), 0.0015, 6, 4)
    # Button of the left storm flap
    x, y = -0.127, 1.39
    z = fit.cast(x, y) + 0.003
    s.bead("ChestPin", button, (x, y, z), (0.015, 0.015, 0.005), 16)
    s.loop("ChestPin", "gold thread", x, y, z + 0.003, 0.0127, 0.0127, 0.00077, 22)
    # V-shaped back yoke falls across the shoulder blades.
    rows = []
    tints = []
    for t in np.linspace(0.0, 1.0, 21):
        row = []
        shade = []
        for u in np.linspace(-1.0, 1.0, 75):
            x = u * (0.172 + 0.016 * sin(pi * t))
            y = 1.31 + 0.092 * abs(u) + (0.269 - 0.122 * abs(u)) * t
            z = fit.cast(x, y, -0.141, True) - 0.004 - 0.004 * sin(pi * u * 4)
            row.append((x, y, z))
            shade.append(0.914 + 0.062 * cos(pi * u * 4))
        rows.append(row)
        tints.append(shade)
    s.sheet("ChestYoke", coat, rows, tints, False, reverse=True)
    for i, m in [(0, welt), (1, thread)]:
        s.line("ChestYoke", m, [(x, y, z - 0.0021) for x, y, z in rows[i]], 0.00198 if i == 0 else 0.00087)
    s.bead("ChestYoke", button, (0, 1.344, fit.cast(0, 1.344, far=True) - 0.006), (0.012, 0.012, 0.005))
    # Half belt, pocket welts and enamel badge
    rows = []
    for yy in [1.052, 1.057, 1.064, 1.09, 1.101, 1.108]:
        row = []
        for x in np.linspace(-0.183, 0.187, 43):
            z = fit.cast(x, yy, far=True) - 0.008
            row.append((x, yy, z))
        rows.append(row)
    s.sheet("BeltTab", coat, rows, closed=False, reverse=True)
    for row in (rows[0], rows[-1]):
        s.line("BeltTab", welt, row, 0.00213)
    for row in (rows[1], rows[-2]):
        s.line("BeltTab", thread, [(x, y, z - 0.0008) for x, y, z in row], 0.00078)
    for x in [-0.152, 0.152]:
        s.bead("BeltTab", button, (x, 1.077, fit.cast(x, 1.077, far=True) - 0.011), (0.012, 0.012, 0.006))
    x = 0.113
    y = 1.437
    z = fit.cast(x, y) + 0.016
    s.bead("ChestPin", "gold", (x, y, z), (0.011, 0.013, 0.006), 16)
    s.bead("ChestPin", "jade", (x, y, z + 0.004), (0.008, 0.01, 0.005), 16)
    for k in [-1, 0, 1]:
        s.line(
            "ChestPin",
            "gold",
            [
                (x + k * 0.004, y + 0.007, z),
                (x + k * 0.011, y + 0.019, z - 0.008),
                (x + k * 0.017, y + 0.032 - 0.006 * abs(k), z - 0.015),
            ],
            0.00182,
        )


def cuffs(s):
    # R and L are the actor's own right and left. The bag's centre is fixed against the handle.
    for side in [-1, 1]:
        right = side < 0
        key = "RCuff" if right else "LCuff"
        path = (
            [
                (-0.291, 0.884, 0.161),
                (-0.292, 0.911, 0.155),
                (-0.294, 0.934, 0.142),
                (-0.297, 0.967, 0.119),
                (-0.299, 0.991, 0.103),
            ]
            if right
            else [
                (0.308, 0.873, 0.003),
                (0.31, 0.9, 0.011),
                (0.311, 0.93, 0.01),
                (0.313, 0.957, 0.007),
                (0.315, 0.977, 0.004),
            ]
        )
        curved = spline([(*p, r, r * 1.101) for p, r in zip(path, (0.066, 0.073, 0.074, 0.073, 0.069))], 5)
        loft(s, key, "Tobacco wool", curved, n=32)
        for i in (0, 4, 13, 16):
            p = curved[i, :3]
            u = unit(curved[i + 1, :3] - p)
            a = unit(np.cross(u, arr((0, 0, 1))))
            b = unit(np.cross(a, u))
            r = curved[i, 3]
            s.line(
                key,
                "Wool binding" if i in (0, 16) else "Fine seam",
                [p + (r + 0.0016) * (cos(t) * a + 1.104 * sin(t) * b) for t in np.linspace(0, tau, 32)],
                0.0021 if i in (0, 16) else 0.001,
            )
        p = curved[9, :3] + arr((0.074 * side, 0, 0.01))
        s.bead(key, "Horn", p, (0.005, 0.011, 0.011), 12)
        s.bead(key, "gold", p + arr((side * 0.004, 0, 0)), 0.0024, 8)
    # Refined curved glove grip around handle
    for j in range(4):
        z = 0.23 - 0.021 * j
        path = [
            (-0.29, 0.87, z),
            (-0.304, 0.845, z + 0.002),
            (-0.307, 0.824, z),
            (-0.303, 0.81, z - 0.001),
            (-0.285, 0.802, z - 0.001),
            (-0.271, 0.806, z),
        ]
        s.line("RCuffGrip", "Chestnut gloves", spline(path, 4), 0.0112, 10)
    s.line(
        "RCuffGrip",
        "Chestnut gloves",
        spline(
            [(-0.27, 0.874, 0.211), (-0.255, 0.849, 0.207), (-0.258, 0.838, 0.178), (-0.278, 0.83, 0.152)]
        ),
        0.0143,
        11,
    )
    # Fine stitching on the leather gussets and brass hinge heads.
    for h in [0.426, 0.694]:
        for i in range(27):
            zz = 0.183 + (i - 13) * 0.0153
            if abs(abs(zz - 0.183) - 0.147) > 0.023:
                s.box("CaseEdge", "gold thread", (-0.374, h, zz), (0.001, 0.0018, 0.009))
    for k in [-1, 1]:
        z = 0.183 + k * 0.176
        for h in [0.431, 0.685]:
            s.bead("CaseEdge", "gold", (-0.374, h, z), 0.0043, 9, 5)
        s.bead("CaseEdge", "gold", (-0.291, 0.746, 0.183 + k * 0.082), (0.009, 0.006, 0.009))
        s.bead("CaseEdge", "blued steel", (-0.291, 0.75, 0.183 + k * 0.082), 0.0031)


def build():
    s = Costume("detective")
    materials(s)
    # Keep the original luggage, frame hinges and spectacles. The study
    # scarf and buttons are replaced by fitted surfaces with matching seams.
    s.keep = list(range(32)) + [
        i for i in range(32, len(s.doc["nodes"])) if s.name_for(i) in {"Hinge", "Oxidized rim"}
    ]
    scarf(s)
    trench(s, Profile(s))
    cuffs(s)
    s.save()


if __name__ == "__main__":
    build()
