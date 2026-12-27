"""三顶帽子的离线裁片。原角色来自 tools/art/wardrobe，许可见 licenses/CREDITS.md。
在 tools/company/bind.py 绑定表情后调用。单位毫米，+Z 朝前，+Y 向上。
只替换 Portrait 最后两片原帽料，保留原头发、表情、身体、UV 及皮肤权重。
"""
from hashlib import sha256
import json
from math import tau
import struct
import zlib

import numpy as np
from numpy import cos, sin

BASE = {
    "hunter": "42524c7b08145194b2b268249cd9702a491a246a07ee3caaba6d5d1b7428b4f1",
    "gardener": "c4a0c7563a0e32ae8bb6b94519bcef0e30082ae0569034abb7a831880707ca29",
    "cook": "72b9eb7d0df3f28e377c5aede949154f4aaca66a4702a1684801bc3cb89aeb8a",
}


def weave(name):
    """循环的斜纹粗呢、草辫及细亚麻。每块 64 mm 方料，随帽面展开。"""
    v, u = np.mgrid[0:256, 0:256] * (tau / 256)
    fiber = 4 * sin(61*u + 42*v) + 3 * cos(72*v - 43*u)
    if name == "hunter":
        slant = np.arccos(cos(4*u))
        value = 218 + 13*cos(21*v + 7*slant) + 9*cos(4*u) + 7*cos(5*v)
        value -= 27 * (cos(4*u) ** 24 + cos(4*v) ** 30)
    elif name == "gardener":
        # 每一圈草辫由两股交叉的草茎组成，邻圈交错半节。
        braid = 14*v + .18*sin(18*u + 7*v)
        value = 220 + 16*cos(braid) + 19*cos(18*u + 7*v + 2.7*cos(braid))
        value -= 33 * ((1-cos(braid))*.5)**7
        value += 8*sin(5*u - 4*v) + 5*cos(45*v)
    else:
        value = 239 + 6*cos(42*u)*sin(32*v) + 3*sin(23*u + 3*v)
    tile = np.clip(np.rint(value + fiber), 0, 255).astype('u1')
    # 8 位灰度 PNG，无外部素材及路径依赖。
    def chunk(tag, data):
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data))
    scan = b''.join(b'\0' + row.tobytes() for row in tile)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack(">2I5B", 256, 256, 8, 0, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(scan)) + chunk(b'IEND', b''))


def grid(x, y, z):
    return np.stack(np.broadcast_arrays(x, y, z), axis=-1)


def curve(rows, steps=3):
    """各截面以三次样条过渡，端点切线沿相邻两行。"""
    p = np.array(rows, float)
    m = np.gradient(p, axis=0)
    t = np.arange(steps)[:, None] / steps
    return np.vstack([*(a + t*(u + t*(3*(b-a) - 2*u - v + t*(2*(a-b)+u+v)))
                        for a, b, u, v in zip(p, p[1:], m, m[1:])), p[-1]]).T[:, :, None]


