/** Small-scale joinery, brassware, upholstery and paper used in the east wing.
 * All tables use the finished writing surface as the height reference.
 */
import {
  Bench,
  type Finish,
  type Vec,
  pi,
  half,
  TWO,
  cos,
  sin,
  rand,
  gold,
  brass,
  bronze,
  ivory,
  ebony,
  mahog,
  walnut,
  wood,
  tex,
  lit
} from './workshop'
export const signs = [-1, 1] as const
export const linen = 0xffebc6,
  alabaster = 0xfffcdf,
  malachite = 0x155854,
  berry = 0x8b2136,
  ginger = 0xb96a32,
  lapis = 0x274669

/** Front-facing local rectangle with an inset highlight. */
export function molding(
  b: Bench,
  x: number,
  y: number,
  z: number,
  w: number,
  h: number,
  c: Finish = bronze,
  t = 0.025,
  depth = 0.024
) {
  for (const d of signs) {
    b.box(x, y + (d * (h - t)) / 2, z, w, t, depth, c)
    b.box(x + (d * (w - t)) / 2, y, z, t, h - 2 * t, depth, c)
  }
}

export function painting(
  b: Bench,
  side: number,
  x: number,
  y: number,
  z: number,
  w: number,
  h: number,
  canvas: number
) {
  b.onWall(side, () =>
    b.group(x, y, z, -half * side, () => {
      // 挂框背板伸到墙面，避免侧看见亮缝。墙纸在距室轴边界 93 mm 处。
      b.box(0, 0, -0.054, w - 0.086, h - 0.082, 0.114, walnut)
      b.box(0, 0, 0.019, w, h, 0.048, wood(0x956452))
      molding(b, 0, 0, 0.057, w, h, gold, 0.033, 0.047)
      molding(b, 0, 0, 0.062, w - 0.084, h - 0.084, bronze, 0.025, 0.035)
      molding(b, 0, 0, 0.08, w - 0.14, h - 0.14, brass, 0.023, 0.032)
      b.panel(0, 0, 0.062, w - 0.176, h - 0.176, tex(canvas, 0xffebd4))
      for (const i of signs)
        for (const j of signs) {
          b.box(i * (w / 2 - 0.047), j * (h / 2 - 0.047), 0.085, 0.087, 0.087, 0.022, gold, 0, 0, pi / 4)
          b.orb(i * (w / 2 - 0.047), j * (h / 2 - 0.047), 0.098, 0.027, 0.027, 0.012, brass, 7)
        }
    })
  )
}

/** Fringe is part of the geometry and reads at foot level. */
export function rug(b: Bench, x: number, z: number, w: number, d: number, tile: number, turn = 0, tint = 0xfff2ea) {
  b.group(x, 0, z, turn, () => {
    b.box(0, 0.01, 0, w, 0.019, d, mahog)
    b.tile(0, 0.02, 0, w, d, tex(tile, tint))
    const rng = rand(19)
    for (const s of signs) {
      b.box(0, 0.016, d * 0.5 * s, w, 0.01, 0.052, 0xd7b788)
      const knots = Math.ceil(w * 26)
      for (let i = 0; i < knots; i++) {
        const u = ((i + 0.5) / knots - 0.5) * w
        const z = s * (d * 0.5 + 0.021)
        const reach = 0.046 + 0.018 * rng(), shear = (rng() - 0.5) * 0.019
        for (const side of signs) {
          const end = z + s * (reach + 0.008 * rng())
          const tip = u + side * 0.008 + shear
          const root = u + side * 0.004
          b.face([root - 0.005, 0.015, z], [tip - 0.005, 0.002, end], [tip + 0.005, 0.002, end],
            [root + 0.005, 0.015, z], i % 3 ? 0xd8b991 : 0xeacfa4)
        }
      }
    }
  })
}

export function turnedLeg(b: Bench, x: number, z: number, h: number, c: Finish = walnut, scale = 1) {
  const points: [number, number][] = [
    [0, 0.03],
    [0.026, 0.033],
    [0.065, 0.047],
    [0.108, 0.04],
    [0.142, 0.024],
    [0.61, 0.044],
    [0.637, 0.052],
    [0.665, 0.047],
    [0.74, 0.028],
    [0.795, 0.056],
    [0.86, 0.063],
    [0.875, 0.033],
    [0.959, 0.045],
    [0.975, 0.055],
    [1, 0.055]
  ]
  b.turn(
    x,
    0,
    z,
    points.map(([y, r]) => [y * h, r * scale]),
    c,
    10
  )
  b.cyl(x, h * 0.653, z, 0.053 * scale, 0.018, gold, undefined, 10)
  b.cyl(x, Math.max(0.0125, h * 0.026), z, 0.034 * scale, 0.025, bronze, undefined, 10)
}

