"""Transfer original Rocketbox visemes and eye movements to the fitted heads.

Run with bpy 4.5's Python from this project. Reads the original, licensed FBX,
repeats the portrait's trimming and subdivision with the same fixed pivot, then
matches each subdivided point to its split GLB counterparts. This is a 3D
morph-target bake. No portrait image, texture or source character gets rewritten.
"""

from __future__ import annotations

import argparse
import gzip
import json
import math
import os
import struct
import sys
from base64 import b64encode
from pathlib import Path

# The pip bpy build dynamically exposes bmesh and mathutils at initialization.
import bpy  # isort: skip
import bmesh
import numpy as np
from mathutils import Matrix, Vector
from mathutils.kdtree import KDTree

ROOT = Path(__file__).resolve().parents[2]
ROLES = {
    "detective": ("Business_Male_01", 8, 2, (1.632, 0, -0.151, 1.753, 1.066)),
    "pianist": ("Female_Adult_07", -5, 2, (1.618, -0.003, -0.141, 1.722, 1.07)),
    "butler": ("Male_Adult_03", 12, 5, (1.612, 0.132, 0.043, 1.751, 1.069)),
}
STATIC = {
    "m005": {
        1: 0.38,
        2: 0.26,
        4: 0.26,
        8: 0.25,
        7: 0.2,
        11: 0.155,
        12: 0.155,
        15: 0.19,
        14: 0.19,
        19: 0.25,
        20: 0.28,
        44: 0.105,
        45: 0.065,
    },
    "f007": {
        3: 0.18,
        5: 0.30,
        4: 0.12,
        7: 0.07,
        14: 0.28,
        15: 0.28,
        17: 0.15,
        18: 0.15,
        25: 0.07,
        19: 0.15,
        20: 0.12,
        44: 0.064,
    },
    "m004": {1: 0.18, 2: 0.16, 11: 0.22, 12: 0.2, 19: 0.21, 20: 0.23, 44: 0.17, 45: 0.19},
}


def fit_neutral(obj, values):
    """Repeat the expression sculpt and metric conversion before transferring the deltas."""
    m = obj.matrix_world.copy()
    obj.parent = None
    obj.modifiers.clear()
    for k in obj.data.shape_keys.key_blocks:
        if k.name.startswith("AK_"):
            k.value = values.get(int(k.name.split("_")[1]), 0.0)
    selected = obj.shape_key_add(name="Fitted", from_mix=True)
    xyz = np.empty((len(selected.data), 3), np.float32)
    selected.data.foreach_get("co", xyz.ravel())
    obj.shape_key_clear()
    obj.data.vertices.foreach_set("co", xyz.ravel())
    obj.matrix_world = Matrix.Identity(4)
    obj.data.transform(m)
    obj.vertex_groups.clear()
    obj.animation_data_clear()
    return obj


# Unit shapes. Public weights normally stay well below one except for a full
# eyelid closure. Inner and outer brow channels remain asymmetric.
SOURCES = {
    "blink": {"AU_45_Blink": 1.0},
    "gazeX": {15: 0.5, 14: 0.5, 13: -0.5, 16: -0.5},
    "gazeY": {17: 0.5, 18: 0.5, 11: -0.5, 12: -0.5},
    "arch": {3: 0.68, 4: 0.9, 5: 0.27, 21: 0.38, 22: 0.16, 1: -0.18},
    "concern": {1: 0.6, 2: 0.56, 3: 0.91, 30: 0.63, 31: 0.84, 19: 0.35, 20: 0.38},
    "warm": {44: 0.88, 45: 0.79, 7: 0.56, 8: 0.52, 28: 0.3, 29: 0.33, 19: 0.43, 20: 0.38},
    "press": {"AA_VI_01_PP": 1},
    "open": {"AA_VI_10_aa": 1},
    "wide": {"AA_VI_11_E": 1},
    "round": {"AA_VI_13_O": 1},
    "soft": {"AA_VI_06_CH": 1},
}


def gltfmesh(role):
    raw = (Path(os.getenv("EBONY_MODELS", ROOT / "game/art/people")) / f"{role}.glb").read_bytes()
    n = struct.unpack("<I", raw[12:16])[0]
    obj = json.loads(raw[20 : 20 + n])
    binpos = 28 + n

    def array(index, width=3):
        a = obj["accessors"][index]
        assert a["componentType"] == 5126
        b = obj["bufferViews"][a["bufferView"]]
        offset = binpos + a.get("byteOffset", 0) + b.get("byteOffset", 0)
        return np.ndarray(
            (a["count"], width),
            "<f4",
            buffer=raw,
            offset=offset,
            strides=(b.get("byteStride", 4 * width), 4),
        )

    for m in obj["meshes"]:
        for prim in m["primitives"]:
            mat = obj["materials"][prim["material"]]["name"]
            if mat.endswith(("_head", "_opacity")):
                a = prim["attributes"]
                yield mat, array(a["POSITION"]), array(a["TEXCOORD_0"], 2)


