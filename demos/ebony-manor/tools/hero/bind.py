"""Bind the original detective in Y-up metres. No changes to face topology or UVs.

Run with Python >=3.11 + numpy. Only the generated GLB is read by the game.
"""

from pathlib import Path
import argparse
import math
import sys
import numpy as np

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools"))
from face.bind import attach, split, combine
from hero.seam import separate

PEOPLE = ROOT / "game" / "art" / "people"
DEFAULT_IN = PEOPLE / "detective.glb"
DEFAULT_OUT = PEOPLE / "detective_rig.glb"

# Global centres in the measured, asymmetric bind pose. Axes stay parallel.
JOINTS = [
    ("Pelvis", None, (0.01, 0.981, -0.046)),
    ("Tail", "Pelvis", (0, 0.947, -0.093)),
    ("Spine", "Pelvis", (0, 1.132, -0.01)),
    ("Head", "Spine", (0, 1.638, 0.011)),
]
for side, sign in [("R", -1), ("L", 1)]:
    JOINTS.extend(
        [
            (side + "Thigh", "Pelvis", (-0.094, 0.981, -0.016) if sign < 0 else (0.116, 0.981, -0.062)),
            (
                side + "Shin",
                side + "Thigh",
                (-0.099, 0.534, 0.017) if sign < 0 else (0.142, 0.534, -0.094),
            ),
            (
                side + "Shoe",
                side + "Shin",
                (-0.121, 0.105, 0.021) if sign < 0 else (0.136, 0.105, -0.129),
            ),
            (side + "Sleeve", "Spine", (sign * 0.208, 1.506, -0.025)),
            (side + "Cuff", side + "Sleeve", (sign * 0.249, 1.194, -0.031 if sign < 0 else -0.063)),
            (side + "Coat", "Pelvis", (sign * 0.114, 0.968, -0.03)),
        ]
    )
JOINTS.append(("Case", "RCuff", (-0.287, 0.826, 0.183)))
INDEX = {name: i for i, (name, _, _) in enumerate(JOINTS)}
CENTRES = {name: p for name, _, p in JOINTS}


def ramp(a, b, x):
    t = max(0.0, min(1.0, (x - a) / (b - a)))
    return t * t * (3.0 - 2.0 * t)


def sleeves(v, f):
    # Below the armpits the cuffs touch the hem visually, but not topologically.
    # Merge only for connectivity; preserve mesh seams and encoded UVs.
    coords, inv = np.unique(v.round(4), axis=0, return_inverse=True)
    inv = inv.reshape(-1)
    links = list(range(len(coords)))

    def root(u):
        while links[u] != u:
            links[u] = links[links[u]]
            u = links[u]
        return u

    for row in inv[f]:
        low = [int(k) for k in row if coords[k, 1] <= 1.075]
        for k in low[1:]:
            links[root(k)] = root(low[0])
    palms = [(-0.32, 0.866, 0.185), (0.32, 0.866, 0.014)]
    ids = {root(int(np.argmin(((coords - p) ** 2).sum(axis=1)))) for p in palms}
    mask = np.array([root(int(k)) in ids for k in inv])
    if len(ids) != 2 or np.any(mask & (v[:, 1] < 0.69)) or mask.sum() < 400:
        raise ValueError("Gloves no longer separate from the body at the measured arm cut")
    return mask


