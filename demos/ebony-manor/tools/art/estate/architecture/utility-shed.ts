/**
 * Timber store. The gardener must be able to walk east from (.45,.47)
 * to the open 1.9 m bay at (3.5,0) without crossing the fuel rack.
 */
import {
  type Bench,
  half,
  pi,
  TWO,
  sin,
  cos,
  bronze,
  brass,
  gold,
  iron,
  oak,
  mahog,
  wood,
  walnut,
  ebony,
  snow,
  lit,
  frost,
} from './workshop'
import { bench, boss, crate, gooseLamp, shadow, steel, vermilion, sides } from './utility-shop'

const bark = [0x453129, 0x56352a, 0x764539, 0x593029, 0x744833]
const heart = [0xb66a32, 0xaf6c3a, 0xc8884b, 0xd39b5f, 0xdeab65]

// 与室内门扇共用原有门轴、材质及让路动画。
export function shedLeaves(b: Bench, w: number, h: number) {
  b.group(0, 0, 0, pi, () => {
    for (const k of sides) {
      const width = w * 0.5,
        mid = (k * width) / 2
      for (let i = 0; i < 5; i++) {
        b.box(
          (k * (i + 0.5) * width) / 5,
          h / 2,
          0.084,
          width / 5 - 0.006,
          h - 0.062,
          0.04,
          wood(i % 2 ? 0xae7956 : 0xc59063, 0.26, 1.7),
        )
      }
      const span = width - 0.256,
        rise = h - 0.75
      b.box(
        mid,
        h / 2,
        0.133,
        0.105,
        Math.hypot(span, rise),
        0.062,
        wood(0x966445),
        0,
        0,
        k * Math.atan2(span, rise),
      )
      for (const y of [0.295, h - 0.295]) {
        b.box(mid, y, 0.136, width - 0.061, 0.163, 0.07, wood(0xb48054))
        b.box(k * (width - 0.334), y, 0.183, 0.586, 0.069, 0.025, iron)
        for (const offset of [0.173, 0.318, 0.576])
          boss(b, k * (width - offset), y, 0.201, 0.017, 0.014, bronze, 6)
      }
      b.box(mid, 0.108, 0.118, width - 0.03, 0.125, 0.031, iron)
      b.box(k * 0.119, 1.146, 0.121, 0.125, 0.248, 0.035, iron)
      boss(b, k * 0.119, 1.188, 0.157, 0.038, 0.055, bronze, 10)
      b.ring(k * 0.119, 1.097, 0.19, 0.098, 0.014, brass, -0.119, 22)
    }
  })
}

