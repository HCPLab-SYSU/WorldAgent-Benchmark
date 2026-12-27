/** Doctor's room. Dark-lined surgical couch, a folding light, hand-labelled
 * tinctures, auscultation instruments and a locking leather case. */
import {
  Bench,
  type Vec,
  pi,
  half,
  TWO,
  cos,
  sin,
  rand,
  bronze,
  gold,
  brass,
  ivory,
  ebony,
  walnut,
  ink,
  iron,
  tex,
  lit,
  wood
} from './workshop'
import {
  readingLight,
  linen,
  alabaster,
  malachite,
  lapis,
  signs,
  drawer,
  chair,
  book,
  rug,
  table,
  vessel,
  papers,
  molding,
  painting,
  lamp
} from './suites-craft'

const enamel = 0x8daca5
const deep = 0x193b42
const leather = 0x294b4d
const base = wood(0xbcb2a7)
function apothecary(b: Bench) {
  const rnd = rand(8125)
  const angle = rand(673)
  const jars = [0x695226, 0xd89d5a, 0x254849, 0x17352e, 0xa36324, 0x763810]
  b.box(0, 1.3, 0, 3.47, 2.6, 0.54, base)
  b.box(0, 0.547, 0.283, 3.44, 0.906, 0.067, walnut)
  for (const x of [-1.122, 0, 1.122]) molding(b, x, 1.795, -0.281, 1.013, 1.34, walnut, 0.042, 0.03)
  b.box(0, 0.078, 0, 3.58, 0.156, 0.705, walnut)
  // 底层药瓶与侧立柱都落在同一块伸出台板上。台板后缘避开墙裙。
  b.bevel(0, 1.019, 0.217, 3.642, 0.096, 0.988, 0.023, base)
  b.box(0, 1.063, 0.218, 3.56, 0.016, 0.936, bronze)
  b.box(0, 1.023, 0.711, 3.594, 0.014, 0.009, gold)
  for (let j = 0; j < 4; j++) {
    for (let i = 0; i < 6; i++) {
      const x = (i - 2.5) * 0.569
      const y = 0.258 + j * 0.203
      drawer(b, x, y, 0.33, 0.551, 0.19, wood([0xdbc8ab, 0xb49170, 0xf3d098][(i + j) % 3]))
      b.box(x, y + 0.044, 0.361, 0.179, 0.038, 0.014, gold)
      b.panel(x, y + 0.044, 0.369, 0.153, 0.027, linen)
    }
  }
  b.box(0, 1.845, 0.282, 3.322, 1.55, 0.028, ebony)
  for (let shelf = 0; shelf < 4; shelf++) {
    const y = 1.071 + shelf * 0.389
    if (shelf > 0) b.box(0, y - 0.022, 0.467, 3.425, 0.044, 0.363, base)
    b.box(0, y - 0.01, 0.644, 3.4, 0.014, 0.015, bronze)
    for (let col = 0; col < 13; col++) {
      const x = (col - 6) * 0.244
      if (col === 4 || col === 8) continue
      if (col <= 3 && shelf === 3) {
        b.turn(
          x,
          y,
          0.426,
          [
            [0, 0.079],
            [0.035, 0.096],
            [0.219, 0.096],
            [0.232, 0.077],
            [0.244, 0.078]
          ],
          alabaster,
          12
        )
        b.cyl(x, y + 0.25, 0.426, 0.104, 0.034, lapis, 0.085, 12)
        b.orb(x, y + 0.287, 0.426, 0.039, 0.027, 0.039, alabaster, 8)
        b.cyl(x, y + 0.07, 0.426, 0.097, 0.018, lapis, undefined, 12)
      } else if (col >= 9 && shelf === 1) {
        if (col === 11) {
          b.box(1.11, y + 0.161, 0.454, 0.942, 0.322, 0.306, walnut)
          b.panel(1.11, y + 0.162, 0.609, 0.942, 0.324, tex(11))
        }
      } else if (shelf === 0 && col < 2) {
        // 低层留出取放间隙，将敷布收在搪瓷盘里。
        if (col === 0) b.group(x + 0.126, y, 0.494, -0.043, () => {
          b.bevel(0, 0.027, 0, 0.468, 0.054, 0.306, 0.016, enamel)
          for (const s of signs) {
            b.box(s * 0.226, 0.065, 0, 0.019, 0.084, 0.287, enamel)
            b.box(0, 0.066, s * 0.146, 0.463, 0.074, 0.017, enamel)
            b.box(0, 0.073, s * 0.155, 0.098, 0.019, 0.005, deep)
            for (let j = 0; j < (s === 1 ? 2 : 3); j++)
              b.bevel(s * 0.098, 0.078 + 0.047 * j, 0, 0.188, 0.049, 0.243, 0.02, linen, 0.039 * j * s)
          }
        })
      } else {
        const radius = 0.047 + 0.035 * rnd()
        const h = 0.181 + 0.148 * rnd()
        const shade = jars[Math.floor(rnd() * jars.length)]
        const z = 0.397 + 0.136 * rnd()
        b.group(x + (rnd() - 0.5) * 0.051, y, z, (angle() - 0.5) * 1.21, () =>
          vessel(b, 0, 0, 0, radius, h, shade, true))
      }
    }
  }
  for (const x of [-1.682, -0.49, 0.49, 1.682]) {
    b.box(x, 1.842, 0.463, 0.085, 1.554, 0.45, base)
    b.box(x, 1.842, 0.696, 0.022, 1.431, 0.01, gold)
  }
  for (const s of signs) {
    b.group(s * 1.736, 0, 0.16, s * half, () => {
      molding(b, 0, 1.812, 0, 0.713, 1.336, walnut, 0.034, 0.026)
      b.box(0, 1.811, -0.001, 0.642, 1.259, 0.018, base)
    })
    b.bar([s * 1.72, 0.754, 0.307], [s * 1.72, 0.977, 0.61], 0.018, bronze)
  }
  b.box(0, 2.65, 0.194, 3.59, 0.119, 1.032, walnut)
  b.box(0, 2.729, 0.194, 3.701, 0.04, 1.082, bronze)
  b.box(0, 2.779, 0.194, 3.654, 0.081, 1.05, base)
  b.group(0, 2.736, 0.727, 0, () => {
    b.cyl(0, 0, 0, 0.294, 0.091, walnut, undefined, 28, half)
    b.disk(0, 0, 0.049, 0.235, deep, 0, 24)
    b.ring(0, 0, 0.054, 0.245, 0.016, gold, 0, 28)
    for (const roll of [0, half]) b.box(0, 0, 0.061, 0.254, 0.072, 0.032, ivory, 0, 0, roll)
    for (const i of signs)
      b.cable(
        [
          [i * 0.187, 0.181, 0.01],
          [i * 0.64, 0.163, 0.01],
          [i, 0, 0.01]
        ],
        0.023,
        brass
      )
  })
}

