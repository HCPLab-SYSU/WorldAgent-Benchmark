/** The writer's suite. A book-lover's narrow filing case, piles of quires,
 * a green-shaded task lamp and a cast-iron carriage typewriter. */
import {
  Bench,
  type Vec,
  half,
  pi,
  TWO,
  cos,
  sin,
  bronze,
  gold,
  brass,
  ivory,
  ebony,
  walnut,
  ink,
  lit,
  wood,
  tex,
  rand
} from './workshop'
import {
  readingLight,
  linen,
  alabaster,
  malachite,
  lapis,
  berry,
  signs,
  drawer,
  chair,
  book,
  rug,
  table,
  papers,
  molding,
  painting,
  lamp,
  trunk
} from './suites-craft'
import { fringedThrow } from './suites-textiles'

const satin = 0x63314b
const noir = 0x18232d
const pine = wood(0x99654b)
const jackets = [0x773c28, malachite, lapis, berry, 0x66405d, 0x414235, 0x95501a, 0x3f2524]

// 页块沿书脊下凹。纸边、封面和丝带分别造型，行纹只表示排版密度。
function openVolume(b: Bench) {
  const rng = rand(1971)
  b.bevel(0, 0.007, 0, 0.485, 0.014, 0.339, 0.006, berry)
  b.cyl(0, 0.015, 0, 0.015, 0.343, walnut, undefined, 10, half)
  for (const s of signs) {
    const page = (u: number, z: number, offset = 0): Vec => [
      s * (0.002 + 0.228 * u),
      0.036 + 0.028 * sin(u * pi) + (s < 0 ? 0.008 : -0.009) * u + offset,
      z
    ]
    for (let i = 0; i < 12; i++) {
      const u = i / 12, v = (i + 1) / 12
      b.face(page(u, -0.159), page(u, 0.159), page(v, 0.159), page(v, -0.159), alabaster)
      for (const z of [-0.159, 0.159]) {
        const a = page(u, z), d = page(v, z)
        b.face(a, d, [d[0], 0.013, z], [a[0], 0.013, z], ivory)
      }
    }
    const x = s * 0.23
    b.face(page(1, -0.159), [x, 0.013, -0.159], [x, 0.013, 0.159], page(1, 0.159), ivory)
    for (let line = 0; line < 19; line++) {
      if (line === 6 || line === 14) continue
      const z = -0.122 + line * 0.013
      const end = line === 5 || line === 13 ? 0.62 : 0.84 + 0.052 * rng()
      for (let i = 0; i < 6; i++) {
        const u = 0.159 + (end - 0.159) * i / 6, v = u + (end - 0.159) / 6
        b.face(page(u, z, 0.001), page(u, z + 0.002, 0.001), page(v, z + 0.002, 0.001), page(v, z, 0.001), 0x8e7363)
      }
    }
  }
  b.box(0, 0.038, 0.001, 0.012, 0.003, 0.325, 0x883b28)
  b.bar([0, 0.037, 0.159], [-0.009, 0.018, 0.175], 0.005, berry, undefined, 5)
  b.bar([-0.009, 0.018, 0.175], [-0.058, 0.004, 0.203], 0.005, berry, undefined, 5)
}

