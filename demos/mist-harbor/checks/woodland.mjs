// 在项目根目录执行 node checks/woodland.mjs。使用当前场景地形和实际树木网格。
import assert from 'node:assert/strict'
import {PerspectiveCamera, Scene, Vector3} from 'three'
import {site} from '../src/site.ts'
import {footpaths} from '../src/walk.ts'
import {terrainHeight as height} from '../src/terrain.ts'
import {Sectors} from '../src/terrain/stone.ts'
import {cliffs,islands} from '../src/terrain/headlands.ts'
import {arable} from '../src/paths/crops.ts'
import {woodland} from '../src/terrain/windbreaks.ts'
import {roots} from '../src/terrain/botany.ts'
import {walkingSurface} from '../src/visitor/surface.ts'

const scene=new Scene()
// 与主场景保持同一生成顺序。零散石块与前面的海岬使用同一批次的随机序列。
const patches=new Sectors()
cliffs(patches)
islands(patches)
const starts=new Map(Array.from(patches.patches,([id,{brush}])=>[id,brush.index.length]))
const canopy=woodland(patches,height)
const update=canopy.add(scene)
const visitor=walkingSurface(scene)
await visitor.prepare()
const roads=site.roads.map(r=>({id:r.id,p:r.points,w:r.width/2}))
for(const [id,p] of Object.entries(footpaths)){
  const bridge=['c12','c19','c13','c20','c15'].includes(id)
  roads.push({id,p:p.map(([x,y,z])=>[x,z]),w:bridge?1.3:id==='c11'?1.29:1.03})
}
const segments=roads.flatMap(({id,p,w})=>p.slice(1).map(([x,z],i)=>{
  const dx=p[i][0]-x,dz=p[i][1]-z,inv=1/(dx*dx+dz*dz||1)
  return {id,gap(a,b){
    const u=a-x,v=b-z,t=Math.min(1,Math.max(0,(u*dx+v*dz)*inv))
    return Math.sqrt((u-t*dx)**2+(v-t*dz)**2)-w
  }}
}))
const lots=site.buildings.map(p=>({...p,c:Math.cos(p.yaw),s:Math.sin(p.yaw),roof:height(p.x,p.z)+p.height}))
const failures={floatingRoots:0,missingCollision:0,inBuilding:0,inRoad:0,inFootpath:0,belowClearance:0,degenerate:0}
const examples=[],jumps=[]
const fail=(key,...args)=>{
  failures[key]++
  if(examples.length<10)examples.push([key,...args])
}
const v=new Vector3()
let count=0,maxBurial=0
for(const [seed,{trees}] of canopy.groups){
  const levels=scene.children.filter(m=>m.name.includes(' / '+seed+' / '))
  assert.equal(levels.length,4)
  const points=levels.map(m=>m.geometry.attributes.position)
  let radius=0
  for(const m of levels){
    const g=m.geometry,ix=g.index.array,p=g.attributes.position
    const a=new Vector3(),b=new Vector3(),c=new Vector3()
    for(let i=0;i<p.count;i++)radius=Math.max(radius,Math.hypot(p.getX(i),p.getZ(i)))
    for(let i=0;i<ix.length;i+=3){
      a.fromBufferAttribute(p,ix[i])
      b.fromBufferAttribute(p,ix[i+1])
      c.fromBufferAttribute(p,ix[i+2])
      if(!(b.sub(a).cross(c.sub(a)).lengthSq()>=1e-20))fail('degenerate',m.name,i)
    }
  }
  // 16 向支撑距离。远景切入第一档枝叶时，轮廓偏移以单株高度为单位。
  for(let i=0;i<16;i++){
    const a=Math.cos(i*Math.PI/8),b=Math.sin(i*Math.PI/8)
    function project(p){
      let outer=-Infinity
      for(let k=0;k<p.count;k++)outer=Math.max(outer,p.getX(k)*a+p.getZ(k)*b)
      return outer
    }
    jumps.push(Math.abs(project(points[0])-project(points[3])))
  }
  for(const [index,{center,h,matrix}] of trees.entries()){
    count++
    const x=center.x,z=center.z,y=height(x,z)
    const [u,w,r,k,hh]=levels[2].userData.trunks[index]
    if(u!==x||w!==z||!(r>0)||Math.abs(y-k)>.001||hh!==h||Number.isFinite(visitor.floor(x,z,y)))
      fail('missingCollision',x,z)
    maxBurial=Math.max(maxBurial,y-matrix.elements[13])
    if(roots.some(t=>{
      v.fromArray(t).applyMatrix4(matrix)
      return v.y-height(v.x,v.z)>.001
    }))fail('floatingRoots',x,z)
    const bound=radius*matrix.getMaxScaleOnAxis()
    const buildings=lots.filter(p=>Math.hypot(x-p.x,z-p.z)<=bound+Math.hypot(p.width,p.depth)*.5)
    const routes=segments.filter(s=>s.gap(x,z)<=bound)
    if(!buildings.length&&!routes.length)continue
    const touched=new Set()
    // 逐顶点与建筑外包盒、街路和栈道宽度比较，并记录净空小于 2.3 米的树。
    for(const p of points)for(let i=0;i<p.count;i++){
      v.fromBufferAttribute(p,i).applyMatrix4(matrix)
      for(const b of buildings){
        const a=v.x-b.x,d=v.z-b.z
        if(v.y<=b.roof&&Math.abs(a*b.c+d*b.s)<b.width/2&&Math.abs(d*b.c-a*b.s)<b.depth/2)
          touched.add('inBuilding')
      }
      for(const s of routes){
        if(s.gap(v.x,v.z)>=0)continue
        touched.add(s.id.startsWith('c')?'inFootpath':'inRoad')
        if(v.y-height(v.x,v.z)<2.3)touched.add('belowClearance')
      }
    }
    for(const key of touched)fail(key,x,z)
  }
}
const p95=jumps.sort((a,b)=>a-b)[Math.floor(jumps.length*.95)]
console.log({count,maxBurial,p95,failures,examples})
for(const [x,y,z,tx,ty,tz] of [[-168,8.3,83,-177,9,94],[-120,65,127,-172,20,128],[-540,750,440,-500,0,0]]){
  const cam=new PerspectiveCamera(51,16/9,.1,5000)
  cam.position.set(x,y,z)
  cam.lookAt(tx,ty,tz)
  update(cam)
  console.log({x,trees:scene.children.reduce((n,m)=>n+m.count,0),triangles:scene.children.reduce((n,m)=>n+m.count*m.geometry.index.count/3,0)})
}
assert(count>0)
assert(Object.values(failures).every(n=>n===0),'存在植被几何或碰撞异常，详见 examples')
assert(p95<.04,'远景轮廓偏移超过树高 4%')