// 卷轴式视力表，使用大小递减的缺口圆环，没有可读的文字或病历。
function eyeChart(b: Bench) {
  b.onWall(1, () => b.group(4.839, 2.054, 1.692, -half, () => {
    b.box(0, 0, -0.031, 0.873, 1.294, 0.081, wood(0x795145))
    b.box(0, 0, 0.022, 0.814, 1.197, 0.022, linen)
    for (const s of signs) {
      b.cyl(0, s * 0.597, 0.041, 0.035, 0.964, walnut, undefined, 14, 0, half)
      for (const t of signs) b.cyl(t * 0.45, s * 0.597, 0.041, 0.038, 0.036, bronze, undefined, 10, 0, half)
    }
    const rows = [[0.386, 0.117, 1], [0.093, 0.076, 3], [-0.119, 0.054, 4],
      [-0.278, 0.038, 6], [-0.411, 0.028, 7]]
    const turns = [0, 3, 1, 3, 2, 0, 1]
    for (const [j, [y, r, n]] of rows.entries())
      for (let i = 0; i < n; i++) {
        const x = (i - (n - 1) / 2) * (0.675 / n)
        const rotation = turns[(i + j * 2) % turns.length] * half + 0.308
        for (let k = 0; k < 20; k++) {
          const a = rotation + (TWO - 0.616) * k / 20
          const d = a + (TWO - 0.616) / 20
          const point = (t: number, f: number): Vec => [x + cos(t) * r * f, y + sin(t) * r * f, 0.034]
          b.face(point(a, 1), point(d, 1), point(d, 0.613), point(a, 0.613), ink)
        }
      }
    b.box(0, -0.494, 0.035, 0.654, 0.007, 0.002, malachite)
  }))
}

