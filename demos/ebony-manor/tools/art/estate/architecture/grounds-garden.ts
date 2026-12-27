/** Winter Court's fountain, garden furniture and the formal walks. */
import {
  Bench,
  type Vec,
  pi,
  TWO,
  half,
  sin,
  cos,
  rand,
  snow,
  bronze,
  brass,
  gold,
  tex,
  wood,
} from './workshop'
import { lamp } from './grounds-gate'
import { BufferGeometry, Float32BufferAttribute } from 'three'

const paleStone = 0xc9b69e,
  foot = 0x847c78,
  shadow = 0x3a3c43
const patina = 0x406463,
  wash = 0x63817a,
  marble = 0xe5d4bf
const scaleSnow = tex(36, 0xd6ddec)
const pair = [-1, 1]

function heron(b: Bench) {
  const bird = 0x4b6460
  for (const m of pair) {
    b.bar([0.092 * m, 0.024, 0.07 * m], [m * 0.071, 0.35, m * 0.06], 0.023, bronze, 0.016)
    b.orb(0.071 * m, 0.345, m * 0.06, 0.027, 0.032, 0.03, bronze, 7)
    b.bar([m * 0.071, 0.35, m * 0.06], [m * 0.099, 0.71, -0.036], 0.016, bronze, 0.031)
  }
  b.orb(0, 0.714, -0.074, 0.177, 0.179, 0.337, bird, 16, 0, -0.39)
  b.cable(
    [
      [0, 0.76, 0.08],
      [0, 0.861, 0.182],
      [0, 0.974, 0.169],
      [0, 1.121, -0.027],
      [0, 1.255, -0.048],
      [0, 1.348, 0.09],
    ],
    0.068,
    bird,
    18,
  )
  b.orb(0, 1.353, 0.113, 0.083, 0.084, 0.129, bronze, 12)
  b.bar([0, 1.351, 0.177], [0, 1.308, 0.494], 0.049, gold, 0.003, 8)
  for (const m of pair) {
    b.orb(0.073 * m, 1.373, 0.146, 0.014, 0.015, 0.015, brass, 8)
    b.cable(
      [
        [0.046 * m, 1.413, 0.12],
        [0.09 * m, 1.416, -0.042],
        [0.11 * m, 1.371, -0.217],
      ],
      0.013,
      patina,
      7,
    )
    b.orb(0.135 * m, 0.726, -0.071, 0.103, 0.135, 0.276, patina, 12, 0, -0.375)
    for (let i = 0; i < 6; i++) {
      const x = (0.115 + 0.014 * i) * m
      b.orb(
        x,
        0.778 - 0.024 * i,
        -0.245 + 0.031 * i,
        0.047,
        0.059,
        0.272 - 0.022 * i,
        i % 2 ? wash : bird,
        8,
        0.096 * m,
        -0.53 + 0.054 * i,
      )
    }
  }
  b.orb(0, 0.842, -0.15, 0.17, 0.064, 0.239, snow, 11, 0, -0.44)
}

/** The cascade is frozen solid. Only the first rim has a complete rime ring.
 * Thin broken collars and small icicles keep its profile readable from above. */
