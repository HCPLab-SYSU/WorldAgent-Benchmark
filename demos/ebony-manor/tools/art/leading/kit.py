"""Metric Y-up geometry in the original Godot/glTF bind pose. Preserve head primitives and UVs."""

import hashlib
import json
import os
import struct
from collections import defaultdict
from math import cos, pi, sin, tau
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[2]
STAGING = BASE.parent / "EbonyQA" / "leading"
ASSETS = Path(os.environ.get("LEAD_SOURCE", STAGING / "original"))
LEADS = Path(os.environ.get("LEAD_OUTPUT", STAGING))
# The Blender study and dressed characters share the same filenames.
# Validate the immutable input before relying on its original node ordering.
BASELINES = {
    "detective": "62132f062270b906982b97f17b0417db43516d8eae76d982e7cb795cd6297767",
    "butler": "25bc2b1468cfdae721c272995da475d2193b31c065d5a48f1689e12b68bdf6fe",
    "pianist": "c2faf28fbfd63402aa3a4e5da6c28e3317118560e7f3a9b449867ee08ed81f96",
}


def arr(a):
    return np.array(a, dtype=np.float64)


def unit(a):
    return a / max(1e-10, np.linalg.norm(a))


def sat(x):
    return min(1.0, max(0.0, x))


def smooth(a, b, x):
    t = sat((x - a) / (b - a))
    return t * t * (3 - 2 * t)


def blend(p, q, t):
    return arr(p) + (arr(q) - arr(p)) * t


def norm(mesh, tri):
    n = np.zeros(mesh.shape)
    a, b, c = mesh[tri.T]
    d = np.cross(b - a, c - a)
    for k in range(3):
        np.add.at(n, tri[:, k], d)
    return n / np.maximum(1e-10, np.linalg.norm(n, axis=1))[:, None]


class Source:
    def __init__(self, name, folder=ASSETS):
        self.name = name
        self.path = Path(folder) / (name + ".glb")
        data = self.path.read_bytes()
        self.digest = hashlib.sha256(data).hexdigest()
        if data[:4] != b"glTF" or struct.unpack_from("<II", data, 4) != (2, len(data)):
            raise ValueError(f"{self.path} must be a binary glTF 2 asset")
        (js_size,) = struct.unpack_from("<I", data, 12)
        self.doc = json.loads(data[20 : 20 + js_size])
        self.raw = bytearray(data[28 + js_size :])
        self.materials = {a["name"]: i for i, a in enumerate(self.doc["materials"])}

    def array(self, i):
        a = self.doc["accessors"][i]
        b = self.doc["bufferViews"][a["bufferView"]]
        d = {5125: "I", 5123: "H", 5126: "f", 5121: "B", 5122: "h"}[a["componentType"]]
        offset = a.get("byteOffset", 0) + b.get("byteOffset", 0)
        dim = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[a["type"]]
        return np.frombuffer(self.raw, d, count=a["count"] * dim, offset=offset).reshape(-1, dim).copy()

    def prim(self, node=0, material=0):
        return self.doc["meshes"][self.doc["nodes"][node]["mesh"]]["primitives"][material]

    def positions(self, node=0, material=0):
        return self.array(self.prim(node, material)["attributes"]["POSITION"]).astype(float)

    def triangles(self, node=0, material=0):
        return self.array(self.prim(node, material)["indices"]).reshape(-1, 3).astype(int)

    def name_for(self, n):
        return self.doc["materials"][self.prim(n)["material"]]["name"]


