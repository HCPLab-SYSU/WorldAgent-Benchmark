"""Fitted collars, clips, headwear and jewellery in the native Blender basis."""

import math
from math import sin, cos, pi
import bpy
import numpy as np
from accessories import lathe, gem, thread, surface, obj


def material(name):
    c, r, m = {
        "ivory": ("f2e8cd", 0.65, 0),
        "brass": ("daa249", 0.30, 0.79),
        "pearl": ("ffedce", 0.25, 0.29),
        "trim": ("371c18", 0.52, 0.29),
        "claret": ("702030", 0.46, 0),
        "charcoal": ("292532", 0.65, 0),
        "madder": ("832e28", 0.52, 0),
        "forest": ("214e3b", 0.62, 0),
        "wheat": ("ab7841", 0.83, 0),
        "heather": ("5d3c4b", 0.82, 0),
        "porcelain": ("d9e5df", 0.75, 0),
        "aqua": ("498892", 0.55, 0),
        "mahogany": ("61372a", 0.58, 0),
        "ultramarine": ("182d42", 0.46, 0),
        "amber": ("e9b952", 0.43, 0.42),
        "pine": ("175548", 0.38, 0.36),
        "chain": ("999993", 0.34, 0.65),
        "oxblood": ("5b2633", 0.41, 0),
    }[name]
    return surface(name, c, r, m)


def bead(x, y, z, r, material, wide=1, deep=1, tall=1):
    ob = lathe(
        (x, y, z),
        [(r * sin(a) * tall, r * cos(a) * wide) for a in np.linspace(-pi / 2, pi / 2, 9)],
        material,
        16,
        deep / wide,
    )
    return ob


def ring(x, y, z, r, d, thick, m, zsin=0.0, n=56):
    thread(
        [(x + r * cos(a), y + d * sin(a), z + zsin * sin(a)) for a in np.linspace(0, 2 * pi, n + 1)],
        thick,
        m,
    )


def turnover(x, y, z, u, d, m, slant=0.012, depth=0.042, back=0.02, ripple=0.0, n=48):
    """Made-up standing collar. Top curves higher at the nape and folds towards the shirt."""
    verts = []
    polys = []
    # radius, height, backwards slope
    for i, (r, h, b) in enumerate(
        (
            (1.28, -depth, back * 0.22),
            (1.11, -depth * 0.45, back * 0.5),
            (1.01, 0.0, back),
            (1.0, 0.006, back),
            (0.946, 0.008, back),
            (0.798, 0.004, back),
            (0.58, -0.021, back * 0.53),
            (0.01, -depth, 0.0),
        )
    ):
        for j in range(n):
            a = math.tau * j / n
            pole = sin(a)
            spread = r * (1 + ripple * (cos(16 * a) - sin(a)))
            verts.append(
                (x + u * cos(a) * spread, y + d * pole * spread, z + h + b * max(0, pole) + slant * pole)
            )
            if i:
                k = i * n + j
                q = i * n + (j + 1) % n
                polys.append((k - n, q - n, q, k))
    return obj("Turnover", verts, polys, m)


def felt_cap(x, y, z, m, band):
    # A stitched tweed flat cap and low peak; back darts and contrast sweatband.
    lathe((x, y, z), [(-0.019, 0.09), (-0.01, 0.108), (0.011, 0.108), (0.017, 0.1)], band, 48, 1.238)
    pts = []
    faces = []
    n = 60
    for i, (h, r, dy) in enumerate(
        (
            (0, 0.096, 0),
            (0.002, 0.12, -0.009),
            (0.017, 0.132, -0.024),
            (0.039, 0.119, -0.029),
            (0.088, 0.106, -0.015),
            (0.101, 0.073, 0.001),
            (0.106, 0.034, 0.017),
            (0.107, 0.001, 0.021),
        )
    ):
        for j in range(n):
            a = 2 * pi * j / n
            r1 = r * (1 + 0.014 * cos(6 * a))
            pts.append((x + r1 * cos(a), y + dy + 1.11 * r1 * sin(a), z + h + 0.01 * sin(a)))
            if i:
                k = i * n + j
                q = i * n + (j + 1) % n
                faces.append((k - n, q - n, q, k))
    obj("Cap", pts, faces, m)
    bead(x, y - 0.103, z - 0.02, 0.089, m, 1.13, 0.895, 0.083)
    for j in (1, 11, 21, 31, 41, 51):
        thread([(u, v, w + 0.001) for u, v, w in pts[j::n]], 0.0012, band)
    gem((x, y + 0.022, z + 0.103), 0.008, band, 0.76)


