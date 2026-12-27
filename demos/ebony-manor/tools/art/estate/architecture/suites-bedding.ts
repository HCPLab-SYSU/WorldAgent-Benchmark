import { Bench, half, pi, sin, cos, wood, tex, bronze, brass, gold, mahog, ivory, type Finish, type Vec } from './workshop'
import { linen, alabaster, signs, molding, turnedLeg, drawer } from './suites-craft'
import { fabric, fringedThrow } from './suites-textiles'

type Counterpane = { w: number; cover: number; trim: number; embroidery: number }

/** A mitered box-pleat cover; the foot skirt is folded around the corners.
 * Crown, turned posts and drape are separate so each bed has its own silhouette.
 */
function coverlet(b: Bench, { w, cover, trim, embroidery }: Counterpane) {
  const hw = w * 0.5
  b.bevel(0, 0.505, -0.021, w - 0.034, 0.249, 2.322, 0.112, linen, 0, 0, 0, 3)
  b.bevel(0, 0.644, 0.266, w + 0.016, 0.165, 1.819, 0.081, cover, 0, 0, 0, 3)
  b.bevel(0, 0.699, -0.503, w + 0.035, 0.133, 0.396, 0.061, alabaster, 0, 0.056, 0, 2)
  b.box(0, 0.759, -0.374, w - 0.085, 0.009, 0.023, trim, 0, 0.056)
  // 绣面沿菱格绗缝微微鼓起。床尾毯两边分开搭至床架外侧。
  fabric(b, 36, 24, (u, v) => [
    (w - 0.205) * (u - 0.5),
    0.729 + 0.013 * Math.abs(sin(pi * (u * 6 + v * 4)) * sin(pi * (u * 6 - v * 4))),
    1.1145 - v * 1.247
  ], tex(embroidery, 0xfbdfb8))
  b.bevel(0, 0.724, 0.84, w - 0.071, 0.078, 0.374, 0.038, trim, 0, 0, 0, 2)
  for (const i of signs) {
    b.group(0, 0, 0.84, half * i, () => fringedThrow(b, 0.408,
      [[0.772, 0], [0.778, hw * 0.61], [0.773, hw - 0.071], [0.76, hw + 0.007],
        [0.721, hw + 0.045], [0.61, hw + 0.057], [0.455, hw + 0.069], [0.346, hw + 0.082]], trim, ivory))
    b.box(i * (hw + 0.023), 0.547, -0.503, 0.031, 0.361, 0.366, alabaster)
  }
  // 从左床边沿两道圆角走到右床边。各段共用折点，床脚收在铁栏内，底边向内翻折。
  const outline: [number, number, number][] = []
  const x0 = hw - 0.093
  for (let i = 0; i < 34; i++) outline.push([-x0, -0.661 + 1.736 * i / 34, -half])
  for (let i = 0; i < 6; i++) outline.push([-x0, 1.075, (i / 6 - 1) * half])
  for (let i = 0; i < 31; i++) outline.push([x0 * (2 * i / 31 - 1), 1.075, 0])
  for (let i = 0; i < 6; i++) outline.push([x0, 1.075, half * i / 6])
  for (let i = 0; i <= 34; i++) outline.push([x0, 1.075 - 1.736 * i / 34, half])
  const edges = [[0.725, 0.008], [0.716, 0.065], [0.674, 0.096], [0.574, 0.103],
    [0.297, 0.108], [0.283, 0.11], [0.247, 0.113], [0.253, 0.094]]
  const cloth = outline.map(([x, z, angle], i) => edges.map(([y, r]): Vec => {
    const fold = (0.009 * sin(i * 1.51) + 0.004 * cos(i * 0.83)) * Math.max(0, (0.7 - y) / 0.46)
    return [x + sin(angle) * (r + fold), y + fold, z + cos(angle) * (r + fold)]
  }))
  for (let i = 1; i < cloth.length; i++)
    for (let j = 1; j < edges.length; j++)
      b.face(cloth[i - 1][j - 1], cloth[i - 1][j], cloth[i][j], cloth[i][j - 1], j === 5 ? ivory : j > 5 ? trim : cover)
  const pillows = w > 1.63 ? 2 : 1
  for (let i = 0; i < pillows; i++) {
    const x = (i - (pillows - 1) / 2) * 0.873
    b.group(
      x,
      0.739 + 0.012 * i,
      -0.927 + i * 0.056,
      (i - 0.3) * 0.087,
      () => {
        b.bevel(0, 0, 0, 0.864, 0.204, 0.499, 0.101, linen, 0, 0, 0, 3)
        for (const d of signs) {
          b.box(d * 0.319, 0.102, 0, 0.009, 0.004, 0.319, ivory)
          b.cable([[d * 0.422, 0, -0.172], [d * 0.431, 0, 0], [d * 0.422, 0, 0.172],
            [d * 0.381, 0, 0.239], [d * 0.207, 0, 0.248], [0, 0, 0.249]], 0.005, ivory, 12)
        }
      },
      0.211
    )
  }
}

