import type { Scene } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { ground, terrainHeight } from '../terrain.ts'

type Soil = (u:number,v:number)=>number

// 叶片在中脊两侧折起，较老的外叶向下弯。花梗与花冠共用端点。
function tuft(b:Batch,x:number,y:number,z:number,size:number,bloom=0) {
  b.at(x,y-.018,z,b.rng()*6.28,()=>{
    const green=b.rng()<.46?0x788d49:0x538061
    const root:XYZ=[0,0,0]
    for(let j=0;j<11;j++) {
      const a=j*2.4,c=Math.cos(a)*size,s=Math.sin(a)*size
      const spread=.42+j*.045, h=.92-.048*j+b.rng()*.38
      const at=(r:number,t:number,w=0):XYZ=>[c*r-s*w,t*size,s*r+c*w]
      const mid=at(spread*.49,h*.77), tip=at(spread,h*(j>5?.63:1))
      const color=shade(green,.87+b.rng()*.22)
      for(const side of [-1,1]){
        const edge=at(spread*.47,h*.62,side*.16)
        b.face([root,edge,mid],[0x2a4836,color,color])
        b.face([mid,edge,tip],[color,color,shade(color,1.31)])
      }
    }
    if(!bloom)return
    for(let k=0;k<3;k++) {
      const t=k*2.3,u=.4*Math.cos(t)*size,v=.4*Math.sin(t)*size
      const top:XYZ=[u,(1.32+.52*b.rng())*size,v]
      b.beam(root,top,.011,0x63773d)
      b.at(...top,t,()=>{
        const r=.18*size
        for(let i=0;i<5;i++){
          const a=i*1.257,c=Math.cos(a)*r,s=Math.sin(a)*r
          b.face([root,[c*.58-s*.55,.43*r,s*.58+c*.55],[c,.88*r,s],
            [c*.58+s*.55,.43*r,s*.58-c*.55]],[0xc88836,bloom,shade(bloom,1.23),bloom])
        }
      })
    }
  })
}

// 只挡住陡降的那几段。种植土与墙身相接，最下一层石块埋进坡面。
// 短边转角压住长边，层与层之间错缝，石头上缘留一道窄斜面。
function bed(b:Batch,soil:Soil,left:number,right:number,depth:number,top:number,flower:number) {
  let base=top-.22
  for(let x=left;x<right+.1;x+=.1)for(const z of [.06,depth*.5,depth])
    base=Math.min(base,soil(x,z)-.12)
  const y=top-.057
  b.box((left+right)/2,(base+y)/2,depth/2-.036,right-left-.114,y-base,depth-.123,0x554437)
  const courses=Math.max(1,Math.round((top-base)/.205))
  const step=(top-base)/courses
  for(let row=0;row<courses;row++) {
    const h=top-step*row
    function stones(length:number) {
      let a=0
      while(a<length){
        const span=!a&&row%2?.265:.41+b.rng()*.334
        const end=length-a<span+.25?length:a+span
        const l=a+.009,r=end-.009,z=.018+b.rng()*.026
        const tone=shade([0x90836e,0x7b7969,0x918271,0x797468][Math.floor(b.rng()*4)],1-.074*row)
        const low=h-step-.001,cap=h-.026-b.rng()*.016
        const p:XYZ=[l,cap,z],q:XYZ=[r,cap,z],m:XYZ=[l+.014,h,z-.024],n:XYZ=[r-.013,h,z-.024]
        b.face([[l,low,z],[r,low,z],q,p],[shade(tone,.68),shade(tone,.73),tone,tone])
        b.face([p,q,n,m],shade(tone,1.14))
        b.face([m,n,[r-.013,h,-.151],[l+.014,h,-.151]],tone)
        if(!row)b.face([[l+.014,h,-.151],[r-.013,h,-.151],[r-.013,y,-.151],[l+.014,y,-.151]],shade(tone,.69))
        for(const [x,lip,edge] of [[l,p,m],[r,q,n]] as const)
          b.face([[x,low,-.151],[x,low,z],lip,edge,[x,h,-.151]],shade(tone,.77))
        a=end
      }
    }
    b.at(left+.15,0,depth,0,()=>stones(right-left-.3))
    b.at(left,0,.04,-Math.PI/2,()=>stones(depth-.018))
    b.at(right,0,depth+.022,Math.PI/2,()=>stones(depth-.018))
  }
  for(let x=left+.34;x<right-.29;x+=.22+b.rng()*.24) {
    const size=(.14+b.rng()*.16)*Math.min(1,depth*1.18)
    tuft(b,x,y,depth*(.37+.22*b.rng()),size,b.rng()<.36?flower:0)
  }
}

