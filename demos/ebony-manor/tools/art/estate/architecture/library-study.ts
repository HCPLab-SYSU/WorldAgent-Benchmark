import {
  Bench,
  type Finish,
  brass,
  bronze,
  cos,
  ebony,
  fire,
  gold,
  half,
  ink,
  ivory,
  pi,
  sin,
  tex,
  TWO,
  walnut,
} from './workshop'
import {
  book,
  burl,
  dark,
  drawer,
  inkwork,
  lamp,
  leaves,
  leather,
  linen,
  lowCabinet,
  picture,
  pull,
  redwood,
  rug,
  sides,
  trim,
  wingChair,
} from './library-joinery'

const spines = [0x394b3b, 0x8b3227, 0x935e32, 0x272c3d, 0x6a282a, 0x644b33, 0x2b494f]
/** Projecting leather spines break up the deep shelves. Leave occasional pockets for objets. */
function bindings(b: Bench, width: number, empty = false) {
  const colors = [0xd4c4b4, 0xe9e4cd, 0xb5b9af, 0xc69786]
  const full = empty ? width * 0.62 : width
  const x = (full - width) / 2,
    h = 0.221 + b.r * 0.087,
    z = 0.139 - b.r * 0.021
  // 书口一直延伸到贴图背后，从架子侧面看不到悬空的书脊。
  b.box(x, h / 2, z - 0.126, full, h, 0.25, 0xb79560)
  b.panel(x, h / 2, z, full, h, tex(11, colors[Math.floor(b.r * colors.length)]))
  const split = full / 12
  for (let k = 0; k < 12; k++) {
    if (b.r < 0.66) continue
    const u = k * split - width * 0.5 + split * 0.5
    const extra = 0.005 + 0.021 * b.r
    const color = spines[Math.floor(b.r * spines.length)]
    b.box(u, (h + extra) / 2, z - 0.122, split * 0.96, h + extra, 0.245 + extra, color)
    const front = z + 0.001 + extra * 0.5
    b.panel(u, h * 0.736, front + 0.001, split * 0.748, h * 0.143, k % 2 ? 0x361e23 : 0x433226)
    b.panel(u, h * 0.736, front + 0.002, split * 0.312, 0.004, gold)
    b.tile(u, h + extra + 0.0005, z - 0.113, split * 0.813, 0.204, 0xd2b486)
    for (const v of [0.033, h * 0.62, h * 0.85])
      b.box(u, v, z + 0.004 + extra * 0.5, split * 0.91, 0.006, 0.006, gold)
  }
  if (!empty) return
  for (let i = 0; i < 2; i++)
    b.group(width * 0.313, i * 0.053, 0.002, b.r * 0.12 - 0.06, () => {
      book(b, i ? 0x742e24 : leather)
    })
}
function bookcase(b: Bench, width: number, count: number) {
  const h = 3.22
  b.box(0, h * 0.495, -0.086, width, h * 0.99, 0.346, ebony)
  const span = width / count
  for (let bay = 0; bay < count; bay++) {
    const x = (bay + 0.5) * span - width * 0.5
    b.group(x, 0, 0, 0, () => {
      const face = span - 0.088
      b.box(0, 0.44, 0.087, face, 0.567, 0.213, redwood)
      for (const d of sides) {
        const mid = d * face * 0.248
        b.box(mid, 0.412, 0.206, face * 0.476, 0.487, 0.031, burl)
        trim(b, mid, 0.414, 0.223, face * 0.406, 0.412, 0.024, 0.024, dark)
        trim(b, mid, 0.414, 0.231, face * 0.349, 0.364, 0.009, 0.013, bronze)
        pull(b, 0.068 * d, 0.547, 0.232)
      }
      for (let i = 0; i < 6; i++) {
        const y = 0.837 + 0.37 * i
        b.group(0, y - 0.003, 0.059, 0, () => bindings(b, face - 0.03, i === (bay ? 3 : 0)))
        b.box(0, y - 0.024, 0.031, face + 0.058, 0.042, 0.383, burl)
        b.box(0, y - 0.027, 0.225, face + 0.048, 0.007, 0.011, bronze)
      }
    })
  }
  for (let k = 0; k <= count; k++) {
    const x = -width * 0.5 + k * span
    b.box(x, 1.598, 0.045, 0.122, 2.99, 0.375, dark)
    for (const s of sides) b.box(x + s * 0.032, 1.948, 0.241, 0.014, 2.123, 0.017, walnut)
    for (const y of [0.737, 0.802, 2.991, 3.052]) b.box(x, y, 0.167, 0.143, 0.039, 0.176, bronze)
  }
  for (const [y, h, d, c] of [
    [0.081, 0.157, 0.551, ebony],
    [0.154, 0.053, 0.572, dark],
    [0.705, 0.04, 0.572, walnut],
    [0.751, 0.047, 0.61, redwood],
    [3.057, 0.103, 0.566, dark],
    [3.119, 0.024, 0.584, bronze],
    [3.155, 0.055, 0.611, redwood],
    [3.207, 0.069, 0.67, dark],
  ] as [number, number, number, Finish][])
    b.box(0, y, 0, width + d - 0.423, h, d, c)
  for (let i = 0; i < width / 0.089; i++)
    b.box(-width * 0.5 + i * 0.089, 3.055, 0.291, 0.039, 0.079, 0.033, walnut)
}
function ladder(b: Bench) {
  // 滑轨只固定在三根立柱上。两只套环同轴，梯脚和踏板保持水平。
  const pitch = Math.atan2(1.303 - 0.439, 2.87 - 0.035)
  b.bar([-1.055, 2.87, 0.439], [1.055, 2.87, 0.439], 0.02, brass, 0.02, 12)
  for (const x of [-1.012, 0, 1.012]) {
    b.box(x, 2.87, 0.247, 0.099, 0.124, 0.034, bronze)
    b.bar([x, 2.87, 0.228], [x, 2.87, 0.442], 0.018, bronze)
    b.orb(x, 2.87, 0.439, 0.036, 0.036, 0.036, gold, 8)
  }
  b.group(
    -0.477,
    0.035,
    1.303,
    0,
    () => {
      for (const s of sides) {
        const x = s * 0.245
        b.bevel(x, 1.451, 0, 0.059, 2.902, 0.081, 0.012, burl)
        b.box(x, 1.452, 0.043, 0.008, 2.662, 0.004, bronze)
        for (const y of [0.053, 2.836]) b.box(x, y, 0, 0.065, 0.089, 0.085, bronze)
        b.box(x, 0, 0, 0.077, 0.07, 0.12, ebony, 0, pitch)
        b.group(x, Math.hypot(0.864, 2.835), 0, half, () => {
          b.ring(0, 0, 0, 0.052, 0.016, brass, 0, 16)
          b.cyl(0, 0, 0, 0.035, 0.065, bronze, 0.035, 12, half)
        })
      }
      for (let i = 0; i < 10; i++) {
        const y = 0.168 + i * 0.279
        b.group(0, y, 0, 0, () => {
          b.box(0, 0, 0, 0.48, 0.038, 0.123, burl)
          b.box(0, 0.015, 0.059, 0.428, 0.011, 0.011, bronze)
        }, pitch)
      }
    },
    -pitch,
  )
}
function taper(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.083],
      [0.021, 0.076],
      [0.056, 0.031],
      [0.086, 0.019],
      [0.145, 0.026],
      [0.219, 0.022],
      [0.251, 0.069],
      [0.262, 0.041],
    ],
    gold,
  )
  b.cyl(0, 0.358, 0, 0.034, 0.205, ivory, 0.03, 12)
  b.cyl(0, 0.469, 0, 0.004, 0.024, ebony, 0.004, 6)
  b.ring(0, 0.257, 0, 0.064, 0.006, brass, half, 12)
  for (let i = 0; i < 3; i++) {
    const h = 0.016 + 0.007 * i
    b.orb(0.029 * sin(i * 2.4), 0.454 - h, 0.029 * cos(i * 2.4), 0.006, h, 0.006, linen, 6)
  }
}