class Cloth:
    def __init__(self, color, turns=11):
        self.color, self.turns = color, turns
        self.parts = []

    def sew(self, points, shade=1., wrap=True, uv=None, cap=False):
        rows, cols, _ = points.shape
        if wrap:
            points[:, -1] = points[:, 0]
        tangent = np.gradient(points, axis=1)
        if wrap:
            tangent[:, 0] = tangent[:, -1] = points[:, 1] - points[:, -2]
        normals = np.cross(tangent, np.gradient(points, axis=0))
        normals /= np.linalg.norm(normals, axis=-1, keepdims=True)
        if uv is None:
            s = np.linalg.norm(np.diff(points, axis=0), axis=-1).mean(axis=1)
            uv = np.stack(np.meshgrid(np.linspace(0, self.turns, cols), np.r_[0, s.cumsum()]/64), axis=-1)
        ids = np.arange(rows * cols).reshape(rows, cols)[:-1, :-1]
        triangles = (ids[..., None] + [0, 1, cols, 1, cols+1, cols]).reshape(-1, 3)
        if cap:
            # 顶面末环缩至不足一毫米，扇状封口与末环共享法线。
            rim = np.arange((rows-1)*cols, rows*cols-1)
            lid = np.stack((np.full(len(rim)-2, rim[0]), rim[1:-1], rim[2:]), axis=-1)
            triangles = np.vstack((triangles, lid))
        tone = np.broadcast_to(shade, (rows, cols)).reshape(-1, 1)
        rgba = np.rint(np.c_[np.repeat(tone, 3, axis=1), np.ones(len(tone))] * 65535)
        self.parts.append((points.reshape(-1, 3)*.001, normals.reshape(-1, 3),
                           uv.reshape(-1, 2), rgba, triangles))

    def write(self, doc, blocks, p, name, textured):
        xyz, normal, uv, color, faces = zip(*self.parts)
        n = sum(map(len, xyz))
        if n >= 65536:
            raise ValueError("帽面超出原索引范围")
        index = np.vstack([f + offset for f, offset in zip(faces, np.cumsum([0] + list(map(len, xyz))))])
        def put(i, data):
            a = doc['accessors'][i]
            values = np.asarray(data, dtype={5121:'u1', 5123:'<u2', 5126:'<f4'}[a['componentType']])
            if not np.isfinite(values).all():
                raise ValueError("无效顶点")
            a['count'] = len(values)
            if 'min' in a:
                a.update(min=values.min(0).tolist(), max=values.max(0).tolist())
            blocks[a['bufferView']] = values.tobytes()
        put(p['indices'], index.reshape(-1, 1))
        attrs = p['attributes']
        for k, values in zip(('POSITION', 'NORMAL', 'TEXCOORD_0', 'COLOR_0'), (xyz, normal, uv, color)):
            put(attrs[k], np.vstack(values))
        put(attrs['JOINTS_0'], np.tile([2, 0, 0, 0], (n, 1)))
        put(attrs['WEIGHTS_0'], np.tile([1, 0, 0, 0], (n, 1)))
        for target in p['targets']:
            for i in target.values():
                a = doc['accessors'][i]
                # 原帽子无形变，glTF 用全零访问器与面部同步。
                assert 'sparse' not in a and 'bufferView' not in a
                a['count'] = n
        # 原帽料与肩带、围巾、衣领共享材质索引。复制后才赋予独立织纹。
        old = doc['materials'][p['material']]['name']
        mat = dict(baseColorFactor=[*self.color, 1], metallicFactor=0, roughnessFactor=.83 if textured else .68)
        if textured:
            mat['baseColorTexture'] = dict(index=len(doc['textures']))
            doc['textures'].append(dict(sampler=0, source=len(doc['images'])))
            doc['images'].append(dict(bufferView=len(blocks), mimeType="image/png", name=name+"_weave"))
            doc['bufferViews'].append(dict(buffer=0))
            blocks.append(weave(name))
        p['material'] = len(doc['materials'])
        doc['materials'].append(dict(name=old+"_hat", doubleSided=True, pbrMetallicRoughness=mat))


