import { ShapeUtils, Vector2 } from 'three'
import type { XYZ } from '../atlas.ts'
import { rim } from './channel.ts'
import { landHeight, resolution } from './height.ts'
import { apronLimit, footingLimit } from '../district.ts'

type SurveyPoint = { x: number; z: number; step: number; index: number }
type Face = [SurveyPoint, SurveyPoint, SurveyPoint]
function sq(a: SurveyPoint,b: SurveyPoint) {
  return (a.x-b.x)**2 + (a.z-b.z)**2
}
function turn(a: SurveyPoint,b: SurveyPoint,c: SurveyPoint) {
  return (b.x-a.x)*(c.z-a.z) - (b.z-a.z)*(c.x-a.x)
}
const key = (a: SurveyPoint,b: SurveyPoint) => a.index*0x100000 + b.index

/** Replace long interior diagonals where a convex pair admits a shorter one.
 * A boundary contour edge never has an opposite face, so it cannot move. */
function shorten(faces: Face[]) {
  const pending = new Map<number,number>()
  const used = new Uint8Array(faces.length)
  for (let i=0;i<faces.length;i++) {
    const f = faces[i]
    for (let k=0;k<3;k++) {
      const a = f[k], b = f[(k+1)%3], c = f[(k+2)%3]
      const j = pending.get(key(b,a))
      if (j === undefined) {
        pending.set(key(a,b),i)
        continue
      }
      if (used[j]) continue
      const g = faces[j]
      const d = g[(g.indexOf(a)+1)%3]
      if (sq(a,b) > sq(c,d)*1.02 && turn(a,d,c)>1e-6 && turn(b,c,d)>1e-6) {
        faces[i] = [a,d,c]
        faces[j] = [b,c,d]
        used[i] = used[j] = 1
        break
      }
    }
  }
}

/** Refine directly on the coast polygon. Both sides of an edge consult the
 * same midpoint and sample spacing, including collinear quays and the notch
 * beside the pontoon. No rectangular outer extent or tessellation into sea. */
export function survey() {
  const points: SurveyPoint[] = []
  function point(x: number,z: number) {
    const p: SurveyPoint = { x,z, step: resolution(x,z), index: points.length }
    points.push(p)
    return p
  }
  const loop = rim.map(([x,z]) => point(x,z))
  let faces: Face[] = ShapeUtils.triangulateShape(rim.map(([x,z]) => new Vector2(x,z)),[])
    .map(([a,b,c]) => [loop[a],loop[b],loop[c]])
  for (let i=0;i<8;i++) shorten(faces)
  const levels = [21,9,4,1.9,0]
  for (const level of levels) {
    const mids = new Map<number,SurveyPoint>()
    const joint = (a: SurveyPoint,b: SurveyPoint) => a.index<b.index ? key(a,b) : key(b,a)
    let next: Face[] = []
    function bisect(a: SurveyPoint,b: SurveyPoint,c: SurveyPoint) {
      const ab = sq(a,b), bc = sq(b,c), ca = sq(c,a)
      if (bc>ab && bc>=ca) [a,b,c] = [b,c,a]
      else if (ca>ab) [a,b,c] = [c,a,b]
      const limit = Math.max(level,Math.min(a.step,b.step,c.step))
      if (sq(a,b) <= limit*limit) {
        // Adopt any cuts already requested by a finer neighbour.
        if (mids.has(joint(b,c))) [a,b,c] = [b,c,a]
        else if (mids.has(joint(c,a))) [a,b,c] = [c,a,b]
        else if (!mids.has(joint(a,b))) {
          next.push([a,b,c])
          return
        }
      }
      const id = joint(a,b)
      let m = mids.get(id)
      if (!m) {
        const ratio = .5 + .068*Math.sin(a.index*37.82 + b.index*13.41)
        m = point(a.x + ratio*(b.x-a.x),a.z + ratio*(b.z-a.z))
        mids.set(id,m)
      }
      bisect(a,m,c)
      bisect(m,b,c)
    }
    let before: number
    do {
      before = mids.size
      next = []
      for (const f of faces) bisect(...f)
      faces = next
    } while (mids.size > before)
    shorten(faces)
    if (level>0) shorten(faces)
  }
  const vertices = points.map(({x,z}):XYZ => [x,landHeight(x,z),z])
  const indices = faces.map(([a,b,c]):[number,number,number] => [a.index,c.index,b.index])
  for (const [i,j,k] of indices) {
    const a=vertices[i], b=vertices[j], c=vertices[k]
    const left=Math.min(a[0],b[0],c[0]), right=Math.max(a[0],b[0],c[0])
    const top=Math.min(a[2],b[2],c[2]), bottom=Math.max(a[2],b[2],c[2])
    const limit=footingLimit((left+right)/2,(top+bottom)/2,(right-left)/2,(bottom-top)/2)
    if (!isFinite(limit)) continue
    for (const p of [a,b,c]) if(p[1]>limit) p[1]=Math.min(p[1],apronLimit(p[0],p[2],limit))
  }
  return { vertices, indices }
}

export type Survey = ReturnType<typeof survey>

/** Barycentric height on the actual triangles. A sapling on a bank must
 * root in the rendered slope even where the ridge is sampled coarsely. */
export function surfaceOf({ vertices, indices }: Survey) {
  const bins = new Map<number,number[]>()
  const bucket = (value: number) => Math.floor(value/6)
  for (let i=0;i<indices.length;i++) {
    const [ia,ib,ic] = indices[i], a=vertices[ia], b=vertices[ib], c=vertices[ic]
    const x0=bucket(Math.min(a[0],b[0],c[0])), x1=bucket(Math.max(a[0],b[0],c[0]))
    const z0=bucket(Math.min(a[2],b[2],c[2])), z1=bucket(Math.max(a[2],b[2],c[2]))
    for (let x=x0;x<=x1;x++) for (let z=z0;z<=z1;z++) {
      const key = x*256+z
      const bin = bins.get(key)
      if (bin) bin.push(i)
      else bins.set(key,[i])
    }
  }
  return (x: number,z: number) => {
    const bin = bins.get(bucket(x)*256+bucket(z))
    if (bin) for (const i of bin) {
      const [ia,ib,ic] = indices[i], a=vertices[ia], b=vertices[ib], c=vertices[ic]
      const u=x-a[0], v=z-a[2], e=b[0]-a[0], f=b[2]-a[2], g=c[0]-a[0], h=c[2]-a[2]
      const area=e*h-f*g
      const k=(u*h-v*g)/area, l=(v*e-u*f)/area
      if (k>=-1e-8 && l>=-1e-8 && k+l<=1.00000001)
        return a[1]+(b[1]-a[1])*k+(c[1]-a[1])*l
    }
    return -3.4
  }
}
