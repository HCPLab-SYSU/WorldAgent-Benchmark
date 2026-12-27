"""在首版已绑定钢琴师上二次裁剪。仅需 NumPy，保留骨架、材质槽、贴图和表情。
输入由 tools/company/bind.py 的 --base-rig 生成。
python pianist.py 输入.glb 输出.glb
原模型及贴图许可见 licenses/CREDITS.md；新增的裁片、首饰及手套由本脚本生成。
"""
import argparse
import hashlib
import json
import struct
from math import pi, sin, cos, tau
from pathlib import Path

import numpy as np

BASE = '30d570c2b91a562e72c1b454e689b829a1bcaa03573c276aace569cd4632c7df'


def unit(v):
    return v / np.maximum(np.linalg.norm(v, axis=-1, keepdims=True), 1e-10)


def smooth(x, a, b):
    v = np.clip((x - a) / (b - a), 0, 1)
    return v * v * (3 - 2 * v)


def normals(v, f):
    a, b, c = v[f].transpose(1, 0, 2)
    n = np.zeros_like(v)
    face = np.cross(b - a, c - a)
    for col in f.T:
        np.add.at(n, col, face)
    return unit(n)


class Rig:
    """只替换被改动的数据视图，保留稀疏形态键和内嵌图像的字节。"""
    def __init__(self, raw):
        if hashlib.sha256(raw).hexdigest() != BASE:
            raise ValueError('需要首版绑定模型，不能重复裁剪已精修过的成品。')
        n = struct.unpack_from('<I', raw, 12)[0]
        self.doc = json.loads(raw[20:20+n])
        blob = memoryview(raw)[28+n:]
        self.blocks = [blob[v['byteOffset']:v['byteOffset']+v['byteLength']]
                       for v in self.doc['bufferViews']]
        self.parts = {}

    def read(self, index):
        a = self.doc['accessors'][index]
        dtype = {5126:'<f4', 5123:'<u2', 5121:'u1'}[a['componentType']]
        return np.frombuffer(self.blocks[a['bufferView']], dtype).reshape(a['count'], -1)

    def part(self, i, j=0):
        if (i, j) not in self.parts:
            p = self.doc['meshes'][i]['primitives'][j]
            self.parts[i, j] = Part(p, self)
        return self.parts[i, j]

    def encode(self) -> bytes:
        for part in self.parts.values():
            part.flush(self)
        data = bytearray()
        for view, block in zip(self.doc['bufferViews'], self.blocks):
            view.update(byteOffset=len(data), byteLength=len(block))
            data += block
            data += bytes(-len(data) % 4)
        self.doc['buffers'][0]['byteLength'] = len(data)
        meta = json.dumps(self.doc, separators=(',', ':')).encode()
        meta += b' ' * (-len(meta) % 4)
        return (struct.pack('<4s4I', b'glTF', 2, 28+len(meta)+len(data), len(meta),
                                     0x4e4f534a) + meta + struct.pack('<I4s', len(data), b'BIN\0') + data)


