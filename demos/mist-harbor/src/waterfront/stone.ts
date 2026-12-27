import { Batch, shade } from '../paint.ts'
import type { XZ, XYZ } from '../atlas.ts'
import { lockLift } from '../weather/current.ts'

/**
 * The masonry is a continuous battered profile. Angled cuts, silt, patches of
 * exposed aggregate and sparse shells break up the line, not a repeated tile.
 * All the local coordinates below look towards open water (+Z).
 */
const wet = 0x303536, grit = 0x58554e, steel = 0x383a3b
const pick = (b: Batch, colors: number[]) => colors[Math.floor(b.rng() * colors.length)]
const slate = [0x67625c,0x625e59,0x675e54,0x70675f]
const chalk = [0x948d7e,0x978676,0x827c70,0x877f72]

function barnacles(b: Batch, x: number, y: number, z: number, width: number) {
  // Shallow irregular clumps on the tide line. A few barnacles project and
  // catch morning light, the rest merge into a streak when seen from the boat.
  for (let i=0; i<9; ++i) {
    const u = x + (b.rng() - .5) * width, v = y + (b.rng() - .5) * .127
    const w = .011 + b.rng() * .041
    const color = pick(b,[0x655f50,0x76735d,0x4a5046,0x494339,0x686756])
    const left: XYZ = [u-w,v,z], right: XYZ = [u+w,v-.42*w,z], top: XYZ = [u,v+w,z+.018]
    b.face([left,right,top],[shade(color,.56),color,shade(color,1.18)])
    if (i%3 === 0) b.face([left,right,[u,v-.68*w,z+.019]],shade(color,.7))
  }
}

function saltWash(b: Batch, a: number, end: number, z: number, level: number) {
  const n = Math.max(1, Math.ceil((end-a)/.37))
  const high = level + .04
  let x = a, y = high
  for (let j=0; j<n; ++j) {
    const u = a + (end-a)*(j+1)/n, h = high+.143*b.rng()-.068
    b.face([[x,level-.147,z],[u,level-.147,z],[u,h,z],[x,y,z]],
      [0x343b38,0x343836,0x43463e,0x45483e])
    if (b.rng() < .35) {
      b.face([[x,y,z],[u,h,z],[(x+u)/2,high+.147*b.rng()+.07,z]],0x40463b)
      barnacles(b,(x+u)/2,h+.05,z+.006,u-x)
    }
    x = u
    y = h
  }
}

function stains(b: Batch, a: number, end: number, top: number, z: number) {
  const middle = a + (end-a) * (.2+.6*b.rng())
  const tone = pick(b,[0x474542,0x534b45,0x565249,0x615548])
  for (let i=0; i<5; ++i) {
    const x = middle + .6*(b.rng()-.5)
    const w = .025+.158*b.rng(), len = (.09+b.rng()**2*.56)*top
    const base = x + (b.rng()-.5)*.092
    b.face([[x,top,z],[x+w,top,z],[base+.028,top-len*.84,z+.002],[base,top-len,z+.002]],
      [shade(tone,.68),shade(tone,.7),tone,shade(tone,.93)])
  }
}

