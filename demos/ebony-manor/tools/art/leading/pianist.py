"""A ruby velvet salon gown, scalloped beaded tulle, separate anatomic pumps & animated cut skirt."""

import math
from math import cos, pi, sin, tau

import numpy as np
from kit import Costume, Profile, arr, materials, pin, ring, smooth, spline, unit


def inset(s):
    # Remove the old fused skirt/shoes at the waist. Keep the separate clutch and both gloved hands.
    v, t = s.positions(), s.triangles()
    centre = v[t].mean(1)
    where = (centre[:, 1] > 0.997) | ((centre[:, 2] > 0.16) & (centre[:, 1] > 0.89))
    t = t[where]
    # Ease the seams at the bodice. The shell, legs and shoes use separate rigs.
    # Under the waistband the original surface is drawn in along the seam.
    for p in v:
        x, h, z = p
        if h < 1.139 and z < 0.15 and abs(x) < 0.218:
            # Curved waist fitting. Draw each corner inside the satin waistband.
            v0 = smooth(1.14, 1.095, h)
            scale = ((abs(x) / 0.172) ** 2.9 + (abs(z - 0.014) / 0.118) ** 2.9) ** (1 / 2.9)
            f = 1.0 - v0 * (1 - min(1.0, 0.953 / max(0.001, scale)))
            p[0] = x * f
            p[2] = (z - 0.014) * f + 0.014
        if abs(x - 0.004) < 0.039 and 0.998 < h < 1.056 and z > 0.209:
            p[2] = 0.201
        if 1.565 < h < 1.625:
            p[0] *= 1 - 0.105 * smooth(1.565, 1.619, h)
    # Geometry that lost all triangles must leave the buffer as well. It would otherwise
    # influence ankle height, even though the original shoe is no longer visible.
    ids, ix = np.unique(t, return_inverse=True)
    prim = s.prim()
    for field, i in prim["attributes"].items():
        if field != "POSITION":
            prim["attributes"][field] = s.acc(s.array(i)[ids], kind=s.doc["accessors"][i]["type"])
    s.replace(v[ids], ix.reshape(-1, 3))


