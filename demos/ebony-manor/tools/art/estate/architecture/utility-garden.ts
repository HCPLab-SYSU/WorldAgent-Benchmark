/** An Edwardian glasshouse, with a clear axial route between the two doors. */
import {
  type Bench,
  type Vec,
  lit,
  pi,
  half,
  TWO,
  sin,
  cos,
  wood,
  brass,
  gold,
  bronze,
  ivory,
  ebony,
  mahog,
  tex,
} from './workshop'
import {
  arbor,
  camellia,
  citrus,
  climbing,
  colours,
  orchid,
  palm,
  posy,
  potted,
  pottery,
} from './utility-botany'
import { sides, sea, bottle } from './utility-shop'
import { sconce } from './luminaires'

const verdigris = 0x25504a
const porcelain = 0xf8eed8
const copperOxide = 0x457669

// 内玻璃与外檐共用圆心与拱角。每块窗格独有 0～1 UV，霜边由真实压条定位。
function winterVault(b: Bench) {
  b.begin('glass', 'high')
  const glazing = tex(42)
  const radius = 3.866,
    axis = 3.788 + 2.075 - radius,
    step = Math.acos(1 - 2.075 / radius) / 8
  const point = (x: number, i: number, inset = 0.065): Vec => [
    x,
    axis + (radius - inset) * cos(i * step),
    (radius - inset) * sin(i * step),
  ]
  const bays = Array.from({ length: 11 }, (_, j) => (j === 0 ? -4.974 : j === 10 ? 4.974 : (j - 5) * 1.097))
  for (let i = -8; i < 8; i++) {
    for (let j = 1; j < bays.length; j++) {
      const a = bays[j - 1], c = bays[j]
      b.face(point(a, i), point(c, i), point(c, i + 1), point(a, i + 1), glazing)
    }
    // 脊檩下有连续铜边。其余细檩沿玻璃拼缝嵌入拱肋。
    if (i === 0) {
      b.box(0, 5.76, 0, 9.94, 0.164, 0.123, verdigris)
      b.box(0, 5.675, 0, 9.94, 0.016, 0.146, bronze)
    } else {
      b.bar(point(-4.974, i, 0.083), point(4.974, i, 0.083), 0.023, verdigris)
    }
    for (const k of sides) {
      const a = point(k * 4.974, i), d = point(k * 4.974, i + 1)
      b.face([a[0], 3.72, a[2]], [d[0], 3.72, d[2]], d, a, glazing)
      if (i > -8) b.bar([k * 4.951, 3.729, a[2]], [k * 4.951, a[1], a[2]], 0.026, verdigris)
    }
  }
  for (const k of sides) {
    b.box(0, 3.71, k * 3.358, 10, 0.192, 0.188, verdigris)
    b.box(k * 4.936, 3.71, 0, 0.15, 0.183, 6.79, verdigris)
    b.box(k * 4.914, 3.672, 0, 0.145, 0.025, 6.79, brass)
    // 端墙扇窗的横档收进拱肋，两端止于玻璃轮廓。
    b.box(k * 4.947, 4.615, 0, 0.056, 0.045, 5.446, verdigris)
    b.box(k * 4.925, 4.603, 0, 0.018, 0.018, 5.441, bronze)
  }
  for (let j = -5; j <= 5; j++) {
    const end = Math.abs(j) === 5
    const x = end ? Math.sign(j) * 4.933 : j * 1.097
    const principal = j % 2 === 0
    const rib = Array.from({ length: 17 }, (_, i) => point(x, i - 8, principal ? 0.125 : 0.093))
    b.cable(rib, principal ? 0.069 : 0.039, verdigris, 24)
    if (!principal) continue
    // 铜镶边落在拱肋内缘。下弦的高度也对应两只吊篮的挂环。
    b.cable(Array.from({ length: 17 }, (_, i) => point(x, i - 8, 0.19)), 0.013, bronze, 24)
    b.box(x, 3.726, 0, 0.079, 0.077, 6.711, verdigris)
    b.box(x, 3.688, 0, 0.104, 0.018, 6.704, copperOxide)
    for (const k of sides) {
      b.box(x, 3.716, k * 3.251, 0.227, 0.192, 0.247, verdigris)
      b.box(x, 3.641, k * 3.245, 0.242, 0.024, 0.256, bronze)
      b.box(x, 3.819, k * 3.256, 0.218, 0.048, 0.229, copperOxide)
      // 铸铁撑臂连接下弦、拱脚与拱肋。圆花嵌在三角区内。
      b.bar([x, 3.726, k * 2.036], point(x, k * 6, 0.125), 0.041, verdigris)
      b.cyl(x, 3.736, k * 2.036, 0.074, 0.119, bronze, 0.074, 10, 0, half)
      b.group(x, 4.044, k * 2.712, half, () => {
        b.ring(0, 0, 0, 0.268, 0.024, verdigris, 0, 20)
        b.bar([-0.268, 0, 0], [0.268, 0, 0], 0.013, bronze)
        b.bar([0, -0.268, 0], [0, 0.268, 0], 0.013, bronze)
        b.cyl(0, 0, 0, 0.057, 0.076, gold, 0.057, 8, half)
      })
    }
    // 吊杆端头设金属套箍和下弦托板，中央长杆接入脊檩。
    for (const i of [-3, 0, 3]) {
      const top = point(x, i, 0.125)
      const z = top[2]
      b.bar([x, 3.726, z], top, i ? 0.017 : 0.022, bronze)
      b.cyl(x, top[1] - 0.107, z, 0.044, 0.136, verdigris, 0.069, 8)
      b.cyl(x, top[1] - 0.173, z, 0.05, 0.028, gold, 0.05, 8)
      b.box(x, 3.726, z, 0.126, 0.128, 0.127, verdigris)
      b.cyl(x, 3.813, z, 0.064, 0.087, bronze, 0.031, 8)
      b.cyl(x, 3.653, z, 0.073, 0.03, gold, 0.073, 8)
      b.cyl(x, 3.631, z, 0.031, 0.034, bronze, 0.057, 8)
    }
  }
}