def chosen(head, channels):
    keys = head.data.shape_keys.key_blocks
    trans = np.asarray(head.matrix_world)[:3, :3].copy()

    def arr(k):
        a = np.empty((len(head.data.vertices), 3), np.float32)
        k.data.foreach_get("co", a.ravel())
        return a

    basis = arr(keys[0])
    bank = {}
    for key in keys:
        name = key.name
        if name.startswith("AK_"):
            name = int(name.split("_")[1])
        bank[name] = (arr(key) - basis) @ trans.T
    return {
        k: sum(bank[shape] * weight for shape, weight in controls.items())
        for k, controls in channels.items()
    }


def process(reference, pivot, offset, config, extra=None):
    cut, x, tip, h, _ = config
    face = reference.copy()
    face.data = reference.data.copy()
    bpy.context.collection.objects.link(face)
    if offset is not None:
        v = np.empty((len(face.data.vertices), 3), np.float32)
        face.data.vertices.foreach_get("co", v.ravel())
        face.data.vertices.foreach_set("co", (v + offset).astype(np.float32).ravel())
    bm = bmesh.new()
    bm.from_mesh(face.data)
    bmesh.ops.delete(
        bm,
        geom=[p for p in bm.faces if face.data.materials[p.material_index].name.endswith("_body")],
        context="FACES",
    )
    bm.normal_update()
    bm.to_mesh(face.data)
    bm.free()
    face.data.transform(pivot)
    bm = bmesh.new()
    bm.from_mesh(face.data)
    bmesh.ops.bisect_plane(
        bm,
        geom=bm.verts[:] + bm.edges[:] + bm.faces[:],
        dist=0.000002,
        plane_co=(0, 0, cut - 0.043),
        plane_no=(0, 0, 1),
        clear_outer=False,
        clear_inner=True,
    )
    bm.normal_update()
    bm.to_mesh(face.data)
    bm.free()
    face.data.update()
    for vert in face.data.vertices:
        p = vert.co
        a = max(0, min(1, (cut + 0.03 - p.z) / 0.068))
        p.x += (x - p.x) * 0.18 * a
        p.y += (tip + 0.124 - p.y) * 0.16 * a
    for poly in face.data.polygons:
        poly.use_smooth = True
    sub = face.modifiers.new("Contour", "SUBSURF")
    sub.levels = 1
    bpy.context.view_layer.objects.active = face
    bpy.ops.object.modifier_apply(modifier=sub.name)
    if reference.name.startswith("m004"):
        for vert in face.data.vertices:
            x, y, z = vert.co
            if z < 1.682:
                u = max(0, min(1, (1.677 - z) / 0.075))
                vert.co.y += (0.159 - y) * u * 0.39
                vert.co.x += (0.132 - x) * u * 0.19
    if extra:
        from finish import trim

        role, kit = extra
        # Reuse the original wardrobe's headwear fit. It only needs an empty
        # body mesh to visit, no duplicate costume textures or FBX export.
        empty = bpy.data.objects.new("Pattern", bpy.data.meshes.new("No costume"))
        trim(role, kit, empty, face)
        bpy.data.objects.remove(empty, do_unlink=True)
    face.data.update()
    pos = np.array([(v.co.x, v.co.z, -v.co.y) for v in face.data.vertices])
    norm = np.array([(v.normal.x, v.normal.z, -v.normal.y) for v in face.data.vertices])
    bpy.data.objects.remove(face, do_unlink=True)
    return pos, norm


def join(glb, points):
    tree = KDTree(len(points))
    for i, p in enumerate(points):
        tree.insert(p, i)
    tree.balance()
    hits = [tree.find(v) for v in glb]
    return np.array([i for _, i, _ in hits]), np.array([d for *_, d in hits])


def signature(uv):
    result = 0x811C9DC5
    for a in uv.ravel():
        result = (0x1000193 * (result ^ int(float(a) * 65535 + 0.5))) & 0xFFFFFFFF
    return result


def pack(delta, dnormal):
    active = np.flatnonzero((abs(delta).max(1) > 0.000016) | (abs(dnormal).max(1) > 0.01))
    blob = bytearray()
    if not len(active):
        return None
    amplitude = float(abs(delta).max() / 127)
    normal = float(abs(dnormal).max() / 127)
    pos = np.round(delta[active] / max(1e-12, amplitude)).astype(np.int8)
    norm = np.round(dnormal[active] / max(1e-12, normal)).astype(np.int8)
    for i, p, n in zip(active, pos, norm):
        blob.extend(struct.pack("<H6b", i, *p, *n))
    return [float("%.8g" % amplitude), float("%.8g" % normal), b64encode(blob).decode("ascii")]