function fountain(b: Bench) {
  const rng = rand(469866)
  b.cyl(0, 0.02, 0, 2.14, 0.27, foot, 2.14, 20)
  b.cyl(0, 0.123, 0, 2.16, 0.132, paleStone, 2.143, 20)
  b.cyl(0, 0.186, 0, 1.989, 0.11, marble, 1.97, 20)
  b.turn(
    0,
    0,
    0,
    [
      [0.21, 1.884],
      [0.273, 1.916],
      [0.42, 1.809],
      [0.486, 1.866],
      [0.51, 1.892],
      [0.571, 1.89],
      [0.576, 1.704],
      [0.419, 1.66],
    ],
    foot,
    36,
  )
  b.ring(0, 0.302, 0, 1.862, 0.048, marble, half, 36)
  b.ring(0, 0.525, 0, 1.818, 0.087, paleStone, half, 48)
  b.cyl(0, 0.446, 0, 1.713, 0.047, 0x95b3c7, 1.713, 48)
  b.cyl(0, 0.472, 0, 1.669, 0.025, 0xb4cddc, 1.669, 48)
  b.turn(
    0,
    0,
    0,
    [
      [0.47, 0.618],
      [0.57, 0.62],
      [0.605, 0.486],
      [0.715, 0.415],
      [0.782, 0.44],
      [0.922, 0.375],
      [1.022, 0.225],
      [1.14, 0.27],
    ],
    patina,
    24,
  )
  b.turn(
    0,
    0,
    0,
    [
      [1.065, 0.223],
      [1.089, 0.41],
      [1.138, 0.56],
      [1.24, 0.694],
      [1.37, 0.85],
      [1.414, 0.971],
      [1.494, 0.981],
      [1.495, 0.867],
      [1.34, 0.66],
    ],
    paleStone,
    32,
  )
  b.ring(0, 1.461, 0, 0.96, 0.037, bronze, half)
  b.cyl(0, 1.415, 0, 0.899, 0.053, 0xabc5d5, 0.899, 30)
  b.turn(
    0,
    0,
    0,
    [
      [1.38, 0.342],
      [1.559, 0.342],
      [1.614, 0.21],
      [1.698, 0.18],
      [1.762, 0.28],
      [1.81, 0.29],
      [1.815, 0],
    ],
    patina,
    20,
  )
  for (const [y, r] of [
    [0.591, 0.539],
    [0.932, 0.343],
    [1.547, 0.347],
    [1.769, 0.28],
  ])
    b.ring(0, y, 0, r, 0.021, bronze, half, 24)
  for (let i = 0; i < 16; i++) {
    const a = (i * TWO) / 16,
      x = cos(a),
      z = sin(a)
    b.orb(1.846 * x, 0.412, 1.846 * z, 0.083, 0.071, 0.043, bronze, 8, half - a)
    b.orb(0.524 * x, 1.178, 0.524 * z, 0.081, 0.187, 0.077, marble, 8, -a, 0, -0.89)
    b.orb(0.408 * x, 0.828, 0.408 * z, 0.043, 0.155, 0.06, wash, 8, -a, 0, 0.206)
  }
  b.ring(0, 0.617, 0, 1.816, 0.074, snow, half, 40)
  b.ring(0, 1.512, 0, 0.939, 0.076, snow, half, 33, 4.63, -0.94)
  for (let i = 0; i < 30; i++) {
    const a = i * 0.213
    const r = rng() < 0.5 ? 0.975 : 1.921,
      y = r < 1 ? 1.5 : 0.604
    const h = 0.146 + rng() * 0.219
    b.cyl(cos(a) * r, y - h / 2, sin(a) * r, 0.009, h, scaleSnow, 0.027 + rng() * 0.027, 6)
  }
  b.group(0, 1.814, 0, 1.33, () => heron(b))
}

