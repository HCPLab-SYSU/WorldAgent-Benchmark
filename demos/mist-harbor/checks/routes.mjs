import assert from 'node:assert/strict'
import {BoxGeometry,Mesh,Scene,Vector3} from 'three'
import {terrainHeight} from '../src/terrain.ts'
import {townSurface} from './townSurface.mjs'
import {checkEntrances} from './entrances.mjs'
import {checkVergeDetails} from './vergeDetails.mjs'
import {checkRails} from './rails.mjs'
import {checkLandings} from './landings.mjs'
import {checkTurns} from './turns.mjs'
import {walkingSurface} from '../src/visitor/surface.ts'
import {arrivals} from '../src/visitor/walk.ts'
import {site} from '../src/site.ts'
import {footpaths} from '../src/walk.ts'
import {course} from '../src/paths/course.ts'

const surface=await townSurface(scene=>{
  checkRails(scene)
  checkLandings(scene)
  checkVergeDetails(scene)
})

let samples=0,maxStep=0
const failures=[]
function trace(name,path,{spacing=.078,profile=false}={}){
  let y=path[0][1]
  for(let i=1;i<path.length;i++){
    const [a,begin,b]=path[i-1],[c,end,d]=path[i]
    const n=Math.ceil(Math.hypot(a-c,b-d)/spacing)
    for(let j=i===1?0:1;j<=n;j++){
      const x=a+(c-a)*j/n,z=b+(d-b)*j/n
      samples++
      const next=surface.floor(x,z,y)
      if(!Number.isFinite(next)){
        failures.push([name,x,y,z].map(v=>typeof v==='string'?v:+v.toFixed(3)))
        return
      }
      // 步道的折点也是剧情人物的行走标高，脚下与动画参考线不能相差一级以上。
      if(profile)assert.ok(Math.abs(next-(begin+(end-begin)*j/n))<=.181,
        `${name} 在 (${x.toFixed(3)}, ${z.toFixed(3)}) 偏离步道标高`)
      // 起点只给出参考标高，从第二个落脚点开始比较实际支撑面。
      if(j||i>1){
        const step=Math.abs(next-y)
        maxStep=Math.max(maxStep,step)
        assert.ok(step<=.181,`${name} 在 (${x.toFixed(3)}, ${z.toFixed(3)}) 单步高差 ${step.toFixed(4)} 米`)
      }
      y=next
    }
  }
}
function both(id,path,options){
  trace(id+' →',path,options)
  trace(id+' ←',path.toReversed(),options)
}

for(const road of site.roads){
  const points=road.points.map(([x,z])=>[x,terrainHeight(x,z),z])
  // 两处架空平台的起点使用桥面标高。绕过桥头立柱和广场议事厅的大阶梯。
  if(road.id==='R036')points.splice(0,1,[-67.54,4.4,17.4],[-67.54,0,20.65],[-69.04,0,20.53])
  if(road.id==='R039')points.splice(7,0,[-239.86,0,126])
  if(road.id==='R084')points[0][1]=8.2
  both(road.id,points)
  // 两侧各偏移 40 厘米，沿同一横截面连续转弯。再逐个横穿折点，
  // 检出内弯叠级、外弯缺口和提前拐进通道的栏杆。
  const strips=course(points,road.width)
  const edges=[-.4,.4].map(side=>{
    const line=strips.map(s=>s.point(0,side))
    line.push(strips.at(-1).point(1,side))
    for(const [j,p] of line.entries()){
      if(j===0&&(road.id==='R036'||road.id==='R084'))continue
      p[1]=terrainHeight(p[0],p[2])+(j&&j<line.length-1?.25:0)
    }
    both(road.id+' 侧线 '+side,line)
    return line
  })
  for(let j=1;j<points.length-1;j++)both(road.id+' 横穿 '+j,[edges[0][j],edges[1][j]])
}
// 电台前的上、下两条路线必须能在同一块石坪会合，再进入后街。
both('南桥头至后街',[[-67.54,4.4,17.4],[-67.54,0,20.65],[-67.8,0,23.55],
  [-71.3,terrainHeight(-71.3,26.88),26.88]])
// 在台阶、门槛和码头连接处，沿中心和左右两条平行线往返。
// 用不同的步距覆盖窄缝，同时检查一次跨过接缝时的合计高差。
for(const [name,path] of Object.entries(footpaths)){
  const strips=course(path,1.6)
  const edges=[-.4,.4].map(side=>[...strips.map(s=>s.point(0,side)),strips.at(-1).point(1,side)])
  for(const spacing of [.078,.036]){
    const options={spacing,profile:true}
    both(name+' 中线 '+spacing,path,options)
    both(name+' 左侧 '+spacing,edges[0],options)
    both(name+' 右侧 '+spacing,edges[1],options)
  }
  for(let j=0;j<path.length;j++)both(name+' 横穿 '+j,[edges[0][j],edges[1][j]],{spacing:.036,profile:true})
}
checkTurns(both)
for(const p of arrivals){
  const l=Math.hypot(p.dx,p.dz)
  trace(p.name,[[p.x,p.y??terrainHeight(p.x,p.z),p.z],[p.x+p.dx/l,0,p.z+p.dz/l]])
}
assert(Number.isNaN(surface.floor(-9.2,0,1)))

// 隔离碰撞体，检查窄门、薄墙、相机、树干和内港水位。
const test=new Scene()
function box(x,y,z,w,h,d){
  const m=new Mesh(new BoxGeometry(w,h,d))
  m.name='Working quay'
  m.position.set(x,y,z)
  test.add(m)
}
box(-9,2.9,0,6,.2,6)
box(-10.75,4.1,1,2.5,2.2,.04)
box(-7.25,4.1,1,2.5,2.2,.04)
box(-9,.7,-5,1,.2,1)
box(-9.25,3.1,-.25,.5,.2,.5)
test.userData.trunks=[[-10,-1,.18,3,5]]
const trial=walkingSurface(test)
const prepared=trial.prepare()
assert.equal(trial.prepare(),prepared)
await prepared
assert.equal(trial.prepare(),prepared)
// 台阶边界与半米格重合。鞋尖跨格往返时仍应读到正确的那一级。
for(const x of [-9.501,-9.5,-9.49,-9,-8.999,-9.25,-9.501]){
  const top=x>=-9.5&&x<=-9?3.2:3
  assert(Math.abs(trial.support(x,-.25,3)-top)<1e-6)
  assert.equal(trial.support(x,.001,3),3)
}
assert.equal(trial.floor(-9,1,3),3)
for(const [x,z,y] of [[-10,1,3],[-10,-1,3],[-9,-5,.8]])assert(Number.isNaN(trial.floor(x,z,y)))
assert(trial.boom(new Vector3(-10,4.28,.72),new Vector3(-10,4.28,3))<.26)
assert(trial.boom(new Vector3(-10,4.28,0),new Vector3(-10,4.28,-3))<.82)
console.log(site.roads.length,'条道路，',Object.keys(footpaths).length,'条步道，',arrivals.length,'处落点，',samples,'次通行采样，最大单步高差',maxStep.toFixed(4),'米')
assert.deepEqual(failures,[])
checkEntrances(surface)