class Part:
    def __init__(self, p, rig):
        self.index = dict(p['attributes'], indices=p['indices'])
        self.a = {key:rig.read(i).copy() for key, i in self.index.items()}
        self.additions = []

    @property
    def v(self):
        return self.a['POSITION']

    @property
    def faces(self):
        return self.a['indices'].reshape(-1, 3)

    def sheet(self, rows, closed=True, outward=None, shade=1.0):
        v = np.array(rows, float)
        nr, nc, _ = v.shape
        m = np.arange(nr * nc).reshape(nr, nc)
        if closed:
            m = np.column_stack([m, m[:, 0]])
        a, b, c, d = m[:-1, :-1], m[:-1, 1:], m[1:, 1:], m[1:, :-1]
        f = np.array([a, b, c, a, c, d]).reshape(2, 3, -1).transpose(0, 2, 1).reshape(-1, 3)
        if outward is None:
            outward = v - v.mean(1, keepdims=True)
        v = v.reshape(-1, 3)
        n = normals(v, f)
        if np.sum(n * np.reshape(outward, (-1, 3))) < 0:
            f, n = f[:, ::-1], -n
        self.additions.append((v, n, f, shade))

    def cord(self, points, radius, sides=6):
        p = np.array(points)
        t = unit(np.gradient(p, axis=0))
        u = unit(np.cross(t, np.eye(3)[np.argmin(np.abs(t).max(0))]))
        v = np.cross(t, u)
        a = np.arange(sides)[None, :, None] * tau / sides
        offset = np.sin(a) * u[:, None] + np.cos(a) * v[:, None]
        self.sheet(p[:, None] + offset * np.reshape(radius, (-1, 1, 1)))

    def gem(self, center, radii, count=9):
        u = tau * np.arange(count) / count
        h = np.linspace(-1.52, 1.52, 7)[:, None]
        self.sheet(center + np.array(radii) * np.stack(np.broadcast_arrays(
            np.cos(h)*np.cos(u), np.sin(h), np.cos(h)*np.sin(u)), -1))

    def flush(self, rig):
        attrs = {key:[value] for key, value in self.a.items()}
        off = len(self.v)
        for v, n, f, shade in self.additions:
            fields = dict(POSITION=v, NORMAL=n, indices=(f+off).reshape(-1, 1),
                          JOINTS_0=self.a['JOINTS_0'][0], WEIGHTS_0=self.a['WEIGHTS_0'][0],
                          TEXCOORD_0=[.94757, .22415], COLOR_0=[255*shade]*3+[255])
            for key, items in attrs.items():
                val = np.asarray(fields[key])
                if key == 'JOINTS_0' and 'TEXCOORD_0' in self.a:
                    val = np.array([1, 0, 0, 0])
                if key == 'WEIGHTS_0' and 'TEXCOORD_0' in self.a:
                    val = np.array([1, 0, 0, 0])
                if val.ndim == 1:
                    val = np.broadcast_to(val, (len(v), len(val)))
                items.append(val)
            off += len(v)
        assert off < 65536
        assert np.all(np.linalg.norm(np.vstack(attrs["NORMAL"]), axis=1) > .99)
        for key, values in attrs.items():
            data = np.concatenate(values).astype(self.a[key].dtype)
            assert np.isfinite(data).all()
            acc = rig.doc['accessors'][self.index[key]]
            acc['count'] = len(data)
            if 'min' in acc:
                acc.update(min=data.min(0).tolist(), max=data.max(0).tolist())
            rig.blocks[acc['bufferView']] = data.tobytes()


def coiffure(rig):
    # 将束发部分向上盘、向后颅收。保留原来的透明碎发和 UV，面部顶点不动。
    for j in (0, 1):
        p = rig.part(1, j)
        x, y, z = p.v.copy().T
        mask = z < -.096
        h = smooth(y, 1.835, 1.655)
        t = np.clip((-.096 - z) / .023, 0., 1.)
        a = (y - 1.746) / .086
        q = np.stack([.009 + (x-.009)*(1.23-.09*a) + .009*np.sin(3*a),
                      y + .049*h,
                      z + .045*h + .007*np.cos(3*a)], axis=1)
        p.v[mask] += ((q - p.v)*t[:, None])[mask]
        n = normals(p.v, p.faces)
        p.a['NORMAL'][mask] = unit(.84*n[mask]+.16*p.a['NORMAL'][mask])
    gold, ruby, pearl = [rig.part(i) for i in (29, 30, 31)]
    # 双股镂空发梳，扇骨收束在红宝石下方。顶端以珍珠压住。
    for k in range(-3, 4):
        u = k / 3
        crest = [.01+.048*u, 1.857-.024*u*u, -.116+.021*u*u]
        for side in (-1, 1):
            gold.cord([[.01+.017*u+(.031*u)*s+side*.0033*sin(pi*s),
                        1.81 + (.047-.024*u*u)*s,
                        -.151+.014*u*u+(.035+.007*u*u)*s]
                       for s in np.linspace(0, 1, 11)], .00125)
        pearl.gem(crest, .0031 if k else .0044)
    for k in (-1, 0, 1):
        x = .01 + .023*k
        y = 1.825 - .005*abs(k)
        z = -.151 + .005*abs(k)
        gold.gem([x,y,z], [.008, .009, .004])
        ruby.gem([x,y,z-.0028], [.006, .007, .004])
    for x, z in [(-.081,.019), (.077,.031)]:
        gold.gem([x,1.698,z], [.0046,.0036,.0046])
        gold.cord([[x+.005*cos(t),1.702+.005*sin(t),z] for t in np.linspace(0,tau,17)], .00087)