function couch(b: Bench) {
  for (const s of signs) {
    for (const j of signs) {
      b.bar([s * 0.29, 0.671, j * 0.68], [s * 0.403, 0.161, j * 0.808], 0.035, iron, 0.021)
      b.group(s * 0.4, 0.093, j * 0.811, s * half, () => {
        b.ring(0, 0, 0, 0.074, 0.019, ink, 0, 16)
        b.cyl(0, 0, 0, 0.069, 0.021, enamel, undefined, 16, half)
        b.cyl(0, 0, 0, 0.024, 0.082, brass, undefined, 10, half)
        for (const k of signs) b.box(0, 0.039, k * 0.028, 0.026, 0.097, 0.011, iron)
        b.box(0, 0.094, 0, 0.058, 0.018, 0.077, iron)
      })
    }
    b.bar([s * 0.412, 0.187, -0.823], [s * 0.412, 0.187, 0.823], 0.021, enamel)
    b.bar([s * 0.417, 0.181, -0.752], [s * 0.285, 0.687, 0.666], 0.021, iron)
    b.bar([s * 0.417, 0.181, 0.752], [s * 0.285, 0.687, -0.666], 0.021, iron)
    b.bar([s * 0.423, 0.66, -0.25], [s * 0.423, 0.927, -0.944], 0.016, bronze)
    b.cyl(0.438 * s, 0.704, -0.245, 0.081, 0.06, bronze, undefined, 14, 0, half)
    b.cyl(0.469 * s, 0.704, -0.245, 0.035, 0.014, iron, undefined, 10, 0, half)
    b.bar([0.363 * s, 0.628, -0.813], [0.363 * s, 0.935, -0.974], 0.018, enamel)
  }
  for (const z of [-0.807, 0.807]) b.bar([-0.411, 0.19, z], [0.411, 0.19, z], 0.021, iron)
  b.bar([-0.423, 0.927, -0.944], [0.423, 0.927, -0.944], 0.021, bronze)
  b.box(0, 0.827, -0.66, 0.81, 0.036, 0.882, iron, 0, 0.409)
  b.box(0, 0.61, 0, 0.817, 0.11, 2.023, iron)
  b.bevel(0, 0.717, 0.409, 0.843, 0.137, 1.307, 0.065, leather, 0, 0, 0, 2)
  b.bevel(0, 0.888, -0.662, 0.843, 0.135, 0.895, 0.063, leather, 0, 0.409, 0, 2)
  b.bevel(0, 1.088, -0.834, 0.691, 0.174, 0.339, 0.08, alabaster, 0, 0.405, 0, 2)
  b.bevel(0, 0.796, 0.82, 0.862, 0.032, 0.364, 0.015, linen)
  for (const i of signs) {
    b.box(i * 0.428, 0.651, 0.82, 0.015, 0.299, 0.354, linen)
    b.tile(0, 0.813, 0.82 + i * 0.132, 0.841, 0.02, malachite)
    b.box(i * 0.435, 0.543, 0.82, 0.009, 0.023, 0.343, malachite)
  }
  // A telescopic examination reflector with two tension springs.
  b.group(0.741, 0, -0.631, 0, () => {
    b.cyl(0, 0.039, 0, 0.185, 0.073, deep, 0.163)
    b.cyl(0, 0.443, 0, 0.032, 0.808, iron, 0.022)
    b.cyl(0, 1.13, 0, 0.017, 0.615, bronze)
    for (const y of [0.129, 0.843, 1.41]) b.cyl(0, y, 0, 0.046, 0.052, brass)
    for (const d of signs) {
      b.bar([0, 1.424, d * 0.03], [-0.277, 1.84, 0.229 + d * 0.03], 0.018, iron)
      b.bar([-0.277, 1.84, 0.229 + d * 0.03], [-0.544, 1.68, 0.411 + d * 0.03], 0.014, bronze)
    }
    b.orb(-0.277, 1.84, 0.229, 0.054, 0.054, 0.054, gold, 10)
    b.group(
      -0.544,
      1.68,
      0.411,
      0,
      () => {
        b.turn(
          0,
          0,
          0,
          [
            [-0.16, 0.172],
            [-0.154, 0.178],
            [-0.112, 0.165],
            [-0.047, 0.117],
            [0, 0.039],
            [0.018, 0.01]
          ],
          enamel
        )
        b.disk(0, -0.157, 0, 0.164, linen, half)
        b.ring(0, -0.163, 0, 0.173, 0.01, gold, half, 20)
        b.orb(0, -0.161, 0, 0.059, 0.037, 0.059, lit, 10)
        b.light('bulb', 0, -0.141, 0, 1.635, 0.121)
      },
      -0.478,
      -0.369
    )
  })
}

