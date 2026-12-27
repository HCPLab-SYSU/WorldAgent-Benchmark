import type { XZ } from '../atlas.ts'
import { site, type Parcel } from '../site.ts'

export const sheds=new Set(['shed','works','store'])
export const civic=new Set(['school','townhall','church'])

export function hasEntrance(p:Parcel,i:number) {
  // 23 号船坞直通滑道，旧街的七户另有相连的石阶。
  return i>=15 && i!==23 && !['tower','light','market','plant'].includes(p.kind)
}

// 与房屋相同的开间和门槛外沿。只在平面上计算，整地和铺阶共用。
export function portal(p:Parcel,i:number) {
  const old=i<11, yaw=-p.yaw+(p.front<0?Math.PI:0)
  const w=p.width-(old ? .343 : civic.has(p.kind) ? .284 : .266)
  const d=p.depth-(old ? .315 : civic.has(p.kind) ? .272 : .268)
  const n=Math.max(2,Math.round(w/2.589))
  const centre=old ? -(i===6||i===9?.103:.223)*w :
    p.kind==='church'?-.334*w:sheds.has(p.kind)||civic.has(p.kind)?0:
      (i%2===0?-1:1)*w*(.5-.5/n)
  const u=Math.sin(yaw), v=Math.cos(yaw)
  // 住宅门阶给两侧各留出 40 厘米走线、23.5 厘米身体半径和扶手基座。
  // 街树退界、路缘开口和实际踏面共用这个宽度。
  const width=sheds.has(p.kind)?Math.min(3.8,w*.43):civic.has(p.kind)?2.72:
    p.kind==='shop'||p.kind==='inn'?1.55:old?1.288:1.508
  const face=p.kind==='church'?d*.303+1.87+.407:
    d*.5+(old||sheds.has(p.kind)||p.kind==='townhall'?.02:p.kind==='school'?.456:.415)
  const normal:XZ=[u,v]
  return {doorX:p.x+centre*v+face*u,doorZ:p.z-centre*u+face*v,normal,width,plot:p}
}

const curbs=site.roads.flatMap(r=>r.points.slice(1).map(([x,z],i)=>{
  const dx=r.points[i][0]-x,dz=r.points[i][1]-z
  return {x,z,dx,dz,inv:1/(dx*dx+dz*dz),half:r.width*.5}
}))

export function destination(doorX:number,doorZ:number,[u,v]:XZ) {
  let nearest=10.6
  let x=doorX+u*1.43,z=doorZ+v*1.43,run=1.43,half=0
  for(const s of curbs){
    const t=Math.max(0,Math.min(1,((doorX-s.x)*s.dx+(doorZ-s.z)*s.dz)*s.inv))
    const dx=s.x+t*s.dx-doorX,dz=s.z+t*s.dz-doorZ
    const length=Math.hypot(dx,dz)
    const remaining=Math.max(.37,length-s.half+.232)
    const alignment=(dx*u+dz*v)/Math.max(.001,length)
    const cost=remaining+3*(1-alignment)
    if(cost>=nearest||alignment<.55)continue
    nearest=cost
    x=doorX+dx*remaining/length
    z=doorZ+dz*remaining/length
    run=remaining
    half=s.half
  }
  return {x,z,run,half,doorX,doorZ}
}

export function approach(p:Parcel,i:number) {
  if(!hasEntrance(p,i)||p.kind==='townhall')return
  const {doorX,doorZ,normal}=portal(p,i)
  return destination(doorX,doorZ,normal)
}
