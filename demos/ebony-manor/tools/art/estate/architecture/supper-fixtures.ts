/** Trade objects. Their poses are authored decoration, not additional case items. */
import {
  Bench,
  type Vec,
  bronze,
  brass,
  gold,
  mahog,
  ebony,
  ivory,
  wood,
  half,
  pi,
  TWO,
  sin,
  cos,
} from './workshop'
import { railFrame } from './supper-joinery'
import { china, pewter, copper } from './supper-service'

/** Fluted brass horn. The open end points along the local +Y axis before mounting. */
function horn(b: Bench) {
  const slices = 36
  function at(i: number, t: number): Vec {
    const a = (TWO * i) / slices
    const r = 0.038 + 0.023 * t + 0.344 * t * t * t * (1 + 0.058 * cos(a * 12))
    return [sin(a) * r, 0.658 * t, cos(a) * r]
  }
  for (let i = 0; i < slices; i++) {
    const colors = [0x94512c, 0xd49641, 0xb9722a]
    for (let j = 0; j < 8; j++) {
      const u = j / 8,
        v = (j + 1) / 8
      b.face(at(i, u), at(i + 1, u), at(i + 1, v), at(i, v), colors[i % 3])
      if (i % 3 === 0) b.bar(at(i, u), at(i, v), 0.004, brass, 0.005, 5)
    }
    b.bar(at(i, 1), at(i + 1, 1), 0.012, brass, 0.012, 6)
  }
  b.disk(0, 0.005, 0, 0.038, ebony)
  b.ring(0, 0.021, 0, 0.039, 0.008, bronze, half, 13)
}

/** Gramophone with a walnut stand, handle, shellac record and winding crank. */
export function gramophone(b: Bench) {
  for (const i of [-1, 1]) {
    for (const j of [-1, 1]) {
      b.turn(
        0.315 * i,
        0.008,
        0.24 * j,
        [
          [0, 0.04],
          [0.04, 0.046],
          [0.09, 0.029],
          [0.512, 0.028],
          [0.585, 0.039],
          [0.61, 0.028],
          [0.715, 0.037],
        ],
        wood(),
        10,
      )
      b.cyl(0.315 * i, 0.571, 0.24 * j, 0.041, 0.016, gold, 0.041, 10)
    }
    b.box(0.332 * i, 0.35, 0.034, 0.027, 0.412, 0.431, wood(0xb67a5d))
  }
  b.bevel(0, 0.133, 0, 0.766, 0.054, 0.594, 0.026, mahog)
  b.bevel(0, 0.646, 0, 0.804, 0.107, 0.636, 0.026, wood())
  b.box(0, 0.394, -0.235, 0.64, 0.481, 0.027, mahog)
  // Unevenly leaning sleeves in the stand
  for (let j = 0; j < 15; j++) {
    const x = (j - 7.5) * 0.032
    b.box(
      x,
      0.36,
      0.066 + 0.009 * cos(j),
      0.021,
      0.386,
      0.391,
      [0x36524c, 0xc29455, 0xb35434, 0x3d2432][j % 4],
      0,
      0,
      0.106,
    )
    b.box(x - 0.013, 0.464, 0.264 + 0.009 * cos(j), 0.016, 0.089, 0.008, brass, 0, 0, 0.106)
  }
  b.box(0, 0.719, 0, 0.702, 0.062, 0.565, bronze)
  b.bevel(0, 0.838, 0, 0.676, 0.194, 0.544, 0.031, wood(0xc69b85))
  railFrame(b, 0, 0.833, 0.272, 0.609, 0.148, 0.017, gold, 0.013)
  for (let i = -5; i <= 5; i++) b.box(i * 0.047, 0.834, 0.28, 0.017, 0.092, 0.015, ebony)
  b.bevel(0, 0.957, 0, 0.763, 0.065, 0.595, 0.027, mahog)
  b.cyl(-0.054, 0.997, 0.014, 0.213, 0.02, bronze, 0.213, 32)
  b.cyl(-0.054, 1.018, 0.014, 0.211, 0.018, 0x1d1b2b, 0.211, 36)
  for (const r of [0.098, 0.127, 0.169, 0.196])
    b.ring(-0.054, 1.03, 0.014, r, 0.0017, 0x514844, half, 28)
  b.cyl(-0.054, 1.032, 0.014, 0.069, 0.013, 0xa73132, 0.069, 20)
  b.cyl(-0.054, 1.053, 0.014, 0.009, 0.029, brass, 0.009, 8)
  b.cable(
    [
      [0.23, 0.993, -0.109],
      [0.226, 1.115, -0.109],
      [0.11, 1.102, 0.116],
      [0.064, 1.053, 0.099],
    ],
    0.013,
    gold,
    10,
  )
  b.orb(0.058, 1.058, 0.097, 0.026, 0.033, 0.026, brass, 8)
  b.cable(
    [
      [-0.29, 0.838, 0.027],
      [-0.436, 0.838, 0.027],
      [-0.438, 0.785, 0.137],
      [-0.555, 0.785, 0.137],
    ],
    0.009,
    bronze,
  )
  b.bar([-0.471, 0.785, 0.137], [-0.556, 0.785, 0.137], 0.022, ebony, 0.031)
  b.cable(
    [
      [0.22, 0.975, -0.228],
      [0.22, 1.156, -0.31],
      [0.12, 1.219, -0.397],
      [0.08, 1.248, -0.32],
    ],
    0.04,
    bronze,
    14,
  )
  b.group(0.08, 1.245, -0.323, -0.12, () => horn(b), 0.865)
}

