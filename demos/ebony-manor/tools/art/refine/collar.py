"""礼服和制服领口。以原装 GLB 的毫米尺寸放样，沿用各自的材料、骨架与上领圈。
四个输入均来自 tools/company/bind.py 的 --base-rig，来源与许可见 licenses/CREDITS.md。
"""
import hashlib
import json
import struct
from math import pi

import numpy as np

from .butler import Rig, unit


BASE = {
    "doctor": "3c75f713c7a51f6ba328432c8d99646402b57c4455e3315222f16166e4abcd36",
    "merchant": "bacae80dec0bb61639971c4d959aac3589afdb60014c542ea95e0e80b1c40209",
    "host": "e5e0a4017af4d06b9756ee6efde56d069cdf52259dc5e73fec812b53d15b8709",
    "nurse": "f98e27e0c2ef2df08dffb5476ed49c39e711c900747fdea8e70a43db1c90ac35",
}


class Suit(Rig):
    def __init__(self, raw):
        size, = struct.unpack_from("<I", raw, 12)
        self.doc = json.loads(raw[20:20 + size])
        data = raw[28 + size:]
        self.blocks = [data[v["byteOffset"]:v["byteOffset"] + v["byteLength"]]
                       for v in self.doc["bufferViews"]]
        self.parts = self.doc["meshes"][0]["primitives"]

    def move_pin(self, part, z):
        """原来的领带夹、领扣带着底座随领面一同前后进退。"""
        pts = self.positions(part).copy()
        pts[:144, 2] += z * .001
        self.put(self.parts[part]["attributes"]["POSITION"], pts)

    def sew(self, part, remove, pieces):
        """替换前段图元，保留同材质的袖口、花针与纽扣。新裁片随胸骨运动。"""
        p = self.parts[part]
        faces = self.array(p["indices"]).reshape(-1, 3).astype(int) - remove
        faces = [faces[(faces >= 0).all(1)]]
        offset = len(self.positions(part)) - remove
        points = []
        for grid, loop in pieces:
            m, n, _ = grid.shape
            ids = np.arange(m * n).reshape(m, n) + offset
            right = np.roll(ids, -1, axis=1)
            quad = np.stack((ids[:-1], right[:-1], right[1:], ids[1:]), axis=2)
            if not loop:
                quad = quad[:, :-1]
            faces.append(quad.reshape(-1, 4)[:, [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3))
            offset += m * n
            points.append(grid.reshape(-1, 3))
        self.put(p["indices"], np.vstack(faces).reshape(-1, 1))
        pts = np.vstack(points)
        count = len(pts)
        f = np.vstack(faces[1:]) - (offset - count)
        normals = np.zeros_like(pts)
        a, b, c = pts[f].transpose(1, 0, 2)
        face_normals = unit(np.cross(b - a, c - a))
        for col in f.T:
            np.add.at(normals, col, face_normals)
        values = dict(POSITION=pts * .001, NORMAL=unit(normals),
                      TEXCOORD_0=np.tile([0, 1], (count, 1)),
                      COLOR_0=np.full((count, 4), 65535),
                      JOINTS_0=np.tile([1, 0, 2, 3], (count, 1)),
                      WEIGHTS_0=np.tile([1., 0., 0., 0.], (count, 1)))
        for tag, index in p["attributes"].items():
            self.put(index, np.vstack((self.array(index)[remove:], values[tag])))


def lining(grid, thickness):
    """边缘翻入下层织物。正面和厚度方向分置法线，保留清晰折角。"""
    path = np.vstack((grid[0, :-1], grid[:-1, -1], grid[-1, :0:-1], grid[:0:-1, 0]))
    back = path - [0, 0, thickness]
    return [(grid, False), (np.stack((back, path)), True)]


def front(profile, x=0., n=24):
    # 高度、半宽、中部深度、边缘深度。
    y, w, z, edge = np.asarray(profile, float).T[:, :, None]
    a = np.linspace(-1., 1., n + 1)
    return np.stack((x + w * a, y + 0 * a, z + (edge - z) * a ** 2), axis=2)


def nape(suit, name):
    # 后颈开口在转头、仰卧时会越出上领。将切口内收至衣领下，保留原头部顶点和形态键序号。
    part = suit.doc["meshes"][1]["primitives"][0]
    attr = part["attributes"]["POSITION"]
    p = suit.array(attr).copy()
    f = suit.array(part["indices"]).reshape(-1, 3)
    _, weld = np.unique(np.round(p * 100000), axis=0, return_inverse=True)
    edges = np.stack((f, np.roll(f, -1, axis=1)), axis=2).reshape(-1, 2)
    _, i, counts = np.unique(np.sort(weld[edges]), axis=0, return_index=True, return_counts=True)
    cut = np.isin(weld, weld[edges[i[counts == 1]]])
    y = {"doctor": 1.54, "merchant": 1.48, "host": 1.555, "nurse": 1.40}[name]
    cut &= p[:, 1] < y + .06
    p[cut, 1] -= np.clip(p[cut, 1] - y + .041, 0, .08)
    p[cut, 0] *= .93
    if name == "nurse":
        # 护士颈骨支点偏高。只在衣领高度以内逐渐转给胸骨，仰头时颈根留在领内。
        p[cut, 2] *= .82
        w = np.clip((p[:, 1] - 1.38) / .058, 0., 1.)
        w = w * w * (3 - 2*w)
        idx = part["attributes"]["WEIGHTS_0"]
        weights = suit.array(idx).copy()
        weights[:, 0] = w
        weights[:, 2] = 1 - w
        suit.put(idx, weights)
    suit.put(attr, p)


def shirt(suit, name):
    part = 1 if name == "doctor" else 2
    size = 48 if name == "nurse" else 56
    rim = suit.positions(part)[:size * 8].reshape(8, size, 3).astype(float) * 1000
    if name == "nurse":
        rim[:2, :, 2] -= np.maximum(0, rim[:2, :, 2] - 27) * .10
        # 领圈向下收进衬衫。前方平滑延长到水手领下缘。
        inside = rim[0].copy()
        inside[:, 1] -= 21
        inside[:, 2] += 2
        bib = front([(1280, 3, 160, 158), (1298, 24, 149, 144), (1312, 36, 137, 133),
                     (1325, 57, 125, 119), (1340, 65, 114, 104), (1355, 59, 107, 82),
                     (1371, 48, 97, 64)], -1)
        suit.sew(part, 420, [(np.concatenate((inside[None], rim)), True)] + lining(bib, 9))
        for pin in (3, 4):
            suit.move_pin(pin, -20)
        return

    # 将下缘收进衬衫，避免上领圈和胸片间留空。
    x = rim[0, 0, 0]
    rim[0, :, 2] -= np.maximum(0, rim[0, :, 2] - rim[0, 14, 2]) * .125
    if name == "host":
        # 收起礼服原深领内侧凸起的尖角。
        main = suit.positions(0).copy()
        pull = np.clip((main[:, 1] - 1.50) / .044, 0., 1.)
        main[:, 1] -= .024 * pull ** 2
        suit.put(suit.parts[0]["attributes"]["POSITION"], main)
    profiles = {
        "doctor": [(1070, 60, 193, 189), (1155, 72, 205, 198), (1230, 72, 195, 190), (1310, 76, 184, 181),
                   (1350, 79, 171, 171), (1400, 81, 150, 144), (1440, 79, 135, 123),
                   (1470, 77, 128, 99), (1496, 74, 124, 72), (1514, 64, 102, 59)],
        "merchant": [(1138, 6, 238, 238), (1180, 33, 230, 230), (1210, 40, 226, 223), (1260, 51, 214, 205),
                     (1305, 64, 195, 178), (1345, 72, 171, 148), (1380, 79, 151, 117),
                     (1420, 79, 133, 85), (1445, 66, 123, 70), (1458, 52, 102, 58)],
        "host": [(1120, 46, 176, 153), (1190, 61, 172, 156), (1305, 68, 165, 158),
                 (1380, 79, 145, 139), (1415, 68, 135, 119),
                 (1455, 74, 120, 94), (1490, 76, 113, 75), (1511, 65, 104, 57),
                 (1534, 54, 84, 40)],
    }
    pieces = [(rim, True)] + lining(front(profiles[name], x), 15)
    # 领尖沿上领圈的弧面折出，内沿搭在领带结两侧，尖端靠住胸片。
    y = {"doctor": 1540, "merchant": 1480, "host": 1555}[name]
    z = {"doctor": 0, "merchant": 2, "host": -22}[name]
    for side in (-1, 1):
        rows = []
        for h, a, b, front_z, back_z, bow in [
            (-98, 46, 47, 138, 138, 0), (-86, 36, 57, 144, 136, 1),
            (-69, 23, 67, 148, 117, 4), (-45, 13, 76, 147, 93, 9),
            (-26, 7, 78, 144, 69, 14), (-16, 4, 76, 137, 60, 14),
            (-10, 3, 73, 132, 54, 15)]:
            u = np.linspace(0., 1., 17)
            d = front_z * (1 - u) + back_z * u + bow * np.sin(pi * u)
            rows.append(np.stack([x + side * (a + (b-a)*u), y + h - 6*u, z + d], axis=1))
        # 翻领最上端共用领圈上的一段弧长。收拢处只留一道细缝。
        a = np.linspace(.1, 12., len(u))
        ring = rim[3, (np.arange(13) * side) % 56]
        fold = np.stack([np.interp(a, np.arange(13), dim) for dim in ring.T], axis=1)
        rows.append(rows[-1] * .4 + fold * .6 + [0, 1, 2])
        rows.append(fold)
        pieces += lining(np.asarray(rows)[:, ::side], 5)
    suit.sew(part, 664 if name == "doctor" else 574, pieces)


def necktie(suit, doctor):
    # 带身贴胸前弧面。结头以环形截面收束，在压褶下藏入带身。
    part = 2 if doctor else 3
    if doctor:
        profile = [(1225, 2, 203, 203), (1250, 26, 202, 198), (1300, 27, 194, 190),
                   (1350, 25, 180, 176), (1400, 22, 160, 155), (1440, 18, 147, 143),
                   (1470, 12, 147, 142)]
        y = 1507
    else:
        profile = [(1177, 2, 234, 234), (1200, 25, 236, 230), (1250, 27, 225, 220),
                   (1300, 25, 206, 199), (1340, 22, 185, 178), (1380, 19, 160, 154),
                   (1415, 13, 151, 145)]
        y = 1447
    tie = front(profile, -3)
    angle = np.arange(36) * pi / 18
    rows = []
    for h, w, r, z in [(-50, 10, 5, 146), (-46, 14, 11, 147), (-35, 18, 15, 147),
                       (-15, 24, 16, 145), (-5, 22, 14, 142), (-1, 17, 10, 140),
                       (1, 10, 6, 137), (2, 1, 1, 135)]:
        rows.append(np.stack((-3 + w * np.sin(angle), y + h + 2*np.cos(angle),
                              z + 5 + r * np.cos(angle)), axis=1))
    suit.sew(part, 108, lining(tie, 8) + [(np.asarray(rows), True)])
    if not doctor:
        suit.move_pin(part + 1, -1)


def bowtie(suit):
    # 两侧各一圈缎带。折回后在结心下合拢，外缘随回折自然形成厚度。
    pieces = []
    for side in (-1, 1):
        t = np.arange(40)[:, None] * pi / 20
        u = np.linspace(-1., 1., 17)
        f = .5 * (1 - np.cos(t))
        x = 1 + side * (2 + 60*f - 3*f*u*u)
        y = 1488 + (10 + 17*f)*u - 3*f
        z = 144 - 15*f + 12*np.sin(t) + 3*np.cos(2*pi*u)*(1 - f)
        pieces.append((np.stack((x, y, z), axis=2).transpose(1, 0, 2)[:, ::side], True))
    angle = np.arange(32) * pi / 16
    rows = []
    for h, w, d in [(-17, 1, 1), (-16, 7, 6), (-14, 13, 10), (-7, 15, 13),
                    (8, 15, 13), (14, 13, 10), (16, 7, 6), (17, 1, 1)]:
        rows.append(np.stack([1 + w*np.sin(angle), 1488 + h + 0*angle, 154 + d*np.cos(angle)], axis=1))
    suit.sew(3, 468, pieces + [(np.asarray(rows), True)])
    p = suit.positions(4).copy()
    p[:144] += [0, .008, 0]
    suit.put(suit.parts[4]["attributes"]["POSITION"], p)


def refine(name: str, raw: bytes) -> bytes:
    if hashlib.sha256(raw).hexdigest() != BASE[name]:
        raise ValueError(f"需要原版 {name}_rig.glb 或 --base-rig 输出")
    suit = Suit(raw)
    nape(suit, name)
    shirt(suit, name)
    if name == "host":
        bowtie(suit)
    elif name != "nurse":
        necktie(suit, name == "doctor")
    return suit.encode()
