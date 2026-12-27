/** Tableware and produce shared by the dining room and working kitchen.
 * All object pivots are their centre on the surface that carries them. */
import { rind } from './supper-bakery'
import {
  type Bench,
  type Vec,
  pi,
  half,
  sin,
  cos,
  TWO,
  ink,
  gold,
  brass,
  bronze,
  ivory,
  walnut,
  ebony,
  mahog,
  wood,
  fire,
} from './workshop'

export const pewter = 0x869492,
  silver = 0xb5bbaf,
  china = 0xefe6d2
export const cobalt = 0x214668,
  copper = 0xb66339,
  patina = 0x30716c
const grape = 0x542039,
  stone = 0x322134,
  rose = 0xaf4240,
  leaf = 0x63722e

export function bottle(b: Bench, x: number, y: number, z: number, variant = 0, s = 1) {
  const glass = [0x273b32, 0x2a2231, 0x5d3822, 0x223c42][variant % 4]
  b.group(
    x,
    y,
    z,
    variant * 0.4,
    () => {
      b.turn(
        0,
        0,
        0,
        [
          [0, 0.05],
          [0.039, 0.054],
          [0.206, 0.054],
          [0.238, 0.045],
          [0.26, 0.019],
          [0.335, 0.019],
          [0.337, 0.023],
          [0.354, 0.023],
          [0.356, 0.009],
        ],
        glass,
        10,
      )
      b.cyl(0, 0.145, 0, 0.0548, 0.091, variant === 3 ? patina : ivory, 0.055, 10)
      b.cyl(0, 0.149, 0, 0.0553, 0.014, variant % 2 ? rose : gold, 0.0553, 10)
      b.cyl(0, 0.325, 0, 0.0218, 0.048, variant % 2 ? bronze : 0x813237, 0.0218, 10)
      b.cyl(0, 0.357, 0, 0.021, 0.011, brass, 0.021, 10)
      b.box(0, 0.141, 0.055, 0.041, 0.041, 0.002, mahog, 0, 0, pi / 4)
      b.panel(0, 0.142, 0.057, 0.021, 0.022, gold, 0, 0, pi / 4)
    },
    0,
    0,
    s,
  )
}
// 一条压褶的餐巾穿过铜环。束口两端保留不同长度，翻边的织纹沿褶线展开。
function napkin(b: Bench) {
  const row = (k: number, t: number): [number, number, number] => {
    const a = (k * TWO) / 24
    const flare = Math.max(0, Math.abs(t) - 0.17) / 0.83
    const r = 0.031 + flare * (0.013 + 0.008 * cos(a * 6 + t * 0.46))
    return [
      r * cos(a) * (1 + 0.36 * flare),
      r * sin(a) * (1 - 0.42 * flare) - 0.004 * flare,
      0.099 * t + flare * (0.013 * sin(a + t) + 0.006),
    ]
  }
  for (let i = 0; i < 24; i++) {
    for (const s of [-1, 1]) {
      b.face(row(i, 0), row(i + 1, 0), row(i + 1, 0.91 * s), row(i, 0.91 * s), 0x832b37)
      b.face(row(i, 0.91 * s), row(i + 1, 0.91 * s), row(i + 1, s), row(i, s), 0xe2a36a)
    }
  }
  for (const side of [-1, 1]) {
    for (let k = 0; k < 24; k++) {
      const hem = (index: number): Vec => {
        const [x, y, z] = row(index, side)
        return [x * 0.4, y * 0.4, z * 0.89]
      }
      b.face(row(k, side), row(k + 1, side), hem(k + 1), hem(k), 0x781f32)
    }
    b.disk(0, 0, side * 0.065, 0.019, 0x501f2c, 0, 12)
  }
  b.cyl(0, 0, 0, 0.033, 0.037, gold, 0.033, 14, half)
  for (const s of [-1, 1]) b.cyl(0, 0, s * 0.015, 0.035, 0.004, brass, 0.035, 14, half)
  b.box(0, 0.034, 0, 0.018, 0.007, 0.018, cobalt, pi / 4)
}

