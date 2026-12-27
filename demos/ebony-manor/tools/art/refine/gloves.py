"""园丁工作手套。基于原有围裙、护臂、手铲和贴图，许可见 licenses/CREDITS.md。
在 millinery.refine 后调用。尺寸为毫米，Y 向上，+Z 向前。
"""
from hashlib import sha256
import json
from math import tau
import struct

import numpy as np

from .butler import Rig, unit
from .writer import normals

BASE = {"gardener": "a75b4b60cb49c066fcf4e8218c22918c0c9ac5c96ad96d7ab9f5b3127b05f7e5"}
# 手铲的木柄指向铁箍，四指在垂直于柄的平面内逐节弯曲。
Z = unit(np.array([.053, -.34, .939]))
X = unit(np.cross([0, 1, 0], Z))
FRAME = np.array([X, np.cross(Z, X), Z])
ORIGIN = np.array([-334., 795., -12.])


def grip(p):
    return np.asarray(p) @ FRAME + ORIGIN


def join(a, b, radius):
    """皮面圆角。指缝很窄，指根和掌心使用较大的圆角。"""
    return np.minimum(a, b) - np.maximum(radius - abs(a-b), 0)**2 / (4*radius)


def sculpt(side):
    # 在隐式曲面内缝合各段，使指根到掌背连续。只对各节邻域求值。
    step = 3.20
    origin = np.array([341 * side - 85, 714, -114])
    shape = (57, 88, 62)
    skin = np.full(shape, 100., dtype=float)

    def pad(p, axes, smoothing):
        p, axes = np.asarray(p), np.asarray(axes)
        margin = axes * (1 + smoothing/min(axes))
        start = np.maximum(0, np.floor((p-margin-origin)/step).astype(int))
        end = np.minimum(shape, np.ceil((p+margin-origin)/step).astype(int)+1)
        section = tuple(map(slice, start, end))
        x, y, z = [(a*step+u-v)/r for a,u,v,r in zip(np.ogrid[section],origin,p,axes)]
        dist = (np.sqrt(x*x + y*y + z*z)-1)*min(axes)
        skin[section] = join(skin[section], dist, smoothing)

    def digit(points, smoothing=2.):
        rows = np.asarray(points)
        margin = rows[:, 3].max()+smoothing+5
        lo = np.maximum(0, np.floor((rows[:, :3].min(0)-margin-origin)/step).astype(int))
        hi = np.minimum(shape, np.ceil((rows[:, :3].max(0)+margin-origin)/step).astype(int)+1)
        section = tuple(map(slice, lo, hi))
        pos = np.moveaxis(np.mgrid[section], 0, -1)*step + origin
        finger = 100.
        for a,b in zip(rows, rows[1:]):
            axis = b[:3]-a[:3]
            t = np.clip(((pos-a[:3]) @ axis)/(axis @ axis), 0., 1.)
            diff = pos-a[:3]-t[..., None]*axis
            distance = np.sqrt(np.sum(diff*diff, axis=-1)) - (a[3]+t*(b[3]-a[3]))
            finger = join(finger, distance, .9)
        skin[section] = join(skin[section], finger, smoothing)

    pad([343*side, 916, -31], [38, 48, 44], 7)
    pad([347*side, 882, -23], [35, 49, 45], 9)
    if side < 0:
        pad([-356, 849, -11], [31, 42, 53], 9)
        pad([-364, 826, -17], [23, 36, 53], 9)
        # 食指至小指。弯指的中节托住柄底，末节向掌心回扣。
        for depth, r, lift, tip in [(34.04, 13.5, 0, 2), (10.12, 13.6, 0, 6),
                                    (-12.88, 12.7, 1, 4), (-34.04, 11.3, 4, -3)]:
            path = grip([[-30, 25+lift, depth], [-32, 5+lift, depth],
                         [-28, -14, depth], [-17, -26, depth+.8], [1, -31, depth+1.2],
                         [18, -24, depth+1.5], [27, -12, depth+1.6], [29, tip, depth+1.]])
            digit(np.c_[path, r*np.array([1.29, 1.11, 1.03, .98, .99, .9, .87, .83])])
        pad([-328, 855, 12], [26, 38, 33], 13)
        digit(np.c_[grip([[-4, 65, 33], [8, 48, 38], [22, 30, 40],
                           [33, 20, 33], [39, 12, 17]]), [23, 21, 17, 15, 13]], 9)
    else:
        # 另一只手自然垂落。尺侧两指收得更拢，小指起点略高。
        pad([354, 850, -14], [30, 44, 55], 10)
        pad([358, 835, -14], [25, 29, 54], 7)
        for z, y, r, bend, drift, length in [(28, 829, 13.4, 28, 6, 69), (1, 825, 13.2, 39, 2, 75),
                                     (-26, 827, 12.6, 45, -1, 67), (-50.84, 834, 11.1, 46, -4, 51)]:
            digit([[356, y+15, z, r*1.25], [361, y-4, z, r*1.10],
                   [362, y-.31*length, z+.4*drift, r*.99],
                   [359-.19*bend, y-.63*length, z+.65*drift, r*.95],
                   [358-.59*bend, y-.9*length, z+drift, r*.89],
                   [357-bend, y-length, z+drift, r*.81]])
        pad([330, 854, 11], [24, 34, 31], 10)
        digit([[334, 865, 18, 21], [320, 842, 32, 17.5], [309, 820, 38, 15.8],
               [306, 804, 37, 14.5], [307, 790, 32, 13.4]], 5)
    # 掌背三道压线从腕部向各指间散开，袖褶靠近腕骨。
    x, y, z = np.ogrid[tuple(map(slice, shape))]
    x, y, z = x*step + origin[0], y*step + origin[1], z*step + origin[2]
    back = np.clip((side*x-365)/9, 0., 1.)
    h = np.clip((896-y)/67, 0., 1.)
    for k in [-1, 0, 1]:
        delta = z - (-22 + 6*h + k*(14+13*h))
        welt = 1.9*np.exp(-.12*delta**2)-.78*np.exp(-.026*delta**2)
        skin -= back*welt*(np.sin(np.pi*h)**.42)
    skin += .86*np.sin((y+.16*z)*.58)*np.exp(-((y-893)/11)**2)
    return surface(skin, origin, step)