// 卧榻旁浅进深的两层期刊架，沿墙留出门口横向视线和下方过道。
function periodicals(b: Bench) {
  b.onWall(1, () => b.group(4.857, 1.295, 2.594, -half, () => {
    b.box(0, 0.531, 0, 1.646, 1.122, 0.103, pine)
    b.box(0, 0.545, 0.052, 1.541, 1.012, 0.023, walnut)
    b.bevel(0, 1.115, 0.088, 1.744, 0.078, 0.308, 0.023, pine)
    b.box(0, 1.07, 0.094, 1.703, 0.014, 0.255, bronze)
    for (const s of signs) {
      b.box(s * 0.789, 0.533, 0.122, 0.049, 1.094, 0.245, pine)
      b.box(s * 0.789, 0.537, 0.248, 0.012, 1.009, 0.009, bronze)
    }
    for (let j = 0; j < 2; j++) {
      const y = j * 0.521
      b.box(0, y, 0.119, 1.662, 0.054, 0.279, pine)
      b.box(0, y + 0.056, 0.234, 1.555, 0.072, 0.032, walnut)
      b.bar([-0.793, y + 0.18, 0.219], [0.793, y + 0.18, 0.219], 0.012, gold)
      for (let i = 0; i < 5; i++) {
        if (i === 1 && j === 0) continue
        const h = 0.322 + 0.073 * sin(i * 1.738 + j)
        const w = 0.23 + 0.027 * cos(4.62 * i)
        b.group((i - 2) * 0.293, y + 0.034, 0.166, 0.016, () => {
          b.box(0, h / 2, 0, w, h, 0.021, jackets[(j * 4 + i + 3) % 8])
          b.box(0, h / 2, 0.012, w - 0.026, h - 0.033, 0.004, i % 2 ? ivory : linen)
          b.panel(0, h * 0.47, 0.015, w - 0.062, h * 0.428, tex(28 + (i + 2 * j) % 4))
          for (const k of [0.76, 0.831])
            b.box(0, h * k, 0.016, w * (k < 0.8 ? 0.403 : 0.648), 0.008, 0.003, noir)
        }, -0.204, 0.044 * sin(i * 2.16 + j))
      }
    }
  }))
}

function typewriter(b: Bench) {
  const nickel = 0xb9adb0
  b.bevel(0, 0.052, 0, 0.558, 0.097, 0.416, 0.025, noir)
  b.box(0, 0.097, 0, 0.557, 0.017, 0.407, bronze)
  b.bevel(0, 0.153, -0.116, 0.526, 0.163, 0.217, 0.036, noir)
  b.bevel(0, 0.134, 0.063, 0.496, 0.042, 0.247, 0.017, ink, 0, 0.233)
  // Enameled keys, type bars, metallic spacebar, return lever and platen.
  for (let j = 0; j < 4; j++)
    for (let i = 0; i < 10; i++) {
      const x = (i - 4.5) * 0.043 + ((j % 2) - 0.5) * 0.013,
        y = 0.176 - 0.012 * j,
        z = -0.003 + 0.053 * j
      b.cyl(x, y, z, 0.018, 0.019, bronze, undefined, 8)
      b.cyl(x, y + 0.011, z, 0.015, 0.004, alabaster, undefined, 8)
      b.box(x, y + 0.014, z, 0.007, 0.002, 0.011, ink)
    }
  b.bevel(0, 0.123, 0.187, 0.269, 0.023, 0.025, 0.007, nickel)
  for (const s of signs) {
    b.cyl(0.309 * s, 0.251, -0.177, 0.046, 0.052, ink, undefined, 11, 0, half)
    b.cyl(0.309 * s, 0.251, -0.177, 0.047, 0.01, bronze, undefined, 11, 0, half)
    b.cyl(0.183 * s, 0.235, -0.059, 0.063, 0.013, bronze, undefined, 17)
    b.cyl(0.183 * s, 0.244, -0.059, 0.046, 0.006, noir, undefined, 17)
    b.bar([s * 0.232, 0.178, -0.172], [s * 0.228, 0.317, -0.176], 0.018, noir)
  }
  b.cyl(0, 0.251, -0.177, 0.048, 0.593, ink, undefined, 22, 0, half)
  b.cyl(0, 0.315, -0.173, 0.01, 0.53, nickel, undefined, 8, 0, half)
  b.bar([-0.229, 0.308, -0.18], [-0.324, 0.362, -0.064], 0.014, nickel)
  b.bar([-0.324, 0.362, -0.064], [-0.387, 0.362, -0.064], 0.02, ebony)
  b.group(
    0,
    0.261,
    -0.178,
    0,
    () => {
      b.box(0, 0.141, 0, 0.336, 0.295, 0.008, linen)
      for (let i = 0; i < 6; i++)
        b.box(-0.014, 0.251 - 0.017 * i, 0.005, i === 5 ? 0.149 : 0.251, 0.003, 0.002, 0x6c5a54)
    },
    -0.29
  )
}

