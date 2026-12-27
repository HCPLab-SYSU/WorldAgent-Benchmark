"""管家礼服与茶具。原版绑定文件来自 0352561，角色及许可见 licenses/CREDITS.md。
新增裁片、手套及器具均由下方曲面生成。只需 Python 3 和 NumPy。
由 tools/company/bind.py 在内存中调用。也可用 --base-rig 的成品独立运行。
"""

import argparse
import copy
import hashlib
import json
from math import pi, sin, cos, tau
from pathlib import Path
import struct

import numpy as np

SOURCE = "d8a45350cb71ed5fc04a6e1d7065d86099fd33e5bb8cc93fd51d958dd396799b"


class Rig:
    """沿用每个原始材质的图元及索引。头部、形态键、骨架、图像块原样保留。"""

    def __init__(self, raw):
        if hashlib.sha256(raw).hexdigest() != SOURCE:
            raise ValueError("输入应为 0352561 的原版 butler_rig.glb")
        size, = struct.unpack_from("<I", raw, 12)
        self.doc = json.loads(raw[20:20 + size])
        data = raw[28 + size:]
        self.blocks = [data[v["byteOffset"]:v["byteOffset"] + v["byteLength"]]
                       for v in self.doc["bufferViews"]]
        self.parts = [m["primitives"][0] for m in self.doc["meshes"]]

    def array(self, index):
        a = self.doc["accessors"][index]
        dtype = {5121: "u1", 5123: "<u2", 5126: "<f4"}[a["componentType"]]
        width = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}[a["type"]]
        return np.frombuffer(self.blocks[a["bufferView"]], dtype).reshape(-1, width)

    def put(self, index, values):
        a = self.doc["accessors"][index]
        old = self.array(index)
        assert values.ndim == 2 and values.shape[1] == old.shape[1]
        if old.dtype.kind == "u":
            assert values.min() >= 0 and values.max() <= np.iinfo(old.dtype).max
        values = values.astype(old.dtype)
        assert np.isfinite(values).all()
        a["count"] = len(values)
        if "min" in a:
            a.update(min=values.min(0).tolist(), max=values.max(0).tolist())
        self.blocks[a["bufferView"]] = values.tobytes()

    def positions(self, i):
        return self.array(self.parts[i]["attributes"]["POSITION"])

    def retain(self, i, keep):
        p = self.parts[i]
        faces = self.array(p["indices"]).reshape(-1, 3)
        ids, remap = np.unique(faces[keep[faces].all(1)], return_inverse=True)
        self.put(p["indices"], remap.reshape(-1, 1))
        for k in p["attributes"].values():
            self.put(k, self.array(k)[ids])

    def encode(self) -> bytes:
        body = bytearray()
        for view, block in zip(self.doc["bufferViews"], self.blocks):
            view.update(byteOffset=len(body), byteLength=len(block))
            body.extend(block)
            body.extend(bytes(-len(body) % 4))
        self.doc["buffers"][0]["byteLength"] = len(body)
        head = json.dumps(self.doc, separators=(",", ":")).encode()
        head += b" " * (-len(head) % 4)
        return (struct.pack("<4sIII4s", b"glTF", 2, 28 + len(head) + len(body),
                                     len(head), b"JSON") + head +
                         struct.pack("<I4s", len(body), b"BIN\0") + body)


def unit(v):
    return v / np.maximum(np.linalg.norm(v, axis=-1, keepdims=True), 1e-14)