function log(
  b: Bench,
  x: number,
  y: number,
  z: number,
  r: number,
  length: number,
  ring = false,
  angle?: number,
) {
  const k = Math.floor(b.r * 5)
  const grain = 0.5 + 0.5 * sin(263 * length)
  b.cyl(
    x,
    y,
    z,
    r,
    length,
    wood([0x965c3c, 0xb37654, 0x9c6047, 0xbd7951, 0xcc9370][k], 1.68, 0.55),
    r,
    10,
    half,
  )
  const end = z + length / 2
  boss(b, x, y, end + 0.002, r * 0.887, 0.007, heart[k], 10)
  // 枝皮残片在不同位置剥落，沿纹理收尖。位置从木料尺寸导出，不扰动后续陈设。
  for (let i = 0; i < (r > 0.12 ? 9 : 3); i++) {
    const a = (i + k) * 2.4 + grain * pi
    const xx = x + sin(a) * r * 0.969,
      yy = y + cos(a) * r * 0.969
    const len = length * (0.29 + 0.192 * sin(a * 4.18))
    const offset = z + length * 0.211 * cos(a * 1.27)
    b.bar([xx, yy, offset - len / 2], [xx, yy, offset + len / 2], 0.067 * r, bark[k], 0.019 * r, 4)
  }
  if (ring) {
    const cx = x + (grain - 0.5) * r * 0.28
    const cy = y + 0.062 * r
    for (const size of [0.608, 0.369]) {
      for (let i = 0; i < 10; i++) {
        const a = (i * TWO) / 10,
          d = ((i + 1) * TWO) / 10
        const edge = (u: number, inset: number): [number, number, number] => {
          const radius = r * (size + 0.033 * sin(3 * u + k) - inset)
          return [cx + radius * sin(u), cy + radius * cos(u), end + 0.0069]
        }
        b.face(edge(a, 0), edge(d, 0), edge(d, 0.043), edge(a, 0.043), 0x8d502c)
      }
    }
    const a = angle ?? b.r * pi
    b.bar(
      [x + 0.236 * r * sin(a), y + 0.236 * r * cos(a), end + 0.007],
      [x + 0.87 * r * sin(a), y + 0.87 * r * cos(a), end + 0.007],
      0.001,
      ebony,
      0.003,
      4,
    )
  }
}
function woodpile(b: Bench, x: number, z: number, n: number, rows: number, yaw: number) {
  const w = n * 0.195 + 0.034,
    h = 0.19 + rows * 0.165
  b.group(x, 0, z, yaw, () => {
    for (const side of sides) {
      b.box(0, 0.061, 0.208 * side, w + 0.203, 0.116, 0.114, wood())
      b.box(side * (w / 2 + 0.047), h / 2, 0, 0.092, h, 0.717, wood(0x896248))
      b.box(side * (w / 2 + 0.047), h - 0.076, 0, 0.119, 0.071, 0.736, iron)
    }
    for (let j = 0; j < rows; j++) {
      const count = n - (j % 2) - (j === rows - 1 && n > 8 ? 2 : 0)
      for (let i = 0; i < count; i++) {
        const xx = (i - (count - 1) * 0.5) * 0.195
        const inset = (b.r - 0.5) * 0.127,
          radius = 0.09 + b.r * 0.007,
          length = 0.592 + b.r * 0.121
        const ring = b.r > 0.689,
          angle = ring ? b.r * pi : undefined
        if (rows === 10 && j >= 8 && (i < j - 7 || (j === 9 && i === count - 1))) continue
        log(b, xx, 0.212 + j * 0.162, inset, radius, length, ring, angle)
      }
    }
  })
}
function canister(b: Bench, x: number, z: number, yaw: number) {
  b.group(x, 0.169, z, yaw, () => {
    b.bevel(0, 0.303, 0, 0.419, 0.582, 0.324, 0.033, vermilion)
    b.bevel(0, 0.582, 0, 0.402, 0.091, 0.301, 0.035, 0xbc4229)
    for (const y of [0.037, 0.553]) b.bevel(0, y, 0, 0.429, 0.027, 0.335, 0.012, iron)
    for (const k of sides) {
      b.box(0, 0.301, 0.163, 0.426, 0.021, 0.014, 0xc25335, 0, 0, k * 0.76)
      b.box(0, 0.301, -0.163, 0.426, 0.021, 0.014, 0xbf482e, 0, 0, k * 0.76)
      b.cable(
        [
          [-0.165, 0.592, 0.052 * k],
          [-0.153, 0.715, 0.052 * k],
          [-0.123, 0.739, 0.052 * k],
          [0.036, 0.739, 0.052 * k],
          [0.069, 0.706, 0.052 * k],
          [0.078, 0.579, 0.052 * k],
        ],
        0.019,
        shadow,
        10,
      )
    }
    b.cyl(0.129, 0.651, 0.032, 0.053, 0.065, bronze, 0.054, 10)
    b.cyl(0.129, 0.693, 0.032, 0.069, 0.038, gold, 0.069, 8)
    boss(b, 0, 0.302, 0.177, 0.053, 0.023, bronze, 12)
    boss(b, 0, 0.302, 0.19, 0.037, 0.012, brass, 12)
    // A small drop stamp is visible from the doorway.
    b.orb(0, 0.301, 0.199, 0.019, 0.023, 0.003, 0x6b311f, 7)
    b.cyl(0, 0.324, 0.199, 0.014, 0.026, 0x6b311f, 0.001, 6)
  })
}
function reserve(b: Bench) {
  b.group(0.986, 0, -1.901, 0, () => {
    b.box(0, 0.128, 0, 2.376, 0.106, 0.695, wood())
    for (const k of sides) {
      b.box(k * 1.13, 0.397, 0, 0.073, 0.786, 0.703, wood())
      b.box(k * 1.129, 0.773, 0, 0.087, 0.059, 0.727, iron)
      b.box(k * 0.65, 0.043, 0, 0.155, 0.086, 0.755, walnut)
    }
    b.box(0, 0.441, -0.325, 2.318, 0.344, 0.064, wood())
    b.box(0, 0.227, 0.332, 2.369, 0.161, 0.052, wood())
    for (let i = 0; i < 4; i++) canister(b, (i - 1.5) * 0.532, 0, (b.r - 0.5) * 0.159)
  })
}
function sawhorse(b: Bench) {
  b.group(-1.356, 0, 1.295, 0.103, () => {
    for (const i of sides) {
      for (const k of sides) {
        b.box(i * 0.504, 0.474, 0, 0.106, 1.063, 0.119, wood(), 0, k * 0.563)
      }
      b.box(0, 0.275, i * 0.156, 1.434, 0.089, 0.078, wood())
      b.box(i * 0.507, 0.422, 0, 0.11, 0.083, 0.34, iron)
      boss(b, i * 0.506, 0.419, 0.186, 0.029, 0.055, brass, 7)
    }
    b.box(0, 0.467, 0, 1.322, 0.076, 0.08, walnut)
    b.group(0, 0.744, 0, half, () => log(b, 0, 0, 0, 0.157, 1.754, true))
    // Fresh woodchips and split ends.
    for (let i = 0; i < 28; i++) {
      b.tile(
        (b.r - 0.5) * 0.526 + 0.795,
        0.002 + b.r * 0.006,
        0.27 + (b.r - 0.5) * 0.795,
        b.r * 0.064 + 0.016,
        b.r * 0.096 + 0.041,
        heart[i % 5],
        TWO * b.r,
      )
    }
    for (const k of sides)
      b.bar([0.601, 0.056, 0.449 + 0.069 * k], [0.827, 0.05, 0.489 + 0.076 * k], 0.058, oak, 0.051, 7)
  })
}

