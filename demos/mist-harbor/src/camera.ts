import { MathUtils, PerspectiveCamera, Spherical, Vector3 } from 'three'
import { direct, focus, landmarks, type Shot } from './director.ts'
import type { Locate } from './ensemble.ts'
import type { Frame, Replay } from './replayTypes.ts'
import { ground, terrainHeight } from './terrain.ts'
import { lockLift } from './weather/current.ts'
import { lockLevel } from './lockLevel.ts'
import type { Walk } from './visitor/walk.ts'

const {clamp}=MathUtils
const up=new Vector3(0,1,0)
export type CameraMode='free'|'orbit'|'cinematic'|'follow'|'event'|'walk'
export class Camera {
  readonly view=new PerspectiveCamera(40,1,.035,2600)
  readonly target=new Vector3()
  private orbit=new Spherical()
  private points=new Map<number,{x:number;y:number}>()
  private keys=new Set<string>()
  private fov=40
  private level=0
  private opening=0
  private clearance=1.4
  private lastTracked=''
  private director:ReturnType<typeof direct>
  private readonly locate:Locate
  private readonly dirty:()=>void
  private current:CameraMode='cinematic'
  get mode():CameraMode {return this.current}
  get free(){return this.mode!=='cinematic'}
  tracking=''
  label=''
  private readonly walk:Walk
  constructor(canvas:HTMLCanvasElement,film:Replay,locate:Locate,redraw:()=>void,walk:Walk) {
    this.walk=walk
    this.director=direct(film)
    this.locate=locate
    this.dirty=redraw
    const pinch=()=>{
      const [a,b]=this.points.values()
      return b ? Math.hypot(a.x-b.x,a.y-b.y):0
    }
    canvas.oncontextmenu=e=>e.preventDefault()
    canvas.addEventListener('pointerdown',e=>{
      canvas.focus({preventScroll:true})
      canvas.setPointerCapture(e.pointerId)
      this.points.set(e.pointerId,{x:e.clientX,y:e.clientY})
    })
    canvas.addEventListener('pointermove',e=>{
      const p=this.points.get(e.pointerId)
      if (!p) return
      const dx=e.clientX-p.x,dy=e.clientY-p.y, distance=pinch()
      if (!dx && !dy) return
      if(this.mode==='walk'){
        p.x=e.clientX
        p.y=e.clientY
        if(distance>0)walk.zoom(distance/Math.max(1,pinch()))
        else walk.turn(dx,dy)
        redraw()
        return
      }
      const translating=!!(e.buttons&6)||e.shiftKey
      if(this.mode!=='follow'||translating)this.detach()
      p.x=e.clientX
      p.y=e.clientY
      if (distance>0) this.zoom(distance/Math.max(1,pinch()))
      if (translating || (this.points.size>1&&this.mode!=='follow')) {
        const scale=2*this.orbit.radius*Math.tan(this.view.fov*Math.PI/360)/canvas.clientHeight
        this.pan(-dx*scale,dy*scale)
      } else if(this.points.size===1) {
        this.orbit.theta-=dx*.0056
        this.orbit.phi=clamp(this.orbit.phi-dy*.005,.009,1.553)
      }
      redraw()
    })
    for(const type of ['pointerup','pointercancel','lostpointercapture'] as const) {
      canvas.addEventListener(type,e=>this.points.delete(e.pointerId))
    }
    canvas.addEventListener('wheel',e=>{
      e.preventDefault()
      if(this.mode==='walk'){walk.zoom(Math.exp(clamp(e.deltaY*.0014,-.6,.6)));redraw();return}
      if(this.mode!=='follow')this.detach()
      this.zoom(Math.exp(clamp(e.deltaY*(e.deltaMode===1?.04:.0014),-.64,.64)))
      redraw()
    },{passive:false})
    canvas.addEventListener('dblclick',e=>{
      if(this.mode==='walk')return
      const rect=canvas.getBoundingClientRect()
      const x=(e.clientX-rect.left)/rect.width*2-1,y=1-(e.clientY-rect.top)/rect.height*2
      this.visit(x,y,rect.width,rect.height)
    })
    window.addEventListener('keydown',e=>{
      if (e.altKey||e.ctrlKey||e.metaKey||e.target instanceof HTMLSelectElement||document.querySelector('dialog[open]'))return
      if(this.mode==='walk'&&e.code.startsWith('Shift')){this.keys.add(e.code);return}
      if (!['KeyW','KeyA','KeyS','KeyD','KeyQ','KeyE'].includes(e.code))return
      e.preventDefault()
      if(this.mode!=='walk')this.detach()
      this.keys.add(e.code)
      redraw()
    })
    window.addEventListener('keyup',e=>this.keys.delete(e.code))
    window.addEventListener('blur',()=>{this.stopInput();this.points.clear()})
  }
  stopInput(){
    this.keys.clear()
    this.walk.stick.x=this.walk.stick.y=0
  }
  private surface(x:number,z:number) {
    return Math.max(terrainHeight(x,z),lockLift(x,z,this.level,this.opening))
  }
  // Pick a moving subject in screen space or intersect the surveyed
  // surface. This never issues a movement or selection to the simulation.
  private visit(x:number,y:number,w:number,h:number) {
    const camera=this.view, origin=camera.position
    const ray=new Vector3(x,y,.5).unproject(camera).sub(origin).normalize()
    const point=new Vector3()
    const above=(distance:number)=>{
      point.copy(origin).addScaledVector(ray,distance)
      return point.y-this.surface(point.x,point.z)
    }
    let lo=0,hi=.25
    while(hi<camera.far&&above(hi)>0) {
      lo=hi
      hi+=clamp(hi*.008,.22,3)
    }
    const hit=hi<camera.far
    if(hit)for(let i=0;i<10;i++){
      const mid=(lo+hi)*.5
      if(above(mid)>0)lo=mid
      else hi=mid
    }
    let nearest=1,track=''
    for(const id of ['medic','engineer','father','child','boatswain','skipper','dispatcher','inlet_guard','evac_boat']){
      const p=this.locate(id)
      if(!p)continue
      const boat=id==='evac_boat'
      point.copy(p).y+=boat?1.45:id==='child'?.64:.92
      const d=point.distanceTo(origin)
      if(d>hi+(boat?6:1.4))continue
      point.project(camera)
      if(Math.abs(point.z)>1)continue
      const px=h*camera.projectionMatrix.elements[5]/(2*Math.max(.1,d))
      const gap=Math.hypot((point.x-x)*w,(point.y-y)*h)*.5
      const score=gap/clamp(px*(boat?2.5:.84),10,94)+(boat?.28:0)
      if(score<nearest){nearest=score;track=id}
    }
    if(track)this.observe(track)
    else if(hit){
      point.copy(origin).addScaledVector(ray,hi)
      this.point(point.x,point.z,clamp(hi*.42,6,76))
    }
  }
  private pan(x:number,z:number) {
    const right=new Vector3(Math.cos(this.orbit.theta),0,-Math.sin(this.orbit.theta))
    this.tracking=''
    this.label='自由观察'
    this.target.addScaledVector(right,x).addScaledVector(right.cross(up),z)
    this.target.x=clamp(this.target.x,-1070,240)
    this.target.z=clamp(this.target.z,-475,460)
    this.target.y=this.surface(this.target.x,this.target.z)+this.clearance
  }
  private zoom(factor:number) {this.orbit.radius=clamp(this.orbit.radius*factor,.74,1600)}
  private detach() {
    if (this.mode!=='free') {
      this.orbit.setFromVector3(this.view.position.clone().sub(this.target))
      this.clearance=clamp(this.target.y-this.surface(this.target.x,this.target.z),.55,245)
    }
    this.current='free'
    this.tracking=''
    this.label='自由观察'
  }
  private apply(s:Shot) {
    this.label=s.name
    this.view.position.copy(s.eye)
    this.target.copy(s.aim)
    this.fov=s.fov
  }
  observe(id='') {
    this.stopInput()
    if (id) {
      this.lastTracked=''
      const pose=focus(id,this.locate)
      this.apply(pose)
      this.orbit.setFromVector3(pose.eye.sub(pose.aim))
      this.tracking=!Object.hasOwn(landmarks,id)&&this.locate(id)?id:''
      this.current=this.tracking?'follow':'free'
    } else this.detach()
    this.dirty()
  }
  setMode(mode:CameraMode,id?:string) {
    this.stopInput()
    this.tracking=''
    if(mode==='free') this.detach()
    else if(mode==='follow') {
      this.lastTracked=''
      this.tracking=id && this.locate(id) && !Object.hasOwn(landmarks,id)?id:'evac_boat'
      this.current=mode
    } else if(mode==='orbit') {
      // Circle the whole island from the viewer's current bearing. Limit
      // the angular speed independently of playback speed and direction.
      const {x,z}=this.view.position
      this.target.set(-419,1,1)
      this.orbit.set(1430,.68,Math.atan2(x-this.target.x,z-this.target.z))
      this.label='全岛巡游'
      this.fov=54
      this.current=mode
    } else this.current=mode
    this.dirty()
  }
  point(x:number,z:number,radius=45) {
    this.keys.clear()
    this.detach()
    const h=this.surface(x,z)
    this.clearance=1.4
    this.target.set(x,h+this.clearance,z)
    this.orbit.set(radius,radius<20?1.24:.72,this.orbit.theta)
    this.fov=46
    this.dirty()
  }
  resume(film?:Replay) {
    if(film) this.director=direct(film)
    this.setMode('cinematic')
  }
  get moving(){return this.mode==='orbit'||this.mode==='walk'||this.keys.size!==0}
  get resting(){return this.mode==='walk'&&!this.keys.size&&!this.points.size&&this.walk.stick.x===0&&this.walk.stick.y===0}
  update(frame:Frame,dt:number,individual:boolean,opening:number) {
    this.level=lockLevel(frame)
    this.opening=opening
    this.walk.body.visible=this.mode==='walk'
    if(this.mode==='walk')this.apply(this.walk.update(dt,this.keys))
    else if (this.mode==='cinematic'||this.mode==='event')
      this.apply(this.director(frame,this.locate,individual,this.mode==='event'))
    else {
      if(this.mode==='orbit')this.orbit.theta+=Math.min(.1,dt)*.045
      if(this.mode==='follow') {
        const id=this.locate(this.tracking)?this.tracking:'evac_boat'
        const pose=focus(id,this.locate)
        this.label=pose.name
        this.target.copy(pose.aim)
        if(this.lastTracked!==id) {
          this.fov=pose.fov
          this.orbit.setFromVector3(pose.eye.sub(pose.aim))
          this.lastTracked=id
        }
      }
      if(this.keys.size) {
        const sign=(a:string,b:string)=>Number(this.keys.has('Key'+a))-Number(this.keys.has('Key'+b))
        const d=clamp(this.orbit.radius*.69,1.6,182)*Math.min(.087,dt)
        this.clearance=clamp(this.clearance+d*.8*sign('E','Q'),.45,245)
        this.pan(d*sign('D','A'),d*sign('S','W'))
      }
      const p=this.view.position.setFromSpherical(this.orbit).add(this.target)
      p.y=Math.max(p.y,ground(p.x,p.z)+.39,lockLift(p.x,p.z,this.level,opening)+.35)
    }
    this.view.near=clamp(this.view.position.distanceTo(this.target)*.0017,.041,1.5)
    this.view.fov=360*Math.atan(Math.tan(Math.PI*this.fov/360)*clamp(1.41/this.view.aspect,1,1.82))/Math.PI
    this.view.lookAt(this.target)
    this.view.updateProjectionMatrix()
    this.view.updateMatrixWorld(true)
  }
}
