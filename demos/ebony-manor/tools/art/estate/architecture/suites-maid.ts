/** Housemaid's quarters. Warm russet wood, an iron spindle bed and a sewing
 * corner with a treadle wheel, curved cast-iron machine and unfinished cloth. */
import {
  Bench,
  half,
  pi,
  TWO,
  sin,
  cos,
  wood,
  tex,
  bronze,
  brass,
  gold,
  ebony,
  ink,
  walnut,
  ivory,
  type Vec
} from './workshop'
import {
  readingLight,
  linen,
  alabaster,
  malachite,
  berry,
  lapis,
  signs,
  book,
  chair,
  drawer,
  rug,
  table,
  vessel,
  flowers,
  molding,
  painting,
  lamp,
  trunk
} from './suites-craft'
import { vanity, pensionBed } from './suites-bedding'

function machine(b: Bench) {
  const black = 0x19262a
  b.bevel(0, 0.026, 0, 0.761, 0.051, 0.326, 0.023, black)
  b.tile(0, 0.053, 0, 0.701, 0.267, tex(14, 0xc3a257))
  b.box(-0.191, 0.062, 0.02, 0.194, 0.02, 0.169, 0xaba28d)
  b.cable(
    [
      [0.234, 0.097, 0],
      [0.237, 0.28, 0],
      [0.199, 0.352, 0],
      [-0.013, 0.358, 0],
      [-0.207, 0.349, 0]
    ],
    0.069,
    black,
    19
  )
  b.turn(
    0.238,
    0.041,
    0,
    [
      [0, 0.111],
      [0.022, 0.117],
      [0.058, 0.105],
      [0.09, 0.084],
      [0.131, 0.071],
      [0.205, 0.07]
    ],
    black,
    16
  )
  b.cyl(-0.205, 0.301, 0, 0.06, 0.215, black, 0.079, 14)
  b.cyl(-0.205, 0.343, 0, 0.083, 0.016, gold, undefined, 14)
  b.cyl(-0.197, 0.157, 0.039, 0.007, 0.182, bronze, undefined, 7)
  b.cyl(-0.201, 0.091, 0.027, 0.018, 0.049, ironTone, undefined, 8)
  b.box(-0.214, 0.072, 0.041, 0.059, 0.011, 0.024, ironTone)
  b.cyl(0.373, 0.333, 0, 0.024, 0.284, brass, undefined, 12, 0, half)
  b.group(0.409, 0.333, 0, half, () => {
    b.ring(0, 0, 0, 0.149, 0.018, black)
    b.ring(0, 0, 0, 0.141, 0.006, bronze)
    for (let i = 0; i < 6; i++)
      b.bar([0, 0, 0], [0.144 * cos((i * pi) / 3), 0.144 * sin((i * pi) / 3), 0], 0.009, black)
    b.cyl(0.058, 0.126, 0.025, 0.016, 0.046, bronze, undefined, 8, half)
  })
  // Filigree, winding spindle and thread guide
  b.cable(
    [
      [-0.113, 0.352, 0.071],
      [0.021, 0.343, 0.071],
      [0.18, 0.34, 0.071],
      [0.242, 0.294, 0.071],
      [0.244, 0.139, 0.078]
    ],
    0.005,
    gold,
    18
  )
  for (const x of [-0.092, -0.022, 0.049, 0.126]) b.ring(x, 0.36, 0.07, 0.018, 0.003, brass, 0, 10)
  b.cyl(0.162, 0.488, 0, 0.005, 0.167, bronze)
  spool(b, 0.162, 0.424, 0, berry)
  b.bar([0.179, 0.481, 0.008], [-0.205, 0.439, 0.031], 0.0015, berry)
}
const ironTone = 0x697175
function spool(b: Bench, x: number, y: number, z: number, tint: number) {
  b.cyl(x, y + 0.042, z, 0.036, 0.079, tint, undefined, 10)
  for (const dy of [0.005, 0.083]) b.cyl(x, y + dy, z, 0.044, 0.01, ivory, undefined, 12)
}
function sewingTools(b: Bench) {
  // 在剪刀一侧装浅架，空轴保留向前挑出的木销。
  b.onWall(2, () => b.group(-0.918, 1.518, 3.331, pi, () => {
    b.box(0, 0.248, -0.028, 0.948, 0.569, 0.099, wood(0xc89d7e))
    molding(b, 0, 0.248, 0.022, 0.913, 0.539, walnut, 0.024, 0.022)
    b.bevel(0, -0.015, 0.083, 1.016, 0.059, 0.272, 0.015, walnut)
    for (const s of signs) b.bar([s * 0.316, -0.161, -0.068], [s * 0.316, -0.033, 0.179], 0.018, bronze)
    const reels = [lapis, ivory, berry, malachite, 0x984f30, 0x536987, linen, 0xb28642]
    for (let row = 0; row < 2; row++)
      for (let i = 0; i < 6; i++)
        b.group((i - 2.5) * 0.137, 0.112 + 0.194 * row, 0.02, 0, () => {
          b.cyl(0, 0.083, 0, 0.011, 0.174, walnut, 0.009, 8)
          if (i + row * 3 === 1 || i + row * 3 === 7) return
          const c = reels[(i + row * 4) % reels.length]
          b.cyl(0, 0.084, 0, 0.037 + (i % 3) * 0.006, 0.109, c, undefined, 12)
          for (const y of [0.033, 0.136]) b.cyl(0, y, 0, 0.054, 0.012, ivory, undefined, 12)
        }, 1.197)
  }))
}

