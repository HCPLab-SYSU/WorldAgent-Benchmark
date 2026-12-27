"""Garments, jewelry and traditional ornaments fitted in front (-Y) of the torso."""

from math import cos, sin, pi
import math
from mathutils.bvhtree import BVHTree
import numpy as np
from accessories import obj, thread, gem, lathe
from finish import material as m, bead, wrap, ring


class Front:
    """Lightweight projection onto the actual jacket. Metres in the Blender basis."""

    def __init__(self, body):
        self.tree = BVHTree.FromPolygons(
            [v.co for v in body.data.vertices], [tuple(p.vertices) for p in body.data.polygons]
        )

    def at(self, x, z, lift=0.003):
        point, _, _, _ = self.tree.ray_cast((x, -1.0, z), (0.0, 1.0, 0.0))
        if point is None:
            raise ValueError(f"Detail not supported by body at {x}, {z}")
        return x, point.y - lift, z

    def stud(self, x, z, r=0.008, surface="brass", lift=0.003):
        bead(*self.at(x, z, lift), r, m(surface), deep=0.48)

    def stitch(self, pts, surface, r=0.0016, lift=0.003):
        thread([self.at(x, z, lift) for x, z in pts], r, m(surface))

    def layer(self, sections, cloth, lift=0.005, crease=0.001, edges=None, n=8):
        # z, left x, right x, optional left and right y (for the stand collar).
        verts = []
        faces = []
        for i, row in enumerate(sections):
            z, a, b, *override = row
            for j in range(n + 1):
                t = j / n
                x = a + t * (b - a)
                y = self.at(x, z, 0)[1] if not override else override[0] + t * (override[-1] - override[0])
                f = crease * sin(t * pi) + lift
                k = len(verts)
                verts.append((x, y - f, z))
                if i > 0 and j > 0:
                    faces.append((k - n - 2, k - n - 1, k, k - 1))
        obj("Tailored insert", verts, faces, m(cloth))
        if edges:
            for j in (0, n):
                thread(verts[j :: n + 1], 0.0012, m(edges))


def shirt(front, x, y, z, w, r=0.08):
    """Pointed Edwardian collar over the starched stand. Coordinates are scaled for each actor."""
    # A low gradient in front tucks the stand behind the separately folded points.
    n = 56
    verts = []
    faces = []
    courses = (
        (1.08, -0.062),
        (1.17, -0.043),
        (1.10, -0.026),
        (0.99, -0.004),
        (0.94, 0.001),
        (0.79, 0.002),
        (0.67, -0.011),
        (0.02, -0.023),
    )
    for i, (scale, h) in enumerate(courses):
        for j in range(n):
            a = 2 * pi * j / n
            v = -cos(a)
            k = i * n + j
            q = i * n + (j + 1) % n
            verts.append(
                (x + w * scale * sin(a), y + r * scale * v, z + h + 0.017 * v + 0.023 * max(0, -v) ** 4)
            )
            if i:
                faces.append((k - n, q - n, q, k))
    obj("Linen stand", verts, faces, m("ivory"))
    # Tips stand free of the original shirt mesh and have a lightly bowed crease.
    for k in (-1, 1):

        def point(h, a, b, q):
            return (z + h, *sorted((x + a * k * w, x + b * k * w)), *(q if k == 1 else q[::-1]))

        front.layer(
            [
                point(-0.109, 0.645, 0.658, [y - 0.133, y - 0.133]),
                point(-0.080, 0.22, 0.98, [y - 0.135, y - 0.105]),
                point(-0.065, 0.038, 1.1, [y - 0.138, y - 0.072]),
                point(-0.047, 0.023, 1.13, [y - 0.13, y - 0.038]),
                point(-0.033, 0.11, 1.08, [y - 0.116, y - 0.028]),
                point(-0.022, 0.42, 0.92, [y - 0.087, y - 0.019]),
                point(-0.015, 0.68, 0.81, [y - 0.064, y - 0.038]),
            ],
            "ivory",
            0.0018,
            0.005,
        )


def tie(front, x, y, z, tint, pin=True):
    front.layer(
        [
            (z - 0.328, x - 0.002, x + 0.002),
            (z - 0.301, x - 0.027, x + 0.026),
            (z - 0.247, x - 0.03, x + 0.026),
            (z - 0.188, x - 0.027, x + 0.025, y - 0.167),
            (z - 0.147, x - 0.021, x + 0.019, y - 0.166),
            (z - 0.113, x - 0.021, x + 0.021, y - 0.147),
            (z - 0.083, x - 0.017, x + 0.017, y - 0.146),
            (z - 0.063, x - 0.010, x + 0.011, y - 0.14),
        ],
        tint,
        0.012,
        0.005,
    )
    front.layer(
        [
            (z - 0.094, x - 0.013, x + 0.014, y - 0.15),
            (z - 0.075, x - 0.022, x + 0.022, y - 0.155),
            (z - 0.05, x - 0.025, x + 0.024, y - 0.145),
            (z - 0.042, x - 0.014, x + 0.011, y - 0.136),
        ],
        tint,
        0.008,
        0.009,
    )
    if pin:
        front.stud(x, z - 0.206, 0.007, lift=0.017)


def anemone(point, size, surface, gemstone):
    x, y, z = point
    for i in range(6):
        a = i * math.tau / 6.0
        bead(x + size * 0.65 * cos(a), y, z + size * 0.65 * sin(a), size * 0.43, m(surface), deep=0.58)
    bead(x, y - size * 0.19, z, size * 0.47, m(gemstone), deep=0.58)


