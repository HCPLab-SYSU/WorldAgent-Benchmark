"""在已绑定侦探上重做提箱手套、皮件、眼镜及服装细节。自制几何，沿用项目既有角色与材质许可。

仓库根目录，Python 3.11+ 和 NumPy。默认就地重做，传 --source PATH --out PATH 可另存。
    python tools/hero/bind.py                 # 从静态造型完整绑定时已自动执行精修
    python tools/art/refine/detective.py
所有尺寸均为原始 Y 向上的绑定空间毫米。只给新表面配重，原脸、发片、形态键和关节均不重导。
"""

import argparse
import sys
from collections import defaultdict
from math import cos, pi, sin, tau
from pathlib import Path

import numpy as np

TOOLS = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(TOOLS))
from art.leading.kit import Costume, Profile, norm, spline, unit
from art.refine import left_hand
from face.bind import combine, split
from hero.bind import CENTRES, INDEX, skin_arrays

SOURCE = TOOLS.parent / "game/art/people/detective_rig.glb"
BRASS = "Buckle"
EDGE = "Burnished edge"
GLOVE = "Chestnut gloves"
DARK = "blued steel"
RIM = "Oxidized rim"
GILT = "Hinge"
STITCH = "Fine seam"
BINDING = "Wool binding"
MARK = "detectiveFinish"
HANDLE = "Fillet"
GRIP = "RCuffGrip.Chestnut gloves"


class Fitting(Costume):
    def __init__(self, raw: bytes):
        self.doc, self.raw = split(raw)
        d = self.doc
        scene = d["scenes"][0]["nodes"]
        # 保留原始流及被替换的索引，重做时先剥离上次追加的表面。
        extras = d.setdefault("extras", {})
        if old := extras.pop(MARK, None):
            if len(self.raw) != old["end"]:
                raise ValueError("此后有其他工具更改过绑定文件，请先从原造型重新绑定")
            del self.raw[old["size"]:]
            for k, n in old["counts"].items():
                del d[k][n:]
            del scene[old["roots"]:]
            for k, m in old["original"].items():
                d["meshes"][int(k)] = m
        names = [d["nodes"][i]["name"] for i in d["skins"][0]["joints"]]
        if names != list(INDEX) or d["skins"][0]["name"] != "Detective":
            raise ValueError("请使用 tools/hero/bind.py 输出的侦探")
        self.batch = defaultdict(lambda: [[], [], []])
        self.materials = {m["name"]: i for i, m in enumerate(d["materials"])}
        self.parts = {n["name"]: n["mesh"] for n in d["nodes"] if "mesh" in n}
        self.record = extras[MARK] = {
            "size": len(self.raw), "roots": len(scene),
            "counts": {k: len(d[k]) for k in ("nodes", "meshes", "materials", "accessors", "bufferViews")},
            "original": {str(self.parts[n]): d["meshes"][self.parts[n]]
                         for n in ("Tailoring", HANDLE, GRIP, left_hand.SLEEVE)},
        }

    def finish(self) -> bytes:
        d = self.doc
        # 原手套材质单独覆盖左右掌。两只新手套分别回填到原裁片与握把节点。
        body = self.parts["Tailoring"]
        m = d["meshes"][body]
        palm = m["primitives"][1]
        f = self.triangles(material=1)
        joints = self.array(palm["attributes"]["JOINTS_0"])[f, 0]
        if palm["material"] != self.materials[GLOVE] or not np.all(joints == joints[:, :1]):
            raise ValueError("原右手不再是独立裁片")
        if set(joints[:, 0]) != {INDEX["LCuff"], INDEX["RCuff"]}:
            raise ValueError("没有分开的左右手")

        batches = defaultdict(list)
        for (owner, material), (points, faces, shade) in self.batch.items():
            p, f = np.asarray(points, float) * .001, np.asarray(faces, int)
            n = norm(p, f)
            if not np.isfinite(p).all() or np.min(np.linalg.norm(n, axis=1)) < .99:
                raise ValueError((owner, material, "网格法线异常"))
            dynamic = owner in ("Coat", "RShoe", "LShoe")
            bone = {GRIP: "RCuff", HANDLE: "Case"}.get(owner, owner)
            j, w = skin_arrays(p, np.zeros(len(p), bool), None if dynamic else bone)
            # 把手有柔性，握紧段随手掌，两边渐变至独立摆动的箱体。
            if owner == HANDLE and material == EDGE:
                hold = np.clip((p[:, 1] - .756) / .070, 0., 1.)
                j[:, 1] = INDEX["RCuff"]
                w[:, 0], w[:, 1] = 1 - hold, hold
            attrs = {
                "POSITION": self.acc(p, bounds=True), "NORMAL": self.acc(n),
                "JOINTS_0": self.acc(j, 5123, "VEC4"), "WEIGHTS_0": self.acc(w, 5126, "VEC4"),
            }
            if not np.allclose(shade, 1.):
                rgb = np.repeat(np.asarray(shade)[:, None], 3, axis=1)
                attrs["COLOR_0"] = self.acc(np.rint(np.c_[rgb, np.ones(len(p))]*255), 5121, "VEC4")
            batches[owner].append(dict(attributes=attrs, material=self.materials[material],
                                       indices=self.acc(f.ravel(), 5125 if len(p) > 65535 else 5123, "SCALAR")))
        for owner, primitives in batches.items():
            if owner == "LCuff":
                prims = list(m["primitives"])
                prims[1] = primitives[0]
                prims.extend(primitives[1:])
                d["meshes"][body] = dict(m, primitives=prims)
            elif owner in (HANDLE, GRIP):
                d["meshes"][self.parts[owner]] = dict(primitives=primitives)
            else:
                d["scenes"][0]["nodes"].append(len(d["nodes"]))
                d["nodes"].append(dict(name=owner + "Details", mesh=len(d["meshes"]), skin=0))
                d["meshes"].append(dict(primitives=primitives))
        self.record["end"] = len(self.raw)
        return combine(d, self.raw)