export function pensionBed(b: Bench) {
  const rail = 0x675245
  const w = 1.431
  for (const s of signs) {
    for (const j of signs) {
      const x = s * w * 0.52,
        z = j * 1.23,
        h = j > 0 ? 0.834 : 1.303
      b.cyl(x, h * 0.5, z, 0.038, h, rail, undefined, 12)
      b.cyl(x, 0.032, z, 0.055, 0.064, bronze, 0.042, 10)
      b.cyl(x, 0.39, z, 0.052, 0.061, gold)
      b.cyl(x, h - 0.036, z, 0.056, 0.057, gold)
      b.orb(x, h + 0.039, z, 0.065, 0.066, 0.065, brass)
    }
    b.bar([s * 0.699, 0.37, -1.195], [s * 0.699, 0.37, 1.195], 0.052, rail)
  }
  b.bevel(0, 0.385, 0, 1.434, 0.13, 2.459, 0.062, walnutShade)
  for (const d of signs) {
    const z = 1.231 * d,
      h = d < 0 ? 1.25 : 0.769
    const curve = 0.174
    b.bar([-0.743, 0.414, z], [0.743, 0.414, z], 0.029, rail)
    b.cable(
      [
        [-0.747, h, z],
        [-0.463, h + 0.124, z],
        [0, h + curve, z],
        [0.463, h + 0.124, z],
        [0.747, h, z]
      ],
      0.029,
      rail,
      24
    )
    for (let j = -5; j <= 5; j++) {
      const x = j * 0.124
      const top = h + curve - 0.171 * (x / 0.747) ** 2
      b.cyl(x, (top + 0.416) / 2, z, 0.016, top - 0.416, rail, undefined, 8)
      b.orb(x, top - 0.066, z, 0.026, 0.036, 0.026, bronze, 8)
    }
    b.ring(0, h - 0.007, z, 0.101, 0.012, brass, 0, 24)
  }
  coverlet(b, { w, cover: 0xb77872, trim: 0x69425c, embroidery: 2 })
}
const walnutShade = wood(0x955737)

