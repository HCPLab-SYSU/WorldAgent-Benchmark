import type { XYZ, XZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site, type Parcel } from '../site.ts'
import { ground, terrainHeight } from '../terrain.ts'
import { canvas, oak, old, rope } from './goods.ts'
import { fruitTrees, shadeTrees, skyline } from '../terrain/yards.ts'
import { onApproach } from './clearance.ts'

// The survey also contains parcels partly covered by a hall or a plaza.
// Reserve ordinary walls, steps and roads before fitting anything in a yard.
function boundary([a, b, c]: XZ[], margin: number) {
  const x = (a[0] + c[0]) / 2, z = (a[1] + c[1]) / 2
  const w = Math.hypot(b[0] - a[0], b[1] - a[1]), d = Math.hypot(c[0] - b[0], c[1] - b[1])
  const u = (b[0] - a[0]) / w, v = (b[1] - a[1]) / w
  return (px: number, pz: number) => Math.abs((px - x) * u + (pz - z) * v) <= w / 2 + margin &&
    Math.abs((pz - z) * u - (px - x) * v) <= d / 2 + margin
}
const exclusions = [
  ...site.squares.map(s => boundary(s.polygon, .3)),
  ...site.buildings.map(b => boundary(b.polygon, .66)),
  ...site.roads.flatMap(r => r.points.slice(1).map(([x, z], i) => {
    const a = r.points[i], u = x - a[0], v = z - a[1]
    const span = u * u + v * v, guard = r.width / 2 + .37
    return (px: number, pz: number) => {
      const t = Math.max(0, Math.min(1, ((x - px) * u + (z - pz) * v) / span))
      return (x - px - u * t) ** 2 + (z - pz - v * t) ** 2 < guard ** 2
    }
  })),
  ...[...site.trees,...shadeTrees,...skyline,...fruitTrees].map(([x, z]) =>
    (px: number, pz: number) => (px - x) ** 2 + (pz - z) ** 2 < 1.72 ** 2),
  (x:number,z:number)=>onApproach(x,z,.46),
]

function line(b: Batch, span: number, colour: number) {
  const sag = (x: number) => -.26 * (1 - (x / span * 2) ** 2)
  const count = Math.max(3, Math.floor(span / .844))
  for (let j = 0; j < count; j++) {
    const a = span * (j / count - .5), c = a + span / count
    b.beam([a, sag(a), 0], [c, sag(c), 0], .019, old)
    const width = (c - a) * (.64 + b.rng() * .311)
    const drop = .487 + b.rng() * .54
    const colourOfCloth = [canvas, 0x556462, colour, 0x97775d, 0xaaa089][j % 5]
    function cloth(u: number, v: number): XYZ {
      const x = (a + c) / 2 + u * width + .119 * v
      return [x, sag(x) - v * drop, .281 * v + .066 * Math.sin(11 * u + v * 2)]
    }
    const shirt = j % 3 === 1
    const shape = shirt ? [-.319, -.029, .319] : [-.5, -.128, .161, .5]
    for (let i = 1; i < shape.length; i++) {
      const p = shape[i - 1], q = shape[i]
      b.face([cloth(p, 0), cloth(q, 0), cloth(q, 1), cloth(p, 1)],
        [colourOfCloth, colourOfCloth, shade(colourOfCloth, .842), shade(colourOfCloth, .94)])
    }
    if (shirt) for (const s of [-1, 1]) {
      b.face([cloth(s * .319, 0), cloth(s * .55, .105), cloth(s * .508, .4), cloth(s * .319, .321)], colourOfCloth)
    }
  }
}

/** A second-storey laundry line is supported by two outriggers on the back
 * wall. It clears the path and leaves the shop awnings on the street side. */
export function clothes(b: Batch, p: Parcel, variant: number) {
  const span = p.width * .715
  const rotation = -p.yaw + (p.front < 0 ? Math.PI : 0)
  for (let j = 0; j <= 8; j++) {
    const u = span * (j / 8 - .5), v = -p.depth / 2 - .871
    const x = p.x + u * Math.cos(rotation) + v * Math.sin(rotation)
    const z = p.z - u * Math.sin(rotation) + v * Math.cos(rotation)
    if (exclusions.some(test => test(x, z))) return
  }
  b.at(p.x, ground(p.x, p.z) + 3.288, p.z, rotation, () => {
    b.at(0, 0, -p.depth / 2 - .871, 0, () => {
      for (const s of [-1, 1]) {
        const x = s * span / 2
        b.box(x, -.034, .534, .069, .081, 1.187, old)
        b.beam([x, -.054, .241], [x, -.574, 1.126], .047, oak)
      }
      line(b, span, variant % 2 ? 0x8f5946 : 0x5c6261)
    })
  })
}