// 南侧回水管沿墙落地，供暖排管与盆栽之间保持检修空隙。
function radiator(b: Bench) {
  b.group(2.441, 0, 3.067, pi, () => {
    for (const y of [0.195, 0.752]) b.bar([-0.913, y, 0], [0.913, y, 0], 0.046, bronze, 0.046, 12)
    for (let i = -6; i <= 6; i++) {
      const x = i * 0.126
      for (const k of sides) b.cyl(x, 0.473, k * 0.071, 0.042, 0.56, verdigris, 0.042, 10)
      for (const y of [0.195, 0.752]) b.bar([x, y, -0.089], [x, y, 0.089], 0.067, verdigris, 0.067, 10)
      if (Math.abs(i) === 5) {
        b.cyl(x, 0.088, 0, 0.064, 0.175, verdigris, 0.052, 8)
        b.box(x, 0.02, 0, 0.13, 0.039, 0.219, bronze)
      }
    }
    for (const k of sides) {
      b.cyl(k * 0.899, 0.388, 0, 0.031, 0.776, bronze)
      for (const y of [0.051, 0.195, 0.752]) b.cyl(k * 0.899, y, 0, 0.059, 0.083, gold, 0.059, 8)
    }
    b.cyl(0.899, 0.842, 0, 0.017, 0.108, brass)
    b.ring(0.899, 0.896, 0, 0.091, 0.013, verdigris, half, 16)
    for (const a of [0, half]) b.box(0.899, 0.896, 0, 0.184, 0.016, 0.017, verdigris, a)
  })
}

