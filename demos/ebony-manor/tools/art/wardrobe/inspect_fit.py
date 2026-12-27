"""Inspect the unrigged fitting exports before the company animator receives them."""

import argparse
from pathlib import Path
from hashlib import sha256
import json
import struct
import numpy as np

from materials import WORK
from sources import ROLES


def unpack(path):
    raw = path.read_bytes()
    tag, version, length, size, kind = struct.unpack_from("<4s4I", raw)
    if tag != b"glTF" or version != 2 or length != len(raw) or kind != 0x4E4F534A:
        raise ValueError(f"{path} is not a complete GLB")
    doc = json.loads(raw[20 : 20 + size])
    if "skins" in doc or "animations" in doc:
        raise ValueError(f"{path}: fitting must precede the rig")
    if any("uri" in item for key in ("buffers", "images") for item in doc.get(key, [])):
        raise ValueError(f"{path}: unresolved external resource")

    def read(index):
        acc = doc["accessors"][index]
        loc = doc["bufferViews"][acc["bufferView"]]
        dt = np.dtype({5121: "u1", 5123: "<u2", 5125: "<u4", 5126: "<f4"}[acc["componentType"]])
        count = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[acc["type"]]
        base = 28 + size + loc.get("byteOffset", 0) + acc.get("byteOffset", 0)
        span = loc.get("byteStride", count * dt.itemsize)
        return np.ndarray(
            (acc["count"], count), buffer=raw, dtype=dt, offset=base, strides=(span, dt.itemsize)
        )

    return doc, read, sha256(raw).hexdigest()


def inspect(path):
    doc, read, digest = unpack(path)
    sections = {node["name"]: node for node in doc["nodes"] if "mesh" in node}
    if set(sections) != {"Tailoring", "Portrait"}:
        raise ValueError(f"{path}: expected only Tailoring and Portrait")
    triangles = 0
    positions = []
    partCount = 0
    for node in sections.values():
        if any(k in node for k in ("scale", "translation", "rotation", "matrix")):
            raise ValueError(f"{path}: transforms must be baked into the vertex arrays")
        for part in doc["meshes"][node["mesh"]]["primitives"]:
            partCount += 1
            attrs = part["attributes"]
            p = read(attrs["POSITION"])
            indices = read(part["indices"]).reshape((-1, 3))
            triangles += len(indices)
            if indices.max() >= len(p) or not np.isfinite(p).all():
                raise ValueError(f"{path}: invalid triangles")
            if not np.isfinite(read(attrs["NORMAL"])).all():
                raise ValueError(f"{path}: invalid normals")
            positions.append(p)
            if node["name"] == "Tailoring" and doc["materials"][part["material"]]["name"] == "Material_0":
                if "COLOR_0" not in attrs or "TEXCOORD_0" not in attrs:
                    raise ValueError(f"{path}: lost colour or fabric coordinates")
                # Weld only the temporary graph. A replacement wrist must never
                # leave a cut in a skirt, thigh or shoe.
                at, ix = np.unique(np.round(p, 5), axis=0, return_inverse=True)
                f = ix.ravel()[indices]
                edges = np.vstack((f[:, [0, 1]], f[:, [1, 2]], f[:, [0, 2]]))
                unique, count = np.unique(np.sort(edges, axis=1), axis=0, return_counts=True)
                boundary = at[np.unique(unique[count == 1])]
                if np.any(boundary[:, 1] < 0.80):
                    raise ValueError(f"{path}: unintended open seam below the cuff")
    points = np.concatenate(positions)
    lower, upper = points[:, 1].min(), points[:, 1].max()
    if abs(lower) > 0.001 or not 1.65 <= upper <= 1.90:
        raise ValueError(f"{path}: incorrect support or height, {lower} to {upper}")
    return dict(
        name=path.stem,
        height_m=round(float(upper), 5),
        triangles=triangles,
        parts=partCount,
        bytes=path.stat().st_size,
        sha256=digest,
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser()
    cli.add_argument("--input", type=Path, default=WORK.parent)
    cli.add_argument("roles", nargs="*")
    args = cli.parse_args()
    result = [inspect(args.input / (name + ".glb")) for name in args.roles or ROLES]
    print(json.dumps(result, indent=2))