// 陶盆和柴架都放在水平石板上，板底按四角实测高程埋入地面。
function slab(b:Batch,soil:Soil,x:number,z:number,w:number,d:number) {
  const corners=[-w/2,w/2].flatMap(u=>[-d/2,d/2].map(v=>soil(x+u,z+v)))
  const top=Math.max(...corners)+.04, base=Math.min(...corners)-.106
  b.box(x,(base+top)/2,z,w,top-base,d,0x847866)
  return top
}

function pot(b:Batch,soil:Soil,x:number,z:number,r:number,color:number) {
  const y=slab(b,soil,x,z,r*1.95,r*1.95)
  b.at(x,y,z,0,()=>{
    const h=1.65*r
    b.tube([0,0,0],[0,h,0],r*.65,0xa05a3c,r,10)
    b.tube([0,h*.82,0],[0,h*.98,0],r*1.07,0xca8051,r*1.07,10)
    b.tube([0,h,0],[0,h+.012,0],r*.88,0x50392a,r*.88,10)
    tuft(b,0,h+.012,0,r*1.33,color)
  })
}

function woodpile(b:Batch,soil:Soil) {
  const y=slab(b,soil,2.66,.73,1.94,.8)
  b.at(2.66,y,.73,0,()=>{
    for(const side of [-1,1]){
      b.box(0,.047,side*.207,1.8,.094,.106,0x65503e)
      b.box(side*.875,.389,0,.078,.778,.61,0x584439)
    }
    for(let j=0;j<4;j++)for(let k=0;k<10-j%2;k++){
      const x=(k-4.5+.5*(j%2))*.166,h=.176+j*.142,z=.26+b.rng()*.087
      b.tube([x,h,-.28],[x,h,z],.083,shade(0x624131,.78+b.rng()*.39),.083,7)
      b.tube([x,h,z],[x,h,z+.006],.071,shade(0xc38d55,.78+b.rng()*.3),.071,7)
    }
    for(let j=-1;j<=1;j++) b.box(0,.805,j*.258,1.98,.054,.254,0x7c5d41)
  })
}

export function westVillage(scene:Scene) {
  const rows=new Map<number,Batch>()
  // 横向以正立面中心为原点，进深从外墙算起。开口与村路折点处保持空白。
  for(const i of [245,263,246,264,247,265,248,249]){
    const p=site.buildings[i],key=Math.floor(-p.x/64)
    if(!rows.has(key))rows.set(key,new Batch(6931+key))
    const b=rows.get(key)!
    const yaw=-p.yaw+(p.front<0?Math.PI:0),s=Math.sin(yaw),c=Math.cos(yaw)
    const d=(p.depth-.268)/2,x=p.x+d*s,z=p.z+d*c,y=ground(p.x,p.z)+.086
    const soil:Soil=(u,v)=>terrainHeight(x+u*c+v*s,z-u*s+v*c)-y
    b.at(x,y,z,yaw,()=>{
      if(i===246)bed(b,soil,-1.35,4.22,.88,.01,0xe09999)
      if(i===247)bed(b,soil,-.64,1.42,.96,-.015,0xe2ad42)
      if(i===248)bed(b,soil,-2.35,3.81,1.14,.005,0xa999cf)
      if(i===265)bed(b,soil,-2.87,1.35,.59,.015,0xe4d6a2)
      if(i===264){
        woodpile(b,soil)
        pot(b,soil,-1.61,1.59,.245,0xe79b66)
        pot(b,soil,-.96,1.73,.172,0xefcc76)
      }
      if(i===245)pot(b,soil,-2.8,.83,.213,0xd47860)
      const clumps:Record<number,number[][]>={
        245:[[-1.1,1.23],[1.33,1.57]],247:[[-2.73,.81]],248:[[4.43,.9]],
        249:[[-3.2,1.45],[-1.1,.97],[1.42,1.31]],263:[[-3.31,1.72],[-.35,1.12]],
        264:[[-2.03,.94],[.32,1.12],[4.22,.83]],
      }
      for(const [cx,cz] of clumps[i]??[])for(let j=0;j<7;j++) {
        const u=cx+Math.cos(2.4*j)*j*.095,v=cz+Math.sin(2.4*j)*.208
        tuft(b,u,soil(u,v),v,.125+.22*b.rng(),j===2?0xd9ba64:0)
      }
    })
  }
  for(const [key,b] of rows)scene.add(b.mesh('Saltport · street life west '+key))
}
