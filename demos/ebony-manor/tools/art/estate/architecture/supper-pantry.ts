import { rind } from './supper-bakery'
import { Bench, type Vec, tex, gold, brass, bronze, mahog, oak, ink, ivory, wood, half, TWO, sin, cos } from './workshop'
import { copper, china, cobalt, patina, jug, bowl, bottle } from './supper-service'

function cask(b: Bench, h: number, r: number) {
  b.turn(
    0,
    0,
    0,
    [
      [0, r * 0.801],
      [h * 0.041, r * 0.821],
      [h * 0.133, r * 0.891],
      [h * 0.389, r],
      [h * 0.611, r],
      [h * 0.867, r * 0.891],
      [h * 0.959, r * 0.821],
      [h, r * 0.801],
    ],
    wood(0xcc9668, 4),
    16,
  )
  b.cyl(0, h * 0.983, 0, r * 0.738, 0.022, wood(0xe7bf9b), undefined, 16)
  for (let i = 0; i < 16; i++) {
    const a = (i * TWO) / 16
    // 每块桶板的接缝顺着桶身外弧，不让接缝埋进鼓起的中段。
    const profile = [[0.048, 0.834], [0.133, 0.899], [0.389, 1.007],
      [0.611, 1.007], [0.867, 0.899], [0.952, 0.834]]
    const seam = (j: number, d: number): Vec => {
      const [t, w] = profile[j]
      return [r * w * sin(a + d), t * h, r * w * cos(a + d)]
    }
    for (let j = 1; j < profile.length; j++)
      b.face(seam(j - 1, -0.008), seam(j - 1, 0.008), seam(j, 0.008), seam(j, -0.008), mahog)
    if (i % 2 === 0) for (const t of [0.08, 0.249, 0.751, 0.92]) {
      const w = t < 0.18 || t > 0.82 ? 0.889 : 0.975
      b.group(w * r * sin(a), t * h, w * r * cos(a), a, () =>
        b.cyl(0, 0, 0.002, 0.011, 0.008, bronze, 0.009, 6, half))
    }
  }
  for (const y of [0.08, 0.249, 0.751, 0.92]) {
    const w = y < 0.18 || y > 0.82 ? r * 0.889 : r * 0.975
    b.cyl(0, y * h, 0, w, h * 0.056, 0x363b46, w, 16)
  }
  b.ring(0, 0.976 * h, 0, r * 0.78, 0.024, oak, half, 16)
}
function sack(b: Bench, x: number, z: number, h: number) {
  const cloth = tex(104, h > 0.7 ? 0xc2a075 : 0xd9bc87)
  const stripe = tex(104, h > 0.7 ? 0x6e4133 : 0x3d655e)
  const rows = [[0, 0.17], [0.085, 0.237], [0.36, 0.249], [0.68, 0.217], [0.81, 0.128],
    [0.871, 0.057], [0.97, 0.12], [1, 0.133], [0.991, 0.116], [0.889, 0.04]]
  function point(i: number, j: number): Vec {
    const [v, r] = rows[j]
    const a = i * TWO / 36
    const pleat = cos(9 * a + 3 * v + h * 17)
    const w = r + (v > 0.92 ? 0.024 : v > 0.87 ? 0.003 : 0.009) * pleat + 0.007 * cos(a * 3 + v)
    return [x + 0.025 * sin(7 * v) + w * sin(a), h * v + (v > 0.92 ? 0.022 * sin(a * 5) : 0),
      z + 1.08 * w * cos(a)]
  }
  for (let j = 1; j < rows.length; j++) {
    for (let i = 0; i < 36; i++) {
      const trim = (i % 18 === 1 || i % 18 === 3) && j < 8
      b.face(point(i, j-1), point(i+1, j-1), point(i+1, j), point(i, j), trim ? stripe : cloth)
    }
  }
  b.disk(x, h * 0.889, z, 0.057, 0x674633, -half, 14)
  for (const t of [0.868, 0.882]) b.ring(x - 0.004, h * t, z, 0.069, 0.008, 0x69402c, half, 14)
  for (const s of [-1, 1]) {
    b.cable([[x, h * 0.871, z + 0.07], [x + s * 0.068, h * 0.909, z + 0.102],
      [x + s * 0.071, h * 0.856, z + 0.116], [x, h * 0.868, z + 0.076],
      [x + 0.032 * s, h * 0.802, z + 0.195], [x + s * 0.06, h * (0.64 + 0.05 * s), z + 0.286]],
      0.005, 0x674422, 14)
  }
}
export function cellar(b: Bench) {
  b.group(-0.366, 0, -0.014, 0, () => cask(b, 0.934, 0.367))
  b.group(0.326, 0, 0.009, 0, () => cask(b, 0.732, 0.318))
  bottle(b, -0.429, 0.926, 0.011, 2)
  bottle(b, -0.265, 0.929, -0.119, 1, 0.84)
  sack(b, 1.013, 0, 0.651)
  sack(b, 1.463, 0.12, 0.723)
}
function onionBraid(b: Bench, x: number, y: number, z: number) {
  b.cyl(x, y - 0.26, z, 0.016, 0.556, 0x756337, undefined, 6)
  for (let j = 0; j < 11; j++) {
    const a = j * 2.399
    const h = y - 0.117 - j * 0.046
    b.orb(
      x + 0.049 * sin(a),
      h,
      z + 0.049 * cos(a),
      0.052,
      0.069,
      0.051,
      rind(j % 2 ? 0xcc873f : 0xb98048),
      7,
    )
  }
  for (let i = -1; i <= 1; i++)
    b.orb(x + i * 0.025, y - 0.053, z, 0.015, 0.09, 0.014, 0x83783a, 7, 0, 0, 0.327 * i)
}
export function pantry(b: Bench) {
  const frame = 0x713e28
  b.box(0, 0.613, -0.228, 3.676, 0.981, 0.047, wood(0xb18765, 3, 1))
  for (let i = -2; i <= 2; i++) {
    const x = i * 0.91
    for (const z of [-0.226, 0.241]) b.bevel(x, 0.545, z, 0.076, 1.09, 0.077, 0.011, frame)
    b.box(x, 0.597, 0, 0.049, 0.936, 0.523, wood(0xd1aa83))
    b.box(x, 0.119, 0.237, 0.099, 0.124, 0.095, bronze)
  }
  function shelf(y: number) {
    b.box(0, y, 0, 3.761, 0.062, 0.59, wood(0xd2b59d, 3, 1))
    b.box(0, y, 0.288, 3.785, 0.04, 0.034, frame)
  }
  for (const y of [0.128, 0.611, 1.075]) shelf(y)
  b.onWall(1, () => {
    b.box(0, 1.771, -0.228, 3.676, 1.343, 0.047, wood(0xb18765, 3, 1))
    for (let i = -2; i <= 2; i++) {
      const x = i * 0.91
      for (const z of [-0.226, 0.241]) b.bevel(x, 1.796, z, 0.076, 1.412, 0.077, 0.011, frame)
      b.box(x, 1.766, 0, 0.049, 1.344, 0.523, wood(0xd1aa83))
    }
    for (const y of [1.535, 1.966, 2.439]) shelf(y)
    for (const x of [-0.917, 0.892]) onionBraid(b, x, 2.56, 0.37)
    b.bar([-1.863, 2.549, 0.36], [1.861, 2.549, 0.36], 0.019, bronze)
    for (const x of [-1.736, 0, 1.736]) b.bar([x, 2.431, 0.264], [x, 2.542, 0.366], 0.016, brass)
    jars(b)
  })
  for (const y of [0.154, 0.637]) {
    for (const x of [-1.365, -0.455, 0.455, 1.365]) {
      // Open-fronted slatted crates
      b.group(x, y, 0.027, 0, () => {
        b.box(0, 0.02, 0, 0.768, 0.029, 0.396, oak)
        // 周转箱内的垫料托住上层果蔬，避免从板缝看到果实悬空。
        b.box(0, 0.132, 0, 0.696, 0.201, 0.365, wood(0xdaa96c))
        for (const d of [-1, 1]) {
          for (const e of [-1, 1]) b.box(d * 0.356, 0.147, e * 0.197, 0.035, 0.278, 0.035, oak)
          for (const l of [0.071, 0.18, 0.268]) {
            b.box(0, l, d * 0.217, 0.777, 0.071, 0.031, wood(0xf5c590, 1, 1))
            b.box(d * 0.373, l, 0, 0.025, 0.071, 0.417, oak)
          }
        }
        // 正面保留黑漆提手和铜框，避免把重复的白条误读成文字。
        b.box(0, 0.18, 0.235, 0.216, 0.065, 0.012, bronze)
        b.box(0, 0.18, 0.243, 0.175, 0.042, 0.009, ink)
        b.bar([-0.081, 0.187, 0.255], [0.081, 0.187, 0.255], 0.009, brass, 0.009, 6)
        for (const d of [-1, 1]) {
          b.box(d * 0.081, 0.186, 0.248, 0.017, 0.03, 0.022, bronze)
          for (const h of [0.071, 0.18, 0.268]) b.disk(d * 0.348, h, 0.234, 0.009, ink, 0, 6)
        }
        const colors = y > 0.5 ? [0x9b3032, 0x8f9d42, 0xe18428, 0xceae78] :
          [0xc48341, 0x71405a, 0x97983b, 0xbd6541]
        const hue = colors[Math.round((x + 1.365) / 0.91)]
        for (let i = 0; i < 9; i++) {
          const phase = i * 2.399 + x * 3.1 + y * 5
          const px = -0.286 + (i % 5) * 0.141 + (i > 4 ? 0.059 : 0) + 0.009 * sin(phase)
          const pz = (i > 4 ? 0.079 : -0.08) + 0.022 * cos(phase)
          const r = 0.066 + 0.008 * cos(phase * 3)
          const h = 0.227 + r + 0.011 * sin(phase)
          b.orb(px, h, pz, r, r * (1.04 + 0.21 * cos(phase)), r,
            rind(hue + (i % 3) * 0x060402), 8, phase, 0.241)
          if (y > 0.5 && i > 4) {
            b.bar([px, h + 0.032, pz], [px + 0.021 * sin(phase), h + r + 0.023, pz], 0.004, mahog, 0.003, 5)
            if (i % 2 === 0) b.orb(px + 0.025, h + r + 0.011, pz, 0.04, 0.005, 0.018,
              0x6f8635, 6, phase, 0, 0.14)
          }
        }
      })
    }
  }
}
function jars(b: Bench) {
  for (let i = 0; i < 4; i++) {
    const x = 0.91 * (i - 1.5)
    for (let j = 0; j < 5; j++) {
      const dx = x + (j - 2) * 0.142
      if (i === 2) {
        const h = 0.245 + 0.047 * cos(j * 1.4)
        const z = 0.082 + 0.024 * sin(j * 2)
        b.turn(dx, 1.106, z, [[0, 0.051], [0.014, 0.062], [h - 0.049, 0.062], [h - 0.013, 0.047],
          [h, 0.047]], j % 2 ? 0x1c6159 : 0x84372f, 12)
        b.cyl(dx, 1.104 + h, z, 0.054, 0.024, gold, 0.051, 12)
        b.turn(dx, 1.106, z, [[0.05, 0.063], [0.126, 0.063]], china, 12)
        b.box(dx, 1.192, z + 0.064, 0.031, 0.031, 0.003, j % 2 ? patina : copper, 0, 0, TWO / 8)
      } else bottle(b, dx, 1.106, 0.074 * cos(i * 3 + j), i + j, 0.902 + 0.1 * cos(j + i * 3))
      if (i === 0 || i === 3) {
        b.cyl(dx, 1.686, 0.04, 0.052, 0.24, j % 2 ? cobalt : glazed, 0.071, 9)
        b.cyl(dx, 1.822, 0.04, 0.074, 0.045, bronze, 0.033, 9)
        b.cyl(dx, 1.738, 0.04, 0.066, 0.043, ivory, undefined, 9)
      }
    }
    if (i === 1) b.group(x, 1.569, 0, 0.328, () => jug(b))
    if (i === 2) b.group(x, 1.564, 0, 0, () => bowl(b, false))
    if (i === 0 || i === 2) b.group(x - 0.103, 2, 0, 0.141, () => jug(b, i === 2 ? copper : patina))
    else
      for (const d of [-1, 1]) {
        b.turn(
          x + 0.194 * d,
          2,
          0,
          [
            [0, 0.129],
            [0.083, 0.15],
            [0.278, 0.156],
            [0.31, 0.112],
            [0.36, 0.114],
          ],
          i === 1 ? china : 0xcf6e34,
          12,
        )
        b.cyl(x + 0.194 * d, 2.362, 0, 0.118, 0.043, oak, 0.118, 12)
        b.cyl(x + 0.194 * d, 2.399, 0, 0.021, 0.033, bronze, 0.027, 8)
        for (const h of [2.066, 2.246])
          b.turn(x + 0.194 * d, h, 0, [[0, h < 2.1 ? 0.151 : 0.157],
            [0.017, h < 2.1 ? 0.152 : 0.158]], i === 1 ? cobalt : china, 12)
      }
  }
}
const glazed = 0x8d5541
