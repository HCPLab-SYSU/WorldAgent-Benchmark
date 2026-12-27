import type { Scene } from 'three'
import type { XYZ, XZ } from '../atlas.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import { Batch, shade } from '../paint.ts'
import { along, course, handrails, move, railing, slab, type Strip } from './course.ts'
import { towerEdge, towerSlope } from './highwalk.ts'
import { culvert, overCulvert } from './culvert.ts'
import { type Paving } from './surface.ts'
import { shoulders, shorePaths, sharedBlock } from './setts.ts'
import { roadBed, roadLift, type RoadBed } from './junctions.ts'

type Road = (typeof site.roads)[number]
const height = (x:number,z:number) => terrainHeight(x,z)
const plane = ([x,,z]:XYZ):XZ=>[x,z]

// The two old high streets are stone. The yard behind the ship sheds is
// darker pressed ash, with buff earth lanes beyond the last town houses.
function pavingColor(r:Road) {
  if(r.id==='R085'||r.id==='R086') return 0x685f53
  if(r.id==='R037'||r.id==='R042')return 0x786b59
  if(r.kind==='main')return 0x847b70
  if(r.kind==='street')return 0x81776d
  if(r.id>='R045'&&r.id<='R060')return 0x907d68
  if(r.kind==='walk')return 0xa68a61
  return 0x917850
}

// 多条路在同一端点结束时，平切口外侧会留下一块三角形土缝。
// 沿相邻路肩端点作倒角，只补所有来路都没有覆盖的外角。
function corners(bed:RoadBed) {
  const ends=new Map<string,{at:XZ,dx:number,dz:number,w:number}[]>()
  for(const r of site.roads){
    const n=r.points.length-1
    for(const [i,j] of [[0,1],[n,n-1]]){
      const at=r.points[i],key=at.join(',')
      const dx=r.points[j][0]-at[0],dz=r.points[j][1]-at[1]
      const length=Math.hypot(dx,dz)
      const block=ends.get(key)??[]
      block.push({at,dx:dx/length,dz:dz/length,w:r.width*.5})
      ends.set(key,block)
    }
  }
  for(const block of ends.values()){
    if(block.length<2)continue
    const {at}=block[0], [x,z]=at
    const rays=block.flatMap(({dx,dz,w})=>[-w,w].map(s=>({u:-dz*s,v:dx*s})))
      .sort((a,b)=>Math.atan2(b.v,b.u)-Math.atan2(a.v,a.u))
    for(const [i,a] of rays.entries()){
      const b=rays[(i+1)%rays.length]
      if(block.some(({dx,dz})=>(a.u+b.u)*dx+(a.v+b.v)*dz>=-1e-7))continue
      bed.add([at,[x+a.u,z+a.v],[x+b.u,z+b.v]],()=>0x897866,(u,v)=>[u-x,v-z,9])
    }
  }
}