function bankersLight(b: Bench) {
  b.turn(
    0,
    0,
    0,
    [
      [0, 0.146],
      [0.017, 0.146],
      [0.034, 0.139],
      [0.041, 0.121],
      [0.053, 0.115],
      [0.084, 0.056],
      [0.11, 0.019],
      [0.373, 0.019],
      [0.413, 0.038]
    ],
    bronze
  )
  for (const s of signs) {
    b.cable(
      [
        [0, 0.395, 0],
        [s * 0.14, 0.408, 0.009],
        [s * 0.216, 0.518, 0.053],
        [s * 0.217, 0.57, 0.171]
      ],
      0.012,
      gold
    )
    b.orb(s * 0.217, 0.571, 0.171, 0.023, 0.022, 0.022, brass, 8)
  }
  b.bevel(0, 0.571, 0.17, 0.401, 0.17, 0.243, 0.076, malachite, 0, 0, 0, 3)
  b.bevel(0, 0.501, 0.17, 0.361, 0.032, 0.203, 0.012, lit)
  b.cyl(0, 0.337, 0.014, 0.039, 0.02, gold, undefined, 18)
  b.cable(
    [
      [0.14, 0.529, 0.165],
      [0.131, 0.472, 0.163],
      [0.155, 0.289, 0.178]
    ],
    0.0039,
    brass
  )
  b.orb(0.155, 0.286, 0.179, 0.013, 0.014, 0.012, gold, 7)
  b.light('bulb', 0, 0.452, 0.183, 2.78, 0.221)
}

