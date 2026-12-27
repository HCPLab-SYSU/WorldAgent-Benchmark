/** The visiting trader. Silk-curtained tester, specimen luggage, china service
 * and a drinks cart on casters. The middle and north-west aisle remain open.
 */
import { Bench, pi, half, cos, sin, bronze, brass, gold, ivory, ink, mahog, walnut, wood, tex } from './workshop'
import {
  readingLight,
  coatStand,
  alabaster,
  berry,
  malachite,
  signs,
  chair,
  rug,
  table,
  molding,
  vessel,
  flowers,
  painting,
  lamp,
  trunk,
  book
} from './suites-craft'
import { stateBed, vanity } from './suites-bedding'
const rosewood = wood(0xa76653)
const blue = 0x21425c
const plush = 0x7d293c

function trolley(b: Bench) {
  for (const s of signs)
    for (const j of signs) {
      b.group(s * 0.48, 0, j * 0.255, half, () => {
        b.ring(0, 0.107, 0, 0.092, 0.016, ink, 0, 17)
        b.ring(0, 0.107, 0, 0.079, 0.007, gold, 0, 15)
        for (let i = 0; i < 4; i++)
          b.bar(
            [0, 0.107, 0],
            [0.084 * cos(i * half), 0.107 + 0.084 * sin(i * half), 0],
            0.009,
            brass,
            undefined,
            6
          )
        b.cyl(0, 0.107, 0, 0.027, 0.065, bronze, undefined, 8, half)
      })
      b.cyl(s * 0.454, 0.456, j * 0.265, 0.022, 0.785, brass, undefined, 9)
      b.orb(s * 0.454, 0.91, j * 0.265, 0.033, 0.033, 0.033, gold, 8)
    }
  for (const y of [0.234, 0.819]) {
    b.bevel(0, y, 0, 1.026, 0.045, 0.584, 0.018, rosewood)
    b.tile(0, y + 0.024, 0, 0.883, 0.456, 0x39242a)
    for (const s of signs) {
      b.bar([0.454 * s, y + 0.08, -0.265], [0.454 * s, y + 0.08, 0.265], 0.012, gold)
      b.bar([-0.454, y + 0.08, 0.265 * s], [0.454, y + 0.08, 0.265 * s], 0.012, gold)
    }
  }
  b.cable(
    [
      [-0.46, 0.89, -0.264],
      [-0.645, 1.029, -0.259],
      [-0.651, 1.046, 0.251],
      [-0.46, 0.882, 0.265]
    ],
    0.018,
    gold
  )
  for (let i = 0; i < 5; i++)
    vessel(
      b,
      -0.31 + 0.161 * i,
      0.261,
      0.086,
      i % 2 ? 0.06 : 0.063,
      0.328 + i * 0.016,
      [0x234230, 0x584129, 0x612626, 0x18332e, 0x354332][i],
      true
    )
  vessel(b, 0.186, 0.84, -0.071, 0.096, 0.334, 0xa27643)
  vessel(b, -0.102, 0.84, -0.081, 0.082, 0.341, 0x345342, true)
  for (let j = 0; j < 4; j++) {
    const x = 0.341 - j * 0.217
    b.cyl(x, 0.864, 0.136, 0.053, 0.021, ivory, undefined, 14)
    b.cyl(x, 0.901, 0.136, 0.008, 0.089, brass)
    b.turn(
      x,
      0.929,
      0.136,
      [
        [0, 0.022],
        [0.034, 0.047],
        [0.094, 0.051],
        [0.103, 0.055],
        [0.102, 0.049],
        [0.048, 0.038]
      ],
      0xc3a97d
    )
    b.disk(x, 1.012, 0.136, 0.047, berry)
  }
}

