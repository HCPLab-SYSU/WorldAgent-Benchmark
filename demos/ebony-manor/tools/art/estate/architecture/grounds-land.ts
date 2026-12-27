/** Compiled winter terrain and approach. y=0 is the walking plane. */
import * as T from 'three'
import { Bench, type Finish, cos, sin, pi, TWO, rand, snow, tex, wood } from './workshop'
import { rooms } from '../commons/places'

const blend = (a: number, b: number, t: number) => a + (b - a) * t
const smooth = (x: number, a: number, b: number) => {
  const t = Math.max(0, Math.min(1, (x - a) / (b - a)))
  return t * t * (3 - 2 * t)
}
const wallLine = rooms.filter((r) => r.h > 0)
function outside(x: number, z: number) {
  let d = Infinity
  for (const r of wallLine) {
    const u = Math.abs(x - r.x) - r.w * 0.5,
      v = Math.abs(z - r.z) - r.d * 0.5
    d = Math.min(d, Math.max(u, v))
  }
  return d
}
function strip(x: number, z: number, x0: number, z0: number, x1: number, z1: number) {
  return Math.max(x0 - x, x - x1, z0 - z, z - z1)
}

const laneX = (z: number) => -4 * smooth(z, 34, 52) - 18 * smooth(z, 48, 76) + 5 * smooth(z, 65, 87)
// 与 tools/explore/bake.py 的 GROUND 一致。木栏全部位于可行走矩形之外。
const west = -36, north = -28, east = 38, south = 46
const border = (x: number, z: number) => Math.max(west - x, x - east, north - z, z - south)
// 檐口外的铲雪小路绕开柴堆，沿两翼凸出的墙角折返。
const walks = [
  [-22, -8.04, -6.94, -8.04],
  [-6.94, -13, -6.94, -8.04],
  [6.94, -8.04, 24.8, -8.04],
  [6.94, -13, 6.94, -8.04],
  [0, -13, 6.94, -13],
  [-22, -8.04, -22, 27.3],
  [-22, 27.3, -11.4, 27.3],
  [-11.4, 27.3, -11.4, 32],
  [-11.4, 32, 0, 32],
  [24.8, -8.04, 24.8, 25.78],
  [24.8, 25.78, 31.8, 25.78],
  [31.8, 25.78, 31.8, 38.32],
  [0, 38.32, 31.8, 38.32],
  [-17.15, -13, -17.15, -8.04],
  [-5.525, 17.5, 0, 17.5],
  [-5.525, 17.5, -5.525, 21.91],
  [-6.5, 21.91, 0, 21.91],
  [-4.27, 25.04, 0, 25.04],
  [0, 23.54, 5.22, 23.54],
]
function parkWalk(x: number, z: number) {
  let nearest = Math.abs(Math.hypot(x + 5.525, z - 23.576) - 1.71) - 0.64
  for (const [x0, z0, x1, z1] of walks) {
    const dx = Math.max(x0 - x, x - x1, 0), dz = Math.max(z0 - z, z - z1, 0)
    nearest = Math.min(nearest, Math.sqrt(dx * dx + dz * dz) - 0.82)
  }
  return nearest
}
function footway(x: number, z: number) {
  return Math.min(
    parkWalk(x, z),
    strip(x - laneX(z), z, -1.56, 9.9, 1.56, 88),
    strip(x, z, 0, 16.47, 6.75, 18.53),
    strip(x, z, 0, 31, 6.75, 33),
    strip(x, z, -22, -13.92, 0, -12.08),
    strip(x, z, -1.35, -13.8, 1.35, -5.9),
    strip(x, z, -4, -18, 6.8, -10.8),
    Math.hypot(x - 2.047, z + 15.72) - 3.68,
  )
}

