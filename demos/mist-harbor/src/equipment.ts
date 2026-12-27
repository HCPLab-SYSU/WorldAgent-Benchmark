import type { Object3D, Scene } from 'three'
import { type Models, part, lens } from './assets.ts'
import { mounts } from './atlas.ts'
import { Batch } from './paint.ts'
import type { Devices } from './blocking.ts'
import type { Frame } from './replayTypes.ts'

function gate(root:Object3D) {
  const steel=part(root,'Sluice'), balance=part(root,'Ballast')
  const lifts=part(root,'LiftLines'), returns=part(root,'ReturnLines')
  const north=part(root,'SheaveN'), south=part(root,'SheaveS')
  const signal=lens(root,'GateLights')
  return (f:number,on:boolean)=>{
    const length=4.8*f
    steel.position.y=-length
    balance.position.y=length
    lifts.scale.y=1+length/5.6
    returns.scale.y=1-length/5.6
    north.rotation.x=length/.92
    south.rotation.x=-length/.92
    // Permission to pass follows the physical end stop, not the first
    // instant of the opening command.
    signal(on && f>=1)
  }
}

// Numbered enamel plates face both approaches, clear of the sliding leaf.
function approachMarks(east:boolean) {
  const b=new Batch()
  const tint=east?0x22656a:0x9d492b
  for(const z of [-9.19,9.19])for(const face of [-1,1]){
    b.at(face*.974,6.36,z,face*Math.PI/2,()=>{
      for(const h of [-.925,.925])b.box(0,h,-.13,1.22,.11,.31,0x37353a)
      b.box(0,0,0,1.39,1.92,.092,0xe1c791)
      b.box(0,0,.047,1.265,1.79,.02,tint)
      for(const u of [-.544,.544])for(const v of [-.807,.807])
        b.tube([u,v,.055],[u,v,.08],.035,0x453632,.035,6)
      const stroke=(x:number,y:number,u:number,v:number)=>
        b.beam([x,y,.07],[u,v,.07],.105,0xf9e9be)
      if(east){
        stroke(-.34,.31,-.17,.52)
        stroke(-.2,.52,.18,.52)
        stroke(.15,.52,.32,.36)
        stroke(.32,.39,.32,.16)
        stroke(.34,.19,-.33,-.49)
        stroke(-.36,-.51,.37,-.51)
      }else{
        stroke(-.24,.3,.02,.53)
        stroke(.02,.55,.02,-.52)
        stroke(-.27,-.52,.3,-.52)
      }
    })
  }
  return b.mesh(east?'Outer Bay Gate · 2':'Inner Harbor Gate · 1')
}
export function install(scene:Scene,asset:Models) {
  const console=asset.machine('Console')
  console.position.set(...mounts.console)
  const wheel=part(console,'Handwheel')
  scene.add(console)
  const flood=asset.machine('Gate')
  flood.position.set(...mounts.flood_gate)
  flood.rotation.y=Math.PI/2
  flood.scale.z=12/15.6
  scene.add(flood)
  const inlet=gate(flood)
  const update=(['east','west'] as const).map(side=>{
    const east=side==='east'
    const sluice=asset.machine('Gate'), motor=asset.machine('Pump')
    const gateId=side+'_gate', pumpId=side+'_pump'
    sluice.position.set(...mounts[gateId])
    sluice.add(approachMarks(east))
    motor.position.set(...mounts[pumpId])
    scene.add(sluice,motor)
    const raise=gate(sluice)
    const flywheel=part(motor,'Flywheel')
    const filter=part(motor,'ScreenDirt')
    const tag=part(motor,'ServiceTag')
    const lamp=lens(motor,'RunLamp')
    const pilot=lens(console,east ? 'EastPilot':'WestPilot')
    const lever=part(console,east ? 'EastSwitch':'WestSwitch')
    return (frame: Frame,d:Devices)=>{
      const g=frame.items[gateId],p=frame.items[pumpId]
      sluice.visible=!!g && (east || !!frame.items.flood_gate)
      motor.visible=!!p
      raise(east ? d.east : d.west, g?.state.open===true)
      pilot(p?.state.running===true,true)
      lever.rotation.x=p?.state.running===true ? -.87 : 0
      lamp(p?.state.running===true,true)
      flywheel.rotation.z=east ? -d.eastTimer*18.6 : d.westTimer*16.2
      filter.visible=p?.state.clean===false
      tag.visible=p?.state.maintenance==='completed_with_tag'
    }
  })
  return (frame:Frame,d:Devices)=>{
    // Historical replays used west_gate for the headrace itself.
    const {flood_gate,west_gate}=frame.items
    flood.visible=!!(flood_gate??west_gate)
    inlet(flood_gate?d.flood:d.west,(flood_gate??west_gate)?.state.open===true)
    wheel.rotation.z=-d.handwheel
    for (const set of update) set(frame,d)
  }
}
