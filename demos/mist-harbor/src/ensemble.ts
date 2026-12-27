import { MathUtils, Quaternion, Scene, Vector3 } from 'three'
import { medicineCase } from './medicine.ts'
import type { Models } from './assets.ts'
import { anchor, deck, roles, type Role, type Staging, type Devices } from './blocking.ts'
import { mounts } from './atlas.ts'
import type { Frame } from './replayTypes.ts'
import { lockLift, swellAt } from './weather/current.ts'
import { lockLevel } from './lockLevel.ts'
import { Batch } from './paint.ts'
import { footing } from './footing.ts'
import { crossing, gangwayFloor } from './boarding.ts'
import type { WalkingSurface } from './visitor/surface.ts'

function facing(id:Role,cell:string) {
  switch (cell) {
    case 'pump_control': case 'east_pump_room': case 'west_pump_room': return Math.PI/2
    case 'control':return -1.57
    case 'shelter':return id==='medic'?2.36:id==='child'?2.1:.67
    case 'hospital_court':return id==='medic'?3.03:id==='father'?.56:1.17
    case 'hospital_dock':return id==='child'?2.52:-2.64
    case 'pharmacy':return id==='medic'?-2.08:-1.22
    case 'tide_monitor':return -.58
    default:return 1.58
  }
}

