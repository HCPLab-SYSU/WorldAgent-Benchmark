"""侦探的空手。沿用本项目的皮料和袖口裁片，绑定空间毫米，+X 为左手手背。"""

import numpy as np

from art.leading.kit import norm, unit
from art.refine.gloves import join, surface

SLEEVE = "LCuff.Tobacco wool"
BONE = "LCuff"


def sculpt():
    # 椭圆截面的掌丘与变径的各节指骨在同一隐式曲面内缝合，虎口、指蹼连续。
    step = 2.55
    origin = np.array([245., 720., -68.])
    shape = (54, 91, 64)
    x, y, z = [a*step+b for a, b in zip(np.ogrid[tuple(map(slice, shape))], origin)]
    skin = np.full(shape, 200.)

    def pad(center, radii, ease):
        nonlocal skin
        dist = sum(((a-c)/r)**2 for a, c, r in zip((x, y, z), center, radii))
        skin = join(skin, (np.sqrt(dist)-1)*min(radii), ease)

    def digit(rows, ease):
        nonlocal skin
        finger = 200.
        for a, b in zip(rows, rows[1:]):
            axis = np.subtract(b[:3], a[:3])
            delta = (x-a[0], y-a[1], z-a[2])
            t = np.clip(sum(u*v for u, v in zip(axis, delta))/(axis @ axis), 0., 1.)
            dist = np.sqrt(sum((v-u*t)**2 for u, v in zip(axis, delta)))
            finger = join(finger, dist-a[3]-t*(b[3]-a[3]), .9)
        skin = join(skin, finger, ease)

    pad([311, 896, 10], [32, 42, 40], 6)
    pad([317, 858, 8], [26, 44, 44], 9)
    pad([324, 834, 7], [21, 29, 48], 8)
    pad([300, 850, 28], [17, 32, 23], 9)
    # 伸出的食指最直，向尺侧逐渐屈曲。各节外缘轻微起伏，指腹收圆。
    fingers = [
        (40, 825, 11.3, 21, 5, 62), (17, 821, 11.6, 30, 1, 66),
        (-5, 823, 10.7, 36, 0, 58), (-25, 829, 9.4, 38, -5, 46),
    ]
    for z0, h, r, bend, spread, length in fingers:
        digit([
            (326, h+15, z0, r*1.22), (331, h, z0, r*1.08),
            (333, h-.28*length, z0+.38*spread, r*.91),
            (332-.12*bend, h-.48*length, z0+.61*spread, r*.99),
            (331-.43*bend, h-.78*length, z0+.88*spread, r*.86),
            (331-.62*bend, h-.89*length, z0+spread, r*.88),
            (331-bend, h-length, z0+spread, r*.79),
        ], 3.6)
    digit([(303, 858, 30, 18), (293, 838, 44, 16), (285, 822, 54, 13.3),
           (282, 811, 56, 13.8), (281, 793, 53, 11.4)], 6)
    skin += .95*np.sin((y+.19*z)*.55)*np.exp(-((y-874)/10)**2)
    pts, faces, shade = surface(skin, origin, step)
    # 闭合的手套外皮拓扑等同于球面。指间过近时采样格会误接出小孔。
    if 2*len(pts)-len(faces) != 4:
        raise ValueError("侦探左手指缝意外相连")
    # 指关节处的成对短皮褶，沿屈曲方向倾斜，在两侧渐隐。
    normal = norm(pts, faces)
    x, y, z = pts.T
    for z0, h, r, bend, spread, length in fingers:
        side = (z-z0-.61*spread)/r
        u = y-(h-.48*length) + .44*(x-332+.12*bend)-1.8*side**2
        mask = np.clip(1-side**4, 0., 1.) * np.clip(normal[:, 0]*2., 0., 1.)
        fold = mask*(np.exp(-((u-2)/1.8)**2) + .72*np.exp(-((u+3)/1.6)**2))
        pts -= normal*(.74*fold[:, None])
        shade *= 1-.36*fold
    return pts, faces, shade


def fit(s, glove, edge, binding, projection):
    pts, faces, shade = sculpt()
    s.push(BONE, glove, pts, faces, shade)
    # 三道皮革压缝从手腕向指间展开，按实际手背外表面找落点。
    hand = projection(pts[faces][:, :, [1, 2, 0]])
    for k in (-1, 0, 1):
        seam = []
        for t in np.linspace(0, 1, 22):
            y, z = 875-46*t, 8+k*(13+9*t)
            x = hand.cast(y, z, cap=400)
            if x < 300:
                raise ValueError("左手压缝失去贴合")
            seam.append((x, y, z))
        s.line(BONE, edge, seam, [1.13*np.sin(np.pi*t)**.32+.12 for t in np.linspace(0, 1, 22)], 6)

    # 原裁片底面封死了袖口。保留外圈缝边和全部袖管，接入内翻的衬里。
    node = next(i for i, n in enumerate(s.doc["nodes"]) if n["name"] == SLEEVE)
    rim = s.positions(node)[:32]*1000
    tri = s.triangles(node)
    cap = np.all(tri < len(rim), axis=1)
    if cap.sum() != len(rim)-2:
        raise ValueError("侦探左袖口裁片结构改变")
    shell = dict(s.prim(node), indices=s.acc(tri[~cap].ravel(), 5123, "SCALAR"))
    s.doc["meshes"][s.parts[SLEEVE]] = dict(primitives=[shell])
    center = rim.mean(0)
    radial = rim-center
    axis = unit(np.cross(radial[0], radial[8]))
    rows = [center+r*radial+h*axis for r, h in
            [(1., 0), (.96, -.7), (.91, .5), (.87, 4), (.84, 13), (.71, 21), (.32, 24)]]
    shades = np.repeat([1., .95, .8, .55, .29, .15, .08], len(rim))
    s.sheet(BONE, binding, rows, c=shades, reverse=True)