function specimenStairs(b: Bench, x: number, z: number, yaw: number) {
  b.group(x, 0, z, yaw, () => {
    for (let i = 0; i < 3; i++) {
      const h = 0.385 + 0.364 * i,
        d = 0.322 - 0.376 * i
      for (const k of sides) {
        b.bar([1.259 * k, 0, d], [1.259 * k, h, d], 0.022, bottle, 0.022, 8)
        b.cyl(1.259 * k, 0.031, d, 0.066, 0.062, bronze, 0.045, 8)
        b.box(k * 1.26, h, d, 0.065, 0.065, 0.39, verdigris)
        if (i < 2) {
          b.bar([1.26 * k, h, d], [1.26 * k, h + 0.364, d - 0.376], 0.019, bronze, 0.019, 8)
          b.ring(1.26 * k, h + 0.096, d - 0.287, 0.091, 0.009, gold, 0, 12)
        }
      }
      b.bevel(0, h, d, 2.777, 0.073, 0.361, 0.009, copperOxide)
      b.box(0, h + 0.01, d + 0.179, 2.773, 0.009, 0.016, brass)
      for (const k of sides) {
        b.box(0, h - 0.026, d + k * 0.174, 2.76, 0.021, 0.019, verdigris)
        for (const a of [0.76, 1.26])
          b.bar([k * a, h - 0.012, d + 0.177], [k * a, h - 0.012, d + 0.19], 0.013, bronze, 0.01, 6)
      }
      const count = i === 1 ? 4 : 5
      for (let j = 0; j < count; j++) {
        const a = ((j + 0.5 - count * 0.5) * 2.646) / count,
          ix = i * count + j
        const bloom = ix % 3 === 0 ? 0 : colours[ix % colours.length]
        const radius = 0.136 + b.r * 0.057
        const species = i === 2 ? 'orchid' : !bloom ? 'fern' : 'rosette'
        potted(b, a, h + 0.036, d, radius, bloom, pottery[ix % pottery.length], 1.461 + b.r * 0.551, species)
        if (i === 2) orchid(b, a, h + 0.036 + radius * 1.206, d, j)
        if (ix % 4 === 1) {
          b.bar([a + 0.058, h + 0.139, d + 0.047], [a + 0.138, h + 0.36, d + 0.179], 0.004, bronze, 0.004, 5)
          b.box(a + 0.138, h + 0.355, d + 0.179, 0.107, 0.062, 0.006, ivory, 0, -0.326)
          b.box(a + 0.138, h + 0.356, d + 0.183, 0.071, 0.005, 0.002, bronze, 0, -0.326)
        }
      }
    }
    for (const k of sides)
      b.bar([1.26 * k, 0.024, 0.295], [-1.26 * k, 1.103, -0.388], 0.012, verdigris, 0.012, 6)
  })
}

function stargazer(b: Bench, x: number, z: number) {
  b.group(x, 0, z, 0.32, () => {
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.43],
        [0.056, 0.451],
        [0.071, 0.431],
        [0.128, 0.37],
        [0.191, 0.31],
        [0.23, 0.25],
        [0.263, 0.228],
        [0.355, 0.141],
        [0.783, 0.112],
        [0.814, 0.154],
        [0.864, 0.169],
        [0.905, 0.121],
        [0.945, 0.263],
        [1.045, 0.263],
        [1.064, 0],
      ],
      verdigris,
      20,
    )
    for (const [y, r] of [
      [0.071, 0.43],
      [0.194, 0.301],
      [0.263, 0.228],
      [0.367, 0.136],
      [0.766, 0.123],
      [0.849, 0.17],
      [1.022, 0.262],
    ])
      b.ring(0, y, 0, r, 0.017, gold, half, 20)
    for (let i = 0; i < 8; i++) {
      b.group(0, 0.34, 0, (i * pi) / 4, () => {
        b.bar([0, 0, 0.132], [0, 0.44, 0.106], 0.012, bronze, 0.012, 6)
      })
    }
    b.cyl(0, 1.11, 0, 0.061, 0.203, brass)
    b.turn(
      0,
      1.147,
      0,
      [
        [0, 0.07],
        [0.024, 0.094],
        [0.069, 0.107],
        [0.088, 0.082],
        [0.088, 0],
      ],
      bronze,
    )
    b.group(
      0,
      1.755,
      0,
      0.265,
      () => {
        b.ring(0, 0, 0, 0.564, 0.031, gold, 0, 44)
        b.ring(0, 0, 0, 0.51, 0.021, copperOxide, half, 40)
        for (const g of [-1, 0, 1])
          b.group(0, 0, 0, g * 1.04, () => b.ring(0, 0, 0, 0.462, 0.014, brass, 0, 32))
        for (const k of sides) b.ring(0, k * 0.204, 0, 0.418, 0.018, gold, half, 32)
        b.cyl(0, 0, 0, 0.021, 1.498, brass, 0.021, 12)
        b.orb(0, 0, 0, 0.161, 0.161, 0.161, gold, 16)
        for (const k of sides) b.orb(0, k * 0.661, 0, 0.051, 0.056, 0.051, gold)
        for (let i = 0; i < 16; i++) {
          const theta = (i * TWO) / 16
          b.box(0.507 * sin(theta), 0.507 * cos(theta), 0, 0.018, 0.088, 0.018, gold, 0, 0, -theta)
        }
        b.group(0, 0, 0, 0.6, () => b.ring(0, 0, 0, 0.537, 0.023, bronze, 1.18, 36))
      },
      0,
      -0.362,
    )
  })
}