function medicalBag(b: Bench) {
  b.bevel(0, 0.146, 0, 0.594, 0.285, 0.286, 0.066, 0x533126, 0, 0, 0, 2)
  b.bevel(0, 0.258, 0, 0.557, 0.102, 0.213, 0.051, 0x553729, 0, 0, 0, 2)
  b.box(0, 0.31, 0, 0.535, 0.017, 0.094, bronze)
  for (const s of signs) {
    b.bevel(s * 0.184, 0.152, 0, 0.039, 0.305, 0.301, 0.018, 0x2d1a15)
    molding(b, s * 0.184, 0.213, 0.155, 0.066, 0.08, brass, 0.013, 0.011)
    b.box(s * 0.1, 0.318, 0, 0.053, 0.025, 0.079, gold)
  }
  b.cable(
    [
      [-0.1, 0.32, 0],
      [-0.089, 0.406, 0],
      [0, 0.42, 0],
      [0.089, 0.406, 0],
      [0.1, 0.32, 0]
    ],
    0.022,
    ebony
  )
  b.box(0, 0.202, 0.152, 0.089, 0.075, 0.02, gold)
  b.orb(0, 0.208, 0.17, 0.019, 0.019, 0.018, ebony, 7)
}

function instruments(b: Bench) {
  b.group(2.207, 0, 2.572, pi, () => {
    table(b, 2.471, 0.924, 0.795, base, 3)
    lamp(b, 0.935, 0.795, -0.194, 0x5eafa6)
    b.group(-0.778, 0.795, -0.026, -0.17, () => medicalBag(b))
    book(b, 0.492, 0.795, -0.043, 0.336, 0.495, 0.086, deep, 0.08)
    papers(b, 0.478, 0.884, -0.011, 3, 0.282)
    papers(b, 0.075, 0.795, -0.198, 2)
    // Stethoscope, tubing and a chrome diaphragm.
    b.group(-0.122, 0.805, 0.092, 0.04, () => {
      const wire: Vec[] = [
        [-0.149, 0, 0.123],
        [-0.193, 0, 0.072],
        [-0.175, 0, -0.052],
        [-0.104, 0, -0.112],
        [0.015, 0, -0.095],
        [0.055, 0, -0.023]
      ]
      b.cable(wire, 0.009, ink, 18)
      for (const s of signs) {
        b.cable(
          [
            [0.055, 0, -0.023],
            [0.148 + s * 0.026, 0.006, 0.02 - s * 0.039],
            [0.201 + s * 0.091, 0.02, 0.111],
            [0.21 + s * 0.055, 0.022, 0.165]
          ],
          0.007,
          0x9ca5a6,
          12
        )
        b.orb(0.21 + s * 0.055, 0.022, 0.165, 0.014, 0.012, 0.019, ink, 8)
      }
      b.cyl(-0.111, 0, 0.137, 0.05, 0.023, iron)
      b.cyl(-0.111, 0.014, 0.137, 0.044, 0.006, enamel)
    })
  })
  b.group(0, 0.02, 0, 0, () => chair(b, 2.202, 1.755, -0.043, leather))
}

