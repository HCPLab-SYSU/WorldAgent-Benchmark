"""Shape cuffs, collars and personal ornaments over source costumes in Blender."""

from math import cos, sin, pi
import numpy as np
from mathutils import Matrix

from accessories import thread
from finish import trim, headwear, material, bead, ring, turnover, wrap
from notions import Front, shirt, tie, anemone, chain, cravat, fieldglasses, fine_ruff


def tie_bow(x, y, z, material_name, clasp="brass", span=0.056):
    """Pleated cloth loops drawn over a knotted centre."""
    from accessories import obj

    cloth = material(material_name)
    for side in (-1, 1):
        pts = []
        faces = []
        for i in range(10):
            t = i / 9
            for j in range(9):
                v = (j - 4) / 4
                loc = (
                    x + span * t * side,
                    y + 0.016 * t + 0.005 * cos(v * pi * 2) * sin(pi * t) - 0.008 * sin(pi * t),
                    z + 0.008 * v + 0.016 * v * t - 0.004 * t * t,
                )
                pts.append(loc)
                if i and j:
                    k = i * 9 + j
                    face = (k - 10, k - 1, k, k - 9)
                    faces.append(face if side > 0 else face[::-1])
        obj("Regency knot", pts, faces, cloth)
        thread(pts[-9:], 0.0023, cloth)
    bead(x, y - 0.009, z, 0.014, cloth, 1, 0.78, 1.22)
    bead(x, y - 0.018, z, 0.007, material(clasp), 0.96, 0.42, 1.2)