def contour(field, origin, step):
    """每个经过手套表面的格子取一个顶点，相邻格沿过零边拼成四边形。"""
    signs = field <= 0
    sums = np.zeros((*field.shape, 3))
    counts = np.zeros(field.shape)
    rings = []
    for i in range(3):
        d, u, v = np.roll(np.eye(3, dtype=int), -i, axis=0)
        a = np.argwhere(signs != np.roll(signs, -1, axis=i))
        start, end = field[tuple(a.T)], field[tuple((a+d).T)]
        cut = a + d * (start/(start-end))[:, None]
        ring = a[:, None] - [np.zeros(3, int), u, u+v, v]
        ring[start>0] = ring[start>0, ::-1]
        rings.append(ring)
        for corners in ring.transpose(1, 0, 2):
            sums[tuple(corners.T)] += cut
            counts[tuple(corners.T)] += 1
    mask = counts > 0
    points = origin + step*sums[mask]/counts[mask, None]
    indices = np.zeros_like(counts, dtype=int)
    indices[mask] = np.arange(len(points))
    quads = indices[tuple(np.concatenate(rings).transpose(2, 0, 1))]
    faces = quads[:, [0,1,2,0,2,3]].reshape(-1,3)
    return points, faces


def gloves(rig):
    # 裁去底模中和旧包熔成一块的指尖；切口藏在袖箍内。
    p = rig.part(0)
    x, y, z = p.v[p.faces].mean(1).T
    dist = (abs(x)-.103)*.74 + (y-1.17)*.47 - (z-.15)*.46
    cut = (z > .151 + .013*smooth(abs(x), .055, .015)) & (y < 1.21) & (dist < .004)
    keep, f = np.unique(p.faces[~cut], return_inverse=True)
    for key in p.a:
        p.a[key] = p.a[key][keep] if key != 'indices' else f.reshape(-1, 1).astype(np.uint16)

    # 以毫米设计右手。椭圆截面沿掌骨旋转，指根和掌面以平滑并集缝成一张皮。
    origin, step = np.array([-8, 1025, 106]), 3.1
    x,y,z = [a + step*b for a,b in zip(origin,np.ogrid[:54,:64,:49])]
    field = 1e4
    def join(distance, r):
        nonlocal field
        blend = np.maximum(0, r - np.abs(distance-field))
        field = np.minimum(distance,field) - blend**2/(4*r)

    for cx,cy,cz,rx,ry,rz in [(98,1168,152,28,25,24),(83,1157,170,26,24,22),
                               (67,1146,191,30,22,22),(56,1130,209,32,24,19),
                               (49,1115,222,34,19,13),(47,1106,224,31,13,10)]:
        a, b = x-cx, y-cy
        tilt = .21+.45*smooth(cy,1100,1175)
        depth = z-cz + .28*b
        shape = ((a-tilt*b)**2/rx**2+(b+tilt*a)**2/ry**2)/(1+tilt**2) + (depth/rz)**2
        join((np.sqrt(shape)-1)*min(rx,ry,rz), 8)
    for i,(cx,cy,length,radius) in enumerate([(22,1114,64,9.1),(39,1110,71,9.3),
                                                (56,1108,66,8.8),(72,1106,55,7.8)]):
        t = np.clip((cy-y)/(length-7),0,1)
        dx = x-cx + (10-.8*i)*np.sin(t*pi*.55) - 1.5*(i-1.5)*t
        dz = z-224-2*np.sin(pi*t)+4*t+.75*i
        dy = y-cy+t*(length-7)
        r = radius*(1-.18*t+.045*np.cos(4.6*pi*t))
        join(np.sqrt(dx**2+dy**2+dz**2)-r,1.4+5*smooth(y,1081,1102))
    t = np.clip((1148-y)/42,0,1)
    join(np.sqrt((x-48+22*t)**2+(y-1148+42*t)**2+(z-171+23*t)**2)-13+5*t, 5)
    v, f = contour(field, origin, step)
    v *= .001
    n = normals(v,f)
    p.additions.append((v,n,f,1))
    p.additions.append((v*[-1,1,1], n*[-1,1,1], f[:,::-1],1))


    # 天鹅绒反折至袖内，手腕从同轴内衬穿出，斜看时看不到空筒。
    for i in (42,46):
        cuff = rig.part(i)
        rings = cuff.v.reshape(-1,44,3)
        edge = rings[0]
        middle = edge.mean(0)
        axis = unit(rings[5].mean(0) - middle)
        cuff.sheet([middle + (edge-middle)*scale + axis*depth
                    for scale,depth in [(1,0),(.86,.001),(.56,.003),(.40,.008),(.06,.017)]],
                   True,-axis,.62)