function bistroChair(b: Bench, x: number, z: number, yaw: number) {
  b.group(x, 0, z, yaw, () => {
    for (const i of sides) {
      for (const j of sides) {
        b.bar([i * 0.229, 0, j * 0.224], [i * 0.167, 0.44, j * 0.16], 0.021, verdigris, 0.019, 8)
        b.cyl(i * 0.229, 0.019, j * 0.224, 0.033, 0.031, gold)
      }
      b.cable(
        [
          [0.166 * i, 0.382, -0.161],
          [0.206 * i, 0.54, -0.212],
          [0.238 * i, 0.768, -0.26],
          [0.222 * i, 0.862, -0.285],
        ],
        0.022,
        verdigris,
      )
      b.ring(i * 0.085, 0.742, -0.25, 0.087, 0.01, bronze, 0.183, 16)
    }
    b.ring(0, 0.213, 0, 0.284, 0.012, gold, half, 26)
    b.ring(0, 0.818, -0.264, 0.228, 0.023, bottle, 0.19, 25, pi)
    b.ring(0, 0.818, -0.264, 0.18, 0.012, bronze, 0.19, 25, pi)
    b.bar([0, 0.48, -0.214], [0, 0.964, -0.296], 0.012, gold)
    b.orb(0, 0.821, -0.244, 0.041, 0.041, 0.041, brass)
    b.cyl(0, 0.444, 0, 0.298, 0.052, verdigris, 0.298, 26)
    b.cyl(0, 0.496, 0, 0.287, 0.063, 0xb34932, 0.27, 26)
    b.ring(0, 0.512, 0, 0.281, 0.008, ivory, half, 26)
  })
}

function tea(b: Bench) {
  b.group(2.545, 0, 0.242, -0.039, () => {
    bistroChair(b, 0.112, -0.935, 0.109)
    bistroChair(b, -0.121, 1.043, pi + 0.13)
    b.turn(
      0,
      0,
      0,
      [
        [0, 0.33],
        [0.06, 0.333],
        [0.09, 0.28],
        [0.148, 0.107],
        [0.273, 0.061],
        [0.565, 0.059],
        [0.601, 0.123],
        [0.69, 0.153],
        [0.735, 0.267],
      ],
      verdigris,
      20,
    )
    for (let i = 0; i < 5; i++)
      b.group(0, 0, 0, (i * TWO) / 5, () => {
        b.cable(
          [
            [0, 0.392, 0.045],
            [0, 0.584, 0.146],
            [0, 0.624, 0.276],
            [0, 0.591, 0.328],
            [0, 0.513, 0.289],
            [0, 0.597, 0.211],
            [0, 0.716, 0.43],
          ],
          0.012,
          bronze,
        )
      })
    b.cyl(0, 0.76, 0, 0.605, 0.061, ebony, 0.605, 42)
    b.ring(0, 0.785, 0, 0.601, 0.017, gold, half, 40)
    b.disk(0, 0.794, 0, 0.581, tex(14), -half, 44)
    b.group(0.283, 0.8, -0.018, 0.24, () => {
      b.turn(
        0,
        0,
        0,
        [
          [0, 0.051],
          [0.023, 0.063],
          [0.049, 0.097],
          [0.099, 0.106],
          [0.154, 0.081],
          [0.176, 0.052],
          [0.194, 0.044],
          [0.204, 0.006],
        ],
        porcelain,
      )
      b.cable(
        [
          [-0.084, 0.062, 0],
          [-0.123, 0.079, 0],
          [-0.149, 0.137, 0],
          [-0.189, 0.183, 0],
          [-0.205, 0.181, 0],
        ],
        0.018,
        porcelain,
      )
      b.ring(0.104, 0.1, 0, 0.068, 0.011, gold, 0, 18)
      b.ring(0, 0.074, 0, 0.103, 0.006, verdigris, half, 20)
      b.ring(0, 0.18, 0, 0.053, 0.005, gold, half, 18)
      b.orb(0, 0.212, 0, 0.017, 0.019, 0.017, gold, 8)
    })
    for (const k of sides) {
      const z = k * 0.348
      b.cyl(0, 0.804, z, 0.118, 0.013, porcelain, 0.118, 18)
      b.cyl(0, 0.858, z, 0.046, 0.092, porcelain, 0.069, 18)
      b.cyl(0, 0.906, z, 0.058, 0.003, mahog, 0.058, 16)
      b.ring(0, 0.903, z, 0.068, 0.004, gold, half, 18)
      b.ring(0.073 * k, 0.867, z, 0.024, 0.005, porcelain, 0, 12)
    }
    potted(b, -0.254, 0.8, 0.051, 0.095, 0xf8d7bc, verdigris, 1.82)
    posy(b, -0.254, 0.912, 0.051)
    b.box(-0.232, 0.819, -0.214, 0.181, 0.043, 0.251, 0x8c3d23, -0.37)
    b.box(-0.234, 0.826, -0.214, 0.169, 0.031, 0.245, ivory, -0.37)
    b.box(-0.232, 0.843, -0.214, 0.181, 0.007, 0.251, 0x8c3d23, -0.37)
  })
}

