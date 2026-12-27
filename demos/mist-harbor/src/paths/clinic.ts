import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { terrainHeight } from '../terrain.ts'
import { footpaths } from '../walk.ts'
import { along, move, slab } from './course.ts'

const y = 3.6
const shale = 0x514b43, stone = 0x817261, iron = 0x424444, wet = 0x453930

function seaWall(b: Batch, a: XYZ, c: XYZ, depth: number, sharedStart=false) {
  const n = Math.ceil(Math.hypot(a[0]-c[0],a[2]-c[2])/1.02)
  for (let i=0; i<n; i++) {
    const p = along(a,c,i/n), q = along(a,c,(i+.99)/n)
    const color = shade(0x645d53,.94 + b.rng()*.15)
    b.beam(move(p,depth*.5),move(q,depth*.5),depth,color)
    b.beam(move(p,depth),move(q,depth),.148,stone)
  }
  const count = Math.max(1,Math.round(n/2.3))
  for (let j=0; j<=count; j++) {
    const post=along(a,c,j/count)
    if(j || !sharedStart) b.tube(post,move(post,.96),.04,iron,.03,5)
    if (j===count) continue
    const next=along(a,c,(j+1)/count)
    b.tube(move(post,.934),move(next,.934),.032,0x4b4640,.032,6)
    b.tube(move(post,.612),move(next,.612),.016,iron,.016,5)
  }
}

/** 院角与山坡之间按实测标高砌护脚。压顶收进铺面之下，
 * 栈道末阶从护脚上越过，不在通行面增加横向门槛。 */
function foundation(b:Batch, a:XYZ, c:XYZ) {
  const n=Math.ceil(Math.hypot(c[0]-a[0],c[2]-a[2])/1.15)
  for(let j=0;j<n;j++){
    const p=along(a,c,j/n),q=along(a,c,(j+1)/n)
    let low=y
    for(let k=0;k<=4;k++){
      const [x,,z]=along(p,q,k/4)
      low=Math.min(low,terrainHeight(x,z))
    }
    const height=Math.max(.52,y-low+.26)
    const dx=Math.abs(q[0]-p[0]),dz=Math.abs(q[2]-p[2])
    b.box((p[0]+q[0])/2,y-.094-height/2,(p[2]+q[2])/2,
      dx||.27,height,dz||.27,shade(0x625a50,.92+.12*b.rng()))
  }
}

function rampHead(b:Batch) {
  const [x,h,z]=footpaths.c17[2]
  // 两边各留出引桥转轴的位置，栏杆折回到桥口，避免直通挡墙外沿。
  for(const sign of [-1,1]){
    const corner:XYZ=[68.62,h,sign<0?23.3:27.01]
    const post:XYZ=[sign<0?x+.74:x-.032,h,corner[2]]
    seaWall(b,corner,post,.214,true)
    b.box(x-.078,h-.102,z+sign*1.58,.261,.242,.32,shale)
    b.tube([x,h-.054,z+sign*1.31],[x,h-.054,z+sign*1.72],.067,iron,.067,8)
  }
  b.box(x-.076,h-.015,z,.168,.047,2.852,0x625c50)
  // 北侧沿灯塔来路做扇形转角，外端收低接木坡，中间行走线不加高。
  const wing:XYZ[]=[[x,h,z-1.75],[x,h,z-.26],[x+.414,h-.092,z-1.051],[x+.414,h-.025,z-1.75]]
  slab(b,wing,[stone,stone,0x635c51,0x776c5b],iron,.117,true)
  b.beam([x-.04,h-.275,z-1.542],[x+.343,h-.115,z-1.542],.113,iron)
}

/** Salt darkens the heels of the legs, while the upper seat catches the
 * morning light. Keep the outline open enough to see the water beyond. */
function seat(b: Batch, x: number, z: number, yaw: number) {
  b.at(x,y,z,yaw,()=>{
    for (const side of [-1,1]) {
      const j=side*.798
      b.beam([j,.03,.221],[j,.407,.165],.058,iron)
      b.beam([j,.03,-.261],[j,.409,-.213],.064,iron)
      b.beam([j,.386,-.283],[j,.392,.243],.057,iron)
      b.beam([j,.345,-.191],[j,.93,-.306],.05,iron)
      for (const d of [-.24,.21]) b.box(j,.016,d,.093,.033,.128,wet)
    }
    b.box(0,.328,0,1.669,.076,.106,0x4d3a31)
    for (let i=0;i<4;i++) b.box(0,.436,-.167+.126*i,2.047,.048,.115,0x785b45)
    for (let i=0;i<2;i++) b.box(0,.691+i*.146,-.24-i*.032,2.03,.124,.048,0x6f523f,-.177)
    b.face([[-.882,.004,-.294],[-.833,.004,.232],[1.204,.004,.401],[.921,.004,-.116]],
      [0x4b433b,0x584e45,0x7d705f,0x62594f])
  })
}