function desk(b: Bench) {
  // 双柜书桌，中央不设长围板，给膝部与座椅扶手让位。
  b.bevel(0, 0.787, 0, 2.803, 0.078, 1.179, 0.018, wood(0xe1b68f))
  b.box(0, 0.743, 0, 2.738, 0.022, 1.109, bronze)
  b.box(0, 0.708, 0, 2.672, 0.065, 1.058, pine)
  b.box(0, 0.484, -0.428, 1.404, 0.454, 0.061, pine)
  molding(b, 0, 0.486, -0.465, 1.243, 0.381, walnut, 0.033)
  for (const s of signs) {
    b.box(s, 0.388, 0, 0.651, 0.609, 0.978, pine)
    b.box(s, 0.071, 0, 0.696, 0.142, 1.015, ebony)
    b.box(s, 0.116, 0, 0.705, 0.013, 1.024, bronze)
    molding(b, s, 0.408, -0.496, 0.525, 0.446, walnut, 0.033)
    b.group(s * 1.329, 0.406, 0, s * half, () => {
      molding(b, 0, 0, 0, 0.865, 0.466, walnut, 0.04)
      b.box(0, 0, 0.004, 0.725, 0.345, 0.009, wood(0x97654c))
    })
    for (let i = 0; i < 3; i++) drawer(b, s, 0.235 + 0.173 * i, 0.499, 0.579, 0.16, pine)
  }
  b.box(0, 0.829, 0.004, 1.603, 0.011, 0.974, gold)
  b.box(0, 0.836, 0.004, 1.567, 0.004, 0.941, 0x2f514b)
  b.group(-0.037, 0.838, 0.123, 0.047, () => b.replaceable('04-typewriter',()=>typewriter(b)))
  b.group(-0.994, 0.826, -0.287, 0.367, () => bankersLight(b))
  // 笔槽和墨水座安在吸墨垫后沿，避开打字机回车杆。
  b.group(0.455, 0.838, -0.288, -0.088, () => {
    b.bevel(0, 0.015, 0, 0.463, 0.03, 0.207, 0.013, walnut)
    b.box(0, 0.032, 0, 0.435, 0.008, 0.182, bronze)
    b.bevel(-0.143, 0.073, -0.014, 0.114, 0.081, 0.111, 0.018, noir)
    b.cyl(-0.143, 0.122, -0.014, 0.044, 0.019, gold, 0.037)
    b.cyl(-0.143, 0.144, -0.014, 0.036, 0.026, ink)
    b.cyl(0.132, 0.091, -0.018, 0.048, 0.111, lapis, 0.053, 14)
    b.cyl(0.132, 0.147, -0.018, 0.054, 0.009, gold, undefined, 14)
    b.disk(0.132, 0.152, -0.018, 0.046, ink, -half, 14)
    for (const i of [-1, 0, 1]) {
      const y = 0.249 + i * 0.029
      b.bar([0.132, 0.092, -0.018], [0.13 + 0.066 * i, y, -0.026 + 0.04 * cos(i * pi)], 0.007, i ? walnut : ginger)
    }
  })
  papers(b, 0.474, 0.838, 0.183, 5, -0.183)
  papers(b, -0.557, 0.838, 0.227, 3, -0.235)
  b.bar([0.393, 0.882, 0.276], [0.543, 0.882, 0.198], 0.01, ebony)
  b.bar([0.543, 0.882, 0.198], [0.572, 0.882, 0.183], 0.01, gold, 0.001)
  for (let i = 0; i < 3; i++)
    book(b, 1.067 + 0.022 * i, 0.826 + 0.054 * i, -0.169 + i * 0.019, 0.35 - i * 0.035, 0.456 - 0.048 * i, 0.05, jackets[i + 2], -0.143 * i)
  b.cyl(-1.066, 0.844, 0.25, 0.139, 0.036, ivory, 0.16)
  b.cyl(-1.066, 0.926, 0.25, 0.066, 0.129, alabaster, 0.095)
  b.cyl(-1.066, 0.989, 0.25, 0.082, 0.004, 0x3d251b)
  b.ring(-0.977, 0.933, 0.25, 0.047, 0.012, alabaster, 0, 14)
  for (let i = 0; i < 3; i++)
    b.orb(-0.67 - i * 0.42, 0.054, 0.697 + i * 0.023, 0.056, 0.049, 0.067, linen, 6, i, 0.513)
}