function thoroughfare(bed:RoadBed,r:Road) {
  const line=r.points.map(([x,z]):XYZ=>[x,0,z])
  const strips=course(line,r.width)
  const c=pavingColor(r)
  const stone=r.kind==='main'||r.id>='R038'&&r.id<='R068'
  let distance=0
  for(const [i,s] of strips.entries()) {
    const start=distance
    distance+=s.run
    if(sharedBlock(r.id,i))continue
    const {point:p,half:w}=s
    const [x0,,z0]=p(0), [x1,,z1]=p(1)
    const ux=(x1-x0)/s.run, uz=(z1-z0)/s.run
    if(r.id==='R036'&&i===0){
      // 桥南原路心落在桥柱脚后。以第一个完整路截面为起点，
      // 将石坪铺到台阶下口和 R038 的街角，交叠部分由路床统一裁切。
      bed.add([plane(p(1,-w)),[-69.5,23.75],[-66.77,26.23],[-65.78,25.16],
        [-65.78,19.97],plane(p(1,w))],()=>c,(x,z)=>[z-20.2,x+67.54,9])
      continue
    }
    if(r.id==='R037'&&i===0){
      // 北岸的车道在桥脚展开，石板只铺到台阶口，避开上层桥基的侧坡。
      bed.add([plane(p(1,-w)),[-73.7,-10.04],[-70.7,-10.04],[-67.94,-10.4],
        [-65.96,-11.7],plane(p(0,w)),plane(p(1,w))],()=>c,(x,z)=>[x+68,z+10.6,9])
      continue
    }
    // The east and west branches become a pedestrian forecourt where
    // the clock hall steps descend to the north edge of the square.
    const court=r.id==='R039'&&x0>-225&&x1<-259
    const cottages=r.id==='R069' && i>=2 && i<7
    const tone=(x:number,z:number)=>{
      if(court)return 0xa39581
      const a=x-x0,b=z-z0, cross=Math.abs(b*ux-a*uz)
      const tread=Math.min(1,cross/w), station=start+a*ux+b*uz
      const facet=.039*Math.sin(station*1.44+tread*.88)+.023*Math.sin(z*2.28-x*.69)
      const rut=.053*Math.cos((tread+.056*Math.sin(x*.12))*6.41)
      return shade(c,1.032-.141*tread+facet+rut)
    }
    if(r.id==='R070'&&i===2){
      // 联络街在 5 号梯下收口。保留梯脚转身用的石坪，两边斜切到
      // c28 路基以内，余下通往仓前的路面由上层石巷承托。
      bed.add([plane(p(0,-w)),plane(p(0,w)),[-50.87,30.65],[-50.53,29.77],[-51.3,28.28]],
        ()=>0x76695a,(x,z)=>[start+(x-x0)*ux+(z-z0)*uz,(z-z0)*ux-(x-x0)*uz,9])
      continue
    }

    const entry=r.id==='R084'&&i===0 ? (23.8-z0)/(z1-z0) : 0
    bed.add([plane(p(entry,-w)),plane(p(entry,w)),plane(p(1,w)),plane(p(1,-w))],
      tone,stone||cottages?(x,z)=>[start+(x-x0)*ux+(z-z0)*uz,(z-z0)*ux-(x-x0)*uz,court?9:cottages?-w:w]:undefined)
  }
}

// 山路按坡面实测每级高侧的两角。弯道中线可能高于两端的连线，
// 用横截面上的最高余量把整块踏石抬出路床，保留横向排水坡。
function hillCuts({point:p,half:w,rise}:Strip) {
  const liftAboveGround=roadLift+.015
  const at=(t:number)=>{
    const a=p(t,-w),b=p(t,w)
    a[1]=height(...plane(a))+liftAboveGround
    b[1]=height(...plane(b))+liftAboveGround
    let lift=0
    for(let j=1;j<6;j++){
      const k=j/6
      const x=a[0]+(b[0]-a[0])*k,z=a[2]+(b[2]-a[2])*k
      lift=Math.max(lift,height(x,z)+liftAboveGround-a[1]-(b[1]-a[1])*k)
    }
    a[1]+=lift
    b[1]+=lift
    return [a,b]
  }
  // 陡处按变化最大的一侧细分，避免只按长坡平均坡度定级数。
  const first=Math.ceil(Math.abs(rise)/.16)
  for(let n=first;;n++){
    const cuts=Array.from({length:n+1},(_,i)=>at(i/n))
    if(n>=first*2||cuts.every((pair,i)=>!i||pair.every((p,k)=>Math.abs(p[1]-cuts[i-1][k][1])<=.163)))return cuts
  }
}

function steps(b:Batch,s:Strip,hill?:{start:boolean,end:boolean,side:number,posts:XYZ[]}) {
  const {point:p,half:w,rise}=s
  const cuts=hill?hillCuts(s):undefined
  const n=cuts?cuts.length-1:Math.ceil(Math.abs(rise)/.181), offset=rise/(2*n)
  const edge=rise>0
  for(let j=0;j<n;j++){
    const u=j/n,v=(j+1)/n
    const a=p(u,-w,offset),c=p(u,w,offset),d=p(v,w,-offset),e=p(v,-w,-offset)
    const high=cuts?.[edge?j+1:j],low=cuts?.[edge?j:j+1]
    if(high){
      a[1]=e[1]=high[0][1]
      c[1]=d[1]=high[1][1]
    }
    const left=edge?a:e,right=edge?c:d
    const landing=hill&&(edge?hill.start&&j===0:hill.end&&j===n-1)
    if(low){
      // 石面向外微倾。土径上阶的第一块石头斜铺，只露出半级立面。
      const blend=landing?.5:.12
      left[1]+=(low[0][1]-left[1])*blend
      right[1]+=(low[1][1]-right[1])*blend
    }
    const base=shade(0x8d7962,.89+.16*b.rng())
    const worn=shade(base,1.081),back=shade(base,.92)
    b.face([a,c,d,e],edge?[worn,base,back,base]:[base,back,base,worn])
    if(hill?.side){
      // 踏面沿 a、d 对角线剖分。由外边中点向对角线中点内收，
      // 柱心落在实铺石面上，随横坡和首级半高一起调整。
      const rim=hill.side>0?along(c,d,.5):along(a,e,.5)
      hill.posts.push(along(rim,along(a,d,.5),.102/w))
    }
    const h=-Math.abs(2*offset)
    const heel=(v:XYZ,k:number)=>low&&!landing?low[k]:move(v,landing?-.26:h)
    b.face([left,heel(left,0),heel(right,1),right],0x514638)
    if(high&&hill&&(edge?hill.end&&j===n-1:hill.start&&j===0)){
      b.face([high[0],high[1],move(high[1],-.26),move(high[0],-.26)],0x584c3e)
    }
    for(const [l,r] of [[a,e],[c,d]]){
      const toe=([x,y,z]:XYZ):XYZ=>[x,Math.min(y-.27,height(x,z)-.12),z]
      b.face([l,r,toe(r),toe(l)],0x584c3e)
    }
  }
}