def hem(s):
    color = s.outside("Ruby satin", "A51731", 0.574, 0.036)
    trim = s.outside("Imperial silk", "7C142A", 0.528, 0.052)
    profile = spline(
        [
            (0.084, 0.31, 0.308, 0, -0.021),
            (0.103, 0.31, 0.306, 0, -0.021),
            (0.145, 0.307, 0.3, 0, -0.021),
            (0.353, 0.274, 0.254, 0, -0.016),
            (0.664, 0.235, 0.198, 0, -0.01),
            (0.803, 0.213, 0.169, 0, -0.002),
            (0.913, 0.205, 0.153, 0, -0.002),
            (1.012, 0.194, 0.143, 0, 0.005),
            (1.075, 0.181, 0.137, 0.0, 0.011),
            (1.104, 0.17, 0.127, 0.0, 0.012),
        ],
        4,
    )

    def point(y, w, d, x, z, a, i):
        # Broad bias cut with gravity folds radiating from the waist
        f = smooth(1.085, 0.119, y)
        theta = a + 0.093 * (1 - y) * sin(2 * a) + 0.046 * sin(y * 4.5 - a)
        t = sin(a * 11 + 0.67 * sin(14 * a) - y * 0.46)
        halo = sin(15 * theta) + 0.414 * sin(24 * theta + 0.77) + 0.121 * sin(39 * theta)
        ripple = (0.0018 + 0.018 * f) * (0.65 * halo + 0.53 * t)
        y += 0.0086 * cos(9 * theta) * f + 0.0139 * cos(a) * f

        def bias(q):
            return math.copysign(abs(q) ** (1 - 0.27 * smooth(0.77, 1.023, y)), q)

        return (x + bias(sin(a)) * (w + ripple), y, z + bias(cos(a)) * (d + ripple))

    def shade(x, y, z, a, i):
        k = sin(a * 15 - 0.45 * y + 0.1 * cos(a * 6))
        return 0.842 + 0.095 * k + 0.059 * cos(4 * a) - 0.12 * smooth(1.022, 1.087, y)

    s.lathe("skirt", color, profile, 120, lambda x, h, z, a, i: point(*profile[i], a, i), shade)
    for r, m in [(0, trim), (2, "gold thread"), (5, trim)]:
        h, w, d, x, z = profile[r]
        s.line(
            "skirt",
            m,
            [point(h, w + 0.0017, d + 0.0017, x, z, a * tau / 120, r) for a in range(120)],
            0.0024 if r == 2 else 0.004,
            n=6,
            closed=True,
        )
    # Art Deco hemline embroidered scallops. Each gold loop follows the cloth instead
    # of a transparency decal, visible on both the near and the far side.
    for k in range(20):
        pts = []
        for i in range(19):
            a = tau * (k + i / 18.0) / 20
            h = 0.125 + 0.025 * sin(i * pi / 18)
            pts.append(point(h, 0.3115, 0.3045, 0, -0.021, a, 0))
        s.line("skirt", "gold thread", pts, 0.00128, n=5)
        s.bead(
            "skirt",
            "gold",
            arr(pts[9]) + arr((0.002 * sin((k + 0.5) * tau / 20), 0.005, 0.002 * cos((k + 0.5) * tau / 20))),
            0.0031,
            6,
            4,
        )
    # The outer layer is single-piece over the back and tapered above the hips.
    # This avoids a split on the centre back line when the model walks.
    sheet = []
    shades = []
    for q in np.linspace(0.0, 1.0, 25):
        pts = []
        cc = []
        for t in np.linspace(0.271, tau - 0.271, 108):
            angle = t + 0.021 * sin(t * 5) * q * (1 - q)
            low = 0.727 + 0.228 * cos(angle) + 0.021 * sin(8 * angle + 0.52) * sin(angle) ** 2
            y = low + (1.08 - low) * q
            u, d, z = [np.interp(y, profile[:, 0], profile[:, i]) for i in (1, 2, 4)]
            swell = (1.0 - smooth(0.878, 1.077, y)) * (0.0072 + 0.0056 * sin(14 * t + 0.8 * cos(3 * t)))
            pts.append(point(y, u + 0.0048 + swell, d + 0.0052 + swell, 0, z, angle, 0))
            cc.append(0.846 + 0.124 * sin(t * 14 + 0.4 * q) + 0.028 * cos(12 * q))
        sheet.append(pts)
        shades.append(cc)
    s.sheet("skirt", trim, sheet, shades, False)
    s.line("skirt", "gold thread", sheet[0], 0.00162, 6)
    s.line("skirt", "garnet", sheet[1], 0.00223, 6)
    for i in [0, -1]:
        s.line("skirt", "gold thread", [r[i] for r in sheet], 0.00159, 6)
    # Sash rolls smoothly back into the red bodice, with equal-length piping.
    waist = spline(
        [
            (1.038, 0.19, 0.14, 0.01),
            (1.045, 0.201, 0.151, 0.01),
            (1.059, 0.199, 0.151, 0.011),
            (1.078, 0.192, 0.143, 0.012),
            (1.101, 0.185, 0.14, 0.017),
            (1.124, 0.183, 0.136, 0.023),
            (1.135, 0.18, 0.132, 0.026),
            (1.141, 0.171, 0.124, 0.024),
            (1.144, 0.148, 0.108, 0.023),
        ],
        3,
    )
    rows = []
    shade = []
    for i, (h, w, d, z) in enumerate(waist):
        row = []
        dy = []
        for a in np.arange(100) * tau / 100:
            f = 0.0018 * sin(1.18 * i + 0.774 * cos(3 * a)) * sin(pi * i / (len(waist) - 1))
            t = h + 0.006 * sin(a * 2) + 0.003 * cos(a * 3 - 0.1 * i)

            def shape(v):
                return math.copysign(abs(v) ** 0.71, v)

            row.append(((w + f) * shape(sin(a)), t, z + (d + f) * shape(cos(a))))
            dy.append(0.838 + 0.094 * sin(1.18 * i + 0.774 * cos(3 * a)) + 0.037 * cos(a * 2))
        rows.append(row)
        shade.append(dy)
    s.sheet("Sash", trim, rows, shade)
    for i in [6, 17]:
        s.line("Sash", "gold thread", rows[i], 0.00183, 6, True)
    x, h, z = rows[11][87]
    pin(s, "Sash", x, h, z + 0.007, 0.021)