def bonnet(x, y, z, m, cream):
    lathe((x, y, z), [(0, 0.091), (0.004, 0.109), (0.058, 0.113), (0.064, 0.088)], cream, 48, 1.135)
    verts = []
    faces = []
    n = 84
    for i, (h, r) in enumerate(
        (
            (0.05, 0.102),
            (0.058, 0.127),
            (0.085, 0.143),
            (0.145, 0.162),
            (0.176, 0.146),
            (0.197, 0.12),
            (0.205, 0.07),
            (0.20, 0.02),
            (0.197, 0.001),
        )
    ):
        for j in range(n):
            a = math.tau * j / n
            f = r * (1 + 0.052 * cos(21 * a))
            verts.append((x + f * cos(a), y + f * sin(a), z + h + 0.009 * cos(4 * a)))
            if i:
                p = i * n + j
                q = i * n + (j + 1) % n
                faces.append((p - n, q - n, q, p))
    obj("Starched pleats", verts, faces, m)
    ring(x, y, z + 0.009, 0.11, 0.123, 0.0026, m)
    ring(x, y, z + 0.052, 0.114, 0.129, 0.0026, m)


def wrap(x, y, z, u, d, cloth, piping):
    """Two overlaid scarf twists around a raised collar."""
    pts = []
    faces = []
    n = 56
    for i, (r, h) in enumerate(
        (
            (1.27, -0.07),
            (1.22, -0.049),
            (1.19, -0.043),
            (1.21, -0.034),
            (1.12, -0.016),
            (1.09, -0.013),
            (1.14, -0.006),
            (1.12, 0.005),
            (1.02, 0.01),
            (0.85, 0.009),
            (0.4, -0.009),
            (0.02, -0.02),
        )
    ):
        for j in range(n):
            a = math.tau * j / n
            f = 1 + 0.011 * sin(13 * a + 1.0)
            pts.append(
                (
                    x + u * r * f * cos(a),
                    y + d * r * f * sin(a),
                    z + h + 0.014 * sin(2 * a + i * 0.22) + 0.01 * sin(a),
                )
            )
            if i:
                k = i * n + j
                q = i * n + (j + 1) % n
                faces.append((k - n, q - n, q, k))
    obj("Woven scarf", pts, faces, cloth)
    for line in (3, 6):
        section = pts[line * n : (line + 1) * n]
        thread([*section, section[0]], 0.0018, piping)


def trim(name, kit, body, head):
    # Make the terminal cross-section fit a lapel underneath the removable head.
    x, y = kit.x, kit.y
    sz = kit.neck
    for v in body.data.vertices:
        p = v.co
        if name == "cook" and p.x < -0.16:
            continue
        t = max(0, min(1, (p.z - sz + 0.052) / 0.052))
        if t == 0:
            continue
        w = min(1, max(0, (abs(p.x - x) - 0.072) / 0.08))
        u = 0.068 if name in ("maid", "nurse", "old_lady") else 0.084
        dist = math.hypot((p.x - x) * 1.19, p.y - y)
        k = t * max(0, 1 - (u * 1.23) / max(0.00001, dist))
        p.x += (x - p.x) * k
        p.y += (y - p.y) * k
        p.z -= t * (0.017 * w + 0.008)
    for v in head.data.vertices:
        p = v.co
        if name == "nurse" and p.z > kit.headHeight + 0.067:
            p.z = kit.headHeight + 0.067 + min(0.083, (p.z - kit.headHeight - 0.067) * 0.657)
        if name == "old_lady" and p.z < 1.647:
            # The CC0 bust includes a display stand behind the hair. Fall it
            # continuously inside the actual neckline, without a rear-facing step.
            t0 = max(0, min(1, (1.647 - p.z) / 0.069))
            a = t0 * t0 * (3 - 2 * t0)
            dx = p.x - x
            dy = p.y - y
            g = min(1, 0.059 / max(0.00001, math.hypot(dx * 1.17, dy)))
            p.x += dx * (g - 1) * a
            p.y += dy * (g - 1) * a
            p.y -= 0.013 * a
        if name == "gardener" and p.z > kit.headHeight + 0.103:
            p.z = kit.headHeight + 0.103 + (p.z - kit.headHeight - 0.103) * 0.84
        t = max(0, min(1, (sz + 0.055 - p.z) / 0.084))
        if t == 0:
            continue
        u = 0.067 if name in ("cook", "nurse", "old_lady", "maid") else 0.078
        dist = math.hypot((p.x - x) * 1.18, p.y - y)
        k = t * max(0, 1 - u / max(0.00001, dist))
        p.x += (x - p.x) * k
        p.y += (y - p.y) * k
    body.data.update()
    head.data.update()


