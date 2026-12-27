import { cells, plans, village, type XYZ } from '../atlas.ts'
import { footpaths } from '../walk.ts'
import { bankDistance } from './channel.ts'
import { naturalHeight, fracture, normalOf } from './ridges.ts'
import { districtSpacing, urbanHeight, lotHeight } from '../district.ts'

export { naturalHeight, fracture } from './ridges.ts'

export const linear = (lo: number, hi: number, x: number) => Math.min(1, Math.max(0, (x - lo) / (hi - lo)))
export function grade(lo: number, hi: number, x: number) {
  const t = linear(lo, hi, x)
  return t * t * (3 - 2 * t)
}
const blend = (a: number, b: number, t: number) => a + (b - a) * t

type Plot = {
  x: number; z: number; height: number; c: number; s: number;
  half: number; back: number; width: number
}
const plots: Plot[] = []
function plot([x, y, z, w, d]: readonly number[], width: number, yaw = 0) {
  plots.push({ x,z, height: y - .06, c: Math.cos(yaw), s: Math.sin(yaw), half: w/2 + .17, back: d/2 + .17, width })
}
// The lots recede up the old salt pans. The shelves are integral to the
// ground, so the backs and foundations also seat on rock in a reverse shot.
const landings = [6.15, 5.8, 5.45, 7.19, 8.96, 8.42, 7.62]
village.forEach(([x,z,w,d,yaw],i) => plot([x,landings[i],z,w,d], 1.46, yaw))
plot([-41, cells.dry_store[1], 37.77, 9.65, 4.92], 2.17)
plot([-15.8, cells.side_shelter[1], 31.2, 4.83, 3.96], 1.7)
plot([25.55, cells.beacon_keeper[1], 31.81, 6.67, 4.89], 2.5)
plot(plans.radio,1.42)
plot(plans.shelter,1.46)
plot(plans.pumpHall,2.83)
plot(plans.clinic,2.25)

const trestle = new Set(['c12','c19','c13','c20','c15'])
function road(a: XYZ, b: XYZ, id: string) {
  const [x,y,z] = a, dx = b[0]-x, dy = b[1]-y, dz = b[2]-z
  const length = Math.hypot(dx,dz)
  return { x,y,z, dx,dy,dz, length, bridge: trestle.has(id),
    margin: id === 'c11' ? 1.29 : 1.03, cx: x + dx/2, cz: z + dz/2,
    maxX: Math.abs(dx)/2 + 5, maxZ: Math.abs(dz)/2 + 5 }
}
const lanes = Object.entries(footpaths).flatMap(([id,path]) =>
  path.slice(1).map((b,i) => road(path[i], b, id))).filter(s => s.length > .00001)

/** Distance from the working limits of a road, yard or building. The
 * shoulder and both rails are included when reserving room for trees. */
export function workingEdge(x: number, z: number) {
  let distance = Math.min(
    range(x,z,53.8,69.73,20.32,32.45), range(x,z,54.37,61.44,11.52,18.98),
    range(x,z,-54,-36,11.7,17.38), range(x,z,-33.8,-18,-15.1,-8.8),
    range(x,z,-6,37.4,-11.88,11.88),
  )
  for (const b of plots) {
    const u = x-b.x, v = z-b.z
    distance = Math.min(distance,Math.max(Math.abs(u*b.c - v*b.s)-b.half,Math.abs(u*b.s + v*b.c)-b.back))
  }
  for (const l of lanes) {
    if (Math.abs(x-l.cx) > l.maxX || Math.abs(z-l.cz) > l.maxZ) continue
    const u = x-l.x, v = z-l.z
    const fraction = linear(0,l.length*l.length,u*l.dx + v*l.dz)
    const a = u - fraction*l.dx, b = v - fraction*l.dz
    distance = Math.min(distance,Math.sqrt(a*a + b*b) - (l.bridge ? 1.3 : l.margin))
  }
  return distance
}

export function resolution(x: number, z: number) {
  const rangeToTown = range(x,z,-81,74,-28,48)
  if (rangeToTown > 5) {
    const step = districtSpacing(x,z)
    if (x> -100 && x<90 && z> -128 && z<96) return Math.min(step,4.85)
    return step
  }
  if (x > -37 && x < 54.5 && z > 12.7 && z < 27.1) {
    for (const l of lanes) {
      if (l.bridge && Math.abs(x-l.cx) < l.maxX-2 && Math.abs(z-l.cz) < l.maxZ-2) return .68
    }
  }
  const margin = workingEdge(x,z)
  if (margin < -.6) return 1.94
  if (margin < .78) return .69
  return 1.03 + 2.1 * grade(.4,5.2,margin)
}

