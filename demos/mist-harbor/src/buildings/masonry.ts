import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'

// Outside is +Z. A last value of zero is unlit glass; no value is a
// traversable aperture, cut all the way through the finished wall.
export type Bay = [centre: number, width: number, sill: number, head: number, light?: number]
export const wet = 0x363537, coal = 0x29292c, iron = 0x474b49, ochre = 0x967149
export const fir = 0x685144, pitch = 0x433834, cream = 0xbaa589, smoked = 0x44403d
export const shell = .245

/** Stone and plaster respond mostly as swathes. The separate bands of
 * colour carry rising damp, the lime wash and the shadow below the eaves. */
function infill(b: Batch, l:number, r:number, low:number, high:number, outside:number, inside:number, height:number) {
  if (r - l < .001 || high - low < .001) return
  // Keep one profile across adjacent piers, lintels and windowsills.
  const bands = [[0,.464],[.318,.745],[.638,.942],[height-.502,1],[height,.756]]
  for(let i=1;i<bands.length;i++){
    const [lo,a]=bands[i-1], [hi,c]=bands[i]
    const y0=Math.max(low,lo), y1=Math.min(high,hi)
    if (y1 <= y0) continue
    const tone=(y:number)=>shade(outside,a+(c-a)*(y-lo)/(hi-lo))
    b.face([[l,y0,0],[r,y0,0],[r,y1,0],[l,y1,0]], [tone(y0),tone(y0),tone(y1),tone(y1)])
  }
  const dark = shade(inside,.55+.31*low/height), near = shade(inside,.55+.31*high/height)
  b.face([[r,low,-shell],[l,low,-shell],[l,high,-shell],[r,high,-shell]], [dark,dark,near,near])
  const d = high - low
  if (low===0 && d > .88) {
    b.box((l+r)/2,.039,-shell-.014,r-l,.078,.028,smoked)
    b.box((l+r)/2,.852,-shell-.013,r-l,.052,.026,shade(inside,.54))
    b.face([[r,.073,-.247],[l,.073,-.247],[l,.834,-.247],[r,.834,-.247]],
      [shade(inside,.43),shade(inside,.43),shade(inside,.72),shade(inside,.72)])
  }
  // Irregular exposed salt crust, just above the splash line.
  if (low===0 && r-l > .55 && b.rng() < .6) {
    // 盐渍沿墙基连成起伏的短带，限制在窗台以下，不留下尖三角。
    const h=Math.min(d,.348)*(.57+.69*b.rng()), n=Math.min(14,Math.ceil((r-l)/.42))
    const lip=(x:number)=>Math.min(d,h*(.78+.16*Math.sin(4.17*x+h)+.13*Math.sin(10.23*x)))
    const tint=(y:number)=>shade(outside,.46+.70*y)
    for(let i=0;i<n;i++){
      const a=l+(r-l)*i/n,c=l+(r-l)*(i+1)/n,ya=lip(a),yc=lip(c)
      b.face([[a,0,.006],[c,0,.006],[c,yc,.006],[a,ya,.006]],
        [shade(outside,.47),shade(outside,.47),tint(yc),tint(ya)])
    }
  }
}

/** Recessed glazing, coloured individually. Cold panes mirror the upper
 * sky; light from within only catches part of a lit casement. */
export function lightWell(b:Batch, w:number, h:number, light:number, stepped = false, daylight=true) {
  const x = w / 2, dark = light ? 0x8b603f : 0x262831
  const top = light ? 0xddaa6a : 0x5d6369
  b.face([[-x,0,-.13],[x,0,-.13],[x,h,-.13],[-x,h,-.13]],[dark,dark,top,top],daylight?-1-light:light)
  b.face([[-x,h*.052,-.127],[x,h*.13,-.127],[x,h*.51,-.127],[-x,h*.37,-.127]],
    light ? 0xbb7841 : 0x353940, light*.77)
  const bar = light ? 0x57473b : 0x352f2e
  const panes = Math.ceil(w / .79)
  for (let k = 0; k <= panes; ++k) b.box(w*(k/panes-.5),h*.5,-.119,.04,h,.079,bar)
  for (const t of stepped ? [0,.29,.56,.81,1] : [0,.69,1]) b.box(0,t*h,-.119,w,.037,.081,bar)
  b.box(0,-.037,-.053,w+.136,.084,.342,0x897c6d)
  b.box(0,-.012,.119,w+.122,.024,.036,0xa79780)
}