def headwear(name, kit):
    x, y, z = kit.x, kit.y, kit.headHeight
    ivory = material("ivory")
    if name == "hunter":
        felt_cap(x, y - 0.018, z + 0.111, material("mahogany"), material("trim"))
    if name == "gardener":
        straw = material("wheat")
        stripe = material("forest")
        # Felt winter trilby with a curving welt and velvet band.
        p = (x, y - 0.013, z + 0.114)
        lathe(
            p,
            [
                (-0.026, 0.178),
                (-0.019, 0.181),
                (0.006, 0.111),
                (0.026, 0.11),
                (0.082, 0.098),
                (0.094, 0.086),
                (0.089, 0.012),
                (0.087, 0.001),
            ],
            straw,
            60,
            1.189,
        )
        lathe(p, [(0.011, 0.112), (0.035, 0.111)], stripe, 60, 1.19)
        ring(p[0], p[1], p[2] - 0.022, 0.181, 0.215, 0.0034, stripe)
    if name == "cook":
        bonnet(x, y - 0.032, z + 0.070, material("porcelain"), ivory)
    if name == "nurse":
        fabric = material("porcelain")
        cap = lathe(
            (x, y - 0.032, z + 0.137),
            [
                (-0.05, 0.111),
                (0.014, 0.117),
                (0.046, 0.131),
                (0.05, 0.127),
                (0.049, 0.092),
                (0.047, 0.015),
                (0.048, 0.001),
            ],
            ivory,
            48,
            1.043,
        )
        for v in cap.data.vertices:
            v.co.z -= 0.134 * (v.co.y - y)
        ring(x, y - 0.032, z + 0.169, 0.126, 0.134, 0.0025, fabric, -0.018)
    if name == "maid":
        lathe(
            (x, y + 0.046, z + 0.069),
            [(-0.043, 0.064), (0, 0.109), (0.061, 0.088), (0.098, 0.049), (0.108, 0.001)],
            ivory,
            56,
            0.865,
        )
        for a in np.linspace(-1.3, 1.3, 32):
            bead(x + 0.106 * sin(a), y + 0.012, z + 0.142 * cos(a) + 0.024, 0.012, ivory, 1.0, 1.6, 1.5)
    if name == "old_lady":
        pearl = material("pearl")
        for k in (-1, 1):
            bead(x + k * 0.084, y + 0.014, z - 0.011, 0.009, pearl, 1, 1, 1.6)
    if name in ("merchant", "doctor", "old_lady"):
        from notions import spectacles

        if name == "merchant":
            spectacles(kit, depth=0.129, height=0.042, width=0.036, weight=0.00168)
        if name == "doctor":
            spectacles(
                kit, rim="trim", depth=0.13, height=0.034, width=0.036, weight=0.00185, roundness=0.948
            )
        if name == "old_lady":
            spectacles(kit, depth=0.101, height=0.034, width=0.034, weight=0.0012)
    if name == "nurse":
        ring(x, y - 0.032, z + 0.105, 0.113, 0.12, 0.004, material("ultramarine"), -0.015)
        bead(x, y - 0.153, z + 0.14, 0.015, material("ultramarine"), 1, 0.28, 1)
        bead(x, y - 0.157, z + 0.14, 0.008, material("brass"), 1, 0.25, 1)
    # Prefix all rigid ornaments so the hairstyle and jewellery are welded to the head mesh.
    for o in bpy.context.scene.objects:
        if o.type == "MESH" and o.name not in ("Tailoring", "Portrait") and not o.name.startswith("Hands"):
            o.name = "Head." + o.name
