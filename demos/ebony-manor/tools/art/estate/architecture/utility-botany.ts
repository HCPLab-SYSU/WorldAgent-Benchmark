/** Wintergarden plants, built as curved leaves, stems, and hanging racemes. */
import { BufferGeometry, Float32BufferAttribute } from 'three'
import { type Bench, type Vec, pi, TWO, half, sin, cos, brass, bronze, oak, ivory, rand } from './workshop'
import { sides } from './utility-shop'

const forest = [0x204737, 0x2c563c, 0x326c42, 0x48744b, 0x548646, 0x628d4d, 0x7d9d57, 0x9ba853]
const clay = 0xac5535
const sage = 0x326857
const soil = 0x36221d
export const colours = [0xc8364a, 0xea5c60, 0xf6e2af, 0xffab55, 0xb268a1, 0xeebe9a, 0xe5a8bc]
export const pottery = [clay, 0x276570, 0x27585b, 0xd1a872, 0x784033]
const pick = (b: Bench, values: number[]) => values[Math.floor(b.r * values.length)]

// 共用花瓣曲面的横向顶点，让卷边在侧光下连续过渡。花喉单独着色。
function foldedPetal(b: Bench, at: (f: number, side: number) => Vec, throat: number, colour: number) {
  const ts = [0, 0.213, 0.462, 0.691, 0.846, 0.943, 0.985, 1]
  const positions: number[] = [],
    uv: number[] = [],
    indices: number[] = []
  for (const [i, t] of ts.entries()) {
    for (let j = 0; j < 5; j++) {
      positions.push(...at(t, j / 2 - 1))
      uv.push(j / 4, t)
      if (i && j) {
        const p = i * 5 + j
        indices.push(p - 6, p - 5, p, p - 6, p, p - 1)
      }
    }
  }
  const surface = new BufferGeometry()
  surface.setAttribute('position', new Float32BufferAttribute(positions, 3))
  surface.setAttribute('uv', new Float32BufferAttribute(uv, 2))
  surface.setIndex(indices)
  surface.computeVertexNormals()
  surface.setIndex(indices.slice(24))
  b.add(surface, 0, 0, 0, 1, 1, 1, colour)
  for (let j = -2; j < 2; j++)
    b.face(at(0, j / 2), at(0, (j + 1) / 2), at(ts[1], (j + 1) / 2), at(ts[1], j / 2), throat)
}

// 高花枝以展开、卷边和半开的花瓣分层，沿花梗由盛花过渡到含苞。
function corolla(
  b: Bench,
  at: Vec,
  size: number,
  yaw: number,
  tilt: number,
  tones: number[],
  orchid = false,
) {
  b.group(
    ...at,
    yaw,
    () => {
      const layers = orchid ? 1 : 2
      for (let k = 0; k < layers; k++) {
        const count = orchid ? 5 : 8 - 2 * k
        for (let i = 0; i < count; i++) {
          // 蝴蝶兰花面朝向 +Z，上萼片直立，左右两片宽瓣包住唇瓣。
          const angle = orchid ? [pi, 1.82, 0.64, -0.64, -1.82][i] : (TWO * i) / count + k * 0.319
          b.group(0, k * 0.102, 0, angle, () => {
            const length = (1 - k * 0.347) * (0.94 + 0.06 * sin(i * 17))
            const wide = orchid && (i === 1 || i === 4)
            const w = length * (orchid ? (wide ? 0.611 : 0.367) : 0.412)
            const curl = 0.244 + k * 0.31 + 0.057 * cos(i * 4.05)
            const row = (f: number, side: number): Vec => {
              const width = (0.055 + sin(pi * f ** 1.21) ** (wide ? 0.44 : 0.62)) * w
              const lift = (curl + (wide ? 0.18 : 0)) * f - 0.157 * f ** 5
              const rim = side * side * width * (0.29 + 0.08 * cos(f * 14 + i))
              return [side * width, lift + rim, length * f]
            }
            if (orchid) return foldedPetal(b, row, tones[0], tones[1])
            for (const side of sides) {
              let t = 0
              for (const u of [0.29, 0.666, 0.897, 1]) {
                b.face(row(t, 0), row(t, side), row(u, side), row(u, 0), tones[t ? 1 + k : 0])
                t = u
              }
            }
          })
        }
      }
      if (orchid) {
        for (const k of sides) {
          b.face([0, 0, 0], [0.191 * k, 0.171, 0.064], [0.123 * k, 0.334, 0.353], [0, 0.29, 0.376], tones[2])
          b.face(
            [0, 0.29, 0.376],
            [0.123 * k, 0.334, 0.353],
            [0.231 * k, 0.388, 0.54],
            [0, 0.401, 0.614],
            tones[2],
          )
          b.bar([k * 0.041, 0.088, 0.032], [k * 0.059, 0.341, 0.321], 0.051, 0xffbb42, 0.037, 5)
        }
        b.orb(0, 0.155, -0.019, 0.116, 0.183, 0.104, ivory, 7)
      } else {
        b.orb(0, 0.174, 0, 0.202, 0.179, 0.202, 0xf2ae3e, 8)
        for (let i = 0; i < 5; i++) {
          const a = (TWO * i) / 5
          b.bar([0, 0.173, 0], [0.141 * sin(a), 0.392, 0.141 * cos(a)], 0.029, ivory, 0.048, 5)
        }
      }
    },
    tilt,
    0,
    size,
  )
}