def spectacles(s):
    # 由已有镜圈的 48 段中心线收出微凸玻璃。镜片内侧留出瞳孔、眼睑运动空间。
    glass = s.outside("Crown glass", "BCCFD0", .19)
    mat = s.doc["materials"][s.materials[glass]]
    mat.update(alphaMode="BLEND", doubleSided=False)
    mat["pbrMetallicRoughness"]["baseColorFactor"][3] = .022
    for i in (32, 36):
        ring = s.positions(i).reshape(-1, 8, 3)[:-1].mean(1) * 1000
        center = ring.mean(0)
        normal = unit(np.cross(ring[0] - center, ring[12] - center))
        rows = [center + (ring - center) * r + normal * 1.65 * (1 - r*r) for r in (.99, .7, .36, .05)]
        s.sheet("Head", glass, rows)
        s.push("Head", glass, rows[-1], [(0, i, i+1) for i in range(1, len(ring)-1)])
        s.line("Head", RIM, ring * .961 + .039 * center - normal * .35, .58, 5, closed=True)
        # 铰链套在原镜腿转角上，两圈包边与横销分开。
        arm = s.positions(i+2).reshape(-1, 8, 3).mean(1) * 1000
        corner = arm[1]
        direction = unit(arm[2] - corner)
        s.line("Head", RIM, [corner + t*direction for t in (0, 1, 11, 16)], [2, 2.55, 2.34, 1.63], 10)
        for t in (2, 10):
            s.line("Head", GILT, [corner + u*direction for u in (t-.52, t+.52)], 2.66, 10)
        s.line("Head", GILT, [corner + [0, t, 0] for t in (-3.2, -2.7, 2.7, 3.2)], [1.8, 2.25, 2.25, 1.8], 10)
        s.bead("Head", DARK, corner + [0, 3.2, 0], (.98, .35, .98), 8, 4)
        s.line("Head", "Horn", spline([arm[2]*.48 + arm[3]*.52, arm[3], arm[4]], 5), 2.2, 8)
    # 额角透明发片后留了一小块透光处，沿卷发内侧压一层深色发束。
    hair = s.outside("Temple hair", "29190F", .84)
    for i in range(7):
        lock = spline([(-59-i, 1808, 90-i, 1.2), (-57-i, 1826, 98-i, 3.4),
                       (-55-i, 1840, 100-i, 3.5), (-55-i, 1855, 96-i, 2.7),
                       (-60-i, 1866, 85-i, .8)], 3)
        s.line("Head", hair, lock[:, :3], lock[:, 3], 6)
    for x, z, side in ((6, 137, -1), (23, 135, 1)):
        pad = [x+side*1.8, 1779, z-12 if side < 0 else z-15]
        s.line("Head", GILT, spline([(x, 1785, z), (x+side*3, 1783, z-5), pad]), .83)
        s.bead("Head", RIM, pad, (1.7, 4.6, 2.4), 10, 6)


