import type { XYZ } from '../atlas.ts'
import { site } from '../site.ts'
import { destination, hasEntrance, portal } from '../paths/entrance.ts'

function strip(x:number,z:number,u:number,v:number,radius:number) {
  const dx=u-x,dz=v-z,inv=1/Math.max(.0001,dx*dx+dz*dz)
  return {x,z,dx,dz,inv,radius}
}

const streets=site.roads.flatMap(r=>r.points.slice(1).map(([x,z],i)=>
  strip(...r.points[i],x,z,r.width*.5)))

const approaches=site.buildings.flatMap((p,i)=>{
  if(!hasEntrance(p,i))return []
  const {doorX,doorZ,normal,width}=portal(p,i)
  const {x,z}=destination(doorX,doorZ,normal)
  return [strip(doorX,doorZ,x,z,p.kind==='townhall'?4.48:width*.5)]
})

export function onApproach(x:number,z:number,radius:number,includeRoads=false) {
  const near=(s:typeof streets[number])=>{
    const u=x-s.x,v=z-s.z,pad=radius+s.radius
    if(Math.abs(u)>Math.abs(s.dx)+pad||Math.abs(v)>Math.abs(s.dz)+pad)return false
    const t=Math.min(1,Math.max(0,(u*s.dx+v*s.dz)*s.inv))
    return (u-t*s.dx)**2+(v-t*s.dz)**2<pad*pad
  }
  return approaches.some(near)||(includeRoads&&streets.some(near))
}

// 每栋房屋取距树干最近的外墙或转角。保持空地一侧的枝长，只在靠墙、
// 靠人行道的方向逐渐收拢外缘，枝条和叶片共用同一变换。
export function crownSpace(x:number,z:number,yaw:number,reach:number) {
  const c=Math.cos(yaw),s=Math.sin(yaw)
  const limits:[number,number][]=[]
  let room=reach
  function reserve(dx:number,dz:number,pad:number) {
    const d=Math.hypot(dx,dz),gap=Math.max(.45,d-pad)
    if(d<.001||gap>reach)return
    room=Math.min(room,gap)
    limits.push([(c*dx-s*dz)/(d*gap),(s*dx+c*dz)/(d*gap)])
  }
  for(const p of site.buildings) {
    const a=x-p.x,b=z-p.z
    if(Math.max(Math.abs(a),Math.abs(b))>reach+p.width+p.depth)continue
    const u=Math.cos(p.yaw),v=Math.sin(p.yaw)
    const nearest=(t:number,w:number)=>Math.max(-w*.5,Math.min(w*.5,t))-t
    const dx=nearest(a*u+b*v,p.width),dz=nearest(b*u-a*v,p.depth)
    reserve(dx*u-dz*v,dx*v+dz*u,.51)
  }
  for(const lines of [streets,approaches])for(const l of lines) {
    const u=x-l.x,v=z-l.z,t=Math.min(1,Math.max(0,(u*l.dx+v*l.dz)*l.inv))
    reserve(t*l.dx-u,t*l.dz-v,l.radius+.2)
  }
  const fit=([a,y,b]:XYZ):XYZ=>{
    let ratio=.72
    for(const [u,v] of limits)ratio=Math.max(ratio,u*a+v*b)
    // 前 72% 保持原形，余段平滑趋近预留边界。
    const scale=(1-.28*.28/(ratio-.44))/ratio
    return [a*scale,y,b*scale]
  }
  return {fit,room}
}
