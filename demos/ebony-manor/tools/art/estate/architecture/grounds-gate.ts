/** A pair of opened leaves in dark wrought iron. The brass motif is a winter rose. */
import { Bench, type Vec, pi, half, TWO, cos, sin, bronze, gold, brass, snow, lantern, tex } from './workshop'
import { CatmullRomCurve3, Vector3 } from 'three'

const graphite = 0x242b35,
  ink = 0x141b26,
  verdigris = 0x314b4b
const block = tex(13, 0xd4cac1, 1, 1),
  cornice = 0xaba6a1,
  mortar = 0x766c6b

/** Tapered, slightly bell-shaped enamel carriage lantern shared by piers and grounds. */
function carriageLight(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.13],
      [0.04, 0.15],
      [0.07, 0.096],
      [0.114, 0.11],
      [0.16, 0.196],
      [0.2, 0.183],
    ],
    graphite,
    8,
  )
  b.cyl(0, 0.202, 0, 0.191, 0.026, bronze, 0.187, 8)
  b.cyl(0, 0.415, 0, 0.16, 0.413, lantern, 0.213, 8)
  b.light('post', 0, 0.417, 0, 4, 0.32)
  for (let i = 0; i < 8; i++) {
    const a = (i * pi) / 4
    b.bar([sin(a) * 0.161, 0.19, cos(a) * 0.161], [sin(a) * 0.216, 0.643, cos(a) * 0.216], 0.015, ink, 0.018, 5)
  }
  b.cyl(0, 0.613, 0, 0.225, 0.035, gold, 0.229, 8)
  b.turn(
    0,
    0,
    0,
    [
      [0.627, 0.26],
      [0.668, 0.261],
      [0.7, 0.189],
      [0.745, 0.146],
      [0.805, 0.095],
      [0.822, 0.059],
    ],
    verdigris,
    8,
  )
  b.turn(
    0,
    0,
    0,
    [
      [0.66, 0.27],
      [0.7, 0.26],
      [0.729, 0.18],
      [0.786, 0.132],
      [0.84, 0.086],
      [0.846, 0.012],
    ],
    snow,
    8,
  )
  b.orb(0, 0.863, 0, 0.058, 0.074, 0.058, bronze, 8)
  b.cyl(0, 0.949, 0, 0.041, 0.14, gold, 0.003, 6)
}

export function lamp(b: Bench, x: number, z: number, scale = 1) {
  b.group(
    x,
    0,
    z,
    0,
    () => {
      b.cyl(0, 0.135, 0, 0.23, 0.38, block, 0.23, 8)
      b.turn(
        0,
        0,
        0,
        [
          [0.25, 0.246],
          [0.31, 0.246],
          [0.35, 0.14],
          [0.47, 0.113],
          [0.52, 0.132],
          [0.59, 0.109],
          [0.74, 0.089],
          [0.82, 0.055],
          [2.13, 0.048],
          [2.18, 0.079],
          [2.21, 0.06],
          [2.32, 0.11],
        ],
        graphite,
        10,
      )
      for (const [y, r] of [
        [0.53, 0.132],
        [0.819, 0.079],
        [2.138, 0.075],
        [2.302, 0.121],
      ])
        b.cyl(0, y, 0, r, 0.038, bronze, r, 10)
      b.group(0, 2.324, 0, 0, () => carriageLight(b))
    },
    0,
    0,
    scale,
  )
}

function pier(b: Bench) {
  b.box(0, 0.078, 0, 0.95, 0.365, 0.95, mortar)
  b.bevel(0, 0.256, 0, 0.923, 0.102, 0.923, 0.018, cornice)
  b.box(0, 0.408, 0, 0.805, 0.226, 0.805, block)
  b.box(0, 0.537, 0, 0.867, 0.038, 0.867, mortar)
  b.bevel(0, 0.583, 0, 0.899, 0.071, 0.899, 0.018, cornice)
  for (let i = 0; i < 7; i++) {
    const w = 0.676 + (i % 2) * 0.055
    b.box(0, 0.745 + 0.248 * i, 0, w, 0.25, w, i % 2 === 0 ? 0xb7ab9c : 0x877971)
  }
  b.box(0, 2.316, 0, 0.754, 0.103, 0.754, mortar)
  b.box(0, 2.389, 0, 0.805, 0.05, 0.805, cornice)
  b.box(0, 2.446, 0, 0.838, 0.061, 0.838, mortar)
  b.bevel(0, 2.514, 0, 0.98, 0.106, 0.98, 0.02, cornice)
  b.bevel(0, 2.596, 0, 0.989, 0.112, 0.989, 0.044, snow)
  b.box(0, 2.678, 0, 0.68, 0.143, 0.68, mortar)
  b.box(0, 2.771, 0, 0.745, 0.05, 0.745, cornice)
  b.bevel(0, 2.82, 0, 0.758, 0.082, 0.758, 0.033, snow)
  b.group(0, 2.844, 0, pi / 8, () => carriageLight(b), 0, 0, 1.32)

  // Inset bronze sunburst escutcheons on the road face
  b.box(0, 1.49, 0.377, 0.48, 0.963, 0.068, graphite)
  for (const side of [-1, 1]) {
    b.box(side * 0.207, 1.49, 0.416, 0.014, 0.882, 0.015, bronze)
    b.box(0, 1.49 + side * 0.434, 0.416, 0.424, 0.014, 0.015, bronze)
  }
  b.ring(0, 1.49, 0.418, 0.141, 0.011, gold, 0, 16)
  for (let i = 0; i < 4; i++) {
    const a = (i * pi) / 4,
      l = i % 4 === 0 ? 0.263 : i % 2 === 0 ? 0.116 : 0.16
    b.orb(0, 1.49, 0.444, 0.03, l, 0.016, bronze, 6, 0, 0, a)
  }
  b.orb(0, 1.49, 0.47, 0.057, 0.057, 0.022, brass, 8)
}

