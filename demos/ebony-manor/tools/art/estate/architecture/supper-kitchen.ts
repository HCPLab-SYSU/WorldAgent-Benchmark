import {
  Bench,
  type Finish,
  bronze,
  gold,
  brass,
  walnut,
  oak,
  iron,
  ink,
  ebony,
  wood,
  tex,
  fire,
  pi,
  half,
  sin,
  cos,
} from './workshop'
import {
  silver,
  pewter,
  copper,
  china,
  jug,
  bowl,
  bottle,
  stackedDishes,
  fruit,
  board,
  cobalt,
  patina,
} from './supper-service'
import { scale, wallTiles, hooks } from './supper-fixtures'
import { bread, breadSlices, rind } from './supper-bakery'
import { pantry, cellar } from './supper-pantry'
import { hutch, cupboardBase, sconce, railFrame, rosette } from './supper-joinery'

const glaze = 0x405e55,
  tin = 0xaab3ac,
  linen = 0xebe1c6

function stockpot(b: Bench, x: number, y: number, z: number, s: number, col: Finish, lid = true) {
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
          [0, 0.15],
          [0.009, 0.164],
          [0.027, 0.17],
          [0.227, 0.17],
          [0.23, 0.175],
          [0.239, 0.177],
          [0.239, 0.162],
          [0.025, 0.158],
          [0.026, 0.001],
        ],
        col,
        18,
      )
      b.cyl(0, 0.021, 0, 0.17, 0.013, bronze, 0.171, 18)
      b.ring(0, 0.234, 0, 0.17, 0.008, tin, half, 18)
      for (const sign of [-1, 1]) {
        b.cable(
          [
            [sign * 0.154, 0.143, 0.067],
            [sign * 0.22, 0.156, 0.059],
            [sign * 0.22, 0.156, -0.059],
            [sign * 0.154, 0.143, -0.067],
          ],
          0.014,
          iron,
          8,
        )
        for (const d of [-1, 1]) b.orb(sign * 0.161, 0.136, 0.061 * d, 0.014, 0.014, 0.014, gold, 7)
      }
      if (lid) {
        b.turn(
          0,
          0.241,
          0,
          [
            [0, 0.181],
            [0.018, 0.179],
            [0.036, 0.119],
            [0.054, 0.045],
            [0.056, 0],
          ],
          col,
          18,
        )
        b.cable(
          [
            [-0.049, 0.29, 0],
            [-0.035, 0.321, 0],
            [0.035, 0.321, 0],
            [0.049, 0.29, 0],
          ],
          0.012,
          ebony,
          6,
        )
      } else b.cyl(0, 0.167, 0, 0.158, 0.006, 0x7c3b21, 0.158, 14)
    },
    0,
    0,
    s,
  )
}
function skillet(b: Bench, x: number, y: number, z: number, r: number, a: number) {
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
          [0, 0.124],
          [0.018, 0.138],
          [0.057, 0.158],
          [0.061, 0.145],
          [0.014, 0.11],
          [0.014, 0],
        ],
        copper,
        18,
      )
      b.ring(0, 0.057, 0, 0.151, 0.008, bronze, half, 18)
      b.cyl(0, 0.019, 0, 0.11, 0.011, 0x68301b, 0.11, 18)
      b.bar([0, 0.031, -0.137], [0, 0.054, -0.397], 0.018, bronze, 0.021)
      b.bar([0, 0.044, -0.243], [0, 0.061, -0.422], 0.019, walnut, 0.024)
      b.ring(0, 0.062, -0.446, 0.029, 0.008, bronze, half, 10)
    },
    half,
    a,
    r,
  )
}
function crock(b: Bench, x: number, y: number, z: number, r: number, h: number, c: Finish) {
  b.turn(
    x,
    y,
    z,
    [
      [0, 0.81 * r],
      [0.017, 0.93 * r],
      [h * 0.78, r],
      [h * 0.874, r * 0.722],
      [h * 0.891, r * 0.77],
      [h * 0.929, r * 0.794],
      [h * 0.931, 0.7 * r],
    ],
    c,
    10,
  )
  b.cyl(x, y + h * 0.975, z, 0.815 * r, 0.087 * h, wood(0xd3ba9e), r * 0.76, 10)
  b.cyl(x, y + h * 0.549, z, r * 0.992, h * 0.194, china, r, 10)
  b.panel(x, y + h * 0.55, z + r * 1.01, r * 0.701, h * 0.092, 0x873628)
}
function handle(b: Bench, x: number, y: number, z: number, w: number) {
  b.bar([x - w / 2, y, z + 0.047], [x + w / 2, y, z + 0.047], 0.016, brass, 0.016, 8)
  for (const end of [-1, 1]) {
    b.cyl(x + end * (w / 2 - 0.023), y, z + 0.021, 0.013, 0.059, bronze, 0.013, 8, half)
    b.cyl(x + (end * w) / 2, y, z + 0.046, 0.021, 0.043, gold, 0.022, 8, half)
  }
}

