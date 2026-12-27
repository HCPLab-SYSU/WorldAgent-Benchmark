/** Oak built-ins, pressed brass escutcheons and the house's star-shaped motif. */
import {
  Bench,
  type Finish,
  pi,
  half,
  sin,
  cos,
  TWO,
  ebony,
  gold,
  brass,
  bronze,
  ivory,
  walnut,
  mahog,
  wood,
  tex,
  lit,
} from './workshop'
import { china, cobalt, bottle, jug, stackedDishes } from './supper-service'

export function rosette(
  b: Bench,
  x: number,
  y: number,
  z: number,
  size: number,
  colour: Finish = gold,
) {
  for (let i = 0; i < 4; i++) {
    const a = (i * pi) / 4
    b.panel(x, y, z + 0.0005 * i, size, size * 0.265, colour, 0, 0, a)
  }
  b.disk(x, y, z + 0.003, size * 0.116, brass, 0, 8)
}
export function railFrame(
  b: Bench,
  x: number,
  y: number,
  z: number,
  w: number,
  h: number,
  r: number,
  c: Finish,
  depth: number,
) {
  for (const side of [-1, 1]) {
    b.box(x + (side * (w - r)) / 2, y, z, r, h, depth, c)
    b.box(x, y + (side * (h - r)) / 2, z, w - 2 * r, r, depth, c)
  }
}

export function art(b: Bench, x: number, y: number, w: number, h: number, index: number) {
  b.group(x, y, 0.169, 0, () => {
    b.box(0, 0, 0, w + 0.21, h + 0.21, 0.065, ebony)
    railFrame(b, 0, 0, 0.043, w + 0.181, h + 0.181, 0.072, bronze, 0.072)
    railFrame(b, 0, 0, 0.065, w + 0.164, h + 0.164, 0.022, brass, 0.057)
    railFrame(b, 0, 0, 0.067, w + 0.098, h + 0.098, 0.024, mahog, 0.033)
    railFrame(b, 0, 0, 0.057, w + 0.055, h + 0.055, 0.033, gold, 0.054)
    b.panel(0, 0, 0.035, w, h, tex(index))
    b.box(0, -h / 2 - 0.074, 0.098, w * 0.2, 0.05, 0.013, gold)
    for (const a of [-1, 1])
      for (const d of [-1, 1]) rosette(b, a * (w * 0.5 + 0.058), d * (h * 0.5 + 0.058), 0.096, 0.11)
  })
}