// 三足书几靠扶手放置。下层挡圈约束大开本，上层皮面收进榫接桌沿。
function readingTable(b: Bench) {
  b.turn(0, 0, 0, [
    [0.057, 0.061], [0.082, 0.099], [0.165, 0.076], [0.192, 0.087], [0.226, 0.039],
    [0.411, 0.036], [0.474, 0.067], [0.508, 0.046], [0.551, 0.043], [0.586, 0.123],
  ], redwood, 14)
  for (let i = 0; i < 3; i++) {
    b.group(0, 0, 0, (i * TWO) / 3, () => {
      b.cable([[0, 0.141, 0.048], [0, 0.142, 0.14], [0, 0.081, 0.219], [0, 0.057, 0.268]], 0.034, burl, 7)
      b.cyl(0, 0.029, 0.268, 0.043, 0.058, bronze, 0.032, 9)
      b.bar([0, 0.221, 0.178], [0, 0.57, 0.257], 0.011, bronze, 0.014, 7)
    })
  }
  b.cyl(0, 0.215, 0, 0.215, 0.029, dark, 0.229, 20)
  b.ring(0, 0.229, 0, 0.218, 0.009, bronze, half, 20)
  b.cyl(0, 0.588, 0, 0.292, 0.047, redwood, 0.327, 24)
  b.cyl(0, 0.619, 0, 0.333, 0.023, burl, 0.328, 24)
  b.disk(0, 0.631, 0, 0.281, leather, -half, 24)
  b.ring(0, 0.631, 0, 0.285, 0.005, gold, half, 24)
  b.ring(0, 0.61, 0, 0.33, 0.006, bronze, half, 24)
  b.group(-0.037, 0.632, 0.018, -0.272, () => book(b, 0x69262e, 0.062))
  b.group(-0.053, 0.696, 0.02, 0.078, () => book(b, 0x344764, 0.043))
}