// 折叠的主脉从枝梢向外伸，成对叶片交错，背光时留下不规则的边缘。
function leafSpray(b: Bench, at: Vec, start: number, breadth: number, phase: number) {
  for (let i = 0; i < 6; i++) {
    const f = (i + 1) / 6
    b.group(...at, start + i * 2.399, () => {
      const l = breadth * (1.19 - 0.49 * f)
      blade(b, l, l * 0.26, breadth * (f - 0.48), l * 0.25, ((i + phase) % 5) + 1)
    })
  }
}

export function camellia(b: Bench) {
  const rng = rand(6149)
  const trunk: Vec[] = [
    [0, 0.508, 0],
    [-0.044, 0.783, 0.025],
    [0.039, 1.193, 0],
    [-0.084, 1.445, 0.04],
    [0.027, 1.787, 0.033],
    [-0.041, 2.157, 0.051],
  ]
  for (let j = 1; j < trunk.length; j++) {
    b.bar(trunk[j - 1], trunk[j], 0.059 - 0.008 * j, 0x623b26, 0.051 - 0.008 * j, 7)
  }
  for (let j = 0; j < 17; j++) {
    const k = j % 2 ? 1 : -1
    const base = trunk[1 + Math.floor(j / 4)]
    const f = j / 17
    const tip: Vec = [
      k * (0.57 + rng() * 0.41) * (1 - 0.63 * f * f),
      1.095 + 1.143 * f + rng() * 0.186,
      0.036 + rng() * 0.316,
    ]
    const fork: Vec = [tip[0] * 0.56, (base[1] + tip[1]) * 0.5 - 0.039, tip[2] * 0.38]
    b.bar(base, fork, 0.021, 0x764c2f, 0.014, 6)
    b.bar(fork, tip, 0.014, sage, 0.006, 6)
    leafSpray(b, fork, j, 0.249, j)
    leafSpray(b, tip, j * 2.411, 0.187, j)
    const bloom: Vec = [tip[0] + k * 0.039, tip[1] + 0.096, tip[2] + 0.176]
    b.bar(tip, bloom, 0.008, sage, 0.005, 5)
    if (j % 5 === 0) b.orb(...bloom, 0.049, 0.077, 0.057, 0xd84e54, 8)
    else
      corolla(
        b,
        bloom,
        0.113 + 0.037 * rng(),
        0.25 + rng() * 0.99 - 0.49,
        1.057 + rng() * 0.41,
        j % 3 === 0 ? [0xb94c41, 0xffaa88, 0xffdfb8] : [0xa51d37, 0xec4458, 0xff8390],
      )
  }
}