// Ease snow up from every masonry outline. A narrow depression shields door sills
// even at oblique grid diagonals. The path stays flush with the cast's feet.
function surfaceHeight(x: number, z: number) {
  const clear = outside(x, z)
  if (clear <= 0.18) return -0.038
  const trail = footway(x, z)
  const ripples =
    0.036 * sin(x * 1.83 + sin(z * 1.09)) + 0.042 * cos(z * 1.48 - 0.83 * x) + 0.011 * sin(x * 3.5 + z * 3.26)
  const swell = 0.123 + 0.061 * cos(0.68 * x + 0.33 * z) + 0.05 * sin(0.49 * z - 0.87 * x) + ripples
  const windrows = 0.085 * Math.sin(x * 0.32 + z * 0.18) * Math.cos(x * 0.13 - z * 0.24)
  const d = Math.max(Math.abs(x - 2) - 31, Math.abs(z - 8) - 30)
  const outcrop =
    1.8 + 1.12 * cos(x * 0.113 + z * 0.073) + 0.57 * sin(z * 0.26) + 0.24 * sin(0.61 * x + 0.43 * z)
  const hills =
    smooth(d, 1, 29) * outcrop +
    smooth(d, 17, 60) * (6.9 + 2.9 * cos(z * 0.15 - x * 0.12) + 1.45 * sin(x * 0.263 + z * 0.381))
  const distance = border(x, z)
  // 栏后雪堤在林间起伏，坡脚埋入雪地。南面的车道穿过石柱后继续向山谷拐弯。
  const road = z > south - 3 ? smooth(Math.abs(x - laneX(z)), 1.54, 4.21) : 1
  const berm = smooth(distance, -.39, 1.68) * smooth(distance, 6.5, 2.08)
    * (1.38 + .39 * cos(x * .46 + z * .29) + .24 * sin(x * .19 - z * .82) + ripples)
  const wild = swell + windrows + smooth(clear, 2, 0) * 0.13 + hills + berm * road
  const verge = blend(-0.021, -0.007 + ripples * 0.21, smooth(trail, -0.62, 0.02))
  // 道路边缘被风雪遮盖，保留门前和东翼南门岔口的铺石。
  const drift = smooth(z + 1.13 * sin(x * 2.32), 32.6, 37.4)
  const track = z > south - 3 ? smooth(z + .27 * sin(x * 1.9), south - 1.19, south + 1.76)
    * smooth(z, south + 9, south + 3.6) * (.69 + .119 * sin(x * 1.58 + z * .83)) : 0
  const path = blend(verge, 0.027 + ripples * 0.28, drift) + track
  const bank = smooth(trail + ripples * 1.61, -0.12, 0.89)
  return blend(-0.038, blend(path, wild, bank), smooth(clear, 0.18, 0.87))
}

// Build two-sided irregular leaf surfaces and sculpted drifts in a single batch
// per finish. Open seams are only used where they are hidden below the snow.
class Surface {
  positions: number[] = []
  indices: number[] = []
  uv: number[] = []
  vertex(x: number, y: number, z: number) {
    this.positions.push(x, y, z)
    this.uv.push(x * 0.128, z * 0.128)
    return this.positions.length / 3 - 1
  }
  tri(a: number, b: number, c: number) {
    this.indices.push(a, b, c)
  }
  quad(a: number, b: number, c: number, d: number) {
    this.indices.push(a, b, d, b, c, d)
  }
  finish(b: Bench, c: Finish) {
    const g = new T.BufferGeometry()
    g.setAttribute('position', new T.Float32BufferAttribute(this.positions, 3))
    g.setAttribute('uv', new T.Float32BufferAttribute(this.uv, 2))
    g.setIndex(this.indices)
    g.computeVertexNormals()
    b.add(g, 0, 0, 0, 1, 1, 1, c)
    g.dispose()
  }
}
function grid(lo: number, hi: number) {
  const line: number[] = []
  for (let x = lo - 100; x < lo - 14; x += 6) line.push(x)
  for (let x = lo - 14; x < lo - 3; x += 1.27) line.push(x)
  for (let x = lo - 3; x <= hi + 3; x += 0.55) line.push(x)
  for (let x = hi + 3.97; x <= hi + 14; x += 1.27) line.push(x)
  for (let x = hi + 15; x < hi + 105; x += 6) line.push(x)
  return line
}

export function landscape(b: Bench) {
  const xs = grid(-27, 30),
    zs = grid(-19, 37)
  const land = new Surface(),
    rnd = rand(1856)
  for (let row = 0; row < zs.length; row++) {
    for (let col = 0; col < xs.length; col++) {
      const x = xs[col] + (rnd() - 0.5) * 0.16,
        z = zs[row] + (rnd() - 0.5) * 0.16
      const v = land.vertex(x, surfaceHeight(x, z), z)
      if (row && col) land.quad(v, v - xs.length, v - xs.length - 1, v - 1)
    }
  }
  land.finish(b, snow)
}