def influences(x, y, z, on_sleeve):
    side = "R" if x < 0.006 else "L"
    sleeve = (
        ramp(0.167, 0.225, abs(x))
        * (1 - ramp(0.084, 0.138, abs(z + 0.052)))
        * (1 - ramp(1.418, 1.562, y))
    )
    top = ramp(1.214, 1.289, y)
    arm = float(on_sleeve) * (1 - top) + sleeve * top
    if y < 0.429:
        k = ramp(0.102, 0.204, y)
        return [(side + "Shoe", 1 - k), (side + "Shin", k)]
    if y >= 0.995:
        elbow = ramp(1.122, 1.273, y)
        top = ramp(0.998, 1.245, y)
        return [
            ("Pelvis", (1 - top) * (1 - arm)),
            ("Spine", top * (1 - arm)),
            (side + "Sleeve", arm * elbow),
            (side + "Cuff", arm * (1 - elbow)),
        ]
    if arm > 0.5:
        return [(side + "Cuff", 1)]
    # The coat is welded to the trousers on the imported model. Use two front
    # panels and a shared rear drape around the elliptical trouser sections.
    side = "R" if x < 0.018 else "L"
    sign = -1 if side == "R" else 1
    other = "L" if side == "R" else "R"
    k = ramp(0.442, 0.612, y)
    cx, _, cz = CENTRES[side + "Shin"]
    r = math.hypot((x - cx) / 0.083, (z - cz + 0.024 * sign) / 0.098)
    d = z + 0.074 * math.tanh((x - 0.028) * 9)
    rear = ramp(-0.012, -0.145, d)
    coat = max(ramp(0.951, 1.325, r), ramp(0.586, 0.717, y), ramp(-0.074, -0.121, d))
    if coat < 0.999:
        tail = rear * coat
        return [
            (side + "Shin", (1 - k) * (1 - coat)),
            (side + "Thigh", k * (1 - coat)),
            (side + "Coat", coat - tail),
            ("Tail", tail),
        ]
    centre = ramp(-0.039 - 0.09 * rear, 0.039 + 0.09 * rear, x - 0.012)
    split = centre if side == "R" else 1 - centre
    hip = ramp(0.762, 0.977, y)
    tail = (1 - hip) * rear
    panel = (1 - hip) * (1 - rear)
    return [
        (side + "Coat", panel * (1 - split)),
        (other + "Coat", panel * split),
        ("Tail", tail),
        ("Pelvis", hip),
    ]


def rigid_owner(name, v):
    lower = name.lower()
    for label, bone in [
        ("rcuff", "RCuff"),
        ("lcuff", "LCuff"),
        ("head", "Head"),
        ("chest", "Spine"),
        ("belt", "Pelvis"),
        ("case", "Case"),
        ("portrait", "Head"),
    ]:
        if label in lower:
            return bone
    x, y, _ = (v.min(axis=0) + v.max(axis=0)) * 0.5
    if y > 1.673:
        return "Head"
    if x < -0.145 and y < 0.848:
        return "Case"
    return "Pelvis" if y < 1.1 else "Spine"


def skin_arrays(vertices, mask, bone=None):
    j = np.zeros((len(vertices), 4), dtype="u1")
    w = np.zeros((len(vertices), 4), dtype="<f4")
    if bone:
        j[:, 0] = INDEX[bone]
        w[:, 0] = 1
    else:
        for i, (xyz, m) in enumerate(zip(vertices, mask)):
            for k, (b, a) in enumerate(influences(*map(float, xyz), bool(m))):
                j[i, k] = INDEX[b]
                w[i, k] = a
    if not np.isfinite(w).all() or not np.allclose(w.sum(axis=1), 1) or w.min() < -1e-6:
        raise ValueError("Invalid skin weight")
    return j, w


