import { MathUtils, Vector3 } from 'three'
import { berths, cells, mounts, type XYZ } from './atlas.ts'
import { path } from './route.ts'
import type { ActiveMovement, Frame, Replay } from './replayTypes.ts'

export const roles = ['father','child','medic','engineer','dispatcher','boatswain','skipper','inlet_guard'] as const
export type Role = typeof roles[number]
export const deck:Record<string,XYZ> = {
  boatswain:[-.53,1.20,-.63], skipper:[-.53,1.20,.91],
  father:[-3.91,1.20,-.46], child:[-3.90,1.321,.42], medicine_box:[-1.90,1.20,-.84],
}
const stations: Record<string,Record<string,XYZ>> = {
  pump_control:{engineer:[0,0,-1.27]},
  shelter:{father:[-1.07,0,.2],child:[.06,0,.22],medic:[1.64,0,-.31],medicine_box:[1.56,0,-1.27]},
  wharf:{father:[-.66,0,.41],child:[.58,0,.42],medic:[.97,0,.71]},
  hospital_dock:{father:[0,0,-1.04],child:[0,0,1.06]},
  hospital_court:{father:[-1.63,0,.79],child:[-1.14,0,1.5],medic:[1.25,0,1.35]},
  pharmacy:{medic:[.66,0,.2],skipper:[-.53,0,.17]},
}
const ease = (x:number) => MathUtils.smoothstep(x,0,1)
export function anchor(cell:string,id:string) {
  const pos = id==='evac_boat' ? berths[cell] ?? cells[cell] : cells[cell]
  if (!pos || !Object.hasOwn(cells,cell)) throw new Error('地点没有展示坐标 · '+cell)
  return new Vector3(...pos).add(new Vector3(...(stations[cell]?.[id] ?? [0,0,0] as XYZ)))
}

/** Arc length only interpolates *within* each recorded edge. Even if two
 * sections of boardwalk have very different sizes, their clocks are sacred. */
class Lane {
  readonly points:Vector3[]
  readonly ends:number[]
  readonly length:number
  constructor(p:XYZ[]) {
    this.points=p.map(a=>new Vector3(...a))
    let distance=0
    this.ends=this.points.map((p,i)=> {
      if (i) distance+=p.distanceTo(this.points[i-1])
      return distance
    })
    this.length=distance
  }
  at(d:number) {
    if (d<=0) return this.points[0].clone()
    if (d>=this.length) return this.points.at(-1)!.clone()
    const j=this.ends.findIndex(s=>s>d)
    return this.points[j-1].clone().lerp(this.points[j],(d-this.ends[j-1])/(this.ends[j]-this.ends[j-1]))
  }
}
export interface Pose { position:Vector3; yaw:number; speed:number; distance:number; grade?:number; pace?:number }