/** Short flights are confined to the steepest stretches. The two ends
 * meet a landing cut from the actual surveyed surface, in both directions. */
export function flights(b:Batch,r:Road,rails=b) {
  if(r.kind==='main')return
  const width=Math.min(2.43,r.width*.82)
  const strips:(Strip&{side:number})[]=[]
  for(let i=1;i<r.points.length;i++) {
    if(sharedBlock(r.id,i-1)||(r.id==='R084'&&i===1))continue
    const a=r.points[i-1], c=r.points[i]
    const len=Math.hypot(a[0]-c[0],a[1]-c[1])
    if(len<4)continue
    const n=Math.ceil(len/3.64)
    const dt=len/n
    function at(j:number):XYZ {
      const x=a[0]+(c[0]-a[0])*j/n, z=a[1]+(c[1]-a[1])*j/n
      return [x,height(x,z),z]
    }
    let start=at(0)
    for(let j=1;j<=n;j++) {
      const end=at(j)
      const slope=Math.abs(end[1]-start[1])/dt
      if(slope>.34 && slope<.72 && !overCulvert(r,i,(j-1)*dt,j*dt)){
        // 前后梯段共用角平分线，踏步沿弯道逐级收放。
        // 两段独立平切会让内弯重叠两级、外弯露出较低的路床。
        const line=[start,end]
        const before=j===1&&i>1?r.points[i-2]:undefined
        const after=j===n?r.points[i+1]:undefined
        if(before)line.unshift([before[0],0,before[1]])
        if(after)line.push([after[0],0,after[1]])
        // 上城路两侧的长梯背靠下层屋顶，朝向陡坎的一侧设扶手。
        // 南岸田路按下坡方向编号，护栏在负侧。
        const side=r.id==='R046'&&i===3?1:r.id==='R079'&&i===10?-1:0
        strips.push({...course(line,width)[before?1:0],side})
      }
      start=end
    }
  }
  const joins=(a?:Strip,c?:Strip)=>{
    if(!a||!c)return false
    const [x,,z]=a.point(1),[u,,v]=c.point(0)
    return Math.hypot(x-u,z-v)<.001
  }
  const posts:XYZ[]=[]
  for(const [i,s] of strips.entries()){
    const end=!joins(s,strips[i+1])
    steps(b,s,{start:!joins(strips[i-1],s),end,side:s.side,posts})
    if(s.side&&(end||s.side!==strips[i+1].side)){
      // 按实际步深分柱，跨过连续梯段的分缝，首末柱止于梯内。
      const anchors=[posts[0]]
      for(const p of posts.slice(1,-1)){
        const [x,,z]=anchors.at(-1)!
        if(Math.hypot(p[0]-x,p[2]-z)>=.92)anchors.push(p)
      }
      const last=posts.at(-1)!, [x,,z]=anchors.at(-1)!
      if(Math.hypot(last[0]-x,last[2]-z)<.61)anchors.pop()
      railing(rails,[...anchors,last])
      posts.length=0
    }
  }
}