function tools(b: Bench) {
  b.onWall(0, () => {
    b.group(0.866, 1.809, -2.306, 0, () => {
      b.box(0, 0, 0, 2.648, 0.134, 0.112, wood())
      for (const k of sides) b.box(k * 1.204, 0, -0.077, 0.087, 0.104, 0.091, iron)
      // A wide bow saw hangs on two iron pegs.
      for (const k of sides) {
        boss(b, k * 0.466, 0.067, 0.109, 0.019, 0.157, iron, 8)
        b.bar([k * 0.531, 0.233, 0.119], [k * 0.661, -0.391, 0.148], 0.033, oak, 0.041, 10)
        b.bar([k * 0.634, -0.256, 0.142], [k * 0.648, -0.329, 0.146], 0.044, iron, 0.045, 9)
        boss(b, k * 0.64, -0.291, 0.187, 0.018, 0.019, bronze, 7)
        boss(b, k * 0.557, 0.11, 0.152, 0.016, 0.023, bronze, 6)
        b.bar([k * 0.537, 0.207, 0.114], [0, 0.215, 0.098], 0.007, 0xab8954, 0.006, 6)
        b.bar([k * 0.537, 0.207, 0.136], [0, 0.215, 0.151], 0.007, 0xb69357, 0.006, 6)
      }
      // 绞棒抵在横撑上，两股麻绳拉紧弓锯。
      b.bar([0.032, 0.126, 0.129], [-0.026, 0.271, 0.121], 0.014, walnut, 0.011, 7)
      b.box(0, 0.11, 0.106, 1.195, 0.065, 0.063, wood())
      b.box(0, -0.279, 0.138, 1.297, 0.088, 0.012, steel)
      for (let i = 0; i < 48; i++)
        b.box((i - 23.5) * 0.026, -0.322, 0.141, 0.019, 0.019, 0.011, steel, 0, 0, 0.78)
      // Splitter and pick heads.
      for (const k of sides) {
        const x = k * 1.029
        boss(b, x, 0.043, 0.086, 0.022, 0.126, iron, 7)
        b.bar([x, 0.203, 0.141], [x + k * 0.076, -0.592, 0.159], 0.023, oak, 0.034, 9)
        b.bevel(x, 0.108, 0.142, 0.148, 0.087, 0.075, 0.014, iron)
        if (k === 1) {
          b.bar([x + 0.053, 0.108, 0.142], [x + 0.16, 0.094, 0.142], 0.041, iron, 0.021, 6)
          b.bar([x + 0.16, 0.094, 0.142], [x + 0.239, 0.048, 0.142], 0.021, steel, 0.002, 6)
        } else {
          for (const side of sides) {
            const z = 0.142 + side * 0.033
            b.face(
              [x - 0.041, 0.144, z],
              [x - 0.154, 0.171, 0.142 + side * 0.01],
              [x - 0.163, 0.031, 0.142 + side * 0.01],
              [x - 0.041, 0.072, z],
              iron,
            )
            b.face(
              [x - 0.154, 0.171, 0.142 + side * 0.01],
              [x - 0.175, 0.173, 0.142],
              [x - 0.186, 0.026, 0.142],
              [x - 0.163, 0.031, 0.142 + side * 0.01],
              steel,
            )
          }
          b.face(
            [x - 0.041, 0.144, 0.109],
            [x - 0.154, 0.171, 0.132],
            [x - 0.154, 0.171, 0.152],
            [x - 0.041, 0.144, 0.175],
            iron,
          )
          b.face(
            [x - 0.041, 0.072, 0.109],
            [x - 0.163, 0.031, 0.132],
            [x - 0.163, 0.031, 0.152],
            [x - 0.041, 0.072, 0.175],
            iron,
          )
        }
      }
    })
  })
  b.onWall(2, () =>
    b.group(0.635, 0, 2.335, pi, () => {
      b.box(0, 1.997, 0, 1.493, 0.098, 0.107, oak)
      for (const k of sides) b.box(k * 0.637, 1.997, -0.067, 0.088, 0.083, 0.071, iron)
      // Loops of hemp and one hook on either side.
      for (const k of sides) {
        const x = 0.362 * k
        boss(b, x, 2.016, 0.092, 0.023, 0.182, iron, 8)
        for (let i = 0; i < 5; i++)
          b.ring(x, 1.778 - 0.006 * i, 0.075 + 0.024 * i, 0.229 + 0.003 * i, 0.017, 0xc69353, 0, 22)
        b.cable(
          [
            [x + 0.179, 1.647, 0.184],
            [x + 0.254, 1.502, 0.188],
            [x + 0.232, 1.153, 0.201],
            [x + 0.188, 1.041, 0.236],
          ],
          0.018,
          0x9e6c3e,
        )
      }
    }),
  )
}