/** Folded, ridged blade. Local z runs along the leaf, local x across the blade. */
function blade(
  b: Bench,
  length: number,
  width: number,
  up: number,
  curl: number,
  shade: number,
  n = 4,
  strap = false,
) {
  const row = (i: number): [Vec, Vec, Vec] => {
    const f = i / n,
      h = up * f + curl * sin(pi * f),
      w = width * (strap ? 0.13 + sin(pi * f) ** 0.41 : 0.018 + sin(pi * f) ** 0.84)
    const shift = 0.052 * length * sin(f * 5.2)
    return [
      [shift - w, h + f * w * 0.31, f * length],
      [shift, h + w * (strap ? -0.25 : 0.39), f * length],
      [shift + w, h - f * w * 0.31, f * length],
    ]
  }
  let from = row(0)
  for (let i = 1; i <= n; i++) {
    const to = row(i)
    const tone = Math.min(6, shade + (i === n ? 1 : i === 1 && shade > 0 ? -1 : 0))
    b.face(from[0], to[0], to[1], from[1], forest[tone])
    b.face(from[1], to[1], to[2], from[2], forest[tone + 1])
    if (n > 4 && i < n) {
      const vein = (p: Vec, s: number): Vec => [p[0] + s * width * 0.042, p[1] + width * 0.043, p[2]]
      b.face(vein(from[1], -1), vein(to[1], -1), vein(to[1], 1), vein(from[1], 1), forest[tone + 1])
    }
    from = to
  }
}
export function pot(b: Bench, x: number, y: number, z: number, r: number, col: number) {
  b.group(
    x,
    y,
    z,
    0,
    () => {
      b.turn(
        0,
        0,
        0,
        [
          [0, 0.61],
          [0.085, 0.68],
          [0.123, 0.68],
          [0.167, 0.62],
          [1.09, 0.929],
          [1.1, 1],
          [1.33, 1],
          [1.34, 0.885],
          [1.165, 0.86],
        ],
        col,
        24,
      )
      b.cyl(0, 1.196, 0, 0.894, 0.02, soil, 0.894, 24)
      b.ring(0, 1.314, 0, 0.975, 0.043, col, half, 24)
      b.ring(0, 1.107, 0, 0.975, 0.038, col, half, 24)
      for (let j = 0; j < 9; j++) {
        const a = j * 2.399 + r * 113,
          d = 0.342 + (0.394 * (j % 4)) / 3
        b.orb(d * sin(a), 1.205, d * cos(a), 0.081, 0.036, 0.047, j % 2 ? 0x734433 : 0x583c28, 5, a)
      }
      if (r > 0.21) {
        b.ring(0, 1.289, 0, 0.997, 0.028, brass, half, 20)
        b.ring(0, 0.841, 0, 0.85, 0.037, bronze, half, 20)
        b.ring(0, 0.783, 0, 0.837, 0.015, brass, half, 20)
      }
    },
    0,
    0,
    r,
  )
  return y + 1.206 * r
}

