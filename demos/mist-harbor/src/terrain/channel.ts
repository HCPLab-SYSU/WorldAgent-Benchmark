import { cells, type XZ } from '../atlas.ts'
import { site } from '../site.ts'

// The landing has a cut in the retaining wall for the rising gangway.
// Split the hospital bank along its actual bearing to meet both cheeks.
function dockApproach(): XZ[] {
  const coast = site.coast
  const lo = coast.findIndex(([x, z]) => x === 70.1 && z === 32.5)
  const [x0, z0] = coast[lo], [x1, z1] = coast[lo + 1]
  const edge = (z: number) => x0 + (x1 - x0) * (z - z0) / (z1 - z0)
  const bank: XZ[] = [
    ...coast.slice(0, lo), [69.92, 34.8], [69.92, z0], [69.92, 30.385],
    [edge(26.9), 26.9], [66.8, 26.9], [66.8, 23.4], [edge(23.4), 23.4],
    ...coast.slice(lo + 1),
  ]
  // Step the rock away behind the masonry at each machinery tower. The
  // gates retain the recorded clear opening, and their rails remain visible.
  return bank.flatMap(([x,z]): XZ[] => {
    if (x === -32 && z === -7.8) return [[x,z],[x,-9],[-32.36,-9],[-32.36,-15],[x,-15]]
    if (x === -20 && z === -18.5) return [[x,z],[x,-15],[-19.64,-15],[-19.64,-9],[x,-9]]
    if (x === 1.5 && z === -7.8) return [[-3,z],[-3,-8.16],[3,-8.16],[3,z],[31,z],[31,-8.16],[37,-8.16],[37,z]]
    if (x === 1.5 && z === 7.8) return [[3,z],[3,8.16],[-3,8.16],[-3,z]]
    if (x === 37.1 && z === 7.8) return [[x,z],[37,z],[37,8.16],[31,8.16],[31,z]]
    return [[x,z]]
  })
}

export const rim = dockApproach()
export const reefCentres = ([
  ['breaker_rock', 6.3, 11.7], ['abandoned_beacon', 4.7, 5.8],
  ['outer_shoal', 2.9, 1.35], ['north_reef', 5.4, 3.2], ['offshore_reef', 5.34, 2.4],
  ['outer_reef', 8.18, 7.6], ['tidal_flat', 3.28, .36], ['upstream_shoal', 3.86, .76],
] as [string, number, number][]).map(([id, radius, rise]) => {
  const [x, , z] = cells[id]
  return { id, x, z, radius, rise }
})

const outline = (loop: XZ[]) => loop.map(([x,z], i) => {
  const [x1, z1] = loop[(i + 1) % loop.length]
  const dx = x1 - x, dz = z1 - z
  return { x, z, dx, dz, inverse: 1 / (dx * dx + dz * dz), slope: dz ? dx / dz : 0 }
}).filter(c => isFinite(c.inverse))
const cuts = outline(rim)
type Cut = typeof cuts[number]

function squared(x: number, z: number, cut: Cut) {
  const a = x - cut.x, b = z - cut.z
  const u = Math.max(0, Math.min(1, (a * cut.dx + b * cut.dz) * cut.inverse))
  const h = a - u * cut.dx, k = b - u * cut.dz
  return h * h + k * k
}

// One distance texture queries this field around 200,000 times. For each
// eight-metre square, discard edges more than a diagonal past the closest
// one at the centre. The triangle inequality guarantees the same distance.
const squares = new Map<number, { near: Cut[]; ray: Cut[] }>()
function candidates(x: number, z: number) {
  const a = Math.floor(x / 8), b = Math.floor(z / 8)
  if (Math.abs(a) > 128 || Math.abs(b) > 128) return { near: cuts, ray: cuts }
  const id = a * 512 + b
  let slot = squares.get(id)
  if (!slot) {
    const u = 8 * a + 4, v = 8 * b + 4
    let d = Infinity
    for (const cut of cuts) d = Math.min(d, squared(u, v, cut))
    const limit = (Math.sqrt(d) + 8 * Math.SQRT2) ** 2
    const near = cuts.filter(c => squared(u, v, c) <= limit)
    const ray = cuts.filter(c => c.dz && Math.abs(c.z + c.dz / 2 - v) <= 4 + Math.abs(c.dz / 2))
    slot = { near, ray }
    squares.set(id, slot)
  }
  return slot
}

export function bankDistance(x: number, z: number) {
  const { near, ray } = candidates(x, z)
  let distance = Infinity, land = false
  for (const line of near) distance = Math.min(distance, squared(x, z, line))
  for (const line of ray) {
    const v = z - line.z
    if ((v >= 0) !== (v >= line.dz) && x - line.x < v * line.slope) land = !land
  }
  return (land ? -1 : 1) * Math.sqrt(distance)
}

// Preserve the physical sides of the piers and the profile of each islet
// within the reach of coastal swash. Bridges and movable gates stay open.
const details = new Map<number,Cut[][]>()
for (const polygon of [
  ...site.islets,
  ...site.quays.filter(q => ['quay','finger','floating','fixed','slipway'].includes(q.kind)).map(q=>q.polygon),
]) {
  const sides = outline(polygon)
  const xs=polygon.map(p=>p[0]), zs=polygon.map(p=>p[1])
  const lowX=Math.floor(Math.min(...xs)/16)-1, highX=Math.floor(Math.max(...xs)/16)+1
  const lowZ=Math.floor(Math.min(...zs)/16)-1, highZ=Math.floor(Math.max(...zs)/16)+1
  for (let i=lowX;i<=highX;i++) for (let j=lowZ;j<=highZ;j++) {
    const key = i*256+j
    const group = details.get(key)
    if (group) group.push(sides)
    else details.set(key,[sides])
  }
}

/** Metres to a wet face. Positive on open water, negative behind it. */
export function shore(x: number, z: number) {
  let d = bankDistance(x,z)
  const nearby = details.get(Math.floor(x/16)*256+Math.floor(z/16))
  if (nearby) for (const loop of nearby) {
    let min = Infinity, inside = false
    for (const side of loop) {
      const v = z-side.z
      if ((v>=0)!==(v>=side.dz) && x-side.x < v*side.slope) inside = !inside
      min = Math.min(min,squared(x,z,side))
    }
    d = Math.min(d, (inside?-1:1)*Math.sqrt(min))
  }
  return d
}