def gloves(s):
    # 原袖口向手背逐渐收窄。四指分别从掌骨到指尖变径，握把轴与 Case 关节重合。
    palm = spline([
        (837, 15, 32, -291, 187), (843, 24, 43, -291, 188), (851, 28, 48, -291, 188),
        (862, 29, 48, -290, 185), (875, 30, 44, -287, 178),
        (891, 34, 41, -286, 169), (922, 37, 42, -290, 150),
    ], 3)
    s.lathe(GRIP, GLOVE, palm, 24)
    for i, (z, r, dy) in enumerate(((219, 11.6, 2), (197, 11.9, -1), (176, 10.9, 0), (157, 9.6, 3))):
        bend = i - 1.5
        finger = spline([
            (-297, 862, z - bend*3, r*.65), (-304, 852+dy, z-bend*1.8, r*1.10),
            (-309, 840+dy, z, r), (-310, 828+dy, z-.6, r*.93),
            (-309, 819+dy, z-1, r*.97), (-302, 809+dy, z-1.4, r*.92),
            (-292, 805+dy, z-1.7, r*.89), (-282, 805+dy, z-2.2, r*.88),
            (-273, 809+dy, z-2.5, r*.83), (-268, 817+dy, z-3, r*.76),
            (-267, 823+dy-i, z-3, r*.5), (-267, 825+dy-i, z-3, 1),
        ], 2)
        s.line(GRIP, GLOVE, finger[:, :3], finger[:, 3], 12)
        # 指节外侧的皮革褶边。
        for y in (828+dy, 832+dy):
            s.line(GRIP, EDGE, [(-310-r*.92*cos(a), y+.6*cos(a), z-.5+r*.92*sin(a))
                                for a in np.linspace(-.68, .68, 6)], .47, 5)
    thumb = spline([
        (-281, 875, 205, 13), (-268, 859, 218, 17), (-261, 845, 218, 15),
        (-259, 836, 209, 13), (-260, 832, 194, 12), (-261, 828, 184, 10),
        (-262, 827, 179, 6), (-263, 827, 177, 1),
    ], 3)
    s.line(GRIP, GLOVE, thumb[:, :3], thumb[:, 3], 14)
    for offset in (-19, 0, 19):
        path = [(x - w*np.sqrt(1-(offset/d)**2), h, z + offset) for h, w, d, x, z in palm[4:-2]]
        s.line(GRIP, EDGE, path, 1.15, 6)


