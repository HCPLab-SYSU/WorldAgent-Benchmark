import { coast, innerLevel, mounts, plans, type XYZ, type XZ } from '../atlas.ts'
import { Batch } from '../paint.ts'
import { rim } from '../terrain/channel.ts'
import { landHeight } from '../terrain/height.ts'
import { access, embankment, parapet } from './stone.ts'

const rust = 0x633c2d, iron = 0x3e3e42
const calcite = 0xe4ddc3, chain = 0x524841, brass = 0x926f45
const lead = 0x59615d, seal = 0x28292c

/** Differently sized scuppers, with bars set back behind the flanges. */
function scupper(b: Batch, x: number, y: number, r: number) {
  const a: XYZ = [x,y,.33]
  b.tube([x,y,.011],a,r,iron,r,12)
  b.tube([x,y,.287],[x,y,.398],r+.082,rust,r+.081,12)
  b.tube([x,y,.396],[x,y,.406],r-.012,0x28262a,r-.012,12)
  for (let j=-2; j<=2; j++) {
    const u=r*j*.31
    const rise=Math.sqrt(r*r-u*u)
    b.box(x+u,y,.421,.028,2*rise,.042,lead)
  }
  for (let j=0; j<6; j++) {
    const dx=(b.rng()-.5)*r*1.6
    b.face([[x+dx-.064,y,.151],[x+dx+.01,y,.151],[x+dx+.035,y-r-b.rng(),.151]],0x443638)
  }
}

// 白线的上沿就是内港水位。下沿受冲蚀，随船下沉时露出。
function waterline(b:Batch,a:number,d:number,z:number) {
  const n=Math.ceil((d-a)/.71)
  let x=a, y=innerLevel-.11
  for(let i=1;i<=n;i++) {
    const u=a+(d-a)*i/n, h=innerLevel-.075-.062*b.rng()
    b.face([[x,y,z],[u,h,z],[u,innerLevel,z],[x,innerLevel,z]],
      [0x87826d,0xa39978,0xe3d9bc,0xc8bfa3])
    if(b.rng()<.55) {
      const w=(u-x)*.21
      b.face([[u-w*2,h-.014,z+.004],[u,h-.014,z+.004],[u-w*.45,h+.064,z+.004]],0x515046)
    }
    x=u
    y=h
  }
}

// 三把水尺共用海面零点。整米数字和分米刻度分栏，避免滑标遮住读数。
function staff(b: Batch) {
  b.box(0,1.741,-.004,.8,4.01,.276,0x26272b)
  b.box(0,1.726,.161,.66,3.886,.051,0x263c3e)
  for (const sign of [-1,1]) {
    b.box(.36*sign,1.74,.153,.063,4.02,.073,lead)
    for (const h of [.413,2.518,3.575]) {
      b.box(.36*sign,h,.192,.081,.185,.069,chain)
      b.tube([.36*sign,h,.224],[.36*sign,h,.246],.028,brass,.028,6)
    }
  }
  // 半米处分色。以面片绘制小刻度，整米刻线保留凸起的搪瓷边。
  for(let j=0;j<3;j++) {
    const y=j+.5
    b.face([[.018,y,.189],[.317,y,.189],[.317,y+.5,.189],[.018,y+.5,.189]],
      [0x653328,0x8b402c,0xa44b32,0x73342c])
  }
  for (let j=-1; j<36; j++) {
    const y=j/10
    if(j%10===0) {
      const h=y===innerLevel ? .084 : .042
      b.box(0,y-h*.5,.195,.646,h,.014,calcite)
      continue
    }
    const x=j%5===0 ? .015 : j%2 ? .186 : .112
    const h=j%5===0 ? .025 : .016
    b.face([[x,y-h,.195],[.317,y-h,.195],[.317,y+h,.195],[x,y+h,.195]],calcite)
  }
  const mark = (x: number,y: number,u: number,v: number) => {
    b.beam([x*1.33-.155,y,.196],[u*1.33-.155,v,.196],.043,calcite)
  }
  for (let j=0; j<=3; j++) {
    const y=j+.245
    if (j!==1) {
      mark(-.07,y+.137,.07,y+.137)
      mark(-.07,y-.137,.07,y-.137)
      mark(.07,y+.137,.07,y)
    }
    if (j===0 || j===3) mark(.07,y,.07,y-.137)
    if (j===2 || j===3) mark(-.07,y,.07,y)
    if (j===0 || j===2) mark(-.07,y,-.07,y-.137)
    if (j===0) mark(-.07,y,-.07,y+.137)
    if (j===1) {
      mark(-.05,y+.08,.012,y+.137)
      mark(.012,y+.137,.012,y-.137)
      mark(-.054,y-.137,.069,y-.137)
    }
  }
  b.tube([.596,-.204,.284],[.596,3.55,.284],.032,0xac956e)
  for (const y of [-.186,3.494]) b.box(.483,y,.237,.335,.066,.163,iron)
  b.box(.082,3.79,.113,1.384,.079,.538,iron,.078)
  b.box(.082,3.72,.369,1.384,.083,.037,0x745642)
  b.box(0,3.678,.193,.563,.038,.114,0xd5ae75,0,0,0,.52)
}