class Costume(Source):
    """We append primitives to the GLB instead of re-exporting the face/animation basis from FBX.
    This preserves the original floating point measurements including tiny UV seams exactly."""

    def __init__(self, name):
        super().__init__(name)
        if self.digest != BASELINES[name]:
            raise ValueError(f"Wrong study mesh at {self.path}. Check LEAD_SOURCE against BASELINES.")
        self.batch = defaultdict(lambda: [[], [], []])
        self.keep = [0, 1]

    def outside(self, key, c, rough=0.65, metal=0.0):
        name = key
        i = self.materials.get(name)
        if i is None:
            i = len(self.doc["materials"])
            self.materials[name] = i
            self.doc["materials"].append({})
        color = [((x / 255 + 0.055) / 1.055) ** 2.4 for x in bytes.fromhex(c)]
        self.doc["materials"][i] = dict(
            name=name,
            doubleSided=True,
            pbrMetallicRoughness=dict(
                baseColorFactor=color + [1.0], metallicFactor=metal, roughnessFactor=rough
            ),
        )
        return name

    def acc(self, x, typ=5126, kind="VEC3", bounds=False):
        d = self.doc
        raw = self.raw
        raw += bytes(-len(raw) % 4)
        buf = np.ascontiguousarray(x, {5126: "<f4", 5123: "<u2", 5125: "<u4", 5121: "u1"}[typ])
        view = len(d["bufferViews"])
        d["bufferViews"].append(
            dict(
                byteOffset=len(raw),
                byteLength=buf.nbytes,
                buffer=0,
                target=34963 if kind == "SCALAR" else 34962,
            )
        )
        raw += buf.tobytes()
        ac = dict(bufferView=view, componentType=typ, count=len(buf), type=kind)
        if bounds:
            ac.update(min=buf.min(0).tolist(), max=buf.max(0).tolist())
        if kind in ("VEC3", "VEC4") and typ == 5121:
            ac["normalized"] = True
        d["accessors"].append(ac)
        return len(d["accessors"]) - 1

    def replace(self, v=None, t=None, part=0, correct_normals=False):
        p = self.prim(material=part)
        if v is not None:
            p["attributes"]["POSITION"] = self.acc(v, bounds=True)
            if correct_normals:
                p["attributes"]["NORMAL"] = self.acc(
                    norm(v, t if t is not None else self.triangles(material=part))
                )
        if t is not None:
            p["indices"] = self.acc(t.ravel(), 5125 if np.max(t) > 65535 else 5123, "SCALAR")

    def push(self, key, mat, v, t, shade=None):
        a, b, c = self.batch[key, mat]
        offset = len(a)
        b.extend(np.array(t, dtype=np.uint32) + offset)
        a.extend(v)
        if shade is not None:
            c.extend(shade)
        else:
            c.extend([1.0] * len(v))

    def save(self, path=None):
        d = self.doc
        newNodes = [d["nodes"][i] for i in self.keep]
        for (name, m), (v, t, c) in self.batch.items():
            v = np.array(v)
            t = np.asarray(t)
            n = norm(v, t)
            if not np.all(np.isfinite(v)):
                raise ValueError(name)
            attr = {"POSITION": self.acc(v, bounds=True), "NORMAL": self.acc(n)}
            if not np.allclose(c, 1):
                col = np.array(c)
                if col.ndim == 1:
                    col = np.repeat(col[:, None], 3, axis=1)
                attr["COLOR_0"] = self.acc(
                    np.clip(np.rint(np.c_[col, np.ones(len(col))] * 255), 0, 255), 5121, kind="VEC4"
                )
            mesh = {
                "primitives": [
                    {
                        "attributes": attr,
                        "indices": self.acc(t.ravel(), 5125 if len(v) > 65535 else 5123, "SCALAR"),
                        "material": self.materials[m],
                    }
                ]
            }
            newNodes.append({"name": name + "." + m, "mesh": len(d["meshes"])})
            d["meshes"].append(mesh)
        d["nodes"] = newNodes
        d["scenes"][0]["nodes"] = list(range(len(newNodes)))
        d["meshes"] = [d["meshes"][node["mesh"]] for node in newNodes]
        for i, node in enumerate(newNodes):
            node["mesh"] = i
        # Copy only referenced GLB views. Imported skin images and mesh arrays remain bitwise identical.
        ac = d["accessors"]
        views = d["bufferViews"]
        orig = self.raw
        d["accessors"] = []
        d["bufferViews"] = []
        out = bytearray()

        def copyview(i):
            b = views[i].copy()
            out.extend(bytes(-len(out) % 4))
            offset = b.get("byteOffset", 0)
            b["byteOffset"] = len(out)
            out.extend(orig[offset : offset + b["byteLength"]])
            d["bufferViews"].append(b)
            return len(d["bufferViews"]) - 1

        def copyacc(i):
            a = ac[i].copy()
            a["bufferView"] = copyview(a["bufferView"])
            d["accessors"].append(a)
            return len(d["accessors"]) - 1

        for m in d["meshes"]:
            for p in m["primitives"]:
                p["indices"] = copyacc(p["indices"])
                p["attributes"] = {k: copyacc(i) for k, i in p["attributes"].items()}
        for im in d["images"]:
            im["bufferView"] = copyview(im["bufferView"])
        d["buffers"][0]["byteLength"] = len(out)
        out.extend(bytes(-len(out) % 4))
        text = json.dumps(d, separators=(",", ":")).encode()
        text += b" " * (-len(text) % 4)
        payload = (
            struct.pack("<4s4I", b"glTF", 2, 28 + len(out) + len(text), len(text), 0x4E4F534A)
            + text
            + struct.pack("<I4s", len(out), b"BIN\0")
            + out
        )
        target = path or LEADS / (self.name + ".glb")
        if target.resolve() == self.path.resolve():
            raise ValueError("LEAD_OUTPUT must be separate from the study directory")
        target.parent.mkdir(parents=True, exist_ok=True)
        tmp = target.with_suffix(".part")
        tmp.write_bytes(payload)
        tmp.replace(target)
        print(
            self.name,
            len(newNodes),
            "groups",
            sum(len(v[0]) for v in self.batch.values()),
            "new vertices",
            len(payload),
            "bytes",
        )

    def sheet(self, key, mat, grid, c=None, closed=True, reverse=False, cap=False):
        pts = np.array(grid)
        a, b = pts.shape[:2]
        tr = []
        for j in range(1, a):
            for i in range(b if closed else b - 1):
                k = i + j * b
                q = (i + 1) % b + j * b
                tr.extend([(k - b, q - b, q), (k - b, q, k)])
        if cap:
            for i in range(1, b - 1):
                tr.extend([(0, i + 1, i), ((a - 1) * b, (a - 1) * b + i, (a - 1) * b + i + 1)])
        if reverse:
            tr = [tri[::-1] for tri in tr]
        self.push(key, mat, pts.reshape(-1, 3), tr, np.array(c).reshape(-1) if c is not None else None)

    def lathe(self, key, mat, rows, n=32, warp=None, dye=None, cap=True):
        grid = []
        shades = []
        for j, row in enumerate(rows):
            h, w, d, x, z = (*row, *([0.0] * (5 - len(row))))
            strip = []
            c = []
            for k in range(n):
                a = tau * k / n
                p = (x + w * sin(a), h, z + d * cos(a))
                strip.append(warp(*p, a, j) if warp else p)
                c.append(dye(*p, a, j) if dye else 1.0)
            grid.append(strip)
            shades.append(c)
        self.sheet(key, mat, grid, shades, cap=cap)

    def bead(self, key, mat, p, r, n=12, m=7):
        if np.ndim(r) == 0:
            r = (r, r, r)
        x, y, z = p
        rx, ry, rz = r
        self.lathe(
            key,
            mat,
            [
                (y + ry * sin(a), rx * cos(a), rz * cos(a), x, z)
                for a in np.linspace(-pi * 0.498, pi * 0.498, m + 1)
            ],
            n,
        )

    def line(self, key, mat, pts, r=0.002, n=7, closed=False):
        pts = np.asarray(pts)
        rows = []
        for i, p in enumerate(pts):
            d = unit(
                pts[(i + 1) % len(pts) if closed else min(i + 1, len(pts) - 1)]
                - pts[(i - 1) if closed else max(i - 1, 0)]
            )
            if i == 0:
                axis = np.eye(3)[np.argmin(abs(d))]
                hint = unit(np.cross(d, axis))
            h = unit(np.cross(d, hint))
            hint = unit(np.cross(h, d))
            ri = r if np.ndim(r) == 0 else r[i]
            rows.append([p + ri * (hint * cos(tau * k / n) + h * sin(tau * k / n)) for k in range(n)])
        if closed:
            rows.append(rows[0])
        self.sheet(key, mat, rows, reverse=True, cap=not closed)

    def loop(self, key, mat, x, y, z, u, v, r, n=40):
        self.line(
            key,
            mat,
            [(x + u * cos(a * tau / n), y + v * sin(a * tau / n), z) for a in range(n)],
            r,
            closed=True,
        )

    def ribbon(self, key, mat, edges, bend=0.0, m=5):
        rows = []
        for left, right in edges:
            row = []
            for u in np.linspace(0, 1, m):
                p = blend(left, right, u)
                p[2] += bend * sin(u * pi)
                row.append(p)
            rows.append(row)
        self.sheet(key, mat, rows, closed=False)

    def box(self, key, mat, c, d, rot=0):
        x, y, z = c
        length, h, w = arr(d) / 2
        t = []
        for i in (-1, 1):
            for j in (-1, 1):
                for k in (-1, 1):
                    t.append(
                        (
                            x + i * length * cos(rot) + k * w * sin(rot),
                            y + j * h,
                            z - i * length * sin(rot) + k * w * cos(rot),
                        )
                    )
        for a, b, c, d in [
            (0, 1, 3, 2),
            (4, 6, 7, 5),
            (0, 4, 5, 1),
            (2, 3, 7, 6),
            (0, 2, 6, 4),
            (1, 5, 7, 3),
        ]:
            self.push(key, mat, [t[a], t[b], t[c], t[d]], [(0, 1, 2), (0, 2, 3)])


