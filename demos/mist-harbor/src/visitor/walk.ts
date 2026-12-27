import { MathUtils, Spherical, Vector3, Mesh, PlaneGeometry, ShaderMaterial, type Scene } from 'three'
import type { Local } from '../life/townsfolk.ts'
import type { Models } from '../assets.ts'
import { terrainHeight } from '../terrain.ts'
import { walkingSurface } from './surface.ts'
import { createVisitor } from './model.ts'
import { place as localName } from '../places.ts'
import { cells } from '../atlas.ts'

// Directions are horizontal look vectors. Elevated timber landings need
// a deck datum because terrainHeight correctly returns seabed below them.
export const arrivals = [
  {name:'渔行街',x:-169,z:85.85,dx:-1,dz:.45},
  {name:'钟楼广场',x:-239.3,z:115.3,dx:.018,dz:1},
  {name:'鱼市岸街',x:-211.85,z:80.172,dx:-1,dz:.19},
  {name:'内港码头',x:-48.1,z:14.1,y:cells.wharf[1],dx:.70,dz:-1,pitch:1.258},
  {name:'双泵房',x:-50.94,z:-11.5,y:3.2,dx:1,dz:-.27},
  {name:'高栈道',x:4.9,z:16.8,y:12.3,dx:1,dz:.17},
  {name:'东岬医院',x:59.9,z:24.95,y:3.6,dx:1,dz:.02},
  {name:'北岸船厂',x:-304,z:-90.25,dx:-1,dz:.5},
  {name:'西坡村',x:-660,z:163.26,dx:-1,dz:-.18},
].map(spot=>({...spot,name:localName(spot.name)}))
const {clamp,damp}=MathUtils
const up=new Vector3(0,1,0)
export function createWalk(scene:Scene,assets:Models) {
  const surface=walkingSurface(scene)
  const {body,pose,hello}=createVisitor(scene,assets,surface.support)
  const shadow=new Mesh(new PlaneGeometry(1.12,.86).rotateX(-Math.PI/2),new ShaderMaterial({
    transparent:true,depthWrite:false,polygonOffset:true,polygonOffsetFactor:-2,polygonOffsetUnits:-2,
    vertexShader:'varying vec2 st;void main(){st=uv*2.-1.;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}',
    fragmentShader:'varying vec2 st;void main(){gl_FragColor=vec4(.035,.041,.052,.51*(1.-smoothstep(.014,.98,dot(st,st))));}',
  }))
  shadow.userData.keepMaterial=true
  shadow.position.y=.019
  body.add(shadow)
  const orbit=new Spherical(4.65,1.35,0)
  const at=body.position, target=new Vector3(), eye=new Vector3(), next=new Vector3()
  let ready=false, phase=0, stride=0, length=orbit.radius
  let blocked=false,reset=true,turnRate=0
  const stick={x:0,y:0}

  function place(x:number,z:number,y?:number) {
    // Avoid spawning within an obstacle. Search nearby land, never take a
    // shortcut through the water while the traveller is walking.
    for(let i=0;i<=120;i++) {
      const r=i===0?0:.44*Math.sqrt(i)
      const a=x+r*Math.sin(i*2.4),b=z+r*Math.cos(i*2.4)
      const h=surface.floor(a,b,y??terrainHeight(a,b))
      if(!Number.isFinite(h))continue
      at.set(a,h,b)
      target.copy(at)
      target.y+=1.28
      ready=true
      hello.reset()
      walk.nearby=undefined
      blocked=false
      reset=true
      stride=phase=turnRate=0
      body.rotation.y=orbit.theta+Math.PI
      return true
    }
    return false
  }
  function arrive(i:number) {
    const {x,y,z,dx,dz,pitch}=arrivals[i]
    orbit.set(4.65,pitch??1.35,Math.atan2(-dx,-dz))
    length=orbit.radius
    return place(x,z,y)
  }
  function turn(dx:number,dy:number) {
    orbit.theta-=dx*.005
    orbit.phi=clamp(orbit.phi-dy*.004,.29,1.72)
  }
  function zoom(factor:number) {orbit.radius=clamp(orbit.radius*factor,2.35,9)}
  function tryMove(dx:number,dz:number) {
    const x=at.x+dx,z=at.z+dz
    const height=surface.floor(x,z,at.y)
    if(!Number.isFinite(height))return false
    // 侧移空间耗尽时沿身侧滑过。换落点或跳读后若已经靠得太近，仍准许离开。
    const p=walk.nearby?.position
    if(p&&Math.abs(p.y-height)<1.28){
      const gap=(p.x-x)**2+(p.z-z)**2
      if(gap<.59**2&&gap<(p.x-at.x)**2+(p.z-at.z)**2)return false
    }
    at.set(x,height,z)
    return true
  }
  function update(realDt:number,keys:Set<string>) {
    if(!ready)arrive(0)
    const dt=clamp(realDt,0,.085)
    const sign=(a:string,b:string)=>Number(keys.has(a))-Number(keys.has(b))
    orbit.theta+=dt*1.97*sign('KeyQ','KeyE')
    const u=sign('KeyD','KeyA')+stick.x, v=sign('KeyS','KeyW')+stick.y
    const sprint=keys.has('ShiftLeft')||keys.has('ShiftRight')||Math.hypot(stick.x,stick.y)>.9
    const c=Math.cos(orbit.theta),s=Math.sin(orbit.theta)
    const xDir=u*c+v*s,zDir=v*c-u*s,input=Math.hypot(u,v)
    // 身后换向时先迈短步，仍从第一帧起沿按键方向移动，侧移不减速。
    const facing=input?(xDir*Math.sin(body.rotation.y)+zDir*Math.cos(body.rotation.y))/input:0
    const step=1-.55*MathUtils.smoothstep(-facing,0,1)
    const d=(sprint?4.52:1.94)*step*dt/Math.max(1,input)
    const dx=xDir*d, dz=zDir*d
    const distance=Math.hypot(dx,dz)
    const steps=Math.ceil(distance/.084)
    const x0=at.x,z0=at.z
    for(let i=0;i<steps;i++) {
      const x=dx/steps,z=dz/steps
      if(tryMove(x,z))continue
      // Test the larger tangential component first to slide along a wall.
      const horizontal=Math.abs(x)>Math.abs(z)
      if(horizontal && Math.abs(x)>.0001 && tryMove(x,0))continue
      if(Math.abs(z)>.0001 && tryMove(0,z))continue
      if(!horizontal && Math.abs(x)>.0001 && tryMove(x,0))continue
      break
    }
    const moved=Math.hypot(at.x-x0,at.z-z0)
    blocked=distance>.001&&moved<distance*.1
    phase+=dt
    if(moved>.00005) {
      const yaw=Math.atan2(at.x-x0,at.z-z0)
      const angle=yaw-body.rotation.y
      const delta=Math.atan2(Math.sin(angle),Math.cos(angle))
      // 换向时逐步加快转身。反打时不带入原方向的角速度，松键立即停。
      const limit=Math.min(14,Math.max(0,Math.sign(delta)*turnRate)+200*dt)
      turnRate=clamp(delta*(1-Math.exp(-19*dt))/dt,-limit,limit)
      body.rotation.y+=turnRate*dt
      // 步幅是按缩放后的鞋底后移距离测出的。贴墙侧滑时按实际移速选步态。
      const running=sprint&&moved>2.7*dt
      stride=(stride+moved/(running?2.3808:1.3632))%1
      pose(running?'Run':'Walk',stride*(running?.7:1),dt,reset,realDt)
    } else {
      turnRate=0
      pose('Idle',phase,dt,reset,realDt)
    }
    reset=false
    target.set(at.x,damp(target.y,at.y+1.28,16,dt),at.z)
    const sx=surface.support(at.x+.22,at.z,at.y)-surface.support(at.x-.22,at.z,at.y)
    const sz=surface.support(at.x,at.z+.22,at.y)-surface.support(at.x,at.z-.22,at.y)
    const normal=Math.abs(sx)+Math.abs(sz)<.42 ? next.set(-sx,.44,-sz).normalize():next.set(0,1,0)
    shadow.quaternion.setFromUnitVectors(up,normal.applyAxisAngle(up,-body.rotation.y))
    next.setFromSpherical(orbit).add(target)
    const reach=surface.boom(target,next)
    length=reach<length?reach:damp(length,reach,9,dt)
    eye.copy(next).sub(target).setLength(length).add(target)
    eye.y=Math.max(eye.y,terrainHeight(eye.x,eye.z)+.21)
    // Backing the camera into masonry must not fill the frame with the
    // inside of the pack. Restore it on the way out of the obstruction.
    body.visible=length>.91
    let nearest=arrivals[0],min=Infinity
    for(const a of arrivals) {
      const dist=(a.x-at.x)**2+(a.z-at.z)**2
      if(dist<min){min=dist;nearest=a}
    }
    return {name:min>135**2?localName('岛上小径'):nearest.name,eye,aim:target,fov:49}
  }
  function viewpoint(){return [...at.toArray(),orbit.radius,orbit.phi,orbit.theta]}
  function restoreView([x,y,z,r,phi,theta]:number[]){
    if(![x,y,z,r,phi,theta].every(Number.isFinite))return
    orbit.set(clamp(r,2.35,9),clamp(phi,.29,1.72),theta)
    length=orbit.radius
    place(x,z,y)
  }
  let recipient=-1
  function greet() {
    const person=walk.nearby
    if(person&&hello.start(person.position))recipient=person.index
  }
  const walk={body,update,turn,zoom,arrive,place,viewpoint,restoreView,stick,prepare:surface.prepare,
    greet,stopGreeting:hello.reset,get greeting(){return hello.active},
    get reply(){return hello.active?{index:recipient,elapsed:hello.elapsed}:undefined},
    support:surface.support,floor:surface.floor,nearby:undefined as Local|undefined,get blocked(){return blocked}}
  return walk
}
export type Walk=ReturnType<typeof createWalk>
