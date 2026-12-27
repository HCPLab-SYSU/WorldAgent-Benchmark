"""作家双手与皮面精装书。使用现有服装、手部贴图和骨架，原资产许可见 licenses/CREDITS.md。
从 tools/company/bind.py 接收已绑定的原始 GLB。尺寸按毫米绘制，写回时换算成米。
"""
import hashlib
import json
import struct
from math import pi, tau

import numpy as np

from .butler import Rig, unit

BASE = "207415a1fad69f2180a84c24a45ae5e08c838695fdcc86b34342046bb5295d1e"
COAT, SKIN, LEATHER, GOLD, PAPER = 0, 1, 3, 4, 6
# 持书坐标系。X 从书页指向掌心，Z 沿书脊指向书的前端，Y 向上。
S, C = np.sin(.51), np.cos(.51)
BASIS = np.array([[C, 0, S], [0, 1, 0], [-S, 0, C]])
ORIGIN = np.array([228., 796., -56.]) @ BASIS


def normals(points, faces):
    a, b, c = points[faces].transpose(1, 0, 2)
    out = np.zeros_like(points)
    n = unit(np.cross(b - a, c - a))
    for column in faces.T:
        np.add.at(out, column, n)
    return unit(out)


class Writer(Rig):
    def __init__(self, raw):
        if hashlib.sha256(raw).hexdigest() != BASE:
            raise ValueError("需要 0352561 的原版 writer_rig.glb 或 --base-rig 输出")
        size, = struct.unpack_from("<I", raw, 12)
        self.doc = json.loads(raw[20:20 + size])
        data = raw[28 + size:]
        self.blocks = [data[v["byteOffset"]:v["byteOffset"] + v["byteLength"]]
                       for v in self.doc["bufferViews"]]
        self.parts = self.doc["meshes"][0]["primitives"]

    def add(self, material, rows, color=1., bone=15, caps=True, reverse=False, seam=None):
        """以连续闭合截面放样。袖根复制边界处的法线、蒙皮和坐标，避免运动时开缝。"""
        grid = np.asarray(rows)
        m, n, _ = grid.shape
        pts = grid.reshape(-1, 3) @ BASIS + ORIGIN
        ids = np.arange(m*n).reshape(m, n)
        nxt = np.roll(ids, -1, axis=1)
        quads = np.stack((ids[:-1], nxt[:-1], nxt[1:], ids[1:]), axis=2).reshape(-1, 4)
        faces = quads[:, [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3)
        if material == COAT and caps:
            # 贴袋正面贴着侧腰弯曲，在折边之间纵向走线。
            for ring in (ids[0, ::-1], ids[-1]):
                strip = np.stack((ring[:n//2], ring[::-1][:n//2]), axis=1)
                quads = np.c_[strip[:-1, 0], strip[1:, 0], strip[1:, 1], strip[:-1, 1]]
                faces = np.vstack([faces, quads[:, [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3)])
        elif caps:
            for ring in [ids[0, ::-1], ids[-1]]:
                faces = np.vstack([faces, np.c_[ring, np.roll(ring, -1), np.full(n, len(pts))]])
                pts = np.vstack((pts, pts[ring].mean(0)))
        if reverse:
            faces = faces[:, ::-1]
        self.append_mesh(material, pts, faces, color, bone, seam, m)

    def append_mesh(self, material, pts, faces, color, bone, seam=None, m=0):
        count = len(pts)
        uv = np.zeros((count, 2))
        if material == COAT:
            uv[:] = [.0957, .0869]
            uv += ((pts[:,:2]-[155,920]) if bone == 0 else
                   (pts[:, 1:]-[940,50])) * .000104
        if material == SKIN:
            uv[:] = [.10058, .9094]
            uv += (pts[:, :2] * .00014) - [.037, .113]
        rgb = np.broadcast_to(color, (count, 3))
        values = dict(POSITION=pts * .001, NORMAL=normals(pts, faces),
                      TEXCOORD_0=uv, COLOR_0=np.rint(np.c_[rgb, np.ones(count)] * 65535),
                      JOINTS_0=np.tile([bone, 0, 0, 0], (count, 1)),
                      WEIGHTS_0=np.tile([1., 0., 0., 0.], (count, 1)))
        if material in (LEATHER, PAPER) and m == 4:
            n = (count-2) // m
            ids = np.arange(n*m).reshape(m,n)
            # 平面封板和纸帖的法线独立于周围圆角。
            for ring, sign in [(ids[0], -1), (ids[-1], 1)]:
                values["NORMAL"][ring] = sign * unit(pts[-1]-pts[-2])
        part = self.parts[material]
        idx = part["indices"]
        self.put(idx, np.vstack((self.array(idx), faces.reshape(-1, 1) + len(self.positions(material)))))
        for tag, index in part["attributes"].items():
            prior = self.array(index)
            if seam is not None and tag not in ("TEXCOORD_0", "COLOR_0"):
                values[tag][:len(seam)] = prior[seam]
            self.put(index, np.vstack((prior, values[tag])))


def section(profile, sides=32):
    """袖子、衬衫及手掌的横截面。每行是中心三坐标和长短半轴。"""
    rows = np.asarray(profile)
    a = np.arange(sides) * tau / sides
    return rows[:, None, :3] + np.stack((rows[:, 3:4] * np.cos(a),
             np.zeros((len(rows), sides)), rows[:, 4:5] * np.sin(a)), axis=2)


def right_hand(rig):
    # 右手沿用原网格的五指、指甲和掌纹。稍展开指根，食指前伸，无名指和小指向内收。
    part = rig.parts[SKIN]
    attr = part["attributes"]
    pts = rig.positions(SKIN).astype(float) * 1000.
    x, y, z = pts.T
    bend = np.clip((798 - y) / 63, 0, 1)
    z += bend * (z - 84) * .39
    x += bend * np.interp(z, [54, 73, 94, 113], [11, 5, 0, -9])
    y += bend * np.interp(z, [54, 73, 94, 113], [7, 3, 0, -4])
    # 收起供体衬袖在右腕露出的深色窄边。
    y += np.clip((y - 838.) / 23, 0, 1) * 13
    face = rig.array(part["indices"]).reshape(-1, 3)
    rig.put(attr["NORMAL"], normals(pts, face))
    rig.put(attr["POSITION"], pts * .001)


def sleeve(rig):
    # 原衣摆、袖子、手和书彼此焊接。只移除旧三角面，保留主面顶点编号供裁衣脚本取样。
    main = rig.parts[COAT]
    attr = main["attributes"]
    p = rig.positions(COAT) * 1000
    x, y, z = p.T
    cut = (y < 1029) & (y > 764) & ((x > 205) | ((x > 80) & (z > 70) & (x + .8*z > 255)))
    f = rig.array(main["indices"]).reshape(-1, 3)
    f = f[~cut[f].any(1)]
    rig.put(main["indices"], f.reshape(-1, 1))
    # 书移开后，衣摆上原有的前臂权重会随书拉扯，移给骨盆。
    mask = (x > 47) & (((x < 200) & (y < 1095)) | ((x < 206) & (y < 1029)))
    bones = rig.array(attr["JOINTS_0"]).copy()
    weights = rig.array(attr["WEIGHTS_0"]).copy()
    move = mask[:, None] & (bones == 15)
    bones[move] = 0
    for i in range(1, 4):
        for j in range(i):
            duplicate = mask & (bones[:, i] == bones[:, j])
            weights[duplicate, j] += weights[duplicate, i]
            weights[duplicate, i] = 0
    rig.put(attr["JOINTS_0"], bones)
    rig.put(attr["WEIGHTS_0"], weights)
    # 跨 UV 缝配对各边。分别追踪夹克、袖口两个开口。
    _, weld = np.unique(p.round(2), axis=0, return_inverse=True)
    edges = np.stack((f, np.roll(f, -1, axis=1)), axis=2).reshape(-1, 2)
    _, index, counts = np.unique(np.sort(weld[edges], axis=1), axis=0,
                                 return_index=True, return_counts=True)
    link = {weld[a]: (a, weld[b]) for a, b in edges[index[counts == 1]]}

    def rim(start, count):
        key = weld[start]
        loop = []
        for _ in range(count):
            i, key = link[key]
            loop.append(i)
        assert key == weld[start]
        return loop

    edge = rim(4877, 43)
    # 原书芯曾和下摆黏连。沿原开口周围的两圈布料松弛尖褶，补出微凸的弧面。
    border = weld[edge]
    pairs = weld[edges]
    loc = np.zeros((weld.max()+1, 3))
    loc[weld] = p
    degree = np.bincount(pairs[:, 0], minlength=len(loc))[:, None]
    patch = np.zeros(len(loc), bool)
    patch[border] = True
    patch[pairs[patch[pairs[:, 0]], 1]] = True
    for _ in range(12):
        avg = np.zeros_like(loc)
        np.add.at(avg, pairs[:, 0], loc[pairs[:, 1]])
        avg[border] += loc[border].mean(0) * .25
        div = degree.astype(float)
        div[border] += .25
        loc[patch] += .42 * (avg[patch] / div[patch] - loc[patch])
    # 把补面边缘复原到与右侧相近的圆弧上。
    local = (loc[patch] - ORIGIN) @ BASIS.T
    local[:, 0] = -.00195*(local[:, 2]-44)**2 - 27 - .00015*(local[:, 1]-128)**2
    loc[patch] = local @ BASIS + ORIGIN
    p = p.astype(float)
    p[patch[weld]] = loc[weld[patch[weld]]]
    shell = (p[edge] - ORIGIN) @ BASIS.T
    center = shell.mean(0)
    center[0] += 5.
    positions = rig.positions(COAT).copy()
    positions[patch[weld]] = p[patch[weld]]*.001
    rig.put(attr["POSITION"], positions)
    rig.add(COAT, [shell, .58*shell+.42*center, .13*shell+.87*center],
            [.99, .50, .60], bone=0, reverse=True, caps=False, seam=edge)
    # 收拢内圈。中心采用一片三角扇，不重复占用原衣摆顶点。
    first = len(p) + 2*len(edge)
    fan = np.array([[first, first+i+1, first+i] for i in range(1, len(edge)-1)])
    rig.put(main["indices"], np.vstack((rig.array(main["indices"]), fan.reshape(-1, 1))))
    # 新旧法线沿焊缝共享。
    faces = rig.array(main["indices"]).reshape(-1, 3)
    points = rig.positions(COAT).astype(float)
    normal = rig.array(attr["NORMAL"]).copy()
    group = np.r_[weld, np.arange(len(points)-len(p)) + len(loc)]
    group[len(p):len(p)+len(border)] = border
    unique = np.zeros((group.max()+1, 3))
    unique[group] = points
    smooth = normals(unique, group[faces])
    changed = np.r_[patch[weld], np.ones(len(points)-len(p), bool)]
    normal[changed] = smooth[group[changed]]
    rig.put(attr["NORMAL"], normal)

    edge = rim(2217, 29)[::-1]
    top = (p[edge] - ORIGIN) @ BASIS.T
    a = np.arctan2(top[:, 2]-top[:, 2].mean(), top[:, 0]-top[:, 0].mean())
    sleeve_rows = [top]
    for u, h, v, rx, rz in [(43, 207, -36, 55, 60), (67, 155, -26, 48, 54),
                              (70, 124, -15, 49, 54), (70, 105, -11, 50, 55),
                              (70, 102, -11, 49, 54), (70, 101, -11, 38, 43)]:
        sleeve_rows.append(np.stack((u+rx*np.cos(a), np.full_like(a, h), v+rz*np.sin(a)), axis=1))
    # 袖肘的麂皮补片延续原来的深色边缘。
    tint = np.tile([.99, .50, .60], (len(sleeve_rows), len(edge), 1))
    dark = np.clip((p[edge, 0] - 290) / 16, 0, 1) * np.clip((75-p[edge, 2])/26, 0, 1)
    tint[:2] *= 1. - np.array([1., .40])[:, None, None]*dark[None,:,None]*[.4, .64, .80]
    rig.add(COAT, sleeve_rows, tint.reshape(-1, 3), seam=edge, caps=False)
    rig.add(PAPER, section([(70, 109, -11, 45, 48), (70, 90, -11, 46, 50),
                            (70, 88, -11, 45, 49), (70, 87, -11, 38, 42)]))
    rig.add(GOLD, section([(70, 93, -11, 46.3, 50.3), (70, 91, -11, 46.3, 50.3)]), caps=False)


def pocket(rig):
    # 覆盖拆书后重缝的左侧衣摆，带滚边的袋盖随骨盆，一并避让持书的手。
    def row(h, inset, height, depth):
        points = []
        for t in np.linspace(0., pi, 16):
            z = 94 - (79-inset) * np.cos(t)
            x = -24 - .0019*(z-48)**2 - .0007*max(0, z-105)**2
            x -= .0019*max(0, z-130)**2 + .0014*min(0, z-48)**2
            y = h + (z-95)*.055
            points.append((x-depth, y+height, z))
        return points

    def panel(profile, color):
        rows = []
        for h, inset, half, depth in profile:
            rows.append(row(h, inset, half, depth) + row(h, inset, -half, depth)[::-1])
        rig.add(COAT, rows, color, bone=0)

    panel([(140, 0, 88, 8), (140, 0, 88, 1), (140, 2, 86, 0),
           (140, 6, 82, 0), (140, 7, 81, .75), (140, 8, 80, 0)], [.91, .44, .54])
    panel([(207, 0, 25, 7), (207, 0, 25, -2), (207, 2, 23, -4),
           (207, 4, 21, -4)], [.88, .39, .46])


def hand_surface(field, origin, step):
    """从手部有符号距离场提取连续皮肤，指根与手掌之间没有重叠的封口。"""
    inside = field < 0
    accumulator = np.zeros((*field.shape, 4))
    quads = []
    for axis in range(3):
        a = np.array(np.where(np.diff(inside, axis=axis))).T
        along, u, v = np.roll(np.eye(3, dtype=int), -axis, axis=0)
        left, right = field[tuple(a.T)], field[tuple((a+along).T)]
        hit = a + (left/(left-right))[:, None]*along
        quad = np.stack((a, a-u, a-u-v, a-v), axis=1)
        for loc in quad.transpose(1, 0, 2):
            accumulator[tuple(loc.T)] += np.c_[hit, np.ones(len(a))]
        quad[left > 0] = quad[left > 0, ::-1]
        quads.append(quad)
    active = accumulator[..., 3] > 0
    idx = np.zeros(field.shape, dtype=int)
    idx[active] = np.arange(active.sum())
    values = accumulator[active]
    pts = origin + step * values[:, :3]/values[:, 3:4]
    quad = idx[tuple(np.concatenate(quads).transpose(2, 0, 1))]
    faces = quad[:, [[0, 1, 2], [0, 2, 3]]].reshape(-1, 3)
    edges = np.stack((quad, np.roll(quad, 1, axis=1)), axis=2).reshape(-1, 2)
    degree = np.bincount(edges[:, 0])[:, None]
    for _ in range(3):
        summed = np.zeros_like(pts)
        np.add.at(summed, edges[:, 0], pts[edges[:, 1]])
        pts += .45*(summed/degree-pts)
    return pts, faces


def grip(rig):
    # 左腕收进衬袖，掌心向内，拇指压着封面，其余四指从书脊下方托住。
    step = 2.62
    origin = np.array([-47., -37., -66.])
    x, y, z = np.ogrid[:61, :66, :63]
    x, y, z = x*step+origin[0], y*step+origin[1], z*step+origin[2]

    def unite(a, b, radius):
        return np.minimum(a, b) - np.maximum(0, radius-np.abs(a-b))**2 / (4*radius)

    def finger(path):
        result = 1e3
        for start, end in zip(path, path[1:]):
            dx, dy, dz, dr = np.subtract(end, start)
            u, v, w = x-start[0], y-start[1], z-start[2]
            t = np.clip((u*dx + v*dy + w*dz) / (dx*dx+dy*dy+dz*dz), 0, 1)
            d = np.sqrt((u-dx*t)**2 + (v-dy*t)**2 + (w-dz*t)**2) - start[3] - dr*t
            result = unite(result, d, 1.4)
        return result

    # 截面按腕部、掌骨、指节渐变。拇指外展时，大鱼际与腕部平顺过渡。
    h = np.clip(y, 16., 94.)
    span = np.interp(h, [16, 33, 56, 82, 94], [39, 43, 40, 32, 34])
    mid = np.interp(h, [16, 31, 48, 65, 80, 94], [36, 36, 40, 49, 60, 65])
    size = np.interp(h, [16, 33, 68, 94], [16, 20, 23, 24])
    palm = np.sqrt((x-mid)**2 + ((z+.09*h)*size/span)**2 + ((y-h)*1.26)**2) - size
    for pos, r, tip in [(-30, .83, 12), (-11, .95, 24), (9, 1., 31), (30, .96, 27)]:
        curve = [(39, 27, 10), (38, 14, 10.6), (36, 7, 10.1), (29, -3, 9.6),
                 (14, -9, 9.3), (8, -10, 9.8), (-1, -10, 8.8), (-15, -7, 8.4),
                 (-21, -4, 9.), (-25, 3, 8.3), (-25, tip*.74, 8.2), (-24, tip, 7.7)]
        bone = [(a, b, pos*(1+.046*k/len(curve)), c*r) for k, (a, b, c) in enumerate(curve)]
        palm = unite(palm, finger(bone), np.clip(y*.40, .65, 9.))
    thumb = finger([(49, 63, 14, 18), (42, 59, 28, 16.6), (35, 58, 41, 13.4),
                    (29, 56, 53, 11.6), (28, 54, 61, 11.1), (26, 47, 76, 8.7)])
    pts, faces = hand_surface(unite(palm, thumb, 8.), origin, step)
    x, y, z = pts.T
    # 贴书的指腹微压平，虎口、指缝和指节按同一张手部贴图着色。
    press = np.clip((y-4.)/5., 0, 1)
    x += press*np.sign(x)*np.maximum(17.6-np.abs(x), 0.)
    shade = .96 - .095*np.exp(-((y-16.)/10.)**2) - .1*np.exp(-((z-41.)/12.)**2)
    rig.append_mesh(SKIN, pts @ BASIS + ORIGIN, faces, shade[:, None]*[1., .96, .93], 15)


def book(rig):
    # 硬壳封板、书芯及压金边。封面无字，不携带任何案件信息。
    wine = [.79, .35, .53]

    def plate(material, x, half, low, high, back, front, radius, bevel, color):
        # 沿 X 轴放样，截面是圆角矩形。封面与书芯的边缘分别倒角。
        rings = []
        for dx, shrink in [(-half, bevel), (-half+bevel, 0), (half-bevel, 0), (half, bevel)]:
            ring = []
            for i, (y, z) in enumerate([(high-radius, front-radius), (low+radius, front-radius),
                                         (low+radius, back+radius), (high-radius, back+radius)]):
                for a in np.linspace(i*pi/2, (i+1)*pi/2, 5):
                    ring.append((x+dx, y+(radius-shrink)*np.cos(a), z+(radius-shrink)*np.sin(a)))
            rings.append(ring)
        rig.add(material, rings, color)

    for side in (-1, 1):
        plate(LEATHER, 15.6*side, 2.2, 10, 162, -66, 153, 3.7, 1.2, wine)
        for t, width, tint in [(9, 1.2, .72), (12, .52, .65)]:
            frame = []
            for offset, height in [(0, 17.95), (width, 18.04)]:
                line = []
                for i, (y, z) in enumerate([(162-t-4, 153-t-4), (21+4, 153-t-4),
                                             (21+4, -66+t+4), (162-t-4, -66+t+4)]):
                    for a in np.linspace(i*pi/2, (i+1)*pi/2, 6):
                        line.append((height*side, y+(4-offset)*np.cos(a), z+(4-offset)*np.sin(a)))
                frame.append(line)
            rig.add(GOLD, frame, tint, caps=False, reverse=side < 0)
    # 略有参差的纸帖，外缘避开封皮。纸张的暖灰阴影由顶点色承担。
    for i in range(9):
        shift = (.26, -.31, .18, .32)[i % 4]
        plate(PAPER, 3*(i-4), 1.50, 11, 158+shift, -62, 149+shift, .75, .25,
              np.array([.80, .70, .58]) * (1.-.065*(i % 3)))
    for z, end, r, color in [(-66, 153, 17.9, wine)] + [
            (at, at+5., 18.9, [.62, .31, .49]) for at in (-48, -32, 113, 129)]:
        a = np.arange(24) * tau / 24
        rig.add(LEATHER, [[(r*np.cos(t), 13+12*(r/18)*np.sin(t), pos) for t in a]
                           for pos in (z, end)], color)


def refine(raw: bytes) -> bytes:
    rig = Writer(raw)
    right_hand(rig)
    sleeve(rig)
    pocket(rig)
    grip(rig)
    book(rig)
    return rig.encode()