// 诊台上方的敷布架用搪瓷背板和圆杆护栏。卷布的端面朝向取用者。
function linenRack(b: Bench) {
  b.box(0, 0.414, 0, 1.752, 0.874, 0.062, base)
  b.box(0, 0.414, 0.034, 1.661, 0.79, 0.029, deep)
  for (const s of signs) {
    b.box(s * 0.831, 0.414, 0.172, 0.057, 0.842, 0.337, base)
    b.box(s * 0.834, 0.408, 0.344, 0.017, 0.823, 0.013, bronze)
    b.bar([s * 0.742, -0.272, 0.013], [s * 0.742, -0.018, 0.281], 0.017, bronze)
    b.box(s * 0.742, -0.156, 0.012, 0.061, 0.297, 0.071, walnut)
  }
  for (const y of [0, 0.412, 0.824]) {
    b.box(0, y, 0.158, 1.788, 0.056, 0.401, base)
    b.box(0, y + 0.023, 0.361, 1.783, 0.013, 0.011, gold)
    if (y < 0.8) b.bar([-0.83, y + 0.114, 0.334], [0.83, y + 0.114, 0.334], 0.011, bronze)
  }
  for (let i = 0; i < 3; i++) {
    const x = 0.527 * (i - 1)
    b.bevel(x, 0.159, 0.189, 0.489, 0.262, 0.274, 0.027, enamel)
    b.box(x, 0.285, 0.19, 0.497, 0.026, 0.281, linen)
    b.box(x, 0.193, 0.327, 0.116, 0.031, 0.007, deep)
    b.bevel(0.527, 0.48 + i * 0.072, 0.184, 0.482, 0.078, 0.258, 0.031, i === 1 ? enamel : linen, 0.047 * i)
  }
  for (let row = 0; row < 2; row++) {
    for (let j = 0; j < 6 - row; j++) {
      const x = -0.69 + 0.163 * (j + row * 0.5)
      const y = 0.519 + row * 0.138
      b.cyl(x, y, 0.175, 0.08, 0.235, linen, 0.08, 14, half)
      b.ring(x, y, 0.294, 0.057, 0.004, 0xb5b9af, 0, 12)
      b.disk(x, y, 0.295, 0.022, 0x536b6d, 0, 10)
    }
  }
}

