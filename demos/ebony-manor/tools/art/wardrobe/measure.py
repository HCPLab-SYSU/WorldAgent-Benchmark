"""Inspect a potential CC0 coat in Blender world metres (+Z vertical, -Y forward)."""

import bpy
import numpy as np
import sys
from materials import MINT


def inspect(name):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=str(MINT / (name + ".glb")))
    ob = next(o for o in bpy.context.selected_objects if o.type == "MESH")
    v = np.array([tuple(ob.matrix_world @ p.co) for p in ob.data.vertices])
    v[:, 2] -= v[:, 2].min()
    print(
        ">>", name, "bottom", v[v[:, 2] < 0.1].mean(0).round(3), "head", v[v[:, 2] > 1.6].mean(0).round(3)
    )
    for z in [
        0.0,
        0.12,
        0.32,
        0.48,
        0.8,
        0.89,
        1.02,
        1.18,
        1.34,
        1.44,
        1.5,
        1.53,
        1.56,
        1.59,
        1.62,
        1.65,
        1.68,
        1.71,
        1.74,
        1.79,
        1.85,
    ]:
        near = v[abs(v[:, 2] - z) < 0.021]
        if not len(near):
            continue
        torso = near[abs(near[:, 0]) < 0.17] if z > 0.55 else near
        if not len(torso):
            torso = near
        print(
            "%4.2f" % z,
            "span",
            *near.min(0)[:2].round(3),
            *near.max(0)[:2].round(3),
            "body",
            *torso.min(0)[:2].round(3),
            *torso.max(0)[:2].round(3),
            "center",
            *torso.mean(0)[:2].round(3),
        )


if __name__ == "__main__":
    for name in sys.argv[1:]:
        inspect(name)
