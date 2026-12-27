import { MathUtils } from 'three'

// 单位为米、步行秒和弧度。+X 朝前，往北转为正角。
export type Stop=[x:number,z:number,rest?:number,face?:number]

const {smoothstep}=MathUtils
const turn=(a:number,b:number,k:number)=>a+Math.atan2(Math.sin(b-a),Math.cos(b-a))*k
const ramp=.56
// 对 smoothstep 速度积分。减速段从终点反采，起止点速度恰为零。
function ease(t:number) {
  const u=t/ramp
  return u<1 ? ramp*u*u*u*(1-u*.5) : t-ramp*.5
}

export function circuit(stops:Stop[],pace:number,stride:number) {
  const n=stops.length
  const legs=stops.map(([x,z,rest=0,face],i)=>{
    const [a,b]=stops[(i+1)%n]
    const span=Math.hypot(a-x,b-z)
    return {x,z,rest,face,span,dx:(a-x)/span,dz:(b-z)/span,yaw:Math.atan2(z-b,a-x),
      radius:0,start:0,stop:0,distance:0}
  })
  let duration=0,length=0
  for(const [i,l] of legs.entries()){
    const prior=legs[(i+n-1)%n],next=legs[(i+1)%n]
    l.radius=l.rest?0:Math.min(1.24,.46*prior.span,.46*l.span)
    l.start=duration
    l.distance=length
    duration+=l.rest+l.span/pace+((l.rest?1:0)+(next.rest?1:0))*ramp*.5
    length+=l.span
    l.stop=duration
  }
  // 整圈恰好走整数个双步。回到第一段时继续同一只脚的动作。
  const cycles=Math.round(length/stride)
  const pose={x:0,z:0,yaw:0,weight:0,cycles:0}
  function sample(elapsed:number){
    const t=elapsed%duration
    const i=legs.findIndex(l=>l.stop>t)
    const l=legs[i],prior=legs[(i+n-1)%n],next=legs[(i+1)%n]
    const k=t-l.start-l.rest,left=l.stop-t
    let s=k*pace
    if(l.rest)s=pace*ease(Math.max(0,k))
    if(next.rest&&left<ramp)s=l.span-pace*ease(left)
    pose.x=l.x+l.dx*s
    pose.z=l.z+l.dz*s
    pose.cycles=(l.distance+s)*cycles/length
    pose.weight=Math.min(l.rest?smoothstep(k,0,ramp):1,next.rest?smoothstep(left,0,ramp):1)
    if(k<0){
      const face=l.face??l.yaw
      pose.yaw=turn(l.yaw,face,smoothstep(-k,0,.94))
      if(k+l.rest<.94)pose.yaw=turn(prior.yaw,face,smoothstep(k+l.rest,0,.94))
    }else{
      pose.yaw=l.yaw
      // 在折点两侧使用同一条二次曲线，位置和切线在接缝连续。
      const entering=s<l.radius, radius=entering?l.radius:next.radius
      const d=entering?s:l.span-s
      if(d<radius){
        const a=entering?prior:l,b=entering?l:next
        const f=(radius-d)**2/(4*radius)
        pose.x+=(b.dx-a.dx)*f
        pose.z+=(b.dz-a.dz)*f
        pose.yaw=turn(a.yaw,b.yaw,smoothstep(entering?d:-d,-radius,radius))
      }
    }
    return pose
  }
  return {sample,duration}
}