export function doctor(b: Bench) {
  rug(b, 0.47, -0.19, 5.33, 3.89, 2)
  rug(b, -3.297, 0.005, 1.3, 5.975, 1)
  b.group(-0.21, 0, -2.934, 0, () => apothecary(b))
  b.group(1.641, 0.02, -0.392, -0.183, () => couch(b))
  instruments(b)
  b.onWall(2, () => b.group(2.512, 1.736, 3.378, pi, () => linenRack(b)))
  eyeChart(b)
  b.group(-4.441, 0, 2.68, 1.806, () => scales(b))
  b.group(3.17, 0, -2.691, 0, () => {
    table(b, 1.885, 0.761, 0.871, base, 2)
    lamp(b, 0.521, 0.871, -0.081, 0xc6dab7, deep)
    b.cyl(-0.35, 0.892, -0.016, 0.255, 0.042, iron, 0.27)
    b.cyl(-0.35, 0.921, -0.016, 0.25, 0.016, ivory)
    b.ring(-0.35, 0.933, -0.016, 0.256, 0.012, bronze, half, 24)
    for (const [i, c] of [deep, oakTone, 0x8d3413].entries())
      vessel(b, -0.507 + 0.157 * i, 0.929, 0.013, 0.062, 0.193 + i * 0.027, c, true)
    b.bar([-0.832, 0.267, 0.249], [0.832, 0.267, 0.249], 0.016, gold)
    for (let i = 0; i < 3; i++) {
      const x = -0.151 + i * 0.147
      b.cyl(x, 0.309, 0, 0.071, 0.43, linen, undefined, 16, half)
      b.ring(x, 0.309, 0.215, 0.047, 0.004, ivory, 0, 12)
      b.disk(x, 0.309, 0.217, 0.02, walnut, 0, 10)
    }
    b.box(0, 0.217, 0, 1.707, 0.043, 0.586, base)
  })
  b.group(4.08, 0, 0.647, -1.286, () => privacyScreen(b))
  readingLight(b, 3, -4.822, 1.566, 2.211, 4.438)
  readingLight(b, 0, 1.918, -3.328, 2.127, 3.51)
  b.group(-0.793, 0, 2.647, half, () => onCallBed(b))
  painting(b, 0, 3.131, 2.327, -3.315, 1.761, 1.217, 30)
  painting(b, 3, -4.815, 2.058, -1.935, 1.421, 1.313, 29)
  painting(b, 2, -0.664, 2.1, 3.315, 1.08, 1.274, 28)
  b.onWall(0, () =>
    b.group(3.13, 1.461, -3.273, 0, () => {
      for (const x of [-0.38, 0.38])
        b.cable(
          [
            [x, 0, 0],
            [x, 0, 0.143],
            [x, -0.13, 0.143]
          ],
          0.018,
          bronze
        )
      b.bar([-0.38, -0.109, 0.13], [0.38, -0.109, 0.13], 0.018, gold)
      b.box(0, -0.277, 0.166, 0.424, 0.323, 0.044, linen)
      b.box(0, -0.386, 0.191, 0.423, 0.031, 0.011, malachite)
    })
  )
}
const oakTone = 0x974716

function privacyScreen(b: Bench) {
  for (const d of signs) {
    b.cyl(0.627 * d, 0.894, 0, 0.026, 1.736, brass, undefined, 10)
    b.box(d * 0.627, 0.031, 0, 0.106, 0.062, 0.462, iron)
    b.orb(0.627 * d, 1.773, 0, 0.039, 0.043, 0.039, bronze, 8)
  }
  for (const h of [0.361, 1.71]) b.bar([-0.63, h, 0], [0.63, h, 0], 0.016, bronze)
  const fabric = (i: number, j: number): Vec => {
    const t = i / 48
    const v = [0, 0.028, 0.4, 0.961, 1][j]
    return [1.17 * (t - 0.5), 0.361 + 1.349 * v - 0.033 * sin(pi * t) * sin(pi * v),
      sin(24 * pi * t) * (0.013 + 0.021 * sin(pi * v)) - 0.052 * sin(pi * t) * sin(pi * v)]
  }
  for (let i = 0; i < 48; i++)
    for (let j = 0; j < 4; j++)
      b.face(fabric(i, j), fabric(i + 1, j), fabric(i + 1, j + 1), fabric(i, j + 1), j === 0 || j === 3 ? deep : enamel)
  for (let i = 0; i <= 6; i++) b.group((i - 3) * 0.191, 1.71, 0, half, () => b.ring(0, 0, 0, 0.026, 0.005, bronze, 0, 10))
}