function fence(b: Bench, side: number, end: number) {
  const start = 3.02,
    len = end - start,
    count = Math.round(len / 2.18)
  const cx = side * (start + end) * 0.5
  b.box(cx, 0.124, 0, len, 0.414, 0.51, block)
  b.box(cx, 0.358, 0, len, 0.1, 0.548, cornice)
  b.box(cx, 0.41, 0, len, 0.045, 0.542, snow)
  b.box(cx, 1.417, 0, len, 0.066, 0.081, graphite)
  b.box(cx, 1.461, 0, len, 0.035, 0.086, snow)
  b.box(cx, 1.251, 0, len, 0.04, 0.056, bronze)
  b.box(cx, 0.624, 0, len, 0.058, 0.064, graphite)
  const stride = len / count
  for (let bay = 0; bay < count; bay++) {
    const p = start + bay * stride
    const mid = side * (p + stride * 0.5)
    const x = side * (p + stride)
    b.box(x, 0.907, 0, 0.135, 1.686, 0.135, graphite)
    b.box(x, 1.462, 0, 0.155, 0.11, 0.155, bronze)
    b.box(x, 1.725, 0, 0.202, 0.099, 0.202, graphite)
    b.orb(x, 1.841, 0, 0.087, 0.126, 0.087, bronze, 7)
    b.orb(x, 1.951, 0, 0.082, 0.042, 0.082, snow, 7)
    for (let i = 1; i < 12; i++) {
      const t = i / 12
      const at = side * (p + t * stride),
        h = 1.58 + 0.13 * cos(t * TWO)
      b.box(at, 0.5 * (0.39 + h), 0, 0.028, h - 0.39, 0.029, graphite)
      b.cyl(at, h, 0, 0.055, 0.142, i === 6 ? gold : graphite, 0.003, 4)
    }
    // Loops terminate on the centre picket, alternate with plain vertical members.
    for (const s of [-1, 1]) {
      b.cable(
        [
          [mid, 0.66, 0.033],
          [mid + s * 0.32, 0.94, 0.034],
          [mid + s * 0.315, 1.138, 0.034],
          [mid + s * 0.166, 1.154, 0.034],
          [mid + s * 0.153, 1.07, 0.034],
        ],
        0.017,
        verdigris,
        8,
      )
    }
    b.box(mid, 1, 0.046, 0.138, 0.138, 0.025, bronze, 0, 0, pi / 4)
  }
}
function leaf(b: Bench, side: number) {
  const w = 2.148,
    at = (x: number) => side * x
  const arch = (u: number) => 2.028 + 0.23 * u + 0.089 * cos(TWO * u) + 0.189 * u ** 4
  for (const [h, t] of [
    [0.21, 0.084],
    [0.436, 0.048],
    [0.485, 0.023],
    [0.739, 0.043],
  ]) {
    b.box(at(w * 0.5), h, 0, w, t, 0.067, h === 0.485 ? gold : graphite)
  }
  for (let i = 0; i <= 12; i++) {
    const x = (w * i) / 12,
      y = arch(i / 12),
      t = i % 6 === 0 ? 0.056 : 0.028
    b.box(at(x), (y + 0.274) * 0.5, 0, t, y - 0.141, t, ink)
    if (i % 2 === 0) {
      b.cyl(at(x), y + 0.09, 0, 0.044, 0.05, gold, 0.036, 6)
      // 锻尖下面的束环压在圆钢上，叶肩分两段收尖。
      b.turn(at(x), y, 0, [[0.109, 0.028], [0.136, 0.035], [0.151, 0.064], [0.182, 0.051], [0.285, 0.002]], bronze, 6)
      b.cyl(at(x), y + 0.131, 0, 0.045, 0.022, brass, 0.043, 8)
      b.box(at(x), 0.315, 0, 0.08, 0.08, 0.078, bronze, 0, 0, pi / 4)
    } else b.orb(at(x), y + 0.08, 0, 0.038, 0.056, 0.038, bronze, 6)
  }
  for (const [off, r, c] of [
    [0, 0.047, graphite],
    [0.047, 0.026, snow],
    [-0.143, 0.021, bronze],
    [-0.174, 0.009, gold],
  ] as const) {
    const line: Vec[] = Array.from({ length: 17 }, (_, i) => [at((w * i) / 16), arch(i / 16) + off, 0])
    b.cable(line, r, c, 16)
  }
  // Two opposed C-scrolls meet a four-petal brass flower.
  const cx = at(w * 0.5),
    my = 1.361
  // 花心、细圈与外圈以四道压箍铆合。卷草和花瓣留出透景空隙。
  b.cyl(cx, my, 0.047, 0.069, 0.102, graphite, 0.069, 12, half)
  for (let i = 0; i < 4; i++) {
    const angle = pi / 4 + (i * pi) / 2
    b.box(cx + cos(angle) * 0.238, my + sin(angle) * 0.238, 0.075, 0.116, 0.047, 0.047, bronze, 0, 0, angle)
    b.orb(cx + cos(angle) * 0.272, my + sin(angle) * 0.272, 0.098, 0.022, 0.022, 0.013, brass, 7)
    b.orb(cx + cos(angle + pi / 4) * 0.097, my + sin(angle + pi / 4) * 0.097, 0.087,
      0.026, 0.083, 0.019, verdigris, 9, 0, 0, angle - pi / 4)
    b.orb(
      cx + cos(angle) * 0.082,
      my + sin(angle) * 0.082,
      0.082,
      0.042,
      0.113,
      0.017,
      bronze,
      12,
      0,
      0,
      angle - half,
    )
  }
  b.orb(cx, my, 0.102, 0.054, 0.054, 0.034, brass, 14)
  b.ring(cx, my, 0.057, 0.274, 0.024, graphite, 0, 44)
  b.ring(cx, my, 0.084, 0.215, 0.009, gold, 0, 36)
  b.ring(cx, my, 0.057, 0.292, 0.015, snow, 0, 14, 1.36, 0.84)
  for (const x of [-1, 1])
    for (const y of [-1, 1]) {
      const scroll: Vec[] = [
        [0, 0.26],
        [0.335, 0.511],
        [0.656, 0.467],
        [0.712, 0.243],
        [0.576, 0.162],
        [0.506, 0.273],
        [0.554, 0.342],
      ].map(([u, t]) => [cx + x * u, my + y * t, 0.053])
      b.cable(scroll, 0.021, graphite, 32)
      if (y > 0) {
        const bent = new CatmullRomCurve3(scroll.map(p => new Vector3(...p)))
        const cap = Array.from({ length: 9 }, (_, i): Vec => {
          const p = bent.getPoint((0.76 + i * 0.139) / 6)
          return [p.x, p.y + 0.019, p.z]
        })
        b.cable(cap, 0.015, snow, 9)
      }
      b.cable(
        [
          [cx + 0.835 * x, my, 0.043],
          [cx + 0.748 * x, my + 0.465 * y, 0.043],
          [cx + 0.486 * x, my + 0.555 * y, 0.043],
          [cx + 0.344 * x, my + 0.442 * y, 0.043],
        ],
        0.012,
        bronze,
        16,
      )
      b.orb(cx + 0.543 * x, my + 0.337 * y, 0.061, 0.023, 0.051, 0.023, gold, 7, 0, 0, -x * y * 0.66)
      if (y === 1)
        b.cable(
          [
            [cx, 0.656, 0.016],
            [cx + 0.211 * x, 0.561, 0.016],
            [cx + 0.462 * x, 0.657, 0.016],
            [cx + 0.743 * x, 0.535, 0.016],
            [cx + 1.067 * x, 0.676, 0.016],
          ],
          0.013,
          verdigris,
          9,
        )
    }
  const grip = at(w - 0.048)
  b.bevel(grip, 1.242, 0.042, 0.134, 0.248, 0.046, 0.012, bronze)
  b.box(grip, 1.242, 0.067, 0.101, 0.214, 0.009, verdigris)
  for (const y of [1.153, 1.331]) b.cyl(grip, y, 0.077, 0.013, 0.016, brass, 0.011, 8, half)
  b.cyl(grip, 1.256, 0.088, 0.032, 0.062, bronze, 0.025, 12, half)
  b.ring(grip, 1.195, 0.101, 0.061, 0.013, gold, 0, 24)
  for (const h of [0.47, 1.88]) {
    b.cyl(0, h, 0, 0.058, 0.234, bronze, 0.058, 8)
    b.box(at(-0.094), h, 0, 0.216, 0.085, 0.113, graphite)
  }
}

export function ironGate(b: Bench) {
  b.group(0, 0, 14.5, 0, () => {
    for (const side of [-1, 1]) {
      b.group(2.776 * side, 0, 0, 0, () => pier(b))
      // 铸铁托臂固定在石柱上，铰轴与开启的门扇共用同一坐标。
      for (const y of [0.47, 1.88]) {
        b.box(side * 2.446, y, 0, 0.095, 0.28, 0.212, graphite)
        b.box(side * 2.349, y, 0, 0.196, 0.098, 0.108, bronze)
      }
      b.group(2.256 * side, 0, 0, -side * 1.118, () => leaf(b, -side))
      fence(b, side, side > 0 ? 6.055 : 9.04)
    }
  })
}