function mending(b: Bench) {
  sewingTools(b)
  b.group(0.438, 0, 2.576, pi, () => {
    const ash = wood(0xd2be87)
    // 留空膝前，抽屉分居两侧。台面高度与外接机身底板齐平。
    b.bevel(0, 0.748, 0, 2.416, 0.068, 0.969, 0.019, ash)
    b.box(0, 0.703, 0, 2.343, 0.029, 0.917, walnut)
    for (const s of signs) {
      b.box(s * 0.845, 0.619, 0, 0.538, 0.148, 0.836, ash)
      drawer(b, s * 0.845, 0.621, 0.42, 0.493, 0.129, walnut)
      for (const j of signs) {
        b.bar([s * 0.892, 0.055, j * 0.366], [s * 0.892, 0.556, j * 0.329], 0.03, ink, 0.024)
        b.cyl(s * 0.892, 0.033, j * 0.366, 0.054, 0.066, bronze, 0.032, 10)
      }
      b.box(s * 0.892, 0.073, 0, 0.062, 0.038, 0.798, ink)
    }
    b.group(-0.125, 0.782, 0.041, 0.011, () => b.replaceable('06-sewing',()=>machine(b)))
    // Cross brace, drive wheel and iron treadle
    for (const m of signs) {
      b.bar([m * 0.892, 0.592, 0.357], [m * 0.892, 0.082, -0.336], 0.021, ink)
      b.bar([m * 0.892, 0.592, -0.357], [m * 0.892, 0.082, 0.336], 0.021, ink)
    }
    // 机头皮带槽位于局部 (0.324, 0.351, 0)。上下轮外切线穿过两道护口。
    b.bar([-0.892, 0.116, 0.162], [0.128, 0.116, 0.162], 0.018, ebony)
    b.bar([0.128, 0.116, 0.162], [0.128, 0.692, -0.286], 0.016, ink)
    b.bar([0.099, 0.347, 0.037], [0.906, 0.347, 0.037], 0.023, ebony)
    b.bar([0.892, 0.347, -0.329], [0.892, 0.347, 0.329], 0.023, ink)
    b.group(0.199, 0.347, 0.037, half, () => {
      b.ring(0, 0, 0, 0.286, 0.018, ink)
      b.ring(0, 0, 0, 0.303, 0.006, 0x70391f, 0, 32, pi + 0.48, pi - 0.24)
      b.cyl(0, 0, 0, 0.052, 0.092, bronze, undefined, 14, half)
      for (let k = 0; k < 10; k++)
        b.bar([0, 0, 0], [0.285 * sin((k * pi) / 5), 0.285 * cos((k * pi) / 5), 0], 0.012, ebony, 0.008)
    })
    for (const s of signs) {
      b.bar([0.199, 0.418, 0.037 + s * 0.295], [0.199 + s * 0.0013, 1.161, 0.037 + s * 0.117], 0.0054, 0x70391f)
      b.box(0.199, 0.782, 0.037 + s * 0.208, 0.048, 0.005, 0.089, bronze)
      b.box(0.199, 0.785, 0.037 + s * 0.208, 0.024, 0.004, 0.064, ink)
    }
    b.group(0.199, 1.133, 0.037, half, () => b.ring(0, 0, 0, 0.12, 0.0054, 0x70391f, 0, 18, pi - 0.48, 0.24))
    b.bar([0.102, 0.347, 0.037], [0.102, 0.379, 0.122], 0.02, bronze)
    b.bar([0.102, 0.379, 0.122], [0.102, 0.091, 0.278], 0.012, ironTone)
    b.bar([0.054, 0.091, 0.278], [0.118, 0.091, 0.278], 0.016, bronze)
    b.group(
      -0.15,
      0.116,
      0.162,
      0,
      () => {
        for (const m of signs) b.box(m * 0.213, 0, 0, 0.032, 0.027, 0.274, ebony)
        for (let i = 0; i < 7; i++) b.box(0, 0, (i - 3) * 0.04, 0.45, 0.023, 0.022, ebony)
      },
      0.216
    )
    lamp(b, -0.922, 0.782, -0.22, 0xac687a)
    spool(b, 0.709, 0.782, -0.24, malachite)
    spool(b, 0.846, 0.782, -0.287, berry)
    b.group(0.916, 0.826, -0.126, -0.47, () => spool(b, 0, -0.041, 0, lapis), half)
    // 软尺一头搭在桌边，另一头在剪刀与手轮之间，刻度随布带转折。
    const tape = [[0.547, 0.785, -0.248], [0.438, 0.785, -0.037], [0.457, 0.785, 0.222],
      [0.504, 0.785, 0.463], [0.508, 0.775, 0.485], [0.51, 0.754, 0.49],
      [0.512, 0.545, 0.497], [0.477, 0.322, 0.524]]
    const edge = (i: number, s: number): Vec => [tape[i][0] + s * 0.017, tape[i][1], tape[i][2]]
    for (let i = 0; i < tape.length - 1; i++) {
      b.face(edge(i, -1), edge(i + 1, -1), edge(i + 1, 1), edge(i, 1), 0xf5c373)
      if (i === 3 || i === 4) continue
      const [x, y, z] = tape[i], [u, v, w] = tape[i + 1]
      for (let k = 0; k < 10; k++) {
        const t = k / 10, len = k % 5 ? 0.008 : 0.019
        b.box(x + (u - x) * t - 0.016 + len / 2, y + (v - y) * t, z + (w - z) * t, len, 0.002, 0.002, ink)
      }
    }
    b.box(0.477, 0.322, 0.524, 0.037, 0.015, 0.005, bronze)
    b.box(-0.659, 0.792, 0.175, 0.489, 0.019, 0.423, 0xf2ddbe)
    // 面料连续翻过桌边，末端的褶幅比平放部分大。
    const profile = [[0.805, 0.253], [0.805, 0.398], [0.792, 0.477], [0.767, 0.5],
      [0.708, 0.508], [0.426, 0.526], [0.412, 0.527], [0.386, 0.528]]
    const strip = (i: number, j: number): Vec => {
      const [y, z] = profile[j]
      const ripple = cos(i * 1.07 + 0.074 * j)
      return [-0.924 + i * 0.016, y + ripple * (j < 3 ? 0.003 : 0.009), z + ripple * j * 0.0037]
    }
    for (let i = 0; i < 23; i++)
      for (let j = 0; j + 1 < profile.length; j++)
        b.face(strip(i, j), strip(i, j + 1), strip(i + 1, j + 1), strip(i + 1, j), j === 5 ? linen : 0x707993)
    b.bar([-0.597, 0.811, 0.43], [-0.813, 0.811, 0.285], 0.006, bronze)
    const pivot: Vec = [0.847, 0.795, 0.186]
    for (const s of signs) {
      b.bar(pivot, [0.716, 0.795, 0.186 + 0.033 * s], 0.01, ironTone, 0.001)
      b.bar(pivot, [0.938, 0.795, 0.186 - 0.069 * s], 0.009, bronze)
      b.ring(0.966, 0.795, 0.186 - 0.081 * s, 0.031, 0.007, gold, half, 12)
    }
  })
  b.group(0, 0.02, 0, 0, () => chair(b, 0.657, 1.658, -0.13, 0x996051))
}

