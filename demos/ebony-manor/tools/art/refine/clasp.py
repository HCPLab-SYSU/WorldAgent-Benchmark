"""医生两手交搭。以毫米绘制，输入是 collar.refine 的成品，沿用原腕口和胸骨权重。
服装来源见 licenses/CREDITS.md。掌、指、指甲及内袖均为下方程序建模。
"""
import hashlib

import numpy as np

from .butler import unit
from .collar import Suit
from .writer import hand_surface, normals


BASE = "72c9c3e0989ca66c732e9c2368009ef989956082b7be4e5b9f528aa50444b273"
# 两条有向袖口环。以位置焊接跨 UV 岛的缝边，沿连通面剔除中间的旧手型。
RIMS = [
    [8249, 8247, 8243, 8524, 8851, 9172, 10230, 10477, 10695, 10485, 10490, 10492,
     10247, 9963, 9962, 9856, 9752, 9625, 9460, 9307, 8937, 8607, 8606],
    [9396, 9559, 9703, 9826, 9932, 9931, 10022, 10302, 10541, 10750, 10932,
     10761, 10558, 10562, 10324, 10049, 9026, 9029],
]
CENTER = np.array([0., 1092., 220.])


def cuffs(suit):
    v = suit.positions(0)
    f = suit.array(suit.parts[0]["indices"]).reshape(-1, 3)
    _, ids = np.unique(np.round(v*100000), axis=0, return_inverse=True)
    rim = np.isin(ids, ids[np.concatenate(RIMS)])
    remove = np.arange(len(v)) == 41
    while True:
        grow = np.isin(ids, ids[f[remove[f].any(1)]]) & ~rim
        if np.array_equal(grow, remove):
            break
        remove = grow
    assert remove.sum() == 777
    # 与原白大褂的开口逐点对齐，内衬向袖筒翻折。
    lining = []
    for side, ring in zip((-1, 1), RIMS):
        seam = v[ring].astype(float)*1000
        u = np.array([side*.655, 0, .755])
        axis = np.array([-side*.755, 0, .655])
        base = CENTER + [side*86, 0, 0]
        angle = np.unwrap(np.arctan2(seam[:, 1]-base[1], (seam-base) @ u))
        a = .65*angle + .35*(angle[0] - side*np.arange(len(ring))*2*np.pi/len(ring))
        rows = [seam]
        for l, width, height in [(6, 34, 46), (9, 33, 45), (10, 31, 43), (8, 29, 41),
                                 (3, 28, 39), (-3, 22, 32), (-7, 1, 1)]:
            rows.append(base + axis*l + width*np.cos(a[:, None])*u +
                        height*np.sin(a[:, None])*[0, 1, 0])
        lining.append((np.asarray(rows)[:, ::-1], True))
    suit.retain(0, ~remove)
    suit.sew(1, 0, lining)


def unite(a, b, radius):
    return np.minimum(a, b) - np.maximum(0, radius-np.abs(a-b))**2/(4*radius)