function petalHead(b: Bench, x: number, y: number, z: number, r: number, c: number) {
  b.group(
    x,
    y,
    z,
    b.r * TWO,
    () => {
      for (let i = 0; i < 6; i++) {
        b.group(0, 0, 0, (i * pi) / 3, () => {
          const tip: Vec = [0, 0.035, 0.092]
          b.face([-0.004, 0, 0.001], [-0.033, 0.029, 0.052], tip, [0.033, 0.029, 0.052], c)
          b.face(
            [-0.033, 0.029, 0.052],
            [-0.026, 0.039, 0.08],
            tip,
            [0.004, 0.006, 0.013],
            i % 2 ? c : 0xffd5b5,
          )
        })
      }
      b.orb(0, 0.018, 0, 0.029, 0.027, 0.029, 0xf3a746, 6)
    },
    b.r * 0.85 + 0.13,
    b.r * 0.61 - 0.305,
    r / 0.09,
  )
}
export function potted(
  b: Bench,
  x: number,
  y: number,
  z: number,
  r: number,
  petals: number,
  container: number = clay,
  height = 1.63,
  species: 'rosette' | 'fern' | 'orchid' = 'rosette',
) {
  const base = pot(b, x, y, z, r, container)
  const count = r > 0.19 ? 15 : 10
  b.group(
    x,
    base,
    z,
    0,
    () => {
      for (let i = 0; i < count; i++) {
        const level = i / count
        b.group(0, 0, 0, i * 2.399, () => {
          const length = (1.27 - level * 0.52) * (0.75 + b.r * 0.48)
          const width = 0.226 + b.r * 0.113
          const bow = 0.346 + b.r * 0.25
          const tone = Math.floor(level * 4 + b.r * 2)
          if (species === 'fern') {
            const stem = (t: number): Vec => [
              0,
              t * (level * 1.42 - 0.52) + 1.28 * bow * sin(pi * t),
              length * t * 1.19,
            ]
            b.cable([stem(0), stem(0.25), stem(0.5), stem(0.75), stem(1)], 0.016, 0x81904d, 8)
            for (let j = 1; j <= 7; j++) {
              const t = j / 8
              for (const side of sides) {
                const w = width * (1.29 - 0.81 * t)
                b.group(...stem(t), side * (1.19 - t * 0.628), () =>
                  blade(b, w, w * 0.26, 0.11 - 0.24 * t, 0.035, tone, 3),
                )
              }
            }
            b.group(...stem(0.951), 0, () => blade(b, 0.18, 0.036, -0.073, 0.02, tone, 3))
          } else if (species === 'orchid') {
            if (i < 7)
              blade(
                b,
                length * 1.28,
                width * 0.97,
                level * 1.41 - 0.31,
                bow,
                Math.floor(tone * 0.65),
                7,
                true,
              )
          } else {
            blade(b, length, width, level * height * 0.89 + 0.24, bow, tone, 5)
          }
        })
      }
      if (petals)
        for (let i = 0; i < Math.min(9, count / 2); i++) {
          const a = i * 2.4 + height,
            t = height * (0.75 + 0.41 * b.r),
            radial = 0.19 + i * 0.103
          const dx = sin(a) * radial,
            dz = cos(a) * radial
          if (species === 'orchid') {
            const angle = a + b.r * 0.75
            const dx = sin(angle),
              dz = cos(angle)
            const reach = 0.71 + b.r * 0.165
            b.cable(
              [
                [0, 0.076, 0],
                [dx * 0.38, 0.063 + b.r * 0.121, dz * 0.38],
                [dx * reach, -0.01, dz * reach],
              ],
              0.028,
              0x93a886,
              6,
            )
          } else {
            b.bar([0, 0, 0], [dx, t, dz], 0.025, sage, 0.012, 5)
            petalHead(b, dx, t, dz, 0.305, petals)
          }
        }
    },
    0,
    0,
    r,
  )
}
// 蝴蝶兰花梗先直立再弯向客座。台阶下层只留低矮叶丛，避免穿过上层搁板。
export function orchid(b: Bench, x: number, y: number, z: number, i: number) {
  const height = [0.969, 0.628, 0.437, 0.921, 0.683][i]
  const side = i < 2 ? -1 : 1
  const tones = i % 2 ? [0xae427d, 0xffb4d4, 0xa21c46] : [0xe4aa68, 0xfff2cf, 0xb8363e]
  const points: Vec[] = [[x, y, z]]
  for (let j = 0; j < 8; j++) {
    const t = j / 7
    const pos: Vec = [
      x + side * (0.06 * t + 0.202 * t * t),
      y + height * (0.491 + 0.7 * t - 0.34 * t * t),
      z + 0.061 + 0.384 * t,
    ]
    points.push(pos)
    const k = j % 2 ? 1 : -1
    const tip: Vec = [pos[0] + k * 0.078, pos[1] + 0.048, pos[2] + 0.084]
    b.bar(pos, tip, 0.005, 0x719140, 0.003, 5)
    if (j < 6) corolla(b, tip, 0.109 - j * 0.005, k * 0.42 - 0.126, 1.18 + 0.03 * j, tones, true)
    else b.orb(...tip, 0.021, 0.031, 0.022, j === 6 ? tones[0] : 0xacc45a, 7)
  }
  b.cable(points, 0.007, sage, 24)
  // 花穗绑在细竹签上，两个活扣分别托住直梗与弯折点。
  b.bar(
    [x + side * 0.033, y, z + 0.072],
    [x + side * 0.033, y + height * 0.562, z + 0.072],
    0.006,
    oak,
    0.005,
    6,
  )
  for (const f of [0.297, 0.487]) {
    const tie = [x, y + height * f, z + (0.061 * f) / 0.491] as Vec
    b.cable(
      [
        tie,
        [x + side * 0.032, tie[1] + 0.004, z + 0.075],
        [x + side * 0.039, tie[1], z + 0.07],
        [x, tie[1] - 0.003, tie[2]],
      ],
      0.004,
      0x9c8355,
      7,
    )
  }
}