function metalLantern(b: Bench, x: number, y: number, z: number) {
  b.group(x, y, z, 0, () => {
    b.box(0, 0.438, -0.13, 0.081, 0.078, 0.374, iron)
    b.cyl(0, 0.34, 0, 0.016, 0.211, iron, 0.016, 6)
    b.cyl(0, 0.209, 0, 0.165, 0.123, iron, 0.051, 8)
    b.cyl(0, 0, 0, 0.107, 0.293, lit, 0.121, 8)
    b.cyl(0, -0.179, 0, 0.119, 0.073, bronze, 0.146, 8)
    for (const a of [0.785, 2.356, 3.927, 5.498]) {
      b.cyl(0.118 * sin(a), 0, 0.118 * cos(a), 0.014, 0.361, iron, 0.014, 6)
    }
    b.ring(0, 0.134, 0, 0.147, 0.015, bronze, half, 10)
    b.light('bulb', 0, 0.026, 0.041, 3.31, 0.199)
  })
}

// 西墙干料架把长板和圆木分开，下方凹槽不占锯木台边的操作位置。
function dryingRack(b: Bench) {
  b.group(-3.366, 2.048, 0, half, () => {
    for (const x of [-1.706, -0.571, 0.807, 1.78]) {
      b.box(x, 0.068, 0, 0.113, 0.883, 0.114, wood(0xae835a))
      b.box(x, 0, 0.356, 0.101, 0.079, 0.751, wood(0xb68756))
      b.box(x, -0.149, 0.226, 0.068, 0.498, 0.071, walnut, 0, 0.924)
      b.box(x, 0.091, 0.707, 0.086, 0.266, 0.062, iron)
      boss(b, x, 0, 0.744, 0.023, 0.021, bronze, 6)
      boss(b, x, 0.412, 0.059, 0.022, 0.022, brass, 6)
      b.box(x, 0.55, 0, 0.144, 0.107, 0.148, iron)
    }
    for (let i = 0; i < 3; i++) {
      const y = 0.075 + 0.098 * i
      b.box(-0.086 + 0.129 * i, y, 0.193, 4.22 - i * 0.32, 0.072, 0.208, wood(0xc48c59, 3, 0.23))
      b.box(0.081 - 0.16 * i, y, 0.463, 4.19 - 0.308 * i, 0.072, 0.276, wood(0xd6aa77, 2.8, 0.17))
      if (i < 2) for (const x of [-1.678, 0.065, 1.481]) b.box(x, y + 0.049, 0.348, 0.076, 0.026, 0.582, oak)
    }
  })
}

