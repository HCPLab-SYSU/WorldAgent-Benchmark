/** A belt-driven stationary engine. The drive wheel is the sole moving mesh. */
import {
  type Bench,
  type Vec,
  tex,
  half,
  TWO,
  sin,
  cos,
  gold,
  brass,
  bronze,
  iron,
  wood,
  lit,
  oak,
  ebony,
} from './workshop'
import {
  bottle,
  sea,
  bright,
  vermilion,
  copper,
  shadow,
  steel,
  sides,
  boss,
  dial,
  valve,
  bench,
  crate,
  gooseLamp,
  wrench,
} from './utility-shop'

const shaft: Vec = [-0.95, 1.216, 0.242]
const wheelScale = 0.92
const block = 0x203639
const enamel = 0x1c6159
const aluminum = 0xb5bbaf

// 在进门能看到的接线盒背面留出独立的供电观察窗，电源取自现有电灯材质。
function pilotGlass(b: Bench) {
  b.group(0, 0.207, -0.201, Math.PI, () => {
    b.bevel(0, 0, 0, 0.938, 0.321, 0.049, 0.022, bronze)
    b.bevel(0, 0, 0.032, 0.907, 0.29, 0.032, 0.013, block)
    for (const k of sides) {
      for (const j of sides) boss(b, k * 0.404, j * 0.103, 0.056, 0.014, 0.018, brass, 6)
      // 百叶向下盖住通风孔，近看仍能看到暗槽和底边。
      for (let j = -2; j <= 2; j++) {
        b.box(k * 0.269, j * 0.043, 0.05, 0.187, 0.025, 0.009, shadow)
        b.box(k * 0.269, j * 0.043 + 0.008, 0.062, 0.188, 0.012, 0.033, sea, 0, 0.399)
      }
    }
    boss(b, 0, 0, 0.063, 0.134, 0.041, iron, 24)
    boss(b, 0, 0, 0.084, 0.118, 0.026, brass, 24)
    b.ring(0, 0, 0.103, 0.096, 0.016, bronze, 0, 24)
    b.orb(0, 0, 0.099, 0.091, 0.091, 0.059, tex(32, 0xffc375), 18)
    for (const k of sides) {
      b.cable(
        [
          [0.06 * k, -0.08, 0.109],
          [0.044 * k, -0.052, 0.155],
          [0.039 * k, 0, 0.161],
          [0.044 * k, 0.052, 0.155],
          [0.06 * k, 0.08, 0.109],
        ],
        0.005,
        bronze,
        9,
      )
    }
    b.cable(
      [
        [-0.17, 0.099, 0.048],
        [-0.117, 0.155, 0.049],
        [0.117, 0.155, 0.049],
        [0.17, 0.099, 0.048],
      ],
      0.009,
      brass,
    )
  })
}

function crank(b: Bench) {
  // Geometry positions are world-baked by Bench; the viewer pivots about part.anchor.
  b.group(
    ...shaft,
    0,
    () => {
      b.begin('generator', 'fan')
      b.ring(0, 0, 0, 0.9, 0.076, vermilion, 0, 56)
      b.ring(0, 0, 0.057, 0.9, 0.026, bright, 0, 56)
      b.ring(0, 0, 0.083, 0.936, 0.016, brass, 0, 56)
      b.ring(0, 0, 0.055, 0.845, 0.009, gold, 0, 56)
      for (let i = 0; i < 8; i++) {
        b.group(
          0,
          0,
          0,
          0,
          () => {
            b.bar([0, 0.06, 0], [0, 0.858, 0], 0.061, vermilion, 0.038, 10)
            b.bar([0, 0.22, 0.055], [0, 0.818, 0.035], 0.013, bright, 0.008, 6)
            b.cyl(0, 0.848, 0, 0.057, 0.084, vermilion, 0.092, 10)
            boss(b, 0, 0.89, 0.085, 0.033, 0.036, bronze, 6)
            b.cable(
              [
                [0, 0.56, 0],
                [0.044, 0.693, 0],
                [0.115, 0.77, 0],
                [0.284, 0.8, 0],
              ],
              0.025,
              vermilion,
              6,
            )
          },
          0,
          (TWO * i) / 8,
        )
        const a = (i * TWO) / 8
        boss(b, 0.148 * sin(a), 0.148 * cos(a), 0.134, 0.017, 0.029, brass, 6)
      }
      boss(b, 0, 0, 0, 0.214, 0.206, vermilion, 32)
      boss(b, 0, 0, 0.112, 0.181, 0.057, bronze, 32)
      boss(b, 0, 0, 0.157, 0.108, 0.038, brass)
      boss(b, 0, 0, 0.207, 0.078, 0.078, iron, 8)
      boss(b, 0, 0, 0.253, 0.04, 0.013, steel, 8)
      // One off-centre balance weight makes a slow rotation easy to read.
      b.ring(0, 0, -0.042, 0.782, 0.086, vermilion, 0, 14, 0.73, 2.77)
    },
    0,
    0,
    wheelScale,
  )
}