def footwear(s):
    for x, side in ((-0.091, "r"), (0.091, "l")):
        who = "shoe_" + side
        s.lathe(
            who,
            "hose",
            [
                (0.062, 0.033, 0.042, x, 0.006),
                (0.116, 0.039, 0.046, x, -0.009),
                (0.174, 0.034, 0.04, x, -0.015),
                (0.263, 0.042, 0.05, x, -0.02),
                (0.36, 0.061, 0.06, x, -0.016),
            ],
            22,
        )
        # Heel, inner, rubber outsole and hand-sewn toe are independent from skirt.
        s.lathe(
            who,
            "patent",
            [
                (0.001, 0.016, 0.017, x, -0.032),
                (0.009, 0.017, 0.018, x, -0.032),
                (0.057, 0.022, 0.024, x, -0.029),
                (0.078, 0.03, 0.039, x, -0.026),
            ],
            19,
        )
        s.lathe(who, "gold", [(0.007, 0.0165, 0.019, x, -0.032), (0.012, 0.017, 0.019, x, -0.032)], 18)
        rows = [
            (0.001, 0.043, 0.074, x, 0.126),
            (0.007, 0.045, 0.078, x, 0.126),
            (0.022, 0.048, 0.128, x, 0.076),
            (0.032, 0.049, 0.131, x, 0.074),
            (0.043, 0.05, 0.122, x, 0.072),
            (0.078, 0.048, 0.099, x, 0.051),
            (0.1, 0.045, 0.061, x, 0.009),
            (0.114, 0.042, 0.052, x, 0.005),
            (0.115, 0.032, 0.037, x, 0.003),
        ]

        def sole(u, h, z, a, i):
            return (
                u + 0.010 * sin(a) * cos(a),
                h + 0.047 * smooth(0.134, -0.04, z) * smooth(0.121, 0.018, h),
                z,
            )

        s.lathe(who, "patent", spline(rows, 3), 32, sole)
        s.line(
            who,
            "burgundy binding",
            [
                (x + 0.046 * sin(a), 0.009, 0.126 + 0.079 * cos(a))
                for a in np.linspace(-pi / 1.79, pi / 1.79, 29)
            ],
            0.003,
            7,
        )
        s.line(
            who,
            "gold",
            [
                (x + 0.046 * cos(t), 0.118 + 0.009 * cos(t), 0.006 + 0.054 * sin(t))
                for t in np.linspace(0, pi, 19)
            ],
            0.0047,
        )
        for j in (-1, 1):
            s.bead(who, "burgundy binding", (x + 0.014 * j, 0.059, 0.174), (0.018, 0.008, 0.013))
            s.line(
                who,
                "gold thread",
                [
                    (x + j * (0.015 + 0.016 * cos(a)), 0.06 + 0.005 * sin(a), 0.176 + 0.013 * sin(a))
                    for a in np.linspace(-pi, pi, 18)
                ],
                0.00116,
            )
        s.bead(who, "gold", (x, 0.062, 0.18), 0.0079, 10, 6)
        s.bead(who, "pearl", (x, 0.064, 0.184), 0.0042, 8, 5)


