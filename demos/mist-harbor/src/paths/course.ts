import type { XYZ, XZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { terrainHeight } from '../terrain.ts'

/** The walking line is the datum. Join normals meet on a mitre so plank
 * edges, bearing faces and parapets all close at the same corner. */
export type Strip = {
  run: number
  rise: number
  half: number
  point(u: number, side?: number, height?: number): XYZ
}

function normal(p: XYZ, q: XYZ): XZ {
  const dx = q[0] - p[0], dz = q[2] - p[2], length = Math.hypot(dx, dz)
  return [-dz / length, dx / length]
}

export function course(nodes: XYZ[], width: number): Strip[] {
  const half = width / 2
  const normals = nodes.slice(1).map((p, i) => normal(nodes[i], p))
  const cuts: XZ[] = nodes.map((_, i) => {
    const [x, z] = normals[i] ?? normals[i - 1]
    const [w, v] = normals[i - 1] ?? normals[i]
    const d = Math.max(.78, 1 + w * x + v * z)
    return [(x + w) / d, (z + v) / d]
  })
  return nodes.slice(1).map(([x, y, z], i) => {
    const [a, h, b] = nodes[i], [ax, az] = cuts[i], [bx, bz] = cuts[i + 1]
    const run = Math.hypot(x - a, z - b), rise = y - h
    return {
      run, rise, half,
      point(u: number, side = 0, height = 0): XYZ {
        return [
          a + (x - a) * u + (ax + (bx - ax) * u) * side,
          h + rise * u + height,
          b + (z - b) * u + (az + (bz - az) * u) * side,
        ]
      },
    }
  })
}

export const move = ([x,y,z]: XYZ, dy: number): XYZ => [x, y + dy, z]
export const along = (a: XYZ, b: XYZ, u: number): XYZ => [
  a[0] + (b[0] - a[0]) * u, a[1] + (b[1] - a[1]) * u, a[2] + (b[2] - a[2]) * u,
]

export function railing(b:Batch,points:XYZ[]) {
  const iron=0x353e40,band=0x99744e
  let prev:XYZ|undefined
  for(const at of points){
    b.tube(move(at,-.032),move(at,.078),.079,iron,.068,6)
    b.tube(move(at,.076),move(at,.921),.037,iron,.028,6)
    b.tube(move(at,.85),move(at,.884),.046,band,.046,7)
    b.tube(move(at,.883),move(at,.95),.049,iron,.039,7)
    if(prev){
      b.tube(move(prev,.435),move(at,.435),.019,iron,.019,5)
      b.tube(move(prev,.916),move(at,.916),.036,0x584c3c,.036,7)
    }
    prev=at
  }
}

// 每根立柱落在踏板中心。转折处共用一段斜扶手，不在相邻两级各立一根。
function posts(s:Strip,n:number,side:number,skip=0) {
  const last=n-1-skip
  if(last<0)return []
  const count=Math.min(last,Math.max(2,Math.ceil(s.run*last/n/1.13)))
  return Array.from({length:count+1},(_,i)=>{
    const u=(Math.round(i*last/(count||1))+.5)/n
    return s.point(u,side*(s.half-.102))
  })
}

// 过街的一侧提前两级收口，让出转身的位置。
export function handrails(b:Batch,s:Strip,n:number,opening=0) {
  if(n<3)return
  for(const side of [-1,1])railing(b,posts(s,n,side,side===opening?2:0))
}

export function flightRails(b:Batch,stairs:Strip[]) {
  for(const side of [-1,1]){
    railing(b,stairs.flatMap((s,i)=>posts(s,treadCount(s),side,i+1<stairs.length?1:0)))
  }
}

const treadCount=(s:Strip)=>Math.ceil(Math.abs(s.rise)/.147)

/** Up-facing cap and faces darkening into the joint. No outlines.
 * Cut stone and bridge beams get an underside visible from the water. */
export function slab(batch: Batch, top: XYZ[], color: number | number[], lip: number,
                     thickness: number, underside = false) {
  const under = top.map(p => move(p,-thickness))
  const foot = shade(lip,.59)
  batch.face(top,color)
  for (let j = 0; j < top.length; j++) {
    const k = (j + 1) % top.length
    batch.face([top[j],under[j],under[k],top[k]],[lip,foot,foot,lip])
  }
  if (underside) batch.face(under.reverse(),foot)
}

export function ribbon(b: Batch, strip: Strip, drop: number, depth: number, color: number) {
  const { point: p, half: w } = strip
  // A twisting mitre on a steep grade is not planar. Split the ruled surface
  // to keep its backing from cutting through the centre of the planks.
  const n = 1 + Math.ceil(Math.abs(strip.rise) * 5)
  for (let i=0; i<n; i++) {
    const a=i/n, c=(i+1)/n
    const left=p(a,-w,-drop), right=p(a,w,-drop), up=p(c,w,-drop), low=p(c,-w,-drop)
    b.face([left,right,up,low],color)
    b.face([move(low,-depth),move(up,-depth),move(right,-depth),move(left,-depth)],shade(color,.59))
    for (const [first,last] of [[left,low],[up,right]]) {
      const heel=shade(color,.69)
      b.face([first,last,move(last,-depth),move(first,-depth)], [color,color,heel,heel])
    }
    if (!i) b.face([left,move(left,-depth),move(right,-depth),right],color)
    if (i===n-1) b.face([up,move(up,-depth),move(low,-depth),low],color)
  }
}

/** Short worn flights. Use half risers at either landing to keep the
 * centre of each tread on the same grade used to sample the actors. */
export function flight(b: Batch, strip: Strip, wood: boolean) {
  const { point: p, rise, half: w } = strip
  const n = treadCount(strip)
  for (let j = 0; j < n; j++) {
    const a = j / n, z = (j + 1) / n
    const offset = rise * .5 / n
    const near = (v: number) => p(a,v,offset)
    const far = (v: number) => p(z,v,-offset)
    const paint = shade(wood ? 0x77624e : 0x827668,.84 + .22 * b.rng())
    const shadow = shade(paint,.76)
    const lip=wood ? 0x473b31 : 0x524942
    const heel=shade(lip,.65)
    b.face([near(-w),near(w),far(w),far(-w)], [paint,shadow,shadow,paint])
    // 每条立板只铺一次，侧板下口沿承重斜梁走，避免相邻台阶的
    // 竖面与斜梁外皮共面，在低角度镜头里闪烁。
    for(const side of [-w,w]){
      b.face([near(side),far(side),p(z,side,-.132),p(a,side,-.132)],[lip,lip,heel,heel])
    }
    const lead = offset > 0 ? near : far, back = offset > 0 ? far : near
    const end = offset>0 ? j===0 : j===n-1
    const drop = end ? .132+Math.abs(offset) : Math.abs(offset)*2
    b.face([lead(-w),move(lead(-w),-drop),move(lead(w),-drop),lead(w)],[lip,heel,heel,lip])
    if(offset>0 ? j===n-1 : j===0){
      const toe=.132-Math.abs(offset)
      b.face([back(-w),move(back(-w),-toe),move(back(w),-toe),back(w)],heel)
    }
    const edge = (v: number, fraction: number) => move(along(lead(v),back(v),fraction),.003)
    const worn = w * (.6 + .35 * b.rng())
    b.face([edge(-worn,.01),edge(worn*.86,.01),edge(worn*.68,.077),edge(-worn*.79,.104)],
      shade(paint,1.24))
  }
}

/** Packed ash and paving. Fragmenting only part of each surface keeps the
 * path a single quiet mass at a distance. */
export function flagstones(b: Batch, s: Strip, base = 0x76695a, stairs = true) {
  const { point: p, half: w, rise, run } = s
  if (stairs && Math.abs(rise) > .297 * run) {
    ribbon(b,s,.132,.53,0x403d38)
    flight(b,s,false)
    return
  }
  const bed=.014
  ribbon(b,s,bed,.45,shade(base,.67))
  const n = Math.max(1,Math.floor(run/.872))
  let a = 0
  for (let i = 1; i <= n; i++) {
    const d = (i === n ? i : i + (b.rng() - .5) * .36) / n
    const c = shade(base,.89 + .17 * b.rng())
    const lip = shade(c,.76)
    const joint = i === n ? d : d - .009 / run
    if (b.rng() < .43 && w > .65) {
      const split = w * (b.rng() - .5)
      b.face([p(a,-w),p(a,split-.005),p(joint,split-.005),p(joint,-w)],[lip,c,c,c])
      b.face([p(a,split+.005),p(a,w),p(joint,w),p(joint,split+.005)],[c,lip,lip,c])
    } else b.face([p(a,-w),p(a,w),p(joint,w),p(joint,-w)],[c,lip,lip,c])
    // 封住两侧石板边缘到灰浆层之间的空隙，板间保留九毫米灰缝。
    for(const [u,v,side] of [[a,joint,-w],[joint,a,w]]){
      b.face([p(u,side),p(v,side),p(v,side,-bed),p(u,side,-bed)],lip)
    }
    if (b.rng() < .24) {
      // 沿拼缝留窄小凿痕，正面和石板法线一致。
      const k = (b.rng() - .5) * w, m = a + (joint-a) * .21
      b.face([p(a,k,.004),p(a,k+.049,.004),p(m,k+.068,.004),p(m,k+.054,.004)],
        [shade(c,.72),shade(c,.84),shade(c,.98),shade(c,.9)])
    }
    a = d
  }
}

/** 两侧挡墙各自落在实际三角网格上。以半幅路基封住端头，避免
 * 石坡接栈道或穿过岸线时，顺着纵坡能看见面层下的空腔。 */
function apron(b: Batch, s:Strip) {
  const n=Math.ceil(s.run/1.03)
  for (let j=0;j<n;j++) {
    const u=j/n, v=(j+1)/n
    for (const side of [-1,1]) {
      const out=side*(s.half+.032)
      const a=s.point(u,out,-.111), c=s.point(v,out,-.111)
      let depth=0
      for(let k=0;k<=4;k++) for(const offset of [0,out*.5,out]){
        const [x,y,z]=s.point(u+(v-u)*k/4,offset,-.111)
        depth=Math.max(depth,y-terrainHeight(x,z))
      }
      if(depth<.21) continue
      const block=[a,c,s.point(v,0,-.111),s.point(u,0,-.111)]
      const h=depth+.31
      slab(b,block,0x605549,shade(0x584f45,.91+.15*b.rng()),h,true)
      if (h>1.12) {
        const tone=shade(0x675d50,.87+.14*b.rng())
        b.beam(move(a,-.364),move(c,-.364),.115,tone)
      }
    }
  }
}

export function pavingStrips(b: Batch, strips: Strip[], tint?: number) {
  for (const s of strips) {
    flagstones(b,s,tint)
    apron(b,s)
  }
}

export function paved(b: Batch, line: XYZ[], width: number, tint?: number) {
  pavingStrips(b,course(line,width),tint)
}
