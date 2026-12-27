"""2nd pass: actual animated silhouettes against static mesh triangles."""

import json
import sys
from pathlib import Path

import numpy as np
from audit import geometry
from embreex.mesh_construction import TriangleMesh
from embreex.rtcore_scene import EmbreeScene


def actor(glb):
    d = glb.read_bytes()
    n = int.from_bytes(d[12:16], "little")
    doc = json.loads(d[20 : 20 + n])
    names = [doc["nodes"][i]["name"] for i in doc["skins"][0]["joints"]]

    def read(index):
        info = doc["accessors"][index]
        buf = doc["bufferViews"][info["bufferView"]]
        base = 28 + n + buf.get("byteOffset", 0) + info.get("byteOffset", 0)
        dtype = np.dtype(
            {5120: "i1", 5121: "u1", 5122: "<i2", 5123: "<u2", 5125: "<u4", 5126: "<f4"}[
                info["componentType"]
            ]
        )
        count = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[info["type"]]
        arr = np.ndarray(
            (info["count"], count),
            dtype,
            d,
            base,
            (buf.get("byteStride", dtype.itemsize * count), dtype.itemsize),
        )
        return arr.astype("f4") / np.iinfo(dtype).max if info.get("normalized", False) else arr

    verts = []
    bindings = []
    tris = []
    offset = 0
    for m in doc["meshes"]:
        for p in m["primitives"]:
            a = p["attributes"]
            assert "POSITION" in a and "JOINTS_0" in a
            v = read(a["POSITION"])
            verts.append(v)
            w = read(a["WEIGHTS_0"])
            j = read(a["JOINTS_0"])
            assert np.isfinite(w).all() and np.max(np.abs(w.sum(axis=1) - 1)) < 0.001
            bindings.append(np.hstack((w, j)).astype("f4"))
            tri = read(p["indices"]).ravel().astype(np.int32).reshape(-1, 3) + offset
            tris.append(tri)
            offset += len(v)
    verts = np.vstack(verts).astype("f4")
    tri = np.vstack(tris)
    edges = np.vstack([tri[:, [0, 1]], tri[:, [1, 2]], tri[:, [2, 0]]])
    edges = np.unique(np.sort(edges, axis=1), axis=0)
    xyz = np.hstack((verts, np.ones((len(verts), 1), "f4")))
    params, inverse = np.unique(np.vstack(bindings), return_inverse=True, axis=0)
    inverse = inverse.reshape(-1)
    w = params[:, :4].copy()
    j = params[:, 4:].astype(int)

    def skin(matrix):
        merged = np.einsum("ij,ijkl->ikl", w, matrix[j])
        return np.einsum("ijk,ik->ij", merged[inverse], xyz)

    return names, skin, edges, tri


def check(folder):
    record = json.loads((folder / "measurements.json").read_text())
    parts = []
    tags = []
    faces = []
    for tag, triangles in geometry(folder, record["parts"]):
        if tag.split("/")[1] == "door":
            continue
        y = triangles[:, :, 1]
        tri = triangles[(y.max(1) > 0.105) & (y.min(1) < 1.89)]
        if len(tri):
            tags.append(tag)
            faces.append(tri.astype(np.float32))
            parts.append(len(tri))
    offsets = np.cumsum(parts)
    all_mesh = np.concatenate(faces)
    scene = EmbreeScene()
    _terrain = TriangleMesh(scene, all_mesh)
    hit = []
    count = 0
    for text in (folder / "bones.jsonl").open():
        row = json.loads(text)
        if len(row) == 2:
            role, names = row
            bones, skin, edges, _ = actor(folder / "art/people" / (role + "_rig.glb"))
            order = np.array([names.index(k) for k in bones])
            continue
        time, x, z, yaw, cell, status, matrices = row
        count += 1
        world = skin(np.array(matrices, "f4").reshape(-1, 3, 4)[order])
        source = world[edges[:, 0]]
        rays = world[edges[:, 1]] - source
        capture = scene.run(source, rays, dists=np.ones(len(rays), "f4"), output=1)
        ids = np.flatnonzero(capture["primID"] >= 0)
        if len(ids):
            part = np.searchsorted(offsets, capture["primID"][ids], side="right")
            for k in np.unique(part):
                ii = ids[part == k]
                points = source[ii] + rays[ii] * capture["tfar"][ii, None]
                hit.append(
                    dict(
                        actor=role,
                        time=round(time, 2),
                        xz=[round(x, 3), round(z, 3)],
                        cell=cell,
                        object=tags[k],
                        edges=len(ii),
                        bounds=np.round([points.min(0), points.max(0)], 4).tolist(),
                    )
                )
    (folder / "impacts.json").write_text(json.dumps(hit, indent=1))
    print("samples", count, "surface hits", len(hit))
    for obj in sorted({(r["actor"], r["object"]) for r in hit}):
        contacts = [r for r in hit if (r["actor"], r["object"]) == obj]
        print(
            obj,
            len(contacts),
            "times",
            contacts[0]["time"],
            contacts[-1]["time"],
            "max contact",
            max(contacts, key=lambda r: r["edges"]),
        )


if __name__ == "__main__":
    check(Path(sys.argv[1]))