def neck(s, profile):
    # Narrow upright collar. The bottom turns into the bodice, and the pearls follow
    # its own rim; at the back the high edge closes the nape.
    rows = [
        (1.55, 0.071, 0.055, 0, -0.007),
        (1.564, 0.084, 0.074, 0, -0.011),
        (1.576, 0.082, 0.074, 0, -0.013),
        (1.596, 0.07, 0.073, 0, -0.012),
        (1.617, 0.066, 0.069, 0, -0.011),
        (1.624, 0.063, 0.064, 0, -0.011),
        (1.624, 0.056, 0.059, 0, -0.011),
        (1.614, 0.047, 0.052, 0, -0.011),
    ]
    s.lathe("Wing", "velvet", spline(rows, 4), 72, dye=lambda x, h, z, a, i: 0.911 + 0.079 * cos(a * 17))
    for k in [3, 4]:
        h, w, d, _, z = rows[k]
        ring(s, "Wing", "gold thread", (0, h, z), w + 0.001, d + 0.001, 0.00145)
    pin(s, "Wing", 0.0, 1.584, 0.062, 0.0155)
    for side in [-1, 1]:
        # Measured stud centres on this actor's asymmetric lobes.
        x = 0.076 * side - 0.002
        y = 1.712
        z = 0.022 + 0.006 * side
        s.bead("HeadStud", "gold", (x, y, z), 0.0079)
        s.bead("HeadStud", "ruby", (x + 0.003 * side, y + 0.001, z + 0.003), 0.0058)
        s.line("HeadStud", "gold", [(x, y, z), (x + 0.002 * side, y - 0.016, z + 0.003)], 0.00157)
        s.bead("HeadStud", "pearl", (x + 0.002 * side, y - 0.025, z + 0.003), (0.007, 0.012, 0.007))

    # Necklace follows the ACTUAL bodice arc. Equal arc-length spacing on the wire
    # keeps adjacent pearls in contact under the sloping perspective camera.
    def drape(outer):
        depth = 0.008 if outer else 0.006
        points = []
        for i in range(125):
            u = i / 62 - 1
            t = abs(u)
            x = (0.107 + 0.016 * outer) * u
            h = 1.428 + 0.103 * u * u - 0.027 * outer * (1 - u * u)
            lo = smooth(0.787, 1.0, t)
            x = (1 - lo) * x + lo * (0.065 + 0.007 * outer) * (-1 if u < 0 else 1)
            h += 0.049 * lo
            z = profile.cast(x, h) + depth
            z += (0.035 - z) * smooth(0.93, 1.0, t)
            points.append((x, h, z))
        for j in range(4):
            p = arr(points)
            p[1:-1] = (p[:-2] + 2 * p[1:-1] + p[2:]) * 0.25
            points = p
        return points

    for i in range(2):
        pts = drape(i)
        length = np.r_[0, np.cumsum(np.linalg.norm(np.diff(pts, axis=0), axis=1))]
        s.line("Pearl chain", "gold thread", pts, 0.0011, 5)
        for d in np.linspace(0, length[-1], int(round(length[-1] / (0.0104 if i else 0.0094)))):
            p = [np.interp(d, length, pts[:, j]) for j in range(3)]
            s.bead("Pearl chain", "pearl", p, 0.0058 if i else 0.0049, 9, 6)
    for sign in [-1, 1]:
        x = 0.067 * sign
        s.bead("Wing", "gold", (x, 1.58, 0.035), (0.0091, 0.0081, 0.0038), 13, 7)
        s.bead("Wing", "ruby", (x, 1.581, 0.038), (0.0058, 0.0051, 0.004), 11, 6)
    h = 1.397
    z = profile.cast(0, h) + 0.012
    s.bead("Tear", "gold", (0, h, z), (0.0115, 0.017, 0.009))
    s.bead("Tear", "jade", (0, h - 0.002, z + 0.007), (0.008, 0.012, 0.006))