function teaTable(b: Bench) {
  for (let i = 0; i < 4; i++) {
    const a = i * half
    b.cable(
      [
        [0, 0.332, 0],
        [0.198 * cos(a), 0.177, 0.198 * sin(a)],
        [0.401 * cos(a), 0.134, 0.401 * sin(a)],
        [0.47 * cos(a), 0.061, 0.47 * sin(a)]
      ],
      0.042,
      mahog
    )
    b.orb(0.463 * cos(a), 0.051, 0.463 * sin(a), 0.064, 0.052, 0.061, gold, 7)
  }
  b.turn(
    0,
    0,
    0,
    [
      [0.125, 0.062],
      [0.205, 0.11],
      [0.264, 0.119],
      [0.375, 0.073],
      [0.414, 0.096],
      [0.456, 0.057],
      [0.591, 0.04],
      [0.667, 0.137],
      [0.69, 0.222]
    ],
    rosewood
  )
  b.cyl(0, 0.713, 0, 0.645, 0.082, rosewood, 0.661, 32)
  b.ring(0, 0.739, 0, 0.658, 0.011, gold, half, 32)
  b.ring(0, 0.756, 0, 0.566, 0.009, brass, half)
  b.disk(0, 0.759, 0, 0.395, tex(14), -half, 40)
  b.group(-0.144, 0.762, -0.096, 0.27, () => {
    vessel(b, 0, 0, 0, 0.147, 0.288, alabaster)
    b.cyl(0, 0.291, 0, 0.096, 0.041, ivory, 0.034)
    b.orb(0, 0.338, 0, 0.027, 0.024, 0.027, gold, 8)
    b.cable(
      [
        [-0.069, 0.232, 0],
        [-0.189, 0.228, 0],
        [-0.201, 0.099, 0],
        [-0.107, 0.086, 0]
      ],
      0.015,
      alabaster
    )
    b.bar([0.098, 0.1, 0], [0.211, 0.18, 0], 0.051, alabaster, 0.036)
    b.bar([0.211, 0.18, 0], [0.247, 0.247, 0], 0.036, alabaster, 0.024)
    b.cyl(0.243, 0.246, 0, 0.031, 0.019, gold, undefined, 11)
  })
  // 两只杯柄朝向各自的座椅，壶嘴和后杯碟之间留出倒茶空间。
  for (const [x, z, yaw] of [[0.363, -0.118, -0.76], [-0.226, 0.318, pi + 0.24]]) {
    b.group(x, 0.755, z, yaw, () => {
      b.turn(0, 0, 0, [[0, 0.078], [0.007, 0.083], [0.022, 0.133], [0.032, 0.14],
        [0.034, 0.132], [0.016, 0.079], [0.016, 0]], alabaster, 22)
      b.ring(0, 0.033, 0, 0.136, 0.004, gold, half, 22)
      b.turn(0, 0.016, 0, [[0, 0.042], [0.011, 0.043], [0.02, 0.061], [0.047, 0.073],
        [0.102, 0.084], [0.101, 0.078], [0.054, 0.067], [0.022, 0]], ivory, 20)
      b.disk(0, 0.107, 0, 0.077, walnut, -half, 20)
      b.ring(0, 0.117, 0, 0.081, 0.003, gold, half, 20)
      b.ring(0.093, 0.08, 0, 0.031, 0.009, ivy, 0, 14)
    })
  }
}

const ivy = 0xf8e4bf

// 将最上层的皮箱翻开为随身陈列匣。上盖夹布样，底层留有分隔和未填满的槽位。
function sampleCase(b: Bench) {
  const hide = 0x9c502e
  const lining = 0x44252b
  const dyes = [0x255765, 0x843e44, 0xae7542, 0x355141, 0x69425c]
  b.bevel(0, 0.023, 0, 0.883, 0.046, 0.508, 0.016, hide)
  b.box(0, 0.047, 0, 0.849, 0.014, 0.481, lining)
  for (const s of signs) {
    b.box(0, 0.084, 0.243 * s, 0.878, 0.113, 0.023, hide)
    b.box(0.428 * s, 0.084, 0, 0.025, 0.113, 0.485, hide)
    b.box(0, 0.141, s * 0.241, 0.868, 0.007, 0.022, bronze)
    b.box(s * 0.429, 0.141, 0, 0.023, 0.007, 0.495, bronze)
    b.box(s * 0.299, 0.101, 0.258, 0.063, 0.073, 0.012, bronze)
    b.box(s * 0.299, 0.13, 0.267, 0.031, 0.051, 0.009, gold)
    b.cyl(s * 0.271, 0.141, -0.244, 0.016, 0.104, gold, undefined, 10, 0, half)
    b.box(s * 0.113, 0.091, 0.262, 0.046, 0.032, 0.016, bronze)
    b.bar([s * 0.409, 0.125, -0.044], [s * 0.409, 0.337, -0.277], 0.008, gold, undefined, 6)
  }
  b.cable([[-0.113, 0.091, 0.266], [-0.078, 0.063, 0.324], [0.078, 0.063, 0.324], [0.113, 0.091, 0.266]], 0.014, mahog)
  b.group(0, 0.142, -0.242, 0, () => {
    b.bevel(0, 0.25, -0.019, 0.882, 0.499, 0.042, 0.014, hide)
    b.box(0, 0.25, 0.003, 0.831, 0.459, 0.012, lining)
    molding(b, 0, 0.252, 0.016, 0.854, 0.474, bronze, 0.016, 0.027)
    for (let i = 0; i < 5; i++) {
      const x = (i - 2) * 0.155
      b.group(x, 0.377, 0.019, 0, () => {
        b.box(0, -0.117, 0, 0.14, 0.332, 0.011, dyes[i])
        b.panel(0, -0.096, 0.007, 0.132, 0.262, tex([6, 5, 4, 7, 5][i], 0xf5dba7))
        b.box(0, 0.043, 0.007, 0.078, 0.021, 0.017, gold)
        for (let j = -5; j <= 5; j++)
          b.box(j * 0.012, -0.289, 0, 0.008, 0.018 + 0.006 * sin(j * 2.14 + i), 0.004, dyes[i])
      }, 0, i === 0 ? 0.052 : -0.014 * (i % 3))
    }
    b.box(0, 0.419, 0.01, 0.798, 0.026, 0.018, walnut)
  }, -0.192)
  for (let j = 0; j < 4; j++) b.box(-0.271 + j * 0.145, 0.087, 0, 0.012, 0.084, 0.462, walnut)
  for (let j = 0; j < 4; j++) {
    const x = -0.344 + j * 0.145
    const d = 0.344 + 0.017 * j
    b.cyl(x, 0.116, 0, 0.062, d, dyes[3 - j], undefined, 16, half)
    b.cyl(x, 0.116, -0.034, 0.064, 0.039, ivory, undefined, 16, half)
    b.cyl(x, 0.116, 0, 0.019, d + 0.023, bronze, undefined, 10, half)
  }
  for (let i = 0; i < 4; i++)
    b.bevel(0.295, 0.07 + 0.031 * i, -0.047, 0.192, 0.033, 0.295, 0.015, dyes[4 - i], (i - 2) * 0.044)
}