function shoe(b: Batch) {
  // 指针下缘与水面齐平，铜箍和导向套在放水的最后一刻仍能看清。
  b.tube([.596,-.128,.284],[.596,.128,.284],.103,0xb94222,.155,10)
  b.tube([.596,.122,.284],[.596,.172,.284],.159,0xe89a48,.148,10)
  b.tube([.596,.171,.284],[.596,.224,.284],.086,brass,.066)
  b.box(.455,.079,.301,.224,.156,.053,0xbe4921)
  b.face([[.119,0,.329],[.469,0,.329],[.469,.157,.329]],[0xffcd76,0xe8632a,0xff923c],.19)
  b.face([[.119,0,.329],[.469,.157,.329],[.469,.157,.274],[.119,0,.274]],0xefbe77)
}

export function gaugeFloat() {
  const b=new Batch()
  shoe(b)
  const mesh=b.mesh('Gauge · chamber float')
  mesh.position.set(mounts.gauge[0],0,mounts.gauge[2])
  return mesh
}

function abutment(b: Batch, x: number, y: number) {
  // Narrow shoulders interrupt the long raking faces at old expansion joints.
  b.box(x,y*.5-.161,.145,.739,y-.281,.379,0x484544)
  b.box(x,y-.343,.193,.918,.226,.526,0x71665b)
  b.face([[x-.18,1.129,.337],[x+.344,1.897,.338],[x+.348,y-.518,.339],[x-.243,y-.472,.34]],
    [0x3a3936,0x4c4943,0x6d655a,0x55514c])
  // 立木外侧倒角，铁箍退到撞击面之后。护木顶端沿用两道闸的珐琅牌配色。
  b.box(x,1.647,.386,.35,3.87,.147,0x44362f)
  const end=Math.abs(x)>17 ? 0x306366 : 0x91452d
  for(const h of [.581,2.008,3.53]) b.box(x,h,.404,.386,.119,.151,0x303032)
  const edge=(side:number,h:number):XYZ=>[x+side*.136,h,.521]
  for(const s of [-1,1]) {
    b.face([[x+s*.175,-.284,.456],edge(s,-.284),edge(s,3.58),[x+s*.175,3.58,.456]],
      [0x262b29,0x2f302c,0x85604d,0x503b34])
  }
  const strip=(a:number,d:number,c:number[])=>b.face([edge(-1,a),edge(1,a),edge(1,d),edge(-1,d)],c)
  strip(-.284,1.07,[0x212729,0x242823,0x45372e,0x433f34])
  strip(1.07,2.78,[0x4d4236,0x45352d,0x7b5847,0x69523f])
  strip(2.78,3.19,[end])
  strip(3.19,3.36,[0xcfc19e,0xe5d6ac,0xc5b592,0xdbcca7])
  strip(3.36,3.58,[end])
  b.box(x,3.592,.425,.379,.056,.227,chain)
}

