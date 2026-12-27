/** Dining room. The polished central service sits on the north side of the
 * east–west route; no end chairs protrude into the staff and guest paths. */
import {
  Bench,
  bronze,
  gold,
  brass,
  mahog,
  walnut,
  ivory,
  ebony,
  wood,
  tex,
  pi,
  half,
  cos,
  sin,
} from './workshop'
import { gramophone } from './supper-fixtures'
import { art, cupboardBase, hutch, railFrame, rosette, sconce, trolley, willow } from './supper-joinery'
import {
  cloche,
  place,
  goblet,
  candelabrum,
  silver,
  jug,
  bottle,
  fruit,
  stackedDishes,
} from './supper-service'
export { kitchen } from './supper-kitchen'

const crimson = 0x8b2431,
  piping = 0xda8957

/** A shield back with an open, gilt fan above the upholstered splat. */
function carver(b: Bench) {
  for (const s of [-1, 1]) {
    b.turn(
      0.201 * s,
      0,
      0.21,
      [
        [0.013, 0.024],
        [0.034, 0.036],
        [0.055, 0.028],
        [0.223, 0.016],
        [0.282, 0.028],
        [0.321, 0.022],
        [0.351, 0.037],
        [0.405, 0.036],
      ],
      walnut,
      8,
    )
    b.cyl(0.201 * s, 0.062, 0.21, 0.027, 0.019, bronze, 0.026, 8)
    b.bar([0.222 * s, 0.015, -0.263], [0.206 * s, 0.394, -0.223], 0.023, mahog, 0.039, 7)
    b.bar([0.206 * s, 0.39, -0.223], [0.212 * s, 1.085, -0.319], 0.04, walnut, 0.033, 9)
    b.orb(0.211 * s, 1.116, -0.321, 0.04, 0.055, 0.04, bronze, 8)
    b.box(0.208 * s, 0.383, 0, 0.052, 0.098, 0.473, mahog)
    b.box(0, 0.383, 0.21 * s, 0.45, 0.096, 0.047, walnut)
    b.box(0, 0.368, 0.239 * s, 0.425, 0.012, 0.01, gold)
    b.bar([0.216 * s, 0.162, -0.248], [0.201 * s, 0.162, 0.21], 0.014, walnut, 0.014, 6)
    b.box(0.235 * s, 0.367, 0, 0.009, 0.012, 0.421, bronze)
  }
  b.bar([-0.21, 0.162, -0.042], [0.21, 0.162, -0.042], 0.016, mahog, 0.016, 6)
  b.bevel(0, 0.457, 0, 0.513, 0.098, 0.508, 0.042, crimson)
  b.box(0, 0.429, 0.244, 0.468, 0.009, 0.013, piping)
  for (const d of [-1, 1]) b.box(0.247 * d, 0.429, 0, 0.013, 0.009, 0.477, piping)
  b.group(
    0,
    0.554,
    -0.253,
    0,
    () => {
      b.bevel(0, 0.211, 0, 0.411, 0.372, 0.065, 0.032, wood(0xe1bb98))
      b.bevel(0, 0.191, 0.028, 0.352, 0.299, 0.056, 0.026, crimson)
      b.bevel(0, 0.19, -0.033, 0.343, 0.306, 0.03, 0.014, 0x741a2c)
      for (const s of [-1, 1]) {
        b.box(s * 0.178, 0.19, 0.052, 0.009, 0.245, 0.009, piping)
        b.box(s * 0.178, 0.19, -0.044, 0.009, 0.245, 0.009, bronze)
        b.box(0, 0.194 + 0.151 * s, 0.047, 0.31, 0.01, 0.008, piping)
        b.box(0, 0.194 + 0.152 * s, -0.052, 0.31, 0.009, 0.009, bronze)
        for (const j of [-1, 1])
          b.orb(s * 0.139, 0.191 + j * 0.116, -0.052, 0.007, 0.007, 0.004, brass, 6)
      }
      for (const a of [-0.9, -0.45, 0, 0.45, 0.9]) {
        b.bar([0, 0.39, 0], [0.22 * sin(a), 0.381 + 0.171 * cos(a), 0], 0.009, bronze, 0.006, 6)
      }
      for (const sz of [-1, 1])
        b.group(0, 0.191, sz * 0.06, sz < 0 ? pi : 0, () => rosette(b, 0, 0, 0, 0.118))
      const sweep = [
        [0.21, 0.441],
        [0.145, 0.515],
        [0, 0.554],
        [-0.145, 0.515],
        [-0.21, 0.441],
      ]
      b.cable(
        sweep.map(([x, y]) => [x, y, 0]),
        0.031,
        walnut,
        12,
      )
      b.cable(
        sweep.map(([x, y]) => [x, y + 0.027, 0]),
        0.008,
        bronze,
        11,
      )
    },
    -0.129,
  )
}