def luggage(s):
    # 圆弧把手下端接原有座钉。横杆沿手套掌心弯曲，端头收进金属套圈。
    handle = spline([
        (-291, 744, 102, 10), (-291, 771, 102, 10), (-290, 802, 104, 10),
        (-289, 816, 111, 10.5), (-287, 824, 126, 11), (-287, 826, 150, 12),
        (-287, 826, 213, 12), (-287, 824, 240, 11), (-289, 816, 255, 10.5),
        (-290, 802, 262, 10), (-291, 771, 264, 10), (-291, 744, 264, 10),
    ], 4)
    s.line(HANDLE, EDGE, handle[:, :3], handle[:, 3], 16)
    for k in (-1, 1):
        z = 183 + k*81
        s.lathe(HANDLE, BRASS, [(y, r, r, -291, z) for y, r in
                                 [(747, 12), (754, 14), (761, 12), (771, 11), (773, 10)]], 16)
        for y in (756, 768):
            s.lathe(HANDLE, RIM, [(y-1, 12.7, 12.7, -291, z), (y+1, 12.7, 12.7, -291, z)], 14)
        s.bead(HANDLE, DARK, (-303, 762, z), (2.5, 3.8, 3.8), 10, 6)
        z = 183 + k*147
        # 搭扣两侧的铰链和铆钉。两条固定皮带沿着各自的折角缝合。
        for y in (567, 616):
            s.line("Case", BRASS, [(-390, y, z+v) for v in (-17, -15, 15, 17)], [3, 4, 4, 3], 10)
            for u in (-9, 9):
                s.line("Case", RIM, [(-390, y, z+u-1), (-390, y, z+u+1)], 4.2, 8)
        for u in (-11, 11):
            for lo, hi in ((406, 563), (622, 722)):
                s.line("Case", "Thread", [(-381, y, z+u) for y in (lo, hi)], .72, 5)
            s.line("Case", "Thread", [(x, 733, z+u) for x in (-362, -220)], .72, 5)
        # 侧面皮革内衬、夹层线与包角铆钉。
        z = 183 + k*237
        for x in (-338, -244):
            s.line("Case", "Grain", [(x, y, z) for y in (422, 702)], 2.6, 7)
            for y in (410, 713):
                s.bead("Case", RIM, (x, y, z+k*2), (5.3, 5.3, 1.4), 10, 6)
                s.bead("Case", BRASS, (x, y, z+k*3), (3.3, 3.3, 2), 10, 6)
        for y in (571, 580):
            s.line("Case", "Grain", [(x, y, z) for x in (-353, -230)], 2.3, 7)
        # 边角钉在正面有一片向内延伸的舌片。
        for y in (410, 711):
            s.bead("Case", BRASS, (-370, y, 183+k*210), (6, 10, 15), 12, 7)
            s.bead("Case", RIM, (-375, y, 183+k*205), (2.6, 4, 4), 10, 5)


def projection(faces):
    profile = Profile.__new__(Profile)
    profile.p, profile.q, profile.r = faces.transpose(1, 0, 2)
    profile.lo, profile.hi = faces.min(1), faces.max(1)
    return profile