# 指节各有独立的弯曲、粗细和长度。外手四指向下收拢，末节贴着内手掌背。
OUTER = [
    [(-42, 21, 42, 13), (-23, 25, 57, 11.7), (4, 25, 67, 9.7),
     (11, 24, 67, 10.6), (32, 20, 60, 8.6), (38, 19, 57, 9.1), (54, 16, 45, 8.1)],
    [(-43, 4, 44, 13), (-22, 2, 60, 12), (8, 1, 69, 10.3),
     (15, 0, 68, 10.7), (36, -3, 61, 9.0), (42, -4, 57, 9.5), (64, -8, 39, 8.3)],
    [(-44, -13, 43, 12), (-24, -18, 58, 11.4), (5, -22, 65, 9.3),
     (12, -23, 64, 10), (33, -25, 57, 8.4), (39, -26, 53, 9), (53, -28, 40, 8)],
    [(-47, -23, 38, 10), (-31, -34, 50, 10), (-6, -42, 56, 8.1),
     (1, -43, 54, 8.7), (17, -45, 49, 7.5), (21, -45, 47, 8.0), (34, -44, 38, 7.1)],
    [(-66, 15, 13, 18), (-52, 25, 23, 16), (-38, 35, 32, 13),
     (-25, 41, 36, 12), (-10, 44, 43, 11.9), (8, 45, 46, 10.3), (26, 42, 45, 9.9)],
]
INNER = [
    [(62, 13, 10, 18), (41, 28, 13, 16), (24, 41, 16, 12),
     (8, 49, 18, 11.5), (-14, 51, 17, 9.5)],
]
for y, length, r in [(21, 48, 10.1), (1, 56, 10.3), (-19, 50, 9.7), (-37, 33, 8.4)]:
    INNER.append([(35, y*.76, 25, r+2), (15, y, 33, r+1), (-9, y-3, 35, r),
                  (-length*.68, y-6, 27, r-.4), (-length, y-5, 11, r-1.6)])


def sculpt(outer):
    # 两个距离场各自出网格，在接触处保留掌背和指腹之间的细缝。
    origin = np.array([-136., -66., -68.])
    step = 2.34
    x, y, z = [origin[k]+step*i for k, i in enumerate(np.ogrid[:119, :60, :72])]
    t = -x if outer else x
    wrist = np.clip(t, 34 if outer else 20, 103)
    path = [20, 34, 48, 69, 86, 103]
    mid = np.interp(wrist, path, [55, 49, 39, 19, 3, -13] if outer else [34, 31, 24, 14, 3, -13])
    width = np.interp(wrist, path, [40, 43, 44, 40, 35, 32])
    thick = np.interp(wrist, path, [16, 18, 20, 24, 26, 24])
    h = (y+4)/width
    palm = np.sqrt((t-wrist)**2 + (h*thick)**2 + (z-mid+6*h*h)**2) - thick
    digits = OUTER if outer else INNER
    for path in digits:
        field = np.full_like(palm, 1e3)
        for start, end in zip(path, path[1:]):
            dx, dy, dz, dr = np.subtract(end, start)
            # 只采样该指节及过渡区，避免逐节扫描整个手掌的体素。
            lo = np.floor((np.minimum(start[:3], end[:3])-origin-33)/step).astype(int)
            hi = np.ceil((np.maximum(start[:3], end[:3])-origin+33)/step).astype(int)
            i, j, k = [slice(max(0, a), b) for a, b in zip(lo, hi)]
            u, v, w = x[i]-start[0], y[:, j]-start[1], z[:, :, k]-start[2]
            a = np.clip((u*dx+v*dy+w*dz)/(dx*dx+dy*dy+dz*dz), 0, 1)
            dist = np.sqrt((u-a*dx)**2 + (v-a*dy)**2 + (w-a*dz)**2)-start[3]-dr*a
            field[i,j,k] = unite(field[i,j,k], dist, 1.5)
        palm = unite(palm, field, 11 if not outer or path is OUTER[-1] else np.clip((-x-5)*.6, .25, 12))
    # 两掌沿同一曲面相切。手指贴合掌背，拇指在上方错开。
    contact = np.interp(x, [-120,-69,-55,-36,-20,0,18,38,56,70,120],
                        [-89,-2,20,32,42,51,52,47,38,33,33]) - .009*y**2
    wall = contact-z if outer else z-contact
    weight = np.clip((83-abs(x))/17, 0, 1)
    palm -= weight * (unite(-palm, -wall, 4) + palm)
    # 避免相邻指间的斜向体素共边导致非流形的细丝。
    for _ in range(4):
        changed = False
        for axis in range(3):
            grid = np.moveaxis(palm, axis, 0)
            a, b, c, d = grid[:, :-1, :-1], grid[:, :-1, 1:], grid[:, 1:, 1:], grid[:, 1:, :-1]
            cross = ((a<0)==(c<0)) & ((b<0)==(d<0)) & ((a<0)!=(b<0))
            if np.any(cross):
                changed = True
                for low, high in ((a,c), (b,d)):
                    low[cross & (low<0) & (low>=high)] = .18
                    high[cross & (high<0) & (low<0)] = .18
        if not changed:
            break
    pts, faces = hand_surface(palm, origin, step)
    n = normals(pts, faces)
    x, y, z = pts.T
    # 关节和指尖的暖色、指间暗部及修短的指甲。
    shade = .90-.24*(1-n[:, 2]**2)*np.clip((z-37)/25, 0, 1)
    shade -= .26*np.clip((abs(x)-68)/29, 0, 1)
    colors = shade[:, None]*[.59, .276, .183]
    if outer:
        # 掌骨向腕部聚拢，关节背侧的筋腱轻微隆起。
        ridge = np.zeros(len(pts))
        for path in digits[:4]:
            height = path[1][1]*np.clip((x+120)/94, .36, 1.)
            ridge += np.exp(-((y-height)/4.8)**2-((x+44)/22)**2)
            joint = np.exp(-((x-path[3][0])/5.2)**2-((y-path[3][1])/8)**2)
            colors *= 1 + joint[:, None]*[.003, -.056, -.04]
        pts += (.94*ridge*np.maximum(n[:,2], 0))[:, None]*n
        for path in digits:
            tip = np.array(path[-1][:3])
            along = unit(tip-path[-2][:3])
            up = [0, 1, .2] if path is OUTER[-1] else [0, 0, 1]
            across = unit(np.cross(up, along))
            normal = np.cross(along, across)
            q = pts-tip
            colors *= 1 + np.exp(-np.sum(q*q, axis=1)/230)[:, None]*[.07, -.05, -.055]
            a = (q@along+2.5)/7
            b = (q@across)/(path[-1][3]*.64)
            mask = np.clip((1.15-a**2-b**2)*3, 0, 1)*(q@normal>4)
            pts += mask[:, None]*normal*.32
            colors += mask[:, None]*[.19, .129, .111]
    return pts+CENTER, faces, colors