// 桌旗在桌沿转折，垂下的两面都随褶线起伏，流苏从下摆逐束接出。
function runnerEnd(b: Bench) {
  const cloth = tex(6, 0xffdfb5)
  const point = (x: number, t: number): [number, number, number] =>
    [x, -0.287 * t, 0.002 + t * (0.021 + 0.017 * cos(52 * x))]
  for (let k = 0; k < 24; k++) {
    const l = (k - 12) * 0.02, r = l + 0.02
    for (const [a, c, fabric] of [[0, 0.895, cloth], [0.895, 0.943, crimson], [0.943, 1, cloth]] as const) {
      b.face(point(l, a), point(l, c), point(r, c), point(r, a), fabric)
    }
    const [x, y, z] = point(l + 0.01, 1)
    b.box(x, y - 0.021, z, 0.009, 0.046, 0.005, ivory)
  }
}

function banquet(b: Bench) {
  const dimX = 3.164,
    dimZ = 1.434
  for (const dx of [-1.223, 1.223]) {
    b.turn(
      dx,
      0,
      0,
      [
        [0.013, 0.23],
        [0.05, 0.241],
        [0.09, 0.195],
        [0.127, 0.146],
        [0.245, 0.114],
        [0.332, 0.147],
        [0.41, 0.115],
        [0.45, 0.123],
        [0.512, 0.11],
        [0.632, 0.155],
        [0.698, 0.207],
      ],
      wood(0xd69473),
      16,
    )
    b.cyl(dx, 0.44, 0, 0.136, 0.036, gold, 0.136, 16)
    b.cyl(dx, 0.09, 0, 0.2, 0.017, bronze, 0.2, 16)
    for (const side of [-1, 1]) {
      b.cable(
        [
          [dx, 0.186, 0],
          [dx, 0.147, 0.29 * side],
          [dx, 0.08, 0.537 * side],
        ],
        0.066,
        walnut,
        6,
      )
      b.orb(dx, 0.074, 0.514 * side, 0.076, 0.061, 0.093, bronze, 9)
    }
  }
  b.box(0, 0.221, 0, 2.461, 0.097, 0.113, mahog)
  // 桌底用围板和横梁围合，保留收椅时的膝部净空。
  for (const s of [-1, 1]) {
    b.box(0, 0.698, s * 0.633, 3.044, 0.123, 0.077, wood(0xc48c73))
    b.box(s * 1.489, 0.698, 0, 0.072, 0.123, 1.196, wood(0xc48c73))
    b.box(s * 1.223, 0.692, 0, 0.295, 0.104, 1.215, mahog)
    b.box(0, 0.644, s * 0.64, 3.052, 0.016, 0.075, walnut)
    b.box(0, 0.223, s * 0.057, 2.248, 0.013, 0.009, bronze)
  }
  b.bevel(0, 0.782, 0, dimX, 0.086, dimZ, 0.041, wood(0xebc598))
  b.box(0, 0.746, 0, dimX - 0.036, 0.019, dimZ - 0.021, gold)
  for (const sign of [-1, 1]) {
    b.box(0, 0.68, 0.673 * sign, dimX - 0.208, 0.019, 0.012, bronze)
    b.box(0, 0.828, 0.662 * sign, dimX - 0.114, 0.002, 0.011, brass)
    b.box(1.521 * sign, 0.828, 0, 0.011, 0.002, dimZ - 0.1, brass)
  }
  const cloth = tex(6, 0xffdfb5, 3, 0.65)
  b.tile(0, 0.83, 0, 3.166, 0.48, cloth)
  for (const sig of [-1, 1]) {
    b.box(0, 0.832, 0.217 * sig, 3.165, 0.006, 0.012, crimson)
    b.group(1.581 * sig, 0.83, 0, half * sig, () => runnerEnd(b))
    for (let i = 0; i < 4; i++) {
      const x = (i - 1.5) * 0.754
      b.group(x, 0.832, 0.462 * sig, sig > 0 ? 0 : pi, () => {
        b.tile(0, 0.002, 0, 0.558, 0.403, 0x304849)
        b.tile(0, 0.003, 0, 0.537, 0.387, 0xbb9860)
        b.tile(0, 0.004, 0, 0.528, 0.378, 0x324c4c)
        place(b)
      })
      b.group(
        x + 0.016 * cos(x * 9 + sig),
        0,
        sig < 0 ? -0.86 - 0.021 * sin(i - 2) : 0.926 + 0.056 * sin(i + 2),
        (sig > 0 ? pi : 0) + 0.064 * sin(i + sig * 2),
        () => carver(b),
      )
    }
    b.group(1.02 * sig, 0.833, 0, 0, () => candelabrum(b))
  }
  b.group(0.006, 0.833, 0, 0, () => cloche(b), 0, 0, 0.856)
  b.group(-0.513, 0.833, 0, 0, () => fruit(b))
  b.group(0.62, 0.833, -0.04, -0.38, () => jug(b, silver))
  bottle(b, 1.388, 0.833, -0.053, 0)
  bottle(b, -1.378, 0.833, 0.082, 1)
}
function decanter(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.097],
      [0.034, 0.103],
      [0.067, 0.108],
      [0.147, 0.108],
      [0.187, 0.078],
      [0.208, 0.041],
      [0.273, 0.036],
      [0.28, 0.05],
      [0.285, 0.051],
    ],
    0xa2592e,
    12,
  )
  for (let i = 0; i < 12; i++) {
    b.group(0, 0, 0, (i * pi) / 6, () => {
      b.bar([0, 0.038, 0.104], [0.043, 0.156, 0.099], 0.005, 0xd69760, undefined, 5)
    })
  }
  b.cyl(0, 0.283, 0, 0.056, 0.015, brass, 0.053, 12)
  b.orb(0, 0.342, 0, 0.048, 0.062, 0.048, silver, 8)
}
function buffet(b: Bench) {
  cupboardBase(b, 3.26, 0.653, 5)
  b.group(0, 0.981, 0.01, 0, () => {
    b.bevel(0, 0, 0, 1.2, 0.027, 0.44, 0.012, silver)
    b.group(0, 0.018, 0, 0.25, () => decanter(b))
    for (const s of [-1, 1])
      for (let k = 0; k < 2; k++) {
        b.group((0.223 + 0.144 * k) * s, 0.015, 0.06 * sin(k + s), 0, () => goblet(b))
      }
    for (const s of [-1, 1]) {
      b.group(1.351 * s, 0.001, 0, 0, () => candelabrum(b))
      stackedDishes(b, s * 0.813, 0, 0.058, 3, 0.159)
    }
  })
}
function urn(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.235],
      [0.034, 0.236],
      [0.079, 0.179],
      [0.139, 0.143],
      [0.191, 0.151],
      [0.273, 0.236],
      [0.458, 0.286],
      [0.503, 0.252],
      [0.519, 0.272],
      [0.54, 0.265],
      [0.54, 0.228],
      [0.473, 0.232],
      [0.471, 0],
    ],
    0x363945,
    22,
  )
  for (const [y, r] of [
    [0.076, 0.178],
    [0.421, 0.28],
    [0.526, 0.27],
  ])
    b.ring(0, y, 0, r, 0.01, gold, half, 20)
  for (let i = 0; i < 18; i++) {
    const a = i * 2.399,
      h = 1.01 + 0.334 * cos(i * 2.17),
      w = 0.411 + 0.179 * sin(i * 1.518)
    b.group(0, 0.395, 0, a, () => {
      const c = i % 3 === 0 ? 0x3c5c3c : i % 3 === 1 ? 0x647e3b : 0x274539
      b.cable(
        [
          [0, 0, 0],
          [0.056, 0.387, 0],
          [w * 0.53, h * 0.834, 0],
          [w, h * 0.89, 0],
        ],
        0.009,
        c,
        8,
      )
      for (let k = 0; k < 7; k++) {
        const r = (k + 1) / 7
        for (const s of [-1, 1])
          b.orb(
            w * (0.16 + r * 0.815),
            h * (0.55 + 0.57 * r - 0.241 * r * r) - 0.046,
            s * (0.122 - r * r * 0.071),
            0.044,
            0.012,
            0.145 - 0.049 * r,
            c,
            6,
            s * 0.61,
            -s * 0.365,
            0.1,
          )
      }
    })
  }
}
function buffetWall(b: Bench) {
  art(b, 0.37, 2.26, 2.11, 1.573, 29)
  for (const sign of [-1, 1]) {
    const x = 0.37 + sign * 2.079
    railFrame(b, x, 2.064, 0.156, 0.88, 2.071, 0.041, bronze, 0.049)
    sconce(b, x, 2.071, true)
    for (const h of [1.332, 2.821]) rosette(b, x, h, 0.191, 0.18)
  }
}