function linenBasket(b: Bench, x: number, z: number) {
  b.group(x, 0, z, 0.014, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.262],
        [0.037, 0.274],
        [0.449, 0.347],
        [0.45, 0.325],
        [0.12, 0.274]
      ],
      0xc58444,
      20
    )
    for (let i = 0; i < 11; i++)
      b.ring(0, 0.046 + i * 0.04, 0, 0.275 + i * 0.0067, 0.013, i % 2 ? 0x996333 : 0xdeaa6b, half, 22)
    for (let i = 0; i < 16; i++) {
      const a = (i * pi) / 8
      b.bar(
        [0.27 * cos(a), 0.018, 0.27 * sin(a)],
        [0.352 * cos(a), 0.451, 0.352 * sin(a)],
        0.011,
        0x88502d,
        undefined,
        6
      )
    }
    b.cable(
      [
        [-0.328, 0.417, 0],
        [-0.306, 0.629, 0],
        [-0.134, 0.778, 0],
        [0.134, 0.778, 0],
        [0.306, 0.629, 0],
        [0.328, 0.417, 0]
      ],
      0.022,
      0xa86738,
      19
    )
    for (let i = 0; i < 4; i++)
      b.bevel(
        0.031 * cos(i * 2.36),
        0.367 + i * 0.052,
        0.034 * sin(i * 2.36),
        0.41 - i * 0.023,
        0.096,
        0.481,
        0.042,
        i === 2 ? 0x967573 : linen,
        0.317 * i,
        0.139,
        0.08
      )
  })
}