def hunter():
    wool = Cloth((.176, .062, .032), 12)
    hide = Cloth((.061, .024, .013))
    a = np.linspace(0, tau, 97)
    # 从内侧折回发际，帽后压低。软檐两侧埋进皮汗带，弧顶扣在前檐上。
    h, x, z = curve([(1702, 80, 95), (1704, 102, 116), (1706, 109, 121),
                     (1711, 110, 122), (1723, 109, 121), (1726, 101, 114)], 2)
    hide.sew(grid(x*sin(a), h+6*cos(a), 14+z*cos(a)))
    t = np.linspace(-1, 1, 57)
    for cloth, edge in [(wool, False), (hide, True)]:
        if edge:
            s, d = curve([(.965, 2.1), (.998, 2.25), (1.018, .35), (1.004, -2.), (.96, -2.2)], 2)
        else:
            s, d = curve([(0, 2), (.45, 2), (.99, 1.9), (.99, -1.9), (.45, -2), (0, -2)], 2)
        s, d = s[::-1], d[::-1]
        x = 105*sin(1.11*t)
        z = 14 + 115*cos(1.11*t) + s*(72*(1-t*t)**.68 + 2)
        y = 1718 - 6*t*t - (5*s + 3*s*s)*(1-t*t) + d
        cloth.sew(grid(x, y, z), wrap=False, uv=np.stack(np.broadcast_arrays(x/64, z/64), axis=-1))
    # 八片裁剪，前两片向帽檐倾斜，分缝做成沿经线逐渐收浅的压痕。
    h, x, z, offset, slope = curve([
        (1717, 104, 120, 15, 1), (1716, 115, 133, 24, -4),
        (1722, 121, 145, 35, -10), (1729, 123, 149, 40, -14),
        (1740, 121, 146, 39, -16), (1762, 114, 136, 30, -18),
        (1786, 101, 119, 18, -16), (1803, 78, 92, 10, -9),
        (1814, 49, 58, 4, -3), (1819, 22, 26, 2, -.7), (1820, 1, 1, 1, 0)])
    seam = (.5 + .5*cos(8*a))**5
    puff = 1 + .009*sin(3*a) - .019*seam
    wool.sew(grid(x*sin(a)*puff, h+slope*cos(a)-2.1*seam*sin(x/82),
                  offset + z*cos(a)*puff), 1-.34*seam)
    # 包布扣，盖住裁片中心。
    h, r = curve([(1817, 3), (1819, 8), (1822, 7), (1823, .2)], 2)
    b = np.linspace(0, tau, 25)
    hide.sew(grid(r*sin(b), h, 1+r*cos(b)), cap=True)
    return hide, wool


def gardener():
    straw = Cloth((.576, .313, .111), 14)
    velvet = Cloth((.024, .088, .045))
    a = np.linspace(0, tau, 97)
    # 宽檐在两鬓上翘，前沿遮光。内圈折向头发，外圈两面夹在绿包边内。
    h, x, z = curve([(1677, 76, 93), (1677, 94, 108), (1680, 100, 118),
                     (1682, 103, 121), (1678, 133, 151), (1673, 165, 184),
                     (1677, 165, 184), (1682, 133, 151), (1687, 104, 122),
                     (1691, 102, 120), (1719, 100, 117), (1759, 92, 108),
                     (1773, 88, 104), (1780, 79, 96), (1779, 65, 82),
                     (1772, 50, 65), (1770, 23, 30), (1771, .28, .36)])
    def curl(width):
        return np.clip((width-103)/62, 0, 1)**1.6 * (6 - 9*cos(2*a) - 5*cos(a) + 2*sin(3*a))
    pinch = np.clip((h-1720)/50, 0, 1)*np.minimum(1, x/65)
    straw.sew(grid(-2 + x*sin(a)*(1-.082*pinch*cos(a)**4), h+curl(x)+3*pinch*sin(2*a),
                   7 + z*cos(a) - 6*pinch*sin(a)**2), cap=True)
    b = np.linspace(0, tau, 9)[:, None]
    velvet.sew(grid(-2+(165+2.9*cos(b))*sin(a), 1675+2.85*sin(b)+curl(165), 7+(184+2.9*cos(b))*cos(a)))
    h, r = curve([(1690, 100), (1691, 104), (1694, 104), (1709, 102.5),
                  (1715, 102.7), (1717, 102.5), (1718, 99)], 2)
    velvet.sew(grid(-2 + r*sin(a), h, 7 + (r+18)*cos(a)), .91+.075*cos((h-1692)*1.8))
    # 绒带的双折结落在左鬓。沿帽墙的椭圆弯折，结心收窄。
    for side in [-1, 1]:
        u = np.linspace(0, 1, 16)[::side]
        t = 1.19 + side*.335*u
        v = np.linspace(-1, 1, 11)[:, None]
        r = 104 + 10*sin(u*2.94) + 2*cos(v*4.5)*u - 2*v
        velvet.sew(grid(-2+r*sin(t), 1704+v*(7+7*u), 7+(r+18)*cos(t)), .95, False)
    t = np.linspace(1.115, 1.265, 11)
    v = np.linspace(-1, 1, 7)[:, None]
    r = 111+3*cos(18*(t-1.19)) - 2*v - 2*v*v
    velvet.sew(grid(-2+r*sin(t), 1704+v*10, 7+(r+18)*cos(t)), wrap=False)
    return straw, velvet


