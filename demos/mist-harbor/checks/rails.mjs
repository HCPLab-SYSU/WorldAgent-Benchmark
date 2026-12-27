import assert from 'node:assert/strict'
import {Ray,Raycaster,Triangle,Vector3} from 'three'
import {site} from '../src/site.ts'
import {terrainHeight} from '../src/terrain.ts'
import {course} from '../src/paths/course.ts'

const location=p=>'('+p.x.toFixed(3)+', '+p.z.toFixed(3)+')'

// 从实际网格中取六角铸铁底座的底盖和扶手端盖。圆柱端盖的三角形
// 共用同一圆心，边缘的六个角须全部落在石面内，不能只看立柱轴线。
export function checkRails(scene){
  const bases=new Map(),ends=[],stone=new Map()
  let ridgeBases=0
  const hillBases=[]
  const key=(x,z)=>Math.floor(x)*4096+Math.floor(z)
  const face=new Triangle(),{a,b,c}=face
  for(const {name,geometry} of scene.children){
    const door=name.startsWith('Doorsteps · ')
    const ridge=name==='High path · old salt steps'
    if(!door&&!ridge&&!['Salt pans · lower streets','Outer paths · stone flights and culverts'].includes(name))continue
    const {index,attributes:{position,normal}}=geometry
    for(let i=0;i<index.count;i+=3){
      const k=index.getX(i+2),ny=normal.getY(k)
      a.fromBufferAttribute(position,index.getX(i))
      b.fromBufferAttribute(position,index.getX(i+1))
      c.fromBufferAttribute(position,k)
      if(ny>.65&&face.getArea()>.025){
        const triangle=face.clone()
        for(let x=Math.floor(Math.min(a.x,b.x,c.x));x<=Math.max(a.x,b.x,c.x);x++)
          for(let z=Math.floor(Math.min(a.z,b.z,c.z));z<=Math.max(a.z,b.z,c.z);z++){
            const id=key(x,z)
            if(!stone.has(id))stone.set(id,[])
            stone.get(id).push(triangle)
          }
      }
      const radius=mm=>Math.abs(a.distanceTo(c)*1000-mm)<.08&&Math.abs(b.distanceTo(c)*1000-mm)<.08
      if(ny<-.999&&radius(door?52:79)){
        const id=c.toArray().join()
        if(!bases.has(id)){
          bases.set(id,{p:c.clone(),corners:[],door})
          if(ridge)ridgeBases++
          if(name==='Outer paths · stone flights and culverts')hillBases.push(c.clone())
        }
        bases.get(id).corners.push(a.clone())
      }
      if(door&&Math.abs(ny)<.98&&(radius(30)||radius(31)))ends.push(c.clone())
    }
  }
  const ray=new Ray(new Vector3(),new Vector3(0,1,0)),hit=new Vector3()
  const loose=[]
  let handrails=0,min=Infinity
  for(const {p,corners,door} of bases.values()){
    assert.equal(corners.length,6,'底座缺角 '+location(p))
    for(const v of [p,...corners]){
      ray.origin.copy(v)
      const contact=stone.get(key(v.x,v.z))?.some(({a,b,c})=>
        ray.intersectTriangle(a,b,c,false,hit)&&hit.y-v.y<=.10)
      assert.ok(contact,'柱脚悬空 '+location(v))
      min=Math.min(min,hit.y-v.y)
    }
    if(!door)continue
    const top=p.clone()
    top.y+=.942
    // 每根五棱扶手的每个端盖各有五片，共柱处应有两个端盖。
    const count=ends.filter(v=>v.distanceTo(top)<.001).length/5
    assert.ok(count===1||count===2,'扶手端盖未与柱顶对齐 '+location(p))
    if(count===1)loose.push(top)
    handrails++
  }
  for(const p of loose)for(const q of loose){
    if(p!==q)assert.ok(p.distanceTo(q)>.3,'相邻扶手断开 '+location(p)+' '+location(q))
  }
  assert.ok(handrails>=210&&bases.size-handrails-ridgeBases>=15,'梯段护栏缺失')
  assert.ok(ridgeBases>=50,'看守屋或灯塔石阶护栏缺失')
  for(const [id,index,side] of [['R046',2,1],['R079',9,-1]]){
    const {points,width}=site.roads.find(r=>r.id===id)
    const [x,z]=points[index],[a,b]=points[index+1]
    const length=Math.hypot(a-x,b-z),ux=(a-x)/length,uz=(b-z)/length
    const line=hillBases.map(p=>[(p.x-x)*ux+(p.z-z)*uz,side*((p.z-z)*ux-(p.x-x)*uz)])
      .filter(([s,d])=>s>=0&&s<=length&&Math.abs(d-(Math.min(2.43,width*.82)/2-.102))<.05)
      .map(p=>p[0]).sort((a,b)=>a-b)
    assert.ok(line.length>=12&&line.every((s,i)=>i===0||s-line[i-1]<1.65),id+' 长梯缺柱')
  }
  checkBends(scene)
  console.log({railBases:bases.size,handrails,ridgeBases,hillBases:hillBases.length,min})
}

// 在实装网格上向下投射。转角两侧都要能碰到护绳，空出来的路口仍由通行测试覆盖。
function checkBends(scene){
  const line=id=>{
    const {width,points}=site.roads.find(r=>r.id===id)
    return course(points.map(([x,z])=>[x,0,z]),width)
  }
  const ray=new Raycaster(new Vector3(),new Vector3(0,-1,0),0,4)
  const height=(group,x,z)=>{
    const y=terrainHeight(x,z)
    ray.ray.origin.set(x,y+3,z)
    const hit=ray.intersectObjects(group,false)[0]
    return hit?hit.point.y-y:0
  }
  const ropes=scene.children.filter(o=>o.name.startsWith('Outer paths · cliff ropes · '))
  for(const [id,i,side] of [['R072',2,1],['R073',1,1],['R073',1,-1],['R073',10,-1],['R073',11,-1]]){
    const road=line(id)
    for(const s of [road[i-1],road[i]]){
      const end=s===road[i-1]
      const [x,,z]=s.point(end?1:0,side*(s.half+.214))
      const [x0,,z0]=s.point(0),[x1,,z1]=s.point(1)
      for(let k=-20;k<=20;k++){
        const t=k*.25/s.run
        if((end&&k>0)||(!end&&k<0))continue
        const h=height(ropes,x+(x1-x0)*t,z+(z1-z0)*t)
        assert.ok(h>.66&&h<1.65,`${id} 第 ${i} 处弯道距转角 ${k*.25} 米，护绳离地 ${h} 米`)
      }
    }
  }
  const kerbs=scene.children.filter(o=>o.name.startsWith('Town · kerbs '))
  const s=line('R040')[1],n=Math.ceil(s.run/1.08)
  for(let i=1;i<=7;i++){
    const [x,,z]=s.point((i+.5)/n,s.half-.09)
    assert.ok(height(kerbs,x,z)>.85,'上城路临空侧缺护栏 '+i)
  }
}