// 皮带跨距、包角和带边都从两个轮心的外公切线求出，飞轮最低处留出机座净空。
function transmission(b: Bench, pulleyX: number) {
  const large = 0.976 * wheelScale + 0.011,
    small = 0.367
  const slope = Math.asin((large - small) / (pulleyX - shaft[0]))
  const z = 0.218,
    width = 0.105,
    thickness = 0.022
  function wrap(cx: number, radius: number, start: number, end: number, n: number) {
    const point = (i: number, dr: number, dz: number): Vec => {
      const a = start + ((end - start) * i) / n
      return [cx + (radius + dr) * cos(a), shaft[1] + (radius + dr) * sin(a), z + dz]
    }
    const h = thickness / 2,
      d = width / 2
    for (let i = 0; i < n; i++) {
      for (const k of sides) {
        b.face(
          point(i, k * h, -d),
          point(i + 1, k * h, -d),
          point(i + 1, k * h, d),
          point(i, k * h, d),
          ebony,
        )
        b.face(
          point(i, -h, k * d),
          point(i + 1, -h, k * d),
          point(i + 1, h, k * d),
          point(i, h, k * d),
          0x74452b,
        )
      }
    }
  }
  wrap(shaft[0], large, half - slope, 3 * half + slope, 46)
  wrap(pulleyX, small, -half + slope, half - slope, 28)
  for (const side of sides) {
    const l = shaft[0] + sin(slope) * large,
      r = pulleyX + sin(slope) * small
    const y = shaft[1] + (side * cos(slope) * (large + small)) / 2
    const length = (r - l) / cos(slope)
    b.box((l + r) / 2, y, z, length, thickness, width, ebony, 0, 0, -side * slope)
    b.box((l + r) / 2, y, z + width / 2, length, thickness, 0.002, 0x74452b, 0, 0, -side * slope)
  }
}