/** A copper armillary sphere on a fluted pier marks the western parterre. */
function armillary(b: Bench) {
  b.cyl(0, 0.076, 0, 1.074, 0.223, foot, 1.074, 12)
  b.cyl(0, 0.215, 0, 0.967, 0.112, marble, 0.967, 12)
  b.turn(
    0,
    0,
    0,
    [
      [0.26, 0.547],
      [0.317, 0.534],
      [0.358, 0.403],
      [0.431, 0.424],
      [0.49, 0.328],
      [1.249, 0.279],
      [1.263, 0.304],
      [1.334, 0.383],
      [1.371, 0.404],
      [1.433, 0.399],
      [1.447, 0],
    ],
    paleStone,
    16,
  )
  for (let i = 0; i < 12; i++) {
    const a = (i * TWO) / 12
    b.bar(
      [0.328 * cos(a), 0.503, 0.328 * sin(a)],
      [0.275 * cos(a), 1.249, 0.275 * sin(a)],
      0.021,
      marble,
      0.023,
      5,
    )
  }
  b.cyl(0, 1.455, 0, 0.39, 0.044, snow, 0.379, 20)
  b.cyl(0, 1.524, 0, 0.128, 0.167, bronze, 0.109)
  b.group(0, 2.25, 0, 0.262, () => {
    b.ring(0, 0, 0, 0.702, 0.034, bronze, 0, 34)
    b.ring(0, 0, 0, 0.651, 0.024, patina, half, 34)
    b.group(0, 0, 0, half, () => b.ring(0, 0, 0, 0.626, 0.024, gold, 0, 34))
    b.group(
      0,
      0,
      0,
      0,
      () => {
        b.ring(0, 0, 0, 0.725, 0.046, wash, half, 34)
        b.ring(0, 0.024, 0, 0.739, 0.019, gold, half, 34)
        for (let i = 0; i < 24; i++) {
          const a = (i * TWO) / 24
          b.box(0.699 * cos(a), 0.049, 0.699 * sin(a), i % 3 ? 0.047 : 0.083, 0.019, 0.015, brass, -a)
        }
      },
      0.16,
      -0.51,
    )
    const p = (t: number): Vec => [0.61 * t, 0.47 * t, 0.41 * t]
    b.bar(p(-1.21), p(1.16), 0.019, gold)
    b.bar(p(1.16), p(1.43), 0.091, brass, 0.002, 5)
    b.orb(0, 0, 0, 0.176, 0.179, 0.176, brass, 15)
    for (const i of pair) b.orb(...p(i * 1.09), 0.047, 0.047, 0.047, bronze, 8)
  })
}

function seat(b: Bench, x: number, z: number, ry: number) {
  b.group(x, 0, z, ry, () => {
    for (const side of pair) {
      const dx = 0.893 * side
      b.box(dx, 0.26, 0.13, 0.083, 0.68, 0.083, shadow)
      b.box(dx, 0.32, -0.225, 0.086, 0.81, 0.081, shadow)
      b.box(dx, 0.407, 0.001, 0.081, 0.093, 0.682, shadow)
      b.box(dx, 0.72, -0.285, 0.052, 0.551, 0.054, shadow, 0, -0.228)
      b.cable(
        [
          [dx, 0.39, -0.179],
          [dx, 0.53, 0.077],
          [dx, 0.684, 0.276],
          [dx, 0.618, 0.332],
          [dx, 0.543, 0.239],
        ],
        0.036,
        shadow,
        8,
      )
      b.box(dx, 0.693, 0.028, 0.081, 0.053, 0.453, bronze)
      b.box(dx, 0.733, 0.028, 0.078, 0.031, 0.417, snow)
    }
    for (let i = 0; i < 5; i++) b.box(0, 0.473, 0.128 * i - 0.241, 2.09, 0.058, 0.109, wood(0xc1a69a))
    for (let i = 0; i < 3; i++)
      b.box(0, 0.617 + 0.153 * i, -0.221 - 0.036 * i, 2.123, 0.126, 0.047, wood(0xae8976), 0, -0.24)
    b.bevel(0, 1.006, -0.309, 2.115, 0.054, 0.083, 0.021, snow)
    b.bevel(0, 0.521, -0.017, 2.08, 0.077, 0.517, 0.036, snow)
    b.orb(0, 0.572, -0.084, 0.934, 0.07, 0.213, snow, 10)
    for (const i of pair) b.orb(i * 1.03, 0.131, -0.053, 0.517, 0.148, 0.563, snow, 9)
  })
}

const bushTones = [0x1e3a3b, 0x2e4943, 0x405853, 0x39564b]
// 小枝从修剪面里探出。每簇叶尖共用根部，从两侧看都有明暗层次。
function sprig(b: Bench, x: number, y: number, z: number, angle: number, tint: number) {
  b.group(x, y, z, angle, () => {
    for (const k of [-1, 0, 1]) {
      const top = k ? 0.072 : 0.113
      const dx = k * 0.065
      const root: Vec = [0, -0.045, -0.05]
      const tip: Vec = [dx, top, 0.068]
      b.face(root, [dx * 0.55 + 0.03, 0.024, 0.032], tip,
        [dx * 0.55 - 0.03, 0.038, 0.043], bushTones[(tint + k + 4) % 4])
    }
  })
}