/** Paired corner columns, tester canopy, gathered swags with metal cords. */
export function stateBed(b: Bench) {
  const w = 2.124,
    drape = 0x832b37,
    frame = wood(0xb78a70)
  b.box(0, 0.334, 0, w + 0.139, 0.222, 2.606, frame)
  b.box(0, 0.418, 0, w + 0.179, 0.019, 2.668, bronze)
  b.box(0, 1.08, -1.285, w + 0.168, 1.571, 0.164, frame)
  b.bevel(0, 1.141, -1.185, w - 0.115, 1.243, 0.137, 0.062, 0x70242f)
  molding(b, 0, 1.183, -1.124, w - 0.179, 1.117, gold, 0.022, 0.015)
  for (let i = -4; i <= 4; i++)
    for (let j = 0; j < 4; j++) {
      const x = i * 0.192 + ((j % 2) - 0.5) * 0.083
      b.orb(x, 1.012 + j * 0.194, -1.11, 0.021, 0.021, 0.016, gold, 7)
    }
  b.turn(
    0,
    1.847,
    -1.248,
    [
      [0, 0.184],
      [0.038, 0.167],
      [0.144, 0.08],
      [0.19, 0.046],
      [0.25, 0.096],
      [0.335, 0.035],
      [0.374, 0.011]
    ],
    bronze,
    12
  )
  for (const s of signs) {
    b.cable(
      [
        [s * 1.13, 1.92, -1.169],
        [s * 0.73, 1.85, -1.169],
        [s * 0.27, 2.034, -1.169],
        [0, 2.012, -1.169]
      ],
      0.047,
      frame,
      14
    )
    for (const j of signs) {
      const x = s * 1.114,
        z = j * 1.272
      b.turn(
        x,
        0,
        z,
        [
          [0, 0.074],
          [0.06, 0.096],
          [0.133, 0.067],
          [0.26, 0.062],
          [0.298, 0.109],
          [0.423, 0.103],
          [0.463, 0.068],
          [0.623, 0.091],
          [0.74, 0.056],
          [0.767, 0.089],
          [0.825, 0.09],
          [0.91, 0.079],
          [1.3, 0.056],
          [2.378, 0.054],
          [2.434, 0.081],
          [2.478, 0.104],
          [2.624, 0.104],
          [2.674, 0.074],
          [2.763, 0.062],
          [2.849, 0.038]
        ],
        frame,
        16
      )
      for (const h of [0.439, 0.793, 2.475, 2.665]) b.cyl(x, h, z, h === 0.793 ? 0.103 : 0.108, 0.023, gold)
      b.orb(x, 2.825, z, 0.068, 0.096, 0.068, gold)
      b.cyl(x, 2.877, z, 0.027, 0.17, brass, 0.001)
      // Drapery hugs the four posts, preserving a view into the room.
      const path: [number, number, number, number][] = [
        [0.204, 1.19, 1.128, 0.22],
        [0.257, 1.19, 1.126, 0.226],
        [0.843, 1.203, 1.229, 0.096],
        [1.173, 1.184, 1.243, 0.092],
        [1.568, 1.174, 1.16, 0.173],
        [2.162, 1.133, 1.007, 0.283],
        [2.482, 1.035, 0.92, 0.39]
      ]
      const point = (row: number, t: number): [number, number, number] => {
        const [y, rx, rz, width] = path[row]
        return [
          s * (rx + 0.038 * cos(t * 8 * pi) + 0.054 * sin(t * pi)),
          y + 0.016 * sin(t * 8 * pi),
          j * (rz + (2 * t - 1) * width)
        ]
      }
      for (let i = 0; i < 24; i++)
        for (let row = 0; row < 6; row++)
          b.face(
            point(row, i / 24),
            point(row, (i + 1) / 24),
            point(row + 1, (i + 1) / 24),
            point(row + 1, i / 24),
            row === 0 ? gold : drape
          )
      b.ring(x + s * 0.072, 1.119, z - j * 0.031, 0.156, 0.014, gold, half, 20)
      b.cable(
        [
          [x + s * 0.21, 1.117, z],
          [x + s * 0.217, 1.068, z],
          [x + s * 0.171, 0.857, z + j * 0.066]
        ],
        0.014,
        brass
      )
      b.cyl(x + s * 0.171, 0.789, z + j * 0.066, 0.042, 0.131, brass, 0.021, 9)
    }
  }
  // Valance has two scallops on each edge and a braid along the underside.
  for (let side = 0; side < 4; side++) {
    const len = side % 2 === 0 ? 2.238 : 2.535
    b.group(0, 0, 0, side * half, () => {
      const z = side % 2 === 0 ? 1.265 : 1.115
      b.box(0, 2.56, z, len, 0.159, 0.139, frame)
      b.box(0, 2.65, z, len, 0.038, 0.176, gold)
      b.box(0, 2.469, z, len, 0.031, 0.158, bronze)
      const hem = (i: number, j: number): [number, number, number] => {
        const u = i / 40,
          q = Math.abs(sin(u * 2 * pi))
        return [(u - 0.5) * len, 2.477 - j * (0.039 + 0.24 * q), z + 0.092 + j * 0.014 * cos(i * pi * 0.4)]
      }
      for (let i = 0; i < 40; i++) {
        b.face(hem(i, 1), hem(i + 1, 1), hem(i + 1, 0), hem(i, 0), drape)
        b.bar(hem(i, 1), hem(i + 1, 1), 0.011, brass, undefined, 5)
      }
    })
  }
  // 床尾加榫接横枨，背板保留三个凹框，顶上留出俯视空间。
  b.box(0, 0.335, 1.309, w, 0.195, 0.059, frame)
  b.box(0, 0.388, 1.341, w, 0.012, 0.01, gold)
  for (const k of [-1, 0, 1]) {
    molding(b, k * 0.67, 1.117, -1.374, 0.59, 1.254, mahog, 0.039, 0.029)
    b.box(k * 0.67, 1.117, -1.371, 0.456, 1.118, 0.017, wood(0x895b4b))
  }
  for (const s of signs) {
    b.box(s * 1.121, 0.339, 0, 0.088, 0.163, 2.48, frame)
    b.box(s * 1.166, 0.362, 0, 0.012, 0.021, 2.42, bronze)
  }
  coverlet(b, { w, cover: 0x843e44, trim: 0x781f32, embroidery: 0 })
  b.group(
    0,
    0.837,
    -0.688,
    0.021,
    () => {
      // 圆枕从中心向端面收拢。包边与绷扣沿着缝线贴合，避免金箍切进软垫。
      b.cyl(0, 0, 0, 0.146, 0.689, 0x922b3a, undefined, 24, 0, half)
      for (const i of signs) {
        b.group(0.344 * i, 0, 0, i * half, () => {
          b.orb(0, 0, 0, 0.146, 0.146, 0.049, 0x7b2231, 18)
          b.ring(0, 0, 0.001, 0.144, 0.007, gold, 0, 24)
          b.ring(0, 0, -0.035, 0.146, 0.004, ivory, 0, 24)
          b.orb(0, 0, 0.049, 0.018, 0.018, 0.012, gold, 8)
        })
      }
    },
    0.173
  )
}

