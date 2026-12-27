/** Turn-of-the-century walnut furniture. Each maker works in cabinet-local metres. */
import {
  Bench,
  type Finish,
  brass,
  bronze,
  cos,
  ebony,
  gold,
  half,
  lit,
  pi,
  sin,
  tex,
  walnut,
  wood,
} from './workshop'

export const dark = wood(0xb5a4aa)
export const burl = wood(0xe9c5a5)
export const redwood = wood(0xcc9a95)
export const linen = 0xffedd2
export const leather = 0x1c493f
export const sides = [-1, 1] as const

/** Raised bolection with an inset highlight. Positive Z faces the room. */
export function trim(
  b: Bench,
  x: number,
  y: number,
  z: number,
  w: number,
  h: number,
  width: number,
  rise: number,
  c: Finish,
) {
  for (const s of sides) {
    b.box(x + (s * (w - width)) / 2, y, z, width, h, rise, c)
    b.box(x, y + (s * (h - width)) / 2, z, w - width * 2, width, rise, c)
  }
}
export function picture(b: Bench, index: number, w: number, h: number) {
  b.box(0, 0, 0.037, w + 0.22, h + 0.22, 0.074, dark)
  trim(b, 0, 0, 0.082, w + 0.202, h + 0.202, 0.018, 0.036, bronze)
  trim(b, 0, 0, 0.087, w + 0.165, h + 0.165, 0.046, 0.073, gold)
  trim(b, 0, 0, 0.107, w + 0.166, h + 0.166, 0.012, 0.04, brass)
  trim(b, 0, 0, 0.079, w + 0.084, h + 0.084, 0.033, 0.033, ebony)
  trim(b, 0, 0, 0.085, w + 0.038, h + 0.038, 0.018, 0.035, brass)
  for (const i of sides)
    for (const j of sides) {
      b.box((i * (w + 0.119)) / 2, (j * (h + 0.119)) / 2, 0.125, 0.068, 0.068, 0.01, bronze, 0, 0, pi / 4)
      b.orb((i * (w + 0.119)) / 2, (j * (h + 0.119)) / 2, 0.132, 0.022, 0.022, 0.012, brass, 8)
    }
  b.panel(0, 0, 0.075, w + 0.004, h + 0.004, tex(16 + index))
}
/** A rug has an actual low edge and cotton fringe so it reads from the free camera. */
export function rug(b: Bench, x: number, z: number, w: number, d: number, index: number) {
  b.box(x, 0.012, z, w, 0.021, d, 0x49182a)
  b.tile(x, 0.023, z, w, d, tex(index, 0xf3e7d5))
  const strands = Math.round(w * 30)
  for (const s of sides)
    for (let i = 0; i < strands; i++) {
      b.box(
        x - w / 2 + (w * (i + 0.5)) / strands,
        0.017,
        z + s * (d / 2 + 0.033),
        0.024,
        0.009,
        0.065 + b.r * 0.028,
        0xd9bd91,
        b.r * 0.05,
      )
    }
}
export function pull(b: Bench, x: number, y: number, z: number) {
  b.cyl(x, y, z + 0.012, 0.022, 0.023, bronze, 0.028, 12, half)
  b.cyl(x, y, z + 0.03, 0.011, 0.019, brass, 0.019, 10, half)
  b.orb(x, y, z + 0.047, 0.022, 0.021, 0.015, gold, 8)
}
export function drawer(b: Bench, x: number, y: number, z: number, w: number, h: number, c: Finish = burl) {
  b.box(x, y, z, w - 0.009, h - 0.009, 0.025, c)
  trim(b, x, y, z + 0.018, w - 0.042, h - 0.03, 0.012, 0.013, walnut)
  if (w > 0.74) for (const s of sides) pull(b, x + s * w * 0.28, y, z + 0.011)
  else pull(b, x, y, z + 0.011)
}
export function lowCabinet(b: Bench, w: number, h: number, d: number, rows = 3) {
  for (const i of sides)
    for (const j of sides)
      b.turn(
        i * (w / 2 - 0.08),
        0,
        j * (d / 2 - 0.073),
        [
          [0, 0.039],
          [0.023, 0.05],
          [0.061, 0.046],
          [0.085, 0.075],
          [0.142, 0.074],
        ],
        dark,
        10,
      )
  b.box(0, h / 2 + 0.034, 0, w - 0.052, h - 0.184, d - 0.041, dark)
  for (const s of sides)
    b.group(s * (w / 2 - 0.026), h / 2 + 0.046, 0, s * half, () => {
      b.panel(0, 0, 0.003, d - 0.108, h - 0.268, redwood)
      trim(b, 0, 0, 0.012, d - 0.112, h - 0.274, 0.026, 0.024, walnut)
      trim(b, 0, 0, 0.009, d - 0.195, h - 0.355, 0.009, 0.015, bronze)
    })
  b.group(0, h / 2 + 0.046, -d / 2 + 0.02, pi, () => {
    trim(b, 0, 0, 0.008, w - 0.117, h - 0.271, 0.021, 0.016, walnut)
    trim(b, 0, 0, 0.007, w - 0.169, h - 0.328, 0.008, 0.011, bronze)
  })
  b.bevel(0, 0.135, 0, w, 0.06, d, 0.012, dark)
  b.box(0, 0.173, 0, w - 0.018, 0.026, d - 0.01, walnut)
  for (const s of sides) b.box(s * (w / 2 - 0.045), h / 2 + 0.036, d / 2 - 0.028, 0.05, h - 0.135, 0.064, redwood)
  const pitch = (h - 0.25) / rows
  for (let i = 0; i < rows; i++) drawer(b, 0, 0.188 + pitch * (i + 0.5), d * 0.5 - 0.012, w - 0.134, pitch)
  b.box(0, h - 0.067, 0, w, 0.029, d + 0.012, walnut)
  b.bevel(0, h - 0.025, 0, w + 0.038, 0.05, d + 0.041, 0.012, redwood)
}
export function book(b: Bench, cover: Finish, thickness = 0.053) {
  b.box(0, thickness / 2, 0, 0.217, thickness - 0.009, 0.294, 0xdfca9e)
  for (const y of [0.004, thickness - 0.004]) b.box(0, y, 0, 0.229, 0.008, 0.306, cover)
  b.box(-0.108, thickness / 2, 0, 0.015, thickness, 0.306, cover)
  b.box(0, thickness + 0.001, -0.038, 0.096, 0.003, 0.038, bronze)
  for (const z of [-0.12, 0.12]) b.box(-0.108, thickness / 2, z, 0.017, thickness + 0.002, 0.006, brass)
}
export function inkwork(b: Bench, x: number, y: number, z: number, angle: number) {
  b.group(x, y, z, angle, () => {
    b.box(0, 0.002, 0, 0.217, 0.004, 0.304, 0xf6dfb5)
    b.tile(-0.033, 0.0045, -0.108, 0.105, 0.01, 0x806449)
    for (let l = 0; l < 11; l++) {
      const line = 0.118 + 0.049 * b.r
      b.tile(-0.083 + line / 2, 0.0046, -0.074 + l * 0.015, line, 0.003, 0x977c5f)
    }
    b.disk(0.057, 0.005, 0.112, 0.019, 0x8e2a26)
  })
}
/** The electric leaded shade encloses a small frosted bulb. */
export function lamp(b: Bench, shade: Finish) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.122],
      [0.016, 0.127],
      [0.033, 0.118],
      [0.051, 0.07],
      [0.054, 0.052],
      [0.116, 0.025],
      [0.285, 0.016],
      [0.312, 0.04],
      [0.335, 0.027],
      [0.421, 0.014],
    ],
    bronze,
    16,
  )
  for (const y of [0.08, 0.164, 0.271]) b.cyl(0, y, 0, 0.028, 0.013, gold, 0.028, 12)
  b.orb(0, 0.413, 0, 0.063, 0.082, 0.063, lit, 12)
  b.turn(
    0,
    0.377,
    0,
    [
      [0, 0.203],
      [0.041, 0.194],
      [0.109, 0.133],
      [0.177, 0.071],
      [0.191, 0.054],
    ],
    shade,
    16,
  )
  for (const [y, r] of [
    [0.377, 0.205],
    [0.419, 0.196],
    [0.486, 0.134],
    [0.553, 0.074],
  ])
    b.ring(0, y, 0, r, 0.0065, brass, half, 16)
  for (let i = 0; i < 8; i++) {
    const a = (i * pi) / 4
    b.cable(
      [
        [0.205 * cos(a), 0.377, 0.205 * sin(a)],
        [0.196 * cos(a), 0.419, 0.196 * sin(a)],
        [0.074 * cos(a), 0.553, 0.074 * sin(a)],
      ],
      0.0045,
      bronze,
      5,
    )
  }
  b.cyl(0, 0.566, 0, 0.057, 0.026, bronze, 0.037)
  b.orb(0, 0.602, 0, 0.024, 0.036, 0.024, gold, 8)
  b.bar([0.111, 0.388, 0], [0.111, 0.287, 0], 0.003, brass)
  b.orb(0.111, 0.277, 0, 0.008, 0.013, 0.008, brass, 7)
  b.light('bulb', 0, 0.321, 0.039, 3.25, 0.203)
}
export function wingChair(b: Bench, hide: Finish) {
  for (const side of sides)
    for (const z of sides)
      b.turn(
        side * 0.309,
        0,
        z * 0.299,
        [
          [0, 0.03],
          [0.026, 0.038],
          [0.048, 0.03],
          [0.104, 0.04],
          [0.123, 0.035],
          [0.26, 0.054],
        ],
        walnut,
        10,
      )
  b.bevel(0, 0.262, 0.002, 0.82, 0.156, 0.76, 0.046, dark)
  b.bevel(0, 0.373, 0.008, 0.801, 0.21, 0.768, 0.084, hide, 0, 0, 0, 2)
  b.bevel(0, 0.811, -0.311, 0.805, 0.968, 0.198, 0.089, hide, 0, -0.13, 0, 2)
  b.bevel(0, 0.881, -0.216, 0.67, 0.757, 0.106, 0.052, hide, 0, -0.131, 0, 2)
  // 背幅随椅背后倾，底部接到座框。沿轮廓缝一圈皮革滚边。
  b.group(0, 0.811, -0.311, pi, () => {
    b.bevel(0, 0, 0.097, 0.66, 0.817, 0.025, 0.012, hide)
    trim(b, 0, 0, 0.111, 0.626, 0.775, 0.009, 0.008, ebony)
    for (const s of sides) {
      b.box(s * 0.34, -0.284, 0.093, 0.036, 0.295, 0.026, dark)
      for (const y of [-0.364, 0.364]) b.cyl(s * 0.29, y, 0.113, 0.011, 0.009, bronze, 0.009, 8, half)
    }
  }, 0.13)
  for (const s of sides) {
    b.bevel(s * 0.386, 0.463, 0.012, 0.143, 0.402, 0.788, 0.069, hide, 0, 0, 0, 2)
    b.cyl(s * 0.391, 0.655, 0.012, 0.109, 0.806, hide, 0.109, 16, half)
    b.ring(s * 0.391, 0.655, 0.417, 0.083, 0.007, bronze, 0, 18)
    b.orb(s * 0.391, 0.655, 0.423, 0.057, 0.057, 0.021, hide)
    b.bevel(s * 0.36, 0.939, -0.187, 0.114, 0.567, 0.264, 0.055, hide, 0.09 * s, -0.263, 0.073 * s, 2)
    b.box(s * 0.456, 0.454, 0.013, 0.008, 0.012, 0.64, ebony)
    b.box(s * 0.407, 0.232, 0, 0.013, 0.014, 0.682, bronze)
    b.cable(
      [
        [s * 0.433, 0.664, 0.249],
        [s * 0.413, 0.712, 0.003],
        [s * 0.384, 1.126, -0.114],
        [s * 0.343, 1.223, -0.216],
      ],
      0.022,
      redwood,
    )
    for (let k = 0; k < 7; k++) b.orb(s * 0.378, 0.308 + k * 0.03, 0.409, 0.007, 0.007, 0.006, brass, 6)
  }
  for (let y = 0; y < 5; y++)
    for (let x = 0; x < 4 - (y % 2); x++)
      b.orb(
        (x - 1.5 + (y % 2) * 0.5) * 0.14,
        0.599 + 0.125 * y,
        -0.125 - y * 0.0165,
        0.016,
        0.016,
        0.012,
        0x452021,
        7,
      )
}
export function leaves(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.162],
      [0.043, 0.175],
      [0.354, 0.24],
      [0.371, 0.255],
      [0.421, 0.255],
      [0.438, 0.25],
    ],
    0x35575a,
    14,
  )
  b.cyl(0, 0.414, 0, 0.232, 0.026, 0x34261c)
  b.ring(0, 0.404, 0, 0.255, 0.009, gold, half, 14)
  b.cyl(0, 0.025, 0, 0.194, 0.05, 0x253640, 0.19, 16)
  b.ring(0, 0.061, 0, 0.182, 0.008, bronze, half, 16)
  b.ring(0, 0.348, 0, 0.241, 0.008, bronze, half, 16)
  for (let i = 0; i < 14; i++) b.group(0, 0, 0, ((i + 0.5) * pi) / 7, () => {
    b.bar([0, 0.069, 0.175], [0, 0.341, 0.232], 0.008, 0x427072, 0.011, 5)
  })
  for (let j = 0; j < 12; j++) {
    const a = j * 2.41,
      r = 0.31 + b.r * 0.239,
      y = 0.85 + b.r * 0.64
    b.group(0, 0.435, 0, a, () => {
      b.bar([0, 0, 0], [0, (y - 0.435) * 0.72, r * 0.369], 0.009, 0x536426, 0.007, 6)
      const tone = [0x517649, 0x316243, 0x8b9a42, 0x3f7545][j % 4]
      const point = (f: number, s: number): [number, number, number] => {
        const w = (0.072 + 0.014 * cos(j)) * sin(pi * f)
        return [
          w * s + 0.048 * sin(j * 2 + f) * f,
          (y - 0.435) * (0.718 + 0.295 * sin(f * 2.88)) - w * (0.36 * Math.abs(s) + 0.29 * s * sin(j + f)),
          r * (0.367 + f * 0.628) - 0.21 * w * Math.abs(s),
        ]
      }
      for (let i = 0; i < 9; i++) {
        const a = i / 9, d = (i + 1) / 9
        for (const s of sides) b.face(point(a, s * 0.031), point(d, s * 0.031), point(d, s), point(a, s), tone)
        b.face(point(a, -0.031), point(d, -0.031), point(d, 0.031), point(a, 0.031), 0x99a65d)
      }
    })
  }
}