function topiary(b: Bench, x: number, z: number, scale: number, urn = false) {
  b.group(
    x,
    0,
    z,
    0,
    () => {
      const rng = rand(Math.trunc(x * 731 + z * 267))
      const h = urn ? 0.96 : 0.24
      if (urn) {
        b.turn(
          0,
          0,
          0,
          [
            [-0.044, 0.293],
            [0.24, 0.28],
            [0.283, 0.18],
            [0.353, 0.116],
            [0.462, 0.13],
            [0.503, 0.269],
            [0.596, 0.364],
            [0.713, 0.379],
            [0.821, 0.282],
            [0.893, 0.415],
            [0.966, 0.413],
            [0.969, 0.013],
          ],
          foot,
          16,
        )
        b.ring(0, 0.896, 0, 0.397, 0.042, paleStone, half, 16)
        b.cyl(0, 0.31, 0, 0.18, 0.059, bronze, 0.151, 12)
        b.ring(0, 0.802, 0, 0.305, 0.019, bronze, half, 16)
        b.ring(0, 0.952, 0, 0.382, 0.041, snow, half, 20)
        for (let i = 0; i < 16; i++) {
          const a = i * TWO / 16
          b.orb(0.328 * sin(a), 0.619, 0.328 * cos(a), 0.048, 0.148, 0.064, paleStone, 6, a, 0.432)
        }
      } else b.orb(0, 0.171, 0, 0.49, 0.154, 0.529, snow, 8)
      b.cyl(0, h, 0, 0.067, 0.749, 0x51372d, 0.048, 6)
      b.orb(0, h + 0.498, 0, 0.481, 0.524, 0.487, 0x244541, 12)
      for (let i = 0; i < 10; i++) {
        const a = i * TWO * 0.38195
        const r = 0.274 + rng() * 0.111,
          y = h + 0.334 + rng() * 0.431
        b.orb(r * cos(a), y, r * sin(a), 0.207, 0.247, 0.173, bushTones[i % 4], 7, -a)
        if (i % 3 !== 0)
          b.orb(0.96 * r * cos(a), y + 0.178, 0.96 * r * sin(a), 0.206, 0.115, 0.196, snow, 7, -a)
      }
      b.orb(0.04, h + 0.941, 0.014, 0.421, 0.176, 0.397, snow, 10)
      for (let i = 0; i < 43; i++) {
        const a = i * TWO * 0.38195
        const dy = rng() * 0.626 - 0.313
        const rad = 0.474 * Math.sqrt(1 - (dy / 0.524) ** 2)
        sprig(b, rad * sin(a), h + 0.498 + dy, rad * cos(a), a, i % 3)
      }
    },
    0,
    0,
    scale,
  )
}
function lowWall(b: Bench, length: number) {
  const n = Math.round(length / 0.52)
  b.box(0, 0.101, 0, length, 0.342, 0.462, foot)
  b.box(0, 0.291, 0, length, 0.099, 0.49, paleStone)
  b.box(0, 0.909, 0, length, 0.136, 0.335, paleStone)
  b.box(0, 0.825, 0, length, 0.068, 0.268, foot)
  b.bevel(0, 0.994, 0, length, 0.071, 0.353, 0.024, snow)
  for (let i = 0; i < n; i++) {
    const x = length * ((i + 0.5) / n - 0.5)
    b.turn(
      x,
      0,
      0,
      [
        [0.315, 0.102],
        [0.414, 0.094],
        [0.477, 0.117],
        [0.558, 0.103],
        [0.692, 0.054],
        [0.731, 0.067],
        [0.773, 0.056],
        [0.793, 0.111],
      ],
      paleStone,
      8,
    )
  }
  for (const i of [-1, 0, 1]) {
    const x = i * (length / 2 - 0.17)
    b.box(x, 0.499, 0, 0.386, 1.141, 0.414, paleStone)
    b.box(x, 1.021, 0, 0.439, 0.108, 0.47, foot)
    b.box(x, 1.106, 0, 0.505, 0.061, 0.517, paleStone)
    b.bevel(x, 1.182, 0, 0.507, 0.109, 0.527, 0.052, snow)
  }
}
// 雪面沿整段树篱铺开，端部下卷，迎风侧薄而平，背风侧断续垂落。
function hedgeSnow(b: Bench, len: number, h: number, phase: number) {
  const cols = Math.ceil(len * 7)
  const p: number[] = [], uv: number[] = [], index: number[] = []
  for (let i = 0; i <= cols; i++) {
    const x = (len + 0.13) * (i / cols - 0.5)
    const end = Math.max(0, (Math.abs(x) - len / 2 + 0.17) / 0.235)
    const crown = h * 1.17 + 0.085 + 0.026 * sin(x * 4.5 + phase) + 0.019 * cos(x * 9)
    for (let j = 0; j <= 10; j++) {
      const under = j === 0 || j === 10
      const t = Math.max(-1, Math.min(1, (j - 5) / 4))
      const edge = t * t
      const drift = 0.034 * cos(7 * x + t + phase) + 0.014 * sin(15 * x + phase)
      const z = t * (under ? 0.191 : 0.34 + drift * 0.49) * (1 - end * end * 0.56) + 0.014
      const y = crown - end * end * 0.161 - edge * 0.064 - edge * edge * (0.129 + drift + t * 0.026)
      p.push(x - Math.sign(x) * end ** 4 * 0.09, under ? y - 0.048 : y, z)
      uv.push(x, z)
      if (i && j) {
        const v = i * 11 + j
        index.push(v - 12, v - 11, v - 1, v - 1, v - 11, v)
      }
    }
  }
  const mesh = new BufferGeometry()
  mesh.setAttribute('position', new Float32BufferAttribute(p, 3))
  mesh.setAttribute('uv', new Float32BufferAttribute(uv, 2))
  mesh.setIndex(index)
  mesh.computeVertexNormals()
  b.add(mesh, 0, 0, 0, 1, 1, 1, snow)
  mesh.dispose()
}