function backfill(x: number, z: number, y: number) {
  let span = 25, under = 0, side = 0, pavement = Infinity, shoulder = 3.08, kerb = 0
  for (const l of lanes) {
    if (Math.abs(x-l.cx) > l.maxX || Math.abs(z-l.cz) > l.maxZ) continue
    const u = x-l.x, v = z-l.z
    const fraction = linear(0,l.length*l.length,u*l.dx + v*l.dz)
    const a = u - fraction*l.dx, b = v - fraction*l.dz, sq = a*a + b*b
    const level = l.y + fraction*l.dy
    if (l.bridge && x < 54.2 && x > -36.4) {
      if (sq < span) {
        span = sq
        under = level
        side = (v*l.dx - u*l.dz) / l.length
      }
    } else if (sq < 9.49) {
      const d = Math.sqrt(sq)
      if (d < shoulder) { shoulder = d; kerb = level - .19 }
      pavement = Math.min(pavement,level - .17 + Math.max(0,d - l.margin-.11)*1.15)
    }
  }
  if (shoulder < 3.08) y = blend(kerb,y,grade(.78,3.08,shoulder))
  if (span < 25) {
    // Leave an open lip under the seaward railing; bed the uphill stringer
    // into a continuous ledge on the other side.
    const buildUp = grade(-35.45,-33.74,x) * grade(54.2,51.17,x)
    const drop = 3.47 * grade(1.025,-.78,side) * buildUp
    const ledge = Math.max(.54, under - .19 - drop)
    y = blend(ledge,y,grade(1.31,3.74,Math.sqrt(span)))
    if (x > 51.17) y = blend(y, Math.min(3.515, y), grade(52.2,54.2,x))
  }
  return Math.min(y,pavement)
}

const range = (x: number, z: number, x0: number, x1: number, z0: number, z1: number) =>
  Math.max(x0-x, x-x1, z0-z, z-z1)

/** Upper surface on dry land, including the hand-cut banks at the very edge. */
export function landHeight(x: number, z: number) {
  let y = urbanHeight(x,z,naturalHeight(x,z))
  if (x < -82 && x>-438 && z>=-97 && z<=88 && -bankDistance(x,z)<2.35) return 3.18
  if (x < -96 || z < -47 || z > 59) return y
  const cut = (h: number, d: number, reach: number) => { y = blend(h,y,grade(0,reach,d)) }
  const rock = fracture(x,z)
  if (x > -90 && x < -22) {
    const pans = 1.56 + .198*(z-22) + .074*(-x-52) + .24*rock
    cut(Math.max(1.41,pans),range(x,z,-77,-28,14,37),12)
    const southwest = range(x,z,-77,-29,20,47)
    y=blend(Math.min(y,8.4 + 1.18*Math.max(0,z-46)),y,grade(0,10,southwest))
  }
  if (z >= 1 && x >= -32) {
    const crest = 5.3 + 8.8 * grade(-34,4,x) + 2.5 * grade(5,23,x) - 11 * grade(26,50,x)
    cut(crest + .49*rock + .064*(z-28), range(x,z,-27,49,18,31),9)
  }
  cut(3.74 + .41*rock,range(x,z,-65,-33,-25,11),7.5)
  cut(4.19,range(x,z,-69.6,-64.3,-9.2,17.26),2.16)
  // 南桥头两层标高分开整地。上面承托转运栈桥，下面是和电台相接的石坪。
  // 台阶的高差留在栏杆内侧，避免把整个沿岸路口压进盐田的低洼处。
  cut(3.02+.028*(z-20),range(x,z,-77,-65.54,16.2,24.4),4.7)
  cut(3.12 + 1.5*grade(-21.6,-25,z)*grade(-34,-41.7,x),range(x,z,-60,-32,-26,-4),5)
  cut(3.12 + linear(-20,-5.1,x),range(x,z,-32,38,-18.5,-5.2),5.75)
  cut(4.12,range(x,z,-5.8,37.1,7.5,11.6),3.1)
  cut(cells.wharf[1]-.06,range(x,z,-53.8,-36.7,12,17.1),2.8)
  cut(3.54,range(x,z,54.2,71.2,20.97,32.41),3.13)
  cut(5.74,range(x,z,54.59,61.35,11.78,18.96),1.92)
  let roof = Infinity
  for (const b of plots) {
    const u = x-b.x, v = z-b.z
    const distance = Math.max(Math.abs(u*b.c - v*b.s)-b.half, Math.abs(u*b.s + v*b.c)-b.back)
    if (distance < b.width) {
      cut(b.height,distance,b.width)
      roof = Math.min(roof,b.height + 1.83 * Math.max(0,distance-.48))
    }
  }
  let pavement = backfill(x,z,y)
  // 北桥台的下坡留在踏步下方，低处的环港路与泵房入口处于同一层。
  if(x>-76&&x<-63&&z>-16&&z<-7.5){
    const shoulder=range(x,z,-73.2,-66.5,-12.7,-10.42)
    const level=3.024+.021*(-x-66.5)
    pavement=blend(Math.min(pavement,level),pavement,grade(0,2.72,shoulder))
  }
  if (x>=-69.6 && x<=-64.1 && z>=-9.2 && z<=17.25) return Math.min(pavement,4.22,roof)
  if (x >= 54.08 && x < 69.5 && z >= 20.62 && z <= 32.62) return 3.515
  if (x >= 54.7 && x <= 61.1 && z >= 11.84 && z <= 18.94) return 5.74
  return Math.min(roof,lotHeight(x,z,pavement))
}

/** The ship and people use the replay track. This query is just the solid
 * bank or the seabed below platforms, and does not advance the world. */
export function ground(x: number, z: number) {
  const d = bankDistance(x,z)
  return d > 1e-6 ? -Math.min(9,.81+d*1.61) : landHeight(x,z)
}

export function surfaceNormal(x:number,z:number,natural=false) {
  return normalOf(natural ? naturalHeight : ground,x,z)
}