function washStand(b: Bench) {
  vanity(b, wood(0xe2c1ab))
  b.turn(
    -0.123,
    0.877,
    0.055,
    [
      [0, 0.138],
      [0.042, 0.182],
      [0.133, 0.275],
      [0.16, 0.272],
      [0.153, 0.252],
      [0.044, 0.179],
      [0.028, 0.001]
    ],
    alabaster,
    25
  )
  b.ring(-0.123, 1.031, 0.055, 0.272, 0.008, lapis, half, 25)
  b.disk(-0.123, 0.972, 0.055, 0.205, 0xa6c4c5, -half)
  vessel(b, 0.434, 0.875, 0.046, 0.112, 0.368, linen)
  b.cable(
    [
      [0.493, 1.187, 0.039],
      [0.61, 1.175, 0.043],
      [0.61, 1.011, 0.039],
      [0.514, 0.986, 0.036]
    ],
    0.016,
    lapis
  )
  for (let k = 0; k < 2; k++)
    vessel(b, -0.682 + 0.134 * k, 0.876, 0.132, 0.044, 0.152 + 0.021 * k, k ? lapis : malachite, true)
  b.box(0.711, 0.904, 0.022, 0.245, 0.055, 0.487, 0xeee6cf)
  b.box(0.711, 0.931, 0.023, 0.031, 0.003, 0.487, berry)
}

