import { cells, plans, type XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { footpaths } from '../walk.ts'
import { ground } from '../terrain/height.ts'
import { clinicFooting } from './works.ts'

// Local coordinates start at the gangway, X along the landing face, Z inland.
const { PI, cos, sin } = Math
export const stages = {
  wharf: { x:cells.wharf[0], z:12, yaw:0, left:-53.8-cells.wharf[0], right:-36.7-cells.wharf[0],
    depth:plans.shelter[2]-plans.shelter[4]/2-12 },
  hospital_dock: { x:74, z:cells.hospital_dock[2], yaw:-PI/2, left:19.5-cells.hospital_dock[2],
    right:34.6-cells.hospital_dock[2], depth:4 },
}
export type Stage = keyof typeof stages
export const cleats = [-4.35,7.33]
const pine = [0x655445,0x705d4c,0x77604d,0x736455,0x65564a]
const blue = 0x354546, seam = 0x463832, oak = 0x594436
const rope = 0x988163, iron = 0x474344, tar = 0x393131, bleach = 0xb29a73

function scar(b: Batch,x: number,z: number,d:number,y:number,c:number) {
  const w=.012+.041*b.rng()
  b.face([[x-w,y,z],[x+.43*w,y,z-.058],[x+w*.41,y,z+d*.63],[x-w*.33,y,z+d]],c)
}

/** Kiln-dried dock planks. Knots, scarf joints and saw cuts break up the
 * individual faces while the shadows beneath and between them read as one. */
function plankFloor(b: Batch, id: Stage) {
  const {left,right,depth} = stages[id]
  const width=right-left
  b.box((left+right)*.5,-.108,depth*.5,width-.048,.204,depth-.024,seam)
  let a=left
  const n=Math.round(width/.245)
  for (let i=0;i<n;i++) {
    const d=left+width*(i===n-1 ? 1 : (i+.84+.34*b.rng())/n)
    const cuts = b.rng()<.78 ? [0,depth] : [0,depth*(.27+b.rng()*.48),depth]
    for (let j=1;j<cuts.length;j++) {
      const base=pine[Math.floor(b.rng()*pine.length)]
      const c=shade(base,id==='wharf' ? 1 : 1.08)
      const z0=cuts[j-1], z1=cuts[j]-.006
      b.face([[a,0,z0],[a,0,z1],[d-.007,0,z1],[d-.007,0,z0]],
        [shade(c,.84),shade(c,.87),c,shade(c,1.09)])
      const u=(a+d)*.5
      if (b.rng()<.67) {
        const z=z0+.15*(z1-z0)+b.rng()*(z1-z0)*.45
        scar(b,u+.032,z,(z1-z0)*(.05+.24*b.rng()),.003,shade(c,b.rng()<.35 ? .74 : 1.126))
        if (b.rng()<.33) scar(b,u-.044,z,.28,.003,shade(c,1.18))
      }
    }
    b.face([[a,-.17,0],[a,0,0],[d-.007,0,0],[d-.007,-.17,0]],oak)
    a=d
  }
  for (const z of [.186,depth-.26]) {
    b.box((left+right)/2,-.291,z,width,.274,.371,tar)
    b.box((left+right)/2,-.176,z-.134,width,.089,.184,oak)
  }
  // 跳板两侧的包铁沿用闸牌的配色，断开的浅色边线标出登船口。
  const enamel=id==='wharf' ? 0x93462e : 0x2e6063
  for (const s of [-1,1]) {
    b.box(s*.777,-.119,.236,.242,.246,.525,iron)
    b.face([[s*.68,.008,0],[s*.68,.008,.473],[s*.875,.008,.474],[s*.875,.008,0]],enamel)
    b.box(s*.777,-.118,-.032,.208,.202,.021,0xd1c39e)
    for(let j=0;j<3;j++) {
      const x=s*(1.041+.477*j)
      b.face([[x,.006,.063],[x,.006,.167],[x+s*.386,.006,.161],[x+s*.397,.006,.066]],
        [0xb7a486,0xbeb194,0x83725d,0xc4b390])
    }
  }
}

function pile(b: Batch,x:number,z:number,top:number) {
  const r=.143+.052*b.rng()
  const x1=x+.042*(b.rng()-.5)
  // The fixed inland quay sits above the outer pontoon. Drive each pile
  // into the bed below it while keeping the same freeboard above water.
  const bed=ground(stages.wharf.x+x1,stages.wharf.z+z)-cells.wharf[1]
  b.tube([x1,Math.min(-2.94,bed-.38),z],[x,-.85,z],r+.041,0x292b29,r+.015,7)
  b.tube([x,-.85,z],[x,top,z],r+.019,oak,r,7)
  b.tube([x,top-.059,z],[x,top+.006,z],r+.01,0x685443,r+.01,7)
  b.tube([x,top-.163,z],[x,top-.119,z],r+.019,iron,r+.019,7)
  b.box(x+r*.27,top+.009,z,.028,.008,r*1.21,tar,0,.651)
  if (top>.4) {
    // Bright marks are confined to a few slit edges.
    b.face([[x-.023,.21,z-r-.013],[x+.025,.18,z-r-.013],[x+.002,top-.05,z-r-.013]],
      [0x655044,0x866955,0x705b4d])
  }
}

/** Old rubber fender with an asymmetric tread profile and a tied suspension. */
function tyre(b: Batch,x:number,r:number,slant:number) {
  b.at(x,-.66+.072*b.rng(),-.182,slant,()=>{
    const N=15
    const point=(i:number,k:number,depth:number):XYZ=>[r*k*cos(i*2*PI/N),r*k*sin(i*2*PI/N),depth]
    const profile=[[.583,.093],[.53,-.063],[.777,-.138],[.93,-.104],[1,-.066],[1,.054],[.91,.098]]
    for (let i=0;i<N;i++) {
      for (let j=0;j<profile.length;j++) {
        const [u,d]=profile[j], [v,f]=profile[(j+1)%profile.length]
        const c=j===2?0x373535:j===1?0x2b2929:j===0?0x1c1b22:0x252429
        b.face([point(i,u,d),point(i+1,u,d),point(i+1,v,f),point(i,v,f)],shade(c,.98+.07*b.rng()))
      }
    }
    for (const s of [-1,1]) {
      const x=s*.147
      b.tube([x,.427,.183],[x,.246,-.144],.014,rope,.014,5)
      b.tube([x,.246,-.144],[x,.095,-.09],.014,seam,.014,5)
      b.tube([x,.095,-.09],[x,.14,.09],.014,rope,.014,5)
    }
  })
}

function mooringPost(b:Batch,x:number) {
  b.box(x,.042,.39,.456,.084,.412,0x302d32)
  b.tube([x,.052,.39],[x,.428,.39],.146,iron,.105,9)
  b.tube([x,.396,.39],[x,.446,.39],.121,0x59493a,.206,9)
  b.tube([x,.446,.39],[x,.494,.39],.206,0xa17243,.173,9)
  b.box(x,.494,.39,.136,.016,.028,seam,0,.35)
}

// 利用泊位尽头已有的立柱悬挂救生圈，避开系缆和转运通道。
function lifering(b:Batch,x:number,y:number,z:number) {
  b.at(x,y,z-.294,0,()=>{
    b.box(0,.264,.109,.341,.056,.283,iron)
    b.box(0,.276,-.028,.108,.106,.044,tar)
    const count=24
    const point=(i:number,j:number):XYZ=>{
      const theta=(i+.5)*2*PI/count, a=j*PI/3
      const radius=.338+.082*cos(a)
      return [radius*cos(theta),radius*sin(theta),.082*sin(a)]
    }
    for(let i=0;i<count;i++) {
      const c=i%6===2 ? 0xe7d4ab : 0xc3512c
      for(let j=0;j<6;j++)
        b.face([point(i,j),point(i+1,j),point(i+1,j+1),point(i,j+1)],c)
    }
  })
}

function coil(b:Batch,x:number,z:number) {
  for (let i=0;i<52;i++) {
    const at=(s:number):XYZ=>{
      const a=s*.437
      const r=.158+s*.0044
      return [x+r*cos(a), .026+.003*cos(3*a), z+1.21*r*sin(a)]
    }
    b.tube(at(i),at(i+1),.022,shade(rope,.84+.13*b.rng()),.021,5)
  }
  b.beam([x+.16,.036,z],[x+.612,.036,z-.17],.031,rope)
  b.beam([x+.608,.036,z-.17],[x+.634,.033,z-.382],.032,rope)
}

function fixed(b: Batch) {
  const {left,right,depth}=stages.wharf
  const supports=[left+.24,-5.58,-3.17,-.901,2.6,5.91,right-.327]
  for (let i=0; i<supports.length; i++) {
    const x=supports[i]
    pile(b,x,.129,[1.36,.221,.793,.017,.18,.79,1.66][i])
    b.box(x,-.476,depth*.493,.241,.297,depth-.142,tar)
    if (i===0) continue
    const before=supports[i-1]
    b.beam([before,-1.44,.272],[x,-.368,.272],.164,oak)
  }
  for (const x of [left+.24,-5.58,-3.17,2.6,5.91,right-.327]) pile(b,x,2.684,-.32)
  tyre(b,-6.63,.342,-.172)
  tyre(b,-1.97,.424,-.04)
  tyre(b,1.113,.36,.143)
  tyre(b,6.926,.437,.064)
  // A service hatch recessed in the weathered east end, past the working lane.
  b.box(6.633,.014,2.23,2.157,.031,1.34,iron)
  for (let j=0;j<7;j++) b.box(5.766+j*.29,.035,2.23,.27,.024,1.162,0x56463a)
  for (const x of [5.97,7.22]) b.box(x,.055,2.23,.047,.026,1.304,iron)
  // Spare derrick tackle and rough salt-bag skids stay clear of the walk west.
  coil(b,-5.72,1.44)
  for (const s of [-1,1]) b.box(-6.813,.093,2.41+s*.29,1.497,.182,.17,tar)
  for (let j=0;j<5;j++) b.box(-7.337+.267*j,.215,2.41,.241,.093,.985,oak)
  for (const s of [-1,1]) {
    b.box(-6.797+s*.32,.43,2.41,.576,.409,.852,0x83725b,.06,s*.109,-.041)
    b.box(-6.797+s*.32,.49,2.41,.09,.388,.886,0x5a4538,.06,s*.109,-.041)
  }
  b.box(-6.885,.787,2.469,.667,.358,.927,0x7b735e,.097,.22,.045)
  lifering(b,right-.327,1.075,.129)
}

function buoyant(b: Batch) {
  const {left,right,depth}=stages.hospital_dock
  const width=right-left
  for (let i=0; i<4; i++) {
    const x=left+(i+.5)*width/4
    b.box(x,-.924,2,width/4-.036,1.225,3.778,0x364344)
    b.box(x,-.719,.122,width/4-.048,.524,.265,0x3f4945)
    for (const s of [-1,1]) b.box(x+s*1.327,-.705,.012,.125,.905,.104,0x333338)
  }
  for (const x of [left+.331,right-.463]) {
    b.tube([x,-2.47,2.785],[x,1.405,2.785],.157,iron,.156,10)
    b.tube([x,1.398,2.785],[x,1.528,2.785],.192,0x696050,.073,10)
    b.box(x,.117,2.785,.53,.225,.567,tar)
    b.box(x,.235,2.785,.385,.026,.427,leadGray)
    b.tube([x,1.133,2.785],[x,1.222,2.785],.159,0x9e9176)
  }
  tyre(b,-4.684,.413,-.021)
  tyre(b,-1.363,.36,.153)
  tyre(b,3.266,.414,-.122)
  tyre(b,8.28,.329,.128)
  // Chain is set back from the transfer, with a clear path to the headland.
  for (const [a,d] of [[left+.331,-1.833],[1.836,right-.32]]) {
    const n=Math.ceil((d-a)/2.5)
    for (let j=0; j<=n; j++) {
      const x=a+(d-a)*j/n
      b.box(x,.516,depth-.244,.069,1.038,.079,blue)
      b.box(x,.982,depth-.244,.084,.093,.098,bleach)
      if (!j) continue
      const at=(f:number):XYZ=>[x-(d-a)*(1-f)/n,.916-.76*f*(1-f),depth-.244]
      for (let k=0;k<6;k++) b.tube(at(k/6),at((k+1)/6),.016,tar,.016,5)
    }
  }
  const sign = 5.232
  for(const s of [-1,1]) b.box(sign+s*.396,.433,depth-.229,.059,.866,.07,blue)
  b.box(sign,.532,depth-.285,1.105,.871,.076,leadGray)
  b.box(sign,.532,depth-.330,.991,.777,.025,0xb9a992)
  for (const [w,h] of [[.174,.573],[.548,.169]]) b.box(sign,.532,depth-.354,w,h,.028,0x86473a)
  coil(b,7.744,1.79)
  lifering(b,left+.331,.866,2.785)
}
const leadGray=0x545955

function incline(b: Batch) {
  // Rise and run are read from the exact knots used by both c17 and c55.
  const [,p,q]=footpaths.c17
  const rise=q[1]-p[1], run=p[0]-q[0], c=p[2], half=1.426
  const along=(t:number, side:number, dy=0):XYZ=>[p[0]-t*run,p[1]+t*rise+dy,c+side]
  const planks=24, gain=Math.atan2(rise,run)
  b.box((p[0]+q[0])/2,(p[1]+q[1])*.5-.115,c,Math.hypot(run,rise),.186,2*half,iron,0,0,-gain)
  for (let i=0;i<planks;i++) {
    const u=i/planks,v=(i+1)/planks
    const tint=pine[(i*i+3*i+7)%pine.length]
    b.face([along(u,-half),along(u,half),along(v,half),along(v,-half)],[shade(tint,.82),tint,shade(tint,1.06),tint])
    b.beam(along(u,-half,-.005),along(u,half,-.005),.014,i%4===0?0x83765b:seam)
  }
  for (const s of [-1,1]) {
    const d=s*half
    // 北侧扶手起柱退到灯塔小径的转角踏板以外。
    const end=s<0?.91:.975
    b.beam(along(0,d,-.14),along(1,d,-.14),.15,blue)
    for (let j=0;j<5;j++) {
      const u=.047+(end-.047)*j/4
      b.tube(along(u,d,-.16),along(u,d,1.064),.023,iron)
      b.tube(along(u,d,-.02),along(u,d,.21),.041,seam)
    }
    b.beam(along(.047,d,.503),along(end,d,.503),.026,iron)
    b.tube(along(.047,d,1.059),along(end,d,1.059),.033,0x69533e)
    b.beam(along(.45,d,-.1),along(.45,d,-2.74),.12,iron)
  }
}

export function pier(id: Stage) {
  const b=new Batch(id==='wharf'?307:918)
  const dock=stages[id]
  b.at(dock.x,cells[id][1],dock.z,dock.yaw,()=>{
    plankFloor(b,id)
    for (const x of cleats) mooringPost(b,x)
    if (id==='wharf') fixed(b)
    else buoyant(b)
  })
  if (id==='hospital_dock') {
    clinicFooting(b)
    incline(b)
  }
  return b.mesh(id==='wharf'?'Salt warehouse quay':'Hospital landing and linkspan')
}