// 壁炉前缘的铸铁围栏。弧形卷草从两根立柱向内收，保留炉膛的亮面。
function fender(b: Bench) {
  b.box(0, 0.177, 0.669, 1.362, 0.058, 0.077, ink)
  b.box(0, 0.207, 0.703, 1.354, 0.011, 0.012, bronze)
  b.bar([-0.601, 0.374, 0.66], [0.601, 0.374, 0.66], 0.014, bronze, 0.014, 10)
  for (const s of sides) {
    b.box(s * 0.649, 0.177, 0.446, 0.059, 0.057, 0.438, ink)
    b.bar([s * 0.595, 0.367, 0.642], [s * 0.737, 0.362, 0.357], 0.013, bronze)
    b.cable([
      [0.578 * s, 0.431, 0.664], [0.468 * s, 0.383, 0.667], [0.376 * s, 0.456, 0.664],
      [0.417 * s, 0.523, 0.659], [0.473 * s, 0.492, 0.659], [0.445 * s, 0.455, 0.659],
    ], 0.012, ink, 14)
    b.orb(s * 0.445, 0.455, 0.659, 0.017, 0.017, 0.017, bronze, 7)
    for (let i = 0; i < 3; i++) {
      const x = s * (0.096 + i * 0.192)
      b.box(x, 0.286, 0.655, 0.078, 0.078, 0.013, bronze, 0, 0, pi / 4)
      b.box(x, 0.286, 0.664, 0.052, 0.052, 0.01, ink, 0, 0, pi / 4)
    }
  }
}
/** Kiln-brick firebox, fluted marble jambs and a black iron trivet. */
function hearth(b: Bench) {
  const chalk = 0xd5bd9c,
    cut = 0xaa8f79
  b.box(0, 1.914, -0.202, 2.438, 3.771, 0.523, dark)
  trim(b, 0, 2.592, 0.078, 2.071, 1.937, 0.054, 0.057, walnut)
  b.group(0, 2.63, 0.082, 0, () => picture(b, 12, 1.195, 1.391))
  // 胡桃木烟罩做两道竖向凹槽，烛台旁配一对细颈双耳瓶。
  for (const s of sides) {
    b.box(s * 1.124, 2.625, 0.091, 0.174, 1.992, 0.091, burl)
    for (const k of [-1, 0, 1]) b.box(s * 1.124 + k * 0.041, 2.649, 0.142, 0.016, 1.727, 0.022, walnut)
    for (const y of [1.73, 3.572]) {
      b.box(s * 1.124, y, 0.117, 0.221, 0.099, 0.163, dark)
      b.box(s * 1.124, y + 0.046, 0.122, 0.224, 0.015, 0.174, bronze)
    }
    b.group(s * 0.638, 1.587, 0.377, 0, () => {
      b.cyl(0, 0.024, 0, 0.118, 0.048, bronze, 0.105, 16)
      b.turn(0, 0, 0, [[0.046, 0.096], [0.077, 0.063], [0.133, 0.124], [0.221, 0.142],
        [0.269, 0.111], [0.294, 0.059], [0.35, 0.058], [0.384, 0.088], [0.382, 0.074],
        [0.338, 0.048], [0.316, 0.001]], 0x1c6159, 20)
      for (const [h, r] of [[0.134, 0.124], [0.268, 0.112], [0.384, 0.082]])
        b.ring(0, h, 0, r, 0.007, gold, half, 20)
      for (const i of sides) b.cable([[i * 0.06, 0.327, 0], [i * 0.173, 0.317, 0],
        [i * 0.163, 0.228, 0], [i * 0.117, 0.183, 0]], 0.013, bronze, 9)
    })
  }
  b.box(0, 0.057, 0.35, 2.54, 0.114, 1.074, cut)
  b.bevel(0, 0.125, 0.35, 2.573, 0.048, 1.099, 0.012, chalk)
  b.box(0, 0.162, 0.512, 1.708, 0.025, 0.653, 0x443535)
  b.box(0, 0.65, 0.097, 1.794, 0.988, 0.083, 0x351f20)
  for (let i = 0; i < 10; i++) {
    const n = i % 2 === 0 ? 7 : 6
    for (let k = 0; k < n; k++)
      b.box((k - (n - 1) / 2) * 0.251, 0.22 + i * 0.098, 0.145, 0.24, 0.09, 0.044, 0x532324)
  }
  for (const s of sides) {
    b.box(s * 0.95, 0.748, 0.263, 0.435, 1.198, 0.56, cut)
    b.box(s * 0.952, 0.738, 0.548, 0.334, 1.121, 0.047, chalk)
    b.box(s * 0.951, 0.728, 0.575, 0.274, 0.793, 0.03, cut)
    for (let k = -2; k < 3; k++) b.cyl(s * 0.951 + 0.051 * k, 0.734, 0.598, 0.017, 0.744, chalk, 0.016, 8)
    for (const y of [0.208, 0.302, 1.167, 1.218]) b.box(s * 0.95, y, 0.31, 0.477, 0.067, 0.661, chalk)
    b.box(s * 0.748, 0.663, 0.54, 0.061, 1.035, 0.096, bronze)
    b.orb(s * 0.95, 1.329, 0.582, 0.08, 0.08, 0.019, bronze, 10)
    b.group(s * 0.932, 1.586, 0.263, 0, () => taper(b))
  }
  b.box(0, 1.171, 0.344, 1.501, 0.183, 0.369, bronze)
  b.box(0, 1.334, 0.291, 2.418, 0.186, 0.573, chalk)
  trim(b, 0, 1.335, 0.581, 1.598, 0.143, 0.017, 0.034, cut)
  for (let i = -4; i <= 4; i++) {
    b.box(0.164 * i, 1.336, 0.606, 0.058, 0.058, 0.028, bronze, 0, 0, pi / 4)
    b.orb(0.164 * i, 1.336, 0.624, 0.018, 0.018, 0.011, brass, 7)
  }
  b.box(0, 1.457, 0.328, 2.514, 0.078, 0.649, cut)
  b.bevel(0, 1.526, 0.295, 2.635, 0.123, 0.745, 0.026, chalk)
  b.box(0, 1.5, 0.667, 2.573, 0.013, 0.011, gold)
  for (let i = -2; i <= 2; i++) {
    b.bar([-0.563, 0.262, 0.265 + i * 0.057], [0.548, 0.271, 0.351 + i * 0.052], 0.064, ebony, 0.063, 9)
    b.orb(i * 0.181, 0.342, 0.412, 0.113, 0.111, 0.124, 0xa32e1c, 9)
  }
  for (let i = 0; i < 13; i++) {
    const h = (0.411 + 0.136 * sin(i * 1.79)) * (1 - 0.087 * Math.abs(i - 6))
    const x = (i - 6) * 0.078,
      z = 0.365 + 0.052 * cos(i * 3.1)
    const wave = 0.065 * sin(i * 2.51)
    const p = (t: number, r: number) => [x + wave * sin(t * 5.8), 0.295 + h * t, z + 0.031 * t, r] as const
    const layers = [p(0, 0.072), p(0.18, 0.077), p(0.43, 0.048), p(0.62, 0.027), p(0.88, 0.012), p(1, 0.001)]
    for (let k = 1; k < layers.length; k++) {
      const [a, b0, c, r] = layers[k - 1],
        [d, e, f, s] = layers[k]
      b.bar([a, b0, c], [d, e, f], r, fire, s, 7)
    }
  }
  for (const s of sides) b.bar([-0.495 * s, 0.217, 0.466], [0.243 * s, 0.411, 0.538], 0.044, 0x452223, 0.057, 8)
  for (let i = 0; i < 12; i++)
    b.orb(
      (i - 5.5) * 0.081,
      0.213 + 0.045 * cos(i * 2.53),
      0.536,
      0.051,
      0.039,
      0.048,
      i % 3 === 1 ? 0x432025 : 0xbb4b24,
      8,
    )
  b.bar([-0.65, 0.29, 0.641], [0.65, 0.29, 0.641], 0.018, ink)
  for (let i = -5; i <= 5; i++) b.bar([i * 0.096, 0.169, 0.615], [i * 0.096, 0.374, 0.661], 0.011, ink, 0.005, 6)
  for (const s of sides) {
    b.turn(
      s * 0.595,
      0.172,
      0.649,
      [
        [0, 0.048],
        [0.031, 0.059],
        [0.071, 0.034],
        [0.279, 0.022],
        [0.327, 0.031],
      ],
      ink,
      12,
    )
    b.orb(s * 0.595, 0.506, 0.649, 0.043, 0.047, 0.043, bronze, 10)
  }
  fender(b)
  b.light('fire', 0, 0.437, 0.69, 3.652, 0.355)
}
function pocketWatch(b: Bench) {
  b.cyl(0, 0.017, 0, 0.065, 0.031, gold, 0.065, 24)
  b.disk(0, 0.034, 0, 0.058, linen)
  b.ring(0, 0.035, 0, 0.059, 0.004, brass, half, 24)
  for (let k = 0; k < 12; k++) {
    const a = (k * pi) / 6
    b.box(0.048 * sin(a), 0.036, 0.048 * cos(a), 0.002, 0.0015, k % 3 === 0 ? 0.014 : 0.007, ink, a)
  }
  b.bar([0, 0.037, 0], [0.013, 0.037, -0.035], 0.002, ink, 0.0015, 6)
  b.bar([0, 0.037, 0], [-0.025, 0.037, 0.013], 0.002, ink, 0.0015, 6)
  b.ring(0, 0.016, -0.078, 0.014, 0.004, brass, half, 10)
  b.cable(
    [
      [0, 0.016, -0.091],
      [0.029, 0.007, -0.153],
      [0.118, 0.007, -0.207],
      [0.119, 0.007, -0.1],
      [0.19, 0.007, -0.077],
      [0.244, 0.007, -0.092],
    ],
    0.003,
    brass,
    16,
  )
}
function bureau(b: Bench) {
  for (const q of sides) {
    b.group(q * 0.783, 0, 0, 0, () => lowCabinet(b, 0.615, 0.768, 1.02, 4))
    b.group(q * 0.783, 0.419, -0.526, pi, () => {
      b.box(0, 0, 0, 0.564, 0.58, 0.039, burl)
      trim(b, 0, 0, 0.021, 0.48, 0.486, 0.022, 0.018, dark)
      trim(b, 0, 0, 0.022, 0.415, 0.425, 0.008, 0.02, bronze)
      b.box(0, 0, 0.022, 0.127, 0.127, 0.01, dark, 0, 0, pi / 4)
      b.orb(0, 0, 0.031, 0.043, 0.043, 0.016, bronze)
    })
    for (const z of [-0.517, 0.512]) {
      b.turn(
        q * 1.063,
        0.108,
        z,
        [
          [0.025, 0.046],
          [0.075, 0.052],
          [0.095, 0.039],
          [0.134, 0.048],
          [0.178, 0.037],
          [0.53, 0.046],
          [0.581, 0.051],
          [0.624, 0.047],
        ],
        redwood,
      )
      for (const y of [0.171, 0.649]) b.cyl(q * 1.063, y, z, 0.056, 0.024, bronze)
    }
  }
  b.box(0, 0.714, 0, 0.979, 0.109, 1.018, dark)
  drawer(b, 0, 0.703, 0.504, 0.939, 0.135)
  b.bevel(0, 0.801, 0, 2.349, 0.094, 1.234, 0.023, burl)
  b.box(0, 0.835, 0, 2.358, 0.011, 1.245, bronze)
  b.bevel(0, 0.851, 0, 2.322, 0.023, 1.209, 0.011, redwood)
  b.group(0, 0.864, 0, 0, () => {
    b.tile(0, 0.001, 0, 1.511, 0.854, bronze)
    b.tile(0, 0.002, 0, 1.49, 0.837, leather)
    b.tile(0, 0.003, 0, 1.408, 0.75, bronze)
    b.tile(0, 0.004, 0, 1.398, 0.741, leather)
    for (let j = 0; j < 5; j++)
      inkwork(b, -0.079 + b.r * 0.11, 0.006 + j * 0.004, 0.066 + b.r * 0.045, 0.27 * b.r - 0.111)
    inkwork(b, -0.489, 0.004, -0.038, -0.243)
    b.group(0.342, 0.005, 0.174, -0.42, () => pocketWatch(b))
    b.group(-0.828, 0, -0.242, 0.39, () => lamp(b, 0x228065))
    b.group(0.809, 0, 0.189, 0.273, () => book(b, 0x482237))
    b.group(0.809, 0.053, 0.197, 0.12, () => book(b, 0x232e43, 0.069))
    b.group(0.823, 0.122, 0.18, -0.053, () => book(b, 0x80472d))
    b.group(0.29, 0.008, -0.248, 0, () => {
      b.bevel(0, 0.014, 0, 0.271, 0.025, 0.166, 0.011, ebony)
      b.cyl(-0.047, 0.078, 0, 0.054, 0.108, 0x142442, 0.047, 8)
      b.cyl(-0.047, 0.139, 0, 0.047, 0.021, gold, 0.041, 10)
      b.bar([0.064, 0.016, 0], [0.111, 0.28, 0.045], 0.008, 0x5b2c2a)
      b.bar([0.111, 0.28, 0.045], [0.115, 0.308, 0.049], 0.008, gold, 0.008)
      b.cyl(0.063, 0.049, 0, 0.033, 0.054, bronze, 0.022)
    })
    b.bar([-0.352, 0.016, 0.322], [-0.127, 0.016, 0.268], 0.009, ebony)
    b.bar([-0.127, 0.016, 0.268], [-0.103, 0.016, 0.263], 0.009, gold, 0.002)
  })
}
function orrery(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.173],
      [0.036, 0.166],
      [0.047, 0.112],
      [0.078, 0.04],
      [0.164, 0.032],
      [0.205, 0.068],
      [0.244, 0.022],
    ],
    redwood,
  )
  b.orb(0, 0.402, 0, 0.143, 0.143, 0.143, 0x356165, 20)
  b.bar([-0.139, 0.232, 0], [0.154, 0.61, 0], 0.011, brass)
  b.ring(0, 0.402, 0, 0.205, 0.012, gold)
  b.ring(0, 0.402, 0, 0.167, 0.008, brass, half, 32, TWO)
  b.group(
    0,
    0.402,
    0,
    0,
    () => {
      for (let i = -1; i <= 1; i++) b.ring(0, i * 0.064, 0, i === 0 ? 0.148 : 0.133, 0.004, bronze, half, 22)
      for (let k = 0; k < 5; k++) b.group(0, 0, 0, (k * pi) / 5, () => b.ring(0, 0, 0, 0.145, 0.003, brass, 0, 20))
    },
    0,
    -0.603,
  )
}

