import { MathUtils, Matrix4, Quaternion, Vector3, type Object3D } from 'three'
import { part } from '../assets.ts'

const {smoothstep,damp}=MathUtils
const duration=1.68

export function greeting(body:Object3D,rig:Object3D) {
  const head=part(rig,'Head'), shoulder=part(rig,'ClavicleR'), arm=part(rig,'ArmR')
  const forearm=part(rig,'ForearmR'), hand=part(rig,'HandR'), fingers=part(rig,'FingersR')
  // 在旅人绑定姿势中，-X 向右，+Z 向前。骨骼的 +Y 沿手臂，+Z 指向掌心外侧。
  // 由肘与腕的方向确定屈肘平面，再转回锁骨空间，让手势随胸口呼吸、转身。
  const upper=new Vector3(-.74,-.255,.625).normalize(), lower=new Vector3(.13,.98,.09).normalize()
  const normal=new Vector3().crossVectors(lower,upper).normalize()
  const basis=new Matrix4().makeBasis(new Vector3().crossVectors(upper,normal),upper,normal)
  const raised=shoulder.getWorldQuaternion(new Quaternion()).invert()
    .multiply(new Quaternion().setFromRotationMatrix(basis))
  const flex=upper.angleTo(lower)
  const x=new Vector3(1,0,0),y=new Vector3(0,1,0),z=new Vector3(0,0,1)
  const target=new Quaternion(),twist=new Quaternion()
  let time=duration, sprint=Infinity, look=0, person:Vector3|undefined
  function start(position?:Vector3) {
    if(time<duration)return false
    time=look=0
    sprint=Infinity
    person=position
    return true
  }
  function reset() {
    time=duration
    person=undefined
  }
  function apply(dt:number,running:boolean) {
    if(time>=duration)return
    if(running&&sprint===Infinity)sprint=time
    // 很慢的软件渲染可能一帧就跨过整个招呼。至少呈现一次举手姿势，再收手。
    const next=time+Math.max(0,dt)
    time=time<.62&&next>1.08?.78:next
    if(time>=duration){reset();return}
    if(person){
      const angle=Math.atan2(person.x-body.position.x,person.z-body.position.z)-body.rotation.y
      look=damp(look,.62*Math.sin(angle),12,dt)
    }
    // 先转头，轻点一下。跑起来时收回右臂，即使马上停下也不再抬起。
    const focus=smoothstep(time,0,.27)*(1-smoothstep(time,1.01,1.62))
    const nod=smoothstep(time,.14,.46)*(1-smoothstep(time,.46,.84))
    head.rotateY(look*focus).rotateZ(-.167*nod)
    const t=Math.min(time,sprint)
    // 冲刺时只停下挥手节奏。收手继续按原时间淡出，避免在招呼结束时突然落臂。
    const weight=smoothstep(t,.045,.62)*(1-smoothstep(time,1.08,duration))
      *(1-smoothstep(time-sprint,0,.38))
    if(!weight)return
    // 肘部带动前臂，手腕略滞后，第二次摆动减弱后松手。
    const wave=(delay:number)=>Math.sin((t-.62-delay)*10.2)*(.98-.46*smoothstep(t,.76,1.3))
    shoulder.rotateX(.082*weight)
    arm.quaternion.slerp(target.copy(raised).multiply(twist.setFromAxisAngle(y,.16*wave(0))),weight)
    forearm.quaternion.slerp(target.setFromAxisAngle(z,-flex).multiply(twist.setFromAxisAngle(y,-.63)),weight)
    hand.quaternion.slerp(target.setFromAxisAngle(z,.24*wave(.069)),weight)
    fingers.quaternion.slerp(target.setFromAxisAngle(x,-.10),weight)
  }
  return {start,reset,apply,get active(){return time<duration},get elapsed(){return time}}
}