/** Open bookcase with uneven text blocks, incised spine bands and a hooked ladder. */
function stacks(b: Bench) {
  const r = rand(234)
  b.box(0, 1.367, -0.174, 2.543, 2.669, 0.055, pine)
  for (const i of [-1, 0, 1]) molding(b, i * 0.83, 1.613, -0.209, 0.747, 1.878, walnut, 0.044, 0.022)
  b.box(0, 0.293, 0, 2.588, 0.559, 0.574, pine)
  b.box(0, 0.049, 0.018, 2.633, 0.098, 0.609, walnut)
  b.box(0, 0.321, 0.289, 2.537, 0.414, 0.043, walnut)
  for (let i = 0; i < 3; i++) drawer(b, (i - 1) * 0.826, 0.31, 0.322, 0.807, 0.314, pine)
  for (let i = 0; i < 4; i++) b.box((i - 1.5) * 0.843, 1.582, 0.091, 0.081, 2.267, 0.539, pine)
  for (let j = 0; j < 6; j++) {
    const y = 0.576 + j * 0.419
    b.box(0, y, 0.096, 2.674, 0.047, 0.572, walnut)
    b.box(0, y, 0.393, 2.674, 0.013, 0.018, bronze)
    if (j === 5) continue
    for (let col = 0; col < 3; col++) {
      const x0 = (col - 1) * 0.843
      if (col === 1 && j === 3) {
        b.cyl(x0, y + 0.061, 0.085, 0.212, 0.091, 0x32242a)
        b.ring(x0, y + 0.223, 0.108, 0.166, 0.014, brass, 0, 19)
        b.ring(x0, y + 0.223, 0.108, 0.146, 0.012, gold, half, 19)
        b.orb(x0, y + 0.221, 0.107, 0.085, 0.086, 0.086, malachite, 12)
      } else if ((j + col) % 3 === 1) {
        b.box(x0, y + 0.182, 0.113, 0.737, 0.323, 0.356, walnut)
        b.panel(x0, y + 0.182, 0.296, 0.735, 0.321, tex(11))
      } else
        for (let i = 0; i < 9; i++) {
          const x = x0 + (i - 4) * 0.082
          const h = 0.231 + 0.143 * r(),
            extent = 0.315 + 0.014 * r()
          const jacket = jackets[Math.floor(r() * 8)]
          b.box(x, y + 0.023 + h / 2, 0.093, 0.077, h, extent, jacket)
          b.box(x, y + 0.024 + h, 0.086, 0.062, 0.003, extent - 0.039, ivory)
          if (i % 3 === 1) b.box(x, y + h * 0.665, 0.097 + extent / 2, 0.051, 0.042, 0.01, bronze)
          for (const shift of [0.04, h - 0.017])
            b.box(x, y + shift, 0.097 + extent / 2, 0.074, 0.012, 0.009, gold)
        }
    }
  }
  b.box(0, 2.733, 0.091, 2.79, 0.114, 0.609, pine)
  b.bar([-1.219, 2.502, 0.522], [1.219, 2.502, 0.522], 0.023, gold)
  for (const s of signs) b.bar([s * 1.209, 2.485, 0.334], [s * 1.209, 2.504, 0.522], 0.035, bronze)
  for (const s of signs) {
    const x = 0.639 + s * 0.264
    b.bar([x, 0.034, 1.119], [x, 2.56, 0.548], 0.039, walnut)
    b.cyl(x, 0.026, 1.119, 0.049, 0.052, bronze, undefined, 10)
    b.group(x, 2.502, 0.522, half, () => b.ring(0, 0, 0, 0.055, 0.012, bronze, 0, 16, pi * 1.32, -0.42))
  }
  for (let i = 0; i < 8; i++) b.box(0.639, 0.228 + 0.274 * i, 1.069 - 0.062 * i, 0.528, 0.046, 0.08, wood())
}