def dress(rig):
    # 所有裙层用同一个变形场，包括盘金和珠绣。保持摆底高度及原有步态权重。
    for i in range(2, 8):
        p = rig.part(i)
        x, y, z = p.v.copy().T
        a = np.arctan2(x, z+.01)
        h = smooth(y, 1.10, .12)
        folds = np.sin(9*a + 2.2*y + .62*np.cos(3*a))
        depth = (.004 + .011*h) * folds + .005*np.sin(14*a - 4*y)
        depth *= smooth(y, 1.055, .79)
        depth += .013*h + .023*h*np.maximum(0,-np.cos(a))
        # 腰下褶裥在背面垂成弧线，向两边髋骨逐渐收窄。
        tail = smooth(y, 1.056, .89) * smooth(y, .53, .79) * smooth(-np.cos(a),-.08,.65)
        swag = np.sin(57*(y-.1*np.cos(a*2)) + 1.3*np.sin(a*3))
        depth += .0048*tail*swag
        p.v[:, 0] += depth*np.sin(a)
        p.v[:, 2] += depth*np.cos(a)
        if i in [2,3,7]:
            p.a['NORMAL'] = unit(.84*normals(p.v, p.faces) + .16*p.a['NORMAL'])
            tone = .87 + .093*folds + .06*swag*tail - .075*smooth(y, .83, 1.035)
            if i == 7:
                tone = .81 + .07*np.sin(196*y+2*np.sin(2*a))
            p.a['COLOR_0'][:, :3] = np.clip(tone[:, None]*p.a['COLOR_0'][:, :3], 0,255)
    # 后领到腰线的公主缝，沿三角形表面取样以贴合原有衣身。
    p = rig.part(0)
    tri = p.v[p.faces]
    tri = tri[tri[:, :, 2].max(1)<0]
    a, b, c = tri.transpose(1,0,2)
    u, v = b-a, c-a
    det = u[:,0]*v[:,1]-u[:,1]*v[:,0]
    det[abs(det)<1e-11] = np.nan

    def back(x, y, relief):
        h, k = x-a[:,0], y-a[:,1]
        s, t = (h*v[:,1]-k*v[:,0])/det, (k*u[:,0]-h*u[:,1])/det
        depths = (a[:,2]+u[:,2]*s+v[:,2]*t)[(s>=0)&(t>=0)&(s+t<=1)]
        return [x,y,depths.min()-relief]

    silk, piping, gold, pearl = [rig.part(i) for i in (7, 8, 9, 11)]
    for side in (-1,1):
        seam = []
        for y in np.linspace(1.13,1.489,48):
            x = .082+.038*smooth(y,1.244,1.54)
            seam.append(back(x*side, y, .0017))
        silk.cord(seam, .0024, 7)
        # 披肩左右对襟。两道纵向折边在肩根收拢，接入后背的包扣。
        rows = []
        for t in np.linspace(0,1,44):
            row = []
            for q in np.linspace(0,1,17):
                w = (.032+.022*q)*t + (.051+.045*q)*sin(pi*t**1.85)
                y = 1.318 + .256*t + .041*(1-q)*(1-t)
                d = .003 + (.003+.005*sin(2*pi*q)**2)*sin(pi*t) - .002*smooth(t,.97,1)
                row.append(back(side*w,y,d))
            rows.append(row)
        silk.sheet(rows, False, [0,0,-1], .84)
        for col in (0,-1):
            piping.cord([v[col] for v in rows], .00147)
    for y in np.linspace(1.149,1.32,9):
        gold.gem(back(0,y,.0025), [.005,.005,.0035])
        pearl.gem(back(0,y,.005), .0038)
    # 沿腰封后中心线回折，结心和两侧缎带一起跟随胸骨。
    for side in (-1, 1):
        rows = []
        for a in np.linspace(0, pi, 28):
            row = []
            for q in np.linspace(-1,1,17):
                x = side*(.012+.119*sin(a))
                y = 1.089+.018*sin(a)+q*(.018+.033*sin(a))
                z = -.152-.037*sin(a)*cos(a)-.014*cos(a)+.007*sin(5*q+a)+.016*sin(a)**4
                row.append([x,y,z])
            rows.append(row)
        silk.sheet(rows, False, [0,0,-1], .86)
        for col in (0,-1):
            piping.cord([row[col] for row in rows], .00139)
    gold.gem([0,1.087,-.163],[.027,.03,.019],15)
    rig.part(10).gem([0,1.087,-.175],[.019,.023,.012],15)
    for a in np.linspace(0,tau,15,endpoint=False):
        pearl.gem([.022*sin(a),1.087+.025*cos(a),-.173],.0032)