function yews(b: Bench, x: number, z: number, ry: number, len: number, h: number) {
  b.group(x, 0, z, ry, () => {
    const n = Math.ceil(len / 0.488)
    b.box(0, h * 0.44, 0, len, h * 0.93, 0.511, 0x28413a)
    const rng = rand(Math.trunc(x * 581 + z * 62))
    for (let i = 0; i < n; i++) {
      const at = len * ((i + 0.5) / n - 0.5),
        r = rng()
      b.orb(at, h * 0.77, 0, 0.331, h * 0.398, 0.379, bushTones[i % 4], 7, 0, 0, 0.083 * (r - 0.5))
      for (const side of pair) {
        for (let j = -2; j <= 2; j++) {
          const dz = 0.339 - 0.018 * j * j
          sprig(b, at + j * 0.088, h * (0.56 + rng() * 0.332), side * dz, (side < 0 ? pi : 0) + (rng() - 0.5) * 0.55, (i + j + 4) % 3)
        }
      }
      if (i % 2 === 0) b.orb(at, 0.154, 0.27 * ((i % 4) - 1), 0.44, 0.141, 0.29, snow, 6)
    }
    hedgeSnow(b, len, h, rng() * TWO)
  })
}
function berries(b: Bench, x: number, z: number, scale: number) {
  const rng = rand(Math.trunc(x * 212 + z * 7))
  for (let i = 0; i < 12; i++) {
    const a = i * 2.41
    const y = (0.34 + rng() * 0.624) * scale,
      w = (0.27 + 0.33 * rng()) * scale
    const tip: Vec = [x + w * cos(a), y, z + w * sin(a)]
    const r = 0.11 * scale
    b.bar([x, 0.075, z], tip, 0.017, 0x654135, 0.006, 5)
    // Set each leaf on a visible twig rather than at the free end of the spray.
    const t = (y - 0.187) / (y - 0.075)
    const lx = x + w * cos(a) * t,
      lz = z + w * sin(a) * t
    b.orb(
      lx + r * cos(a) * 0.42,
      y - 0.112,
      lz + r * sin(a) * 0.42,
      0.117,
      0.034,
      0.052,
      0x536a4b,
      6,
      -a,
      0,
      0.441,
    )
    if (i % 2 === 0)
      b.orb(
        lx + r * cos(a) * 0.42,
        y - 0.089,
        lz + r * sin(a) * 0.42,
        0.104,
        0.019,
        0.053,
        snow,
        6,
        -a,
        0,
        0.441,
      )
    for (let k = 0; k < 3; k++)
      b.orb(
        tip[0] + 0.041 * sin(a + 3 * k),
        y - 0.02 * k,
        tip[2] + 0.041 * cos(a + 3 * k),
        0.032,
        0.038,
        0.032,
        k % 2 ? 0xa82922 : 0xcf4327,
        5,
      )
  }
  b.orb(x, 0.199, z, 0.55 * scale, 0.131, 0.53 * scale, snow, 9)
}