/** 落叶松双横栏沿地形错落，转角共用一根柱。积雪厚的地段让矮栏收进松林。 */
export function boundary(b: Bench) {
  const x0 = west - .21, x1 = east + .21, z0 = north - .21, z1 = south + .405
  const gateway = laneX(z1)
  const oak = wood(0x967b6a, 1.6, .43), post = wood(0x806451, .32, 1.26)
  const pivot = new Set<string>()
  function rail(ax: number, az: number, bx: number, bz: number) {
    const len = Math.hypot(bx - ax, bz - az)
    const n = Math.ceil(len / 2.63), yaw = -Math.atan2(bz - az, bx - ax)
    let prev = 0
    for (let i = 0; i <= n; i++) {
      const x = blend(ax, bx, i / n), z = blend(az, bz, i / n)
      const y = surfaceHeight(x, z) + .87
      const entry = z === z1 && Math.abs(Math.abs(x - gateway) - 2.43) < .01
      const id = x.toFixed(2) + '/' + z.toFixed(2)
      if (!pivot.has(id)) {
        pivot.add(id)
        if (entry) {
          b.box(x, y - .49, z, .56, 1.94, .56, tex(13, 0xcebaa6, .39, 1.18))
          b.box(x, y + .33, z, .63, .117, .63, 0x857468)
          b.box(x, y + .456, z, .714, .158, .714, 0xd6c5b0)
          b.bevel(x, y + .569, z, .728, .137, .726, .058, snow)
          b.box(x, y + .049, z - .286, .212, .212, .031, 0x425053, 0, 0, pi / 4)
          b.box(x, y + .049, z - .305, .117, .117, .021, 0xc49c71, 0, 0, pi / 4)
        } else {
          b.box(x, y - .647, z, .154, 1.617, .154, post)
          b.box(x, y + .149, z, .19, .069, .19, 0x49464a)
          b.box(x, y + .204, z, .19, .058, .19, snow)
        }
      }
      if (i > 0) {
        const slope = Math.atan2(y - prev, len / n)
        const midX = blend(ax, bx, (i - .5) / n), midZ = blend(az, bz, (i - .5) / n)
        const span = Math.hypot(len / n, y - prev) - .082
        for (const h of [-.379, 0])
          b.box(midX, (y + prev) / 2 + h, midZ, span, .116, .078, oak, yaw, 0, slope)
        b.box(midX, (y + prev) / 2 + .078, midZ, span, .053, .096, snow, yaw, 0, slope)
      }
      prev = y
    }
  }
  rail(x0, z0, 12.14, z0)
  rail(18.61, z0, x1, z0)
  rail(x0, z0, x0, -20.31)
  rail(x0, -16.43, x0, -13.81)
  rail(x0, -9.21, x0, 2.11)
  rail(x0, 7.08, x0, z1)
  rail(x1, z0, x1, -.07)
  rail(x1, 3.96, x1, 33.85)
  rail(x1, 42.73, x1, z1)
  rail(x0, z1, gateway - 2.43, z1)
  rail(gateway + 2.43, z1, x1, z1)
}