export function shed(b: Bench) {
  b.onWall(3, () => dryingRack(b))
  woodpile(b, -1.667, -1.845, 11, 4, 0)
  woodpile(b, -2.881, -0.24, 10, 10, half)
  woodpile(b, -2.881, 1.589, 5, 6, half)
  reserve(b)
  tools(b)
  sawhorse(b)
  crate(b, 2.614, 0, -1.812, 0.059, 0.53, 0.721, 0.51)
  b.group(1.312, 0, 1.821, pi, () => {
    bench(b, 0, 0, 2.834, 0)
    gooseLamp(b, -0.945, 0.964, 0.081, -0.201)
    b.box(0.711, 0.999, 0, 0.54, 0.091, 0.272, wood(), 0.052)
    b.box(0.687, 1.081, 0.01, 0.55, 0.073, 0.267, wood(0xedc37d), -0.154)
    b.cyl(0.138, 0.992, -0.139, 0.083, 0.079, iron, 0.083, 10)
    for (let j = 0; j < 8; j++)
      b.bar(
        [0.14, 0.978, -0.139],
        [0.14 + (b.r - 0.5) * 0.101, 1.08 + b.r * 0.06, -0.139 + (b.r - 0.5) * 0.123],
        0.006,
        steel,
        0.006,
        5,
      )
    crate(b, 0.083, 0.274, 0.02, -0.027, 0.887, 0.576, 0.358)
  })
  b.onWall(0, () => metalLantern(b, 2.659, 2.132, -2.099))
}

