"""Retarget open hands using adult Rocketbox hand and finger landmarks.

The right and left hands with posed props keep the body donor's grip. Refit
only the visible, relaxed hands and match the rolled cuff over the wrist.
"""

from dataclasses import dataclass
import bpy
import bmesh
from mathutils import Vector
from materials import CACHE
from accessories import lathe
from finish import material


@dataclass(frozen=True)
class Glove:
    sign: int
    x: float
    y: float
    z: float
    limit: float
    span: float
    tilt: float
    reach: float


# Sign denotes the target actor's side, +X is the anatomical left arm.
GLOVES = {
    "host": [Glove(1, 0.275, -0.064, 0.948, 0.218, 0.051, -0.08, 0.186)],
    "merchant": [Glove(1, 0.299, -0.088, 0.933, 0.221, 0.059, -0.052, 0.183)],
    "writer": [Glove(-1, -0.294, -0.022, 0.941, 0.222, 0.051, -0.052, 0.181)],
    "cook": [Glove(1, 0.324, 0.052, 0.912, 0.265, 0.055, 0.085, 0.172)],
    "nurse": [Glove(k, 0.268 * k, 0.015, 0.979, 0.24, 0.041, 0.105, 0.177) for k in (-1, 1)],
}


def cut_openings(name, body):
    for item in GLOVES.get(name, ()):
        bm = bmesh.new()
        bm.from_mesh(body.data)
        h = item.z
        side = item.sign
        bound = item.limit

        def on_arm(p):
            if name == "merchant":
                # At the thumb and upper thigh their X coordinates coincide.
                # The thumb lies in front, separated by several centimetres.
                return p.x > 0.248 or (p.x > 0.227 and p.y < -0.121 and p.x - p.y * 0.28 > 0.269)
            return p.x * side > bound and abs(p.y - item.y) < 0.116

        geo = [
            g
            for seq in (bm.verts, bm.edges, bm.faces)
            for g in seq
            if any(on_arm(v.co) for v in ([g] if isinstance(g, bmesh.types.BMVert) else g.verts))
        ]
        bmesh.ops.bisect_plane(bm, geom=geo, dist=0.000001, plane_co=(0, 0, h), plane_no=(0, 0, 1))
        discard = [v for v in bm.verts if on_arm(v.co) and h - 0.221 < v.co.z < h - 0.00001]
        bmesh.ops.delete(bm, geom=discard, context="VERTS")
        # Draw the final few millimetres of cut sleeve into its linen cuff.
        if name in ("merchant", "host"):
            for v in bm.verts:
                p = v.co
                if not on_arm(p) or not h - 0.0001 < p.z < h + 0.016:
                    continue
                dx = p.x - item.x
                dy = p.y - item.y
                r = (dx * dx + (dy / 1.11) ** 2) ** 0.5
                if r < item.span * 1.51:
                    t = min(1, max(0, (h + 0.016 - p.z) / 0.012))
                    adjust = max(0, 1 - item.span * 0.89 / max(0.0001, r)) * t
                    p.x -= dx * adjust
                    p.y -= dy * adjust
        bm.normal_update()
        bm.to_mesh(body.data)
        bm.free()
        body.data.update()

        linen = material("porcelain" if name == "cook" else "ivory")
        r = item.span
        p = (item.x, item.y, h)
        if name == "nurse":
            linen = material("ultramarine" if side < 0 else "brass")
        lathe(
            p,
            [
                (-0.015, r * 0.43),
                (-0.015, r * 0.86),
                (-0.012, r),
                (0.003, r * 0.97),
                (0.013, r * 0.97),
                (0.013, r * 0.34),
            ],
            linen,
            28,
            1.11,
            name="Hands.Gauntlet",
        )
        if name != "nurse":
            thread = material("brass")
            lathe(p, [(-0.013, r * 0.985), (-0.010, r * 0.997)], thread, 28, 1.113, name="Hands.Braid")


def donor(name, avatar, kit, paint):
    """Copy only outward hand surfaces from the licensed, unposed FBX."""
    if name not in GLOVES:
        return
    arm = next(o for o in bpy.context.selected_objects if o.type == "ARMATURE")

    def joint(tag):
        return arm.matrix_world @ arm.data.bones[tag].head_local

    hand_mat = bpy.data.materials.new("Hands")
    paint(hand_mat, next((CACHE / "rocket" / kit.avatar).glob("*_body_color.tga")), False)
    for item in GLOVES[name]:
        prefix = "Bip01 " + ("L" if item.sign > 0 else "R") + " "
        root = joint(prefix + "Hand")
        base = sum((joint(prefix + "Finger" + str(i)) for i in range(1, 5)), Vector()) * 0.25

        source = (base - root).normalized()
        end = Vector((item.sign * item.tilt, -0.111, -1.0)).normalized()
        align = source.rotation_difference(end)
        g = avatar.data.copy()
        mesh = bpy.data.objects.new("Hands", g)
        bpy.context.collection.objects.link(mesh)
        mesh.shape_key_clear()
        g.transform(avatar.matrix_world)
        bm = bmesh.new()
        bm.from_mesh(g)

        # Strip the sleeve even when the source mesh is a connected pressure suit.
        def accept(point):
            v = point - root
            return v.dot(source) > -0.028 and v.length < 0.265 and v.cross(source).length < 0.116

        bmesh.ops.delete(bm, geom=[v for v in bm.verts if not accept(v.co)], context="VERTS")
        reach = max((v.co - root).dot(source) for v in bm.verts)
        factor = item.reach / reach
        for v in bm.verts:
            local = align @ (v.co - root)
            scale = 1 - 0.125 * max(0.0, min(1.0, (-local.z - 0.075) / 0.11))
            local.y *= scale
            local.x -= item.sign * 0.012 * max(0.0, min(1.0, (-local.z - 0.092) / 0.082)) ** 2
            local.x *= 1.10
            local.z += 0.013 * max(0.0, min(1.0, (-local.z - 0.089) / 0.10)) ** 2
            p = local * factor
            # Seat any remaining donor sleeve around the wrist *inside* the cuff.
            squeeze = max(0, min(1, (p.z + 0.035) / 0.022))
            rad = max(0.00001, (p.x * p.x + (p.y / 1.12) ** 2) ** 0.5)
            smooth = 1.0 - squeeze * max(0, 1.0 - item.span * 0.525 / rad)
            p.x *= smooth
            p.y *= smooth
            v.co = Vector((item.x, item.y, item.z)) + p
        for face in bm.faces:
            face.material_index = 0
            face.smooth = True
        bm.normal_update()
        bm.to_mesh(g)
        bm.free()
        # FBX authoring colours are helper data; Livery is the only output channel.
        for attr in list(g.color_attributes):
            g.color_attributes.remove(attr)
        g.materials.clear()
        g.materials.append(hand_mat)
        for layer in list(g.uv_layers)[1:]:
            g.uv_layers.remove(layer)
        if g.uv_layers:
            g.uv_layers.active.name = "UVMap"
        g.update()
        modifier = mesh.modifiers.new("Glove contour", "SUBSURF")
        modifier.levels = 1
        bpy.context.view_layer.objects.active = mesh
        bpy.ops.object.modifier_apply(modifier=modifier.name)
