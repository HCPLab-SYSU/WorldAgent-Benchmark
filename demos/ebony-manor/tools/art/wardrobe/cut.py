"""Offline fittings for Nocturne's ten additional actors. +Z up and -Y forward in Blender."""

import sys
import math
from dataclasses import dataclass
import bpy
import bmesh
import numpy as np
from mathutils import Matrix
from materials import MINT, WORK


import portrait


@dataclass(frozen=True)
class Set:
    coat: str
    avatar: str
    height: float
    neck: float
    x: float
    y: float
    headHeight: float
    scale: float
    width: float = 1.0
    tilt: float = 0.0
    turn: float = 0.0


CAST = {
    "host": Set("man-in-gray-suit", "Male_Adult_14", 1.823, 1.613, 0, 0.024, 1.733, 1.091, 1.0, -3.5, -6.0),
    "gardener": Set(
        "gardener-character", "Male_Adult_20", 1.79, 1.564, 0, 0.008, 1.692, 1.09, 1.0, 0.34, 2.1
    ),
    "hunter": Set(
        "man-in-flat-cap", "Male_Adult_02", 1.835, 1.615, 0, 0.032, 1.743, 1.089, 1.094, 1.0, -1.5
    ),
    "maid": Set(
        "hotel-maid-character", "Female_Adult_04", 1.66, 1.60, -0.004, 0.088, 1.718, 1.068, 1.0, -0.5, 5.2
    ),
    "nurse": Set(
        "nurse-in-white-uniform",
        "Female_Adult_05",
        1.69,
        1.582,
        -0.002,
        0.017,
        1.71,
        1.033,
        1.0,
        0.6,
        -1.75,
    ),
    "old_lady": Set(
        "victorian-lady", "old-woman-head", 1.66, 1.525, -0.004, -0.043, 1.659, 0.179, 1.0, 2.3, 3.8
    ),
    "doctor": Set(
        "male-doctor-character", "Business_Male_05", 1.809, 1.615, 0, 0.036, 1.742, 1.091, 1.0, -0.63, -1.8
    ),
    "cook": Set(
        "female-chef-character",
        "Female_Adult_09",
        1.712,
        1.455,
        0.041,
        0.083,
        1.572,
        1.04,
        0.995,
        0.45,
        -1.3,
    ),
    "writer": Set(
        "professor-character", "Male_Adult_05", 1.79, 1.6, 0, 0.03, 1.73, 1.084, 0.958, -0.6, 3.5
    ),
    "merchant": Set(
        "man-in-business-suit", "Business_Male_04", 1.75, 1.62, 0.002, 0.018, 1.751, 1.12, 1.177, 1.5, -2.5
    ),
}
OUT = WORK.parent
OUT.mkdir(exist_ok=True, parents=True)


def compress(mat, path, alpha):
    mat.use_nodes = True
    mat.use_backface_culling = not alpha
    tree = mat.node_tree
    node = next(x for x in tree.nodes if x.type == "BSDF_PRINCIPLED")
    for link in list(tree.links):
        if link.to_node == node:
            tree.links.remove(link)
    node.inputs["Metallic"].default_value = 0.0
    node.inputs["Roughness"].default_value = 0.65 if not alpha else 0.83
    tex = tree.nodes.new("ShaderNodeTexImage")
    file = WORK / (path.stem + (".png" if alpha else ".jpg"))
    if not file.exists():
        img = bpy.data.images.load(str(path))
        dim = 768 if alpha else 1024
        scale = dim / max(img.size)
        img.scale(*[round(x * scale) for x in img.size])
        img.file_format = "PNG" if alpha else "JPEG"
        img.filepath_raw = str(file)
        img.save()
    tex.image = bpy.data.images.load(str(file))
    tree.links.new(tex.outputs["Color"], node.inputs["Base Color"])
    if alpha:
        tree.links.new(tex.outputs["Alpha"], node.inputs["Alpha"])
        mat.surface_render_method = "DITHERED"


def expression(kit):
    # Small adjustments follow the FBX facial key names. Expressions remain restrained.
    values = {
        "writer": {1: 0.18, 2: 0.09, 4: 0.19, 5: 0.13, 27: 0.21, 19: 0.12, 20: 0.12},
        "merchant": {1: 0.25, 2: 0.15, 6: 0.20, 19: 0.21, 20: 0.21, 27: 0.35, 36: 0.18, 37: 0.18},
        "host": {9: 1.0, 10: 1.0, 11: 0.31, 12: 0.31, 25: 0.11, 27: 0.09},
        "cook": {6: 0.43, 44: 0.17, 45: 0.19, 8: 0.145, 27: 0.11},
        "maid": {3: 0.105, 11: 0.15, 12: 0.15, 4: 0.175, 27: 0.135, 45: 0.11},
        "doctor": {1: 0.23, 2: 0.22, 11: 0.20, 12: 0.21, 19: 0.18, 20: 0.18, 27: 0.15},
        "nurse": {3: 0.16, 14: 0.08, 15: 0.08, 27: 0.30, 44: 0.13, 45: 0.11},
        "gardener": {7: 0.15, 8: 0.21, 11: 0.1, 12: 0.1, 27: 0.36},
        "hunter": {1: 0.18, 2: 0.21, 27: 0.25, 19: 0.16, 20: 0.18},
    }
    name = next((k for k, v in CAST.items() if v is kit), None)
    return values.get(name, {})


original_detach = portrait.detach