/** Wardrobe doors with raised panels and paired heart-shaped handles. */
function armoire(b: Bench) {
  const ash = wood(0xd2ab7e)
  b.box(0, 1.119, 0, 1.73, 2.195, 0.67, ash)
  b.box(0, 0.046, 0, 1.646, 0.092, 0.618, walnut)
  for (const s of signs) molding(b, 0.402 * s, 1.198, -0.336, 0.692, 1.73, walnut, 0.04, 0.019)
  b.box(0, 0.154, 0, 1.814, 0.167, 0.711, walnut)
  b.box(0, 2.202, 0, 1.797, 0.098, 0.763, walnut)
  b.bevel(0, 2.282, 0, 1.936, 0.118, 0.81, 0.036, ash)
  drawer(b, 0, 0.366, 0.352, 1.624, 0.214, ash)
  for (const s of signs) {
    b.box(0.408 * s, 1.323, 0.372, 0.779, 1.59, 0.073, walnut)
    molding(b, 0.408 * s, 1.319, 0.411, 0.711, 1.535, bronze)
    b.box(s * 0.408, 1.319, 0.421, 0.611, 1.451, 0.032, ash)
    b.cyl(s * 0.116, 1.305, 0.46, 0.038, 0.047, brass, undefined, 10, half)
    b.ring(s * 0.116, 1.271, 0.493, 0.039, 0.007, bronze, 0, 14)
    b.cable(
      [
        [s * 0.726, 2.341, 0],
        [s * 0.461, 2.394, 0],
        [s * 0.178, 2.537, 0],
        [0, 2.558, 0]
      ],
      0.044,
      walnut
    )
  }
  b.orb(0, 2.525, 0, 0.092, 0.114, 0.08, bronze)
}
export function maid(b: Bench) {
  rug(b, 0.386, 0.012, 5.352, 4.024, 2, 0, 0xffdfca)
  rug(b, -3.294, -0.063, 1.271, 5.9, 3)
  b.group(2.364, 0, -1.867, 0, () => pensionBed(b))
  b.group(-0.917, 0, -2.763, 0, () => washStand(b))
  b.group(0.846, 0, -2.659, 0.025, () => {
    table(b, 0.876, 0.679, 0.694, wood(), 1)
    lamp(b, -0.074, 0.694, -0.094, 0xc47960)
    book(b, 0.208, 0.694, 0.116, 0.306, 0.19, 0.042, 0x4c625a, -0.241)
  })
  b.group(4.318, 0, 2.081, -half, () => armoire(b))
  trunk(b, 2.364, 0.02, -0.172, 1.236, 0.592, 0.473, 0x814739)
  b.group(2.364, 0.499, -0.172, 0, () => {
    for (let i = 0; i < 3; i++)
      b.bevel(-0.125, 0.042 + i * 0.069, 0.012, 0.659, 0.074, 0.469, 0.032, i === 1 ? 0x9f7062 : linen, 0.068 * i)
    b.box(-0.161, 0.222, 0.033, 0.041, 0.033, 0.369, 0xce9987)
  })
  b.group(2.164, 0, 2.628, -2.692, () => form(b))
  mending(b)
  linenBasket(b, -1.63, 1.828)
  b.group(4.136, 0, 0.097, -half, () => {
    table(b, 0.824, 0.691, 0.836, wood())
    flowers(b, 0, 0.836, 0, 0xea91a3)
  })
  readingLight(b, 3, -4.826, 1.831, 1.99, 4.118)
  readingLight(b, 2, 1.782, 3.341, 2.014, 3.677)
  painting(b, 0, 2.347, 2.383, -3.327, 1.327, 1.094, 29)
  painting(b, 3, -4.818, 1.969, -2.128, 0.863, 0.936, 31)
  painting(b, 2, 0.304, 2.173, 3.312, 1.247, 0.967, 30)
  b.onWall(0, () =>
    b.group(-0.953, 2.635, -3.309, 0, () => {
      b.bar([-1, 0.024, 0], [1, 0.04, 0], 0.012, bronze)
      for (let i = 0; i < 5; i++)
        b.group(
          (i - 2) * 0.341,
          -0.107,
          0.021,
          0.012,
          () => {
            b.box(0, 0, 0, 0.217, 0.271, 0.014, linen)
            b.panel(0, 0.008, 0.01, 0.198, 0.202, tex([29, 31, 30, 29, 31][i], 0xc9b092))
            b.box(0, 0.121, 0.018, 0.03, 0.074, 0.018, oakTone)
          },
          0,
          ((i % 3) - 1) * 0.135
        )
    })
  )
}
const oakTone = 0x974716

/** A spare frock on a dress form. Layers of slightly rippled cloth hang from a pinched waist. */
function form(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0.005, 0.208],
      [0.042, 0.238],
      [0.092, 0.144],
      [0.131, 0.038],
      [1.074, 0.034]
    ],
    walnut
  )
  b.cyl(0, 0.119, 0, 0.078, 0.046, gold)
  const tiers = [
    [0.38, 0.317, 0.251],
    [0.405, 0.317, 0.248],
    [0.425, 0.317, 0.247],
    [0.781, 0.254, 0.213],
    [0.931, 0.208, 0.167],
    [1.115, 0.157, 0.133],
    [1.174, 0.152, 0.134],
    [1.32, 0.182, 0.161],
    [1.393, 0.216, 0.141],
    [1.465, 0.211, 0.114],
    [1.495, 0.181, 0.094],
    [1.534, 0.077, 0.069]
  ]
  const at = (i: number, j: number): Vec => {
    const angle = (i * TWO) / 48
    const [y, w, d] = tiers[j],
      fold = j < 5 ? 0.011 * cos(12 * angle) : 0.001
    return [(w + fold) * sin(angle), y, (d + fold) * cos(angle)]
  }
  for (let j = 0; j < tiers.length - 1; j++)
    for (let i = 0; i < 48; i++) {
      const color = j === 1 || j === 5 ? 0xc67e52 : j > 8 ? linen : 0x384c68
      b.face(at(i, j), at(i + 1, j), at(i + 1, j + 1), at(i, j + 1), color)
    }
  for (let i = 0; i < 6; i++)
    b.orb(0, 1.196 + i * 0.044, 0.151 + sin(i * 0.79) * 0.014, 0.012, 0.012, 0.009, brass, 7)
  b.cyl(0, 1.563, 0, 0.076, 0.065, brass, 0.064)
  b.orb(0, 1.631, 0, 0.05, 0.074, 0.051, walnut, 12)
  b.ring(0, 1.643, 0, 0.051, 0.008, gold, half, 12)
}
