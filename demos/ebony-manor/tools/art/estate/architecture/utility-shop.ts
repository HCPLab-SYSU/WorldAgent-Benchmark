/** Small fixtures shared by the service wing. All dimensions in metres. */
import {
  type Bench,
  type Finish,
  half,
  TWO,
  sin,
  cos,
  wood,
  oak,
  ebony,
  lit,
  brass,
  bronze,
  gold,
  ivory,
  iron,
} from './workshop'

export const bottle = 0x1a5148
export const sea = 0x307062
export const shadow = 0x122530
export const steel = 0x869492
export const copper = 0xb66339
export const vermilion = 0xa32e22
export const bright = 0xdb5030
export const sides = [-1, 1] as const

/** Front-facing discs and radial arrays shared by gauge, shaft and valve. */
export function boss(
  b: Bench,
  x: number,
  y: number,
  z: number,
  radius: number,
  depth: number,
  c: Finish,
  n = 20,
) {
  b.cyl(x, y, z, radius, depth, c, radius, n, half)
}

export function dial(b: Bench, x: number, y: number, z: number, radius: number, angle: number) {
  b.group(
    x,
    y,
    z,
    0,
    () => {
      boss(b, 0, 0, 0, 0.16, 0.07, shadow)
      boss(b, 0, 0, 0.045, 0.156, 0.046, gold, 24)
      boss(b, 0, 0, 0.07, 0.14, 0.009, ivory, 28)
      b.ring(0, 0, 0.073, 0.145, 0.008, brass, 0, 24)
      for (let i = 0; i <= 18; i++) {
        const a = (i - 9) * 0.255,
          major = i % 3 === 0
        b.box(
          0.109 * sin(a),
          0.109 * cos(a),
          0.076,
          0.008,
          major ? 0.036 : 0.018,
          0.003,
          i >= 15 ? vermilion : shadow,
          0,
          0,
          -a,
        )
      }
      b.box(0.034 * sin(angle), 0.034 * cos(angle), 0.08, 0.009, 0.137, 0.003, vermilion, 0, 0, -angle)
      boss(b, 0, 0, 0.083, 0.017, 0.007, ebony, 10)
      b.box(0, -0.078, 0.077, 0.067, 0.012, 0.003, bronze)
    },
    0,
    0,
    radius / 0.16,
  )
}

export function valve(b: Bench, x: number, y: number, z: number, r: number) {
  b.group(
    x,
    y,
    z,
    0,
    () => {
      boss(b, 0, 0, -0.076, 0.034, 0.19, bronze, 10)
      b.ring(0, 0, 0, 0.14, 0.018, bright, 0, 24)
      for (let i = 0; i < 5; i++) {
        const a = (TWO * i) / 5
        b.bar([0, 0, 0], [0.14 * sin(a), 0.14 * cos(a), 0], 0.015, vermilion, 0.012, 6)
      }
      boss(b, 0, 0, 0.01, 0.046, 0.049, vermilion, 12)
      boss(b, 0, 0, 0.045, 0.024, 0.032, brass, 6)
    },
    0,
    0,
    r / 0.14,
  )
}

export function crate(b: Bench, x: number, y: number, z: number, rot = 0, w = 0.84, d = 0.54, h = 0.56) {
  b.group(x, y, z, rot, () => {
    b.box(0, h / 2, 0, w - 0.045, h - 0.025, d - 0.045, ebony)
    for (const i of [-1, 0, 1]) {
      b.box(0, h * (i / 3 + 0.5), 0, w, h / 3 - 0.011, d, wood(i === 1 ? 0xd49772 : 0xd7b387))
    }
    for (const k of sides) {
      for (const a of sides) {
        b.box(a * (w / 2 - 0.055), h / 2, k * (d / 2 + 0.015), 0.074, h, 0.048, oak)
        for (const j of [0.067, h - 0.067])
          boss(b, a * (w / 2 - 0.055), j, k * (d / 2 + 0.042), 0.012, 0.01, iron, 6)
      }
      b.box(k * (w * 0.5 - 0.058), h + 0.01, 0, 0.083, 0.036, d + 0.07, wood())
    }
  })
}

export function gooseLamp(b: Bench, x: number, y: number, z: number, rot = 0) {
  b.group(x, y, z, rot, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0.005, 0.137],
        [0.017, 0.14],
        [0.033, 0.124],
        [0.05, 0.078],
        [0.086, 0.052],
        [0.1, 0.021],
      ],
      bottle,
    )
    b.cyl(0, 0.11, 0, 0.035, 0.06, brass)
    b.cable(
      [
        [0, 0.09, 0],
        [0, 0.42, 0],
        [0.06, 0.644, 0],
        [0.24, 0.755, 0],
        [0.39, 0.707, 0],
        [0.424, 0.652, 0],
      ],
      0.016,
      bronze,
      16,
    )
    b.group(
      0.43,
      0.65,
      0,
      0,
      () => {
        b.turn(
          0,
          -0.21,
          0,
          [
            [0, 0.185],
            [0.024, 0.186],
            [0.128, 0.12],
            [0.173, 0.067],
            [0.2, 0.041],
          ],
          bottle,
          24,
        )
        b.ring(0, -0.198, 0, 0.18, 0.009, gold, half, 24)
        b.cyl(0, -0.008, 0, 0.05, 0.057, gold)
        b.orb(0, -0.215, 0, 0.088, 0.068, 0.088, lit, 10)
        b.light('bulb', 0, -0.266, 0, 2.4, 0.17)
      },
      0,
      0.26,
    )
  })
}

export function wrench(b: Bench, x: number, y: number, z: number, tilt: number, size: number) {
  b.group(
    x,
    y,
    z,
    0,
    () => {
      b.bevel(0, 0, 0, 0.047, 0.311, 0.024, 0.01, steel)
      b.box(0, 0, 0.014, 0.021, 0.235, 0.003, iron)
      b.ring(0, -0.178, 0, 0.036, 0.012, steel, 0, 10)
      boss(b, 0, 0.153, 0, 0.045, 0.025, steel, 10)
      for (const k of sides) b.box(k * 0.042, 0.179, 0, 0.019, 0.066, 0.026, steel, 0, 0, -k * 0.2)
    },
    0,
    tilt,
    size,
  )
}

export function bench(b: Bench, x: number, z: number, length: number, yaw: number) {
  b.group(x, 0, z, yaw, () => {
    for (const k of sides) {
      for (const j of sides) {
        b.box(k * (length / 2 - 0.16), 0.43, j * 0.292, 0.11, 0.86, 0.104, wood(0xcaa880))
        b.box(k * (length / 2 - 0.16), 0.076, j * 0.292, 0.125, 0.15, 0.119, iron)
      }
      b.box(k * (length / 2 - 0.16), 0.69, 0, 0.092, 0.13, 0.75, wood())
    }
    b.box(0, 0.242, 0, length - 0.11, 0.06, 0.63, wood())
    b.box(0, 0.788, 0, length - 0.14, 0.183, 0.673, wood(0x8f775e))
    b.bevel(0, 0.908, 0, length, 0.096, 0.846, 0.022, wood(0xeacb9b))
    for (let i = 0; i < 4; i++) {
      const w = (length - 0.42) / 4,
        a = (i - 1.5) * w
      b.box(a, 0.795, 0.348, w - 0.009, 0.155, 0.029, wood())
      b.box(a, 0.791, 0.384, 0.164, 0.028, 0.032, bronze)
      for (const k of sides) b.box(a + k * 0.074, 0.79, 0.37, 0.019, 0.039, 0.035, brass)
    }
  })
}