export function place(b: Bench) {
  // Raised fluted porcelain rim and two gilded accents.
  b.cyl(0, 0.009, 0, 0.164, 0.014, cobalt, 0.184, 24)
  b.cyl(0, 0.017, 0, 0.184, 0.006, brass, 0.185, 24)
  b.turn(
    0,
    0,
    0,
    [
      [0.018, 0.129],
      [0.038, 0.161],
      [0.042, 0.159],
      [0.04, 0.15],
      [0.026, 0.107],
      [0.026, 0],
    ],
    china,
    24,
  )
  b.ring(0, 0.041, 0, 0.147, 0.003, gold, half, 24)
  b.ring(0, 0.032, 0, 0.121, 0.0028, cobalt, half, 24)
  // Hand-rolled napkin with a brass napkin ring.
  b.group(0, 0.063, 0, 0.45, () => napkin(b))
  // Fork, fish knife and polished handle.
  for (const side of [-1, 1]) {
    const x = side * 0.222
    b.box(x, 0.009, 0.008, 0.014, 0.012, 0.237, silver)
    b.box(x, 0.013, 0.077, 0.022, 0.019, 0.114, ivory)
    b.box(x, 0.013, 0.016, 0.022, 0.018, 0.013, gold)
    if (side === 1) b.box(x - 0.008, 0.013, -0.063, 0.027, 0.009, 0.134, silver)
    else {
      b.box(x, 0.014, -0.072, 0.032, 0.007, 0.038, silver)
      for (let t = -1; t < 2; t++) b.box(x + t * 0.013, 0.012, -0.109, 0.006, 0.005, 0.048, silver)
    }
  }
  b.group(0.183, 0.003, -0.177, 0, () => goblet(b))
  for (let i = 0; i < 8; i++) {
    const a = (TWO * i) / 8
    b.group(0.135 * cos(a), 0.036, 0.135 * sin(a), -a, () => {
      b.tile(0, 0.0012, 0, 0.009, 0.009, bronze, pi / 4)
      for (const s of [-1, 1]) b.tile(0, 0.0011, s * 0.014, 0.006, 0.017, cobalt, 0.5 * s)
    }, 0, 0.315)
  }
}
export function goblet(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0.001, 0.042],
      [0.006, 0.04],
      [0.011, 0.013],
      [0.019, 0.005],
      [0.084, 0.004],
      [0.1, 0.014],
      [0.12, 0.044],
      [0.151, 0.047],
      [0.18, 0.039],
      [0.18, 0.036],
      [0.152, 0.043],
    ],
    silver,
    12,
  )
  b.disk(0, 0.153, 0, 0.043, 0x642138, -half, 14)
  b.turn(0, 0, 0, [[0.082, 0.005], [0.088, 0.011], [0.098, 0.014]], gold, 10)
  b.ring(0, 0.179, 0, 0.039, 0.0028, brass, half, 12)
}
export function stackedDishes(b: Bench, x: number, y: number, z: number, count: number, r = 0.159) {
  for (let i = 0; i < count; i++) {
    const dx = x + 0.003 * sin(i * 2), dz = z + 0.002 * cos(i)
    const h = y + i * 0.023
    // 下层盘的底圈接到上一只盘心。叠放时只建最上面一只的内壁。
    b.turn(dx, h, dz, [
      [0, r * 0.57], [0.011, r * 0.61], [0.018, r * 0.723], [0.033, r],
      [0.038, r], [0.038, r * 0.927],
    ], china, 16)
    b.turn(dx, h, dz, [[0.032, r * 1.004], [0.037, r * 1.004]], cobalt, 16)
    if (i === count - 1) {
      b.turn(dx, h, dz, [[0.038, r * 0.927], [0.023, r * 0.68], [0.023, 0]], china, 16)
      b.ring(dx, h + 0.038, dz, 0.939 * r, 0.002, cobalt, half, 16)
    }
  }
}
export function cloche(b: Bench) {
  b.cyl(0, 0.025, 0, 0.283, 0.031, pewter, 0.32, 28)
  b.cyl(0, 0.042, 0, 0.32, 0.016, silver, 0.328, 28)
  b.cyl(0, 0.054, 0, 0.265, 0.022, gold, 0.258, 28)
  b.turn(
    0,
    0,
    0,
    [
      [0.063, 0.251],
      [0.082, 0.253],
      [0.098, 0.246],
      [0.126, 0.24],
      [0.164, 0.229],
      [0.202, 0.209],
      [0.229, 0.183],
      [0.251, 0.151],
      [0.271, 0.118],
      [0.285, 0.087],
      [0.298, 0.029],
      [0.299, 0],
    ],
    silver,
    30,
  )
  b.ring(0, 0.093, 0, 0.247, 0.006, pewter, half, 26)
  b.ring(0, 0.106, 0, 0.245, 0.004, brass, half, 26)
  for (let k = 0; k < 12; k++)
    b.group(0, 0, 0, (TWO * k) / 12, () => {
      b.cable(
        [
          [0, 0.107, 0.245],
          [0, 0.176, 0.224],
          [0, 0.232, 0.185],
          [0, 0.275, 0.109],
          [0, 0.296, 0.036],
        ],
        0.0029,
        pewter,
        7,
      )
      b.orb(0, 0.083, 0.255, 0.006, 0.006, 0.004, brass, 6)
    })
  b.turn(
    0,
    0,
    0,
    [
      [0.295, 0.041],
      [0.305, 0.038],
      [0.31, 0.019],
      [0.329, 0.019],
      [0.337, 0.039],
      [0.35, 0.04],
      [0.358, 0.033],
      [0.368, 0],
    ],
    gold,
    14,
  )
  for (const a of [-1, 1])
    b.group(0.305 * a, 0.048, 0, half, () => {
      b.cable(
        [
          [-0.067, 0, 0],
          [-0.057, 0.029, 0.047 * a],
          [0.057, 0.029, 0.047 * a],
          [0.067, 0, 0],
        ],
        0.008,
        gold,
        8,
      )
    })
}
export function jug(b: Bench, c = china) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.091],
      [0.02, 0.102],
      [0.065, 0.13],
      [0.132, 0.136],
      [0.203, 0.102],
      [0.241, 0.068],
      [0.292, 0.085],
      [0.306, 0.091],
      [0.31, 0.077],
      [0.277, 0.065],
      [0.223, 0.044],
    ],
    c,
    16,
  )
  b.cyl(0, 0.226, 0, 0.046, 0.009, 0x513a36, 0.047, 16)
  const trim = c === silver ? gold : cobalt
  // 色带只包覆外壁，壶口保留内壁和壶腹的深度。
  for (const [y, r, top] of [[0.022, 0.105, 0.113], [0.115, 0.137, 0.138],
      [0.273, 0.081, 0.086], [0.295, 0.088, 0.093]]) {
    b.turn(0, y, 0, [[0, r], [0.012, top]], trim, 16)
  }
  for (let k = 1; k < 10; k++) {
    const a = TWO * k / 10
    b.group(0, 0, 0, a, () => {
      b.group(0, 0.167, 0.123, 0, () => {
        b.panel(0, 0, 0, 0.021, 0.021, trim, 0, 0, pi / 4)
        b.panel(0, 0, 0.001, 0.01, 0.01, c, 0, 0, pi / 4)
      }, -0.443)
    })
  }
  b.cable(
    [
      [-0.081, 0.283, 0],
      [-0.177, 0.29, 0],
      [-0.209, 0.19, 0],
      [-0.128, 0.121, 0],
    ],
    0.015,
    c,
    10,
  )
  for (const d of [-1, 1]) {
    b.face([0.068, 0.267, d * 0.042], [0.133, 0.323, d * 0.016],
      [0.133, 0.335, d * 0.021], [0.071, 0.306, d * 0.051], c)
    b.bar([0.074, 0.304, d * 0.049], [0.133, 0.335, d * 0.021], 0.0035, trim, 0.003, 6)
  }
  b.face([0.064, 0.265, 0.042], [0.133, 0.323, 0.016], [0.133, 0.323, -0.016],
    [0.064, 0.265, -0.042], c)
}
export function bowl(b: Bench, withStand = true) {
  if (withStand)
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.135],
        [0.015, 0.132],
        [0.03, 0.075],
        [0.047, 0.038],
        [0.09, 0.043],
        [0.116, 0.082],
      ],
      bronze,
      16,
    )
  const y = withStand ? 0.105 : 0
  b.turn(
    0,
    y,
    0,
    [
      [0, 0.097],
      [0.029, 0.17],
      [0.061, 0.212],
      [0.108, 0.246],
      [0.126, 0.249],
      [0.129, 0.233],
      [0.111, 0.23],
      [0.055, 0.187],
      [0.026, 0],
    ],
    withStand ? gold : 0x986138,
    22,
  )
  b.ring(0, y + 0.119, 0, 0.243, 0.012, withStand ? brass : 0x674024, half, 22)
  if (!withStand)
    for (let i = 0; i < 24; i++) {
      const a = (i * TWO) / 24
      b.bar(
        [sin(a) * 0.157, y + 0.025, cos(a) * 0.157],
        [sin(a) * 0.25, y + 0.114, cos(a) * 0.25],
        0.007,
        0xc2925a,
        0.009,
        5,
      )
    }
}
function orchardFruit(b: Bench, i: number) {
  const pear = i === 3 || i === 7
  const apple = i % 3 !== 1
  const skin = [0xa72029, 0xe87225, 0x9db242, 0xc4b843, 0xe88728, 0x96312f][i % 6]
  const h = pear ? 0.099 : 0.057
  if (pear) {
    b.turn(0, 0, 0, [[-0.069, 0], [-0.066, 0.032], [-0.045, 0.057], [-0.012, 0.064],
      [0.021, 0.054], [0.064, 0.031], [0.091, 0.023], [h, 0]], rind(0xb4ac48), 12)
  } else if (apple) {
    b.turn(0, 0, 0, [[-0.055, 0], [-0.062, 0.029], [-0.052, 0.047], [-0.01, 0.068],
      [0.022, 0.07], [0.051, 0.057], [0.062, 0.032], [0.046, 0]], rind(skin), 12)
  } else {
    b.orb(0, 0, 0, 0.07, 0.066, 0.07, rind(skin), 12)
    b.disk(0, 0.066, 0, 0.009, leaf, -half, 7)
    return
  }
  b.bar([0, h - 0.016, 0], [0.011, h + 0.028, 0], 0.004, walnut, 0.003, 5)
  const stem: Vec = [0.007, h + 0.012, 0], tip: Vec = [-0.068, h + 0.028, 0]
  for (const d of [-1, 1])
    b.face(stem, [-0.022, h + 0.014, 0.023 * d], tip, [-0.031, h + 0.026, 0], d > 0 ? leaf : 0x78863b)
}

