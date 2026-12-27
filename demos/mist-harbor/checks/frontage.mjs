// 在生成的踏面上投射垂直射线。台阶必须连通门槛和路面，且不得挤占街心。
import assert from 'node:assert/strict'
import { Ray, Scene, Vector3 } from 'three'
import { site } from '../src/site.ts'
import { terrainHeight } from '../src/terrain.ts'
import { approach } from '../src/paths/entrance.ts'
import { doorsteps, threshold } from '../src/paths/frontage.ts'
import { quarter } from '../src/buildings/quarter.ts'

const scene=new Scene()
const gaps=doorsteps(scene)
const bins=new Map()
const cell=x=>Math.floor(x/3)
const key=(x,z)=>x*1000+z
let triangles=0
for(const {geometry:{index,attributes:{position}}} of scene.children){
  const point=i=>new Vector3().fromBufferAttribute(position,index.getX(i))
  for(let i=0;i<index.count;i+=3){
    const a=point(i), b=point(i+1), c=point(i+2)
    const n=b.clone().sub(a).cross(c.clone().sub(a))
    assert(Number.isFinite(n.length())&&n.length()>1e-9,'无效台阶三角面')
    triangles++
    if(Math.abs(n.y)<n.length()*.75)continue
    for(let x=cell(Math.min(a.x,b.x,c.x));x<=cell(Math.max(a.x,b.x,c.x));x++){
      for(let z=cell(Math.min(a.z,b.z,c.z));z<=cell(Math.max(a.z,b.z,c.z));z++){
        const id=key(x,z)
        if(!bins.has(id))bins.set(id,[])
        bins.get(id).push([a,b,c])
      }
    }
  }
}

const ray=new Ray(new Vector3(),new Vector3(0,-1,0)),hit=new Vector3()
let samples=0,maxRise=0
function tread(i,x,z){
  ray.origin.set(x,110,z)
  let y=-Infinity
  for(const [a,b,c] of bins.get(key(cell(x),cell(z)))??[]){
    if(ray.intersectTriangle(a,b,c,false,hit))y=Math.max(y,hit.y)
  }
  const at=i+' ('+x.toFixed(2)+', '+z.toFixed(2)+')'
  assert(Number.isFinite(y),'踏面断开 '+at)
  assert(y>=terrainHeight(x,z)-.002,'踏面埋入地面 '+at)
  samples++
  return y
}
function checkRise(i,y,h){
  const rise=Math.abs(y-h)
  assert(rise<=.185,i+' 号门前单级高差 '+rise.toFixed(3))
  maxRise=Math.max(maxRise,rise)
}

const doors=site.buildings.map(approach)
assert.equal(doors.filter(Boolean).length,268)
assert.equal(gaps.length,268)
const streets=site.roads.flatMap(({points})=>points.slice(1).map(([x,z],j)=>{
  const dx=points[j][0]-x,dz=points[j][1]-z
  return {x,z,dx,dz,inv:1/(dx*dx+dz*dz)}
}))
let minClear=Infinity
for(const [i,q] of doors.entries()){
  if(!q)continue
  const {doorX:x,doorZ:z,run}=q
  const {at,normal:[u,v],width}=threshold(site.buildings[i],i)
  const dx=(q.x-x)/run,dz=(q.z-z)/run
  assert(gaps.some(([a,r,c])=>Math.hypot(q.x-a,q.z-c)+width/2+.55<r),'路缘未留开口 '+i)
  // 整条末级踏面到最近街道中线的距离，弯道按相邻路段一并测量。
  for(let k=-5;k<=5;k++){
    const a=q.x-dz*width*k/10, c=q.z+dx*width*k/10
    for(const s of streets){
      const t=Math.max(0,Math.min(1,((a-s.x)*s.dx+(c-s.z)*s.dz)*s.inv))
      minClear=Math.min(minClear,2*Math.hypot(a-s.x-t*s.dx,c-s.z-t*s.dz))
    }
  }
  const count=Math.ceil(run/.035)
  // 逐列验收中央 80 厘米踏面，包括斜接路缘时的左右边缘。
  for(const side of [-.4,-.2,0,.2,.4]){
    let previous=at[1]
    for(let j=0;j<count;j++){
      const t=(j+.5)/count
      const a=x+(q.x-x)*t-side*(v*(1-t)+dz*t)
      const c=z+(q.z-z)*t+side*(u*(1-t)+dx*t)
      const y=tread(i,a,c)
      if(side===0)checkRise(i,y,previous)
      previous=y
    }
    if(side===0)checkRise(i,previous,terrainHeight(q.x,q.z)+.049)
  }
}
assert(minClear>1.4)

// 盐仓西面的高街经同一个丁字口下到 c29。议事厅的三列台阶各自接入广场。
function walk(i,points){
  let previous
  for(let j=1;j<points.length;j++){
    const [x,z]=points[j-1], [u,v]=points[j]
    const n=Math.ceil(Math.hypot(u-x,v-z)/.035)
    for(let k=0;k<n;k++){
      const t=(k+.5)/n
      const y=tread(i,x+(u-x)*t,z+(v-z)*t)
      if(previous!==undefined)checkRise(i,y,previous)
      previous=y
    }
  }
}
const old=[
  [[-63.06,32.75],[-62.39,29.1]], [[-56.67,30.57],[-51.30,30.34]],
  [[-49.83,32.72],[-47.64,30.49]], [[-70.24,33.49],[-69.4,28.04]],
  [[-54.12,41.42],[-46.55,41.42]], [[-46.55,41.42],[-46.55,31.065]],
  [[-37.736,40.91],[-42.31,41.023],[-45.03,41.42],[-46.55,41.42]],
]
for(const [j,route] of old.entries()){
  const i=j+4, [x,,z]=threshold(site.buildings[i],i).at
  walk(i,[[x,z],...route])
}
const hall=site.buildings[20], angle=Math.PI-hall.yaw
const u=Math.sin(angle),v=Math.cos(angle)
for(const side of [-2.7,0,2.7]){
  walk(20,[6.18,11.94].map(d=>[hall.x+v*side+u*d,hall.z-u*side+v*d]))
}

// 七户门洞下半部不应有墙面剥落的彩片。门槛在墙面前 2 厘米。
const terraces=new Scene()
quarter(terraces)
const salt=terraces.getObjectByName('Salt terraces').geometry
for(let i=4;i<=10;i++){
  const {at:[x,y,z],normal:[u,v]}=threshold(site.buildings[i],i)
  const half=i===6||i===9?.94:.435
  let fragments=0,leaf=0
  const point=new Vector3()
  for(let j=0;j<salt.attributes.position.count;j++){
    point.fromBufferAttribute(salt.attributes.position,j)
    const dx=point.x-x,dz=point.z-z,depth=u*dx+v*dz+.02
    if(Math.abs(dx*v-dz*u)>half||point.y-y<.115||point.y-y>.96)continue
    if(depth>.004&&depth<.028)fragments++
    if(depth<0&&depth>-.16)leaf++
  }
  assert(leaf>0,'旧盐街缺门扇 '+i)
  assert.equal(fragments,0,'旧盐街门洞前有浮片 '+i)
}
console.log({entrances:gaps.length+old.length+1,saltDoors:old.length,triangles,samples,maxRise,minClear})