// Paving is laid one flattened, chipped, bevel-edged stone at a time. Narrow
// surfaces compact underfoot, while the untouched banks encroach on the sides.
export function paving(b: Bench) {
  const rnd = rand(1327)
  // Fine, recessed lime mortar keeps the road continuous through the snow.
  const grout = 0x696d80
  b.box(0, -0.056, 23.3, 3.54, 0.085, 26.32, grout)
  b.box(4.125, -0.056, 17.5, 4.71, 0.085, 1.94, grout)
  b.box(4.125, -0.056, 32, 4.71, 0.085, 1.84, grout)
  b.box(-8.68, -0.056, -13, 19.64, 0.085, 1.84, grout)
  b.box(0, -0.056, -9.09, 2.28, 0.085, 5.98, grout)
  const slabs = [0x8a93a4, 0x9a9eb0, 0xa6a7ae, 0x83879a, 0xa5aabb, 0x97969a, 0xaaa6aa].map((c) => ({
    c,
    g: new Surface(),
  }))
  const flag = (x: number, z: number, w: number, d: number, high: number, edging: boolean) => {
    const chosen = edging ? 3 : Math.floor(rnd() * slabs.length)
    const g = slabs[chosen].g
    const base = g.positions.length / 3
    const ix = w * 0.5,
      iz = d * 0.5
    const corners = [
      [-ix + 0.023, -iz],
      [ix - 0.023, -iz],
      [ix, -iz + 0.023],
      [ix, iz - 0.023],
      [ix - 0.023, iz],
      [-ix + 0.023, iz],
      [-ix, iz - 0.023],
      [-ix, -iz + 0.023],
    ]
    for (const [dx, dz] of corners) {
      g.vertex(x + dx, -0.082, z + dz)
      g.vertex(x + dx - Math.sign(dx) * 0.009, high - 0.008, z + dz - Math.sign(dz) * 0.009)
      g.vertex(x + dx - Math.sign(dx) * 0.02, high, z + dz - Math.sign(dz) * 0.02)
    }
    for (let i = 0; i < 8; i++) {
      const a = base + i * 3,
        c = base + ((i + 1) % 8) * 3
      g.quad(a, a + 1, c + 1, c)
      g.quad(a + 1, a + 2, c + 2, c + 1)
      if (i > 0 && i < 7) g.tri(base + 2, c + 2, a + 2)
    }
  }
  function run(x: number, z: number, count: number, width: number, d: number, n: number, turn = false) {
    for (let i = 0; i < count; i++) {
      const extra = i % 2 === 1
      const m = extra ? n + 1 : n
      const a = i * d + d / 2
      for (let j = 0; j < m; j++) {
        const corner = extra && (j === 0 || j === m - 1)
        const w = ((corner ? 0.5 : 1) * width) / n
        const u =
          ((j + 0.5 - (extra ? 0.5 : 0)) * width) / n -
          width * 0.5 +
          (corner ? (j === 0 ? 1 : -1) * w * 0.5 : 0)
        const cx = x + (turn ? a : u),
          cz = z + (turn ? u : a)
        if ((turn && Math.abs(cx) < 1.64 && cz > 0) || outside(cx, cz) < 0.18) continue
        const tide = turn ? 0 : smooth(cz + sin(u * 2.5) * 1.85, 32.8, 37)
        const high =
          0.002 +
          rnd() * 0.003 -
          (0.004 + Math.pow((Math.abs(u) / width) * 2, 2) * 0.014) * (0.22 + 0.78 * rnd()) -
          tide * 0.033
        flag(cx, cz, (turn ? d : w) - 0.006, (turn ? w : d) - 0.006, high, false)
      }
    }
  }
  run(0, 10.14, 47, 3.54, 0.56, 4)
  run(1.79, 17.5, 8, 1.94, 0.566, 3, true)
  run(1.79, 32, 8, 1.84, 0.566, 3, true)
  run(-18.5, -13, 36, 1.84, 19.64 / 36, 3, true)
  run(0, -12.06, 10, 2.28, 0.59, 3)
  for (const side of [-1, 1])
    for (let i = 0; i < 22; i++) {
      const z = 10.56 + i * 0.855
      if (Math.abs(z - 17.5) < 1.44 || (side < 0
          ? Math.abs(z - 21.91) < 1.22 || Math.abs(z - 25.04) < 1.22
          : Math.abs(z - 23.54) < 1.22)) continue
      flag(side * 1.86, z, 0.16, 0.844, 0.056, true)
    }
  // 小径转角以斜铺的界石标记，横纵缝分别指向两条路。
  for(const [x,z] of [[-22,-8.04],[-6.94,-8.04],[6.94,-8.04],[24.8,-8.04],
    [24.8,25.78],[31.8,25.78],[31.8,38.32],[0,38.32],[-22,27.3],[-11.4,27.3],[-11.4,32]]){
    b.box(x,-.053,z,1.08,.115,1.08,0x6f767b,pi/4)
    b.box(x,.003,z,.87,.013,.87,0xd2b98d,pi/4)
    b.box(x,.007,z,.81,.011,.81,0x889199,pi/4)
    for(const side of [-1,1]){
      b.box(x+side*.331,.012,z,.348,.006,.035,0xdbc29a)
      b.box(x,.012,z+side*.331,.035,.006,.348,0xdbc29a)
    }
    b.box(x,.012,z,.18,.008,.18,0xb59974,pi/4)
  }
  // 喷泉池沿的环形收边，留出通向柴棚的直道。
  for (let i = 0; i < 28; i++) {
    const a = TWO * i / 28
    const x = 2.047 + cos(a) * 2.388, z = -15.72 + sin(a) * 2.388
    b.box(x, -0.045, z, 0.455, 0.106, 0.485, i % 4 ? 0xa9a4a1 : 0x827980, -a)
  }
  for (const { g, c } of slabs) g.finish(b, c)
}

type Tree = [number, number, number, number]
/** Deterministic clusters rather than a jittered lattice. Keep three broad
 * viewpoints on the south and two walking paths along the northern court. */