class BinaryScene:
    types = {5126: "<f4", 5125: "<u4", 5123: "<u2", 5121: "u1", 5122: "<i2", 5120: "i1"}
    widths = {"VEC3": 3, "VEC2": 2, "VEC4": 4, "SCALAR": 1, "MAT4": 16}

    def __init__(self, path):
        self.doc, self.blob = split(path.read_bytes())
        if self.doc.get("skins"):
            raise ValueError("The input must be the static detective.glb")

    def read(self, key):
        a = self.doc["accessors"][key]
        v = self.doc["bufferViews"][a["bufferView"]]
        if "byteStride" in v:
            raise ValueError("Expecting tightly packed source accessors")
        size = self.widths[a["type"]]
        return (
            np.frombuffer(
                self.blob,
                dtype=self.types[a["componentType"]],
                count=size * a["count"],
                offset=v.get("byteOffset", 0) + a.get("byteOffset", 0),
            )
            .copy()
            .reshape(-1, size)
        )

    def acc(self, a, kind, component, target=None):
        self.blob += bytes(-len(self.blob) % 4)
        data = np.ascontiguousarray(a, dtype=self.types[component])
        view = {"buffer": 0, "byteOffset": len(self.blob), "byteLength": data.nbytes}
        if target:
            view["target"] = target
        d = self.doc
        d["bufferViews"].append(view)
        self.blob.extend(data.tobytes())
        meta = dict(
            bufferView=len(d["bufferViews"]) - 1,
            type=kind,
            count=data.size // self.widths[kind],
            componentType=component,
        )
        d["accessors"].append(meta)
        return len(d["accessors"]) - 1

    def bones(self):
        d = self.doc
        first = len(d["nodes"])
        for i, (name, parent, p) in enumerate(JOINTS):
            origin = CENTRES[parent] if parent else (0, 0, 0)
            d["nodes"].append(dict(name=name, translation=[x - y for x, y in zip(p, origin)]))
            if parent:
                d["nodes"][first + INDEX[parent]].setdefault("children", []).append(i + first)
        inv = np.tile(np.eye(4), (len(JOINTS), 1, 1))
        inv[:, 3, :3] = -np.array([p for _, _, p in JOINTS])
        d["skins"] = [
            dict(
                name="Detective",
                skeleton=first,
                joints=list(range(first, first + len(JOINTS))),
                inverseBindMatrices=self.acc(inv, "MAT4", 5126),
            )
        ]
        d["scenes"][0]["nodes"].append(first)

    def export(self, out, base_rig=False):
        static = combine(self.doc, self.blob)
        fitted = attach("detective", static)
        if fitted == static:
            raise ValueError("Detective face library missing or no targets attached")
        if not base_rig:
            from art.refine.detective import refine
            fitted = refine(fitted)
        tmp = out.with_suffix(".tmp")
        tmp.write_bytes(fitted)
        tmp.replace(out)

    def run(self):
        d = self.doc
        node = next(n for n in d["nodes"] if n["name"] == "Tailoring")
        costume = d["meshes"][node["mesh"]]["primitives"]

        def mat(p):
            return d["materials"][p["material"]]["name"]

        shell = next(p for p in costume if mat(p) == "Material_0")
        gloves = next(p for p in costume if mat(p) == "Chestnut gloves")

        def vp(p):
            return self.read(p["attributes"]["POSITION"])

        def tri(p):
            return self.read(p["indices"]).reshape(-1, 3).astype("uint32")

        n = len(vp(shell))
        arm = sleeves(np.vstack([vp(shell), vp(gloves)]), np.vstack([tri(shell), tri(gloves) + n]))
        shell_attrs = {k: self.read(a) for k, a in shell["attributes"].items()}
        cloth, new_indices, cloth_arms = separate(shell_attrs, tri(shell), arm[:n])
        for name, values in cloth.items():
            shape = "VEC" + str(values.shape[1])
            shell["attributes"][name] = self.acc(values, shape, 5126, 34962)
            if name == "POSITION":
                d["accessors"][-1].update(min=values.min(0).tolist(), max=values.max(0).tolist())
        if new_indices.max() >= 65535:
            raise ValueError("Tailoring no longer fits a 16-bit index array")
        shell["indices"] = self.acc(new_indices, "SCALAR", 5123, 34963)
        masks = {id(shell): cloth_arms, id(gloves): arm[n:]}
        # The source's hand material also masks a small part of the coat.
        # Reuse the intact underlying UVs to recover those triangles.
        gtri = tri(gloves)
        valid = arm[n:][gtri].any(axis=1)
        if not valid.all():
            gloves["indices"] = self.acc(gtri[valid], "SCALAR", 5123, 34963)
            seam = dict(
                gloves, material=shell["material"], indices=self.acc(gtri[~valid], "SCALAR", 5123, 34963)
            )
            costume.append(seam)
        for obj in d["nodes"]:
            if "mesh" not in obj:
                continue
            if "rotation" in obj or "scale" in obj or "matrix" in obj:
                raise ValueError("Expecting world-aligned mesh nodes")
            offset = np.array(obj.pop("translation", [0, 0, 0]))
            mesh = d["meshes"][obj["mesh"]]
            obj["skin"] = 0
            for p in mesh["primitives"]:
                attrs = p["attributes"]
                if "JOINTS_0" in attrs:
                    continue
                points = vp(p) + offset
                if offset.any():
                    attrs["POSITION"] = self.acc(points, "VEC3", 5126, 34962)
                    d["accessors"][-1].update(min=points.min(0).tolist(), max=points.max(0).tolist())
                owner = None if id(p) in masks else rigid_owner(obj["name"], points)
                j, w = skin_arrays(points, masks.get(id(p)), owner)
                attrs["JOINTS_0"] = self.acc(j, "VEC4", 5121, 34962)
                attrs["WEIGHTS_0"] = self.acc(w, "VEC4", 5126, 34962)
        self.bones()


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, default=DEFAULT_IN)
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    parser.add_argument("--base-rig", action="store_true", help="只绑骨架和表情，用于检查精修前的模型")
    args = parser.parse_args()
    if args.out.resolve() in {args.source.resolve(), DEFAULT_IN.resolve()}:
        raise ValueError("Do not replace the original asset")
    data = BinaryScene(args.source)
    data.run()
    data.export(args.out, args.base_rig)
    print(args.out.name, len(JOINTS), "bones", args.out.stat().st_size, "bytes")