/** Narrow intake pipes continue the two terminal stubs on the GLB hall. */
function intake(b: Batch, x: number, throat: number, lip: number) {
  const front = plans.pumpHall[2]+plans.pumpHall[4]/2
  const y=3.56
  const path: XYZ[] = [[x,y,front-.042]]
  if (throat!==x) {
    // Keep the headrace intake inside the harbour cut. The approach beyond
    // the west end of the works must remain navigable through the open bridge.
    const z=Math.min(front+1.64,lip-1.09)
    path.push([x,y,z-.36],[x+.36,y,z],[throat-.36,y,z],[throat,y,z+.36])
    for(const f of [.19,.73]) {
      const mid=x+(throat-x)*f
      b.box(mid,3.204,z,.251,.299,.684,0x564942)
      b.tube([mid-.051,y,z],[mid+.051,y,z],.26,lead)
    }
  }
  path.push([throat,y,lip-.19],[throat,y-.045,lip+.16],[throat,y-.296,lip+.51],
    [throat,y-.68,lip+.619],[throat,.164,lip+.619],[throat,-.69,lip+.619])
  for (let i=1;i<path.length;i++) {
    const a=path[i-1], q=path[i]
    b.tube(a,q,.23,i===1?0x534843:iron,.23,10)
    // Raised rings are concentrated on the two elbows and the suction screen.
    const v = q.map((c,j)=>c-a[j])
    const mag = Math.hypot(...v)
    if (mag<.417) continue
    for (const t of [.142,.864]) {
      const at=(offset:number):XYZ=>a.map((c,j)=>c+v[j]*(t+offset/mag)) as XYZ
      b.tube(at(-.048),at(.048),.275,t>.5?0x744332:chain,.275,10)
    }
  }
  b.tube([throat,-.47,lip+.619],[throat,.426,lip+.619],.374,seal,.318,10)
  for(let i=0;i<9;i++) {
    const a=2*Math.PI*i/9
    const u=throat+.342*Math.sin(a),v=lip+.619+.342*Math.cos(a)
    b.tube([u,-.21,v],[u,.4,v],.015,lead)
  }
  b.box(throat,.48,lip+.619,.662,.106,.66,iron)
  for (const h of [1.05,2.29]) {
    b.box(throat,h,lip+.232,.22,.172,.49,chain)
    b.tube([throat,h-.056,lip+.619],[throat,h+.056,lip+.619],.265,lead)
  }
  for (const z of [front+.351,lip-.7]) b.box(z>front+1 ? throat : x,3.274,z,.56,.33,.42,0x56483e)
}

function pumpBank(b: Batch) {
  const west=mounts.west_pump[0]-1.35, east=mounts.east_pump[0]-1.35
  const intakes=[{feed:west,throat:-53.35},{feed:east,throat:east}]
  const startX=-54.64,endX=mounts.flood_gate[0]-6
  for (let i=0;i<coast.length;i++) {
    const p=coast[i], q=coast[(i+1)%coast.length]
    if (q[0]<=p[0] || p[1]>0 || q[1]>0 || p[1]<-10 || q[1]<-10) continue
    const a=Math.max(p[0],startX), d=Math.min(q[0],endX)
    if (d<=a) continue
    const z=(x:number)=>p[1]+(q[1]-p[1])*(x-p[0])/(q[0]-p[0])
    embankment(b,[a,z(a)],[d,z(d)],3.2)
    for(const {feed,throat} of intakes) {
      if (throat>=a && throat<d) intake(b,feed,throat,z(throat))
    }
  }
  b.at(-47,0,-6.3,-.009,()=>{
    access(b,1.48,3.2)
    scupper(b,2.91,1.34,.413)
    parapet(b,-3.91,1.05,3.2,-.533)
    parapet(b,1.887,4.15,3.2,-.533)
  })
  // The flood gate cuts across the incoming water. Keep the cut free of
  // artificial arches and of the sea-lock sill.
  for (const [x,dir] of [[-32,-1],[-20,1]]) {
    const near: XZ=[x,-7.8], far: XZ=[x,-18.5]
    const south: XZ=[x,-9], north: XZ=[x,-15]
    if (dir<0) {
      embankment(b,near,south,3.2)
      embankment(b,north,far,3.2)
    } else {
      embankment(b,south,near,3.2)
      embankment(b,far,north,3.2)
    }
    for (let j=0; j<6; ++j) {
      const top=3.2+(j+1)/6
      b.box(x+dir*1.69,top-.523,-16.758+j*.312,1.142,1.046,.307,0x756a5b)
    }
    b.beam([x+dir,4.14,-16.91],[x+dir,5.13,-15.082],.039,iron)
    for (const z of [-16.861,-15.081]) b.box(x+dir,z<-16?3.722:4.649,z,.049,.963,.049,iron)
  }
  const start=rim.findIndex(([x,z])=>x===-20&&z===-7.8)
  for (let i=start; i<start+3; ++i) {
    const p=rim[i], q=rim[i+1]
    embankment(b,p,q,landHeight(...p)+.08,landHeight(...q)+.08)
  }
}