export function treeLine(): Tree[] {
  const rng = rand(57921)
  const trees: Tree[] = []
  const tree = (x: number, z: number, scale: number) => trees.push([x, z, scale, rng() * TWO])
  tree(-5.62, 12.17, 0.49)
  tree(4.56, 12.12, 0.49)
  tree(-9.02, 29.28, 0.72)
  tree(4.54, 29.5, 0.55)
  tree(-9.19, -10.58, 0.59)
  tree(9.29, -10.62, 0.69)
  tree(-14.31, -18.51, 0.54)
  tree(-10.88, -19.7, 0.75)
  tree(15.77, -11.35, 0.84)
  tree(23.56, -10.91, 1.03)
  tree(28.16, 5.5, 0.94)
  tree(27.94, 19.42, 0.79)
  tree(-25.21, 6.23, 0.92)
  tree(-25.41, 17.8, 0.97)
  tree(-5.37, 38.64, 0.76)
  tree(8.77, 41.59, 0.91)
  for (const [cx, cz, num] of [
    [-34, -24, 6],
    [-11, -32, 7],
    [12, -27, 8],
    [36, -18, 8],
    [-35, 2, 7],
    [38, 13, 6],
    [-36, 16, 5],
    [42, 33, 5],
    [31, 51, 4],
    [-5, 62, 5],
    [46, 0, 3],
  ]) {
    for (let i = 0, attempt = 0; i < num && attempt < 180; attempt++) {
      const a = rng() * TWO,
        r = 14 * Math.sqrt(rng())
      const x = cx + cos(a) * r,
        z = cz + sin(a) * r,
        s = 0.67 + rng() * 0.91
      if (outside(x, z) < 3.6 || footway(x, z) < 4.3 || surfaceHeight(x, z) > s * 3.44) continue
      if (z > 24 && z < 55 && Math.abs(x) < 34) continue
      if (trees.some(([tx, tz, k]) => Math.hypot(tx - x, tz - z) < (k + s) * 1.48)) continue
      tree(x, z, s)
      i++
    }
  }
  // 林缘处的几株矮松填补南坡空白，避开大道和西南方向的全景机位。
  tree(-24.4, 51.07, .9)
  tree(-20.7, 50.21, .65)
  tree(12.2, 51.74, .8)
  tree(15.83, 52.9, 1.09)
  tree(27.65, 50.92, .87)
  tree(31.05, 51.36, .58)
  return trees
}

/** Heavy cushions of snow resting on uneven, drooping radial sprays. Each
 * spray has a curved top, a notched tip and a separately shaded underside. */