/** Chamfered writing top, stepped edges, apron and brass hardware. */
export function table(b: Bench, w: number, d: number, h: number, c: Finish, drawerCount = 0) {
  const body = h - 0.089
  for (const i of signs)
    for (const j of signs) turnedLeg(b, i * (w / 2 - 0.112), j * (d / 2 - 0.108), body, c, 1.04)
  b.bevel(0, h - 0.039, 0, w, 0.078, d, 0.018, wood(0xf2ceb0))
  b.box(0, h - 0.085, 0, w - 0.075, 0.022, d - 0.072, bronze)
  b.box(0, h - 0.139, 0, w - 0.154, 0.112, d - 0.162, c)
  if (drawerCount > 0)
    for (let i = 0; i < drawerCount; i++) {
      const span = (w - 0.29) / drawerCount
      drawer(b, (i + 0.5 - drawerCount * 0.5) * span, h - 0.164, d / 2 - 0.069, span - 0.016, 0.123, c)
    }
}

export function drawer(b: Bench, x: number, y: number, z: number, w: number, h: number, c: Finish = wood()) {
  b.box(x, y, z, w, h, 0.047, c)
  molding(b, x, y, z + 0.026, w - 0.038, h - 0.028, bronze, 0.012, 0.01)
  for (const i of w > 0.74 ? [-1, 1] : [0]) {
    const at = x + i * w * 0.26
    b.cyl(at, y, z + 0.039, 0.034, 0.029, bronze, undefined, 10, half)
    b.orb(at, y, z + 0.067, 0.024, 0.024, 0.02, brass, 8)
  }
}

/** Burnished stem, silk shade with a brass trim and ribs. */
export function lamp(b: Bench, x: number, y: number, z: number, shade: Finish = 0xe7a554, foot: Finish = bronze) {
  b.group(x, y, z, 0, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.13],
        [0.035, 0.13],
        [0.052, 0.097],
        [0.064, 0.047],
        [0.087, 0.028],
        [0.1, 0.042],
        [0.16, 0.067],
        [0.21, 0.071],
        [0.238, 0.04],
        [0.26, 0.031],
        [0.28, 0.042],
        [0.305, 0.025],
        [0.37, 0.023]
      ],
      foot
    )
    for (const h of [0.025, 0.263, 0.347]) b.cyl(0, h, 0, h === 0.025 ? 0.133 : 0.036, 0.013, brass)
    b.cyl(0, 0.478, 0, 0.242, 0.253, shade, 0.116, 24)
    b.cyl(0, 0.35, 0, 0.235, 0.009, lit, 0.234, 24)
    b.orb(0, 0.332, 0, 0.048, 0.046, 0.048, lit)
    b.cyl(0, 0.615, 0, 0.035, 0.034, bronze, 0.017, 10)
    b.orb(0, 0.647, 0, 0.023, 0.032, 0.023, brass, 10)
    for (const h of [0.354, 0.602]) b.ring(0, h, 0, h > 0.5 ? 0.118 : 0.243, 0.009, gold, half, 24)
    for (let i = 0; i < 8; i++) {
      const a = (i * pi) / 4
      b.bar(
        [sin(a) * 0.241, 0.351, cos(a) * 0.241],
        [sin(a) * 0.117, 0.601, cos(a) * 0.117],
        0.0045,
        gold,
        undefined,
        4
      )
    }
    b.light('bulb', 0, 0.392, 0.01, 3, 0.195)
  })
}