/** Painted iron six-burner range, oven, warming cabinets, hood and flue. */
function range(b: Bench) {
  for (const side of [-1, 1]) {
    for (const f of [-1, 1]) b.cyl(1.037 * side, 0.088, 0.376 * f, 0.074, 0.176, iron, 0.046, 9)
    b.box(1.175 * side, 0.674, -0.118, 0.068, 1.106, 1.176, ink)
    b.box(1.192 * side, 0.663, -0.124, 0.046, 1.089, 1.16, iron)
  }
  b.bevel(0, 0.538, 0, 2.366, 0.876, 1.032, 0.045, 0x282d32)
  b.box(0, 0.181, 0, 2.39, 0.03, 1.049, bronze)
  b.bevel(0, 0.98, 0, 2.489, 0.099, 1.115, 0.032, iron)
  b.box(0, 0.929, 0, 2.476, 0.043, 1.103, gold)
  b.box(0, 0.906, 0, 2.403, 0.021, 1.079, bronze)
  b.box(0, 1.118, -0.494, 2.443, 0.182, 0.111, iron)
  for (let i = -1; i <= 1; i++)
    for (const side of [-1, 1]) {
      b.cyl(i * 0.757, 1.04, side * 0.243, 0.221, 0.024, 0x14171c, 0.22, 20)
      b.ring(i * 0.757, 1.059, side * 0.243, 0.16, 0.011, 0x454349, half, 20)
      b.cyl(i * 0.757, 1.053, side * 0.243, 0.118, 0.014, iron, 0.116, 20)
    }
  for (let i = -1; i <= 1; i++) {
    const x = i * 0.761
    b.group(x, 0, 0.545, 0, () => {
      b.bevel(0, 0.528, 0, 0.734, 0.583, 0.09, 0.043, glaze)
      railFrame(b, 0, 0.538, 0.045, 0.687, 0.519, 0.019, bronze, 0.032)
      b.bevel(0, 0.489, 0.045, 0.592, 0.347, 0.051, 0.016, ink)
      if (i === -1) {
        // Firebox is an independent source, not an electric fixture.
        b.panel(0, 0.482, 0.074, 0.516, 0.244, 0x9a2b19)
        for (let j = -4; j <= 4; j++) {
          b.orb(
            j * 0.056,
            0.447,
            0.08,
            0.039,
            0.075 + 0.042 * cos(j * 5),
            0.007,
            fire,
            7,
            0,
            0,
            0.21 * sin(j),
          )
        }
        b.light('fire', 0, 0.465, 0.156, 1.34, 0.131)
        for (let j = -4; j <= 4; j++) b.box(j * 0.056, 0.471, 0.095, 0.017, 0.315, 0.019, iron)
      } else {
        b.panel(0, 0.489, 0.074, 0.53, 0.294, 0x242328)
        b.cyl(0, 0.494, 0.096, 0.088, 0.036, gold, 0.093, 12, half)
        b.cyl(0, 0.494, 0.117, 0.076, 0.013, copper, 0.076, 12, half)
        rosette(b, 0, 0.494, 0.127, 0.124)
      }
      handle(b, 0, 0.727, 0.047, 0.286)
      for (const p of [-1, 1]) {
        b.cyl(p * 0.237, 0.863, 0.034, 0.041, 0.06, bronze, 0.036, 9, half)
        b.cyl(p * 0.237, 0.863, 0.071, 0.019, 0.011, brass, 0.019, 9, half)
      }
    })
  }
  stockpot(b, -0.772, 1.064, 0.17, 1.17, copper, false)
  b.bar([-0.821, 1.284, 0.173], [-0.66, 1.635, 0.238], 0.013, wood(), 0.016)
  stockpot(b, 0.761, 1.065, -0.15, 0.976, 0xa25f39)
  stockpot(b, -0.035, 1.066, -0.273, 0.938, tin)
}
// The upper flue is mounted to the cutaway wall, above the visible range.
function hood(b: Bench) {
  b.box(0, 3.29, -0.166, 1.11, 1.02, 0.567, 0x363a3d)
  b.box(0, 3.292, -0.166, 1.124, 0.068, 0.579, bronze)
  b.box(0, 2.217, -0.087, 2.591, 0.163, 1.246, 0x2a3f3e)
  b.box(0, 2.274, -0.087, 2.608, 0.044, 1.277, bronze)
  b.box(0, 2.144, -0.087, 2.613, 0.017, 1.269, brass)
  b.face(
    [-1.286, 2.29, 0.523],
    [1.286, 2.29, 0.523],
    [0.59, 2.902, 0.154],
    [-0.59, 2.902, 0.154],
    copper,
  )
  b.face(
    [1.286, 2.29, -0.628],
    [-1.286, 2.29, -0.628],
    [-0.59, 2.902, -0.49],
    [0.59, 2.902, -0.49],
    0x883c26,
  )
  for (const side of [-1, 1]) {
    const x = 1.286 * side,
      t = 0.59 * side
    b.face([x, 2.29, 0.523], [x, 2.29, -0.628], [t, 2.902, -0.49], [t, 2.902, 0.154], 0x994824)
    for (const f of [0.15, 0.696, 1]) {
      b.bar([x * f, 2.293, 0.527], [t * f, 2.901, 0.153], 0.015, bronze)
    }
    b.cable(
      [
        [x * 0.878, 2.168, -0.511],
        [x * 0.878, 1.971, -0.406],
        [x * 0.878, 1.755, -0.456],
        [x * 0.878, 1.731, -0.539],
      ],
      0.019,
      bronze,
    )
  }
  b.box(0, 2.92, -0.169, 1.228, 0.069, 0.683, gold)
  b.box(0, 2.99, -0.169, 1.201, 0.057, 0.66, iron)
  b.bar([-1.107, 1.945, -0.384], [1.107, 1.945, -0.384], 0.025, brass, 0.025, 10)
  for (const k of [-1, 1]) b.bar([k * 1.037, 1.944, -0.388], [k * 1.037, 2.183, -0.388], 0.021, bronze)
  for (let k = -2; k <= 2; k++) {
    const x = k * 0.424,
      s = k % 2 ? 1.129 : 0.856
    b.cable(
      [
        [x, 1.981, -0.384],
        [x, 1.932, -0.323],
        [x, 1.873, -0.275],
      ],
      0.009,
      bronze,
      5,
    )
    skillet(b, x, 1.885 - s * 0.446, -0.331, s, 0)
  }
}
function sink(b: Bench) {
  cupboardBase(b, 2.941, 0.677, 4, true)
  b.bevel(-0.186, 0.982, 0.014, 1.101, 0.056, 0.679, 0.021, china)
  for (const d of [-1, 1]) {
    b.bevel(-0.186, 1.054, 0.014 + d * 0.298, 1.097, 0.146, 0.081, 0.024, china)
    b.bevel(-0.186 + d * 0.51, 1.054, 0.014, 0.076, 0.145, 0.544, 0.023, china)
  }
  b.tile(-0.186, 1.013, 0.014, 0.951, 0.526, 0x97a297)
  b.disk(-0.435, 1.016, 0.073, 0.057, iron, -half, 12)
  b.disk(-0.435, 1.019, 0.073, 0.035, pewter, -half, 8)
  b.cable(
    [
      [-0.245, 1.068, -0.275],
      [-0.245, 1.477, -0.268],
      [-0.245, 1.548, -0.064],
      [-0.245, 1.409, 0.026],
    ],
    0.023,
    bronze,
    16,
  )
  b.cyl(-0.245, 1.422, 0.024, 0.031, 0.044, gold, 0.035)
  for (const s of [-1, 1]) {
    const x = s * 0.203 - 0.245
    b.cyl(x, 1.151, -0.26, 0.036, 0.135, gold, 0.024, 10)
    b.bar([x - 0.052, 1.224, -0.26], [x + 0.052, 1.224, -0.26], 0.009, brass)
    b.bar([x, 1.224, -0.311], [x, 1.224, -0.21], 0.009, brass)
    b.orb(x, 1.227, -0.26, 0.019, 0.014, 0.019, china, 7)
  }
  // 沥水架的横档直接落在台面上，盘沿坐在下方两道细木条之间。
  for (const d of [-1, 1]) {
    b.box(0.921, 1.005, d * 0.216, 0.837, 0.05, 0.049, walnut)
    b.box(0.921, 0.99, 0.038 + d * 0.048, 0.837, 0.02, 0.021, oak)
  }
  for (let i = 0; i <= 5; i++) {
    const x = 0.527 + i * 0.147
    b.box(x, 1.017, 0, 0.019, 0.028, 0.415, wood())
    for (const s of [-1, 1]) b.cyl(x, 1.09, s * 0.086, 0.011, 0.132, oak, 0.009, 6)
    if (i === 5) break
    b.cyl(0.612 + i * 0.147, 1.147, 0.038, 0.142, 0.029, china, 0.155, 16, 0, half - 0.227)
    b.cyl(0.591 + i * 0.147, 1.15, 0.036, 0.127, 0.011, cobalt, 0.127, 16, 0, half - 0.227)
  }
  // 手巾越过抽屉把手再垂下，避免嵌进柜门。
  b.box(-1.053, 0.991, 0.076, 0.28, 0.022, 0.702, 0xa1ada6)
  b.box(-1.053, 0.777, 0.43, 0.28, 0.446, 0.025, 0xa1ada6)
  for (const y of [0.593, 0.633]) b.box(-1.053, y, 0.444, 0.28, 0.014, 0.008, 0x436967)
}
function rollingPin(b: Bench) {
  b.group(0, 0.054, 0, 0, () => {
    b.turn(0, 0, 0, [
      [-0.228, 0.013], [-0.222, 0.046], [-0.209, 0.054],
      [0.209, 0.054], [0.222, 0.046], [0.228, 0.013],
    ], wood(0xffdfa8, 2, 1), 16)
    for (const s of [-1, 1]) {
      b.cyl(0, 0.185 * s, 0, 0.0545, 0.008, walnut, 0.0545, 16)
      b.cyl(0, 0.231 * s, 0, 0.022, 0.018, bronze, 0.022, 10)
      b.group(0, 0.238 * s, 0, 0, () => {
        b.turn(0, 0, 0, [
          [0, 0.013], [0.013, 0.024], [0.027, 0.021], [0.08, 0.028], [0.106, 0.023], [0.113, 0],
        ], walnut, 10)
      }, s < 0 ? pi : 0)
    }
  }, 0, half)
}

