"""Shared metric mouldings, turned buttons and metallic piping."""

import math
import bpy
import numpy as np
from math import sin, cos, pi
from mathutils import Vector


def color(string):
    return tuple(((int(string[k : k + 2], 16) / 255 + 0.055) / 1.055) ** 2.4 for k in (0, 2, 4)) + (1.0,)


def surface(name, c, rough=0.55, metal=0.0):
    if name in bpy.data.materials:
        return bpy.data.materials[name]
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    p = m.node_tree.nodes.get("Principled BSDF")
    p.inputs["Base Color"].default_value = color(c)
    p.inputs["Roughness"].default_value = rough
    p.inputs["Metallic"].default_value = metal
    return m


def obj(name, v, f, m):
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(v, [], f)
    mesh.update()
    for p in mesh.polygons:
        p.use_smooth = True
    ob = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(ob)
    mesh.materials.append(m)
    return ob


def lathe(p, rows, m, res=40, ellipse=1, name="turned"):
    verts = []
    faces = []
    for k, (h, r) in enumerate(rows):
        for i in range(res):
            a = 2 * pi * i / res
            verts.append((p[0] + cos(a) * r, p[1] + sin(a) * r * ellipse, p[2] + h))
            j = i + res * k
            if k:
                faces.append((j - res, j - res - i + (i + 1) % res, j - i + (i + 1) % res, j))
    return obj(name, verts, faces, m)


def gem(p, r, m, elongate=1.0):
    return lathe(p, [(r * sin(a) * elongate, r * cos(a)) for a in np.linspace(-pi / 2, pi / 2, 12)], m, 16)


def thread(pts, rad, m):
    pts = list(map(Vector, pts))
    w = Vector((0.0, 0.0, 1.0))
    verts = []
    faces = []
    for i, p in enumerate(pts):
        d = (pts[min(len(pts) - 1, i + 1)] - pts[max(0, i - 1)]).normalized()
        u = d.orthogonal().normalized() if i == 0 else d.cross(w).normalized()
        w = u.cross(d).normalized()
        for k in range(8):
            a = math.tau * k / 8
            verts.append(tuple(p + rad * (u * cos(a) + w * sin(a))))
            j = i * 8 + k
            q = i * 8 + (k + 1) % 8
            if i:
                faces.append((j - 8, j, q, q - 8))
    return obj("Fillet", verts, faces, m)