def posed(kit):
    def detach(item):
        from hands import donor

        role = next((k for k, v in CAST.items() if v is kit), None)
        donor(role, item, kit, compress)
        if item.data.shape_keys:
            values = expression(kit)
            for key in item.data.shape_keys.key_blocks:
                if key.name.startswith("AK_"):
                    key.value = values.get(int(key.name.split("_")[1]), 0.0)
            chosen = item.shape_key_add(name="Fitted expression", from_mix=True)
            coordinates = np.empty(len(chosen.data) * 3, dtype="f")
            chosen.data.foreach_get("co", coordinates)
            item.shape_key_clear()
            item.data.vertices.foreach_set("co", coordinates)
        return original_detach(item)

    return detach


def mint_head(kit):
    bpy.ops.import_scene.gltf(filepath=str(MINT / (kit.avatar + ".glb")))
    face = original_detach(next(o for o in bpy.context.selected_objects if o.type == "MESH"))
    face.name = "Portrait"
    bottom = min(v.co.z for v in face.data.vertices)
    face.data.transform(
        Matrix.Translation((kit.x, kit.y, kit.headHeight))
        @ Matrix.Rotation(math.radians(kit.turn), 4, "Z")
        @ Matrix.Rotation(math.radians(kit.tilt), 4, "X")
        @ Matrix.Scale(kit.scale, 4)
        @ Matrix.Translation((0, 0, -bottom - 0.959))
    )
    portrait.bisect(face, kit.neck - 0.034, False)
    compress_costume(face)
    for poly in face.data.polygons:
        poly.use_smooth = True
    return face


def source(kit):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.context.scene.render.image_settings.quality = 94
    bpy.ops.import_scene.gltf(filepath=str(MINT / (kit.coat + ".glb")))
    body = original_detach(next(o for o in bpy.context.selected_objects if o.type == "MESH"))
    body.name = "Tailoring"
    body.data.transform(Matrix.Translation((0, 0, -min(v.co.z for v in body.data.vertices))))
    if kit.coat == "female-chef-character":
        # Keep the raised ladle, which is a disconnected component at this level.
        bm = bmesh.new()
        bm.from_mesh(body.data)
        kill = [v for v in bm.verts if v.co.z > kit.neck and v.co.x > -0.16]
        bmesh.ops.delete(bm, geom=kill, context="VERTS")
        bm.normal_update()
        bm.to_mesh(body.data)
        bm.free()
        body.data.update()
    else:
        portrait.bisect(body, kit.neck)
    if kit.avatar == "old-woman-head":
        face = mint_head(kit)
    else:
        face = portrait.head_mesh(kit, posed(kit), compress)
    bpy.ops.object.select_all(action="DESELECT")
    return body, face


def compress_costume(body):
    for mat in body.data.materials:
        if not mat.use_nodes:
            continue
        for n in mat.node_tree.nodes:
            if n.type == "TEX_IMAGE":
                if max(n.image.size) > 1024:
                    ratio = 1024 / max(n.image.size)
                    n.image.scale(*[round(x * ratio) for x in n.image.size])
                    n.image.pack()


def merge(objects, target):
    if not objects:
        return
    bpy.ops.object.select_all(action="DESELECT")
    for piece in [target, *objects]:
        piece.select_set(True)
    bpy.context.view_layer.objects.active = target
    bpy.ops.object.join()


def prepare(name):
    kit = CAST[name]
    body, face = source(kit)
    compress_costume(body)
    from seams import fit

    fit(name, kit, face, body)
    from hands import cut_openings

    cut_openings(name, body)
    if name == "merchant":
        from sleeve import free_arm

        free_arm(body)
    extras = [o for o in bpy.context.scene.objects if o.type == "MESH" and o not in (body, face)]
    upper = [o for o in extras if o.name.startswith("Head")]
    lower = [o for o in extras if o not in upper]
    merge(upper, face)
    merge(lower, body)
    from tint import dye

    dye(body, name)
    # Place the support point between the ankles rather than the protruding shoe tips.
    feet = [tuple(v.co) for v in body.data.vertices if v.co.z < 0.143 and v.co.z > 0.074]
    arr = np.array(feet)
    x = (np.percentile(arr[:, 0], 4) + np.percentile(arr[:, 0], 96)) * 0.5
    y = (np.percentile(arr[:, 1], 12) + np.percentile(arr[:, 1], 88)) * 0.5
    if name == "old_lady":
        x, y = -0.004, -0.065
    scale = kit.height / max(v.co.z for v in face.data.vertices)
    adjust = Matrix.Scale(scale, 4) @ Matrix.Translation((-x, -y, 0))
    bpy.ops.object.select_all(action="DESELECT")
    for mesh in (body, face):
        mesh.data.transform(adjust)
        mesh.select_set(True)
    bpy.context.view_layer.objects.active = body
    temp = WORK / (name + ".glb")
    bpy.ops.export_scene.gltf(
        filepath=str(temp),
        export_format="GLB",
        use_selection=True,
        export_animations=False,
        export_skins=False,
        export_yup=True,
        export_vertex_color="ACTIVE",
        export_image_format="AUTO",
        export_extras=False,
    )
    print("READY", name, temp.stat().st_size, scale, x, y, flush=True)
    temp.replace(OUT / (name + ".glb"))


if __name__ == "__main__":
    from sources import verify

    roles = sys.argv[1:] or list(CAST)
    if any(role not in CAST for role in roles):
        raise SystemExit("Use roles from " + ", ".join(CAST))
    verify(roles)
    for name in roles:
        prepare(name)