/** Dressing chest with elliptical mirror and hand-polished marquetry. */
export function vanity(b: Bench, c: Finish = wood(), ellipse = true) {
  for (const i of signs) for (const j of signs) turnedLeg(b, i * 0.732, j * 0.24, 0.226, c)
  b.box(0, 0.505, 0, 1.663, 0.653, 0.65, c)
  b.box(0, 0.201, 0, 1.733, 0.096, 0.691, c)
  for (let i = 0; i < 3; i++) drawer(b, 0, 0.337 + 0.182 * i, 0.339, 1.536, 0.171, c)
  b.bevel(0, 0.836, 0, 1.813, 0.082, 0.765, 0.026, wood(0xfee6b1))
  b.box(0, 0.796, 0, 1.788, 0.022, 0.716, gold)
  if (ellipse) {
    b.orb(0, 1.539, -0.253, 0.528, 0.634, 0.06, mahog, 26)
    b.orb(0, 1.539, -0.276, 0.475, 0.582, 0.042, bronze, 21)
    b.orb(0, 1.539, -0.284, 0.451, 0.557, 0.038, wood(0xc48158), 21)
    b.orb(0, 1.539, -0.214, 0.49, 0.594, 0.057, brass, 26)
    b.orb(0, 1.539, -0.193, 0.466, 0.571, 0.054, 0x90abb1, 26)
    for (const s of signs) {
      b.turn(
        s * 0.564,
        0.874,
        -0.23,
        [
          [0, 0.072],
          [0.06, 0.054],
          [0.09, 0.032],
          [0.19, 0.042],
          [0.289, 0.026],
          [0.618, 0.028],
          [0.701, 0.057],
          [0.752, 0.02]
        ],
        c,
        12
      )
      b.orb(s * 0.564, 1.612, -0.23, 0.063, 0.069, 0.062, bronze, 10)
      b.bar([s * 0.544, 1.531, -0.239], [s * 0.462, 1.531, -0.237], 0.027, gold)
    }
    for (let j = -2; j <= 2; j++)
      b.orb(j * 0.064, 2.152 - Math.abs(j) * 0.028, -0.19, 0.037, 0.087, 0.024, gold, 10, 0, 0, -j * 0.451)
  }
}