def generate(source_dir, role):
    extra = None
    if role in ROLES:
        avatar, yaw, tilt, config = ROLES[role]
        channels = SOURCES
    else:
        from cut import CAST, expression

        kit = CAST[role]
        avatar, yaw, tilt = kit.avatar, kit.turn, kit.tilt
        config = kit.neck, kit.x, kit.y - 0.138 * kit.scale, kit.headHeight, kit.scale
        channels = {k: SOURCES[k] for k in ("blink", "gazeX", "gazeY")}
        extra = (role, kit)
    bpy.ops.wm.read_factory_settings(use_empty=True)
    file = next((source_dir / avatar).glob("*.fbx"))
    bpy.ops.import_scene.fbx(filepath=str(file), use_image_search=False)
    obj = next(o for o in bpy.context.selected_objects if o.type == "MESH")
    bank = chosen(obj, channels)
    ref = fit_neutral(obj, expression(kit) if extra else STATIC[obj.name[:4]])
    _, x, tip, h, ss = config
    nose = min(
        [v.co for v in ref.data.vertices if v.co.z > 1.50 and abs(v.co.x) < 0.019], key=lambda v: v.y
    ).copy()
    angle = Matrix.Rotation(math.radians(yaw), 4, "Z") @ Matrix.Rotation(math.radians(tilt), 4, "X")
    center = Vector((0, nose.y + 0.112, nose.z - 0.071))
    dest = Vector((x, tip, h)) + (center - nose) * ss
    transform = Matrix.Translation(dest) @ angle @ Matrix.Scale(ss, 4) @ Matrix.Translation(-center)
    points, norm = process(ref, transform, None, config, extra)
    poses = {}
    for name, offs in bank.items():
        p, n = process(ref, transform, offs, config, extra)
        if p.shape != points.shape:
            raise RuntimeError("Topology changed on " + role + " " + name)
        poses[name] = (p - points, n - norm)
    result = {}
    surfaces = list(gltfmesh(role))
    scale = 1.0
    if extra:
        # Wardrobe rebases feet and normalizes overall height after fitting hats.
        # Recover its isotropic scale and ground offset from the two extents.
        exported = np.concatenate([a[1] for a in surfaces])
        scale = exported[:, 1].max() / points[:, 1].max()
        points *= scale
        for axis in (0, 2):
            points[:, axis] += exported[:, axis].min() - points[:, axis].min()
    for label, source, uv in surfaces:
        indices, error = join(source, points)
        print(
            "report",
            role,
            label,
            len(indices),
            "max fit error (mm)",
            round(error.max() * 1000, 6),
            "unmatched",
            int((error > 0.0001).sum()),
        )
        morphs = {}
        for name, (delta, normal) in poses.items():
            off = delta[indices] * scale
            dn = normal[indices]
            if abs(off).max() > 0.030:
                raise RuntimeError("Displacement too large " + name)
            packet = pack(off, dn)
            if packet:
                print(
                    "report", name, round(np.linalg.norm(off, axis=1).max() * 1000, 3), "mm", len(packet[2])
                )
                morphs[name] = packet
        if morphs:
            if error.max() > 0.0001:
                raise ValueError(role + " " + label + " could not be aligned")
            result[label] = {
                "count": len(indices),
                "height": float(np.ptp(source[:, 1])),
                "uvCRC": signature(uv),
                "shapes": morphs,
            }
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "source_dir", type=Path, help="Folder holding extracted Rocketbox/<avatar>/*_facial.fbx."
    )
    parser.add_argument("roles", nargs="*")
    args = parser.parse_args()
    if any(role not in ROLES for role in args.roles):
        sys.path.insert(0, str(ROOT / "tools/art/wardrobe"))
        os.environ.setdefault("EBONY_SOURCES", str(args.source_dir.resolve().parent))
        if not os.environ.get("EBONY_FITTINGS"):
            raise ValueError("Set EBONY_FITTINGS to an external temporary directory")
    destination = Path(os.getenv("EBONY_BAKE_OUT", str(Path(__file__).parent)))
    destination.mkdir(parents=True, exist_ok=True)
    for role in args.roles or ROLES:
        result = generate(args.source_dir, role)
        encoded = gzip.compress(json.dumps(result, separators=(",", ":")).encode(), 9, mtime=0)
        target = destination / (role + ".bin")
        target.write_bytes(encoded)
        print("report", target, len(encoded))