function luggageStand(b: Bench) {
  b.group(0.009, 0, -0.185, -0.141, () => {
    trunk(b, 0, 0, 0, 1.489, 0.882, 0.53, 0x734129)
    trunk(b, -0.084, 0.537, 0.008, 1.152, 0.698, 0.332, malachite, 0.092)
    b.group(-0.074, 0.876, 0.008, -0.108, () => sampleCase(b))
  })
  b.group(0.419, 0, 0.738, 0.493, () => {
    b.cyl(0, 0.226, 0, 0.327, 0.452, 0x956a52)
    b.cyl(0, 0.485, 0, 0.341, 0.105, ivory)
    for (const h of [0.063, 0.465, 0.528]) b.ring(0, h, 0, h < 0.1 ? 0.326 : 0.34, 0.009, bronze, half)
    for (const s of signs) {
      b.box(s * 0.183, 0.542, 0, 0.082, 0.016, 0.055, bronze)
      b.cyl(s * 0.182, 0.554, 0, 0.013, 0.068, gold, undefined, 10, half)
    }
    b.cable(
      [
        [-0.183, 0.551, 0],
        [-0.141, 0.643, 0.023],
        [0.141, 0.643, 0.023],
        [0.183, 0.551, 0]
      ],
      0.022,
      walnut
    )
    b.box(0, 0.31, 0.332, 0.126, 0.125, 0.027, gold)
    b.box(0, 0.31, 0.351, 0.119, 0.081, 0.017, ink)
  })
}

/** A carved folding screen with three gilded panels in a shallow zig-zag. */
function screen(b: Bench) {
  const tilt = 0.409
  const step = 0.626 * cos(tilt)
  for (let i = 0; i < 3; i++)
    b.group((i - 1) * step, 0, 0, i === 1 ? -tilt : tilt, () => {
      b.box(0, 1.019, 0, 0.615, 1.873, 0.061, mahog)
      for (const s of signs) {
        b.box(0.265 * s, 0.958, 0, 0.056, 1.916, 0.076, bronze)
        b.panel(0, 1.068, 0.033 * s, 0.49, 1.521, tex(4), s < 0 ? pi : 0)
        b.box(0.265 * s, 0.043, 0, 0.079, 0.086, 0.121, walnut)
        for (const u of signs) {
          b.box(u * 0.226, 1.066, s * 0.039, 0.011, 1.493, 0.013, gold)
          for (const y of [0.415, 1.712])
            b.box(u * 0.181, y, s * 0.043, 0.012, 0.131, 0.014, gold, 0, 0, u * (y < 1 ? -1 : 1) * 0.785)
        }
        b.orb(0.272 * s, 1.978, 0, 0.043, 0.074, 0.043, gold, 9)
      }
      b.orb(0, 1.959, 0, 0.236, 0.094, 0.045, walnut, 12)
      b.box(0, 0.281, 0, 0.615, 0.041, 0.079, gold)
      b.box(0, 1.844, 0, 0.615, 0.031, 0.078, gold)
    })
  for (const s of signs)
    for (const y of [0.342, 1.046, 1.801])
      b.cyl(s * step / 2, y, s * 0.313 * sin(tilt), 0.026, 0.135, gold, undefined, 10)
}