export function fir(b: Bench) {
  const rng = rand(172)
  const needles = [new Surface(), new Surface(), new Surface()]
  const snowcaps = [new Surface(), new Surface()]
  const bark = new Surface()
  b.cyl(0, 3.32, 0, .195, 7.31, wood(0x826b5e, 1.08, 6.1), .015, 9)
  b.turn(0, 0, 0, [[-.18, .408], [.081, .332], [.193, .259], [.456, .195], [.709, .168]], 0x4c3b34, 9)
  b.orb(.029, .016, -.014, .541, .179, .472, snow, 7)
  // 一簇下垂的针叶有五个错位的末梢。雪沿相同的叶片折面向内收，边缘略陷入枝叶。
  const outline = [[.01, 0], [.36, -.42], [.77, -.49], [.59, -.214],
    [.899, -.248], [.745, -.072], [1, 0], [.697, .141], [.852, .378],
    [.573, .276], [.655, .492], [.301, .372]]
  const upper = [0, 1, 2, 3, 6, 7, 8, 11].map(i => outline[i])
  type Point = [number, number, number]
  for (let i = 0; i < 10; i++) {
    const q = i / 10,
      count = 12 - Math.floor(q * 7)
    const h = 1.63 + q * 5.65
    for (let k = 0; k < count; k++) {
      const a = (TWO * (k + i * 0.61 + rng() * 0.24)) / count
      const level = h + rng() * .269 + .118 * cos(3 * a + i * .72)
      const reach = (1.556 + .32 * rng()) * Math.pow(1 - q, .705)
      const w = (reach * 7.92) / count
      const sag = reach * (.332 + .269 * rng())
      const sway = (rng() - .5) * .346
      const point = (u: number, v: number, lift: number): Point => {
        const lateral = w * (v + sway * u)
        return [cos(a) * reach * u + sin(a) * lateral, level + lift * w - sag * u ** 1.36,
          sin(a) * reach * u - cos(a) * lateral]
      }
      const crest = point(.395, 0, .194)
      const tone = Math.floor(rng() * needles.length)
      const green = needles[tone]
      const bottom = point(.395, 0, -.188)
      const ridge = green.vertex(...crest), keel = green.vertex(...bottom)
      const white = i > 5 || rng() > .167 ? snowcaps[rng() > .32 ? 0 : 1] : null
      const thick = (.093 + rng() * .089) * w
      const cushion = white?.vertex(crest[0], crest[1] + thick, crest[2])
      const rim: number[] = [], frost: number[] = []
      for (const [u, v] of i < 5 ? outline : upper) {
        const pt = point(u, v, .042 - .183 * Math.abs(v) + .084 * (rng() - .5))
        rim.push(green.vertex(...pt))
        if (white) {
          const t = .117 + rng() * .284
          frost.push(white.vertex(blend(pt[0], crest[0], t), blend(pt[1], crest[1], t) - .013 * w,
            blend(pt[2], crest[2], t)))
        }
      }
      for (let j = 0; j < rim.length; j++) {
        const next = (j + 1) % rim.length
        green.tri(ridge, rim[j], rim[next])
        green.tri(keel, rim[next], rim[j])
        if (white && cushion !== undefined) white.tri(cushion, frost[j], frost[next])
      }
      if (i < 2) {
        // 枝骨两端埋在树干和叶底内，三棱截面足以保持背光时的轮廓。
        const first = bark.positions.length / 3
        for (let n = 0; n < 3; n++) {
          const u = sin(a) * cos(TWO * n / 3), v = -cos(a) * cos(TWO * n / 3)
          const y = sin(TWO * n / 3)
          bark.vertex(.046 * u, level + .046 * y, .046 * v)
          bark.vertex(bottom[0] + .016 * u, bottom[1] + .016 * y, bottom[2] + .016 * v)
        }
        for (let n = 0; n < 3; n++) {
          const u = first + 2 * n, v = first + 2 * ((n + 1) % 3)
          bark.quad(u, u + 1, v + 1, v)
        }
      }
      if (i < 3) {
        // 近眼的下三层再沿主梢分出细枝。根部取自实际叶底边，不悬挂独立叶片。
        const tips = needles[(tone + 1) % 3]
        const edge = (f: number) => {
          const j = rim[6] * 3
          return tips.vertex(blend(bottom[0], green.positions[j], f), blend(bottom[1], green.positions[j + 1], f),
            blend(bottom[2], green.positions[j + 2], f))
        }
        let root = edge(.343)
        for (let n = 0; n < 3; n++) {
          const next = edge(.51 + .168 * n)
          const dir = (k + n) % 2 ? 1 : -1
          const tip = tips.vertex(...point(.783 + .077 * n, (.178 - n * .037) * dir, -.167 + n * .033))
          if (dir > 0) tips.tri(root, tip, next)
          else tips.tri(root, next, tip)
          root = next
        }
      }
      if (i > 6) continue
      // 下层枝条分叉，从树冠下也能看到不同层的轮廓。
      for (const dir of i < 3 ? [-1, 1] : [(i + k) % 2 ? 1 : -1]) {
        const spray = needles[(i + k + dir + 3) % 3]
        const f = .64 + rng() * .21
        const base = spray.vertex(...point(.24, .074 * dir, -.062))
        const spine = spray.vertex(...point(blend(.24, f, .45), .224 * dir, -.052))
        const left = spray.vertex(...point(f - .084, .38 * dir - .108, -.16))
        const right = spray.vertex(...point(f - .117, .38 * dir + .093, -.136))
        const tip = spray.vertex(...point(f, .413 * dir, -.116))
        spray.tri(base, left, spine)
        spray.quad(left, tip, right, spine)
        spray.tri(base, spine, right)
      }
    }
  }
  b.turn(0, 0, 0, [[6.72, .047], [6.57, .319], [6.89, .123], [6.856, .23],
    [7.128, .081], [7.38, .016]], 0x254943, 7)
  b.turn(0, 0, 0, [[6.947, .208], [7.109, .112], [7.174, .087], [7.419, .003]], snow, 7)
  bark.finish(b, 0x594738)
  needles.forEach((s, i) => s.finish(b, [0x163f38, 0x255047, 0x386252][i]))
  snowcaps[0].finish(b, snow)
  snowcaps[1].finish(b, tex(36, 0xd3e0ef))
}