export function ensemble(scene:Scene,models: Models,support?:WalkingSurface['support']) {
  const {boat,partOfBoat}=models
  const ramp=partOfBoat('Gangway'), helm=partOfBoat('Helm')
  const east=partOfBoat('LeverEast'), west=partOfBoat('LeverWest')
  const switchgear=new Batch()
  switchgear.tube([.09,1.88,-.605],[.09,1.907,-.605],.081,0xc79e52,.078,12)
  switchgear.tube([.09,1.907,-.605],[.09,1.954,-.605],.054,0xb03720,.063,12)
  const emergency=switchgear.mesh('North flood gate · emergency switch')
  boat.add(emergency)
  const {box,seal,receipt}=medicineCase()
  const cast=roles.map((id,i)=>{
    const person=models.actor(id)
    person.body.scale.setScalar(id==='child' ? .73 : 1)
    scene.add(person.body)
    const passage=id==='child'||id==='father'?{
      on:crossing(id,person.body.scale.x,true,facing(id,'wharf')),
      off:crossing(id,person.body.scale.x,false,facing(id,'hospital_dock')),
    }:undefined
    return {id,phase:i*.397,legs:footing(person.body,support),passage,...person}
  })
  const tracked=new Map<string,Vector3>()
  function record(key:string,point:Vector3) {
    const val=tracked.get(key) ?? new Vector3()
    tracked.set(key,val.copy(point))
  }
  const point=new Vector3(),quat=new Quaternion()
  const locate=(id:string)=>tracked.get(id)
  scene.add(boat,box)
  function update(frame:Frame,stage:Staging,settings:Devices) {
    const {items,time,movements}=frame
    emergency.visible=!!items.flood_gate
    const pose=stage.boat(frame)
    const {x,z}=pose.position
    const water=lockLevel(frame)
    const free=(items.evac_boat.state.moored ? 0:1)*(1-settings.gangway)
    const level=lockLift(x,z,water,settings.east,!items.flood_gate)
    const lift=swellAt(x,z,time)
    const roll=(swellAt(x,z+1.74,time)-swellAt(x,z-1.74,time))/3.48
    const pitch=(swellAt(x+3.75,z,time)-swellAt(x-3.75,z,time))/7.5
    const yaw=pose.yaw
    boat.position.set(x,level+lift*free,z)
    const rollLocal=roll*Math.cos(yaw)+pitch*Math.sin(yaw)
    const pitchLocal=pitch*Math.cos(yaw)-roll*Math.sin(yaw)
    boat.rotation.set(-rollLocal*free,yaw,(pitchLocal+.013*MathUtils.clamp(pose.speed/11,0,1))*free,'YXZ')
    ramp.rotation.x=-(1-settings.gangway)*Math.PI/2
    helm.rotation.x=.23*Math.sin(yaw)
    west.rotation.z=.4-.8*settings.west
    east.rotation.z=.4-.8*settings.east
    boat.updateMatrixWorld(true)
    for (const [id,p] of stage.staticLocations) record(id,p)
    record('evac_boat',boat.position)
    const cargo=items.medicine_box
    const release=stage.sinceTransfer(frame,'medicine_box')
    for (const {id,body,animate,phase,legs,passage} of cast) {
      legs.reset()
      const item=items[id]
      body.visible=!!item
      if (!item) { tracked.delete(id); continue }
      const place=item.holder.id
      const motion=movements.find(m=>m.target_id===id)
      const ship=items.evac_boat
      const transfer=passage&&!motion&&ship.state.moored?stage.sinceTransfer(frame,id):undefined
      const step=passage&&transfer&&(
        place==='evac_boat'&&transfer.from==='wharf'&&ship.holder.id==='wharf'?passage.on(transfer.age):
        place==='hospital_dock'&&transfer.from==='evac_boat'&&ship.holder.id==='hospital_dock'?passage.off(transfer.age):undefined)
      const parent=step||place==='evac_boat'?boat:scene
      if (body.parent!==parent) parent.add(body)
      const carrying=cargo?.holder.id===id
      const grip=id==='engineer'&&!carrying ? stage.valveGrip(time) : 0
      const rest=(cell:string)=>{
        if (grip && cell==='pump_control') return {
          name:'Valve',t:MathUtils.clamp(-settings.handwheel/(2.7*Math.PI),0,.999999),
        }
        return {name:carrying?'CarryIdle':'Idle',t:time+phase}
      }
      if (motion) {
        const {position,yaw,distance,pace=0,grade=0}=stage.travelling(motion)
        body.position.copy(position)
        const cell=motion.progress<.5 ? motion.from_cell : motion.to_cell
        const remaining=Math.min(time-motion.start,motion.end-time)
        const blend=1-MathUtils.smoothstep(remaining,0,Math.min(.18,motion.duration*.45))
        const turn=facing(id,cell)-yaw
        body.rotation.y=yaw+Math.atan2(Math.sin(turn),Math.cos(turn))*blend
        const stride=distance/body.scale.x
        const gait=carrying?'Carry':pace/body.scale.x>12?'Run':'Walk'
        const cycle=carrying?34/30/1.2:gait==='Run'?.70/2.48:1/1.42
        animate(gait,stride*cycle,0,blend>0?{...rest(cell),weight:blend}:undefined)
        legs.walk(grade,yaw,blend,blend?stage.incline(id,cell):undefined)
      } else if (step) {
        body.position.copy(step.position)
        body.rotation.y=step.yaw
        if (step.seat>0) {
          animate('Idle',time+phase,0,{name:id==='child'?'SitChild':'Sit',t:time+phase,weight:step.seat})
          legs.bench(step.seat)
        } else {
          animate('Walk',step.step,0,{name:'Idle',t:time+phase,weight:1-step.weight})
          legs.walk(0,step.yaw,0,undefined,gangwayFloor)
        }
      } else if (parent===boat) {
        if(carrying && id==='skipper') body.position.set(-2.30,1.20,-.84)
        else body.position.set(...deck[id])
        body.rotation.y=0
        if (carrying) animate('CarryIdle',time)
        else if (id==='skipper') animate('Helm',time)
        else if (id==='boatswain') animate('Levers',settings.west,settings.east)
        else animate(id==='child'?'SitChild':'Sit',time+phase)
      } else {
        body.position.copy(anchor(place,id))
        body.rotation.y=facing(id,place)
        const {name,t}=rest(place)
        const lettingGo=release?.from===id && release.age<.24 && !carrying
        const blend=name==='Valve' && grip<1 ? {name:'Idle',t:time+phase,weight:1-grip}
          : lettingGo ? {name:'CarryIdle',t,weight:1-MathUtils.smoothstep(release.age,0,.24)} : undefined
        animate(name,t,0,blend)
        const ground=stage.incline(id,place)
        if (ground) legs.walk(ground.grade,ground.yaw)
      }
      record(id,body.getWorldPosition(point))
    }
    box.visible=!!cargo
    if (cargo) {
      const owner=cargo.holder.id
      const parent=owner==='evac_boat'?boat:scene
      if (box.parent!==parent) parent.add(box)
      seal.visible=cargo.state.sealed===true
      receipt.visible=cargo.state.accepted===true
      const courier=cast.find(c=>c.id===owner)
      if (courier) {
        // The grip is baked into the carrying rig, not estimated from a cell.
        box.position.copy(courier.socket.getWorldPosition(point))
        box.quaternion.copy(courier.socket.getWorldQuaternion(quat))
      } else {
        if (parent===boat) box.position.set(...deck.medicine_box)
        else if (owner==='hospital_cabinet') box.position.set(...mounts.hospital_cabinet)
        else box.position.copy(anchor(owner,'medicine_box'))
        box.position.y+=.203
        box.rotation.set(0,parent===boat?0:Math.PI/2,0)
      }
      record('medicine_box',box.getWorldPosition(point))
    } else tracked.delete('medicine_box')
    if (!items.cargo_hoist) tracked.delete('cargo_hoist')
    return pose
  }
  return {update,locate}
}
export type Locate=ReturnType<typeof ensemble>['locate']