class Piece:
    def __init__(self):
        self.xyz, self.faces, self.colors = [], [], []

    def sheet(self, rows, flip=False, loop=True, shade=1.):
        grid = np.asarray(rows)
        m, n, _ = grid.shape
        ids = np.arange(m * n).reshape(m, n) + len(self.xyz)
        edge = np.roll(ids, -1, axis=1)
        quad = np.stack([ids[:-1], ids[1:], edge[1:], edge[:-1]], axis=-1)
        if not loop:
            quad = quad[:, :-1]
        f = quad.reshape(-1, 4)[:, [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3)
        self.faces.extend(f[:, ::-1] if flip else f)
        self.xyz.extend(grid.reshape(-1, 3))
        self.colors.extend(np.broadcast_to(shade, (m, n)).ravel())

    def cap(self, start, n, point, flip=False):
        idx = np.arange(start, start+n)
        faces = np.stack([idx, np.roll(idx, -1), np.full(n, len(self.xyz))], axis=1)
        self.faces.extend(faces[:, ::-1] if flip else faces)
        self.xyz.append(point)
        self.colors.append(1.)

    def turn(self, x, z, rows, n=48, flutes=0):
        # 各截面为半径、高度、可选的压花深度，单位米。
        start = len(self.xyz)
        self.sheet([[(x + (r + sum(d) * cos(flutes * a)) * cos(a), h,
                      z + (r + sum(d) * cos(flutes * a)) * sin(a))
                     for a in np.arange(n) * tau / n] for r, h, *d in rows])
        end = len(self.xyz) - n
        if rows[0][0] < .0001:
            self.cap(start, n, [x, rows[0][1], z])
        if rows[-1][0] < .0001:
            self.cap(end, n, [x, rows[-1][1], z], True)

    def band(self, x, z, r, h, width, depth=None, n=48):
        depth = depth or width
        self.turn(x, z, [(r + width * cos(a), h + depth * sin(a))
                         for a in np.linspace(0., tau, 9)], n)

    def cord(self, points, radius, n=9):
        p = np.asarray(points)
        tangent = unit(np.gradient(p, axis=0))
        u = unit(np.cross(tangent, [0, 0, 1]))
        v = np.cross(tangent, u)
        a = np.arange(n)[None, :, None] * tau / n
        self.sheet(p[:, None] + np.asarray(radius).reshape(-1, 1, 1) *
                   (u[:, None] * np.cos(a) + v[:, None] * np.sin(a)), flip=True)

    def sew(self, rig, i, append=False, bone=1):
        p = rig.parts[i]
        attrs = p["attributes"]
        pts, f = np.asarray(self.xyz), np.asarray(self.faces)
        a, b, c = pts[f].transpose(1, 0, 2)
        normal = np.zeros_like(pts)
        fn = unit(np.cross(b - a, c - a))
        for col in f.T:
            np.add.at(normal, col, fn)
        normal = unit(normal)
        assert np.min(np.linalg.norm(normal, axis=1)) > .999
        k = len(pts)
        color = np.rint(np.c_[np.repeat(np.array(self.colors)[:, None], 3, 1), np.ones(k)] * 255)
        values = dict(POSITION=pts, NORMAL=normal, COLOR_0=color,
                      JOINTS_0=np.tile([bone, 0, 0, 0], (k, 1)),
                      WEIGHTS_0=np.tile([1., 0., 0., 0.], (k, 1)))
        if append:
            f = np.vstack([rig.array(p["indices"]).reshape(-1, 3), f + len(rig.positions(i))])
        rig.put(p["indices"], f.reshape(-1, 1))
        for key, index in attrs.items():
            val = values[key]
            rig.put(index, np.vstack([rig.array(index), val]) if append else val)


def trim(rig):
    # 旧手掌和银盘与袖子共用一张皮。沿双层袖口内部断开，跨 UV 缝找躯干。
    v = rig.positions(0)
    x, y, z = v.T
    cuff = (x < -.13) & (y < 1.335) & (y > 1.18) & (z > .035) & (z < .098)
    _, ids = np.unique(v.round(5), axis=0, return_inverse=True)
    f = rig.array(rig.parts[0]["indices"]).reshape(-1, 3)
    tri = ids[f[~cuff[f].any(1)]]
    seen = np.zeros(ids.max()+1, bool)
    seen[ids[y.argmin()]] = True
    while True:
        n = seen.sum()
        seen[tri[seen[tri].any(1)]] = True
        if n == seen.sum():
            break
    assert seen[ids].sum() == 11463
    rig.retain(0, seen[ids])
    # 保留袖扣与衬衫前襟，移去重叠的旧盘边和领口球形衬垫。
    rig.retain(14, rig.positions(14)[:, 1] < 1.3)
    rig.retain(2, np.arange(len(rig.positions(2))) < 4329)
    ids = np.arange(len(rig.positions(3)))
    rig.retain(3, (ids < 1526) | (ids >= 1886))
    v = rig.positions(3).copy()
    v[:518,1] = np.minimum(v[:518,1], 1.570 + (v[:518,1]-1.570)*.22)
    rig.put(rig.parts[3]["attributes"]["POSITION"], v)
    # 衣领正面下摆藏入衬衣，避开领结结心。
    v = rig.positions(2).copy()
    c = v[1517:]
    c[:,2] -= .026*np.clip((1.581-c[:,1])/.043, 0, 1)*np.clip((c[:,2]+.12)/.06, 0, 1)
    rig.put(rig.parts[2]["attributes"]["POSITION"], v)

BOTTOM = 1.339
TABLE = BOTTOM + .007


def service(rig):
    tray, gold, china, blue, tea = [Piece() for _ in range(5)]
    x, z = -.261, .172
    # 中央平底与起伏的锤花外沿连成一体，平底在五个指腹上方。
    tray.turn(x, z, [(.00001, BOTTOM), (.137, BOTTOM), (.163, BOTTOM),
                     (.169, 1.340), (.181, 1.344, .0006), (.196, 1.350, .001),
                     (.211, 1.355, .002), (.214, 1.357, .002), (.214, 1.360, .002),
                     (.212, 1.361, .002), (.208, 1.360, .002), (.194, 1.355, .001),
                     (.179, 1.350, .0004), (.174, 1.349), (.171, 1.350),
                     (.169, 1.3495), (.166, TABLE), (.161, TABLE), (.00001, TABLE)],
              144, 24)
    gold.turn(x, z, [(.206, 1.359, .002), (.207, 1.3605, .002),
                     (.209, 1.3613, .002), (.2105, 1.360, .002)], 144, 24)
    gold.band(x, z, .170, 1.3497, .001, .0007, 104)
    tray.band(x, z, .163, 1.3392, .002, .0016, 104)
    for side in [-1, 1]:
        cx = x + side * .081
        # 碟足落在台面，杯圈足落在碟心。内壁升高处留出把手指孔。
        def shape(piece, rows, n=64, flutes=0):
            piece.turn(cx, z, [(r/1000, TABLE+h/1000, d/1000) for r, h, d in rows], n, flutes)

        def rim(piece, r, h, w, d):
            piece.band(cx, z, r/1000, TABLE+h/1000, w/1000, d/1000, 56)

        shape(china, [(.01,2,0),(24,2,0),(26,0,0),(29,0,0),(30,1,0),
                      (34,2,0),(49,5,0),(62,9,0),(70,13,0),(72,15,0),
                      (71,16,0),(69,16,0),(60,12,0),(49,9,0),(35,6,0),
                      (28,5,0),(25,4,0),(.01,4,0)])
        rim(gold,71,15.8,1.1,.7)
        rim(blue,63,13.3,2.6,1.15)
        rim(gold,59,11.7,.6,.45)
        rim(gold,27,4.9,.8,.48)
        shape(china, [(.01,8,0),(17,8,0),(18,4,0),(22,4,0),(23,5,0),
                      (22,8,0),(21,10,.1),(23,12,.4),(28,14,.52),
                      (33,18,.59),(38,25,.65),(42,35,.57),(43.6,42,.25),
                      (44.2,47,0),(44.5,55,0),(45,63,0),(46,67,0),(46,68,0),
                      (45,69,0),(44,68,0),(43,64,0),(41,48,0),(36,34,0),(20,19,0),
                      (.01,17,0)], 80, 16)
        rim(gold,22.25,7.4,.8,.85)
        rim(gold,45.4,68,1.05,1.15)
        rim(gold,44.9,62,.45,.48)
        shape(blue, [(44,48,0),(44.6,49,0),(45,58,0),(44.5,59,0)])
        for h, r in [(48.8,44.5),(58.4,44.94)]:
            rim(gold,r,h,.71,.7)
        # 蓝釉带上留象牙色的菱形小窗，逐个随杯壁弯曲。
        for a in np.arange(20) * tau/20:
            rows = []
            for u in [-.99,0,.99]:
                row = []
                for t in [-1,0,1]:
                    ang = a + t * .076 * (1-abs(u))
                    r = .0453 + .00015*u
                    row.append((cx+r*cos(ang), TABLE+.0536+.0035*u, z+r*sin(ang)))
                rows.append(row)
            china.sheet(rows, loop=False)
        shape(tea, [(42.8,60,0),(42,59,0),(40,58.7,0),(.01,58.7,0)])
        # 上端宽、下端收尖的瓷把，两个榫头均埋入杯壁。
        t = np.linspace(0,1,33)
        handle = np.array([(cx + side*(.039+.025*sin(pi*u)+.004*cos(pi*u)),
                            TABLE+.040+.018*cos(pi*u)+.007*sin(tau*u), z) for u in t])
        china.cord(handle, .0033+.0019*np.cos(t*pi)**2, 12)
        gold.cord(handle + np.c_[side*.0031*np.sin(t*pi),np.zeros(len(t)),.0017*np.sin(t*pi)], .00084, 7)
    for i, item in enumerate([tray, gold, china, blue, tea],13):
        item.sew(rig, i, append=i==14)


def glove(rig):
    hand = Piece()
    # 右掌仰起。袖口向上折腕，掌骨向四指扇形展开，末节按平盘底。
    def loft(rows):
        rings = []
        for x, z, low, high, width in rows:
            contour = []
            for a in np.arange(16)*tau/16:
                x1 = x + width*cos(a)
                y1 = low + (high-low)*(.5+.5*sin(a))
                contour.append((x1/1000, min(BOTTOM, y1/1000), z/1000))
            rings.append(contour)
        cap = np.mean(rings[-1], axis=0)
        hand.sheet(rings[:-1], flip=True)
        hand.cap(len(hand.xyz)-16, 16, cap)

    loft([(-225,58,1235,1300,37),(-231,80,1237,1312,39),(-239,96,1240,1320,40),
          (-246,111,1247,1331,42),(-251,124,1262,1339,45),(-254,136,1277,1341,48),
          (-256,149,1287,1340,49),(-256,160,1291,1338,48),(-256,171,1295,1336,45),
          (-257,181,1301,1331,39),(-256,188,1306,1326,33),(-256,191,1315,1317,22)])
    for i, (root, tip, end, w) in enumerate([(-289,-307,253,11),(-267,-273,263,11.2),
                                              (-245,-237,255,10.3),(-224,-205,238,9.4)]):
        rows = []
        for u, lo, hi, scale in [(0,1302,1332,.42),(.13,1303,1334,.88),
                                (.25,1303,1335,1),(.44,1306,1335,.90),
                                (.51,1307,1337,.96),(.6,1311,1337,.87),
                                (.72,1315,1337,.80),(.8,1317,1339,.84),
                                (.88,1318,1340,.86),(.94,1320,1340,.73),
                                (.982,1323,1336,.44),(1,1329-i,1330,.04)]:
            rows.append((root+(tip-root)*u, 155+(end-155)*u, lo+i, hi, w*scale))
        loft(rows)
    # 拇指独立对掌，第一掌骨由腕侧扇出，虎口留空。
    loft([(-248,86,1267,1300,7),(-260,97,1269,1317,15),(-280,109,1274,1327,24),
          (-295,117,1281,1332,24),(-317,127,1295,1333,19),(-327,135,1303,1335,15),
          (-333,142,1308,1338,14),(-337,149,1313,1339,13),(-340,157,1316,1340,12),
          (-341,163,1318,1340,10),(-342,169,1321,1337,7),(-342,172,1328,1330,.5)])
    assert np.sum(np.asarray(hand.xyz)[:,1] == BOTTOM) >= 30
    hand.sew(rig, 23)


def relaxed_hand(rig):
    # 左手套另用衣装节点的一层材质。保留托盘各图元全权重绑定 Chest。
    joint = [rig.doc["nodes"][i]["name"] for i in rig.doc["skins"][0]["joints"]].index("ElbowL")
    j = rig.array(rig.parts[0]["attributes"]["JOINTS_0"])[:,0]
    rig.retain(0, (j != joint) | (rig.positions(0)[:,1] >= .973))

    def duplicate(index):
        a = copy.copy(rig.doc["accessors"][index])
        view = copy.copy(rig.doc["bufferViews"][a["bufferView"]])
        a["bufferView"] = len(rig.blocks)
        rig.blocks.append(b"")
        rig.doc["bufferViews"].append(view)
        rig.doc["accessors"].append(a)
        return len(rig.doc["accessors"])-1

    def add_material(source):
        part = copy.deepcopy(rig.parts[source])
        part["indices"] = duplicate(part["indices"])
        part["attributes"] = {k: duplicate(v) for k,v in part["attributes"].items()}
        rig.doc["meshes"][0]["primitives"].append(part)
        rig.parts.append(part)

    add_material(23)
    hand = Piece()

    def loft(rows):
        rings = [[((x+rx*cos(a))/1000, y/1000, (z+rz*sin(a))/1000)
                  for a in np.arange(20)*tau/20] for x,y,z,rx,rz in rows]
        hand.sheet(rings[:-1], flip=True)
        hand.cap(len(hand.xyz)-20,20,np.mean(rings[-1],axis=0))

    loft([(448,1006,-174,39,45),(449,991,-170,53,58),(449,983,-169,55,59),
          (449,966,-165,54,58),(449,961,-164,52,56),(449,959,-164,44,49),
          (449,951,-162,40,47),(450,935,-158,37,45),(452,911,-153,35,50),
          (454,892,-149,32,52),(454,877,-149,28,48),(453,869,-149,24,43),
          (452,864,-149,17,38),(450,858,-149,1,1)])
    for i, (z, length, r) in enumerate([(-115,79,11.5),(-138,88,11.8),
                                       (-161,82,10.9),(-182,67,9.6)]):
        rows = []
        for t, scale in [(0,.72),(.16,1.06),(.3,1.03),(.44,.95),(.51,1.01),
                         (.65,.90),(.74,.92),(.86,.86),(.94,.68),(.985,.39),(1,0)]:
            x = 453+6*sin(t*pi)-(16+3*i)*t*t
            rows.append((x,887-t*length, z+t*(4-i*3.8), r*scale*1.17, r*scale))
        loft(rows)
    loft([(439,942,-144,11,12),(432,924,-128,18,17),(427,910,-118,19,16),
          (418,897,-107,16,15),(412,884,-102,14,14),(407,872,-101,13,13),
          (404,858,-103,11,12),(404,852,-105,9,10),(405,848,-107,6,6),
          (406,846,-108,0,0)])
    hand.sew(rig, -1, bone=joint)
    # 双层毛呢袖口包住旧裁片的断面，白色衬袖在其下方露出。
    add_material(6)
    cuff = Piece()
    cuff.sheet([[((448+rx*cos(a))/1000,y/1000,(-169+rz*sin(a))/1000)
                 for a in np.arange(40)*tau/40]
                for y,rx,rz in [(1020,44,54),(1010,57,61),(1002,62,64),
                                (986,62,63),(985,63,64),(982,63,64),(981,60,62),
                                (981,47,51)]], flip=True)
    cuff.sew(rig, -1, bone=joint)


def dress(rig):
    center = .129
    silk, knot, collar = [Piece() for _ in range(3)]
    for side in (-1,1):
        # 丝带的两层各有一对折线。外层的切口向里回卷，保留侧面可见的间隙。
        for back in [True,False]:
            rows, colors = [], []
            for t in np.linspace(0,1,21):
                arc, tint = [], []
                for angle in np.arange(36)*tau/36:
                    u, v = sin(angle), cos(angle)
                    h = .010 + t*(.019 if back else .016)
                    x = center + side*(.005 + t*(.062 if back else .056)
                                       + .0019*t*u - .003*u*u*t)
                    y = 1.558 + h*u + side*.0022*t + (.003 if back else -.0007)*t
                    z = -.039 - .008*t*t + (.0036 if back else .0046)*v
                    z += (.0055*cos(u*pi*1.8+t*.6)+.003*u)*(1.-.68*t)
                    z += (.008 if not back else -.003)*sin(t*pi)
                    z += (-.008 if back else .003)
                    arc.append((x,y,z))
                    tint.append(.69+.18*cos(u*pi*1.8)+.07*v)
                rows.append(arc)
                colors.append(tint)
            rows.append([(x+side*.001,y,z) for x,y,z in rows[-1]])
            rows.append([(x, 1.558+.994*(y-1.558), z-.0012*cos(a*tau/36))
                         for a,(x,y,z) in enumerate(rows[-1])])
            colors.extend([colors[-1],colors[-1]])
            silk.sheet(rows, flip=side<0, shade=colors)
        # 礼服白翼领压住缎带尾端。
        rows = []
        for q in np.linspace(0,1,10):
            row = []
            for u in np.linspace(0,1,14):
                x = center + side*(.008+.052*u + q*(.013-.004*u))
                y = 1.600+.010*u-q*(.023+.018*u)
                z = -.068-.013*u + q*(.009+.011*u) + .006*sin(u*pi)
                row.append((x,y,z))
            rows.append(row)
        collar.sheet(rows, flip=side<0, loop=False)
        collar.cord([r[-1] for r in rows], .0009)
        collar.cord(rows[-1], .0008)
    knot.turn(center, -.041, [(.00001,1.543),(.009,1.542),(.014,1.543),(.016,1.546),(.015,1.551),
                              (.013,1.559),(.015,1.567),(.0158,1.573),(.013,1.575),
                              (.008,1.576),(.00001,1.575)], 40)
    # 独立领结中心的布摺。
    for j, (x,y,z) in enumerate(knot.xyz):
        a = (y-1.558)*pi/.016
        knot.xyz[j] = (x+.0012*sin(a), y+.08*(x-center), z+.006+.001*cos(2*a))
        knot.colors[j] = .89+.08*cos(2*a)
    # 结带绕入翼领下方，覆盖衬衫前襟的收口。
    rows = []
    for h in np.linspace(1.553,1.578,8):
        rows.append([(center+u, h, -.057-.012*(u/.055)**2 + .003*sin((h-1.55)*90))
                     for u in np.linspace(-.055,.055,29)])
    knot.sheet(rows, flip=True, loop=False, shade=.69)
    silk.sew(rig,9)
    knot.sew(rig,10)
    collar.sew(rig,3,True)
    # 沿原驳领 71 道横截面收腰并剪出上扬的驳角。里布、滚边、明线同步。
    for i in [6,7,8]:
        v = rig.positions(i).copy()
        for side in [0,1]:
            def cut(start, width, across):
                rows = v[start:start+71*width].reshape(71,width,3)
                t = np.arange(71)[:,None]
                tip = np.interp(t,[0,6,14,21,25,27,28,31,35,45,70],
                                 [0,-.002,-.004,.001,.011,.021,-.009,-.002,0,0,0])
                roll = np.interp(t,[0,9,21,27,28,33,40,70],[0,.002,.004,.009,.003,.003,0,0])
                rows[:,:,0] += (2*side-1)*tip*across**2
                rows[:,:,1] += tip*across**1.4
                rows[:,:,2] += roll*(.22+.78*across)
            if i==6:
                cut(456+994*side,7,0.)
                cut(953+994*side,7,1.)
            elif i==7:
                cut(1065*side,15,np.linspace(0,1,15))
            else:
                cut(710*side,7,12/14)
                cut(497+710*side,3,1.)
        rig.put(rig.parts[i]["attributes"]["POSITION"], v)


def refine(raw: bytes) -> bytes:
    rig = Rig(raw)
    trim(rig)
    service(rig)
    glove(rig)
    dress(rig)
    relaxed_hand(rig)
    return rig.encode()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    if args.output.resolve() == args.source.resolve():
        parser.error("输入和输出应分开存放。")
    args.output.write_bytes(refine(args.source.read_bytes()))


if __name__ == "__main__":
    main()