def chain(front, a, b, r=0.00158, drop=0.066, surface="brass", n=29):
    path = []
    for i in range(n):
        t = i / (n - 1)
        x = (1 - t) * a[0] + t * b[0]
        z = (1 - t) * a[1] + t * b[1] - drop * sin(pi * t)
        path.append(front.at(x, z, 0.006 + 0.009 * sin(pi * t)))
    # The chain hangs across pocket openings; keep it smooth over fabric discontinuities.
    points = np.asarray(path)
    for _ in range(4):
        points[1:-1, 1] = np.minimum(points[1:-1, 1], 0.5 * (points[2:, 1] + points[:-2, 1]))
    thread(points, r, m(surface))
    front.stud(*a, 0.0056, surface)
    front.stud(*b, 0.0056, surface)


def spectacles(kit, rim="brass", width=0.035, depth=0.112, height=0.039, weight=0.0012, roundness=0.86):
    """Metal frames with empty lens openings. Attached to Portrait rather than the vest."""
    t = math.radians(kit.turn)
    u = math.radians(kit.tilt)

    def p(x, y, z):
        y, z = y * cos(u) - z * sin(u), y * sin(u) + z * cos(u)
        return x * cos(t) - y * sin(t) + kit.x, x * sin(t) + y * cos(t) + kit.y, kit.headHeight + z

    metal = m(rim)
    for k in (-1, 1):
        circ = np.linspace(0, 2 * pi, 37)
        thread(
            [
                p(
                    k * (width + 0.025 * cos(a)),
                    -depth + 0.003 * cos(a),
                    height + 0.025 * roundness * sin(a),
                )
                for a in circ
            ],
            weight,
            metal,
        )
        thread(
            [
                p(x * k, y, z)
                for x, y, z in [
                    (width + 0.023, -depth + 0.003, height + 0.002),
                    (0.071, -depth + 0.009, height + 0.003),
                    (0.081, -0.075, height + 0.007),
                    (0.091, -0.029, height + 0.009),
                    (0.092, 0.009, height + 0.004),
                    (0.09, 0.023, height - 0.007),
                ]
            ],
            weight,
            metal,
        )
        gem(p(k * (width + 0.027), -depth + 0.004, height + 0.003), weight * 2.1, metal)
    thread(
        [
            p(x, y, height + v)
            for x, y, v in [
                (-0.011, -depth, 0.005),
                (-0.006, -depth - 0.008, 0.011),
                (0, -depth - 0.009, 0.014),
                (0.006, -depth - 0.008, 0.011),
                (0.011, -depth, 0.005),
            ]
        ],
        weight,
        metal,
    )


def cravat(x, y, z, colour, band, front):
    wrap(x, y, z, 0.086, 0.091, m(colour), m(band))
    front.layer(
        [
            (z - 0.238, x - 0.028, x + 0.019),
            (z - 0.220, x - 0.038, x + 0.035),
            (z - 0.194, x - 0.05, x + 0.052),
            (z - 0.158, x - 0.057, x + 0.048),
            (z - 0.13, x - 0.04, x + 0.036),
            (z - 0.082, x - 0.042, x + 0.036, y - 0.115),
            (z - 0.047, x - 0.069, x + 0.048, y - 0.11),
        ],
        colour,
        0.011,
        0.008,
        band,
    )
    front.layer(
        [
            (z - 0.105, x - 0.013, x + 0.017, y - 0.128),
            (z - 0.078, x - 0.033, x + 0.039, y - 0.123),
            (z - 0.063, x - 0.038, x + 0.043, y - 0.132),
            (z - 0.05, x - 0.047, x + 0.046, y - 0.126),
            (z - 0.036, x - 0.049, x + 0.045, y - 0.107),
        ],
        colour,
        0.0018,
        0.011,
    )
    bead(x, y - 0.14, z - 0.067, 0.01, m("brass"), 1, 0.46, 1.23)
    bead(x, y - 0.145, z - 0.067, 0.0069, m("pine"), 1, 0.43, 1.21)


def fieldglasses(front):
    # 1920s compact field glasses and stitched saddle leather neck sling.
    metal = m("charcoal")
    gilt = m("brass")
    belt = m("mahogany")
    for k in [-1, 1]:
        x = k * 0.057
        lathe(
            (x, -0.211, 1.173),
            [
                (0.0, 0.002),
                (0.0, 0.042),
                (0.006, 0.043),
                (0.018, 0.041),
                (0.087, 0.028),
                (0.09, 0.036),
                (0.146, 0.034),
                (0.149, 0.023),
                (0.172, 0.023),
                (0.174, 0.021),
                (0.177, 0.001),
            ],
            metal,
            res=20,
        )
        for z, r in ((1.184, 0.044), (1.265, 0.036), (1.321, 0.034), (1.341, 0.023)):
            ring(x, -0.211, z, r, r, 0.0027, gilt, n=24)
        thread(
            [
                (k * 0.09, -0.188, 1.30),
                (k * 0.137, -0.155, 1.372),
                (k * 0.159, -0.091, 1.46),
                (k * 0.144, -0.047, 1.526),
                (k * 0.111, 0.017, 1.584),
                (k * 0.102, 0.08, 1.578),
            ],
            0.009,
            belt,
        )
        gem((k * 0.09, -0.188, 1.30), 0.012, gilt)
    thread([(-0.057, -0.211, 1.274), (0.057, -0.211, 1.274)], 0.014, metal)
    lathe((0, -0.211, 1.249), [(0, 0.005), (0.008, 0.016), (0.054, 0.015), (0.06, 0.008)], gilt, res=16)


def fine_ruff(x, y, z, r, d, cloth, n=24):
    for a in np.linspace(-1.8, 1.8, n):
        bead(x + r * sin(a), y - d * cos(a), z - 0.012 * cos(a), 0.0072, cloth, tall=1.36)