export function staging(replay:Replay) {
  const ports = new Map<string,Lane>()
  const offset = (place:string,actor:string) => new Vector3(...(stations[place]?.[actor] ?? [0,0,0] as XYZ))
  for (const id of Object.keys(replay.cells)) anchor(id,'')
  for (const e of Object.values(replay.edges)) {
    for (const [a,b] of [[e.a,e.b],[e.b,e.a]]) ports.set(e.id+' '+a,new Lane(path(e.id,a,b)))
  }
  const opening=replay.sample(0,-1)
  const final=replay.sample(replay.duration)
  if (!opening.items.evac_boat) throw new Error('缺少避难艇的初始位置。请选择雾港轨迹。')
  const validCargo = new Set(['evac_boat','hospital_cabinet',...roles])
  for (const [name,item] of Object.entries(final.items)) {
    if (item.type==='person' && !roles.some(r=>name===r)) throw new Error('没有相应的角色模型 · '+name)
  }
  function check(frame:Frame) {
    const item=frame.items.medicine_box
    if (item?.holder.kind==='item' && !validCargo.has(item.holder.id)) {
      throw new Error('无法定位药箱的持有者 · '+item.holder.id)
    }
    for (const id of roles) {
      const h=frame.items[id]?.holder
      if (h?.kind==='item' && !(h.id==='evac_boat' && Object.hasOwn(deck,id))) {
        throw new Error('记录中的人物位置无法还原 · '+id)
      }
    }
  }
  check(opening)
  for (const e of replay.events) check(replay.sample(e.end,e.index))

  // 把每个人进出站位的曲线计入路程。沿中心线计步会让偏离中心的
  // 人物在最后两米突然加速，甚至在脚还向后蹬时停在门口。
  const walks=new Map<string,Lane>()
  function laneFor(m:ActiveMovement,k:number) {
    const key=m.path[k]+' '+m.cells[k]
    const line=ports.get(key)!
    if (m.mode==='water') return line
    const id=key+' '+m.target_id
    const cached=walks.get(id)
    if (cached) return cached
    const a=offset(m.cells[k],m.target_id),b=offset(m.cells[k+1],m.target_id)
    if (!a.lengthSq()&&!b.lengthSq()) return line
    const span=Math.min(2.22,line.length)
    const knots=new Set(line.ends)
    for(let j=1;j<=24;j++) {
      if (a.lengthSq()) knots.add(span*j/24)
      if (b.lengthSq()) knots.add(line.length-span*j/24)
    }
    const result=new Lane([...knots].sort((x,y)=>x-y).map(d=>line.at(d)
      .addScaledVector(a,1-ease(d/span))
      .addScaledVector(b,1-ease((line.length-d)/span)).toArray()))
    walks.set(id,result)
    return result
  }
  function travelling(m:ActiveMovement):Pose {
    const i=m.segmentIndex
    const lines=m.path.map((_,k)=>laneFor(m,k))
    const lane=lines[i]
    const time=m.segmentEnds[i]-(i ? m.segmentEnds[i-1] : m.start)
    // Ease off the engine when stopping in the chamber and build speed
    // on departure. Preserve the recorded time at each edge boundary.
    const t=m.segmentProgress
    const braking=m.mode==='water'&&m.to_cell==='chamber'&&i===lines.length-1
    const starting=m.mode==='water'&&m.from_cell==='chamber'&&i===0
    let d=lane.length*(braking?t+t*t*(1-t):starting?t*t*(2-t):t)
    let rate=braking?1+2*t-3*t*t:starting?t*(4-3*t):1
    if (m.mode==='walk') {
      // 首尾各匀加减速一小段，中途经过的每个时间切点保持不变。
      const span=Math.min(.2,.17/Math.max(.001,time))
      const a=i===0?span:0,b=i===lines.length-1?span:0
      const cruise=1/(1-(a+b)/2)
      d=lane.length*(t<a?cruise*t*t/(2*a):1-t<b?1-cruise*(1-t)**2/(2*b):cruise*(t-a/2))
      rate=cruise*(t<a?t/a:1-t<b?(1-t)/b:1)
    }
    let travelled=d
    for (let j=0;j<i;j++) travelled+=lines[j].length
    const point=(j:number,at:number)=>lines[j].at(at)
    const around=(x:number) => {
      if (x<0 && i) return point(i-1,lines[i-1].length+x)
      if (x>lane.length && i<lines.length-1) return point(i+1,x-lane.length)
      return point(i,x)
    }
    const radius=m.mode==='water' ? .84 : .52
    const delta=around(d+radius).sub(around(d-radius))
    const position=point(i,d)
    const pose={ position, yaw:Math.atan2(-delta.z,delta.x), speed:rate*lane.length/Math.max(.0001,time),distance:travelled }
    if (m.mode==='water') return pose
    return {...pose,grade:Math.atan2(delta.y,Math.hypot(delta.x,delta.z)),
      pace:lines.reduce((sum,l)=>sum+l.length,0)/m.duration}
  }
  function boat(frame:Frame):Pose {
    const underway=frame.movements.find(m=>m.target_id==='evac_boat')
    if (underway) return travelling(underway)
    const home=frame.items.evac_boat.holder.id
    return {position:anchor(home,'evac_boat'), yaw:home==='hospital_dock' ? -Math.PI/2 : 0,speed:0,distance:0}
  }
  const writes=replay.events.flatMap(event=>event.changes.map(c=>({...c,index:event.index})))
    .sort((a,b)=>a.time-b.time||a.index-b.index)
  function stroke(frame:Frame,key:string,field:string,length:number) {
    const last=writes.findLast(c=>c.target===key && c.path==='state.'+field && c.before!==c.after
      && c.time<=frame.time && c.index<=frame.eventIndex)
    const on=frame.items[key]?.state[field]===true
    if (!last) return Number(on)
    const travel=ease((frame.time-last.time)/length)
    return on ? travel : 1-travel
  }
  function runSeconds(frame:Frame,id:string) {
    let previous=opening.items[id]?.state.running===true, clock=opening.time, seconds=0
    for (const c of writes) {
      if (c.target!==id || c.path!=='state.running' || c.time>frame.time || c.index>frame.eventIndex) continue
      if (previous) seconds+=c.time-clock
      previous=c.after===true
      clock=c.time
    }
    return seconds+(previous ? frame.time-clock : 0)
  }
  const shifts=replay.events.filter(e=>e.action==='lower_water' && e.status==='applied' && e.end>e.start)
  const valves=shifts.filter(e=>e.changes.some(c=>c.target==='lock_water' && c.path==='state.water_level' && c.after===0))
  function valveGrip(time:number) {
    // 手先扶稳再发力，操作间歇放松双臂。设备角度始终取自已提交的事件。
    const gap=shifts.reduce((nearest,e)=>Math.min(nearest,Math.max(e.start-time,time-e.end)),Infinity)
    return 1-ease(gap/.38)
  }
  function wheel(frame:Frame) {
    return valves.reduce((angle,e) => angle-(e.index<=frame.eventIndex ?
      ease((frame.time-e.start)/(e.end-e.start))*Math.PI*2.7 : 0),0)
  }
  function actuators(frame:Frame) {
    const strokeTime=frame.items.flood_gate?.state ? .75 : .51
    return {
      east:stroke(frame,'east_gate','open',strokeTime),
      west:stroke(frame,'west_gate','open',strokeTime),
      flood:stroke(frame,'flood_gate','open',strokeTime),
      gangway:stroke(frame,'evac_boat','gangway',.30),
      westTimer:runSeconds(frame,'west_pump'),eastTimer:runSeconds(frame,'east_pump'),
      handwheel:wheel(frame),
    }
  }
  function trail(frame:Frame) {
    return Array.from({length:16},(_,i)=>boat(i===0 ? frame : replay.sample(Math.max(0,frame.time-.1*i))).position)
  }
  const staticLocations = new Map([...Object.entries(cells), ...Object.entries(mounts)].map(([id,p])=>[id,new Vector3(...p)]))
  function sinceTransfer(frame:Frame,id:string) {
    const last=writes.findLast(c=>c.target===id && c.path==='holder' &&
      c.time<=frame.time && c.index<=frame.eventIndex)
    return last ? {from:(last.before as {id?:string}|null)?.id,age:frame.time-last.time} : undefined
  }
  // 接缝上两脚会分跨两块坡度不同的路板。用两端坡向的均值支撑
  // 停下的人，起步和到达时共用同一支撑面，不受人物转身影响。
  const grades=new Map<string,{sum:Vector3,count:number}>()
  for (const {movements} of replay.events) for (const m of movements) {
    if (m.mode!=='walk'||!m.path.length) continue
    for (const k of [0,m.path.length]) {
      const cell=m.cells[k],key=m.target_id+' '+cell
      const line=ports.get(m.path[k?k-1:0]+' '+cell)!
      const delta=line.at(.52).sub(line.at(0))
      const slope=Math.atan2(delta.y,Math.hypot(delta.x,delta.z))
      const sample=grades.get(key)??{sum:new Vector3(),count:0}
      sample.sum.add(delta.setY(0).normalize().multiplyScalar(slope))
      sample.count++
      grades.set(key,sample)
    }
  }
  function incline(id:string,cell:string) {
    const sample=grades.get(id+' '+cell)
    if (!sample) return
    const {sum,count}=sample
    return {grade:sum.length()/count,yaw:Math.atan2(-sum.z,sum.x)}
  }
  return { boat, travelling, actuators, trail, staticLocations, sinceTransfer, incline, valveGrip }
}
export type Staging = ReturnType<typeof staging>
export type Devices = ReturnType<Staging['actuators']>