def neckline(rig):
    # 沿前肩弧线收窄的对称缎带。
    satin, thread = rig.part(7), rig.part(8)
    tri = rig.part(0).v[rig.part(0).faces]
    a, b, c = tri.transpose(1,0,2)
    u, v = b-a, c-a
    det = u[:,0]*v[:,1]-u[:,1]*v[:,0]
    det[abs(det)<1e-11] = np.nan
    for side in (-1,1):
        rows = []
        for t in np.linspace(.012,.988,40):
            row = []
            for q in np.linspace(0,1,11):
                x = side*(.052+.09*t+.022*sin(pi*t)*q)
                y = 1.565-.152*t+.027*q*sin(pi*t)
                h, k = x-a[:,0], y-a[:,1]
                s, w = (h*v[:,1]-k*v[:,0])/det, (k*u[:,0]-h*u[:,1])/det
                z = (a[:,2]+u[:,2]*s+v[:,2]*w)[(s>=0)&(w>=0)&(s+w<=1)].max()
                row.append([x,y,z+.002+.004*sin(q*pi)*sin(t*pi)-.006*t**12])
            rows.append(row)
        satin.sheet(rows,False,[0,0,1],.75)
        thread.cord([r[0] for r in rows],.00152)
        thread.cord([r[-1] for r in rows],.00128)


def clutch(rig):
    # 手包下沿双层滚边、包盖两侧的扇形金线和包扣花托。
    wire, rim, gold = [rig.part(i) for i in (38,37,39)]
    for side in (-1,1):
        for i in range(4):
            line = []
            for q in np.linspace(0,1,16):
                x = .005 + side*(.011+i*.009+(.088-i*.009)*q)
                y = 1.002+.036*((x-.005)/.108*side)**1.7+.024*(1-q)*i/3
                z = .212-.006*((x-.005)/.108)**8+.002*i/3
                line.append([x,y,z])
            wire.cord(line, .00072,5)
        rim.cord([[.005+side*x,y,.206] for x,y in
                  [(.103,1.111),(.106,1.098),(.107,1.032),(.107,.98),(.103,.971),(.096,.966)]],
                 .0021)
        for i in range(9):
            gold.gem([.005+side*(.022+i*.009),.973,.207], [.0016,.0011,.0011],6)


def refine(raw: bytes) -> bytes:
    rig = Rig(raw)
    gloves(rig)
    dress(rig)
    coiffure(rig)
    neckline(rig)
    clutch(rig)
    return rig.encode()


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source',type=Path)
    parser.add_argument('output',type=Path)
    args = parser.parse_args()
    if args.output.resolve() == args.source.resolve():
        parser.error('输入和输出应分开存放。')
    args.output.write_bytes(refine(args.source.read_bytes()))