// 下端松开，纵条、锁边和流苏共用同一条轮廓。
function workTowel(b: Bench) {
  b.box(0, 0.949, 0.169, 0.399, 0.012, 0.856, linen)
  for (const s of [-1, 1]) b.tile(0.125 * s, 0.956, 0.169, 0.016, 0.856, patina)
  const point = (u: number, v: number): [number, number, number] => [
    (0.2 + 0.013 * v) * u,
    0.955 - v * (0.546 + 0.017 * sin(2.5 * u)),
    0.596 + v * (0.077 + 0.028 * sin(10.3 * u + v)),
  ]
  for (let i = -16; i < 16; i++) {
    const a = i / 16, c = a + 1 / 16
    for (const [t, end] of [[0, 0.25], [0.25, 0.9], [0.9, 0.93], [0.93, 1]]) {
      b.face(point(a, t), point(a, end), point(c, end), point(c, t),
        i === -11 || i === 10 || t === 0.9 ? patina : linen)
    }
    if (i % 2 === 0) {
      const [x, y, z] = point(a, 1)
      b.box(x, y - 0.016, z, 0.009, 0.036 + 0.006 * cos(i), 0.007, linen)
    }
  }
}

function butcherBlock(b: Bench) {
  const width = 3.92,
    depth = 1.19
  for (const side of [-1, 1])
    for (const d of [-1, 1]) {
      const x = 1.78 * side,
        z = 0.457 * d
      b.turn(
        x,
        0,
        z,
        [
          [0, 0.079],
          [0.04, 0.085],
          [0.071, 0.069],
          [0.147, 0.087],
          [0.24, 0.061],
          [0.535, 0.075],
          [0.568, 0.093],
          [0.61, 0.073],
          [0.66, 0.09],
          [0.84, 0.09],
        ],
        wood(0xf4c8ae),
        10,
      )
    }
  // 两边都能操作的备餐台，层板由贯穿腿柱的横枨承托。
  for (const s of [-1, 1]) {
    b.box(1.78 * s, 0.141, 0, 0.109, 0.071, 1.038, walnut)
    b.box(0, 0.145, 0.457 * s, 3.562, 0.063, 0.064, walnut)
    b.box(1.78 * s, 0.729, 0, 0.114, 0.211, 1.024, wood(0xe1c498))
    b.box(0, 0.729, 0.457 * s, 3.58, 0.211, 0.111, wood(0xe1c498))
    for (const d of [-1, 1]) {
      b.cyl(1.78 * s, 0.052, 0.457 * d, 0.083, 0.027, bronze, 0.08, 10)
      b.cyl(1.78 * s, 0.729, 0.549 * d, 0.019, 0.021, bronze, 0.015, 6, half)
    }
  }
  for (let i = -2; i <= 2; i++) b.box(0, 0.209, i * 0.189, width - 0.118, 0.069, 0.179, wood(0xd29872))
  for (let j = -2; j <= 2; j++) {
    b.bevel(0, 0.878, j * 0.239, width, 0.129, 0.238, 0.009, wood(j % 2 ? 0xffe6b9 : 0xfff6dd, 2, 1))
    b.box(j * 0.679, 0.723, 0, 0.636, 0.153, 0.837, walnut)
    for (const side of [0, pi]) b.group(j * 0.679, 0.721, 0, side, () => {
      b.box(0, 0, 0.526, 0.655, 0.181, 0.041, oak)
      handle(b, 0, 0.025, 0.546, 0.194)
    })
  }
  for (let i = -2; i <= 1; i++) {
    b.group(0.739 * i, 0.244, 0.024, 0.014 * i, () => {
      if (i === 0) stackedDishes(b, 0, 0, 0.025, 8, 0.194)
      else if (i === -2) bowl(b, false)
      else stockpot(b, 0, 0, 0, 1, i === -1 ? iron : copper)
    })
  }
  b.group(1.029, 0, 0, 0, () => workTowel(b))
  const ht = 0.943
  b.group(-0.879, ht, -0.434, -0.108, () => rollingPin(b))
  b.group(0.263, ht, 0.171, 0.055, () => {
    board(b, 0.804, 0.474)
    // 案板上沿木纹的切痕和面包屑分布在切口附近。
    for (let i = 0; i < 22; i++)
      b.tile(-0.036 + 0.064 * sin(i * 2.39), 0.036, 0.044 + 0.03 * cos(i),
        0.0012, 0.125 + 0.095 * sin(i), i % 3 ? 0x7f462e : 0x935b37, 0.26 * sin(i * 7))
    b.group(-0.135, 0.036, 0.03, 0.074, () => bread(b, true))
    b.group(0.015, 0.036, 0.038, -0.115, () => breadSlices(b))
    for (let i = 0; i < 28; i++)
      b.orb(
        -0.034 + 0.157 * sin(i * 2.39),
        0.038,
        0.14 + 0.067 * cos(i * 1.72),
        0.004 + 0.002 * sin(i),
        0.0026,
        0.003,
        rind(i % 2 ? 0xe2a665 : 0xffdeb8),
        5,
      )
    b.group(0.106, 0.036, -0.144, 0.122, () => {
      b.bevel(0.188, 0.014, 0, 0.167, 0.027, 0.037, 0.011, ebony)
      b.box(-0.009, 0.011, 0, 0.218, 0.006, 0.052, silver)
      b.face([-0.118, 0.014, -0.026], [-0.167, 0.012, -0.026],
        [-0.144, 0.014, 0.012], [-0.118, 0.014, 0.026], silver)
      b.face([-0.118, 0.014, 0.026], [-0.095, 0.009, 0.036],
        [0.097, 0.009, 0.036], [0.097, 0.014, 0.026], china)
      b.box(0.102, 0.015, 0, 0.016, 0.03, 0.047, gold)
      for (const x of [0.143, 0.202, 0.244]) b.cyl(x, 0.027, 0, 0.004, 0.003, silver, 0.004, 7)
    })
  })
  b.group(-1.417, ht, 0.072, 0, () => fruit(b, true))
  b.group(1.038, ht + 0.014, 0.012, 0.39, () => jug(b))
  b.group(-0.581, ht, -0.04, -0.29, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.115],
        [0.041, 0.158],
        [0.182, 0.24],
        [0.19, 0.241],
        [0.19, 0.211],
        [0.039, 0.108],
        [0.037, 0],
      ],
      0x1c6159,
      22,
    )
    b.turn(0, 0, 0, [[0.133, 0.215], [0.148, 0.224]], linen, 22)
    b.ring(0, 0.186, 0, 0.235, 0.012, linen, half, 22)
    for (let i = 0; i < 11; i++) {
      const a = i * 2.399
      b.orb(
        0.142 * sin(a),
        0.119 + 0.028 * (i % 3),
        0.117 * cos(a),
        0.041,
        0.051,
        0.041,
        rind(i % 2 ? 0xfad5a9 : 0xffedcd),
        12,
        a,
        0.714,
      )
    }
    b.orb(0, 0.118, 0, 0.041, 0.051, 0.041, rind(0xe0b58d), 12)
  })
  for (let i = 0; i < 3; i++)
    b.group(1.302 + i * 0.125, ht, -0.08 + 0.18 * i, 1.175 + 0.22 * i, () => {
      b.bar([0, 0.032, 0.169], [0, 0.038, -0.077], 0.009, 0xd26521, 0.039, 9)
      for (let k = -1; k <= 1; k++)
        b.orb(k * 0.04, 0.075, -0.171, 0.026, 0.022, 0.124, 0x4b772c, 6, k * -0.51, 0.223)
    })
  bottle(b, -1.797, ht, -0.26, 2)
  bottle(b, 0.397, ht, -0.396, 0)
  crock(b, -0.086, ht, -0.373, 0.079, 0.156, glaze)
  crock(b, -0.274, ht, -0.315, 0.067, 0.19, 0xaf623b)
}