def skin(suit):
    # 独立的皮肤表面不受白大褂的织物着色器影响。继续使用胸骨保持交握。
    doc = suit.doc
    mat = len(doc["materials"])
    doc["materials"].append({"name": "Clasp", "pbrMetallicRoughness": {
        "metallicFactor": 0, "roughnessFactor": .61}})
    part = {"attributes": {}, "material": mat}
    suit.parts.append(part)
    a, f, c = sculpt(True)
    b, g, d = sculpt(False)
    pts = np.vstack((a, b))
    faces = np.vstack((f, g+len(a)))
    k = len(pts)
    values = dict(POSITION=pts*.001, NORMAL=normals(pts, faces),
                  COLOR_0=np.rint(np.c_[np.vstack((c, d)), np.ones(k)]*65535),
                  JOINTS_0=np.tile([1, 0, 0, 0], (k, 1)), WEIGHTS_0=np.tile([1., 0., 0., 0.], (k, 1)))
    for tag, data in [*values.items(), ("indices", faces.reshape(-1, 1))]:
        dst = part if tag == "indices" else part["attributes"]
        src = suit.parts[0] if tag == "indices" else suit.parts[0]["attributes"]
        acc = doc["accessors"][src[tag]].copy()
        view = doc["bufferViews"][acc["bufferView"]].copy()
        acc["bufferView"] = len(suit.blocks)
        doc["bufferViews"].append(view)
        suit.blocks.append(b"")
        dst[tag] = len(doc["accessors"])
        doc["accessors"].append(acc)
        suit.put(dst[tag], data)


def refine(name: str, raw: bytes) -> bytes:
    if name != "doctor" or hashlib.sha256(raw).hexdigest() != BASE:
        raise ValueError("需要医生已完成 collar.refine 的绑定模型")
    suit = Suit(raw)
    cuffs(suit)
    skin(suit)
    return suit.encode()