export function works() {
  const b=new Batch(871)
  pumpBank(b)
  return b.mesh('Intakes · saltworks and headrace')
}

export function lockWalls() {
  const b=new Batch(123)
  // Each casting includes three metres of return wall on either side.
  // Keep the coping and access rails clear of the counterweight wells.
  embankment(b,[3,-7.8],[31,-7.8],4.2)
  embankment(b,[31,7.8],[3,7.8],4.2)
  embankment(b,[-3,7.8],[-5.8,8.8],4.2)
  // The paired outer stones die into the headlands, beyond the moving gate.
  embankment(b,[37,-7.8],[42,-8.9],4.2,landHeight(42,-8.9)+.068)
  embankment(b,[41.3,10.1],[37,7.8],landHeight(41.3,10.1)+.068,4.2)
  b.at(0,0,-7.8,0,()=>{
    scupper(b,14.24,1.11,.76)
    scupper(b,16.31,1.11,.76)
    access(b,6.76,4.2)
    for (const x of [3.78,13,17.59,26.89]) abutment(b,x,4.2)
    for(const [a,d] of [[4.15,6.41],[7.11,12.63],[17.96,26.52],[27.26,30.36]]) waterline(b,a,d,.136)
    parapet(b,3.19,6.28,4.2,-.634)
    parapet(b,7.22,17.81,4.2,-.634)
    parapet(b,22.36,30.60,4.2,-.634)
  })
  b.at(0,0,7.8,Math.PI,()=>{
    for (const x of [-29.14,-22,-9.6,-3.78]) abutment(b,x,4.2)
    access(b,-20.1,4.2)
    scupper(b,-6.06,.89,.482)
    for(const [a,d] of [[-28.77,-22.37],[-21.63,-20.45],[-19.75,-9.97],[-9.23,-6.76]]) waterline(b,a,d,.136)
    parapet(b,-30.31,-20.57,4.2,-.546)
    parapet(b,-19.68,-3.19,4.2,-.546)
  })
  b.at(mounts.gauge[0],0,mounts.gauge[2],0,()=>staff(b))
  b.at(-8.65,0,-6.40,Math.atan2(.7,7.1),()=>{
    staff(b)
    waterline(b,-1.28,1.83,-.012)
    b.at(0,innerLevel,0,0,()=>shoe(b))
  })
  b.at(38.64,0,-7.977,.216,()=>{
    staff(b)
    waterline(b,-1.28,1.83,-.042)
    shoe(b)
  })
  return b.mesh('Stone cut · head and sea gauges')
}

/** At the floating stage, return the outside wall into the ramp cut so
 * pedestrians can see the end of the retaining wall from beneath it. */
export function clinicFooting(b: Batch) {
  const start=rim.findIndex(([x])=>x===69.92)
  const end=rim.findIndex(([x,z])=>x===68 && z===19.1)
  if (start<0 || end<=start) return
  for (let i=start; i<end; i++) {
    const p=rim[i],q=rim[i+1]
    const below=p[0]===66.8 && q[0]===66.8
    const h=below?3.19:3.565
    embankment(b,p,q,h)
  }
}