function hanging(b: Bench, x: number, z: number) {
  const y = 1.946
  for (let i = 0; i < 3; i++) {
    const a = (i * TWO) / 3
    b.bar([x, y + 1.332, z], [x + 0.246 * sin(a), y + 0.243, z + 0.246 * cos(a)], 0.009, bronze, 0.009, 5)
  }
  b.bar([x, y + 1.332, z], [x, 3.726, z], 0.011, bronze)
  b.ring(x, 3.691, z, 0.047, 0.009, gold, 0, 12)
  b.ring(x, y + 0.238, z, 0.246, 0.014, gold, half, 16)
  for (let i = 0; i < 6; i++) {
    const a = (i * TWO) / 6
    b.cable(
      [
        [x, y - 0.011, z],
        [x + 0.166 * sin(a), y, z + 0.166 * cos(a)],
        [x + 0.241 * sin(a), y + 0.238, z + 0.241 * cos(a)],
      ],
      0.008,
      bronze,
      7,
    )
  }
  potted(b, x, y, z, 0.251, 0xe4a0a2, verdigris)
}

export function glass(b: Bench) {
  // The brass inlaid water-lily is flush with the aisle.
  b.disk(0, 0.022, 0, 1.148, bottle, -half, 62)
  b.disk(0, 0.024, 0, 1.112, gold, -half, 62)
  b.disk(0, 0.026, 0, 1.075, 0x183a39, -half, 62)
  b.ring(0, 0.03, 0, 0.953, 0.009, brass, half, 50)
  for (let j = 0; j < 24; j++)
    b.group(0, 0.031, 0, (j * TWO) / 24, () => {
      b.tile(0, 0, 1.023, 0.047, 0.047, ivory, pi / 4)
      const r = j % 2 === 0 ? 0.914 : 0.664
      const w = j % 2 === 0 ? 0.109 : 0.067
      b.face(
        [0.004, 0.001, 0.061],
        [-w, 0.001, r * 0.628],
        [0, 0.001, r],
        [w, 0.001, r * 0.628],
        j % 2 === 0 ? 0x679178 : gold,
      )
      b.face(
        [0.002, 0.003, 0.161],
        [-w * 0.479, 0.003, r * 0.614],
        [0, 0.003, r * 0.88],
        [w * 0.479, 0.003, r * 0.614],
        j % 2 === 0 ? ivory : 0xf6cd70,
      )
    })
  b.disk(0, 0.036, 0, 0.174, bronze, -half, 24)
  b.disk(0, 0.039, 0, 0.146, brass, -half, 24)
  // Never plant on the straight north/south path.
  for (const k of sides) {
    for (const dz of [-2.34, 0, 2.34]) {
      b.tile(k * 1.162, 0.012, dz, 0.071, 2.339, sea)
      b.tile(k * 1.096, 0.014, dz, 0.028, 2.339, gold)
    }
  }
  b.onWall(0, () => {
    b.group(0, 0, -2.956, 0, () => arbor(b))
    // 一盏鹅颈罩灯从花架上方向下照亮深色叶片。
    b.group(-2.792, 3.166, -2.112, 0, () => {
      b.cable(
        [
          [0, 0.051, -1.318],
          [0, 0.054, -0.766],
          [0, 0.11, -0.261],
          [0, 0.109, -0.07],
          [0, 0, 0],
        ],
        0.021,
        bronze,
        13,
      )
      b.bar([0, 0.051, -1.306], [0, 0.051, -1.187], 0.106, bronze, 0.082, 12)
      b.cyl(0, -0.038, 0, 0.08, 0.111, bronze, 0.047)
      b.turn(
        0,
        -0.213,
        0,
        [
          [0, 0.228],
          [0.024, 0.223],
          [0.088, 0.114],
          [0.142, 0.071],
          [0.142, 0],
        ],
        verdigris,
        22,
      )
      b.ring(0, -0.213, 0, 0.224, 0.012, gold, half, 22)
      b.orb(0, -0.213, 0, 0.116, 0.056, 0.116, lit)
      b.light('bulb', 0, -0.381, 0, 3.62, 0.133)
    })
  })
  climbing(b, -2.78, 0.023, -3.083, 0)
  b.group(-2.791, 0, -2.553, 0, () => {
    b.bevel(0, 0.273, 0, 2.482, 0.474, 0.717, 0.054, verdigris)
    b.box(0, 0.41, 0, 2.517, 0.042, 0.739, bronze)
    b.box(0, 0.49, 0, 2.539, 0.051, 0.759, brass)
    b.box(0, 0.515, 0, 2.329, 0.019, 0.623, ebony)
    b.group(0, 0, -0.117, 0, () => camellia(b))
    for (const k of sides) {
      b.box(0, 0.104, k * 0.358, 2.432, 0.044, 0.034, bronze)
      for (let i = -4; i <= 4; i++) {
        b.box(i * 0.263, 0.249, k * 0.36, 0.218, 0.207, 0.023, bottle)
        b.box(i * 0.263, 0.249, k * 0.381, 0.08, 0.08, 0.02, copperOxide, 0, 0, pi / 4)
        b.orb(i * 0.263, 0.249, k * 0.394, 0.021, 0.021, 0.01, gold, 7)
      }
    }
    for (let i = 0; i < 6; i++) {
      potted(b, (i - 2.5) * 0.376, 0.524, 0.129, 0.174, colours[(i + 3) % 7], bottle, 1.124 + b.r * 0.822)
      b.box((i - 2.5) * 0.376, 0.079, 0, 0.066, 0.158, 0.51, bottle)
    }
  })
  palm(b, -3.501, -0.482, 0.397, 0x347169)
  palm(b, 4.033, -1.448, 0.314, 0x9c5137)
  citrus(b, -3.611, 2.124, 0.864)
  citrus(b, 4.016, 2.358, 0.634)
  stargazer(b, -2.223, 0.276)
  potted(b, -2.513, 0.02, 2.263, 0.22, 0xe37975, 0xba7746, 2.1)
  potted(b, -2.863, 0.02, 2.676, 0.178, 0xeac973, verdigris)
  potted(b, -3.393, 0.02, 0.872, 0.269, 0xf7ddad, porcelain)
  specimenStairs(b, 2.717, -2.503, 0)
  b.group(4.296, 0, 0.368, -half, () => {
    b.box(0, 0.641, 0, 2.208, 0.056, 0.568, wood())
    for (const i of sides) {
      for (const k of sides) b.bar([i, 0, k * 0.221], [i, 0.625, k * 0.221], 0.029, verdigris)
      b.ring(i * 0.717, 0.397, 0.205, 0.195, 0.019, bronze, 0, 18)
      b.bar([i, 0.221, 0.211], [0, 0.617, 0.211], 0.013, bottle)
    }
    for (let i = 0; i < 5; i++)
      potted(
        b,
        (i - 2) * 0.427,
        0.673,
        0,
        0.164 + b.r * 0.041,
        [0xeb9ab0, 0xf6dcab, 0xef8d6a][i % 3],
        pottery[i],
        1.73,
      )
  })
  tea(b)
  b.onWall(2, () => radiator(b))
  b.onWall(0, () => sconce(b, 2.48, 2.206, -3.357, 3.19))
  b.onWall(2, () => b.group(0, 0, 0, pi, () => sconce(b, 2.718, 2.343, -3.352, 3.2)))
  b.onWall(1, () => hanging(b, 4.388, 0.373))
  b.onWall(3, () => hanging(b, -4.388, 1.098))
  winterVault(b)
}