// 这两处旅人使用默认跟随距离转身时，镜头曾进入树冠。即使实例已按远景
// 相机重新排列，仍要命中原来的枝叶，且不应把镜头推到背包内。
for(const [x,z,theta] of [[-457.538462,-88.923077,Math.PI*.75],[-175.181818,164.818182,Math.PI*1.25]]){
  const target=new Vector3(x,height(x,z)+1.28,z)
  const lens=new Vector3().setFromSphericalCoords(4.65,1.35,theta).add(target)
  const reach=visitor.boom(target,lens)
  assert.ok(reach>2.35&&reach<4.25,'树冠跟随镜头距离异常 '+[x,z,reach])
  assert.ok(Number.isFinite(visitor.floor(x,z,height(x,z))),'仅枝叶临近，脚下应能通行')
}

// 查成品网格，覆盖农田、葡萄架、林下草丛和坡石。海岬本身与路基相接，略过原有面。
const fields=new Scene()
patches.add(fields,'Understory')
arable(fields,{cover(){}})
const lanes=segments.filter(s=>s.id.startsWith('R'))
const point=new Vector3(),other=new Vector3()
let edges=0,above=0
for(const m of fields.children){
  const crop=m.name.startsWith('Agricultural terraces')
  if(!crop&&!m.name.startsWith('Understory'))continue
  const g=m.geometry,p=g.attributes.position,ix=g.index.array
  const start=crop?0:starts.get(Number(m.name.split(' · ').at(-1)))??0
  g.computeBoundingSphere()
  const {center,radius}=g.boundingSphere
  const local=lanes.filter(s=>s.gap(center.x,center.z)<=radius)
  for(let k=start;k<ix.length;k++){
    point.fromBufferAttribute(p,ix[k])
    const {x,y,z}=point
    if(y>height(x,z)){
      if(local.some(s=>s.gap(x,z)<0))assert.fail(m.name+' 侵入道路 '+[x,y,z])
      above++
      continue
    }
    // 田垄的两端都入土时，中间仍可能架空。林下的叶片允许破土而出。
    if(!crop)continue
    other.fromBufferAttribute(p,ix[k%3===2?k-2:k+1])
    if(other.y>height(other.x,other.z)||other.distanceTo(point)<.1)continue
    for(let j=1;j<20;j++){
      v.lerpVectors(point,other,j/20)
      if(v.y>height(v.x,v.z)+.001)assert.fail(m.name+' 底边离地 '+v.toArray())
    }
    edges++
  }
}
assert(edges>0&&above>0)
console.log(edges,'条农田底边贴地，未发现农作物、林下植被或碎石侵入路面。')
