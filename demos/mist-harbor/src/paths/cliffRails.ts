import type { Scene } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import { course } from './course.ts'

// 段号从 1 起算，正侧为 (-dz, dx)。起讫里程分别从首段和末段的起点量起。
// 连续陡坎共用转角桩。岔道和已有扶手的第六段溪桥仍留出口。
type Reach = [first:number, side:1|-1, start:number, end:number, last?:number]
const ledges:[string,string,Reach[]][]=[
  ['R072','upland',[
    [2,1,7.4,10.5,3],[3,-1,2,10.2],[4,1,15.8,24.4],[4,-1,19,24.4],
  ]],
  ['R073','east ascent',[[1,-1,27.8,25.8,2],[1,1,26.4,14.2,2]]],
  ['R073','fork',[[5,1,3.7,21.2],[5,1,26.8,40.1]]],
  ['R074','spur',[[1,-1,3.6,9.3]]],
  ['R073','saddle',[[8,-1,10,48.3],[8,1,32.7,47.9]]],
  ['R073','west descent',[[10,-1,20.6,24.7,12]]],
]

const iron=0x414446
const hemp=0xb79a68

// 每段沿局部 x 轴铺设。相邻断面共用一圈顶点，垂弧转折处没有开缝或管帽。
function cable(b:Batch,a:XYZ,c:XYZ) {
  const sag=(c[0]-a[0])*(.041+.014*b.rng())
  const ring=(t:number):XYZ[]=>Array.from({length:5},(_,i)=>{
    const angle=i*Math.PI*.4
    return [a[0]+(c[0]-a[0])*t,a[1]+(c[1]-a[1])*t-4*t*(1-t)*sag+.027*Math.cos(angle),
      a[2]+.027*Math.sin(angle)]
  })
  let prev=ring(0)
  for(let j=1;j<=5;j++){
    const next=ring(j/5)
    for(let i=0;i<5;i++){
      const k=(i+1)%5
      b.face([prev[i],prev[k],next[k],next[i]],shade(hemp,[1.1,.92,.73,.87,1][i]))
    }
    prev=next
  }
}

function post(b:Batch,at:XYZ,base:number,tip:number,end:number){
  const [x,y,z]=at
  const radius=end?.113:.093
  // 石脚连同背坡一面都埋入岩层。柱身下半部被水汽浸暗，顶端斜削露出木芯。
  b.tube([x,base,z],[x,tip,z],.173,0x736857,.149,7)
  const wood=shade(0x886246,.88+.23*b.rng())
  const phase=b.rng()*.72
  const ring=(h:number,r:number,cut=0):XYZ[]=>Array.from({length:7},(_,i)=>{
    const angle=phase-2*Math.PI*i/7
    return [x+r*Math.cos(angle),h+cut*Math.cos(angle),z+r*Math.sin(angle)]
  })
  const low=ring(tip-.052,radius), high=ring(y+.116,radius*.88,.018)
  const cap=ring(y+.137,radius*.72,.018)
  for(let j=0;j<7;j++){
    const k=(j+1)%7
    const tone=shade(wood,.86+.24*b.rng())
    b.face([low[j],low[k],high[k],high[j]],[0x4c4037,0x534538,tone,shade(tone,1.14)])
    b.face([high[j],high[k],cap[k],cap[j]],shade(wood,1.21))
  }
  b.face(cap,0xb68b59)
  b.tube([x,y-.054,z],[x,y+.046,z],radius*.99,iron,radius*.98,8)
  if(end){
    // 绳头穿过铁箍，在末桩外收成短结，尾股自然下垂。
    const tail:XYZ=[x+end*.176,y-.022,z]
    b.tube(at,tail,.028,hemp,.028,6)
    b.tube(tail,[x+end*.188,y-.18,z],.028,hemp,.022,6)
    b.tube([tail[0],y-.071,z],[tail[0],y+.013,z],.048,0x956b47,.044,7)
    b.tube([x,y-.177,z],[x,y-.139,z],radius,0x64483b,radius,8)
  }
}

export function cliffRails(scene:Scene) {
  for(const [index,[id,name,reaches]] of ledges.entries()){
    const road=site.roads.find(r=>r.id===id)!
    const b=new Batch(7291+index)
    const strips=course(road.points.map(([x,z])=>[x,0,z]),road.width)
    for(const [first,side,start,end,last=first] of reaches){
      const edge=side*road.width*.5, offset=edge+side*.214
      let cornerHeight=0
      for(let i=first;i<=last;i++){
        const [x,z]=road.points[i-1], [u,v]=road.points[i]
        const angle=Math.atan2(v-z,u-x), dx=Math.cos(angle), dz=Math.sin(angle)
        const ground=(s:number,k:number)=>terrainHeight(x+dx*s-dz*k,z+dz*s+dx*k)
        // 取两段路肩平行线的交点，绳子不会横穿内弯或在外弯断开。
        const joint=(t:number)=>{
          const [a,,c]=strips[i-1].point(t,offset)
          return (a-x)*dx+(c-z)*dz
        }
        const from=i===first?start:joint(0),to=i===last?end:joint(1)
        const count=Math.ceil((to-from)/2.83)
        b.at(x,0,z,-angle,()=>{
          let prev:XYZ=[from,cornerHeight,offset]
          for(let j=i===first?0:1;j<=count;j++){
            const s=from+(to-from)*j/count
            const at:XYZ=[s,ground(s,edge)+1.08+.034*b.rng(),offset]
            let min=ground(s,offset),max=min
            for(let k=0;k<8;k++){
              const a=k*Math.PI/4
              const h=ground(s+.18*Math.cos(a),offset+.18*Math.sin(a))
              min=Math.min(min,h)
              max=Math.max(max,h)
            }
            post(b,at,min-.13,max+.085,j===0?-1:j===count&&i===last?1:0)
            if(j)cable(b,prev,at)
            prev=at
          }
          cornerHeight=prev[1]
        })
      }
    }
    const mesh=b.mesh('Outer paths · cliff ropes · '+name)
    mesh.userData.pathRange=135
    scene.add(mesh)
  }
}