def spline(rows, n=4):
    rows = np.array(rows)
    p = [rows[0]]
    for j, (a, b) in enumerate(zip(rows, rows[1:])):
        m = rows[max(j - 1, 0)]
        c = rows[min(j + 2, len(rows) - 1)]
        for i in range(1, n + 1):
            u = i / n
            v = 0.5 * (
                2 * a
                + (-m + b) * u
                + (2 * m - 5 * a + 4 * b - c) * u * u
                + (-m + 3 * a - 3 * b + c) * u * u * u
            )
            p.append(v)
    return np.array(p)


class Profile:
    def __init__(self, source, part=0):
        v = source.positions(material=part)
        t = source.triangles(material=part)
        self.p, self.q, self.r = v[t.T]
        self.lo = v[t].min(1)
        self.hi = v[t].max(1)

    def cast(self, x, y, fallback=0.0, far=False, cap=100):
        # Cast along Z in the actor's bind space onto a projected garment shell
        mask = (self.lo[:, 0] <= x) & (self.hi[:, 0] >= x) & (self.lo[:, 1] <= y) & (self.hi[:, 1] >= y)
        a, b, c = self.p[mask], self.q[mask], self.r[mask]
        if not len(a):
            return fallback
        d = b - a
        e = c - a
        den = d[:, 0] * e[:, 1] - e[:, 0] * d[:, 1]
        den[abs(den) < 1e-10] = np.nan
        u = ((x - a[:, 0]) * e[:, 1] - e[:, 0] * (y - a[:, 1])) / den
        v = ((y - a[:, 1]) * d[:, 0] - d[:, 1] * (x - a[:, 0])) / den
        z = a[:, 2] + d[:, 2] * u + e[:, 2] * v
        hits = z[(u >= -1e-7) & (v >= -1e-7) & (u + v <= 1.0000001) & (z <= cap)]
        return (float(min(hits)) if far else float(max(hits))) if len(hits) else fallback

    def project(self, p, extra=0.003):
        return [(x, y, self.cast(x, y) + extra) for x, y in p]