def purse(s):
    # Rounded gusset of the envelope purse, cut from dark red leather. A shallow
    # curved flap and a brass hinge sit underneath both hands.
    centre = 0.005
    rim = [
        (0.958, 0.092, 0.018, centre, 0.18),
        (0.962, 0.106, 0.023, centre, 0.18),
        (0.976, 0.111, 0.026, centre, 0.18),
        (1.013, 0.112, 0.027, centre, 0.18),
        (1.067, 0.112, 0.027, centre, 0.18),
        (1.102, 0.111, 0.027, centre, 0.18),
        (1.116, 0.107, 0.024, centre, 0.18),
        (1.121, 0.097, 0.021, centre, 0.18),
    ]

    def shape(u):
        return math.copysign(abs(u) ** 0.185, u)

    def squared(x, y, z, a, i):
        _, w, d, x, z = rim[i]
        return (x + w * shape(sin(a)), y, z + d * shape(cos(a)))

    s.lathe("Bag", "cordovan", rim, 80, squared)
    flap = []
    dye = []
    for q in np.linspace(0, 1, 13):
        row = []
        shade = []
        for u in np.linspace(-1, 1, 27):
            y = 0.997 + 0.036 * abs(u) ** 1.7
            row.append((centre + 0.108 * u, y + q * (1.113 - y), 0.21 - 0.006 * u**8 + 0.004 * sin(pi * q)))
            shade.append(0.856 + 0.125 * cos(4 * pi * u))
        flap.append(row)
        dye.append(shade)
    s.sheet("Bag", "burgundy binding", flap, dye, False)
    s.line("Bag", "gold thread", flap[0], 0.00162)
    s.line(
        "Bag",
        "gold thread",
        spline([(-0.098, 0.976, 0.204), (-0.089, 0.967, 0.205), (0.096, 0.967, 0.205), (0.11, 0.977, 0.203)]),
        0.0014,
    )
    pin(s, "Bag", centre, 0.997, 0.212, 0.012)
    for sign in [-1, 1]:
        # Wrist cross-section is tilted 28 degrees in two planes. All three
        # trims use the same sleeve mesh so none can drift towards the elbow.
        key = "cuffs_" + ("l" if sign > 0 else "r")
        axis = unit(arr((0.094 * sign, 0.06, -0.059)))
        u = unit(np.cross(axis, [0.0, 1.0, 0.0]))
        v = np.cross(u, axis)
        mid = arr((0.11 * sign, 1.174, 0.173))
        rows = []
        shade = []
        for t, width, height in [
            (-0.018, 0.036, 0.043),
            (-0.015, 0.043, 0.049),
            (-0.012, 0.044, 0.05),
            (-0.006, 0.043, 0.05),
            (0.004, 0.041, 0.05),
            (0.012, 0.04, 0.05),
            (0.021, 0.041, 0.051),
            (0.027, 0.041, 0.05),
            (0.03, 0.037, 0.048),
            (0.032, 0.028, 0.036),
        ]:
            c = mid + axis * t - u * sign * (0.023 + 0.12 * t) - v * 0.0065
            rows.append([c + u * width * sin(a) + v * height * cos(a) for a in np.arange(44) * tau / 44])
            shade.append([0.902 + 0.09 * cos(7 * a) for a in np.arange(44) * tau / 44])
        s.sheet(key, "velvet", rows, shade)
        for idx in [1, 3, 6, 7]:
            s.line(key, "gold thread" if idx in (3, 6) else "burgundy binding", rows[idx], 0.00157, 6, True)
        for idx in range(-2, 3):
            p = arr(rows[4][idx]) + v * 0.001
            s.bead(key, "pearl", p, 0.0031, 7, 5)


def build():
    s = Costume("pianist")
    materials(s)
    profile = Profile(s)
    inset(s)
    hem(s)
    footwear(s)
    neck(s, profile)
    purse(s)
    s.save()


if __name__ == "__main__":
    build()