// 茶座花束，最高点低于落座眼线。
export function posy(b: Bench, x: number, y: number, z: number) {
  const stems: Vec[] = [
    [0.061, 0.25, 0.072],
    [-0.091, 0.206, 0.016],
    [0.008, 0.312, -0.065],
  ]
  b.group(x, y, z, 0, () => {
    stems.forEach((tip, i) => {
      b.bar([0, 0, 0], tip, 0.004, sage, 0.003, 5)
      leafSpray(b, [tip[0] * 0.6, tip[1] * 0.6, tip[2] * 0.6], i * 2.4, 0.093, i)
      corolla(
        b,
        tip,
        0.062,
        i * 2.4,
        0.788,
        i === 1 ? [0xc3403b, 0xff8272, 0xffbaa5] : [0xe69165, 0xffe0b6, 0xfff6d6],
      )
    })
  })
}

// 贴北墙的花藤由铜架承重，垂下的花序集中在两端，中央保留门扇净空。
export function arbor(b: Bench) {
  const rng = rand(9021)
  const branch = (t: number): Vec => [1.722 * t, 3.341 - 0.544 * t ** 4, 0.049 * sin(t * 9)]
  b.cable(
    Array.from({ length: 25 }, (_, i) => branch(i / 12 - 1)),
    0.028,
    0x68462e,
    32,
  )
  for (const side of sides) {
    const p = branch(side)
    for (let j = 0; j < 5; j++)
      leafSpray(
        b,
        [side * (1.75 - 0.029 * cos(j * 2)), 2.627 - j * 0.193, 0.034],
        j * 2.399,
        0.172 - 0.014 * j,
        j,
      )
    b.cable(
      [p, [side * 1.719, 2.618, 0.029], [side * 1.787, 2.246, 0.061], [side * 1.744, 1.836, 0.042]],
      0.017,
      sage,
    )
    for (const t of [0.46, 0.91]) {
      const [x, y, z] = branch(side * t)
      b.bar([x, y, -0.456], [x, y, z + 0.061], 0.025, bronze)
      b.bar([x, y - 0.231, -0.456], [x, y, z], 0.014, bronze)
      b.orb(x, y, z + 0.069, 0.047, 0.047, 0.047, brass, 8)
    }
  }
  for (let i = -16; i <= 16; i++) {
    const t = i / 16,
      p = branch(t)
    leafSpray(b, p, 1.87 * i, 0.15 + rng() * 0.117, i + 16)
    if (i % 2 === 0 || (Math.abs(t) < 0.69 && i % 3)) continue
    const [x, y, z] = p,
      length = 0.235 + 0.392 * Math.abs(t) ** 3 + rng() * 0.113
    b.bar([x, y, z], [x, y - length, z + 0.118], 0.005, sage, 0.002, 5)
    for (let j = 0; j < 14; j++) {
      const f = j / 14,
        r = 0.064 - 0.047 * f
      const a = j * 2.399 + i
      b.orb(
        x + r * 0.68 * sin(a),
        y - length * f,
        z + f * 0.118 + r * 0.68 * cos(a),
        r * 0.79,
        r * 1.22,
        r * 0.84,
        [0xab79b8, 0xe7bdd1, 0xcd97bf, 0xffdced][j % 4],
        6,
        a,
        -0.561,
      )
    }
  }
}

