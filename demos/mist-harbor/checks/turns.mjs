import assert from 'node:assert/strict'
import {site} from '../src/site.ts'
import {footpaths} from '../src/walk.ts'
import {terrainHeight} from '../src/terrain.ts'

// 收集真实交点，不把栈道正下方的陆路算作支路。几条路可能共用同一个折点。
function intersections(){
  const roads=site.roads.map(r=>({id:r.id,width:r.width,path:r.points.map(([x,z])=>[x,0,z])}))
  for(const [id,path] of Object.entries(footpaths))roads.push({id,width:1.598,path})
  const segments=roads.flatMap(({id,path,width})=>path.slice(1).map(([u,b,v],i)=>{
    const [x,a,z]=path[i],run=Math.hypot(u-x,v-z)
    return {id,x,z,a,dx:(u-x)/run,dz:(v-z)/run,slope:(b-a)/run,run,width}
  }))
  const nodes=new Map()
  for(const [i,p] of segments.entries())for(let j=i+1;j<segments.length;j++){
    const q=segments[j]
    if(p.id===q.id)continue
    const det=p.dx*q.dz-p.dz*q.dx
    if(Math.abs(det)<.012)continue
    const dx=q.x-p.x,dz=q.z-p.z
    const u=(dx*q.dz-dz*q.dx)/det,v=(dx*p.dz-dz*p.dx)/det
    if(u< -1e-5||u>p.run+1e-5||v< -1e-5||v>q.run+1e-5)continue
    const x=p.x+u*p.dx,z=p.z+u*p.dz
    const level=(s,l)=>s.id.startsWith('R')?terrainHeight(x,z)+.055:s.a+s.slope*l
    const a=level(p,u),b=level(q,v)
    if(Math.abs(a-b)>.42)continue
    const key=[x.toFixed(3),z.toFixed(3),((a+b)/2).toFixed(1)].join()
    if(!nodes.has(key))nodes.set(key,{x,z,y:(a+b)/2,arms:[]})
    const {arms}=nodes.get(key)
    for(const [s,len] of [[p,u],[q,v]])for(const dir of [-1,1]){
      const l=dir===1?s.run-len:len
      const ax=s.dx*dir,az=s.dz*dir
      if(l<.22||arms.some(r=>r.id===s.id&&Math.hypot(r.x-ax,r.z-az)<.0001))continue
      arms.push({id:s.id,x:ax,z:az,slope:s.slope*dir,width:s.width,d:Math.min(l,Math.max(1,Math.min(s.width*.54,2.7)))})
    }
  }
  return nodes
}

// 相邻道路各取一小段，用二次贝塞尔曲线模拟进弯和出弯。偏移轨迹沿两侧
// 的平行线相交，避免先回中线再拐弯。只测脚步始终位于路幅内的曲线。
export function checkTurns(both){
  const nodes=intersections()
  let traces=0
  for(const {x,y,z,arms} of nodes.values()){
    for(const [j,a] of arms.entries())for(const b of arms.slice(j+1)){
      const cos=a.x*b.x+a.z*b.z
      if(a.id===b.id||cos>.68)continue
      for(const side of [-.4,0,.4]){
        const line=[],n=Math.ceil((a.d+b.d)/.036)
        const midX=side*(a.z-b.z)/(1-cos),midZ=side*(b.x-a.x)/(1-cos)
        for(let i=0;i<=n;i++){
          const t=i/n,h=1-t
          const u=h*h*(a.x*a.d+a.z*side)+t*t*(b.x*b.d-b.z*side)+2*t*h*midX
          const v=h*h*(a.z*a.d-a.x*side)+t*t*(b.z*b.d+b.x*side)+2*t*h*midZ
          if(!arms.some(s=>{
            const d=Math.max(0,s.x*u+s.z*v)
            return Math.hypot(u-s.x*d,v-s.z*d)<s.width*.5-.24
          }))break
          const arm=i===0?a:b
          const height=arm.id.startsWith('R')?terrainHeight(x+u,z+v)+.13:y+arm.slope*arm.d
          line.push([x+u,height,z+v])
        }
        if(line.length<=n)continue
        both(a.id+' 转 '+b.id+' 偏移 '+side,line)
        traces+=2
      }
    }
  }
  assert.ok(nodes.size>=150&&traces>=2400,'交汇点或转弯轨迹缺失')
  console.log(nodes.size,'处交汇点，',traces,'条双向转弯轨迹')
}
