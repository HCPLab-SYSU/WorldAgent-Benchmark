"""Attach the fitted Rocketbox blend shapes to a newly rigged GLB, before packing.

No Blender or network dependencies. Only Portrait primitives get morph target
streams. A UV order check rejects old or incompatible meshes rather than
giving the wrong vertex a delta.
"""

from __future__ import annotations

import argparse
import gzip
import json
import struct
from base64 import b64decode
from pathlib import Path


def split(data: bytes) -> tuple[dict, bytearray]:
    magic, version, size, n, kind = struct.unpack_from("<4sIII4s", data)
    if magic != b"glTF" or version != 2 or size != len(data) or kind != b"JSON":
        raise ValueError("Expected a binary glTF 2.0 file")
    doc = json.loads(data[20 : 20 + n])
    length, kind = struct.unpack_from("<I4s", data, n + 20)
    if kind != b"BIN\0" or len(doc["buffers"]) != 1 or n + 28 + length != len(data):
        raise ValueError("Only one embedded GLB buffer is supported")
    return doc, bytearray(data[n + 28 : n + 28 + doc["buffers"][0]["byteLength"]])


def combine(doc: dict, blob: bytearray) -> bytes:
    doc["buffers"][0]["byteLength"] = len(blob)
    blob += bytes(-len(blob) % 4)
    text = json.dumps(doc, separators=(",", ":"), ensure_ascii=False).encode("utf8")
    text += b" " * (-len(text) % 4)
    return (
        struct.pack("<4sIII4s", b"glTF", 2, 28 + len(text) + len(blob), len(text), b"JSON")
        + text
        + struct.pack("<I4s", len(blob), b"BIN\0")
        + blob
    )


def signature(doc: dict, blob: bytearray, index: int) -> int:
    descriptor = doc["accessors"][index]
    view = doc["bufferViews"][descriptor["bufferView"]]
    if descriptor["componentType"] != 5126 or descriptor["type"] != "VEC2":
        raise ValueError("Expected float UV coordinates")
    start = view.get("byteOffset", 0) + descriptor.get("byteOffset", 0)
    step = view.get("byteStride", 8)
    checksum = 0x811C9DC5
    for i in range(start, start + descriptor["count"] * step, step):
        for a in struct.unpack_from("<ff", blob, i):
            checksum = (0x1000193 * (checksum ^ int(a * 65535 + 0.5))) & 0xFFFFFFFF
    return checksum


def attach(role: str, data: bytes) -> bytes:
    library = Path(__file__).with_name(role + ".bin")
    if not library.is_file():
        return data
    payload = json.loads(gzip.decompress(library.read_bytes()))
    doc, blob = split(data)
    accessors = doc["accessors"]
    views = doc["bufferViews"]
    names = list(next(iter(payload.values()))["shapes"])

    def view(raw: bytes) -> int:
        blob.extend(bytes(-len(blob) % 4))
        views.append(dict(buffer=0, byteOffset=len(blob), byteLength=len(raw)))
        blob.extend(raw)
        return len(views) - 1

    def stream(count: int, rows: list, step: float, offset: int) -> int:
        entry = dict(componentType=5126, count=count, type="VEC3")
        if rows:
            values = bytearray(12 * len(rows))
            ids = bytearray(2 * len(rows))
            for i, row in enumerate(rows):
                struct.pack_into("<H", ids, 2 * i, row[0])
                struct.pack_into("<fff", values, 12 * i, *(v * step for v in row[offset : offset + 3]))
            entry["sparse"] = dict(
                count=len(rows),
                indices=dict(bufferView=view(ids), componentType=5123),
                values=dict(bufferView=view(values)),
            )
        entry["min"] = [
            min(0.0, min((row[j] for row in rows), default=0) * step) for j in range(offset, offset + 3)
        ]
        entry["max"] = [
            max(0.0, max((row[j] for row in rows), default=0) * step) for j in range(offset, offset + 3)
        ]
        accessors.append(entry)
        return len(accessors) - 1

    matched = set()
    changed = False
    for mesh in doc["meshes"]:
        primitives = mesh["primitives"]
        materials = [doc["materials"][p["material"]]["name"] for p in primitives]
        relevant = set(materials) & payload.keys()
        if not relevant:
            continue
        matched.update(relevant)
        for primitive, material in zip(primitives, materials):
            if material not in payload:
                continue
            attributes = primitive["attributes"]
            count = accessors[attributes["POSITION"]]["count"]
            part = payload[material]
            if part["count"] != count or part["uvCRC"] != signature(doc, blob, attributes["TEXCOORD_0"]):
                raise ValueError("Topology mismatch on " + role + " " + material)

        existing = mesh.get("extras", {}).get("targetNames")
        if existing == names:
            if not all(len(p.get("targets", ())) == len(names) for p in primitives):
                raise ValueError("Incomplete morph targets for " + role)
            continue
        if existing or any("targets" in p for p in primitives):
            raise ValueError("Existing foreign morph targets for " + role)
        changed = True
        mesh["weights"] = [0.0] * len(names)
        mesh.setdefault("extras", {})["targetNames"] = names
        for primitive, material in zip(primitives, materials):
            count = accessors[primitive["attributes"]["POSITION"]]["count"]
            targets = primitive["targets"] = []
            part = payload.get(material)
            for key in names:
                sample = part and part["shapes"].get(key)
                stride, normal, raw = sample or (1.0, 1.0, "")
                rows = list(struct.iter_unpack("<H6b", b64decode(raw)))
                # GLTF meshes share shape names across all constituent surfaces.
                # Unaffected hair surfaces require a zero-delta counterpart.
                targets.append(
                    dict(POSITION=stream(count, rows, stride, 1), NORMAL=stream(count, rows, normal, 4))
                )
    if matched != payload.keys():
        raise ValueError("Missing head surface(s) for " + role + ": " + str(payload.keys() - matched))
    return combine(doc, blob) if changed else data


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("role")
    parser.add_argument("input", type=Path)
    parser.add_argument("output", nargs="?", type=Path)
    args = parser.parse_args()
    result = attach(args.role, args.input.read_bytes())
    dest = args.output or args.input
    partial = dest.with_suffix(".face-stage")
    partial.write_bytes(result)
    partial.replace(dest)
    print(dest, len(result))