export function palm(b: Bench, x: number, z: number, r: number, c: number) {
  const h = pot(b, x, 0.019, z, r, c)
  b.group(
    x,
    h,
    z,
    0,
    () => {
      b.cable(
        [
          [0, 0, 0],
          [0.057, 0.64, 0.023],
          [0.026, 1.039, 0],
          [-0.049, 1.488, 0],
        ],
        0.059,
        oak,
      )
      for (let j = 0; j < 14; j++) {
        const t = j / 14,
          az = j * 2.399
        const y = 0.745 + t * 0.694
        const x = 0.046 - 0.09 * t * t
        b.cyl(x, y, 0, 0.069, 0.051, j % 2 ? 0x885635 : 0x70472d, 0.075, 9)
        b.group(x, y, 0, az, () => {
          const a = 0.88 + b.r * 0.21,
            end = (t - 0.54) * 1.32,
            bow = 0.45 - t * 0.17
          const path = (k: number): Vec => [0.025 * sin(k * 4), end * k + sin(k * pi) * bow, k * a]
          b.cable([path(0), path(0.31), path(0.64), path(0.87), path(1)], 0.009, 0x586735, 7)
          for (let k = 0; k < 9; k++) {
            const f = 0.2 + 0.084 * k,
              [x0, y0, z0] = path(f)
            for (const m of sides)
              b.group(x0, y0, z0, m * (0.84 - f * 0.11), () => {
                const len = 0.19 + 0.187 * sin(f * pi)
                blade(
                  b,
                  len,
                  0.052 - 0.018 * f,
                  0.081 - 0.213 * f + end * 0.163,
                  0.077,
                  Math.min(6, Math.floor(b.r * 3.6 + t * 3)),
                  3,
                )
              })
          }
          b.group(...path(0.89), 0, () => blade(b, 0.248, 0.046, -0.071 + end * 0.257, 0.034, 4, 3))
        })
      }
      for (let j = 0; j < 11; j++)
        b.group(0, 0.02, 0, j * 2.399, () =>
          blade(b, 0.49, 0.137, 0.41 + b.r * 0.41, 0.132, Math.floor(b.r * 4)),
        )
    },
    0,
    0,
    r / 0.419,
  )
}