/** Additional layer over a wine-coloured wall, kept with its cutaway. */
export function dining(b: Bench) {
  b.box(0.245, 0.0064, -0.92, 4.688, 0.012, 4.081, 0x501327)
  b.tile(0.245, 0.013, -0.92, 4.687, 4.08, tex(0, 0xe7d0be))
  for (const sign of [-1, 1]) {
    for (let i = 0; i < 105; i++) {
      const length = 0.06 + 0.019 * cos(i * 3.473)
      b.tile(
        0.245 + 0.0442 * (i - 52),
        0.009,
        -0.92 + sign * (2.04 + length * 0.48),
        0.023,
        length,
        0xdcb890,
        cos(i * 0.82) * 0.03,
      )
    }
  }
  b.group(0.245, 0, -0.998, 0, () => banquet(b))
  b.tile(-3.359, 0.014, -1.29, 1.367, 4.68, tex(3, 0xc0a691))
  b.group(0.37, 0, -3.411, 0, () => buffet(b))
  b.group(4.194, 0, 0.191, -half - 0.374, () => b.replaceable('02-gramophone',()=>gramophone(b)))
  b.group(4.222, 0, -1.375, -half - 0.168, () => {
    trolley(b)
    bottle(b, -0.302, 0.784, -0.076, 2)
    bottle(b, -0.116, 0.784, -0.127, 3, 0.948)
    b.group(0.092, 0.784, -0.089, 0.28, () => decanter(b))
    for (const x of [-0.23, 0.016, 0.238]) b.group(x, 0.787, 0.122, 0, () => goblet(b))
  })
  b.group(4.147, 0, -3.146, 0, () => urn(b))
  b.group(-1.843, 0, -3.385, 0.157, () => willowPedestal(b))
  b.group(0.645, 0, 3.423, pi, () => {
    hutch(b, false)
    b.group(-0.749, 0.981, 0.117, 0.101, () => jug(b))
    for (let k = 0; k < 4; k++) bottle(b, 0.231 + k * 0.172, 0.981, k % 2 ? 0.066 : 0.17, k, 0.934)
    stackedDishes(b, -0.247, 0.981, 0.072, 4, 0.141)
  })
  b.onWall(0, () => b.group(0, 0, -4, 0, () => buffetWall(b)))
  b.onWall(1, () =>
    b.group(5, 0, 0, -half, () => {
      art(b, -1.439, 2.159, 1.218, 1.647, 28)
      sconce(b, 0.166, 1.833)
    }),
  )
  b.onWall(2, () =>
    b.group(0, 0, 4, pi, () => {
      for (const side of [-1, 1]) sconce(b, -0.645 + side * 1.718, 1.94)
      art(b, -3.657, 2.061, 1.059, 1.383, 30)
    }),
  )
  b.onWall(3, () =>
    b.group(-5, 0, 0, half, () => {
      art(b, 1.516, 2.278, 2.024, 1.391, 31)
      for (const sign of [-1, 1]) {
        const x = 1.516 + sign * 1.657
        sconce(b, x, 1.979)
        for (const y of [1.38, 2.821]) rosette(b, x, y, 0.158, 0.205)
      }
      // Shallow brass-and-porcelain ledge leaves the west circulation route clear.
      b.bevel(1.516, 1.203, 0.252, 2.264, 0.091, 0.322, 0.021, wood())
      b.box(1.516, 1.191, 0.414, 2.264, 0.026, 0.014, bronze)
      b.bar([0.45, 1.32, 0.384], [2.58, 1.32, 0.384], 0.011, gold)
      for (const x of [0.476, 1.516, 2.559]) {
        b.box(x, 1.029, 0.173, 0.065, 0.276, 0.048, mahog)
        b.bar([x, 0.924, 0.181], [x, 1.162, 0.374], 0.018, bronze, 0.018, 7)
        b.bar([x, 1.21, 0.385], [x, 1.32, 0.385], 0.011, bronze)
        b.orb(x, 1.327, 0.384, 0.022, 0.022, 0.022, brass, 8)
      }
      for (let j = -3; j <= 3; j++) {
        const x = 1.516 + 0.308 * j
        if (j === 0) b.group(x, 1.248, 0.295, 0.083, () => decanter(b), 0, 0, 0.9)
        else if (j % 2) b.group(x, 1.248, 0.247, 0.183, () => goblet(b))
        else bottle(b, x, 1.248, 0.288, j + 2, 0.862)
      }
    }),
  )
}
function willowPedestal(b: Bench) {
  b.box(0, 0.015, 0, 0.432, 0.03, 0.433, mahog)
  b.box(0, 0.088, 0, 0.467, 0.132, 0.468, ebony)
  b.turn(
    0,
    0.131,
    0,
    [
      [0, 0.197],
      [0.036, 0.194],
      [0.068, 0.156],
      [0.152, 0.117],
      [0.66, 0.115],
      [0.747, 0.149],
      [0.761, 0.19],
      [0.818, 0.192],
    ],
    wood(0xc78b6a),
    13,
  )
  b.box(0, 0.96, 0, 0.479, 0.039, 0.48, bronze)
  b.bevel(0, 0.998, 0, 0.494, 0.05, 0.481, 0.012, ivory)
  willow(b, 0, 1.023, 0)
}