export function formalGarden(b: Bench) {
  b.group(-5.525, 0, 23.576, 0, () => armillary(b))
  seat(b, -7.83, 23.58, half)
  seat(b, 5.189, 23.48, -half)
  for (const [x, z, len] of [
    [-7.235, 20.18, 1.65],
    [-3.835, 20.18, 1.65],
    [-5.51, 26.91, 4.32],
    [4.12, 20.18, 2.383],
    [4.12, 26.91, 2.256],
  ]) {
    yews(b, x, z, 0, len, 0.56)
  }
  for (const side of pair) {
    topiary(b, side * 3.16, 11.377, 0.965, true)
    topiary(b, side * 2.65, 29.8, 0.916)
    lamp(b, side * 2.42, 19.341, 0.952)
    lamp(b, side * 2.42, 27.721, 0.952)
    berries(b, side * 4.39, 15.238, 0.885)
  }
  yews(b, -6.94, 15.66, -0.066, 3.18, 0.629)
  yews(b, -3.109, 23.499, half, 1.367, 0.487)
  for (const z of [21.77, 25.29]) yews(b, 3.109, z, half, 1.437, 0.487)
  topiary(b, -8.234, 20.18, 1.054)
  topiary(b, -6.42, 28.447, 1.043)
  berries(b, -3.86, 19.372, 0.829)
  berries(b, 4.606, 25.384, 0.922)
}

export function winterCourt(b: Bench) {
  b.group(2.047, 0, -15.72, 0, () => fountain(b))
  b.group(1.405, 0, -20.58, 0, () => lowWall(b, 12.54))
  for (const s of pair) {
    b.group(1.405 + 7.878 * s, 0, -19.153, -s * 0.721, () => lowWall(b, 4.491))
  }
  for (const x of [-5.05, 7.88]) lamp(b, x, -19.794, 0.931)
  lamp(b, -5.15, -11.527, 0.925)
  lamp(b, -16.175, -11.481, 0.914)
  seat(b, -3.783, -16.66, 0.921)
  seat(b, 6.255, -16.35, -0.929)
  for (const s of pair) {
    yews(b, s * 4.178, -8.383, 0, 3.256, 0.736)
    topiary(b, s * 2.068, -8.311, 0.882, true)
    berries(b, s * 5.476, -9.234, 0.818)
  }
  yews(b, -11.197, -15.806, 0.077, 5.51, 0.658)
  yews(b, -13.671, -10.013, -0.016, 3.92, 0.684)
  berries(b, -10.728, -10.442, 0.948)
  berries(b, -3.088, -18.173, 1.003)
  topiary(b, -6.773, -15.917, 1.184)
  topiary(b, 1.707, -19.21, 0.792, true)
}