/** Pot, bifurcating wood, a loose crown and citrus fruits. */
export function citrus(b: Bench, x: number, z: number, scale = 1) {
  b.group(
    x,
    0.02,
    z,
    0,
    () => {
      const base = pot(b, 0, 0, 0, 0.421, 0x995335)
      b.cable(
        [
          [0, base, 0],
          [0.028, 0.91, 0.049],
          [0.092, 1.351, -0.089],
          [0, 1.63, 0.082],
          [0, 1.83, 0],
        ],
        0.051,
        0x593425,
      )
      for (let i = 0; i < 13; i++) {
        const a = i * 2.399,
          tier = i / 13,
          reach = 0.72 - 0.37 * tier
        const h = 0.952 + tier * 0.563
        const u = Math.min(1, (h - 0.91) / 0.441),
          v = Math.max(0, (h - 1.351) / 0.279)
        b.group(0.028 + 0.064 * u - 0.092 * v, h, 0.049 - 0.138 * u + 0.171 * v, a, () => {
          const y = 0.61 + 0.23 * tier + 0.13 * b.r
          b.cable(
            [
              [0, 0, 0],
              [0.018, 0.17, 0.108],
              [-0.048, y * 0.63, reach * 0.678],
              [0, y, reach],
            ],
            0.017,
            0x6d4934,
            7,
          )
          for (let j = 0; j < 19; j++) {
            const d = b.r * 0.251,
              a = j * 2.399
            const node: Vec = [0.164 * sin(a), y + 0.285 * (b.r - 0.57), reach + d * cos(a)]
            b.bar([0, y, reach], node, 0.006, 0x706034, 0.003, 4)
            b.group(...node, a, () => {
              blade(
                b,
                0.169 + b.r * 0.105,
                0.048 + b.r * 0.035,
                b.r * 0.23 - 0.122,
                0.085,
                pick(b, [0, 1, 2, 3, 4, 5, 6]),
                3,
              )
            })
          }
          for (let j = 0; j < 3; j++) {
            const p: Vec = [0.151 * sin(j * 2.18), y - 0.186 + b.r * 0.108, reach + 0.087 * cos(j * 2.18)]
            b.bar([-0.018, y - 0.025, reach], p, 0.007, sage, 0.005, 5)
            b.orb(...p, 0.057, 0.054, 0.057, pick(b, [0xe47521, 0xf18925, 0xe39830]), 10)
            b.orb(p[0], p[1] + 0.051, p[2], 0.019, 0.006, 0.017, sage, 5)
          }
        })
      }
    },
    0,
    0,
    scale,
  )
}

/** Fan of deep green vine leaves with pale bunches trained over a curved trellis. */
export function climbing(b: Bench, x: number, y: number, z: number, yaw: number) {
  b.group(x, y, z, yaw, () => {
    for (const k of sides) {
      for (const a of [0, 0.14]) {
        b.cyl(k * (1.05 - a), 1.04, 0, 0.024, 2.08, 0x254039, 0.024, 8)
        if (k === 1) b.ring(0, 2.08, 0, 1.05 - a, 0.023, 0x254039, 0, 32, pi)
      }
      for (let i = 0; i < 5; i++) {
        b.ring(k * 0.982, 0.198 + i * 0.398, 0, 0.181, 0.012, bronze, 0, 18)
      }
      const vine: Vec[] = [[k * 0.98, 0.121, 0.051]]
      for (let i = 0; i < 57; i++) {
        const t = i / 56
        const a = Math.max(0, (t - 0.561) * 3.59)
        const x0 = k * (0.978 * cos(a) + 0.086 * sin(t * 34.5)),
          y0 = 0.23 + Math.min(1, t / 0.561) * 1.84 + 0.946 * sin(a)
        const node: Vec = [x0, y0, 0.098 + t * 0.039]
        vine.push(node)
        b.group(...node, k * (b.r * 2.586 - 1.293), () => {
          blade(b, 0.203, 0.078, b.r * 0.4 - 0.175, 0.087, Math.floor(b.r * 5.99), 3)
        })
        if (i % 3 === 0) {
          const col = pick(b, [0xca3a52, 0xdf486f, 0xcf294f, 0xe57681])
          b.bar(node, [x0, y0, 0.26], 0.006, sage, 0.004, 5)
          b.bar(node, [x0 - 0.078, y0 - 0.091, 0.234], 0.006, sage, 0.004, 5)
          petalHead(b, x0, y0, 0.26, 0.09, col)
          petalHead(b, x0 - 0.078, y0 - 0.091, 0.234, 0.061, col)
        }
      }
      b.cable(vine, 0.017, 0x4a6527, 57)
      b.cyl(k * 0.98, 0.08, 0, 0.126, 0.16, bronze, 0.081, 10)
    }
    b.ring(0, 2.417, 0, 0.245, 0.012, brass, 0, 24)
    b.ring(0, 2.417, 0, 0.186, 0.012, brass, 0, 24)
    b.bar([0, 2.637, 0], [0, 3.027, 0], 0.009, bronze)
    b.orb(0, 2.417, 0, 0.077, 0.077, 0.061, ivory)
  })
}