export function plaster(b:Batch, w:number, h:number, color:number, bays:Bay[] = [], inner = 0x928574, daylight=true) {
  let last = -w/2
  for (const [cx,width,sill,head,lamp] of [...bays].sort((a,c)=>a[0]-c[0])) {
    const l=cx-width/2, r=cx+width/2
    infill(b,last,l,0,h,color,inner,h)
    infill(b,l,r,0,sill,color,inner,h)
    infill(b,l,r,head,h,color,inner,h)
    for (const x of [l,r]) {
      const c = shade(color, x === l ? .63 : .76)
      b.face([[x,sill,0],[x,sill,-shell],[x,head,-shell],[x,head,0]], c)
    }
    b.face([[l,head,0],[r,head,0],[r,head,-shell],[l,head,-shell]],shade(color,.52))
    if (lamp !== undefined) b.at(cx,sill,0,0,()=>lightWell(b,width,head-sill,lamp,width>1.78,daylight))
    else {
      b.box(cx,head+.083,-.099,width+.31,.168,.32,shade(color,.73))
      for(const x of [l+.026,r-.026]) b.box(x,(sill+head)*.5,-.13,.054,head-sill,.105,pitch)
      b.box(cx,head-.024,-.13,width,.054,.11,pitch)
    }
    last = r
  }
  infill(b,last,w*.5,0,h,color,inner,h)
  b.box(0,h-.061,-.111,w,.124,.264,shade(color,.65))
}

/** Small chips of lime or damp. Coordinates are specified by the painter
 * on uninterrupted stretches of plaster, away from apertures. */
export function spall(b:Batch, x:number, y:number, w:number, h:number, color:number) {
  const n = 4 + Math.floor(b.rng()*3)
  for (let i=0;i<n;i++) {
    const u=y+h*(i/n)*.814, left=x-w*(.108+.33*b.rng()), right=x+w*(.05+b.rng()*.405)
    const rise=h*(.035+.137*b.rng())
    const z=.012+i*.002
    b.face([[left,u,z],[right,u-.032,z],[right-.043,u+rise,z],[left+.055,u+rise*.83,z]],
      [shade(color,1.059),color,shade(color,.94),shade(color,1.031)])
  }
}

/** A short parabolic catenary for the bell pull, phone wires and clotheslines. */
export function slack(b:Batch, from:XYZ, to:XYZ, drop:number, radius=.012, color=coal) {
  let last = from
  for (let i=1;i<=7;i++) {
    const f=i/7
    const point:XYZ=[from[0]+f*(to[0]-from[0]), from[1]+(to[1]-from[1])*f-4*drop*f*(1-f), from[2]+f*(to[2]-from[2])]
    b.tube(last,point,radius,color,radius,4)
    last=point
  }
}

export function floor(b:Batch, width:number, depth:number, finish:number, stride=.73, z0=0, x0=0) {
  b.box(x0,-.28,z0,width,.51,depth,0x45413a)
  const n=Math.ceil(depth/stride), pitch=depth/n
  const left=x0-width/2, right=x0+width/2
  for (let i=0;i<n;i++) {
    const z=z0-depth/2+pitch*i, end=z+pitch-.006
    const tone=shade(finish,.86+.166*b.rng())
    const edge=shade(tone,.63)
    const x=x0+width*.221*(b.rng()-.5)
    b.face([[left,0,z],[left,0,end],[x,0,end],[x,0,z]], [edge,edge,tone,tone])
    b.face([[x,0,z],[x,0,end],[right,0,end],[right,0,z]], [tone,tone,edge,edge])
  }
}