/** Brass weights, enamel dial, needle, fluted base and separate weighing bowl. */
export function scale(b: Bench) {
  const enamel = 0x325248
  b.bevel(0, 0.045, 0, 0.513, 0.09, 0.425, 0.024, enamel)
  b.bevel(0, 0.094, 0, 0.496, 0.014, 0.405, 0.007, brass)
  b.turn(
    0,
    0.095,
    -0.049,
    [
      [0, 0.184],
      [0.061, 0.136],
      [0.204, 0.108],
      [0.358, 0.119],
      [0.378, 0.067],
    ],
    enamel,
    16,
  )
  b.cyl(0, 0.469, -0.03, 0.051, 0.104, bronze, 0.052, 13)
  b.cyl(0, 0.27, 0.051, 0.203, 0.205, enamel, 0.203, 28, half)
  b.cyl(0, 0.272, 0.149, 0.191, 0.027, bronze, 0.193, 28, half)
  b.disk(0, 0.272, 0.165, 0.175, ivory, 0, 32)
  b.ring(0, 0.272, 0.168, 0.175, 0.009, brass, 0, 32)
  for (let i = 0; i < 32; i++) {
    const a = (i * TWO) / 32
    b.panel(
      sin(a) * 0.141,
      0.272 + 0.141 * cos(a),
      0.17,
      0.006,
      i % 4 === 0 ? 0.028 : 0.013,
      mahog,
      0,
      0,
      -a,
    )
  }
  b.bar([0, 0.272, 0.173], [0.066, 0.405, 0.173], 0.009, 0x9b292c, 0.002, 5)
  b.cyl(0, 0.272, 0.175, 0.015, 0.023, gold, 0.014, 8, half)
  b.panel(0, 0.201, 0.175, 0.109, 0.022, mahog)
  b.turn(
    0,
    0.52,
    -0.025,
    [
      [0, 0.093],
      [0.026, 0.157],
      [0.096, 0.281],
      [0.11, 0.281],
      [0.117, 0.27],
      [0.043, 0.142],
      [0.011, 0],
    ],
    gold,
    23,
  )
  b.ring(0, 0.633, -0.025, 0.276, 0.009, brass, half, 23)
  for (const [x, z, r] of [
    [-0.11, -0.036, 0.07],
    [0.014, 0.066, 0.085],
    [0.124, -0.07, 0.068],
    [0.026, -0.098, 0.081],
  ]) {
    b.orb(x, 0.62, z, r, r * 1.25, r, x < 0 ? 0xce7439 : 0xb98138, 9)
    b.orb(x - 0.025, 0.62 + r * 1.25, z, 0.037, 0.012, 0.015, 0x7a923a, 6, 0.41, 0, -0.36)
    b.cyl(x, 0.62 + r * 1.27, z, 0.005, 0.032, mahog, 0.003, 5)
  }
  for (let j = 0; j < 3; j++) {
    const r = 0.054 - j * 0.009
    b.turn(
      -0.363,
      0,
      0.103 - 0.115 * j,
      [
        [0, r],
        [r * 0.3, r],
        [r, r * 0.66],
        [r * 1.25, r * 0.4],
        [r * 1.44, r * 0.49],
        [r * 1.55, 0.001],
      ],
      bronze,
      10,
    )
  }
}