function settee(b: Bench) {
  const moss = 0x395154
  for (const i of signs)
    for (const j of signs)
      b.turn(
        i * 0.991,
        0,
        j * 0.391,
        [
          [0, 0.041],
          [0.089, 0.045],
          [0.163, 0.078],
          [0.21, 0.059]
        ],
        walnut,
        10
      )
  b.bevel(0, 0.329, 0, 2.211, 0.254, 0.98, 0.111, moss, 0, 0, 0, 2)
  b.bevel(0, 0.492, 0.041, 2.09, 0.172, 0.841, 0.076, 0x527478, 0, 0, 0, 2)
  b.bevel(0, 0.682, -0.413, 2.165, 0.847, 0.264, 0.11, moss, 0, -0.113, 0, 2)
  // 一侧靠枕留给阅读，另一侧是日间收起的枕被。底部用抽屉柜支承床垫。
  b.box(0, 0.216, 0.018, 1.94, 0.247, 0.824, walnut)
  for (const s of signs) {
    drawer(b, 0.463 * s, 0.179, 0.438, 0.899, 0.149, pine)
    b.bevel(1.019 * s, 0.623, -0.059, 0.261, 0.428, 0.989, 0.112, moss, 0, 0, 0, 2)
    b.cyl(1.027 * s, 0.831, -0.041, 0.126, 0.953, moss, undefined, 18, half)
    b.ring(1.027 * s, 0.831, 0.438, 0.107, 0.013, bronze, 0, 20)
    b.orb(1.027 * s, 0.831, 0.449, 0.024, 0.023, 0.015, brass, 8)
    b.bar([s * 0.93, 0.385, -0.515], [s * 0.93, 1.021, -0.584], 0.024, walnut)
  }
  b.bevel(0.628, 0.764, -0.076, 0.466, 0.445, 0.226, 0.11, satin, 0, -0.276, 0.27, 2)
  b.bevel(-0.573, 0.671, 0.039, 0.517, 0.201, 0.654, 0.098, linen, -0.108, 0.037, -0.081, 3)
  b.group(0.233, 0, 0, 0, () => fringedThrow(b, 0.578,
    [[0.589, -0.255], [0.598, 0.114], [0.602, 0.369], [0.586, 0.453],
      [0.537, 0.498], [0.427, 0.538], [0.302, 0.546], [0.243, 0.562]], 0xae7542, linen))
  // 扶手正面有一圈铜钉，靠背滚边从一只扶手延续到另一只。
  for (const s of signs) {
    for (let k = 0; k < 12; k++) {
      const a = k * pi / 6
      b.orb(1.027 * s + 0.081 * cos(a), 0.831 + 0.081 * sin(a), 0.44, 0.009, 0.009, 0.008, brass, 5)
    }
    b.cable([[s * 0.862, 0.818, -0.3], [s * 0.877, 0.98, -0.315],
      [s * 0.796, 1.056, -0.337], [0, 1.056, -0.337]], 0.009, 0xae7542, 12)
  }
  b.group(0.012, 0.803, -0.111, 0.152, () => {
    b.bevel(0, 0, 0, 0.461, 0.45, 0.211, 0.104, 0x843e44, 0, 0, 0, 3)
    b.panel(0, 0, 0.107, 0.254, 0.242, tex(3, 0xffd8ac))
    b.orb(0, 0, 0.107, 0.025, 0.025, 0.014, bronze, 8)
  }, -0.281, -0.224)
  for (let j = 0; j < 2; j++)
    for (let i = -5; i <= 5; i++)
      b.orb(0.165 * i, 0.739 + 0.21 * j, -0.298 - 0.018 * j, 0.018, 0.018, 0.016, brass, 6)
}