function occupies(polygon: XZ[], x: number, z: number) {
  let inPlot = false
  for (let i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    const a = polygon[i], b = polygon[j]
    if ((a[1] > z) !== (b[1] > z) && x < (b[0] - a[0]) * (z - a[1]) / (b[1] - a[1]) + a[0]) inPlot = !inPlot
  }
  if (!inPlot || x > -86) return false
  for (const test of exclusions) if (test(x, z)) return false
  return true
}

function setOut(plot: XZ[]) {
  const cx = plot.reduce((n, v) => n + v[0], 0) / plot.length
  const cz = plot.reduce((n, v) => n + v[1], 0) / plot.length
  const [dx, dz] = plot.map(([x, z], i) => [x - plot[(i + 1) % plot.length][0], z - plot[(i + 1) % plot.length][1]])
    .sort(([x, z], [u, v]) => u * u + v * v - x * x - z * z)[0]
  for (const [u, v] of [[0, 0], [-1.72, 0], [1.72, 0], [0, 1.91], [0, -1.91], [-3, 1], [3, -1]]) {
    const x = cx + u, z = cz + v
    const across = terrainHeight(x + 1, z) - terrainHeight(x - 1, z)
    const along = terrainHeight(x, z + 1) - terrainHeight(x, z - 1)
    // Start parallel to the longest boundary, then try a contour line.
    // A steep or crowded remainder stays as the garden's grass margin.
    for (const yaw of [-Math.atan2(dz, dx), Math.atan2(across, along)]) {
      const c = Math.cos(yaw), s = Math.sin(yaw)
      const xy = (a: number, f: number): XZ => [x + c * a + s * f, z + c * f - s * a]
      const y = terrainHeight(x, z) + .021
      const rise = (a: number, f: number) => terrainHeight(...xy(a, f)) + .021 - y
      const free = [-1.986, -1, 0, 1, 1.986].every(a => [-1.29, 0, 1.29].every(f =>
        Math.abs(rise(a, f)) < .83 && occupies(plot, ...xy(a, f))))
      if (free) return { x, y, z, yaw, rise }
    }
  }
}

/** Follow the triangulated slope with rails and stepped crop beds. */
export function allotment(b: Batch, plot: XZ[], index: number) {
  const lot = setOut(plot)
  if (!lot) return
  const { x, y, z, yaw, rise } = lot
  b.at(x, y, z, yaw, () => {
    const point = (u: number, v: number, h: number): XYZ => [u, rise(u, v) + h, v]
    for (const u of [-1.874, 0, 1.874]) {
      b.beam(point(u, -1.142, -.119), point(u, -1.142, .886), .078, old)
      if (u !== 0) for (const h of [.275, .683]) b.beam(point(u, -1.142, h), point(0, -1.142, h), .056, oak)
    }
    if (index % 3 === 0) {
      const top = 2.22 + Math.max(rise(-1.877, .68), rise(1.877, .68))
      for (const u of [-1.877, 1.877]) b.beam(point(u, .68, -.224), [u, top + .115, .68], .089, old)
      b.at(0, top, .68, 0, () => line(b, 3.754, 0xa16a45))
    }
    for (const v of index % 3 ? [-.441, .698] : [-.441]) {
      for (const s of [-1, 1]) {
        b.beam(point(s * 1.606, v - .41, .071), point(s * 1.606, v + .41, .071), .119, old)
        for (const x of [-1.606, -.535, .535]) {
          b.beam(point(x, v + .41 * s, .071), point(x + 1.071, v + .41 * s, .071), .115, oak)
        }
      }
      for (let i = 0; i < 6; i++) {
        const u = -1.588 + i * .529
        b.face([point(u, v - .38, .084), point(u, v + .38, .084), point(u + .53, v + .38, .084),
          point(u + .53, v - .38, .084)], 0x514132)
        for (const sign of [-1, 1]) {
          const px = u + .245 + b.rng() * .06, pz = v + sign * .178
          const root = point(px, pz, .061), green = [0x62704b, 0x404e39, 0x756e3d][(i + index) % 3]
          for (let j = 0; j < 5; j++) {
            const angle = b.rng() * .267 + 1.2566 * j
            const tip = (a: number, h: number): XYZ => [px + .209 * Math.cos(a), root[1] + h, pz + .174 * Math.sin(a)]
            b.face([root, tip(angle, .186 + b.rng() * .248), tip(angle + .94, .266)],
              [shade(green, .52), green, shade(green, 1.217)])
          }
        }
      }
    }
  })
}