def fit(name, kit, face, body):
    trim(name, kit, body, face)
    headwear(name, kit)
    x, y, z = kit.x, kit.y, kit.neck
    linen = material("ivory")
    gilt = material("brass")
    if name == "merchant":
        body.data.transform(Matrix.Diagonal((kit.width, 1.129, 1.0, 1.0)))
        for v in body.data.vertices:
            a, b, h = v.co
            d = max(0, 1 - ((h - 1.125) / 0.4) ** 2)
            v.co.y -= d * 0.042 * max(0, min(1, -b / 0.11))
    body.data.update()
    front = Front(body)
    if name == "writer":
        cravat(x, y, z + 0.008, "claret", "mahogany", front)
        for h in (1.298, 1.245, 1.192):
            front.stud(-0.009, h, 0.0069)
        # Fitted pen in the inner breast pocket.
        front.stitch([(0.117, 1.404), (0.117, 1.436), (0.117, 1.45)], "brass", 0.0034, 0.004)
        front.stitch([(0.122, 1.411), (0.122, 1.439), (0.117, 1.445)], "brass", 0.0017, 0.007)
        front.stitch(
            [(0.095, 1.391), (0.117, 1.396), (0.142, 1.402), (0.163, 1.406)], "mahogany", 0.0045, 0.004
        )
    if name == "merchant":
        shirt(front, x, y, z, 0.087, 0.098)
        tie(front, x, y, z, "pine")
        anemone(front.at(0.154, 1.43, 0.008), 0.017, "ivory", "brass")
        chain(front, (0.008, 1.19), (0.157, 1.211), 0.0021, 0.081)
        chain(front, (0.008, 1.19), (0.144, 1.197), 0.0014, 0.052)
        for h in (1.083, 1.186):
            front.stud(0.004, h, 0.011, "brass")
    if name == "host":
        shirt(front, x, y, z, 0.082, 0.092)
        tie_bow(x, y - 0.147, z - 0.076, "charcoal")
        for h in (1.177, 1.231, 1.284, 1.338, 1.392):
            front.stud(0, h, 0.007)
        anemone(front.at(0.128, 1.420, 0.005), 0.014, "brass", "pine")
    if name == "doctor":
        shirt(front, x, y, z, 0.08, 0.09)
        # High linen bib covers the modern shirt neckline. Shape it over the coat,
        # keeping the doctor's crossed hands and original stethoscope free.
        front.layer(
            [
                (1.246, -0.006, 0.006),
                (1.285, -0.042, 0.043),
                (1.346, -0.06, 0.069),
                (1.376, -0.069, 0.074),
                (1.407, -0.075, 0.076),
                (1.437, -0.079, 0.082),
                (1.467, -0.082, 0.083),
                (1.493, -0.073, 0.076),
                (1.52, -0.064, 0.064),
                (1.56, -0.062, 0.06),
            ],
            "ivory",
            0.004,
            0.001,
        )
        tie(front, x, y, z, "claret")
        # Chest piece, bell and binaurals laid along the baked material contours.
        front.stud(-0.124, 1.371, 0.022, "chain", 0.0015)
        front.stud(-0.124, 1.371, 0.015, "charcoal", 0.009)
    if name == "nurse":
        turnover(x, y + 0.004, z + 0.01, 0.068, 0.086, linen, depth=0.044, back=0.012)
        front.layer(
            [
                (1.453, -0.004, 0.004),
                (1.478, -0.047, 0.044),
                (1.511, -0.06, 0.059),
                (1.546, -0.052, 0.047, y - 0.086),
            ],
            "ivory",
            0.007,
        )
        for h in np.arange(1.143, 1.456, 0.062):
            front.stud(0.004, h, 0.008, "ivory")
        bead(x, y - 0.110, z - 0.023, 0.016, gilt, 1, 0.5, 1.16)
        bead(x, y - 0.119, z - 0.023, 0.011, material("ultramarine"), 1, 0.35, 1.14)
    if name == "old_lady":
        velvet = material("heather")
        turnover(x, y, z + 0.009, 0.072, 0.083, velvet, slant=0.011, depth=0.057, back=0.019, ripple=0.018)
        fine_ruff(x, y, z + 0.012, 0.071, 0.083, material("ivory"))
        bead(x, y - 0.096, z - 0.026, 0.022, gilt, 1, 0.47, 1.25)
        bead(x, y - 0.108, z - 0.026, 0.014, material("pine"), 1, 0.46, 1.3)
        for a in np.linspace(0, 2 * pi, 15, endpoint=False):
            bead(x + 0.019 * cos(a), y - 0.107, z - 0.026 + 0.024 * sin(a), 0.0041, material("pearl"))
    if name == "maid":
        turnover(
            x, y + 0.003, z + 0.01, 0.071, 0.084, linen, slant=0.007, depth=0.058, back=0.014, ripple=0.02
        )
        fine_ruff(x, y + 0.003, z + 0.02, 0.070, 0.085, linen)
        tie_bow(x, y - 0.112, z - 0.06, "ultramarine", "brass", 0.041)
        for h in (1.439, 1.492):
            front.stud(x, h, 0.008)
    if name == "cook":
        turnover(x, y, z + 0.004, 0.095, 0.105, linen, depth=0.047)
        ring(x, y, z + 0.002, 0.095, 0.106, 0.002, material("charcoal"), 0.012)
        for k in (-1, 1):
            for h in (1.124, 1.212, 1.294, 1.383):
                front.stud(x + k * 0.064, h, 0.009, "charcoal")
        # The flattened knot sits at one side of the brigade jacket.
        tie_bow(x - 0.012, y - 0.123, z - 0.024, "madder", "charcoal", 0.048)
    if name == "gardener":
        wrap(x, y + 0.009, z + 0.024, 0.098, 0.101, material("madder"), material("forest"))
        for k in (-1, 1):
            front.stud(x + k * 0.09, 1.371, 0.012, "brass")
            front.stud(x + k * 0.09, 1.371, 0.006, "forest", 0.008)
        front.stitch([(0.073, 1.198), (0.133, 1.203), (0.169, 1.203)], "wheat", 0.002)
    if name == "hunter":
        wrap(x, y + 0.001, z + 0.019, 0.103, 0.108, material("forest"), material("wheat"))
        fieldglasses(front)