function terrestrial(b: Bench) {
  for (let i = 0; i < 3; i++) {
    const a = (i * TWO) / 3
    b.cable(
      [
        [0.39 * cos(a), 0.041, 0.39 * sin(a)],
        [0.263 * cos(a), 0.145, 0.263 * sin(a)],
        [0.245 * cos(a), 0.56, 0.245 * sin(a)],
        [0.322 * cos(a), 0.822, 0.322 * sin(a)]
      ],
      0.034,
      walnut,
      10
    )
  }
  b.ring(0, 0.792, 0, 0.354, 0.037, bronze, half, 24)
  b.ring(0, 0.295, 0, 0.241, 0.017, gold, half, 22)
  b.group(
    0,
    1.022,
    0,
    0,
    () => {
      b.ring(0, 0, 0, 0.424, 0.02, bronze, 0, 41)
      b.cyl(0, 0, 0, 0.011, 0.978, gold)
      b.orb(0, 0, 0, 0.377, 0.377, 0.377, 0x315763, 36)
      for (let j = -3; j <= 3; j++)
        b.ring(0, 0.382 * sin(j * 0.354), 0, 0.382 * cos(j * 0.354), 0.0021, 0xbaa376, half, 36)
      for (let i = 0; i < 8; i++)
        b.group(0, 0, 0, (i * pi) / 8, () => b.ring(0, 0, 0, 0.382, 0.002, 0xae9564, 0, 36))
      // 旧地图的陆地按纬线分带贴球，海岸内插后压在铜质经纬网下。
      const lands = [
        [[72,-155,-91],[62,-168,-65],[55,-132,-57],[48,-126,-69],[39,-124,-75],[31,-116,-81],
          [26,-112,-97],[18,-104,-87],[11,-85,-82]],
        [[12,-73,-63],[4,-78,-50],[-5,-81,-35],[-13,-76,-38],[-23,-70,-42],[-33,-72,-59],[-46,-75,-66],[-55,-70,-64]],
        [[81,-61,-21],[73,-59,-15],[65,-51,-38],[60,-45,-42]],
        [[72,55,128],[65,13,178],[59,4,164],[52,0,142],[46,-6,133],[39,-9,118],
          [34,34,122],[27,40,118],[18,46,108],[12,45,51]],
        [[18,72,87],[8,77,80]],[[18,94,109],[7,99,103],[1,101,104]],
        [[36,-6,13],[30,-10,32],[19,-17,38],[12,-15,43],[5,-4,49],[0,9,42],[-8,13,39],[-17,12,36],[-27,15,33],[-34,18,26]],
        [[-11,130,136],[-18,121,147],[-26,113,153],[-34,117,149],[-39,141,146]],
        [[-12,48,50],[-21,44,49],[-26,45,47]],[[44,141,145],[33,130,134]]
      ]
      for (const [k, land] of lands.entries()) {
        const count = Math.ceil(Math.max(...land.map(([, west, east]) => east - west)) / 7)
        for (let j = 1; j < land.length; j++) {
          const [lat, left, right] = land[j - 1], [next, west, east] = land[j]
          const shift = Math.max(Math.abs(west - left), Math.abs(east - right)) * cos((lat + next) * pi / 360)
          const steps = Math.ceil(Math.hypot(lat - next, shift) / 6)
          const at = (i: number, row: number): Vec => {
            const v = row / steps
            const a = (lat + (next - lat) * v) * pi / 180
            const x = left + (west - left) * v
            const u = (x + (right + (east - right) * v - x) * i / count - 46) * pi / 180
            return [0.3808 * cos(a) * sin(u), 0.3808 * sin(a), 0.3808 * cos(a) * cos(u)]
          }
          for (let row = 0; row < steps; row++)
            for (let i = 0; i < count; i++)
              b.face(at(i, row), at(i, row + 1), at(i + 1, row + 1), at(i + 1, row), k % 2 ? 0xb79864 : 0xc4ae79)
        }
      }
    },
    0,
    -0.314
  )
}
const ginger = 0x983c27
export function writer(b: Bench) {
  // The through route is along z=0, with a second entrance at x=-3.2 to the north.
  rug(b, -0.388, -1.248, 4.341, 4.014, 1)
  rug(b, 1.734, 2.335, 4.173, 2.264, 3)
  b.group(-0.318, 0.022, -2.462, -0.063, () => desk(b))
  b.group(0, 0.02, 0, 0, () => {
    basket(b, 1.389, -1.879)
    chair(b, -0.392, -1.42, pi + 0.192, satin, true)
  })
  b.group(3.139, 0, -3.414, 0, () => stacks(b))
  b.group(2.462, 0, -1.994, -0.21, () => terrestrial(b))
  b.group(2.33, 0.02, 2.804, pi, () => settee(b))
  periodicals(b)
  b.group(0.325, 0.02, 2.96, pi, () => {
    table(b, 1.05, 0.772, 0.717, pine, 1)
    lamp(b, 0.136, 0.717, -0.094, 0xda8946, malachite)
    b.group(-0.196, 0.717, 0.109, -0.278, () => openVolume(b))
  })
  trunk(b, -4.472, 0, -2.61, 1.183, 0.477, 0.469, 0x6d393c, half)
  // Writing supplies beside the archival volumes.
  b.group(-4.024, 0, 2.331, half, () => {
    table(b, 1.921, 0.755, 0.825, pine, 2)
    lamp(b, -0.599, 0.825, -0.052, 0xc2733e)
    for (let k = 0; k < 3; k++)
      book(b, 0.592 - k * 0.017, 0.825 + k * 0.053, -0.026, 0.357 - k * 0.041, 0.453 - k * 0.029, 0.049, jackets[k], 0.161 * k)
    papers(b, -0.018, 0.825, 0.08, 4)
  })
  b.group(-2.044, 0, 2.814, pi - 0.088, () => {
    b.box(-0.283, 0.191, 0, 0.088, 0.382, 0.651, walnut)
    b.box(0.875, 0.191, 0, 0.088, 0.382, 0.651, walnut)
    b.box(0.296, 0.197, 0, 1.082, 0.066, 0.558, pine)
    b.bevel(0.296, 0.392, 0, 1.489, 0.061, 0.873, 0.019, pine)
    b.group(0, 0.423, 0, 0, () => {
      book(b, -0.032, 0, 0.012, 0.423, 0.494, 0.077, lapis, 0.073)
      book(b, 0.003, 0.081, -0.024, 0.348, 0.443, 0.055, berry, -0.129)
      papers(b, 0.017, 0.14, -0.015, 4)
      b.group(0.59, 0, -0.033, 0.169, () => {
        for (const s of signs) b.box(s * 0.187, 0.087, -0.135, 0.029, 0.174, 0.037, walnut)
        b.group(0, 0.096, 0, 0, () => {
          b.bevel(0, 0, 0, 0.623, 0.032, 0.459, 0.015, pine)
          b.box(0, 0.029, 0.206, 0.6, 0.036, 0.018, bronze)
          b.group(0, 0.016, 0.012, 0, () => openVolume(b))
        }, 0.358)
      })
    })
  })
  readingLight(b, 3, -4.838, -1.675, 2.079, 4.371)
  readingLight(b, 0, 1.051, -3.862, 2.275, 3.672)
  painting(b, 0, -0.282, 2.203, -3.868, 1.879, 1.396, 30)
  painting(b, 3, -4.873, 2.211, 2.353, 1.179, 1.359, 29)
  painting(b, 2, 0.08, 2.186, 3.867, 1.016, 1.243, 31)
  // Twinned notes on slim rods read as working material rather than gameplay evidence.
  b.onWall(0, () =>
    b.group(-1.71, 2.378, -3.843, 0, () => {
      const r = rand(912)
      for (let i = 0; i < 2; i++)
        for (let j = 0; j < 3; j++) {
          b.group(
            0.243 * i,
            -0.282 * j,
            0.019 * (i + j),
            0,
            () => {
              b.panel(0, 0, 0, 0.226, 0.286, j % 2 ? ivory : linen)
              for (let k = 0; k < 5; k++)
                b.panel(-0.01, 0.066 - k * 0.023, 0.003, 0.138 + r() * 0.033, 0.004, 0x7c5e47)
              b.orb(0, 0.11, 0.009, 0.012, 0.011, 0.007, berry, 6)
            },
            0,
            (r() - 0.5) * 0.3
          )
        }
    })
  )
}