def cook():
    collar = Cloth((.84, .77, .61))
    linen = Cloth((.88, .88, .78))
    a = np.linspace(0, tau, 81)
    # 深蓝红镶边由游戏的 Adornments 生成，在其背面留出 1.5 毫米。
    h, r = curve([(1514, 66), (1514, 80), (1517, 91), (1520, 101),
                  (1522, 104), (1524, 104), (1526, 102.5), (1536, 103),
                  (1544, 103.5), (1559, 102), (1563, 104), (1566, 103), (1568, 94)], 2)
    collar.sew(grid(6+r*sin(a), h, 45+(r+15)*cos(a)))
    # 向后略垂的软褶。下沿密抽，上部的褶尖顺着冠顶转向中心。
    a = np.linspace(0, tau, 161)
    h, r, offset, fold, rise = curve([
        (1555, 90, 44, 1, 0), (1564, 98, 44, 2, 0), (1569, 105, 43, 5, .5),
        (1577, 117, 41, 9, 1), (1594, 128, 36, 11, 2),
        (1624, 136, 29, 10, 4), (1651, 132, 24, 9, 6), (1672, 119, 21, 8, 7),
        (1688, 96, 21, 5, 7), (1695, 69, 20, 3, 5), (1698, 33, 19, 1, 2), (1697, .3, 19, 0, 0)])
    phase = 18*a+1.3*sin(4*a)+.6*sin(7*a) + .017*(h-1560)*cos(3*a)
    tuck = ((1+cos(phase))*.5)**2
    depth = fold*(1+.24*sin(5*a))*(.45-1.38*tuck)
    linen.sew(grid(6+rise*1.5+(r+depth)*sin(a), h+rise*(sin(3*a)+.55*cos(5*a)-.9*tuck+.84*sin(a)),
                   offset+(r*1.107+depth)*cos(a)), 1-.14*tuck*np.minimum(fold/5, 1), cap=True)
    return collar, linen


def refine(name: str, raw: bytes) -> bytes:
    if sha256(raw).hexdigest() != BASE[name]:
        raise ValueError(f"请传入 0352561 的原始带表情绑定模型 {name}")
    size, = struct.unpack_from('<I', raw, 12)
    doc = json.loads(raw[20:20+size])
    blob = raw[28+size:]
    blocks = [blob[v['byteOffset']:v['byteOffset']+v['byteLength']] for v in doc['bufferViews']]
    pieces = {"hunter":hunter, "gardener":gardener, "cook":cook}[name]()
    textured = pieces[0] if name == "gardener" else pieces[1]
    for piece, primitive in zip(pieces, doc['meshes'][1]['primitives'][-2:]):
        piece.write(doc, blocks, primitive, name, piece is textured)
    body = bytearray()
    for view, block in zip(doc['bufferViews'], blocks):
        view.update(byteOffset=len(body), byteLength=len(block))
        body.extend(block)
        body.extend(bytes(-len(body) % 4))
    doc['buffers'][0]['byteLength'] = len(body)
    head = json.dumps(doc, separators=(',', ':')).encode()
    head += b' ' * (-len(head) % 4)
    return (struct.pack('<4sIII4s', b'glTF', 2, 28+len(head)+len(body), len(head), b'JSON') +
            head + struct.pack('<I4s', len(body), b'BIN\0') + body)