function plinth(b: Bench) {
  b.bevel(-0.68, 0.094, -0.558, 5.22, 0.188, 2.15, 0.054, 0x736969)
  b.bevel(-0.68, 0.21, -0.558, 5.06, 0.098, 2.06, 0.026, block)
  for (const x of [-3, -2.12, -1.34, -0.54, 0.28, 1.04, 1.68]) {
    for (const z of [0.378, -1.43]) {
      b.cyl(x, 0.268, z, 0.047, 0.019, steel, 0.047, 12)
      b.cyl(x, 0.299, z, 0.034, 0.049, iron, 0.034, 6)
    }
  }
  for (const z of [-1.33, -0.12]) {
    b.box(-0.68, 0.315, z, 4.84, 0.11, 0.16, steel)
    b.box(-0.68, 0.34, z, 4.7, 0.12, 0.13, shadow)
  }
  // 曲轴箱在第四缸后结束，发电机圆壳独立安在两副鞍座上。
  b.box(-1.421, 0.802, -0.755, 3.038, 0.9, 1.28, bottle)
  b.bevel(-1.421, 1.286, -0.755, 3.11, 0.173, 1.345, 0.047, enamel)
  b.box(-1.421, 1.287, -0.755, 3.136, 0.016, 1.368, bronze)
  b.box(-0.66, 0.395, -0.755, 4.64, 0.106, 1.329, block)
  for (const z of [-1.171, -0.344]) {
    b.box(1.006, 0.433, z, 1.562, 0.101, 0.209, iron)
    for (const k of sides) {
      b.box(1.006 + k * 0.445, 0.584, z, 0.301, 0.292, 0.141, enamel, 0, 0, -k * 0.357)
      b.cyl(1.006 + k * 0.687, 0.506, z, 0.039, 0.049, bronze, 0.039, 6)
    }
  }
  for (const x of [-2.51, -1.825, -1.14, -0.455]) {
    b.bevel(x, 0.8, -0.088, 0.47, 0.59, 0.073, 0.036, block)
    b.bevel(x, 0.8, -0.041, 0.423, 0.532, 0.037, 0.018, sea)
    for (const side of sides)
      for (const k of sides) boss(b, x + 0.177 * side, 0.8 + k * 0.217, -0.017, 0.022, 0.027, brass, 6)
  }
}
function cylinderHead(b: Bench, x: number) {
  b.group(x, 1.344, -0.82, 0, () => {
    b.cyl(0, 0.099, 0, 0.278, 0.198, iron)
    for (let i = 0; i < 9; i++) {
      b.cyl(0, 0.229 + 0.068 * i, 0, 0.264, 0.053, copper)
      b.cyl(0, 0.262 + 0.068 * i, 0, 0.297, 0.024, block, 0.297, 22)
    }
    for (const side of sides) {
      b.cyl(side * 0.188, 0.48, 0.25, 0.019, 0.87, gold, 0.019, 8)
      b.cyl(side * 0.188, 0.916, 0.25, 0.035, 0.101, aluminum, 0.035, 6)
    }
    b.turn(
      0,
      0.8,
      0,
      [
        [0, 0.31],
        [0.038, 0.307],
        [0.087, 0.27],
        [0.101, 0.267],
        [0.114, 0.228],
        [0.2, 0.142],
        [0.2, 0],
      ],
      enamel,
      20,
    )
    b.cyl(0, 1.023, 0, 0.094, 0.076, bronze)
    b.cyl(0, 1.195, 0, 0.052, 0.33, copper)
    b.ring(0, 1.071, 0, 0.059, 0.015, brass, half, 16)
    b.cable(
      [
        [0, 1, 0],
        [0, 1, 0.205],
        [0, 0.947, 0.344],
        [0, 0.87, 0.392],
        [0, 0.545, 0.394],
      ],
      0.028,
      gold,
      10,
    )
  })
}
function motor(b: Bench) {
  plinth(b)
  for (const x of [-2.52, -1.826, -1.13, -0.434]) cylinderHead(b, x)
  // Exhaust header and a turned, copper-wrapped air intake.
  b.bar([-2.78, 2.695, -0.82], [-0.322, 2.695, -0.82], 0.084, copper, 0.084, 16)
  for (const x of [-2.78, -2.52, -1.826, -1.13, -0.434, -0.322]) {
    b.bar([x - 0.022, 2.695, -0.82], [x + 0.022, 2.695, -0.82], 0.104, gold, 0.104, 12)
  }
  b.cable(
    [
      [-2.78, 2.695, -0.82],
      [-3.05, 2.695, -0.82],
      [-3.23, 2.63, -0.82],
      [-3.366, 2.44, -0.82],
      [-3.37, 1.99, -0.82],
    ],
    0.087,
    copper,
    12,
  )
  b.cyl(-3.37, 1.525, -0.82, 0.169, 0.971, shadow)
  for (let i = 0; i < 4; i++) b.cyl(-3.37, 1.104 + i * 0.288, -0.82, 0.181, 0.055, steel)
  b.cable(
    [
      [-3.37, 1, -0.82],
      [-3.344, 0.787, -0.82],
      [-3.247, 0.584, -0.82],
      [-2.857, 0.536, -0.82],
    ],
    0.098,
    iron,
  )
  b.cable(
    [
      [-2.78, 2.34, -0.73],
      [-3.08, 2.253, -0.555],
      [-3.133, 1.804, -0.265],
      [-2.86, 1.57, -0.211],
      [-0.389, 1.554, -0.194],
    ],
    0.049,
    copper,
    12,
  )
  for (const x of [-2.52, -1.826, -1.13, -0.434]) {
    b.bar([x, 1.534, -0.497], [x, 1.554, -0.194], 0.034, gold)
    b.cyl(x, 1.547, -0.194, 0.068, 0.187, bronze, 0.068, 10)
    b.cyl(x, 1.722, -0.194, 0.018, 0.2, steel)
    b.ring(x, 1.82, -0.194, 0.081, 0.013, vermilion, half, 12)
    b.box(x, 1.822, -0.194, 0.154, 0.017, 0.017, vermilion)
  }
  // Bearing and two belts. A driven pulley is rotationally symmetrical.
  boss(b, shaft[0], shaft[1], 0.04, 0.146, 0.307, steel)
  const pulleyX = 1.006
  b.group(pulleyX, shaft[1], -0.624, 0, () => {
    boss(b, 0, 0, 0.006, 0.73, 1.34, block, 36)
    for (let i = 0; i < 30; i++) {
      const a = (i * TWO) / 30
      b.group(
        0,
        0,
        0,
        0,
        () => {
          b.box(0, 0.731, -0.04, 0.099, 0.069, 1.128, bottle)
        },
        0,
        a,
      )
    }
    for (const z of [-0.547, -0.274, 0.28, 0.47]) b.ring(0, 0, z, 0.752, 0.038, bronze, 0, 56)
    // 进门先看到电机的通风端，肋条只跨过圆形开口，中央为轴承盖。
    b.group(0, 0, -0.658, Math.PI, () => {
      boss(b, 0, 0, 0, 0.756, 0.087, enamel, 56)
      boss(b, 0, 0, 0.051, 0.621, 0.025, shadow, 48)
      b.ring(0, 0, 0.038, 0.742, 0.014, sea, 0, 56)
      b.ring(0, 0, 0.062, 0.647, 0.009, bronze, 0, 56)
      b.ring(0, 0, 0.093, 0.621, 0.032, steel, 0, 56)
      for (let j = -5; j <= 5; j++) {
        const y = j * 0.107
        const length = 2 * Math.sqrt(0.613 ** 2 - y ** 2)
        b.bevel(0, y, 0.091, length, 0.026, 0.068, 0.006, sea, 0, 0.39)
        b.box(0, y - 0.01, 0.122, length - 0.023, 0.009, 0.004, 0x568578)
      }
      for (const k of sides) {
        b.bevel(0.369 * k, 0, 0.133, 0.039, 1.012, 0.031, 0.007, bronze)
        for (const side of sides) boss(b, 0.369 * k, 0.493 * side, 0.151, 0.014, 0.018, brass, 6)
      }
      boss(b, 0, 0, 0.114, 0.212, 0.153, block, 36)
      b.ring(0, 0, 0.181, 0.196, 0.014, sea, 0, 36)
      for (let i = 0; i < 6; i++) {
        const a = (i * TWO) / 6
        boss(b, 0.161 * cos(a), 0.161 * sin(a), 0.195, 0.015, 0.019, steel, 6)
      }
      boss(b, 0, 0, 0.205, 0.131, 0.055, bronze, 32)
      b.ring(0, 0, 0.231, 0.119, 0.009, gold, 0, 32)
      boss(b, 0, 0, 0.234, 0.085, 0.009, iron, 24)
      boss(b, 0, 0, 0.251, 0.062, 0.053, steel, 8)
      for (let i = 0; i < 12; i++) {
        const a = (i * TWO) / 12
        boss(b, 0.694 * sin(a), 0.694 * cos(a), 0.049, 0.034, 0.015, block, 12)
        boss(b, 0.694 * sin(a), 0.694 * cos(a), 0.065, 0.024, 0.028, brass, 6)
      }
    })
    boss(b, 0, 0, 0.602, 0.807, 0.135, enamel, 36)
    boss(b, 0, 0, 0.673, 0.71, 0.057, shadow, 36)
    for (let i = 0; i < 24; i++) {
      const a = (i * TWO) / 24
      b.box(0.601 * sin(a), 0.601 * cos(a), 0.7, 0.083, 0.162, 0.074, copper, 0, 0, -a)
      boss(b, 0.755 * sin(a), 0.755 * cos(a), 0.676, 0.021, 0.027, brass, 6)
    }
    b.ring(0, 0, 0.708, 0.714, 0.023, steel, 0, 32)
    b.ring(0, 0, 0.733, 0.492, 0.041, bronze, 0, 32)
    boss(b, 0, 0, 0.758, 0.47, 0.104, iron, 28)
    boss(b, 0, 0, 0.833, 0.355, 0.126, bottle, 28)
    b.ring(0, 0, 0.898, 0.317, 0.011, brass, 0, 28)
    b.ring(0, 0, 0.904, 0.219, 0.008, bronze, 0, 28)
    boss(b, 0, 0, 0.936, 0.153, 0.11, copper)
    boss(b, 0, 0, 1.003, 0.108, 0.052, steel)
    boss(b, 0, 0, 1.054, 0.082, 0.062, iron, 8)
  })
  // 接线盒贴在电机外肋上，护线管落入机座，避开传动带和东侧检修通道。
  b.group(1.775, 1.263, -0.85, half, () => {
    b.bevel(0, 0, 0, 0.434, 0.379, 0.214, 0.044, enamel)
    b.box(0, 0, 0.112, 0.395, 0.33, 0.029, block)
    for (const k of sides) {
      for (const j of sides) boss(b, 0.154 * k, 0.122 * j, 0.134, 0.018, 0.018, brass, 6)
      const x = k * 0.102
      b.cyl(x, -0.209, 0.016, 0.052, 0.108, steel, 0.052, 8)
      b.cyl(x, -0.641, 0.016, 0.034, 0.808, shadow, 0.034, 8)
      b.cyl(x, -0.974, 0.016, 0.062, 0.069, bronze, 0.062, 8)
    }
    b.box(0, -0.626, 0.023, 0.321, 0.05, 0.104, bronze)
  })
  transmission(b, pulleyX)
  b.box(1.001, 1.977, -0.615, 0.772, 0.108, 0.345, bronze)
  // Oil return line and port lids on the side visible from the door.
  for (const x of [-2.41, -1.3, -0.19]) {
    boss(b, x, 0.833, -1.398, 0.236, 0.069, shadow)
    boss(b, x, 0.833, -1.438, 0.18, 0.015, enamel)
    b.ring(x, 0.833, -1.462, 0.154, 0.018, bronze, 0, 19)
    for (const side of sides) boss(b, x + side * 0.206, 0.833, -1.444, 0.022, 0.024, steel, 6)
  }
  // 用直管和四只三通组成回油总管，长跨距样条会在近景中弯离接头。
  b.bar([-2.641, 1.625, -1.553], [-0.109, 1.625, -1.553], 0.033, copper, 0.033, 12)
  b.bar([-2.678, 1.625, -1.553], [-2.622, 1.625, -1.553], 0.047, bronze, 0.047, 8)
  b.cable(
    [
      [-0.115, 1.625, -1.553],
      [-0.017, 1.611, -1.552],
      [0.047, 1.521, -1.489],
      [0.068, 1.271, -1.231],
    ],
    0.033,
    copper,
    10,
  )
  for (const x of [-2.52, -1.826, -1.13, -0.434]) {
    b.bar([x - 0.062, 1.625, -1.553], [x + 0.062, 1.625, -1.553], 0.045, bronze, 0.045, 10)
    boss(b, x, 1.814, -1.113, 0.061, 0.097, bronze, 8)
    b.cable(
      [
        [x, 1.814, -1.11],
        [x, 1.729, -1.425],
        [x, 1.625, -1.553],
      ],
      0.028,
      copper,
      7,
    )
  }
  b.group(1.001, 1.992, -0.615, 0, () => {
    b.bevel(0, 0.212, 0, 1.041, 0.474, 0.41, 0.047, bottle)
    b.box(0, 0.401, 0, 1.052, 0.014, 0.414, brass)
    pilotGlass(b)
    boss(b, 0, 0.187, 0.225, 0.057, 0.062, bronze, 16)
    b.orb(0, 0.187, 0.258, 0.041, 0.041, 0.032, tex(32, 0xffc375), 12)
    for (const k of sides) dial(b, k * 0.23, 0.193, 0.21, 0.149, k * -0.7)
  })
  dial(b, -2.51, 1.062, -0.016, 0.203, 0.76)
  valve(b, -2.51, 0.65, 0.137, 0.153)
}