/** Short on-call cot folded against the south wall. */
function onCallBed(b: Bench) {
  for (const d of signs) {
    b.bar([d * 0.406, 0.397, -1.078], [d * 0.406, 0.397, 1.085], 0.026, iron)
    for (const k of signs) {
      const h = k < 0 ? 1.031 : 0.643
      b.bar([d * 0.411, 0.022, k * 1.041], [d * 0.411, h, k * 1.041], 0.029, iron)
      b.cyl(d * 0.411, 0.026, k * 1.041, 0.043, 0.052, deep, 0.036, 10)
      b.cable(
        [
          [d * 0.41, h, k * 1.041],
          [d * 0.4, h + 0.063, k * 1.041],
          [d * 0.32, h + 0.095, k * 1.041],
          [0, h + 0.095, k * 1.041]
        ],
        0.03,
        enamel,
        10
      )
    }
  }
  for (const s of signs) b.bar([-0.411, 0.397, 1.041 * s], [0.411, 0.397, 1.041 * s], 0.026, iron)
  for (let i = -5; i <= 5; i++) b.box(0, 0.37, i * 0.189, 0.819, 0.032, 0.102, walnut)
  for (let i = -3; i <= 3; i++) b.bar([i * 0.093, 0.397, -1.041], [i * 0.093, 1.129, -1.041], 0.016, enamel)
  b.bevel(0, 0.476, 0, 0.841, 0.191, 2.062, 0.082, linen, 0, 0, 0, 2)
  b.bevel(0, 0.581, 0.188, 0.864, 0.139, 1.666, 0.069, enamel, 0, 0, 0, 2)
  b.bevel(0, 0.678, -0.81, 0.73, 0.198, 0.366, 0.098, alabaster, 0.13, 0.124, 0, 2)
  b.bevel(0, 0.64, -0.522, 0.89, 0.116, 0.263, 0.056, linen)
  b.box(0, 0.657, 0.656, 0.88, 0.024, 0.442, 0x2e5755)
  for (const s of signs) {
    b.box(0.43 * s, 0.476, 0.656, 0.021, 0.392, 0.443, 0x2e5755)
    b.box(0, 0.671, 0.655 + s * 0.145, 0.877, 0.005, 0.022, ivory)
  }
}

/** Physician's mechanical scale. The vertical staff has two sizes of notch. */
function scales(b: Bench) {
  b.bevel(0, 0.071, 0, 0.494, 0.142, 0.571, 0.062, deep, 0, 0, 0, 2)
  b.bevel(0, 0.137, 0.026, 0.434, 0.046, 0.427, 0.022, iron)
  for (let j = -4; j <= 4; j++) b.box(0.041 * j, 0.164, 0.014, 0.009, 0.011, 0.344, enamel)
  b.box(0, 1.06, -0.202, 0.072, 1.983, 0.06, deep)
  b.box(0, 1.154, -0.17, 0.052, 1.724, 0.015, ivory)
  for (let j = 0; j < 68; j++) b.box(-0.011, 1.961 - j * 0.023, -0.159, j % 5 ? 0.013 : 0.031, 0.005, 0.005, deep)
  b.box(0, 1.801, -0.064, 0.114, 0.032, 0.326, bronze)
  b.box(0, 1.021, -0.182, 0.356, 0.053, 0.137, bronze)
  b.cyl(0, 1.208, -0.161, 0.19, 0.075, deep, undefined, 27, half)
  b.disk(0, 1.208, -0.117, 0.164, ivory, 0, 28)
  b.ring(0, 1.208, -0.113, 0.169, 0.009, gold, 0, 26)
  for (let i = -9; i <= 9; i++) {
    const a = i * 0.224
    b.box(0.122 * sin(a), 1.208 + 0.122 * cos(a), -0.112, 0.008, 0.031, 0.009, iron, 0, 0, -a)
  }
  b.bar([0, 1.208, -0.103], [-0.103, 1.169, -0.103], 0.011, 0x8d332c, 0.003)
  b.cyl(0, 1.208, -0.101, 0.016, 0.015, gold, undefined, 12, half)
}
