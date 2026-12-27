"""厨师握勺的右手和汤勺。接在 millinery 之后，沿用原手部贴图、铜件和骨架。
局部原点为原勺柄的掌心握点，Y 顺着勺柄，Z 朝外。长度单位为毫米。
"""
from copy import deepcopy
from hashlib import sha256
import json
from math import tau
import struct

import numpy as np

from .butler import Rig, unit
from .millinery import curve, grid
from .writer import normals

BASE = "c9866be0a0f36d6341d6bdce5389b609f97516226b2fec0817d81c999f31cbed"
ORIGIN = np.array([-295., 1120., 262.])
Y = unit(np.array([-.20, 1, -.16]))
X = unit(np.cross(Y, [0, 0, 1]))
BASIS = np.array([X, Y, np.cross(X, Y)])
SKIN, BRASS = 1, 6


class Cook(Rig):
    def __init__(self, raw):
        size, = struct.unpack_from('<I', raw, 12)
        self.doc = json.loads(raw[20:20+size])
        blob = raw[28+size:]
        self.blocks = [blob[v['byteOffset']:v['byteOffset']+v['byteLength']] for v in self.doc['bufferViews']]
        self.parts = self.doc['meshes'][0]['primitives']

    def finish(self, name, rgb, metal, rough):
        """沿用铜件的顶点格式，分开处理深色柄和抛光勺面。"""
        p = deepcopy(self.parts[BRASS])
        p['material'] = len(self.doc['materials'])
        self.doc['materials'].append(dict(name=name, pbrMetallicRoughness=dict(
            baseColorFactor=[*rgb, 1], metallicFactor=metal, roughnessFactor=rough)))
        for refs in (p, p['attributes']):
            for k in (['indices'] if refs is p else refs):
                a = self.doc['accessors'][refs[k]].copy()
                self.doc['bufferViews'].append(self.doc['bufferViews'][a['bufferView']].copy())
                a.update(bufferView=len(self.blocks), count=0)
                self.blocks.append(b'')
                refs[k] = len(self.doc['accessors'])
                self.doc['accessors'].append(a)
        self.parts.append(p)
        return len(self.parts)-1

    def loft(self, material, rings, shade=1., seam=None):
        m, n, _ = rings.shape
        pts = rings.reshape(-1, 3) @ BASIS + ORIGIN
        rows = np.arange(m*n).reshape(m, n)
        b = np.roll(rows, -1, axis=1)
        quads = np.stack((rows[:-1], b[:-1], b[1:], rows[1:]), axis=2)
        faces = quads[..., [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3)
        tint = np.broadcast_to(shade, (m, n, 3)).reshape(-1, 3)
        for ring in ([rows[-1]] if seam is not None else [rows[0, ::-1], rows[-1]]):
            faces = np.vstack((faces, np.c_[ring, np.roll(ring, -1), np.full(n, len(pts))]))
            pts = np.vstack((pts, pts[ring].mean(0)))
            tint = np.vstack((tint, tint[ring].mean(0)))
        uv = np.zeros((len(pts), 2))
        if material == SKIN:
            uv[:] = [.106, .093] + (pts[:, :2]-ORIGIN[:2]) * .00027
        # 原袖、腕部和器具都随 Chest。避免走路时握持点受自由摆臂牵动。
        values = dict(POSITION=pts*.001, NORMAL=normals(pts, faces), TEXCOORD_0=uv,
                      COLOR_0=np.rint(np.c_[tint, np.ones(len(pts))]*65535),
                      JOINTS_0=np.tile([1, 0, 0, 0], (len(pts), 1)),
                      WEIGHTS_0=np.tile([1., 0., 0., 0.], (len(pts), 1)))
        if seam is not None:
            for k in ('POSITION', 'NORMAL', 'JOINTS_0', 'WEIGHTS_0'):
                values[k][:n] = self.array(self.parts[0]['attributes'][k])[seam]
        p = self.parts[material]
        idx = p['indices']
        self.put(idx, np.vstack((self.array(idx), faces.reshape(-1, 1) + len(self.positions(material)))))
        for tag, index in p['attributes'].items():
            self.put(index, np.vstack((self.array(index), values[tag])))


def hand(rig):
    # 沿原手腕贴图岛的十九条边接掌根，保留折进袖里的皮肤和原袖沿。
    seam = [10013, 10014, 10070, 10071, 10130, 10176, 10218, 10219, 10221,
            10182, 10184, 10143, 10093, 10044, 9987, 9922, 9919, 9951, 10012]
    xyz = rig.positions(0)*1000
    x, y, z = xyz.T
    wrist = (xyz[seam]-ORIGIN) @ BASIS.T
    a = np.arange(len(seam))*tau/len(seam) - .62
    c, s = np.cos(a), np.sin(a)
    depth, dx, dy, w, h, tilt = curve([
        (-47,  3, -16, 22, 34,  5), (-34, -2, -10, 23, 38, 5),
        (-24, -9,  -5, 21, 42,  4), (-16, -17, -2, 17, 43, 2),
        ( -7,-23,   0, 13, 42, -1), (  1, -24,  1, 11, 40, 1),
        (  8,-23,   2,  9, 37,  2), ( 12, -22,  2,  6, 32, 2),
        ( 14,-21,   3,  1, 24,  2)], 3)
    palm = grid(dx+w*c+.08*h*s, dy+h*s, depth+tilt*s)
    tone = np.ones((len(palm)+1, 1, 3))*[.96, .94, .93]
    tone[:4, 0] = [[.81, .91, .99], [.85, .93, .97], [.9, .94, .95], [.94, .94, .94]]
    rig.loft(SKIN, np.vstack((wrist[None], palm)), tone, seam=seam)
    rig.retain(0, ~((x < -180) & ((z > 214) | ((y > 1190) & (z > 155)))))

    first = len(rig.positions(SKIN))
    # 四指分节绕柄，指尖向掌心收拢。小指的掌指关节比食指后退。
    for height, radius, length, bow in [(29, 10.3, .98, -.5), (9.5, 10.8, 1., -.5),
                                         (-9.5, 10., .99, .2), (-27, 8.7, .945, 1.)]:
        path = [
            (-21, -13, .28), (-22, -6, .79), (-23, 3, .99), (-24, 12, 1.04),
            (-18, 19, .97), (-8, 22, .91), (2, 21, .98), (12, 18, .91), (18, 13, .86),
            (21, 6, .86), (21, -2, .79), (18, -8, .69), (15, -11, .45), (13, -12, .12)]
        finger(rig, [(x*length, height+bow*(z/22)-(.095+.002*height)*(x+19) - 1.45*np.sin((x+18)/7), z*length, r*radius)
                     for x, z, r in path])
    # 同一片皮肤的反光应由掌背平滑过渡到四个突出指根。
    attr = rig.parts[SKIN]['attributes']
    pts = (rig.positions(SKIN)*1000-ORIGIN) @ BASIS.T
    x, y, z = pts.T
    zone = (x < -16) & (z > -20) & (z < 18)
    root = np.clip((16-z)/10, 0, 1)*np.clip((z+20)/14, 0, 1)
    root *= np.clip((-16-x)/10, 0, 1)
    n = rig.array(attr['NORMAL']).copy()
    aim = unit(grid(-np.ones_like(x), .7*(y/37)**3, .012*z)) @ BASIS
    mix = root[zone, None]
    n[zone] = unit(n[zone]*(1-mix) + aim[zone]*mix)
    rig.put(attr['NORMAL'], n)
    rgb = rig.array(attr['COLOR_0']).copy()
    zone &= np.arange(len(x)) >= first
    rgb[zone, :3] = np.rint(rgb[zone, :3]*(1-root[zone,None]) + root[zone,None]*[62914, 61603, 60947])
    rig.put(attr['COLOR_0'], rgb)
    # 拇指球在掌内侧起伏，拇指斜压在食指的第二节。
    finger(rig, [(1, -12, -36, 16), (10, -3, -30, 18), (17, 13, -24, 17),
                 (22, 28, -15, 14), (25, 36, -3, 12), (26, 37, 9, 12),
                 (26, 31, 21, 11), (22, 25, 31, 10.5), (14, 20, 36.5, 10),
                 (8, 17, 38, 8), (5, 16, 38, 5), (3.5, 15.5, 38, 1)], True)


def finger(rig, path, thumb=False):
    u, v, w, r = curve(path, 3)
    center = grid(u, v, w)
    tangent = unit(np.gradient(center, axis=0))
    outward = unit(np.cross([0, 1, 0], tangent))
    if thumb:
        outward = unit(np.cross([-.56, .83, -.04], tangent))
    across = np.cross(tangent, outward)
    a = np.arange(20)*tau/20
    c, s = np.cos(a), np.sin(a)
    t = np.arange(len(r))[:, None]/3.
    nail = np.clip((1-((t-(len(path)-3.9))/1.19)**4 - (s/.72)**4)*6, 0, 1)*(c > 0)
    edge = np.exp(-((t-6.)/.2)**2)*np.maximum(c, 0)
    profile = r*(1-.036*edge)+.24*nail
    rings = center + (profile*c)[..., None]*outward + (r*s)[..., None]*across
    color = (.96-.19*s**6-.14*edge)[..., None]*[1., .93, .89]
    color += nail[..., None]*[.1, .22, .31]
    rig.loft(SKIN, rings, np.minimum(color, 1.))
    if thumb:
        # 短指甲贴合拇指末节的弧面，甲缘只凸起半毫米。
        plate = rig.finish("Thumbnail", [.66, .393, .31], 0., .47)
        b = np.arange(24)*tau/24
        t, d = curve([(.1, -2.), (.91, -1.), (1., -.2), (.98, .25), (.84, .5), (.04, .62)], 2)
        u = t*np.cos(b)*6.7
        v = t*np.sin(b)*6.6
        normal = outward[24, 0]
        base = center[24, 0] + 10.*normal
        cap = (base + u[..., None]*tangent[24, 0] + v[..., None]*across[24, 0] +
               (d-.052*v*v-.028*u*u)[..., None]*normal)
        rig.loft(plate, cap[:, ::-1])


def ladle(rig):
    steel = rig.finish("Ladle silver", [.56, .63, .69], .82, .27)
    handle = rig.finish("Ladle grip", [.023, .036, .048], .14, .39)
    a = np.arange(32)*tau/32
    c, s = np.cos(a), np.sin(a)
    # 两头有铜箍的车制握柄。细凹槽收在手指以外，掌下不刻槽。
    y, r = curve([(-68, 2), (-67, 9), (-64, 13), (-59, 14), (-52, 13),
                  (-42, 12), (-16, 11.8), (26, 12), (52, 13), (75, 14),
                  (82, 13), (87, 11), (89, 8)], 3)
    flute = np.clip((abs(y)-42)/16, 0, 1) * (.5+.5*np.cos(12*a))**3
    rig.loft(handle, grid((r-.58*flute)*c, y, -(r-.58*flute)*s), (1-.21*flute)[..., None])
    for h, rad, width in [(-59, 14, 1.8), (-54, 13.6, .84), (73, 14, 1.), (80, 13.6, 2.45)]:
        b = np.linspace(-2.4, 2.4, 8)[:, None]
        rr = rad + 1.13*np.cos(b)
        rig.loft(BRASS, grid(rr*c, h+width*np.sin(b), -rr*s))
    # 颈部从圆截面压扁，勺底处略向后弯，接到勺背。
    y, w, d, z = curve([(84, 10.8, 10.8, 0), (89, 11.1, 11.1, 0),
                        (94, 8.2, 7.5, 0), (106, 6.7, 5.4, 0), (160, 6, 4.3, 1),
                        (209, 6.8, 3.8, 2), (231, 8, 4, 4), (247, 11, 4.5, 9),
                        (257, 15, 4, 11), (266, 14, 4, 7), (279, 9, 3.6, 2),
                        (283, 2, 2, 1)], 3)
    rig.loft(steel, grid(w*c, y, z-d*s))
    # 勺底与内壁有独立厚度，沿口卷边。截面由内底向外走，再沿外壁回到背面。
    a = np.arange(64)*tau/64
    r, z = curve([(.4, 3), (13, 4.4), (26, 9), (36, 16), (44, 26), (48, 36),
                  (49.8, 41), (52, 42), (53.3, 40.5), (52, 38), (49, 31),
                  (45, 22), (39, 14), (28, 5.5), (13, .8), (.4, -.6)], 3)
    rig.loft(steel, grid(r*np.cos(a), 306-r*np.sin(a), z))


def refine(name: str, raw: bytes) -> bytes:
    if name != 'cook' or sha256(raw).hexdigest() != BASE:
        raise ValueError('需要 millinery 精修后的 cook 绑定模型')
    rig = Cook(raw)
    hand(rig)
    ladle(rig)
    return rig.encode()