function wallBody(b: Batch, len: number, h0: number, h1: number, lowWater:number) {
  const height = (x: number) => h0 + (h1-h0)*x/len
  const panels = Math.max(1,Math.round(len / 4.86))
  const step = len/panels
  // The recessed layer also closes the face below the low-water mark.
  b.face([[0,-1.75,.041],[len,-1.75,.041],[len,h1-.06,.041],[0,h0-.06,.041]],wet)
  for (const x of [0,len]) {
    b.face([[x,-1.75,-.65],[x,-1.75,.055],[x,height(x),.055],[x,height(x),-.65]],grit)
  }
  let u = 0
  for (let i=0; i<panels; i++) {
    const v = i === panels-1 ? len : (i+.76+.48*b.rng())*step
    const a = u+.006, d = v-.008
    const H = height(a)-.34, K = height(d)-.34
    const base = pick(b,slate), z = .068+.043*b.rng()
    // Large sawn slabs. Salt rises irregularly around the eroded toe.
    const bottom = lowWater+.58+b.rng()*.46
    b.face([[a,-1.5,z+.097],[d,-1.5,z+.097],[d,bottom,z],[a,bottom,z]],
      [0x192426,0x23282a,0x434641,0x4a4a44])
    b.face([[a,bottom,z],[d,bottom,z],[d,K,z],[a,H,z]],
      [0x434641,0x454742,shade(base,.96),base])
    for (const x of [a,d]) {
      b.face([[x,-1.5,.04],[x,-1.5,z+.097],[x,bottom,z],[x,bottom,.04]],wet)
      b.face([[x,bottom,.04],[x,bottom,z],[x,height(x)-.34,z],[x,height(x)-.34,.04]],wet)
    }
    saltWash(b,a,d,z+.043,lowWater+.29)
    if (i%3 !== 2 && d-a>1.8) stains(b,a,d,Math.min(H,K),z+.006)
    // Exposed courses where a plate of render has spalled off.
    if (b.rng() < .62 && d-a>1.44) {
      const mid = a+(d-a)*.53, rise = H*.46
      const w = Math.min(1.22,(d-a)*.31)
      const front = z+.012
      b.face([[mid-w,rise,front],[mid+.61*w,rise-.09,front],
        [mid+w,rise+.25,front],[mid+.16*w,rise+.43,front]],0x504e49)
      b.face([[mid-.68*w,rise+.056,front+.002],[mid-.05*w,rise+.017,front+.002],
        [mid+.02*w,rise+.182,front+.002],[mid-.43*w,rise+.189,front+.002]],0x6a6257)
      b.face([[mid,rise+.027,front+.001],[mid+.561*w,rise-.031,front+.001],
        [mid+.715*w,rise+.12,front+.001],[mid+.086*w,rise+.184,front+.001]],0x615949)
    }
    u = v
  }

  // A narrow overhanging lip throws a continuous shadow. The cope has an
  // uneven bevel so a low horizontal light picks out only the highest ridges.
  const stones = Math.max(1,Math.round(len/1.93))
  u = 0
  for (let i=0; i<stones; i++) {
    const v = i===stones-1 ? len : len*(i+.77+.43*b.rng())/stones
    const H = height(u), K = height(v)
    const edge = .18+.065*b.rng(), chamfer = .025+.045*b.rng()
    const c = pick(b,chalk)
    b.face([[u,H-.51,.122],[v,K-.51,.122],[v,K-.319,.137],[u,H-.319,.137]],
      [grit,grit,wet,wet])
    b.face([[u,H-.34,-.36],[v,K-.34,-.36],[v,K-.34,edge],[u,H-.34,edge]],wet)
    b.face([[u,H-.34,edge],[v,K-.34,edge],[v,K-.042,edge],[u,H-chamfer,edge]],
      [shade(c,.69),shade(c,.67),shade(c,.93),c])
    b.face([[u,H-chamfer,edge],[v,K-.042,edge],[v,K,edge-.06],[u,H,edge-.087]],shade(c,1.06))
    b.face([[u,H,edge-.087],[v,K,edge-.06],[v,K,-.96],[u,H,-.96]],c)
    for (const x of [u,v]) {
      const y = height(x)
      b.face([[x,y-.34,-.96],[x,y-.34,edge],[x,y-.047,edge],[x,y,-.96]],shade(c,.77))
    }
    u=v
  }
}

export function embankment(b: Batch, from: XZ, to: XZ, left: number, right = left) {
  const dx=to[0]-from[0], dz=to[1]-from[1]
  const len=Math.hypot(dx,dz)
  if (len < .08) return
  // Keep permanent deposits on the masonry at the low-water mark of
  // each pool, including the chamber after it empties towards the bay.
  const lowWater=lockLift(from[0]+dx/2,from[1]+dz/2,0,0)
  b.at(from[0],0,from[1],Math.atan2(-dz,dx),()=>wallBody(b,len,left,right,lowWater))
}

/** Rusted access rail with an opening where the ladder emerges. */
export function parapet(b: Batch, a: number, end: number, y: number, z: number) {
  const n=Math.ceil((end-a)/2.95)
  for (let i=0; i<=n; i++) {
    const x=a+(end-a)*i/n
    b.tube([x,y,z],[x,y+1.03,z],.027,steel)
    b.box(x,y+.034,z,.135,.065,.157,0x453c39)
    if (i%3===1) b.tube([x,y+.85,z],[x,y+.94,z],.029,0x665042)
  }
  b.beam([a,y+.52,z],[end,y+.52,z],.022,0x473d39)
  b.tube([a,y+1.024,z],[end,y+1.024,z],.027,0x62554a)
}

export function access(b: Batch, x: number, h: number) {
  for (const sign of [-1,1]) {
    const u=x+.248*sign
    b.tube([u,-.08,.35],[u,h+.8,.35],.025,0x633f30)
    b.tube([u,h+.815,.35],[u,h+.815,-.19],.025,0x836348)
    b.tube([u,h+.815,-.19],[u,h,-.19],.025,steel)
    for (let y=.633;y<h;y+=1.157) {
      b.box(u,y,.187,.058,.05,.371,steel)
      b.face([[u-.085,y,.124],[u+.05,y,.124],[u+.031,y-.36,.124]],0x52392e)
    }
  }
  for (let y=.225; y<h; y+=.286) b.tube([x-.244,y,.349],[x+.244,y,.349],.018,steel,.021,6)
}