/** Caged work lights tilt down from the wall so they never occlude the belt. */
function foundryLamp(b: Bench, x: number, y: number, z: number) {
  b.group(x, y, z, 0, () => {
    boss(b, 0, 0.286, -0.362, 0.112, 0.077, shadow)
    b.bar([0, 0.286, -0.348], [0, 0.286, -0.081], 0.024, bronze)
    b.cable(
      [
        [0, 0.286, -0.081],
        [0, 0.285, -0.043],
        [0, 0.255, -0.015],
        [0, 0.2, 0],
      ],
      0.024,
      bronze,
      6,
    )
    b.turn(
      0,
      0,
      0,
      [
        [0.032, 0.206],
        [0.061, 0.209],
        [0.139, 0.127],
        [0.167, 0.073],
        [0.196, 0.062],
        [0.228, 0.053],
        [0.23, 0.001],
      ],
      enamel,
      18,
    )
    b.ring(0, 0.048, 0, 0.208, 0.011, brass, half, 18)
    b.orb(0, -0.044, 0, 0.095, 0.143, 0.095, lit, 13)
    for (let j = 0; j < 6; j++) {
      const a = (j * TWO) / 6
      b.bar(
        [sin(a) * 0.079, -0.193, cos(a) * 0.079],
        [sin(a) * 0.136, 0.054, cos(a) * 0.136],
        0.008,
        shadow,
        0.008,
        5,
      )
    }
    b.ring(0, -0.09, 0, 0.104, 0.009, bronze, half, 15)
    b.cyl(0, -0.189, 0, 0.067, 0.028, shadow, 0.092, 14)
    b.light('bulb', 0, -0.144, 0, 5.8, 0.17)
  })
}
function oilDrum(b: Bench, x: number, z: number) {
  b.group(x, 0.014, z, 0, () => {
    b.cyl(0, 0.51, 0, 0.356, 1.02, 0x284454, 0.356, 24)
    for (const y of [0.01, 0.33, 0.663, 1.024]) b.ring(0, y, 0, 0.354, 0.019, steel, half, 24)
    b.cyl(0, 0.504, 0, 0.362, 0.146, 0xb89355, 0.362, 24)
    // Open filler neck on the drained drums.
    b.cyl(0.203, 1.043, 0, 0.062, 0.04, bronze, 0.062, 10)
    b.cyl(0.203, 1.066, 0, 0.05, 0.007, shadow)
  })
}
function pressureTank(b: Bench) {
  b.group(-3.36, 0, -3.11, 0, () => {
    b.cyl(0, 0.212, 0, 0.605, 0.392, block, 0.53, 24)
    b.turn(
      0,
      0,
      0,
      [
        [0.235, 0.459],
        [0.273, 0.579],
        [0.336, 0.616],
        [0.46, 0.629],
        [2.26, 0.629],
        [2.402, 0.611],
        [2.568, 0.54],
        [2.68, 0.41],
        [2.73, 0.283],
        [2.74, 0.148],
      ],
      copper,
      32,
    )
    for (const y of [0.38, 0.49, 2.12, 2.26]) {
      b.ring(0, y, 0, 0.623, 0.026, bronze, half, 28)
      for (let i = 0; i < 18; i++) {
        const a = (i * TWO) / 18
        b.bar(
          [0.636 * sin(a), y, 0.636 * cos(a)],
          [0.679 * sin(a), y, 0.679 * cos(a)],
          0.018,
          brass,
          0.018,
          6,
        )
      }
    }
    b.cyl(0, 2.8, 0, 0.159, 0.19, gold)
    for (let i = 0; i < 12; i++) {
      const a = (i * TWO) / 12
      b.cyl(0.624 * sin(a), 1.304, 0.624 * cos(a), 0.013, 1.6, bronze, 0.013, 6)
    }
    b.ring(0, 0.82, 0, 0.627, 0.021, bottle, half, 32)
    b.ring(0, 1.424, 0, 0.627, 0.027, bottle, half, 32)
    b.cable(
      [
        [0, 2.85, 0],
        [0, 3.05, 0],
        [0.198, 3.161, 0.021],
        [1.507, 3.161, 0.021],
        [1.611, 3.064, 0.021],
        [1.636, 2.81, 0.021],
        [1.635, 0.19, 0.025],
      ],
      0.089,
      bottle,
      18,
    )
    // 进气管从地坪下接入机器，北门到压力罐之间不再横跨一根外露管。
    b.cyl(1.635, 0.127, 0.021, 0.084, 0.254, bronze)
    b.cyl(1.635, 0.037, 0.021, 0.158, 0.074, iron)
    for (let i = 0; i < 3; i++) {
      const z = 0.415 + i * 0.435
      b.box(1.635, 0.007, z, 0.32, 0.014, 0.429, block)
      b.box(1.635, 0.016, z, 0.302, 0.006, 0.405, iron)
      for (const k of sides) b.cyl(1.753, 0.021, z + k * 0.16, 0.014, 0.006, bronze, 0.014, 6)
    }
    b.cyl(1.635, 1.8, 0.021, 0.136, 0.34, steel)
    valve(b, 1.635, 1.83, 0.302, 0.19)
    dial(b, 0, 1.714, 0.65, 0.248, 0.34)
    b.cyl(-0.302, 1.29, 0.583, 0.032, 1.266, brass)
    b.cyl(-0.302, 1.126, 0.585, 0.037, 0.734, 0x5fafa0)
    for (const y of [0.611, 1.899]) b.cyl(-0.302, y, 0.585, 0.087, 0.091, shadow)
    valve(b, 0.167, 1.035, 0.795, 0.231)
  })
}