export function merchant(b: Bench) {
  rug(b, 0.259, 0.661, 7.043, 4.796, 0)
  b.group(1.103, 0, -2.285, 0, () => stateBed(b))
  // 北门旁留一列旅行箱。壁灯代替原本压住底箱的床头柜。
  b.group(3.269, 0, -3.168, 0, () => {
    table(b, 0.823, 0.741, 0.749, rosewood, 1)
    lamp(b, 0.016, 0.749, -0.079, 0xf7cd82, blue)
  })
  readingLight(b, 0, -0.432, -3.861, 1.822, 3.12)
  b.group(-1.652, 0, -2.869, 0.11, () => luggageStand(b))
  b.group(4.284, 0, -2.415, -1.366, () => screen(b))
  b.group(4.147, 0.003, 0.351, -half, () => b.replaceable('05-teacart',()=>trolley(b)))
  b.group(-0.014, 0, 3.16, pi, () => {
    vanity(b, rosewood)
    flowers(b, 0.625, 0.879, 0.064, 0xb02942)
    book(b, -0.408, 0.88, 0.07, 0.443, 0.274, 0.047, malachite, -0.091)
    vessel(b, -0.699, 0.879, 0.156, 0.059, 0.241, 0x744e2d, true)
  })
  b.group(2.358, 0.02, 2.001, 0.241, () => teaTable(b))
  b.group(0, 0.02, 0, 0, () => {
    chair(b, 3.394, 2.473, -1.978, blue, true)
    chair(b, 1.238, 1.778, 1.424, plush, true)
  })
  coatStand(b, -4.468, 2.942, 0x323136)
  b.group(-2.519, 0, 3.111, pi, () => banquette(b))
  readingLight(b, 3, -4.851, -1.69, 1.983, 4.435)
  readingLight(b, 2, -1.385, 3.839, 2.149, 3.133)
  painting(b, 0, -1.55, 2.306, -3.868, 1.427, 1.095, 29)
  painting(b, 3, -4.865, 2.051, 2.326, 1.614, 1.321, 31)
  painting(b, 1, 4.861, 2.362, 2.424, 1.548, 1.144, 30)
}

/** Window chaise with velvet roll cushions. */
function banquette(b: Bench) {
  const plum = 0x59253e
  for (const i of signs) {
    for (const s of signs) {
      b.turn(
        0.861 * i,
        0,
        s * 0.251,
        [
          [0.004, 0.026],
          [0.045, 0.042],
          [0.123, 0.028],
          [0.233, 0.046],
          [0.283, 0.067]
        ],
        walnut,
        11
      )
      b.cyl(0.861 * i, 0.075, s * 0.251, 0.034, 0.023, gold)
      b.cable(
        [
          [i * 0.903, 0.323, s * 0.269],
          [i * 1.004, 0.544, s * 0.269],
          [i * 1.067, 0.623, s * 0.269]
        ],
        0.033,
        bronze
      )
    }
    b.cyl(i * 0.894, 0.537, 0, 0.136, 0.624, plum, undefined, 20, half)
    b.ring(i * 0.894, 0.537, 0.319, 0.119, 0.009, gold, 0, 19)
    b.orb(i * 0.894, 0.537, 0.328, 0.031, 0.032, 0.018, brass, 8)
  }
  b.bevel(0, 0.291, 0, 1.946, 0.137, 0.742, 0.052, rosewood)
  b.bevel(0, 0.419, 0, 1.846, 0.158, 0.729, 0.071, plum, 0, 0, 0, 2)
  for (let k = -2; k <= 2; k++)
    for (const i of signs) b.orb(k * 0.221, 0.496, i * 0.116, 0.016, 0.012, 0.016, gold, 7)
  b.box(0, 0.318, 0, 1.947, 0.011, 0.754, gold)
  // Folded paper and linen-wrapped gifts, without game-state markings.
  b.group(0.343, 0.493, -0.029, 0.117, () => {
    for (const [y, w, h, d, c] of [
      [0, 0.432, 0.169, 0.381, 0xad7152],
      [0.177, 0.271, 0.116, 0.303, 0x83978f]
    ]) {
      b.bevel(0, y + h * 0.5, 0, w, h, d, 0.014, c)
      b.box(0, y + h * 0.5, 0, 0.038, h + 0.01, d + 0.009, ivory)
      b.box(0, y + h * 0.5, 0, w + 0.011, h + 0.009, 0.04, ivory)
    }
  })
}
