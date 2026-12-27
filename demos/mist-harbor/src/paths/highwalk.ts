import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { terrainHeight } from '../terrain.ts'
import { footpaths } from '../walk.ts'
import { along, course, flight, move, ribbon, type Strip } from './course.ts'

const tar = 0x332f2b, oak = 0x584534, rope = 0x655542, iron = 0x383432

/** A few long hairlines run with the grain. The inner ends of the planks
 * are silvered with salt. Rain collects along the cliff-side stringer. */
function decking(b: Batch, s: Strip, landing: boolean, tower: boolean) {
  const { point: p, rise, run, half: w } = s
  const steep = Math.abs(rise) > run * .335
  ribbon(b,s,steep ? .132 : .022,.118,tar)
  if (steep) return flight(b,s,true)
  const count = Math.ceil(run / .304)
  let start = 0
  for (let j = 1; j <= count; j++) {
    const end = j === count ? 1 : (j + b.rng()*.37 - .185) / count
    const q = end - .012 / run
    const base = shade(b.rng()<.174 ? 0x756555 : 0x72604e,.89+.19*b.rng())
    // 侧巷接入的两段木板锯齐至同一条边，其余位置保留长短错落的板头。
    const tip = w - b.rng() * (landing || tower ? 0 : .042), tail = -w + (tower ? 0 : .044) * b.rng()
    const dark = shade(base,.685), pale = shade(base,1.069)
    const corners = [p(start,tail),p(start,tip),p(q,tip),p(q,tail)]
    b.face(corners,[pale,dark,dark,base])
    b.face([corners[0],move(corners[0],-.076),move(corners[3],-.076),corners[3]],
      [base,tar,tar,dark])
    if (b.rng() < .76) {
      const x = start + (q-start)*(.17+b.rng()*.3), size = b.rng()*.08/run
      const z = Math.max(tail+.481,.76 - b.rng()*1.49)
      b.face([p(x,z,.004),p(x+size,z,.004),p(x+size*.69,z-.37,.004),p(x,z-.476,.004)],
        b.rng()>.32 ? shade(base,.85) : shade(base,1.13))
    }
    if (b.rng() < .37) {
      const v = .45*start+.55*q
      const edge = p(v,tail+.124,.005)
      b.tube(move(edge,-.013),edge,.018,0x312e27,.014,5)
      const off=.013/run
      b.face([p(v-off,tail+.138,.004),p(v+off,tail+.14,.004),
        p(v+.004/run,tail+.243,.004)],shade(base,.84))
    }
    if (b.rng() < .12) {
      const t = (start+q)*.5
      b.face([p(t,tail,.006),p(t+.014/run,tail,.006),p(t,tail+.17,.006)],shade(base,.68))
      b.face([p(start,.21,.004),p(start,.236,.004),p(q,.329,.004),p(q,.31,.004)],shade(base,.87))
    }
    start = end
  }
}

/** Five-sided cut masonry below the braces. Socket corners overlap the
 * actual rock so no foot of a strut can terminate in air. */
function bent(b: Batch, s: Strip, u: number, reinforced: boolean) {
  const { point: p, half: w } = s
  const outer = p(u,-w+.042,-.29), inner = p(u,w-.045,-.29)
  b.beam(outer,inner,.247,tar)
  const foot = p(u,.015)
  const g = terrainHeight(foot[0],foot[2])
  const height = Math.max(.24,foot[1] - g)
  const seat: XYZ = [foot[0],g - .134,foot[2]]
  const heel = p(u,.015,-Math.min(height+.123,2.61))
  b.beam(move(seat,-.68),move(heel,.146),.324,0x373533)
  b.beam(outer,heel,.211,oak)
  b.beam(p(u,-.48,-.31),p(u,.018,-height*.604),.102,0x44342d)
  if (height>1.7) {
    const stop = p(u,-w+.259,-.447)
    b.beam(stop,p(u,-w+.259,-.799),.245,0x5a493a)
    b.tube(stop,move(stop,.067),.169,0x363638,.163,6)
    b.beam(move(heel,.156),p(u,.24,-.227),.106,0x4a4139)
  }
  if (!reinforced) return
  const [x,y,z] = p(u,-.852)
  const base = Math.min(terrainHeight(x,z)-.55,y-2.24)
  const head = p(u,-.852,-.345)
  const toe: XYZ = [x,base,z]
  b.tube(toe,head,.175,0x483e33,.121,6)
  b.tube(move(head,-.228),move(head,-.11),.144,iron,.141,7)
  b.tube(toe,move(toe,.88),.38,0x49423d,.251,6)
  b.beam(move(head,-1.387),p(u,.76,-.266),.134,0x534034)
  const slot = Math.min(1,u + 1.72/s.run)
  b.beam(move(head,-1.814),p(slot,-.85,-.242),.163,0x594432)
}

function stringers(b: Batch, s: Strip, side: number) {
  const { point: p, run, rise, half: w } = s
  const plank = side * (w-.097)
  const step = Math.abs(rise) > run * .335
  const depth = step ? -.263 : -.182
  b.beam(p(0,plank,depth),p(1,plank,depth),.166,0x47382e)
  b.beam(p(0,plank*.32,depth),p(1,plank*.32,depth),.156,0x392f2b)
}

/** Distinct profiles for fixed rail, worn edge stock and hanging lines.
 * Only the exposed face needs a full-length barrier. */