export function wallTiles(b: Bench) {
  b.box(0, 1.697, 0.142, 3.107, 1.18, 0.092, 0x9e9583)
  for (let v = 0; v < 6; v++) {
    for (let u = 0; u < 16; u++) {
      const x = (u - 7.5) * 0.192,
        y = 1.226 + v * 0.193
      b.box(x, y, 0.182, 0.184, 0.184, 0.042, v === 4 ? 0x3b6462 : (u + v) % 3 ? china : 0xdddbc7)
      if (v === 4) {
        b.panel(x, y, 0.206, 0.073, 0.073, ivory, 0, 0, pi / 4)
        b.panel(x, y, 0.208, 0.043, 0.043, copper, 0, 0, pi / 4)
      }
    }
  }
  for (const y of [1.865, 2.091]) b.box(0, y, 0.204, 3.147, 0.031, 0.024, 0x263e37)
}

export function hooks(b: Bench) {
  b.box(0, 1.92, 0.188, 1.934, 0.186, 0.094, wood())
  for (const i of [-1, 0, 1]) {
    b.cable(
      [
        [i * 0.541, 1.957, 0.201],
        [i * 0.541, 1.848, 0.333],
        [i * 0.541, 1.91, 0.406],
      ],
      0.016,
      bronze,
      6,
    )
    b.orb(i * 0.541, 1.918, 0.409, 0.028, 0.024, 0.024, gold, 7)
    if (i === 1) {
      b.cable(
        [
          [0.541, 1.861, 0.356],
          [0.532, 1.695, 0.386],
          [0.568, 1.367, 0.37],
        ],
        0.013,
        pewter,
        7,
      )
      b.orb(0.568, 1.299, 0.37, 0.103, 0.097, 0.036, copper, 13)
      b.orb(0.564, 1.297, 0.391, 0.089, 0.087, 0.034, bronze, 11)
    } else {
      const mint = i === 0
      const herbs = mint ? [0x5c783b, 0x778a37, 0x315433] : [0x796e40, 0x83793f, 0x9d964e]
      for (let k = 0; k < 10; k++) {
        const a = 2.399 * k,
          x = i * 0.541 + 0.167 * sin(a),
          z = 0.397 + 0.098 * cos(a),
          y = 1.25 + 0.166 * cos(3 * a)
        b.bar([i * 0.541, 1.88, 0.37], [x, y, z], 0.009, herbs[k % 3], 0.006, 5)
        for (let l = 0; l < 5; l++) {
          const s = l % 2 ? 1 : -1
          b.orb(x - 0.035 * s, y + 0.082 * l, z, 0.032, 0.099, 0.012, herbs[l % 3], 7, a, 0, s * 0.52)
        }
      }
      b.cyl(i * 0.541, 1.776, 0.374, 0.058, 0.046, 0xa9532f, 0.047, 9)
    }
  }
}