export function study(b: Bench) {
  rug(b, -0.039, 0.18, 5.567, 4.683, 0)
  b.onWall(0, () => b.group(0, 0, -3.541, 0, () => hearth(b)))
  b.onWall(3, () => {
    for (const z of [-2.554, 2.554]) {
      b.group(-4.553, 0, z, half, () => {
        bookcase(b, 2.024, 2)
        if (z < 0) ladder(b)
      })
    }
  })
  b.onWall(1, () => {
    b.group(4.565, 0, -2.222, -half, () => bookcase(b, 2.363, 2))
    b.group(4.754, 2.064, 0.063, -half, () => picture(b, 14, 1.274, 1.037))
  })
  b.group(4.362, 0, 0.026, -half, () => {
    lowCabinet(b, 1.421, 1.031, 0.699)
    b.group(-0.198, 1.031, 0.045, -0.053, () => orrery(b))
    b.group(0.377, 1.031, 0, -0.164, () => book(b, 0x6e3426))
    b.group(0.344, 1.084, 0, 0.088, () => book(b, leather))
  })
  b.group(-2.471, 0, 0.046, -half + 0.095, () => b.replaceable('01-bureau',()=>bureau(b)))
  b.group(-3.736, 0, 0.052, half - 0.246, () => wingChair(b, leather))
  b.group(2.847, 0, -2.314, -0.904, () => wingChair(b, 0x91382a))
  b.group(3.404, 0, -1.616, -0.935, () => readingTable(b))
  b.group(-1.817, 0, -3.255, 0.85, () => leaves(b))
  b.group(1.884, 0, -3.204, -0.24, () => leaves(b), 0, 0, 0.855)
  b.group(-2.167, 0, 3.238, pi, () => {
    lowCabinet(b, 2.242, 0.629, 0.744, 2)
    for (let i = 0; i < 4; i++) b.group(0.644, 0.629 + 0.053 * i, 0, 0.164 * i, () => book(b, spines[i]))
    b.group(-0.764, 0.629, -0.021, 0, () => taper(b))
    b.group(-0.47, 0.629, -0.021, 0, () => taper(b))
  })
  b.onWall(2, () => b.group(-2.166, 1.971, 3.755, pi, () => picture(b, 13, 1.938, 1.287)))
}