export function fruit(b: Bench, basket = false) {
  bowl(b, !basket)
  const y = basket ? 0.121 : 0.225
  for (let i = 0; i < 10; i++) {
    const a = (i * TWO) / 7 + (basket ? 0.86 : 0.18)
    const r = i < 7 ? 0.159 : 0.071
    b.group(sin(a) * r, y + (i < 7 ? 0 : 0.086), cos(a) * r, a * 3,
      () => orchardFruit(b, i), 0.26 * cos(a), 0.31 * sin(a), 0.96 + 0.067 * cos(i * 1.7))
  }
  // 果梗从果盘上方探出后垂到盘外，各层果粒依粗细错开。
  const nodes: Vec[] = [[0, y + 0.102, 0.101], [0.035, y + 0.091, 0.189],
    [0.025, y + 0.052, 0.267], [0.031, y + 0.008, 0.29],
    [0.042, y - 0.033, 0.298], [0.048, y - 0.079, 0.294]]
  if (!basket) nodes.push([0.059, y - 0.122, 0.297])
  b.cable(nodes, 0.0045, 0x616234, 10)
  for (let i = 1; i < nodes.length; i++) {
    const [x, h, z] = nodes[i]
    const n = Math.min(5, (nodes.length - i) * 2 - 1)
    for (let k = 0; k < n; k++) {
      const a = k * TWO / n + 0.87 * i
      const r = n === 1 ? 0 : n === 3 ? 0.026 : 0.039
      b.orb(x + r * sin(a), h + 0.006 * sin(k), z + r * cos(a),
        0.025, 0.027, 0.024, [grape, stone, 0x68344c][(i + k) % 3], 8)
    }
  }
}
export function candle(b: Bench, x: number, y: number, z: number, tall: number) {
  b.cyl(x, y + tall / 2, z, 0.021, tall, 0xffe6a3, 0.02, 9)
  b.cyl(x, y + tall, z, 0.003, 0.017, ink, undefined, 5)
  b.orb(x, y + tall + 0.032, z, 0.013, 0.033, 0.014, fire, 7)
  b.orb(x + 0.017, y + tall - 0.015, z, 0.005, 0.019, 0.006, 0xfff5db, 6)
}
export function candelabrum(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.106],
      [0.014, 0.107],
      [0.03, 0.085],
      [0.035, 0.051],
      [0.049, 0.039],
      [0.072, 0.021],
      [0.123, 0.036],
      [0.148, 0.019],
      [0.288, 0.014],
      [0.303, 0.035],
      [0.327, 0.017],
      [0.356, 0.019],
      [0.367, 0.046],
    ],
    gold,
    12,
  )
  for (const sign of [-1, 1]) {
    b.cable(
      [
        [0, 0.175, 0],
        [0.035 * sign, 0.186, 0],
        [0.119 * sign, 0.153, 0],
        [0.172 * sign, 0.201, 0],
        [0.174 * sign, 0.241, 0],
      ],
      0.013,
      brass,
      11,
    )
    b.turn(
      0.174 * sign,
      0.233,
      0,
      [
        [0, 0.017],
        [0.007, 0.05],
        [0.014, 0.053],
        [0.022, 0.024],
        [0.05, 0.027],
      ],
      gold,
      10,
    )
    candle(b, 0.174 * sign, 0.278, 0, 0.141)
  }
  candle(b, 0, 0.364, 0, 0.169)
  b.light('flame', 0, 0.491, 0, 1.41, 0.085)
}
export function board(b: Bench, width: number, depth: number) {
  b.bevel(0, 0.018, 0, width, 0.035, depth, 0.015, wood(0xfbe5c4))
  b.bevel(width * 0.5 + 0.057, 0.018, 0, 0.178, 0.034, 0.087, 0.015, wood(0xf4d8ad))
  b.disk(width * 0.5 + 0.105, 0.036, 0, 0.014, ebony, -half, 9)
}