export function book(
  b: Bench,
  x: number,
  y: number,
  z: number,
  w: number,
  d: number,
  h: number,
  c: number,
  angle = 0
) {
  b.group(x, y, z, angle, () => {
    b.box(0, h / 2, 0, w - 0.018, h - 0.01, d - 0.012, ivory)
    b.box(0, 0.007, 0, w, 0.014, d, c)
    b.box(0, h - 0.007, 0, w, 0.014, d, c)
    b.box(-w * 0.48, h / 2, 0, 0.022, h, d, c)
    for (const i of signs) b.box(-w * 0.48, h / 2, d * 0.36 * i, 0.024, h + 0.001, 0.012, gold)
    b.box(0, h + 0.002, 0, w * 0.52, 0.004, d * 0.017, bronze)
  })
}
export function papers(b: Bench, x: number, y: number, z: number, count: number, angle = 0) {
  const rng = rand(Math.abs((x + 1.5 * z) * 26))
  for (let i = 0; i < count; i++) {
    b.group(
      x + (rng() - 0.5) * 0.099,
      y + i * 0.007,
      z + (rng() - 0.5) * 0.062,
      angle + rng() * 0.44 - 0.21,
      () => {
        b.box(0, 0.003, 0, 0.226, 0.006, 0.3, i % 2 ? 0xead4a9 : linen)
        if (i === count - 1) {
          for (let j = 0; j < 8; j++) {
            const w = 0.124 + 0.041 * rng()
            b.tile(-0.081 + w / 2, 0.0066, -0.104 + 0.023 * j, w, 0.003, 0x8c7465)
          }
          b.disk(0.059, 0.0067, 0.099, 0.019, berry, -half, 10)
        }
      }
    )
  }
}
export function trunk(
  b: Bench,
  x: number,
  y: number,
  z: number,
  w: number,
  d: number,
  h: number,
  c: number,
  angle = 0
) {
  b.group(x, y, z, angle, () => {
    b.bevel(0, h / 2, 0, w, h, d, 0.055, c, 0, 0, 0, 2)
    b.box(0, h * 0.66, 0, w + 0.008, 0.012, d + 0.004, ebony)
    for (const s of signs) {
      const at = s * w * 0.313
      b.box(at, h + 0.002, 0, 0.056, 0.011, d - 0.032, 0x4c241b)
      b.box(at, h / 2, d / 2 + 0.004, 0.056, h - 0.012, 0.01, 0x4c241b)
      // 皮带绕到箱背，在开合缝处接合铜铰链。
      b.box(at, h / 2, -d / 2 - 0.004, 0.056, h - 0.022, 0.011, 0x4c241b)
      b.box(at, 0.66 * h, -d / 2 - 0.012, 0.079, 0.092, 0.012, bronze)
      b.cyl(at, 0.66 * h, -d / 2 - 0.022, 0.012, 0.092, gold, undefined, 8, 0, half)
      b.group(s * w / 2, h * 0.429, 0, s * half, () => {
        for (const t of signs) {
          b.box(t * 0.118, 0, 0.007, 0.048, 0.057, 0.016, bronze)
          b.bar([t * 0.118, 0, 0.009], [t * 0.072, -0.04, 0.051], 0.012, gold, undefined, 6)
        }
        b.bar([-0.079, -0.04, 0.051], [0.079, -0.04, 0.051], 0.017, ebony)
      })
      molding(b, at, h * 0.693, d / 2 + 0.016, 0.078, 0.081, gold, 0.012, 0.012)
      b.box(s * w * 0.46, 0.045, d / 2, 0.082, 0.064, 0.013, bronze)
      b.box(s * w * 0.46, h - 0.045, d / 2, 0.082, 0.064, 0.013, bronze)
      b.box(0.115 * s, h * 0.454, d / 2 + 0.02, 0.032, 0.042, 0.045, gold)
    }
    b.cable(
      [
        [-0.115, h * 0.454, d / 2 + 0.014],
        [-0.087, h * 0.352, d / 2 + 0.105],
        [0.087, h * 0.352, d / 2 + 0.105],
        [0.115, h * 0.454, d / 2 + 0.014]
      ],
      0.017,
      ebony
    )
    b.box(0, h * 0.657, d / 2 + 0.012, 0.116, 0.07, 0.014, gold)
    b.box(0, h * 0.657, d / 2 + 0.02, 0.012, 0.027, 0.009, ebony)
  })
}