def materials(s):
    for mat, name, rough, metal in [
        ("gold", "DBAA51", 0.242, 0.754),
        ("silver", "E3D8C7", 0.291, 0.757),
        ("blued steel", "222328", 0.353, 0.553),
        ("ruby", "91122F", 0.21, 0.172),
        ("jade", "076960", 0.187, 0.17),
        ("pearl", "FFF4DB", 0.221, 0.18),
        ("glacé gloves", "F6EAD4", 0.56, 0.01),
        ("velvet", "72172E", 0.622, 0.025),
        ("garnet", "A11E38", 0.48, 0.061),
        ("burgundy binding", "511524", 0.452, 0.023),
        ("cordovan", "471D24", 0.337, 0.04),
        ("patent", "282228", 0.253, 0.12),
        ("hose", "896159", 0.624, 0.0),
        ("ivory silk", "ECE2CE", 0.48, 0.033),
        ("gold thread", "C59955", 0.432, 0.38),
    ]:
        s.outside(mat, name, rough, metal)


def ring(s, key, m, c, u, v, r=0.002, n=60):
    x, y, z = c
    s.line(
        key, m, [(x + u * sin(a * tau / n), y, z + v * cos(a * tau / n)) for a in range(n)], r, closed=True
    )


def loft(s, key, m, path, axis=(0, 0, 1), n=24, shade=0.025, fold=0.0):
    # Path columns: centre, width radius, depth radius. Cross-section follows tangent.
    rows = []
    c = []
    for j, row in enumerate(path):
        p = arr(row[:3])
        w, d = row[3:]
        vec = unit(arr(path[min(len(path) - 1, j + 1)][:3]) - arr(path[max(0, j - 1)][:3]))
        right = unit(np.cross(vec, arr(axis)))
        up = np.cross(right, vec)
        pts = []
        tints = []
        for i in range(n):
            a = tau * i / n
            scale = 1 + fold * (sin(12 * a) + 0.25 * cos(a * 24))
            pts.append(p + scale * (w * right * sin(a) + d * up * cos(a)))
            tints.append(0.96 + shade * cos(a * 5))
        rows.append(pts)
        c.append(tints)
    s.sheet(key, m, rows, c, cap=True)


def pin(s, key, x, y, z, r=0.018):
    s.bead(key, "gold", (x, y, z), (r, r * 1.13, r * 0.36), 22)
    s.bead(key, "ruby", (x, y, z + r * 0.28), (r * 0.652, r * 0.83, r * 0.335), 20)
    for k in range(12):
        a = k * pi / 6
        s.bead(key, "pearl", (x + r * 0.94 * cos(a), y + r * sin(a), z + r * 0.21), r * 0.122, 7, 5)