/** Bamboo and copper catch basket for discarded leaves. */
function basket(b: Bench, x: number, z: number) {
  b.group(x, 0, z, 0, () => {
    b.cyl(0, 0.025, 0, 0.168, 0.05, walnut)
    for (let i = 0; i < 14; i++) {
      const a = (i * TWO) / 14
      for (const d of signs)
        b.bar(
          [0.165 * sin(a), 0.046, 0.165 * cos(a)],
          [0.223 * sin(a + 0.367 * d), 0.478, 0.223 * cos(a + 0.367 * d)],
          0.009,
          bronze,
          0.008,
          5
        )
    }
    for (const h of [0.04, 0.227, 0.468, 0.482]) b.ring(0, h, 0, 0.162 + 0.124 * h, 0.011, gold, half, 21)
    const rng = rand(302)
    for (let i = 0; i < 14; i++)
      b.orb(
        0.117 * sin(i * 2.4),
        0.134 + i * 0.027,
        0.112 * cos(i * 2.4),
        0.092,
        0.092,
        0.105,
        rng() < 0.46 ? linen : ivory,
        5,
        i * 0.246,
        rng(),
        rng()
      )
    b.panel(0.038, 0.514, 0.023, 0.219, 0.282, ivory, -0.48, 0.236, 0.324)
  })
}
