import assert from 'node:assert/strict'
import { Line3, Plane, Triangle, Vector3 } from 'three'
import { onApproach } from '../src/life/clearance.ts'
import { footpaths } from '../src/walk.ts'

const at=p=>'('+p.x.toFixed(3)+', '+p.z.toFixed(3)+')'
const cross=(a,b,p)=>(b.x-a.x)*(p.z-a.z)-(b.z-a.z)*(p.x-a.x)

// 仅索引查询点周围的实际三角面。底板半对角线不足 33 厘米，花草测至半米。
function nearby(scene,points,stairs=false){
  const key=(x,z)=>Math.floor(x)*4096+Math.floor(z)
  const bins=new Map()
  for(const p of points)bins.set(key(p.x,p.z),[])
  const face=new Triangle(),{a,b,c}=face
  for(const mesh of scene.children){
    const {name,geometry,matrixWorld}=mesh
    if(stairs ? !name.startsWith('Doorsteps · ') : !geometry?.attributes.street)continue
    mesh.updateWorldMatrix(true,false)
    const {index,attributes:{position,street}}=geometry
    for(let i=0;i<index.count;i+=3){
      if(!stairs&&street.getZ(index.getX(i))<=0)continue
      a.fromBufferAttribute(position,index.getX(i)).applyMatrix4(matrixWorld)
      b.fromBufferAttribute(position,index.getX(i+1)).applyMatrix4(matrixWorld)
      c.fromBufferAttribute(position,index.getX(i+2)).applyMatrix4(matrixWorld)
      for(let x=Math.floor(Math.min(a.x,b.x,c.x)-.5);x<=Math.max(a.x,b.x,c.x)+.5;x++)
        for(let z=Math.floor(Math.min(a.z,b.z,c.z)-.5);z<=Math.max(a.z,b.z,c.z)+.5;z++)
          bins.get(key(x,z))?.push(face.clone())
    }
  }
  return p=>bins.get(key(p.x,p.z))
}

// 在水平投影里按铁板三角形的三条边裁切街面，保留街面实际高度。
function clip(poly,a,b){
  if(!poly.length)return poly
  let prev=poly.at(-1),d=cross(a,b,prev)
  const result=[]
  for(const p of poly){
    const h=cross(a,b,p)
    if(h*d<0)result.push(prev.clone().lerp(p,d/(d-h)))
    if(h<=0)result.push(p)
    prev=p
    d=h
  }
  return result
}

function drains(scene){
  const plates=[]
  for(const mesh of scene.children){
    if(!mesh.name.startsWith('Town · kerbs '))continue
    const {index,attributes:{position:p}}=mesh.geometry
    mesh.updateWorldMatrix(true,false)
    const point=i=>new Vector3().fromBufferAttribute(p,index.getX(i)).applyMatrix4(mesh.matrixWorld)
    const edge=(i,j)=>Math.hypot(p.getX(i)-p.getX(j),p.getZ(i)-p.getZ(j))
    // 由连续的两个三角形识别 600 × 252 毫米底板，不以离地高度筛选。
    for(let i=0;i+5<index.count;i+=3){
      const a=index.getX(i),b=index.getX(i+1),c=index.getX(i+2)
      if(Math.abs(edge(a,b)-.252)>.0001||Math.abs(edge(b,c)-.6)>.0001)continue
      assert.equal(index.getX(i+3),a)
      assert.equal(index.getX(i+4),c)
      plates.push({center:point(i).lerp(point(i+2),.5),corners:[point(i),point(i+1),point(i+2),point(i+5)]})
      i+=3
    }
  }
  assert.equal(plates.length,527,'街沿排水箅数量')
  const street=nearby(scene,plates.map(p=>p.center))
  let min=Infinity,max=-Infinity
  for(const {corners:[a,b,c,d],center} of plates){
    for(const [u,v,w] of [[a,b,c],[a,c,d]]){
      const plane=new Plane().setFromCoplanarPoints(u,v,w)
      let area=0
      for(const t of street(center)){
        const poly=clip(clip(clip([t.a,t.b,t.c],u,v),v,w),w,u)
        for(let i=2;i<poly.length;i++)area+=Math.abs(cross(poly[0],poly[i-1],poly[i]))/2
        // 高差在每片交集上是线性的，极值必定落在交集顶点上。
        for(const p of poly){
          const gap=-plane.distanceToPoint(p)/plane.normal.y
          // 设计标高为 4.5 毫米，纵横坡拟合允许偏差 3 毫米。
          if(!(gap>=.0015&&gap<=.0075))assert.fail('排水箅与街面高差异常 '+at(p)+' '+gap+' 米')
          min=Math.min(min,gap)
          max=Math.max(max,gap)
        }
      }
      const expected=Math.abs(cross(u,v,w))/2
      assert(Math.abs(area-expected)<1e-8,'排水箅未被街面完整承托 '+at(center)+'，覆盖面积差 '+(area-expected)+' 平方米')
    }
  }
  console.log('排水箅',plates.length,'块，街面完整承托，底板高差',(min*1000).toFixed(3),'至',(max*1000).toFixed(3),'毫米')
}

function gardens(scene){
  const garden=scene.getObjectByName('Surveyed rock and harbour terraces · sea thrift')
  assert(garden?.geometry.index.count,'缺少港湾花草')
  garden.updateWorldMatrix(true,false)
  const pos=garden.geometry.attributes.position
  const points=Array.from({length:pos.count},(_,i)=>new Vector3().fromBufferAttribute(pos,i).applyMatrix4(garden.matrixWorld))
  const steps=nearby(scene,points,true)
  const paths=Object.entries(footpaths).flatMap(([id,line])=>{
    const flat=line.map(([x,,z])=>new Vector3(x,0,z))
    return flat.slice(1).map((v,i)=>({id,line:new Line3(flat[i],v)}))
  })
  let nearest=Infinity,clear=Infinity
  const q=new Vector3()
  for(const p of points){
    if(onApproach(p.x,p.z,0,true))assert.fail('花草侵入门阶或道路 '+at(p))
    for(const t of steps(p)){
      const d=p.distanceToSquared(t.closestPointToPoint(p,q))
      if(d<.30**2)assert.fail('花草过于靠近门阶 '+at(p))
      clear=Math.min(clear,d)
    }
    p.y=0
    for(const {id,line} of paths){
      const d=p.distanceToSquared(line.closestPointToPoint(p,true,q))
      if(d<.95**2)assert.fail('花草侵入步道 '+id+' '+at(p))
      nearest=Math.min(nearest,d)
    }
  }
  assert(Number.isFinite(clear)&&Number.isFinite(nearest))
  console.log('港湾花草',pos.count,'个顶点，距门阶最近',Math.sqrt(clear).toFixed(3),'米，距步道中线最近',Math.sqrt(nearest).toFixed(3),'米')
}

export function checkVergeDetails(scene){
  drains(scene)
  gardens(scene)
}
