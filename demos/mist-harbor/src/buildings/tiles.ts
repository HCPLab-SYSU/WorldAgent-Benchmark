import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { coal, fir, iron, pitch } from './masonry.ts'

/** Two long pitches and an optional pair of hips. The side seam descends
 * towards the foot of the roof. Low, uneven tiles break up the eaves. */
export function tileRoof(b:Batch, w:number, d:number, y:number, rise:number,
                         wall:number, tile:number, inset=0, lip=.16) {
  const u=w/2+lip, v=d/2+lip, peak=y+rise, low=y-.12
  const ridge=Math.max(.25,v-inset)
  const dark=shade(tile,.68), sun=shade(tile,1.087)
  for (const s of [-1,1]) {
    const a:XYZ=[s*u,y,-v], c:XYZ=[s*u,y,v]
    const r0:XYZ=[0,peak,-ridge], r1:XYZ=[0,peak,ridge]
    b.face([a,c,r1,r0], [dark,tile,sun,tile])
    b.face([[s*u,low,-v],[s*u,low,v],c,a],shade(tile,.61))
    const strip = (x:number,z:number,f=.008):XYZ => [s*x*u,peak-rise*x+f,(ridge+inset*x)*z]
    // Only a few replacements or darker runs read from the harbour.
    for (let j=0;j<7;j++) {
      const x=.019+b.rng()*.804, z=b.rng()*1.702-.9
      const sz=Math.min(.98-z,b.rng()*.184+.026), sx=.031+b.rng()*.1
      const tone=shade(tile,.776+.327*b.rng())
      b.face([strip(x,z),strip(x+sx,z),strip(x+sx,z+sz),strip(x,z+sz)],tone)
    }
    const n=Math.max(3,Math.round(v*4.4))
    for (let i=0;i<n;i++) {
      const f=2*i/n-1, f1=2*(i+1)/n-1
      const x=1+b.rng()*.019
      b.face([strip(.974,f),strip(.974,f1),strip(x,f1),strip(x,f)],shade(tile,.665+.33*b.rng()))
    }
    if (inset) {
      b.face([[-u,y,s*v],[u,y,s*v],[0,peak,s*ridge]], [tile,dark,sun])
      b.face([[-u,low,s*v],[u,low,s*v],[u,y,s*v],[-u,y,s*v]],dark)
      for (const sign of [-1,1]) b.tube([sign*u,y,s*v],[0,peak,s*ridge],.051,tile,.064,5)
    } else {
      b.face([[-u,y,s*d/2],[u,y,s*d/2],[0,peak,s*d/2]],
        [shade(wall,.76),shade(wall,.9),shade(wall,.61)])
      for (const sign of [-1,1]) {
        b.face([[sign*u,y,s*v],[0,peak,s*v],[0,peak-.14,s*v],[sign*u,low,s*v]],shade(tile,.72))
      }
    }
    b.beam([s*u,low,-v],[s*u,low,v],.066,pitch)
  }
  b.tube([0,peak,-ridge-.04],[0,peak,ridge+.04],.089,shade(tile,1.12),.087,6)
}

export function exhaust(b:Batch, x:number, z:number, base:number, top:number, size:number, wall:number) {
  b.box(x,(base+top)/2,z,size,top-base,size*.84,wall)
  b.box(x,top-.111,z,size+.074,.081,size*.84+.064,shade(wall,.78))
  b.box(x,top-.045,z,size+.16,.094,size*.84+.112,shade(wall,1.13))
  const count=size>.57 ? 2 : 1
  for(let i=0;i<count;i++) {
    const u=x+size*((i+.5)/count-.5)
    const h=top+.216+b.rng()*.211
    b.tube([u,top,z],[u,h,z],.128,0x724337,.095,7)
    b.tube([u,h-.124,z],[u,h,z],.105,0x473534,.115,7)
    b.tube([u,h,z],[u,h+.004,z],.084,coal,.084,7)
  }
}

/** Hand-laid brick stack left by the boiling pans. The bands become sparse
 * above the working platform. A black throat is visible from high angles. */
export function stack(b:Batch,x:number,z:number,y:number,h:number,r:number) {
  const firebrick=0x814e3e
  b.box(x,y+1.4,z,r*2.48,2.8,r*2.49,0x674e44)
  b.tube([x,y+2,z],[x,y+h,z],r,firebrick,r*.672,13)
  for (const lift of [.23,.61,.805,.918,.973]) {
    const ring=r*(1-lift*.32)+.06
    const cy=y+h*lift
    b.tube([x,cy,z],[x,cy+.098,z],ring,lift>.9 ? pitch : iron,ring+.006,13)
  }
  b.tube([x,y+h-.7,z],[x,y+h-.27,z],.72*r,0x634038,.817*r,13)
  b.tube([x,y+h-.27,z],[x,y+h+.003,z],.817*r,0x493b38,.803*r,13)
  b.tube([x,y+h,z],[x,y+h+.01,z],r*.623,0x241f22,r*.623,13)
}

/** A single fall of standing-seam tin. No ornamental edging. */
export function leanTo(b:Batch,w:number,d:number,high:number,low:number,metal:number) {
  const a:XYZ=[-w/2,high,-d/2], c:XYZ=[w/2,low,d/2]
  b.face([a,[-w/2,low,d/2],c,[w/2,high,-d/2]],[metal,shade(metal,.75),shade(metal,.84),metal])
  const n=Math.max(1,Math.round(w/.88))
  for (let i=0;i<=n;i++) {
    const u=w*(i/n-.5)
    b.beam([u,high,-d/2],[u,low,d/2],.031,shade(metal,.754+.24*b.rng()))
  }
  b.box(0,low-.064,d/2,w,.136,.068,fir)
}