/** Exterior shiplap and storm trim. Its footprint matches the separate inner walls. */
function siding(b: Bench, len: number, x: number, low: number, top: number) {
  const n = Math.round(len / 0.224)
  for (let i = 0; i < n; i++) {
    b.box(
      x + len * ((i + 0.5) / n - 0.5),
      (low + top) * 0.5,
      0,
      len / n - 0.005,
      top - low,
      0.123,
      wood([0xce9a71, 0xc59370, 0xb48a69, 0xbd8865][i % 4]),
    )
  }
}
function weatheredBraces(b: Bench) {
  // Diagonal boarding and hand-forged tie plates on the south wall.
  for (const k of sides) {
    b.box(1.091 * k, 1.553, 0.123, 0.124, 3.224, 0.118, wood(0x987053), 0, 0, -k * 0.691)
    b.box(2.834 * k, 2.299, 0.134, 0.093, 1.771, 0.107, walnut, 0, 0, 0.793 * k)
    for (const x of k === 1 ? [0, 2.18, 3.49] : [2.18, 3.49]) {
      for (const y of [0.391, 2.686]) {
        b.box(x * k, y, 0.177, 0.179, 0.195, 0.043, shadow)
        boss(b, x * k, y, 0.211, 0.038, 0.032, bronze, 6)
      }
    }
  }
  b.box(0, 1.039, 0.212, 6.94, 0.074, 0.063, oak)
  b.bevel(0, 1.085, 0.225, 6.906, 0.059, 0.068, 0.028, snow)
}
function sled(b: Bench) {
  // A narrow ash sleigh leaning against the leeward side.
  b.group(
    -2.283,
    0.066,
    3.116,
    -0.236,
    () => {
      for (let i = -2; i <= 2; i++) {
        b.box(0.115 * i, 0.674, 0, 0.103, 1.129, 0.046, wood(i % 2 ? 0xa96049 : 0xe3a774))
        for (const y of [0.24, 1.13]) boss(b, i * 0.115, y, 0.032, 0.012, 0.012, bronze, 7)
      }
      for (const y of [0.24, 0.682, 1.13]) b.box(0, y, -0.062, 0.785, 0.079, 0.087, walnut)
      for (const k of sides) {
        b.box(k * 0.351, 0.63, -0.104, 0.061, 1.32, 0.115, vermilion)
        b.cable(
          [
            [k * 0.351, 0.004, -0.153],
            [k * 0.351, 0.99, -0.153],
            [k * 0.351, 1.308, -0.153],
            [k * 0.351, 1.46, -0.101],
            [k * 0.351, 1.506, 0.026],
            [k * 0.351, 1.472, 0.067],
          ],
          0.022,
          iron,
          12,
        )
        b.cable(
          [
            [k * 0.353, 1.274, -0.096],
            [k * 0.376, 1.469, -0.02],
            [k * 0.347, 1.485, 0.085],
            [k * 0.31, 1.419, 0.156],
          ],
          0.042,
          vermilion,
          9,
        )
      }
      b.bar([-0.39, 1.437, 0.14], [0.39, 1.437, 0.14], 0.032, oak, 0.032, 12)
      b.cable(
        [
          [-0.301, 1.443, 0.143],
          [-0.25, 1.371, 0.201],
          [-0.119, 0.844, 0.21],
          [0.028, 0.722, 0.211],
          [0.232, 1.235, 0.197],
          [0.309, 1.445, 0.154],
        ],
        0.009,
        0xc69353,
        19,
      )
    },
    -0.162,
  )
}
function outerWalls(b: Bench) {
  for (const side of [0, 1, 2, 3]) {
    const halfWall = side % 2 ? 2.5 : 3.5
    const depth = side % 2 ? 3.5 : 2.5
    b.group(0, 0, 0, pi - half * side, () =>
      b.group(0, 0, depth + 0.142, 0, () => {
        // Defined along local +z, using the exterior face on every side.
        if (side === 0) {
          siding(b, 4.525, -1.2375, 0.26, 3.05)
          siding(b, 1.126, 2.937, 0.26, 3.05)
          siding(b, 1.35, 1.7, 0.26, 1.19)
          siding(b, 1.35, 1.7, 2.6, 3.05)
          b.box(1.7, 1.895, 0.024, 1.36, 1.41, 0.103, frost)
          for (let k = -2; k <= 2; k++) {
            const edge = Math.abs(k) === 2
            b.box(1.7, 1.895 + k * 0.3525, 0.128, 1.52, edge ? 0.128 : 0.039, 0.117, wood())
            b.box(1.7 + k * 0.3375, 1.895, 0.129, edge ? 0.103 : 0.036, 1.51, 0.107, wood())
          }
          b.box(1.7, 1.153, 0.176, 1.611, 0.078, 0.288, walnut)
          b.bevel(1.7, 1.228, 0.209, 1.559, 0.094, 0.204, 0.041, snow)
        } else if (side === 1) {
          b.box(0, -0.052, 0.018, 1.9, 0.14, 0.32, 0x51463e)
          b.box(0, 0.022, 0.017, 1.876, 0.008, 0.308, iron)
          b.box(0, 0.027, 0.135, 1.816, 0.006, 0.019, bronze)
          for (const k of sides) {
            siding(b, 1.55, k * 1.725, 0.26, 3.05)
            b.box(k * 1.045, 1.307, 0.101, 0.177, 2.649, 0.221, wood())
            b.box(k * 1.059, 0.234, 0.101, 0.213, 0.484, 0.245, iron)
            b.box(k * 1.074, 0.457, 0.099, 0.236, 0.093, 0.27, bronze)
            b.box(k * 1.719, 0.137, 0, 1.55, 0.274, 0.195, 0x51463e)
          }
          siding(b, 1.895, 0, 2.45, 3.05)
          b.box(0, 2.563, 0.109, 2.327, 0.204, 0.234, wood())
          // 门楣加挑檐和三角托架，进门处留够通行净高。
          for (const k of sides) {
            b.box(k * 1.078, 2.622, 0.356, 0.123, 0.112, 0.609, walnut)
            b.box(k * 1.078, 2.419, 0.353, 0.084, 0.565, 0.091, wood(0xbb8a62), 0, 0.837)
            b.cyl(k * 1.078, 2.201, 0.219, 0.024, 0.092, iron, 0.024, 8)
          }
          b.box(0, 2.747, 0.389, 2.744, 0.094, 0.876, wood(), 0, 0.19)
          b.box(0, 2.679, 0.802, 2.781, 0.108, 0.069, iron)
          b.bevel(0, 2.837, 0.397, 2.846, 0.119, 0.892, 0.047, snow, 0, 0.19)
          metalLantern(b, -1.519, 1.973, 0.313)
        } else {
          siding(b, 2 * halfWall, 0, 0.26, 3.05)
        }
        if (side !== 1) b.box(0, 0.135, 0, halfWall * 2, 0.29, 0.198, 0x51463e)
        if (side === 2) weatheredBraces(b)
        if (side === 3) {
          for (const k of sides)
            b.box(k * 1.266, 1.572, 0.136, 0.173, 3.487, 0.127, wood(0xae825d), 0, 0, k * 0.814)
          b.box(0, 1.59, 0.114, 0.16, 2.775, 0.176, wood())
        }
        for (const k of sides) b.box(k * halfWall, 1.51, 0.067, 0.181, 3.032, 0.213, wood(0x997656))
        b.box(0, 2.934, 0.094, halfWall * 2 + 0.09, 0.221, 0.151, wood())
        if (side % 2 === 0) {
          for (let k = -1; k <= 1; k++) {
            if (side === 0 && k === 1) continue
            b.box(k * 2.18, 1.469, 0.081, 0.123, 2.792, 0.175, wood(0x9c6d58))
          }
        }
      }),
    )
  }
}