def surface(field, origin, step):
    """表面网格法。一个跨零的格子生成一个顶点，一条跨零的边生成一个四边形。"""
    # 两指弯折相贴时，消除单个网格面上对角交错的内外判定，
    # 避免四个三角形同时共用一条边。
    for _ in range(8):
        changed = False
        for axis in range(3):
            block = field.swapaxes(0, axis)
            a, b = block[:, :-1, :-1], block[:, 1:, 1:]
            c, d = block[:, :-1, 1:], block[:, 1:, :-1]
            diag = ((a<0) == (b<0)) & ((c<0) == (d<0)) & ((a<0) != (c<0))
            if np.any(diag):
                changed = True
                nearest = np.argmin([np.where(t[diag]<0, -t[diag], np.inf) for t in (a,b,c,d)], axis=0)
                for i, t in enumerate((a,b,c,d)):
                    t[diag] = np.where(nearest == i, .4, t[diag])
        if not changed:
            break
    inside = field < 0
    index = np.arange(field.size).reshape(field.shape)
    sums = np.zeros((field.size, 4))
    faces = []
    for axis in range(3):
        edges = np.nonzero(np.diff(inside, axis=axis))
        starts = np.stack(edges, axis=1)
        assert starts.min() > 0
        i = index[edges]
        jump, u, v = np.roll(np.array(index.strides)//index.itemsize, -axis)
        corners = i[:, None]+[0, -u, -u-v, -v]
        points = starts.astype(float)
        points[:, axis] += field.flat[i]/(field.flat[i]-field.flat[i+jump])
        for col in corners.T:
            sums[col, :3] += points
            sums[col, 3] += 1
        faces.append(np.where(inside[edges][:, None], corners, corners[:, ::-1]))
    ids, quads = np.unique(np.vstack(faces), return_inverse=True)
    quads = quads.reshape(-1, 4)
    xyz = sums[ids, :3]/sums[ids, 3:]*step + origin
    a, b = quads.ravel(), np.roll(quads, -1, axis=1).ravel()
    degree = np.bincount(a)[:, None]
    for amount in [.49, .44, .32]:
        adjacent = np.stack([np.bincount(a, weights=c[b]) for c in xyz.T], axis=1)/degree
        xyz += amount*(adjacent-xyz)
    tri = quads[:, [[0,1,2], [0,2,3]]].reshape(-1, 3)
    cavity = ((adjacent-xyz)*normals(xyz, tri)).sum(1)
    shade = np.clip(.92-.59*cavity, .43, 1.)
    return xyz, tri, shade


class Gardener(Rig):
    def __init__(self, raw):
        size, = struct.unpack_from('<I', raw, 12)
        self.doc = json.loads(raw[20:20+size])
        data = raw[28+size:]
        self.blocks = [data[v["byteOffset"]:v["byteOffset"]+v["byteLength"]]
                       for v in self.doc["bufferViews"]]
        self.parts = self.doc["meshes"][0]["primitives"]
        self.patches = []
        # 在原护臂、金属铲颈内收口。新腕套和木柄铁箍包住裁边。
        x, y, z = self.positions(0).T*1000
        blade = (x < 0) & (z > 38) & (y < 759)
        self.retain(0, ~((abs(x) > 245) & (730 < y) & (y < 924) & ~blade))
        p = self.positions(0).astype(float)*1000
        x, y, z = p.T
        edge = np.clip((981-y)/29, 0, 1)*((abs(x)>245) & (y >= 924))
        x += (340*np.sign(x)-x)*edge*.17
        z += (-35-z)*edge*.15
        self.put(self.parts[0]["attributes"]["POSITION"], p*.001)

    def patch(self, pts, faces, shade, side, uv=(.036, .377), scale=.000062):
        n = len(pts)
        rgb = np.broadcast_to(shade, (n,3))
        coords = uv + (pts[:, 1:]-pts[:, 1:].mean(0))*scale
        values = dict(POSITION=pts*.001, NORMAL=normals(pts, faces),
                      TEXCOORD_0=coords, COLOR_0=np.rint(np.c_[rgb, np.ones(n)]*65535),
                      JOINTS_0=np.tile([7 if side < 0 else 15, 0, 0, 0], (n, 1)),
                      WEIGHTS_0=np.tile([1., 0., 0., 0.], (n, 1)))
        self.patches.append((values, faces))

    def rings(self, pts, shade, side, **params):
        ids = np.arange(pts.size//3).reshape(pts.shape[:2])
        nxt = np.roll(ids, -1, axis=1)
        quad = np.stack([ids[:-1], ids[1:], nxt[1:], nxt[:-1]], axis=2)
        tri = quad.reshape(-1,4)[:, [[0,1,2],[0,2,3]]].reshape(-1,3)
        color = np.repeat(np.broadcast_to(shade, (len(pts),3)), pts.shape[1], axis=0)
        self.patch(pts.reshape(-1,3), tri, color, side, **params)

    def turn(self, rows, shade, side, steel=False):
        # 旋制截面。袖口沿竖轴倾斜收腰，木柄沿铲轴成形。
        a = np.arange(44)*tau/44
        h, r = np.array(rows, float).T[:, :, None]
        radial = r * np.cos(a)
        if side:
            z = -29 - .36*(h-915)
            pleat = .9*np.sin(6*a + h*.05) + .56*np.cos(9*a-h*.079)
            pts = np.stack(np.broadcast_arrays(side*(344-.16*(h-915))+radial+pleat*np.cos(a),
                            h+1.6*np.cos(a*2)+1.2*np.sin(a), z+(r+6+pleat)*np.sin(a)), axis=-1)
            params = {}
        else:
            pts = grip(np.stack(np.broadcast_arrays(radial, -r*np.sin(a), h), axis=-1))
            params = dict(uv=(.365,.334) if steel else (.979,.634), scale=.000014)
        self.rings(pts, shade, side or -1, **params)

    def finish(self):
        p = self.parts[0]
        idx = p["indices"]
        faces = [self.array(idx)]
        n = len(self.positions(0))
        for piece, f in self.patches:
            faces.append(f.reshape(-1,1)+n)
            n += len(piece["POSITION"])
        self.put(idx, np.vstack(faces))
        for tag, i in p["attributes"].items():
            self.put(i, np.vstack([self.array(i)]+[piece[tag] for piece, _ in self.patches]))
        return self.encode()


def refine(name: str, raw: bytes) -> bytes:
    if name not in BASE or sha256(raw).hexdigest() != BASE[name]:
        raise ValueError("需要先经 millinery.refine 处理的园丁绑定模型")
    rig = Gardener(raw)
    for side in [-1, 1]:
        pts, faces, shade = sculpt(side)
        # 整只手套闭合，右手握成环，左手五指自然分开。
        assert 2*len(pts)-len(faces) == (0 if side < 0 else 4)
        rig.patch(pts, faces, shade[:, None], side)
        rig.turn([(898,29), (899,37), (901,40), (905,41), (908,40),
                  (913,41), (925,43), (938,46), (944,47), (947,46), (950,37)],
                 np.array([.6,.67,.85,.98,.73,.83,.94,.95,.97,.73,.60])[:,None], side)
        rig.turn([(907,39), (908,41), (910,42), (912,41), (913,39)], [.5,.36,.29], side)
        rig.turn([(932,43), (933,46), (934,46.5), (935,46), (936,43)], [.66,.52,.41], side)
    rig.turn([(-80,.05), (-80,12), (-79,17), (-76,19), (-71,20), (-65,19),
              (-52,17), (41,17), (57,18), (62,18), (65,15), (66,1)],
             [.49,.35,.23], 0)
    rig.turn([(55,16), (56,18.5), (58,19), (65,19), (67,18), (69,15), (76,13),
              (82,13), (86,10), (87,.2)], [.57,.64,.61], 0, True)
    # 旧铲颈截面不规则，铁箍下方的弯头顺接到原有铲头。
    a = np.arange(32)*tau/32
    rows = np.array([[-331, 740, 66, 8], [-331, 746, 65, 12], [-331, 751, 65, 13.8],
                     [-330, 757, 64, 13], [-330, 763, 62, 12], [-330, 768, 59, 11]])
    x, y, z, r = rows.T[:, :, None]
    grid = np.stack(np.broadcast_arrays(x+r*np.cos(a), y, z+r*np.sin(a)), axis=-1)
    rig.rings(grid, [.45,.53,.51], -1, uv=(.365,.334), scale=.00005)
    return rig.finish()