function switchgear(b: Bench) {
  b.group(2.78, 0, -3.629, 0, () => {
    b.bevel(0, 1.411, 0, 2.619, 2.582, 0.34, 0.042, block)
    for (const k of sides) b.box(k * 1.126, 0.125, 0, 0.162, 0.25, 0.245, iron)
    for (let i = 0; i < 3; i++) {
      b.group((i - 1) * 0.81, 0, 0, 0, () => {
        b.bevel(0, 1.44, 0.191, 0.765, 2.31, 0.057, 0.022, i === 1 ? bottle : sea)
        dial(b, 0, 2.198, 0.225, 0.237, [0.5, 0.83, -0.21][i])
        b.box(0, 1.853, 0.226, 0.341, 0.065, 0.014, brass)
        for (let m = 0; m < 9; m++) b.box((m - 4) * 0.028, 1.857, 0.235, 0.009, 0.029, 0.007, ebony)
        for (const k of sides) {
          b.box(0.175 * k, 1.421, 0.231, 0.224, 0.562, 0.081, ebony)
          for (const y of [1.545, 1.262]) {
            boss(b, k * 0.175, y, 0.289, 0.065, 0.058, brass)
            b.bar([k * 0.175, y, 0.305], [k * 0.175, y, 0.419], 0.03, copper)
          }
          b.bar([k * 0.175, 1.252, 0.414], [k * 0.175, 1.53, 0.462], 0.021, gold)
          b.bar([k * 0.175, 1.481, 0.449], [k * 0.175, 1.546, 0.518], 0.062, vermilion)
          boss(b, 0.163 * k, 0.912, 0.247, 0.052, 0.052, gold)
          boss(b, 0.163 * k, 0.912, 0.282, 0.031, 0.026, k === 1 ? lit : vermilion)
        }
        for (let j = 0; j < 6; j++) b.box(0, 0.432 + j * 0.059, 0.228, 0.49, 0.026, 0.018, shadow)
        b.cyl(0, 2.986, 0, 0.046, 0.68, iron, 0.046, 12)
        b.cyl(0, 3.092, 0, 0.062, 0.084, bronze)
      })
    }
    b.box(0, 3.322, 0, 3.027, 0.13, 0.161, iron)
    b.box(0, 3.37, 0.084, 3.021, 0.017, 0.011, copper)
    for (const k of sides) {
      b.box(1.253 * k, 3.319, -0.126, 0.126, 0.18, 0.315, block)
      boss(b, 1.253 * k, 3.324, 0.089, 0.029, 0.026, brass, 6)
    }
    // 柜前铺绝缘胶垫，边缘压条让检修区从通行带中分开。
    b.bevel(0, 0.013, 1.012, 2.655, 0.026, 1.014, 0.012, shadow)
    for (const k of sides) {
      b.box(0, 0.027, 1.012 + 0.467 * k, 2.598, 0.005, 0.015, steel)
      b.box(1.291 * k, 0.027, 1.012, 0.015, 0.005, 0.922, steel)
    }
    for (let i = -4; i <= 4; i++) b.box(0, 0.028, 1.012 + i * 0.093, 2.432, 0.006, 0.013, block)
  })
}
function benchVise(b: Bench) {
  b.group(1.435, 0.956, 0.235, 0, () => {
    b.cyl(0, 0.026, 0, 0.171, 0.052, iron, 0.162, 18)
    b.cyl(0, 0.071, 0, 0.124, 0.055, sea, 0.106)
    for (const k of sides) b.cyl(k * 0.14, 0.066, 0, 0.018, 0.031, bronze, 0.018, 6)
    b.bevel(0, 0.14, 0, 0.16, 0.133, 0.43, 0.021, bottle)
    b.box(0, 0.205, -0.145, 0.171, 0.036, 0.147, steel)
    for (const k of sides) {
      b.bevel(0, 0.225, 0.112 + k * 0.083, 0.207, 0.158, 0.087, 0.016, sea)
      b.box(0, 0.282, 0.112 + k * 0.034, 0.224, 0.061, 0.019, steel)
    }
    boss(b, 0, 0.145, 0.239, 0.033, 0.104, steel)
    boss(b, 0, 0.145, 0.294, 0.047, 0.055, iron)
    b.bar([-0.12, 0.006, 0.295], [0.074, 0.231, 0.295], 0.009, steel)
    b.orb(-0.12, 0.006, 0.295, 0.018, 0.018, 0.018, bronze, 8)
    b.orb(0.074, 0.231, 0.295, 0.018, 0.018, 0.018, bronze, 8)
  })
}