def shoes(s):
    # 左右鞋的朝向和宽度均不对称，将局部鞋楦向下投射到原鞋面。
    welt = s.outside("Stacked leather", "392721", .51)
    wax = s.outside("Waxed lace", "211C1C", .41)
    vertices = s.positions() * 1000
    faces = s.triangles()
    for bone, angle in (("RShoe", -.292), ("LShoe", .27)):
        origin = np.array(CENTRES[bone]) * 1000
        origin[1] = 0
        basis = np.array([[cos(angle), 0, -sin(angle)], [sin(angle), 0, cos(angle)], [0, 1, 0]])
        p = (vertices - origin) @ basis.T
        foot = p[faces]
        foot = foot[np.all((foot[:, :, 2] < 250) & (np.abs(foot[:, :, 0]) < 120), axis=1)]
        profile = projection(foot)

        def surface(x, z, rise=1):
            y = profile.cast(x, z, fallback=-1, cap=188)
            if y < 0:
                raise ValueError((bone, x, z, "鞋面失去贴合"))
            return origin + [x, z, y+rise] @ basis

        # 由鞋帮截线放出沿条，鞋头随鞋底翘起。
        rim = []
        for a in np.linspace(0, tau, 66, endpoint=False):
            ray = unit(np.array([61*sin(a), 177*cos(a), 0]))
            cross = np.array([[ray[1], -ray[0], 0], [0, 0, 1], ray])
            section = projection((foot - [0, 88, 0]) @ cross.T)
            distance = section.cast(0, 21, fallback=-1, cap=210)
            if distance < 1:
                raise ValueError((bone, a, "鞋帮截线缺失"))
            x, z, _ = [0, 88, 0] + distance * ray
            rim.append(origin + [x, z, 21 + max(0, z-212)*.16] @ basis)
        s.line(bone, welt, rim, 3.9, 8, closed=True)
        s.line(bone, wax, np.array(rim)+[0, 4, 0], 1.5, 6, closed=True)
        # 双道鞋头线，鞋舌压边与交叉蜡绳。
        for shift, r in ((0, 1.75), (5, .93)):
            line = []
            for a in np.linspace(-pi*.51, pi*.51, 35):
                ray = np.array([sin(a), 0, cos(a)])
                basis_at_toe = np.array([[cos(a), 0, -sin(a)], [0, 1, 0], ray])
                start = np.array([0, 173+shift+12*sin(a)**2, 24])
                toe = projection((foot-start) @ basis_at_toe.T)
                radius = toe.cast(0, 0, fallback=-1)
                if radius < 0:
                    raise ValueError("鞋头截线缺失")
                line.append(origin + (start + (radius+.5)*ray) @ basis)
            s.line(bone, wax, line, r, 6)
        for side in (-1, 1):
            s.line(bone, wax, [surface(side*24, z) for z in np.linspace(78, 151, 18)], 2.5, 7)
            for z in range(87, 149, 15):
                eye = surface(side*17, z, 1.5)
                s.bead(bone, DARK, eye, (4.2, 2.8, 4.2), 9, 5)
                if z > 135:
                    continue
                lace = [surface(side*17*(1-2*u), z+15*u, 3.6+side*1.32*sin(u*pi)) for u in np.linspace(0, 1, 9)]
                s.line(bone, wax, lace, 2, 7)


def overcoat(s):
    fit = Profile(s)

    def back(x, y, ease):
        return [x, y, fit.cast(x*.001, y*.001, far=True)*1000 - ease]

    # 中背褶上紧下松，开衩的暗面在重叠边以内，腰带压在缝线上。
    for start, end in ((470, 1048), (1110, 1314)):
        rows = []
        for y in np.linspace(start, end, 40):
            x = -7 - 15*max(0, (921-y)/451)
            rows.append([back(x+dx, y, z) for dx, z in
                         [(-5, 0), (0, 2.6), (1, 5), (6, 5.2), (12, 3.4), (17, 0)]])
        s.sheet("Coat", "Tobacco wool", rows, closed=False, reverse=True)
        s.line("Coat", BINDING, [r[1] for r in rows], 1.6)
        s.line("Coat", STITCH, [r[3] for r in rows], .73, 5)
    # 半腰带双压线袢，下端折回大衣。
    for k in (-1, 1):
        rows = []
        for y, ease in ((1031, 0), (1035, 4), (1048, 12), (1054, 14), (1106, 14), (1113, 11), (1129, 4), (1132, 0)):
            rows.append([back(k*111 + x, y, ease+1.6*cos(x*pi/26)) for x in (-13, -9, 0, 9, 13)])
        s.sheet("Coat", "Tobacco wool", rows, closed=False, reverse=True)
        for i in (0, 4):
            s.line("Coat", BINDING, [r[i] for r in rows], 1.4)
        for i in (1, 3):
            s.line("Coat", STITCH, [r[i] for r in rows], .85)
        for y in (1039, 1124):
            s.bead("Coat", "Horn", back(k*111, y, 8), (4, 4, 2.6), 10, 6)


def refine(raw: bytes) -> bytes:
    s = Fitting(raw)
    spectacles(s)
    gloves(s)
    left_hand.fit(s, GLOVE, EDGE, BINDING, projection)
    luggage(s)
    shoes(s)
    overcoat(s)
    return s.finish()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=SOURCE)
    parser.add_argument("--out", type=Path)
    args = parser.parse_args()
    path = args.out or args.source
    payload = refine(args.source.read_bytes())
    tmp = path.with_suffix(".glb.part")
    tmp.write_bytes(payload)
    tmp.replace(path)
    print(f"{path}，{len(payload):,} 字节")


if __name__ == "__main__":
    main()
