"""Offline fitting photography using Blender's CPU Cycles renderer.

Usage: python studio.py --view turn --name coats writer host merchant
Use the same bpy-enabled Python as cut.py. Images go outside the working tree.
"""

import argparse
from pathlib import Path
from math import radians, tan
import bpy
from mathutils import Vector
from materials import WORK


def orient(obj, xyz):
    axis = Vector(xyz) - obj.location
    obj.rotation_euler = axis.to_track_quat("-Z", "Y").to_euler()


def softbox(p, target, size, energy, colour):
    data = bpy.data.lights.new("Softbox", "AREA")
    data.shape = "DISK"
    data.size = size
    data.color = colour
    data.energy = energy
    box = bpy.data.objects.new("Softbox", data)
    bpy.context.collection.objects.link(box)
    box.location = p
    orient(box, target)


def fittings(names, output, view, height, samples, folder):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    scale, yaw, elev, focus, spacing = {
        "turn": (2.1, 26, 10, 0.94, 0.95),
        "front": (2.07, 0, 2, 0.934, 0.95),
        "side": (2.19, 80, 6, 0.94, 1.0),
        "back": (2.19, 163, 8, 0.94, 1.0),
        "face": (0.66, 23, 4, 1.57, 0.45),
        "collar": (0.82, -45, 6, 1.50, 0.66),
        "iso": (2.5, 33, 29, 0.94, 1.18),
        "hands": (0.72, 11, 6, 1.045, 0.83),
    }[view]
    for idx, name in enumerate(names):
        bpy.ops.object.select_all(action="DESELECT")
        bpy.ops.import_scene.gltf(filepath=str(Path(folder) / f"{name}.glb"))
        group = bpy.data.objects.new("Actor", None)
        bpy.context.collection.objects.link(group)
        meshes = [m for m in bpy.context.selected_objects if m.type == "MESH"]
        for obj in meshes:
            mat = obj.matrix_world.copy()
            obj.parent = group
            obj.matrix_world = mat
        # Keep near framing comparable across different actual heights.
        if view in ("face", "collar"):
            top = max((o.matrix_world @ v.co).z for o in meshes for v in o.data.vertices)
            group.location.z = 1.817 - top
        group.location.x = (idx - (len(names) - 1) / 2) * spacing
        group.rotation_euler.z = radians(yaw)
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.device = "CPU"
    scene.cycles.samples = samples
    scene.cycles.max_bounces = 3
    scene.cycles.transparent_max_bounces = 10
    scene.cycles.use_denoising = True
    scene.render.threads_mode = "FIXED"
    scene.render.threads = 5
    scene.view_settings.view_transform = "AgX"
    scene.view_settings.look = "AgX - Medium High Contrast"
    scene.render.resolution_percentage = 100
    scene.render.resolution_x = round(height * max(1.1, len(names) * spacing / scale))
    scene.render.resolution_y = height
    camera = bpy.data.cameras.new("Contact print")
    camera.type = "ORTHO"
    camera.ortho_scale = scale * scene.render.resolution_x / height
    co = bpy.data.objects.new("Contact print", camera)
    bpy.context.collection.objects.link(co)
    scene.camera = co
    co.location = (0, -6, focus + 6 * tan(radians(elev)))
    orient(co, (0, 0, focus))
    scene.world = bpy.data.worlds.new("Gallery")
    scene.world.color = (0.17, 0.195, 0.253)
    softbox((-2, -4, 4), (0, 0, 1.3), 3, 290, (1, 0.84, 0.68))
    softbox((3, -3, 2.6), (0, 0, 1.4), 3.4, 200, (0.70, 0.84, 1))
    softbox((1.2, 2.7, 4.3), (0, 0, 1.4), 3.5, 580, (1, 0.78, 0.51))
    bpy.ops.mesh.primitive_plane_add(size=120, location=(0, 0, -0.004))
    floor = bpy.context.object
    matte = bpy.data.materials.new("Slate")
    matte.diffuse_color = (0.067, 0.069, 0.086, 1)
    floor.data.materials.append(matte)
    scene.render.filepath = str(WORK.parent / f"{output}-{view}.png")
    scene.render.image_settings.file_format = "PNG"
    bpy.ops.render.render(write_still=True)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--view", default="turn", help="One or more comma-separated camera presets")
    p.add_argument("--name", default="tryout")
    p.add_argument("--height", type=int, default=720)
    p.add_argument("--samples", type=int, default=5)
    p.add_argument("--input", type=Path, default=WORK.parent)
    p.add_argument("roles", nargs="+")
    args = p.parse_args()
    for view in args.view.split(","):
        fittings(args.roles, args.name, view, args.height, args.samples, args.input)
