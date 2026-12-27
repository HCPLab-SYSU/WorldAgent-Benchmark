"""Inspect dressed GLBs before rigging. Files are never modified."""

import argparse
from pathlib import Path

import numpy as np

from kit import ASSETS, BASELINES, LEADS, Source


def require(ok, what):
    if not ok:
        raise ValueError(what)


def image_bytes(mesh, image):
    view = mesh.doc["bufferViews"][image["bufferView"]]
    offset = view.get("byteOffset", 0)
    return mesh.raw[offset : offset + view["byteLength"]]


def unchanged(base, dressed, node, surface):
    """Compare raw arrays including tangents and UVs, independently of accessor numbering."""
    a, b = base.prim(node, surface), dressed.prim(node, surface)
    label = base.doc["materials"][a["material"]]["name"]
    require(
        base.doc["materials"][a["material"]] == dressed.doc["materials"][b["material"]], label + " material"
    )
    require(a["attributes"].keys() == b["attributes"].keys(), label + " attribute order")
    for kind, attr in {**a["attributes"], "indices": a["indices"]}.items():
        counterpart = b["indices"] if kind == "indices" else b["attributes"][kind]
        require(base.array(attr).tobytes() == dressed.array(counterpart).tobytes(), label + " " + kind)


def check_glb(model):
    require(not model.doc.get("skins") and not model.doc.get("animations"), "Expected an unrigged study")
    nodes = model.doc["nodes"]
    require([node["name"] for node in nodes[:2]] == ["Tailoring", "Portrait"], "Body and portrait order")
    require(len(set(node["name"] for node in nodes)) == len(nodes), "Duplicate node name")
    require(model.doc["scenes"][0]["nodes"] == list(range(len(nodes))), "Missing scene node")
    triangles = 0
    for i, node in enumerate(nodes):
        label = node["name"]
        mesh = model.doc["meshes"][node["mesh"]]
        for j, part in enumerate(mesh["primitives"]):
            pos = model.positions(i, j)
            tri = model.triangles(i, j)
            require(tri.size and tri.min() >= 0 and tri.max() < len(pos), label + " invalid index")
            triangles += len(tri)
            for channel, accessor in part["attributes"].items():
                raw = model.array(accessor)
                require(len(raw) == len(pos) and np.isfinite(raw).all(), label + " invalid " + channel)
                if channel == "NORMAL":
                    require(
                        np.allclose(np.linalg.norm(raw, axis=1), 1.0, atol=0.001), label + " unit normals"
                    )
    return triangles


def check_butler(model):
    # Edges along the original cut must be sewn to the new yoke. Only the
    # small inner circle inside the stand may remain under the hidden lining.
    pts = model.positions()
    _, weld = np.unique(pts, axis=0, return_inverse=True)
    faces = model.triangles()
    edges = faces[:, [[0, 1], [1, 2], [2, 0]]].reshape(-1, 2)
    _, key, count = np.unique(
        np.sort(weld.reshape(-1)[edges], axis=1), axis=0, return_index=True, return_counts=True
    )
    boundary = pts[edges[key[count == 1]]]
    require(len(boundary) == 85 and abs(boundary[:, :, 0] - 0.129).max() < 0.05, "Butler shoulder seam")
    require(any(n["name"] == "Tray.Tea glaze" for n in model.doc["nodes"]), "Missing service")


def check_pianist(model):
    require(model.positions()[:, 1].min() > 0.95, "Fused skirt or shoe remains on the bodice")
    for key, sign in (("shoe_l", 1), ("shoe_r", -1), ("skirt", 0)):
        selected = [
            model.positions(i) for i, n in enumerate(model.doc["nodes"]) if n["name"].startswith(key + ".")
        ]
        require(selected, key + " not found")
        pts = np.vstack(selected)
        if sign:
            require((pts[:, 0] * sign > 0).all(), key + " crosses centreline")
            require(abs(pts[:, 1].min()) < 0.002, key + " sole height")
        else:
            require(0.03 < pts[:, 1].min() < 0.1 and pts[:, 1].max() > 1.0, key + " height")


def verify(actor, folder):
    base = Source(actor, ASSETS)
    model = Source(actor, folder)
    require(base.digest == BASELINES[actor], "Incorrect original " + actor)
    count = check_glb(model)
    for surface in [0, 1]:
        unchanged(base, model, 1, surface)
    for a, b in zip(base.doc["images"], model.doc["images"], strict=True):
        require(image_bytes(base, a) == image_bytes(model, b), "Source texture data changed")
    if actor == "detective":
        for surface in [0, 1]:
            unchanged(base, model, 0, surface)
    elif actor == "butler":
        check_butler(model)
    elif actor == "pianist":
        check_pianist(model)
    print(f"{actor}  {count} triangles  {len(model.doc['nodes'])} nodes  SHA256 {model.digest}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--folder", type=Path, default=LEADS)
    args = parser.parse_args()
    for name in BASELINES:
        verify(name, args.folder)