// 桥台和栈道有独立的设计标高。用完整的平台接住横向来路，
// 再以纵向梯段回到地形网格，以免石阶侧向切入已有的桥面。
function approaches(b:Batch) {
  const flight=(s:Strip,opening=0)=>{
    steps(b,s)
    handrails(b,s,Math.ceil(Math.abs(s.rise)/.181),opening)
  }
  const landing=(points:XZ[],level:number)=>{
    const top=points.map(([x,z]):XYZ=>[x,level,z])
    const drop=Math.max(...top.map(([x,y,z])=>y-height(x,z)+.15))
    slab(b,top,0x877863,0x635443,drop)
  }
  // 南桥头往西拐，末级靠街的一侧提前收住扶手。
  const south=course([[-67.54,4.394,17.73],[-67.54,height(-67.54,20.2)+.073,20.2]],1.69)[0]
  const west=plane(south.point(0,south.half)),east=plane(south.point(0,-south.half))
  landing([[west[0],17.31],west,east,[east[0],17.31]],4.394)
  flight(south,1)

  // R084 在 c15 的陆侧斜接，平台与栈道共边。坡顶紧贴步道，
  // 栈道下方不再铺设另一条重复的地面土路。
  const [,joint,deckEnd]=towerEdge(1), slope=towerSlope()
  landing([plane(slope.point(0,slope.half)),plane(slope.point(0,-slope.half)),plane(deckEnd),plane(joint)],joint[1])
  // 东侧路面更低，从水平桥面逐级接到山径的横坡。
  const camber=(height(...plane(slope.point(1,.4)))-height(...plane(slope.point(1,-.4))))/.8
  flight({...slope,point:(t,k=0,h=0)=>slope.point(t,k,h+t*k*Math.min(.21,camber))})
}

function plaza(cover:Paving,b:Batch) {
  for(const square of site.squares) {
    if(square.name==='医院前庭'||square.name==='钟楼广场')continue
    const poly=square.polygon
    const [a,p,,q]=poly
    const width=Math.hypot(a[0]-p[0],a[1]-p[1])
    const u=(p[0]-a[0])/width,v=(p[1]-a[1])/width
    const green=square.kind==='green', works=square.kind==='yard'
    const base=green?0x716d45:works?0x78674e:square.kind==='apron'?0x8d7963:0xa08c73
    cover.cover(poly,.03,(x,z)=>shade(base,.957+.041*Math.sin(x*.563+z*.283)+.03*Math.cos(z*.78)))
    for(let k=0;k<4;k++){
      const a=poly[k],c=poly[(k+1)%4]
      const mid=(p:XZ):XZ=>[p[0]+(poly[(k+2)%4][0]-poly[k][0])*.017,
        p[1]+(poly[(k+2)%4][1]-poly[k][1])*.017]
      const q=poly[(k+3)%4], end:XZ=[c[0]+(q[0]-c[0])*.017,c[1]+(q[1]-c[1])*.017]
      cover.cover([a,c,end,mid(a)],.042,()=>shade(base,.762))
    }
    if(green||works)continue
    const depth=Math.hypot(q[0]-a[0],q[1]-a[1])
    const pos=(t:number,j:number):XZ=>[a[0]+u*t-v*j,a[1]+v*t+u*j]
    // A few weathered bands and patched thresholds distinguish civic stone
    // from the compressed earth lanes and the olive terraces.
    for(let j=1.35;j<depth-1;j+=1.49+b.rng()*.474){
      const start=.89+b.rng()*3.6,end=width-1.1-b.rng()*2
      if(end-start<1)continue
      cover.cover([pos(start,j),pos(end,j),pos(end,j+.105),pos(start,j+.091)],.037,()=>shade(base,.86))
    }
  }
}

/** All planned town streets, field tracks and works approaches. */
export function islandRoutes(scene:Scene,cover:Paving,gaps:XYZ[]) {
  const b=new Batch(4101)
  const bed=roadBed(cover)
  corners(bed)
  shorePaths(bed,gaps)
  gaps.push([-68.2,2.4,22.99])
  const order={main:3,street:2,lane:1,walk:0} as Record<string,number>
  const routes=[...site.roads].sort((a,b)=>order[a.kind]-order[b.kind])
  const blocks=new Map<number,Batch>()
  for(const r of routes){
    thoroughfare(bed,r)
    if(r.id>='R036'&&r.id<='R068')shoulders(blocks,r,gaps)
    flights(b,r)
    for(let j=1;j<r.points.length;j++)culvert(b,r,j)
  }
  bed.lay()
  plaza(cover,b)
  approaches(b)
  scene.add(b.mesh('Outer paths · stone flights and culverts'))
  for(const [id,block] of blocks){
    const mesh=block.mesh('Town · kerbs '+id)
    mesh.userData.pathRange=107
    scene.add(mesh)
  }
}