/** High curved back with turned uprights and velvet upholstery. */
export function chair(b: Bench, x: number, z: number, ry: number, fabric: Finish, arm = false) {
  b.group(x, 0, z, ry, () => {
    for (const i of signs)
      for (const j of signs) {
        turnedLeg(b, i * 0.228, j * 0.199, 0.435, mahog, 0.76)
        if (j < 0) b.bar([i * 0.228, 0.43, -0.199], [i * 0.255, 1.05, -0.294], 0.029, walnut, 0.036)
      }
    b.bevel(0, 0.45, 0, 0.579, 0.084, 0.555, 0.026, wood(0xb38869))
    b.bevel(0, 0.515, 0, 0.55, 0.104, 0.525, 0.048, fabric, 0, 0, 0, 2)
    b.bevel(0, 0.849, -0.257, 0.524, 0.453, 0.09, 0.04, walnut, 0, -0.144)
    b.group(0, 0.849, -0.257, 0, () => {
      b.box(0, 0, -0.047, 0.429, 0.36, 0.016, mahog)
      molding(b, 0, 0, -0.056, 0.4, 0.334, wood(0xc68359), 0.017, 0.01)
      b.bevel(0, 0, -0.057, 0.345, 0.285, 0.023, 0.011, fabric)
    }, -0.144)
    for (const s of signs)
      b.bar([s * 0.228, 0.176, -0.199], [s * 0.228, 0.176, 0.199], 0.014, mahog)
    b.bar([-0.228, 0.176, 0], [0.228, 0.176, 0], 0.016, walnut)
    b.bevel(0, 0.844, -0.218, 0.454, 0.392, 0.091, 0.045, fabric, 0, -0.144, 0, 2)
    for (let i = -1; i <= 1; i++)
      for (const h of [0.775, 0.925])
        b.orb(i * 0.148, h, -0.174 - (h - 0.805) * 0.136, 0.012, 0.012, 0.012, gold, 7)
    b.cable(
      [
        [-0.268, 0.986, -0.283],
        [-0.206, 1.082, -0.3],
        [0, 1.116, -0.309],
        [0.206, 1.082, -0.3],
        [0.268, 0.986, -0.283]
      ],
      0.036,
      walnut,
      16
    )
    if (arm)
      for (const i of signs) {
        b.bar([i * 0.254, 0.461, 0.181], [i * 0.277, 0.711, 0.181], 0.025, walnut)
        b.bevel(i * 0.278, 0.704, 0, 0.072, 0.078, 0.514, 0.033, walnut)
        b.orb(i * 0.277, 0.704, 0.23, 0.039, 0.039, 0.043, bronze)
      }
  })
}

/** Hand-blown vessels with a turned foot, neck and lip. */
export function vessel(
  b: Bench,
  x: number,
  y: number,
  z: number,
  r: number,
  h: number,
  c: Finish,
  label = false
) {
  const profile: [number, number][] = label
    ? [
        [0, 0.84],
        [0.06, 1],
        [0.69, 1],
        [0.74, 0.95],
        [0.81, 0.45],
        [0.894, 0.43],
        [0.905, 0.54],
        [0.94, 0.54],
        [0.946, 0.18]
      ]
    : [
        [0, 0.52],
        [0.09, 0.59],
        [0.14, 0.49],
        [0.31, 0.91],
        [0.54, 1],
        [0.677, 0.83],
        [0.765, 0.449],
        [0.926, 0.398],
        [1, 0.615],
        [0.93, 0.29]
      ]
  b.turn(
    x,
    y,
    z,
    profile.map(([a, d]) => [a * h, d * r]),
    c,
    label ? 9 : 16
  )
  if (label) {
    b.cyl(x, y + h * 0.956, z, r * 0.356, h * 0.12, 0xa46b38, r * 0.453, 7)
    b.cyl(x, y + h * 0.395, z, r * 1.013, h * 0.323, ivory, undefined, 9)
    b.box(x, y + h * 0.41, z + r * 1.011, r * 1.11, h * 0.039, 0.003, 0x62402e)
  } else {
    b.cyl(x, y + h * 0.992, z, r * 0.62, 0.012, gold)
    b.cyl(x, y + h * 0.382, z, r * 0.994, 0.016, brass)
  }
}

/** Long stems, tapering lance leaves, petalled heads in a faience vase. */
export function flowers(b: Bench, x: number, y: number, z: number, blossom: number, ceramic: Finish = lapis) {
  vessel(b, x, y, z, 0.129, 0.322, ceramic)
  for (let i = 0; i < 9; i++) {
    const a = i * 2.4,
      h = 0.55 + 0.09 * cos(6.7 * i),
      r = 0.05 + (0.104 * (i % 4)) / 3
    const p: Vec = [x + cos(a) * r, y + h, z + sin(a) * r]
    b.bar([x, y + 0.26, z], p, 0.005, 0x486339, undefined, 4)
    b.orb(
      x + cos(a) * 0.124,
      y + 0.43,
      z + sin(a) * 0.124,
      0.038,
      0.104,
      0.013,
      i % 2 === 0 ? 0x3c6138 : 0x81954a,
      6,
      -a,
      0,
      -0.799
    )
    for (let j = 0; j < 5; j++)
      b.orb(
        p[0] + 0.031 * cos((j * TWO) / 5),
        p[1],
        p[2] + 0.031 * sin((j * TWO) / 5),
        0.036,
        0.027,
        0.024,
        i % 3 === 2 ? linen : blossom,
        6,
        (-j * TWO) / 5
      )
    b.orb(p[0], p[1] + 0.021, p[2], 0.026, 0.019, 0.026, gold, 6)
  }
}