const rise = 0.46,
  pitch = Math.atan(rise),
  y0 = 4.226

function timberFrame(b: Bench) {
  b.begin('shed', 'high')
  b.box(0, y0 - 0.174, 0, 7.162, 0.198, 0.186, wood(0xb38969))
  for (const k of sides) {
    // 山墙内衬和屋面下口咬合，屋架随室内剖切同时显隐。
    b.group(3.481 * k, 0, 0, -k * half, () => {
      b.face([-2.46, 3.04, 0], [2.46, 3.04, 0], [0.018, 4.16, 0], [-0.018, 4.16, 0], wood(0xba906d, 3, 1))
      b.box(0, 3.012, 0.033, 4.9, 0.168, 0.162, walnut)
      b.box(0, 3.528, 0.063, 0.14, 1.09, 0.154, wood())
    })
    b.box(
      0,
      y0 - 1.245 * rise - 0.098,
      1.245 * k,
      7,
      0.041,
      2.49 / cos(pitch),
      wood(0xc49b78, 4, 2),
      0,
      k * pitch,
    )
    for (let i = -3; i <= 3; i++) {
      b.box(
        i * 0.929,
        y0 - 1.228 * rise - 0.206,
        k * 1.228,
        0.112,
        0.161,
        2.456 / cos(pitch),
        wood(0x986f55),
        0,
        k * pitch,
      )
    }
    b.box(0, 2.789, k * 2.343, 6.882, 0.151, 0.168, wood(0xa77556))
    b.group(k * 1.858, 0, 0, half, () => {
      b.box(0, 2.811, 0, 4.83, 0.184, 0.158, wood(0xba8861))
      b.box(0, 3.401, 0, 0.148, 1.197, 0.162, wood())
      b.box(0, 2.799, 0, 0.197, 0.209, 0.192, iron)
      for (const j of sides) {
        b.box(j * 2.322, 2.811, 0, 0.164, 0.207, 0.182, iron)
        b.box(j * 0.735, 3.082, 0, 1.454, 0.108, 0.128, wood(0xb48c65), 0, 0, j * 0.302)
        boss(b, 0, 2.809, j * 0.103, 0.034, 0.028, brass, 6)
        b.box(j * 1.408, 2.815, 0, 0.102, 0.196, 0.172, iron)
      }
    })
  }
}

