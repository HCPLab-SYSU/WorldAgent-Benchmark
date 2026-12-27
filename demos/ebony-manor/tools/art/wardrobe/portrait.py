"""Metric head fitting for adult Rocketbox avatars."""

import bpy
import bmesh
import math
from mathutils import Matrix, Vector
from materials import CACHE as TMP


def detach(o):
    m = o.matrix_world.copy()
    o.parent = None
    o.modifiers.clear()
    o.shape_key_clear()
    o.matrix_world = Matrix.Identity(4)
    o.data.transform(m)
    o.vertex_groups.clear()
    o.animation_data_clear()
    return o


def bisect(o, z, cap=True):
    bm = bmesh.new()
    bm.from_mesh(o.data)
    r = bmesh.ops.bisect_plane(
        bm,
        geom=bm.verts[:] + bm.edges[:] + bm.faces[:],
        dist=0.000002,
        plane_co=(0, 0, z),
        plane_no=(0, 0, 1),
        clear_outer=cap,
        clear_inner=not cap,
    )
    if cap:
        edges = [
            g for g in r["geom_cut"] if isinstance(g, bmesh.types.BMEdge) and g.is_valid and g.is_boundary
        ]
        if edges:
            bmesh.ops.holes_fill(bm, edges=edges, sides=0)
    bm.normal_update()
    bm.to_mesh(o.data)
    bm.free()
    o.data.update()


def head_mesh(kit, detach, painted):
    avatar, coat, yaw, tilt, scale = kit.avatar, kit.coat, kit.turn, kit.tilt, 1.0
    path = TMP / "rocket" / avatar
    bpy.ops.import_scene.fbx(filepath=str(next(path.glob("*.fbx"))), use_image_search=False)
    orig = next(o for o in bpy.context.selected_objects if o.type == "MESH")
    head = detach(orig)
    head.name = "Portrait"
    for m in head.data.materials:
        if m.name.endswith("_head"):
            painted(m, next(path.glob("*_head_color.tga")), False)
        if m.name.endswith("_opacity"):
            painted(m, next(path.glob("*_opacity_color.tga")), True)
    bm = bmesh.new()
    bm.from_mesh(head.data)
    bmesh.ops.delete(
        bm,
        geom=[p for p in bm.faces if head.data.materials[p.material_index].name.endswith("_body")],
        context="FACES",
    )
    bm.normal_update()
    bm.to_mesh(head.data)
    bm.free()
    cut, x, tip, h, ss = kit.neck, kit.x, kit.y - 0.138 * kit.scale, kit.headHeight, kit.scale
    nose = min(
        [v.co for v in head.data.vertices if v.co.z > 1.50 and abs(v.co.x) < 0.019], key=lambda v: v.y
    ).copy()
    print("nose", coat, avatar, nose)
    angle = Matrix.Rotation(math.radians(yaw), 4, "Z") @ Matrix.Rotation(math.radians(tilt), 4, "X")
    pivot = Vector((0, nose.y + 0.112, nose.z - 0.071))
    dest = Vector((x, tip, h)) + (pivot - nose) * ss * scale
    head.data.transform(
        Matrix.Translation(dest) @ angle @ Matrix.Scale(ss * scale, 4) @ Matrix.Translation(-pivot)
    )
    # Trim the bottom ring just beneath the existing collar.
    bisect(head, cut - 0.043, False)
    for vert in head.data.vertices:
        p = vert.co
        a = max(0, min(1, (cut + 0.03 - p.z) / 0.068))
        p.x += (x - p.x) * 0.18 * a
        p.y += (tip + 0.124 - p.y) * 0.16 * a
    for poly in head.data.polygons:
        poly.use_smooth = True
    # Smooth the cheek and nose silhouettes without losing the original UV islands.
    sub = head.modifiers.new("Fine contour", "SUBSURF")
    sub.levels = 1
    bpy.context.view_layer.objects.active = head
    bpy.ops.object.modifier_apply(modifier=sub.name)
    return head