export function sconce(b: Bench, x: number, y: number, paired = false) {
  b.group(x, y, 0.219, 0, () => {
    b.orb(0, -0.048, 0, 0.089, 0.174, 0.034, bronze)
    b.orb(0, -0.048, 0.021, 0.07, 0.16, 0.031, gold)
    for (const sign of paired ? [-1, 1] : [0]) {
      const w = sign * 0.116
      b.cable(
        [
          [0, -0.064, 0.011],
          [w * 0.6, -0.095, 0.17],
          [w, -0.025, 0.247],
          [w, 0.155, 0.253],
        ],
        0.019,
        bronze,
      )
      b.cyl(w, 0.145, 0.247, 0.077, 0.074, gold, 0.055, 14)
      b.orb(w, 0.243, 0.247, 0.088, 0.133, 0.088, lit)
      b.turn(
        w,
        0.174,
        0.247,
        [
          [0, 0.121],
          [0.04, 0.102],
          [0.216, 0.071],
          [0.221, 0.078],
        ],
        [0xffd3ad, 32],
        14,
      )
      b.cyl(w, 0.172, 0.247, 0.123, 0.017, brass, 0.123, 14)
      b.cyl(w, 0.39, 0.247, 0.08, 0.013, gold, 0.078, 14)
    }
    b.light('bulb', 0, 0.178, 0.256, 3.74, 0.255)
  })
}
export function cupboardBase(b: Bench, w: number, d: number, count: number, green = false) {
  // Top at y=0.98 m. Pivot is the centre of the cabinet footprint.
  const front = d / 2
  const lacquer = green ? 0x35594f : mahog
  const inset = green ? 0x477868 : wood(0xc89487)
  b.box(0, 0.515, 0, w, 0.808, d, lacquer)
  b.box(0, 0.115, 0, w + 0.055, 0.11, d + 0.058, ebony)
  b.box(0, 0.178, 0, w + 0.039, 0.035, d + 0.039, green ? 0x487763 : walnut)
  b.box(0, 0.85, 0, w + 0.044, 0.079, d + 0.061, green ? 0x294440 : wood(0xc4947e))
  b.box(0, 0.888, 0, w + 0.063, 0.014, d + 0.07, gold)
  b.bevel(0, 0.938, 0, w + 0.107, 0.084, d + 0.106, 0.023, green ? wood(0xfbeace) : wood(0xe6c0ae))
  const col = (w - 0.1) / count
  // Stiles and fielded back panels remain visible even when the wall cuts away.
  for (const end of [-1, 1]) {
    b.box(end * (w * 0.5 - 0.037), 0.49, -front - 0.016, 0.075, 0.613, 0.041, lacquer)
    b.group(end * w * 0.5, 0.498, 0, end * half, () => {
      b.box(0, 0, 0.006, d - 0.108, 0.53, 0.016, inset)
      railFrame(b, 0, 0, 0.016, d - 0.089, 0.554, 0.036, lacquer, 0.024)
      railFrame(b, 0, 0, 0.016, d - 0.218, 0.42, 0.011, green ? 0x294440 : bronze, 0.008)
    })
  }
  for (const height of [0.221, 0.773]) b.box(0, height, -front - 0.015, w, 0.029, 0.031, lacquer)
  for (let k = 0; k < count; k++) {
    const x = (k + 0.5 - count / 2) * col
    b.box(x, 0.492, -front - 0.011, col - 0.061, 0.488, 0.023, inset)
    railFrame(b, x, 0.493, -front - 0.025, col - 0.121, 0.428, 0.013, lacquer, 0.015)
    b.box(x, 0.453, front + 0.015, col - 0.024, 0.496, 0.035, inset)
    railFrame(b, x, 0.452, front + 0.032, col - 0.094, 0.428, 0.019, lacquer, 0.026)
    b.box(x, 0.755, front + 0.017, col - 0.024, 0.09, 0.041, inset)
    b.cyl(x, 0.753, front + 0.06, 0.025, 0.054, gold, 0.021, 9, half)
    b.cyl(x + (k % 2 ? -0.31 : 0.31) * col, 0.571, front + 0.057, 0.021, 0.04, brass, 0.022, 9, half)
    for (const y of [0.286, 0.621]) {
      const hinge = x + (k % 2 ? 1 : -1) * (col / 2 - 0.02)
      b.cyl(hinge, y, front + 0.038, 0.011, 0.078, bronze, 0.011, 6)
    }
    if (!green) rosette(b, x, 0.459, front + 0.037, 0.085, bronze)
  }
  for (const side of [-1, 1]) {
    b.box(side * (w * 0.5 - 0.025), 0.516, front + 0.03, 0.058, 0.646, 0.061, lacquer)
    for (const h of [0.21, 0.799])
      b.box(side * (w * 0.5 - 0.025), h, front + 0.041, 0.072, 0.03, 0.079, bronze)
    for (const end of [-1, 1])
      b.orb(side * (w / 2 - 0.12), 0.062, end * (d / 2 - 0.06), 0.068, 0.062, 0.068, ebony, 8)
  }
}
export function hutch(b: Bench, kitchen: boolean) {
  cupboardBase(b, 2.59, 0.727, 4, kitchen)
  b.onWall(kitchen ? 3 : 2, () => mountedDresser(b, kitchen))
}
function mountedDresser(b: Bench, kitchen: boolean) {
  const dark = kitchen ? 0x30473f : 0x351924
  const edge = kitchen ? 0x588070 : 0x84412a
  const panel = kitchen ? 0x537366 : 0x693526
  b.box(0, 1.785, -0.33, 2.51, 1.61, 0.059, dark)
  for (let i = -9; i <= 9; i++) b.box(i * 0.129, 1.748, -0.288, 0.124, 1.51, 0.056, panel)
  for (const x of [-1.233, 1.233]) {
    b.box(x, 1.77, -0.13, 0.089, 1.572, 0.4, edge)
    b.cyl(x, 1.36, 0.097, 0.039, 0.69, edge, 0.034, 9)
    for (const h of [1.04, 1.647, 2.38]) b.cyl(x, h, 0.095, 0.053, 0.057, bronze, 0.047, 9)
    b.turn(
      x,
      2.677,
      -0.129,
      [
        [0, 0.063],
        [0.046, 0.037],
        [0.087, 0.068],
        [0.14, 0.034],
        [0.19, 0],
      ],
      bronze,
      10,
    )
  }
  for (const y of [1.61, 2.029, 2.45]) {
    b.box(0, y, -0.093, 2.557, 0.067, 0.478, edge)
    b.box(0, y - 0.021, 0.153, 2.581, 0.029, 0.028, dark)
    b.box(0, y + 0.018, 0.147, 2.544, 0.016, 0.025, bronze)
    if (y < 2.4) {
      b.bar([-1.16, y + 0.095, 0.107], [1.16, y + 0.095, 0.107], 0.011, bronze)
      for (const x of [-1.156, 0, 1.156]) b.cyl(x, y + 0.065, 0.107, 0.011, 0.074, bronze, 0.013, 6)
    }
  }
  b.box(0, 2.512, -0.122, 2.589, 0.128, 0.497, edge)
  b.box(0, 2.577, -0.122, 2.661, 0.047, 0.521, dark)
  b.box(0, 2.611, -0.122, 2.7, 0.017, 0.57, bronze)
  b.box(0, 2.647, -0.122, 2.729, 0.062, 0.587, edge)
  for (let i = -9; i <= 9; i++) b.box(i * 0.129, 2.537, 0.15, 0.065, 0.061, 0.048, bronze)
  // 立盘的双道木槽和后挡条。
  for (const z of [-0.16, -0.1]) b.box(0, 2.075, z, 2.351, 0.032, 0.027, dark)
  b.box(0, 2.245, -0.208, 2.351, 0.032, 0.12, panel)
  for (let i = 0; i < 6; i++) {
    const x = (i - 2.5) * 0.382,
      h = 2.222
    b.cyl(x, h, -0.13, 0.157, 0.04, china, 0.161, 18, half)
    b.cyl(x, h, -0.104, 0.142, 0.01, cobalt, 0.142, 18, half)
    b.disk(x, h, -0.096, 0.125, china, 0, 18)
    b.disk(x, h, -0.095, 0.071, cobalt, 0, 14)
    rosette(b, x, h, -0.091, 0.111, ivory)
  }
  for (let i = 0; i < 6; i++) {
    b.group((i - 2.5) * 0.375, 1.644, -0.074, 0.13 * sin(i), () => {
      if (i % 3 === 0) jug(b, i === 0 ? china : 0xc0b399)
      else if (kitchen || i % 2) stackedDishes(b, 0, 0, 0, 4 + (i % 3), 0.128)
      else {
        bottle(b, -0.056, 0, 0, i)
        bottle(b, 0.07, 0, 0.023, i + 1, 0.88)
      }
    })
  }
}
export function trolley(b: Bench) {
  // Fluted drinks cart, two stacked trays and a swept brass handle.
  for (const x of [-0.44, 0.44])
    for (const z of [-0.251, 0.251]) {
      b.cyl(x, 0.47, z, 0.025, 0.693, bronze, 0.021, 8)
      b.orb(x, 0.838, z, 0.039, 0.04, 0.039, brass, 8)
      b.cyl(x, 0.11, z, 0.11, 0.039, ebony, 0.11, 16, half)
      b.cyl(x, 0.11, z, 0.085, 0.042, gold, 0.085, 16, half)
      b.cyl(x, 0.11, z, 0.071, 0.045, 0x372a2c, 0.071, 16, half)
      b.cyl(x, 0.11, z, 0.022, 0.096, brass, 0.022, 10, half)
      for (const side of [-1, 1]) b.box(x, 0.165, z + side * 0.033, 0.033, 0.138, 0.014, bronze)
    }
  for (const y of [0.25, 0.761]) {
    b.bevel(0, y, 0, 1.02, 0.045, 0.62, 0.022, wood(0xd6bfaa))
    for (const side of [-1, 1]) {
      b.box(0, y + 0.037, 0.294 * side, 1.02, 0.043, 0.024, gold)
      b.box(0.487 * side, y + 0.037, 0, 0.024, 0.043, 0.575, gold)
    }
  }
  b.cable(
    [
      [-0.435, 0.814, -0.235],
      [-0.589, 0.947, -0.222],
      [-0.626, 0.96, 0.011],
      [-0.589, 0.947, 0.222],
      [-0.435, 0.814, 0.235],
    ],
    0.018,
    brass,
    14,
  )
  for (const x of [-0.33, -0.107, 0.137]) stackedDishes(b, x, 0.276, 0.01, 4, 0.106)
}
export function willow(b: Bench, x: number, y: number, z: number) {
  b.turn(
    x,
    y,
    z,
    [
      [0, 0.113],
      [0.039, 0.113],
      [0.167, 0.175],
      [0.279, 0.152],
      [0.341, 0.081],
      [0.388, 0.083],
      [0.396, 0.101],
      [0.407, 0.095],
    ],
    cobalt,
    14,
  )
  for (const [h, r] of [
    [0.08, 0.14],
    [0.133, 0.166],
    [0.24, 0.166],
    [0.355, 0.085],
  ]) {
    b.cyl(x, y + h, z, r, 0.018, china, r, 14)
  }
  for (let k = 0; k < 11; k++) {
    const a = (k * TWO) / 11,
      h = 0.64 + 0.186 * sin(a * 3),
      w = 0.195 + 0.038 * cos(a * 4)
    const X = x + w * sin(a),
      Z = z + w * cos(a)
    b.bar([x, y + 0.36, z], [X, y + h, Z], 0.005, 0x375532, 0.003, 5)
    b.orb(x + (X - x) * 0.75, y + 0.515, z + (Z - z) * 0.75, 0.038, 0.017, 0.115, 0x607737, 6, a, -0.59)
    const col = [0xc44349, 0xefe4cb, 0xd08c58][k % 3]
    for (let p = 0; p < 4; p++) {
      const u = p * half
      b.orb(X + 0.029 * sin(u), y + h, Z + 0.029 * cos(u), 0.037, 0.028, 0.035, col, 6, u, 0.26)
    }
    b.orb(X, y + h + 0.016, Z, 0.019, 0.019, 0.019, brass, 6)
  }
}