/** Crescent reading light with a brass mounting plate. The object and its wall
 * live in the same visibility group, so a cutaway cannot leave a flying bulb.
 */
export function readingLight(b: Bench, side: number, x: number, z: number, y = 2.116, r = 3.9) {
  b.onWall(side, () =>
    b.group(x, y, z, -half * side, () => {
      b.cyl(0, 0, -0.055, 0.064, 0.115, bronze, undefined, 12, half)
      b.orb(0, 0, 0, 0.098, 0.196, 0.042, walnut, 14)
      b.orb(0, 0, 0.034, 0.08, 0.156, 0.036, gold, 14)
      b.cable(
        [
          [0, -0.017, 0.064],
          [0, -0.038, 0.225],
          [0, 0.051, 0.323],
          [0, 0.149, 0.318]
        ],
        0.021,
        bronze
      )
      b.cable(
        [
          [0, -0.121, 0.053],
          [0, -0.111, 0.192],
          [0, -0.024, 0.238]
        ],
        0.012,
        gold
      )
      b.cyl(0, 0.125, 0.322, 0.109, 0.05, bronze, 0.082)
      b.turn(
        0,
        0.139,
        0.322,
        [
          [0.006, 0.068],
          [0.083, 0.128],
          [0.197, 0.126],
          [0.284, 0.069],
          [0.311, 0.028]
        ],
        lit,
        14
      )
      b.orb(0, 0.457, 0.322, 0.043, 0.058, 0.046, brass, 9)
      b.ring(0, 0.186, 0.322, 0.118, 0.009, brass, half, 16)
      b.light('bulb', 0, 0.292, 0.395, r, 0.183)
    })
  )
}

/** Tailor's hat and walking sticks. */
export function coatStand(b: Bench, x: number, z: number, cloth: number) {
  b.group(x, 0, z, 0.19, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0.001, 0.252],
        [0.037, 0.281],
        [0.069, 0.205],
        [0.094, 0.124],
        [0.168, 0.045],
        [0.214, 0.059],
        [0.292, 0.039],
        [1.407, 0.031],
        [1.488, 0.063],
        [1.538, 0.034],
        [1.774, 0.039],
        [1.849, 0.07],
        [1.927, 0.019]
      ],
      walnut,
      15
    )
    for (let i = 0; i < 4; i++)
      b.group(0, 0, 0, i * half, () => {
        b.cable(
          [
            [0, 1.714, 0.019],
            [0, 1.562, 0.181],
            [0, 1.632, 0.255],
            [0, 1.705, 0.25]
          ],
          0.021,
          bronze,
          12
        )
        b.orb(0, 1.709, 0.246, 0.034, 0.033, 0.033, brass, 8)
        b.cable(
          [
            [0, 1.414, 0.02],
            [0, 1.311, 0.117],
            [0, 1.378, 0.168]
          ],
          0.013,
          gold,
          8
        )
      })
    b.group(
      0,
      1.718,
      0.236,
      0.345,
      () => {
        b.orb(0, 0, 0, 0.221, 0.024, 0.173, cloth)
        b.turn(
          0,
          0,
          0,
          [
            [0.01, 0.141],
            [0.124, 0.128],
            [0.153, 0.086],
            [0.146, 0.003]
          ],
          cloth
        )
        b.cyl(0, 0.043, 0, 0.145, 0.031, ebony, 0.144)
      },
      -0.326,
      0.09
    )
    b.group(0.126, 0.009, 0.181, -0.22, () => {
      b.bar([0.114, 0, -0.012], [-0.021, 0.951, -0.111], 0.014, mahog)
      b.cable(
        [
          [-0.021, 0.951, -0.111],
          [-0.057, 1.038, -0.109],
          [-0.138, 1.017, -0.109],
          [-0.136, 0.972, -0.109]
        ],
        0.019,
        brass,
        11
      )
    })
  })
}