function toolChest(b: Bench) {
  b.group(4.319, 0, -0.27, -half, () => {
    bench(b, 0, 0, 3.73, 0)
    b.onWall(1, () =>
      b.group(0.86, 1.74, -0.438, 0, () => {
        b.bevel(0, 0.04, 0, 1.791, 1.197, 0.074, 0.024, wood())
        for (const y of [-0.171, 0.414]) b.box(0, y, 0.052, 1.734, 0.043, 0.028, shadow)
        for (let i = 0; i < 6; i++) {
          const x = -0.687 + i * 0.254
          boss(b, x, 0.39, 0.096, 0.026, 0.094, bronze, 8)
          wrench(b, x, 0.232 - 0.01 * i, 0.116, 0.038 * sin(i), 0.842 + 0.082 * i)
        }
        for (let i = 0; i < 4; i++) {
          const x = -0.57 + i * 0.31
          b.cyl(x, -0.307, 0.091, 0.019, 0.362, oak, 0.021, 9)
          b.box(x, -0.144, 0.091, 0.212, 0.074, 0.049, steel)
        }
        for (const k of sides) {
          b.box(k * 0.69, 0, -0.08, 0.063, 1.14, 0.108, iron)
          for (const y of [-0.462, 0.543]) boss(b, k * 0.69, y, 0.048, 0.021, 0.033, gold, 6)
        }
      }),
    )
    gooseLamp(b, -1.491, 0.962, 0.061, 0.238)
    for (let i = 0; i < 3; i++) {
      b.cyl(-0.605, 0.987 + i * 0.066, 0.01, 0.207, 0.055, iron, 0.207, 24)
      b.cyl(-0.605, 1.018 + i * 0.066, 0.01, 0.166, 0.012, gold, 0.166, 20)
    }
    b.tile(0.411, 0.965, 0.013, 0.68, 0.427, 0xeed4ab, -0.18)
    b.group(0.416, 0.968, 0.025, -0.18, () => {
      for (let i = 0; i < 8; i++) b.tile(-0.122, 0.001, i * 0.036 - 0.123, 0.272, 0.006, iron)
    })
    // Rest the spanner flat on its back.
    b.group(0.996, 0.967, -0.011, 0.3, () => wrench(b, 0, 0, 0, 0, 0.84), -half)
    benchVise(b)
    crate(b, -1.073, 0.278, 0.007, 0.021, 0.785, 0.516, 0.354)
    crate(b, 0.088, 0.278, 0.007, 0, 0.912, 0.491, 0.31)
  })
}
export function generator(b: Bench) {
  motor(b)
  pressureTank(b)
  b.onWall(0, () => {
    switchgear(b)
    foundryLamp(b, 2.83, 2.952, -3.472)
    foundryLamp(b, -1.376, 2.961, -3.476)
  })
  b.onWall(2, () => b.group(0, 0, 0, Math.PI, () => foundryLamp(b, 0.788, 2.596, -3.502)))
  // Incandescent trouble light projecting from the crankcase above the dial.
  b.bar([-2.798, 1.307, -0.232], [-2.798, 1.777, -0.234], 0.024, bronze)
  b.cable(
    [
      [-2.798, 1.773, -0.234],
      [-2.806, 2.008, -0.201],
      [-2.695, 2.185, 0.126],
      [-2.482, 2.173, 0.222],
    ],
    0.024,
    bronze,
    9,
  )
  b.group(
    -2.472,
    1.969,
    0.222,
    0,
    () => {
      b.turn(
        0,
        0,
        0,
        [
          [0, 0.188],
          [0.032, 0.194],
          [0.098, 0.111],
          [0.133, 0.082],
          [0.162, 0.054],
          [0.211, 0.026],
        ],
        shadow,
      )
      b.ring(0, 0.006, 0, 0.185, 0.013, brass, half, 16)
      b.orb(0, 0, 0, 0.079, 0.092, 0.079, lit)
      b.light('bulb', 0, -0.114, 0.024, 3.56, 0.174)
    },
    -0.248,
    0.27,
  )
  toolChest(b)
  for (const k of sides) b.box(0, 0.012, 1.329 + 0.237 * k, 6.74, 0.013, 0.037, steel)
  b.box(0, 0.012, 1.329, 6.738, 0.014, 0.449, shadow)
  for (let i = -37; i <= 37; i++) b.box(0.089 * i, 0.026, 1.329, 0.044, 0.014, 0.437, iron)
  // Paired brass safety lines and cast hatch brackets.
  for (const side of sides) {
    b.tile(-0.669, 0.022, side * 1.251 - 0.523, 5.518, 0.015, bronze)
    b.tile(-0.669, 0.025, side * 1.307 - 0.523, 5.644, 0.029, gold)
    b.tile(-0.669 + side * 2.751, 0.022, -0.523, 0.015, 2.512, bronze)
    b.tile(-0.669 + side * 2.803, 0.025, -0.523, 0.029, 2.629, gold)
  }
  for (const x of [-2.967, -0.43, 1.676]) {
    b.group(x, 0.024, 1.33, 0, () => {
      b.box(0, 0.004, 0, 0.046, 0.009, 0.472, gold)
      for (const k of sides) b.cyl(0, 0.018, k * 0.182, 0.013, 0.013, bronze, 0.013, 6)
    })
  }
  for (const [x, z] of [
    [-4.03, 2.97],
    [-3.26, 3.16],
    [-3.447, 2.334],
  ])
    oilDrum(b, x, z)
  b.group(3.42, 0, 3.02, -2.88, () => {
    crate(b, 0, 0, 0, 0.016, 1.096, 0.772, 0.624)
    crate(b, 0, 0.65, 0, -0.118, 0.823, 0.651, 0.493)
    crate(b, 1.166, 0, 0.21, 0.259)
  })
  b.onWall(3, () => {
    for (let i = 0; i < 3; i++) {
      const x = -4.66 + 0.126 * i
      const z = -2.889 + 0.234 * i
      b.cyl(x, 1.415, z, 0.064, 2.781, i === 1 ? iron : copper)
      b.cable(
        [
          [x, 2.784, z],
          [x, 3.13, z],
          [x, 3.24, z + 0.107],
          [x, 3.24, 2.499],
          [x, 3.209, 2.667],
          [x, 3.056, 2.743],
          [x, 0.076, 2.743],
        ],
        0.064,
        i === 1 ? iron : copper,
        27,
      )
    }
  })
  crank(b)
}