function bed(b: Batch,x: number,z: number,w: number,d: number) {
  b.box(x,y+.172,z,w,.345,d,0x64594b)
  b.box(x,y+.34,z,w+.074,.1,d+.079,0x978772)
  b.box(x,y+.382,z,w-.216,.043,d-.207,0x443c30)
  for (let i=0;i<32;i++) {
    const a=x+(b.rng()-.5)*(w-.258), c=z+(b.rng()-.5)*(d-.253)
    const h=.22 + b.rng()*.41, tone=i%3===1 ? 0x68613d : 0x515441
    for (let j=0;j<4;j++) {
      const width=.033+b.rng()*.06
      const dx=(b.rng()-.68)*.342, dz=(b.rng()-.5)*.418
      b.face([[a-width,y+.392,c],[a+width,y+.392,c+.064],[a+dx,y+.39+h*(.64+b.rng()*.53),c+dz]],
        [0x302f25,0x343024,tone])
    }
    if (i%5===2) {
      b.tube([a,y+.39,c],[a+.06,y+.91,c],.011,tone,.009,4)
      b.tube([a+.06,y+.893,c],[a+.082,y+.96,c+.027],.046,0xbc9863,.089,5)
    }
  }
}

function inlet(b:Batch,x:number,z:number) {
  b.box(x,y+.006,z,.41,.009,1.063,0x302e2c)
  for (let i=0;i<8;i++) b.box(x,y+.012,z-.484+i*.139,.433,.022,.079,iron)
  b.box(x-.218,y+.012,z,.042,.023,1.107,0x55443a)
  b.box(x+.218,y+.012,z,.042,.023,1.107,0x675043)
}

// Irregular courses of pale paving. Mortar and pooled water stay a subdued
// blue-grey in shade, without drawing a high-contrast grid across the court.
function yard(b:Batch,x1:number,z1:number,x2:number,z2:number) {
  slab(b,[[x1,y-.016,z1],[x1,y-.016,z2],[x2,y-.016,z2],[x2,y-.016,z1]],
    0x6a6053,shale,.459)
  const rows=Math.ceil((z2-z1)/1.11)
  for (let j=0;j<rows;j++) {
    const z=z1+(z2-z1)*j/rows+.004, d=(z2-z1)/rows-.009
    let start=x1
    while (start<x2-.01) {
      let end=start+1.04+b.rng()*.95
      if (end>x2-.454) end=x2
      const x=start+.006, r=end-.006
      const c=shade(0x8e806d,.934+b.rng()*.107)
      const selvage=shade(c,.90)
      const top: XYZ[]=[[x,y,z],[x,y,z+d],[r,y,z+d],[r,y,z]]
      b.face(top,[c,selvage,selvage,c])
      if (b.rng()<.227) {
        const h=y+.005
        b.face([[x,h,z+.033],[x,h,z+d*.68],[x+(r-x)*.416,h,z+d*.66],
          [x+(r-x)*.93,h,z+d*.19],[r-.032,h,z+.033]],shade(c,.91))
      }
      start=end
    }
  }
}

export function clinic(b: Batch) {
  // Open the eastern side exactly where the timber apron meets the stone.
  yard(b,54.2,21.1,66.8,32.4)
  yard(b,66.8,21.1,68.8,23.4)
  yard(b,66.8,26.9,68.8,32.4)
  seaWall(b,[68.62,y,21.31],[68.62,y,23.3],.234)
  seaWall(b,[68.62,y,27.01],[68.62,y,32.2],.29)
  const turn:XYZ=[54.39,y,21.34]
  seaWall(b,[54.39,y,23.42],turn,.206)
  seaWall(b,turn,[60.75,y,21.34],.206,true)
  seat(b,58.94,22.42,.13)
  seat(b,58.04,29.3,Math.PI+.052)
  bed(b,56.42,30.76,3.87,.957)
  bed(b,59.68,30.76,2.19,.957)
  bed(b,67.39,28.98,1.04,2.53)
  inlet(b,65.66,22.725)
  inlet(b,60.40,28.75)
  // A narrow dark wash below the overhang, with broken warm thresholds.
  b.face([[54.77,y+.007,32.39],[55.31,y+.007,31.72],[64.83,y+.007,31.44],[68.73,y+.007,32.39]],
    [0x5f5245,0x796b59,0x837665,0x645647])
  b.box(63.5,y-.033,32.211,2.775,.098,.362,0x8d806d)
  foundation(b,[54.3,y,21.2],[54.3,y,32.35])
  foundation(b,[54.3,y,21.2],[60.75,y,21.2])
  rampHead(b)
}
