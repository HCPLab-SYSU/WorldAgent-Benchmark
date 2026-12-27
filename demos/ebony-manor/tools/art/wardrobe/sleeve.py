"""Cut the cast-in-place left sleeve of the navy suit away from the leg for free motion."""

import bmesh
from mathutils import Vector


def ease(x):
    x = max(0.0, min(1.0, x))
    return x * x * (3 - 2 * x)


def seam(h):
    return 0.237 + 0.016 * ease((1.019 - h) / 0.082) + 0.021 * ease((h - 1.265) / 0.07)


def free_arm(body):
    """Work in a gently curved seam coordinate. UV corners remain on source faces."""
    bm = bmesh.new()
    bm.from_mesh(body.data)
    bmesh.ops.remove_doubles(
        bm, verts=[v for v in bm.verts if 0.184 < v.co.x and 0.84 < v.co.z < 1.41], dist=0.000006
    )
    for v in bm.verts:
        v.co.x -= seam(v.co.z)

    def near(v):
        return abs(v.co.x) < 0.10 and 0.875 < v.co.z < 1.38

    cuts = bmesh.ops.bisect_plane(
        bm,
        geom=[v for v in bm.verts if near(v)]
        + [e for e in bm.edges if any(near(v) for v in e.verts)]
        + [f for f in bm.faces if any(near(v) for v in f.verts)],
        plane_co=(0, 0, 0),
        plane_no=(1, 0, 0),
        dist=0.000002,
    )
    candidates = [e for e in cuts["geom_cut"] if isinstance(e, bmesh.types.BMEdge) and e.is_valid]
    bmesh.ops.split_edges(bm, edges=candidates)
    edge_sets = {-1: [], 1: []}
    for e in bm.edges:
        if e.is_boundary and all(abs(v.co.x) < 0.000005 and 0.875 < v.co.z < 1.38 for v in e.verts):
            direction = e.link_faces[0].calc_center_median().x
            edge_sets[1 if direction > 0 else -1].append(e)
    uv = bm.loops.layers.uv.active
    sample = min(
        (loop for f in bm.faces for loop in f.loops),
        key=lambda loop: (loop.vert.co - Vector((0.109, -0.055, 1.18))).length,
    )[uv].uv.copy()
    for side, edges in edge_sets.items():
        branch = {v for e in edges for v in e.verts}
        edge_set = set(edges)
        tips = [v for v in branch if len([e for e in v.link_edges if e in edge_set]) == 1]
        by_height = sorted(tips, key=lambda v: v.co.z)
        if len(by_height) != 4:
            raise ValueError("Could not close severed fabric")
        for left, right in (by_height[:2], by_height[2:]):
            e = bm.edges.get((left, right))
            if e is None:
                e = bm.edges.new((left, right))
            edges.append(e)
        result = bmesh.ops.triangle_fill(bm, edges=edges, use_beauty=True, normal=Vector((-side, 0, 0)))
        cap = [f for f in result["geom"] if isinstance(f, bmesh.types.BMFace)]
        if len(cap) != len(branch) - 2:
            raise ValueError("Incomplete sleeve seam")
        for f in cap:
            f.material_index = 0
            f.smooth = True
            for loop in f.loops:
                loop[uv].uv = sample + Vector((loop.vert.co.y * 0.015, (loop.vert.co.z - 1.18) * 0.015))
        for v in branch:
            v.co.x += side * 0.0072 * ease((1.335 - v.co.z) / 0.121)
    for v in bm.verts:
        v.co.x += seam(v.co.z)
    bm.normal_update()
    bm.to_mesh(body.data)
    bm.free()
    body.data.update()