/** The main stove alcove faces the preparation table. Keep both walking axes clear:
 * the kitchen to gallery crossing at z=2, and the scullery route at x=-3.2. */
export function kitchen(b: Bench) {
  b.box(0.672, 0.006, 0.579, 4.233, 0.011, 1.216, 0x66361d)
  b.tile(0.672, 0.012, 0.579, 4.233, 1.216, tex(3, 0xcdbe9c))
  b.group(0, 0, -3.215, 0, () => b.replaceable('03-range',()=>range(b)))
  b.onWall(0, () => {
    b.group(0, 0, -3.215, 0, () => hood(b))
    b.group(0, 0, -4, 0, () => wallTiles(b))
  })
  b.group(-2.982, 0, -3.408, 0, () => sink(b))
  b.group(2.995, 0, -3.408, 0, () => {
    cupboardBase(b, 2.932, 0.685, 4, true)
    b.group(0.325, 0.984, 0.01, 0.11, () => scale(b))
    b.group(-0.467, 0.983, 0.024, 0.219, () => bowl(b, false))
    b.group(-0.467, 1.049, 0.021, 0.462, () => bread(b), 0, 0, 0.958)
    bottle(b, -1.167, 0.983, -0.107, 0)
    for (let i = 0; i < 3; i++)
      crock(
        b,
        0.91 + i * 0.152,
        0.985,
        i % 2 ? 0.089 : -0.048,
        0.087,
        0.267 - i * 0.022,
        i % 2 ? cobalt : china,
      )
  })
  b.group(0.771, 0, -0.805, 0, () => butcherBlock(b))
  b.group(-4.41, 0, -1.063, half, () => {
    hutch(b, true)
    stackedDishes(b, 0.592, 0.992, 0.128, 4)
    stackedDishes(b, 0.948, 0.992, 0.128, 3)
    b.group(-0.592, 0.985, 0.082, 0.036, () => jug(b, patina))
    crock(b, -0.08, 0.993, 0.082, 0.132, 0.282, copper)
  })
  b.group(4.493, 0, -1.017, -half, () => pantry(b))
  b.group(3.653, 0, 3.379, pi, () => cellar(b))
  b.group(-0.383, 0, 3.384, pi, () => {
    cupboardBase(b, 3.108, 0.672, 4, true)
    stackedDishes(b, -1.192, 0.989, 0.054, 4)
    b.group(0.97, 0.99, 0, -0.31, () => board(b, 0.531, 0.367))
    b.group(0.935, 1.025, 0, 0.41, () => bread(b), 0, 0, 0.847)
    crock(b, 0.126, 0.989, 0.053, 0.14, 0.364, 0xb7642c)
    crock(b, 0.496, 0.989, -0.034, 0.096, 0.267, 0x855d3e)
    for (let j = 0; j < 6; j++) {
      const t = j * 2.39
      b.bar([0.127, 0.989, 0.052], [0.126 + sin(t) * 0.182, 1.494, 0.053 + cos(t) * 0.144], 0.011, oak)
      b.orb(0.126 + sin(t) * 0.182, 1.494, 0.053 + cos(t) * 0.144, 0.036, 0.068, 0.017, wood(), 7, t)
    }
  })
  b.onWall(2, () =>
    b.group(-0.383, 0, 4, pi, () => {
      b.box(0, 2.29, 0.285, 3.079, 0.081, 0.326, wood())
      b.bar([-1.51, 2.08, 0.318], [1.518, 2.08, 0.318], 0.024, gold)
      for (let i = 0; i < 4; i++) {
        const x = -1.067 + i * 0.656
        b.cable(
          [
            [x, 2.113, 0.313],
            [x, 2.054, 0.396],
            [x, 2.018, 0.448],
          ],
          0.009,
          bronze,
          5,
        )
        skillet(b, x, 2.023 - 0.431, 0.387, 0.966, 0)
        crock(b, x, 2.335, 0.294, 0.089, 0.225, i % 2 ? 0x914222 : glaze)
        crock(b, x + 0.208, 2.335, 0.289, 0.081, 0.197, i % 2 ? glaze : 0xbf855d)
      }
      for (const sign of [-1, 1]) {
        b.bar([1.366 * sign, 2.29, 0.415], [1.366 * sign, 1.965, 0.158], 0.014, bronze)
        b.bar([1.366 * sign, 2.079, 0.318], [1.366 * sign, 2.081, 0.148], 0.018, bronze)
      }
    }),
  )
  b.onWall(3, () => b.group(-5, 0, 0, half, () => sconce(b, -0.615, 2.274)))
  b.onWall(1, () => b.group(5, 0, 0, -half, () => sconce(b, 0.773, 2.77)))
  b.onWall(2, () => b.group(2.98, 0, 4, pi, () => hooks(b)))
}