function roof(b: Bench) {
  const eave = 2.99
  for (const k of sides) {
    const span = eave / cos(pitch)
    b.box(0, y0 - (eave * rise) / 2, (k * eave) / 2, 7.94, 0.142, span, wood(), 0, k * pitch)
    b.bevel(
      0,
      y0 - (eave * rise) / 2 + 0.143,
      (k * eave) / 2,
      8.06,
      0.218,
      span + 0.087,
      0.097,
      snow,
      0,
      k * pitch,
    )
    for (let j = -4; j <= 4; j++) {
      b.box(
        j * 0.929,
        y0 - (eave * rise) / 2 - 0.13,
        (k * eave) / 2,
        0.142,
        0.164,
        span,
        wood(),
        0,
        k * pitch,
      )
    }
    for (let j = 0; j < 32; j++) {
      const x = -3.914 + j * 0.252
      b.orb(
        x,
        y0 - eave * rise + 0.093,
        k * eave,
        0.227 + b.r * 0.062,
        0.079 + b.r * 0.093,
        0.127 + b.r * 0.087,
        snow,
        8,
      )
      if (b.r < 0.53)
        b.cyl(x, y0 - eave * rise - 0.114, k * (eave + 0.051), 0.004, 0.205 + b.r * 0.224, snow, 0.026, 6)
    }
    b.group(k * 3.658, 0, 0, k * half, () => {
      for (let j = -11; j <= 11; j++) {
        const h = y0 - 3.018 - Math.abs(j * 0.224) * rise
        b.box(j * 0.224, 3.015 + h / 2, 0, 0.22, h, 0.171, wood(j % 2 === 0 ? 0xaf845d : 0xc0936e))
      }
      for (const m of sides) b.box(m * 1.267, 3.516, 0.113, 2.819, 0.162, 0.148, walnut, 0, 0, -m * pitch)
      b.box(0, 3.523, 0.109, 0.131, 1.205, 0.168, walnut)
      b.box(0, 3.043, 0.126, 5.331, 0.193, 0.205, wood())
      b.box(0, 2.931, 0.179, 5.461, 0.046, 0.219, mahog)
      b.orb(0, 3.051, 0.219, 0.071, 0.071, 0.071, bronze)
    })
  }
  b.bevel(0, y0 + 0.127, 0, 8.046, 0.242, 0.446, 0.109, snow)
  // Tiny overlapping snow slabs break the flat edge of the metal drip molding.
  for (let j = 0; j < 23; j++) {
    const x = -3.926 + j * 0.352
    b.orb(x, y0 + 0.228, 0.013, 0.181 + b.r * 0.144, 0.041 + b.r * 0.084, 0.143 + b.r * 0.083, snow, 9)
  }
  for (const side of sides) {
    b.group(side * 3.855, 3.499, 0, side * half, () => {
      boss(b, 0, 0, 0.016, 0.364, 0.132, mahog)
      boss(b, 0, 0, 0.086, 0.317, 0.031, bronze)
      boss(b, 0, 0, 0.109, 0.263, 0.029, shadow)
      for (let i = -2; i <= 2; i++) {
        b.box(0, i * 0.087, 0.132, 0.486 - 0.032 * i * i, 0.041, 0.061, oak, -0.051, 0.263)
      }
      b.ring(0, 0, 0.166, 0.282, 0.025, gold, 0, 20)
      for (const k of sides) b.box(k * 0.566, -0.153, 0, 0.546, 0.062, 0.121, walnut, 0, 0, -k * 0.644)
    })
  }
}
export function shedHouse(b: Bench) {
  outerWalls(b)
  sled(b)
  for (let j = 0; j < 19; j++) {
    b.orb(
      -3.67 + 0.392 * j,
      0.071,
      2.987,
      0.33 + b.r * 0.239,
      0.143 + b.r * 0.267,
      0.279 + b.r * 0.203,
      snow,
      9,
    )
    b.orb(
      -3.638 + 0.392 * j,
      0.075,
      -2.983,
      0.336 + b.r * 0.248,
      0.11 + b.r * 0.266,
      0.289 + b.r * 0.18,
      snow,
      10,
    )
  }
  for (const k of sides)
    for (let i = 0; i < 4; i++)
      b.orb(3.788, 0.104, k * (1.439 + i * 0.361), 0.276 + b.r * 0.216, 0.154 + b.r * 0.149, 0.362, snow, 9)
  b.group(1.319, 0, 3.117, -0.054, () => {
    woodpile(b, 0, 0, 12, 6, 0)
    b.bevel(0, 1.206, 0, 2.643, 0.083, 0.94, 0.042, walnut)
    b.bevel(0, 1.295, 0, 2.715, 0.164, 1.02, 0.074, snow)
  })
  b.begin('shed', 'roof')
  roof(b)
  timberFrame(b)
}