function rail(b: Batch, s: Strip, i: number, stop: boolean, setback=0) {
  const { point: p, rise, run, half } = s
  const w = -half+.041
  const bays = Math.max(1,Math.round(run / 2.375))
  const damaged = i % 5 === 2
  const hand = damaged ? rope : 0x5a4c3d
  const steep = Math.abs(rise) > .27*run
  const tension = steep ? .047 : .138
  const foot = (u: number) => p(u,w,-.319)
  const cap = (u: number) => p(u,w-.039,.974)
  const span=(1-setback/run)/bays
  for (let k=0; k<=bays; k++) {
    const u=k*span, next=(k+1)*span
    if (k < bays || stop) {
      const tip = move(cap(u),.08 + .056*b.rng())
      b.tube(foot(u),tip,.071,tar,.056,5)
      if (k === 0 || b.rng() > .59) {
        b.tube(move(tip,-.042),tip,.061,b.rng() > .84 ? 0x87513b : 0x655d50,.057,5)
        b.tube(move(foot(u),.177),move(foot(u),.255),.081,iron,.081,5)
      }
      if (!k && i%3 === 1) {
        const a = p(u,w-.071,.455), c = p(u,w-.454,-.269)
        b.beam(a,c,.067,iron)
        b.beam(c,p(u,w+.595,-.277),.092,iron)
      }
      // A little beaten iron wrapping the split grain of a repaired post.
      if (k===0 && i%5===4) {
        const h=move(cap(u),-.162)
        for (let j=0;j<4;j++) b.tube(move(h,-.021*j),move(h,.02-.021*j),.061,
          j%2 ? 0x725b3f : 0x594637,.066,6)
      }
    }
    if (k===bays) break
    const middle = (u+next)*.5
    if (damaged) {
      const midpoint = move(cap(middle),-tension)
      b.tube(cap(u),midpoint,.019,hand,.02,5)
      b.tube(midpoint,cap(next),.02,hand,.019,5)
    } else b.tube(cap(u),cap(next),.039,hand,.038,6)
    const low = move(cap(middle),-.424-tension)
    b.tube(move(cap(u),-.424),low,.012,iron,.012,4)
    b.tube(low,move(cap(next),-.424),.012,iron,.012,4)
  }
}

/** Sedges are anchored to the uphill timber seam. A prevailing westerly
 * bends each scattered clump toward the same side of the headland. */
function seam(b:Batch,s:Strip) {
  const { point:p,half:w }=s
  for (let k=0;k<4;k++) {
    const t=.23+b.rng()*.54, off=w+.027+b.rng()*.114
    const [x,y,z]=p(t,off)
    if(terrainHeight(x,z)<y-.784) continue
    for (let i=0;i<11;i++) {
      const u=x+(b.rng()-.5)*.66, v=z+(b.rng()-.5)*.37
      // Root each blade on the actual triangle, even across a rock lip.
      const h=Math.min(y-.041,terrainHeight(u,v),terrainHeight(u+.077,v+.027))
      const tip=.132+.427*b.rng(), lean=.052+tip*b.rng()*.544
      const toe:XYZ=[u,h-.211,v], point:XYZ=[u+lean,h+tip,v+(b.rng()-.5)*.307]
      const knee=along(toe,point,.763)
      knee[0]-=.051
      const color=b.rng()<.27?0xa49368:0x706039
      if(h<y-.784)continue
      b.face([toe,[u+.077,h-.211,v+.027],point,knee],
        [0x393125,0x383122,color,0x796a3f])
    }
  }
}

function viaduct(b: Batch, strips: Strip[], shortApproach = false) {
  const fork=footpaths.c12.length+footpaths.c19.length-2
  for (const [i,s] of strips.entries()) {
    const last = i === strips.length-1
    decking(b,s,!shortApproach&&(i===fork-1||i===fork),shortApproach?i===0:last)
    for (const side of [-1,1]) stringers(b,s,side)
    if(!shortApproach || i>0) bent(b,s,0,i%3===2)
    if (s.run>4.32) bent(b,s,.52,false)
    if (last) bent(b,s,1,false)
    // 往灯塔的坡道斜穿桥端。末柱连同扶手往前一段收，让出右手边的通道。
    if (!shortApproach || i>0) rail(b,s,i,last,last&&!shortApproach?.384:0)
    if (!shortApproach && (i===3 || i===9 || i===14 || i===17)) seam(b,s)
  }
}

// 保留相邻段的切线，石坪与桥面才能共用同一条斜接边。
const width=2.22
export function cliffEdge() {
  const [,west,east]=course([...footpaths.c19.slice(-3),...footpaths.c13.slice(1,3)],width)
  return [west.point(0,west.half),west.point(1,west.half),east.point(1,east.half)]
}

// 灯塔下的两个桥段同时接入看守屋、灯塔和 R084 石阶。
export function towerEdge(side:number) {
  const [,a,b]=course([...footpaths.c20.slice(-3),...footpaths.c15.slice(1,3)],width)
  const w=a.half*side
  return [a.point(0,w),a.point(1,w),b.point(1,w)]
}

export function towerSlope() {
  const top:XYZ=[44.94,towerEdge(1)[1][1],21.09]
  return course([top,[45.47,terrainHeight(45.47,23.9)+.074,23.9]],1.68)[0]
}

export function highwalk(b: Batch) {
  const line = [...footpaths.c12]
  for (const id of ['c19','c13','c20']) line.push(...footpaths[id].slice(1))
  // Use the same mitre and bearing for both decks at the hospital turn.
  // The separate railing runs leave the lighthouse branch accessible.
  const joint=line.length-1
  const approach=footpaths.c11.at(-2)!
  const strips=course([approach,...line,...footpaths.c15.slice(1,-1)],width).slice(1)
  viaduct(b,strips.slice(0,joint))
  viaduct(b,strips.slice(joint),true)

}
