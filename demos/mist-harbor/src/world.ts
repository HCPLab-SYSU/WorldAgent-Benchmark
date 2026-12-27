import { en } from './locale.ts'
import * as T from 'three'
import { createWaterworks } from './waterworks.ts'
import { createLife } from './life.ts'
import { townsfolk } from './life/townsfolk.ts'
import { createWalk } from './visitor/walk.ts'
import { Camera } from './camera.ts'
import { models } from './assets.ts'
import { signalHouse, birds } from './watch.ts'
import { install } from './equipment.ts'
import { ensemble } from './ensemble.ts'
import { paintScene, sunDirection } from './paint.ts'
import { createTerrain, shore } from './terrain.ts'
import { createPaths } from './paths.ts'
import { createWaterfront } from './waterfront.ts'
import { createBuildings } from './buildings.ts'
import { createWeather } from './weather.ts'
import { printPass } from './weather/print.ts'
import { roles, staging, type Staging } from './blocking.ts'
import type { Frame, Replay } from './replayTypes.ts'
import LandWorker from './terrain/land.worker.ts?worker&inline'
import type { SitePacket } from './terrain/packet.ts'
import { drawQueue } from './drawQueue.ts'
import { trimDistricts } from './visibility.ts'

function prepareIsland() {
  return new Promise<SitePacket|undefined>(resolve=>{
    // Local file viewers can disallow blob workers. Keep the same survey
    // available synchronously in that case, without any network fallback.
    let worker:Worker
    try{worker=new LandWorker()}catch{resolve(undefined);return}
    const finish=(packet?:SitePacket)=>{
      clearTimeout(timer)
      worker.terminate()
      resolve(packet)
    }
    const timer=setTimeout(()=>finish(),20000)
    worker.onmessage=e=>finish(e.data)
    worker.onerror=e=>{e.preventDefault();finish()}
    worker.onmessageerror=()=>finish()
  })
}

function daylight(scene:T.Scene) {
  const key=new T.DirectionalLight(0xfff6e0,2.55)
  key.castShadow=true
  const frustum=key.shadow.camera
  key.shadow.mapSize.set(3072,3072)
  Object.assign(frustum,{near:1,far:354})
  key.shadow.intensity=.8
  key.shadow.bias=-.00034
  scene.add(key,key.target,new T.HemisphereLight(0xd7e3ef,0xb3afad,1.76))
  let radius=-1
  return (view:T.Camera,look:T.Vector3)=>{
    const distance=view.position.distanceTo(look)
    const reach=distance<15 ? 18 : distance<60 ? 56 : distance<175 ? 97 : 149
    if (reach!==radius) {
      radius=reach
      Object.assign(frustum,{left:-reach,right:reach,bottom:-reach,top:reach})
      frustum.updateProjectionMatrix()
      key.shadow.normalBias=.015+reach*.00084
      key.shadow.bias=-.000019-reach*.000004
    }
    const step=2*radius/key.shadow.mapSize.x
    key.target.position.copy(look).divideScalar(step).round().multiplyScalar(step)
    key.position.copy(key.target.position).addScaledVector(sunDirection,177)
  }
}
export type Quality='native'|'auto'|'fine'|'light'
function checkBackend(gl:WebGL2RenderingContext){
  const info=gl.getExtension('WEBGL_debug_renderer_info')
  if(!info||!String(gl.getParameter(info.UNMASKED_RENDERER_WEBGL)).includes('SwiftShader')){
    throw Error((en ? 'SwiftShader was not detected. Use the included CPU launcher to open Mist Harbor.' : '未检测到 SwiftShader，已停止加载。请用随附的 CPU 启动器打开。'))
  }
}
export async function createWorld(canvas:HTMLCanvasElement,film:Replay,dirty:()=>void,progress:(message:string)=>void,software=false) {
  async function checkpoint(label:string){
    progress(label)
    await new Promise(requestAnimationFrame)
    if(!gl||gl.isContextLost())throw Error((en ? 'The graphics connection was lost during startup. Loading stopped.' : '启动时图形连接中断，已停止加载。'))
  }
  // Only the offscreen world is multisampled. The final full-screen
  // triangle has no exposed edges and never needs a second MSAA buffer.
  const gl=canvas.getContext('webgl2',{antialias:false,alpha:false,stencil:false})
  if(!gl)throw Error((en ? 'The scene requires WebGL 2, which is unavailable in this browser.' : '浏览器未提供 WebGL 2，未开始构建场景。'))
  if(software)checkBackend(gl)
  const queue=drawQueue(gl,software)
  const renderer=new T.WebGLRenderer({canvas,context:gl,antialias:false,alpha:false,stencil:false})
  renderer.outputColorSpace=T.SRGBColorSpace
  renderer.toneMapping=T.NoToneMapping
  renderer.shadowMap.enabled=true
  renderer.shadowMap.autoUpdate=false
  renderer.shadowMap.type=T.PCFSoftShadowMap
  const scene=new T.Scene()
  let stage=staging(film)
  const assets=await models()
  const sun=daylight(scene)
  await checkpoint((en ? 'Mapping the coast and hills' : '测绘岸线与山地'))
  const trees=createTerrain(scene,await prepareIsland())
  await checkpoint((en ? 'Preparing the sea and tides' : '准备海面和潮汐'))
  const weather=createWeather(scene,renderer,shore)
  await checkpoint((en ? 'Laying streets and boardwalks' : '铺设街道与栈桥'))
  const paths=createPaths(scene)
  await checkpoint((en ? 'Setting up the fish market and courtyards' : '布置鱼市和庭院'))
  createWaterworks(scene)
  const streetLife=createLife(scene)
  await checkpoint((en ? 'Building the harbor town' : '建造港镇'))
  const buildings=createBuildings(scene)
  await checkpoint((en ? 'Setting up piers and berths' : '布置码头与泊位'))
  const docks=createWaterfront(scene)
  await checkpoint((en ? 'Preparing people and boats' : '准备人物和船艇'))
  const walk=createWalk(scene,assets)
  const machines=install(scene,assets)
  const players=ensemble(scene,assets,walk.support)
  const residents=townsfolk(scene,assets,walk)
  const light=signalHouse(scene),gulls=birds(scene)
  const camera=new Camera(canvas,film,players.locate,dirty,walk)
  const occupants=Array.from({length:roles.length+1},()=>new T.Vector3(0,-100,0))
  paintScene(scene,occupants)
  trimDistricts(scene)
  const present=printPass(renderer)
  await checkpoint((en ? 'Preparing walking routes' : '准备步行路线'))
  await walk.prepare()
  await checkpoint((en ? 'Compiling lighting shaders' : '编译光照材质'))
  // Match the colour target without drawing any warm-up views. Upload
  // geometry only when a real camera or its shadow pass needs it.
  const warm=new T.WebGLRenderTarget(8,8,{samples:Math.min(4,renderer.capabilities.maxSamples),colorSpace:T.SRGBColorSpace})
  renderer.setRenderTarget(warm)
  const shaders=renderer.compileAsync(scene,camera.view)
  renderer.setRenderTarget(null)
  await shaders
  warm.dispose()
  await checkpoint((en ? 'Preparing the opening shot' : '准备首帧'))
  scene.matrixWorldAutoUpdate=false
  let quality:Quality='native',level=0
  let lastWidth=0,lastHeight=0,lastRatio=0,sizePending=false
  function resize() {
    sizePending=false
    const w=Math.max(1,canvas.clientWidth), h=Math.max(1,canvas.clientHeight)
    // 让 2560 × 1440 的原画质和自适应首档按像素输出。流畅档仍沿用原预算。
    const pixels=quality==='fine'?4200000:quality==='light'?3000000:2560*1440
    const ratio=Math.min((devicePixelRatio||1)*(quality==='fine'?1.25:1),1.8,Math.sqrt(pixels/(w*h)))*[1,.84,.68][level]
    if(w===lastWidth&&h===lastHeight&&ratio===lastRatio)return
    lastWidth=w;lastHeight=h;lastRatio=ratio
    camera.view.aspect=w/h
    renderer.setDrawingBufferSize(w,h,ratio)
    dirty()
  }
  let debt=0,credit=0
  function setQuality(mode:Quality,step=mode==='light'?2:0){
    quality=mode
    level=step
    debt=credit=0
    sizePending=true
    dirty()
  }
  function pace(seconds:number){
    // Only sustained pressure changes the budget. A single shader
    // compile, window resize or chapter cut should never blur the view.
    if(quality!=='auto'||seconds<=0||seconds>.35)return
    debt=seconds>.027?debt+1:Math.max(0,debt-1)
    credit=seconds<.022?credit+1:Math.max(0,credit-8)
    if(level<2&&debt>=20)setQuality('auto',level+1)
    else if(level>0&&credit>=300)setQuality('auto',level-1)
  }
  function load(next:Replay,ready:Staging) {
    film=next
    stage=ready
    camera.resume(next)
  }
  let previous:Frame|undefined
  const lastEye=new T.Vector3(),lastAim=new T.Vector3()
  function restore(){
    if(software)checkBackend(renderer.getContext() as WebGL2RenderingContext)
    previous=undefined
    lastWidth=0
    queue.reset()
    resize()
    scene.traverse(o=>{
      if(o instanceof T.DirectionalLight && o.shadow.map){
        o.shadow.map.dispose()
        o.shadow.map=null
      }
    })
  }
  function prepare(frame:Frame,dt:number,individual:boolean) {
    if(sizePending)resize()
    const gates=stage.actuators(frame)
    const boat=players.update(frame,stage,gates)
    machines(frame,gates)
    light(frame)
    docks.update(frame,assets.boat)
    gulls(frame.time)
    camera.update(frame,dt,individual,gates.east)
    for(let i=0;i<occupants.length;i++){
      const p=i<roles.length?players.locate(roles[i]):camera.mode==='walk'?walk.body.position:undefined
      if(p)occupants[i].copy(p)
      else occupants[i].set(0,-100,0)
    }
    walk.nearby=residents(frame.time,camera.view.position,camera.mode==='walk'?walk.body.position:undefined,walk.reply)
    streetLife(frame.time,camera.view.position)
    docks.workers(frame.time,camera.view.position)
    trees(camera.view)
    paths(camera.view)
    buildings.update(camera.view,camera.target,frame,film)
    sun(camera.view,camera.target)
    // A single transform traversal serves the shared shadows, both water
    // levels and the primary view. A held frame has no moving town lights.
    scene.updateMatrixWorld()
    renderer.shadowMap.needsUpdate=previous!==frame || camera.mode==='walk' ||
      !lastEye.equals(camera.view.position)||!lastAim.equals(camera.target)
    lastEye.copy(camera.view.position);lastAim.copy(camera.target);previous=frame
    weather.update(frame,camera.view,assets.boat,boat.speed,stage.trail(frame),gates.east,quality==='fine',gates.west,gates.flood)
  }
  function render(frame:Frame,dt:number,individual:boolean) {
    prepare(frame,dt,individual)
    present(scene,camera.view,level===2)
  }
  async function firstFrame(frame:Frame,individual:boolean) {
    await checkpoint((en ? 'Rendering shadows and reflections' : '绘制首帧光影与水面倒影'))
    prepare(frame,0,individual)
    await queue.drain()
    await checkpoint((en ? 'Rendering the opening shot' : '绘制首帧场景'))
    present(scene,camera.view,level===2)
    await queue.drain()
  }
  // Coalesce consecutive resize notifications into the next admitted draw.
  const observer=new ResizeObserver(()=>{
    if(canvas.clientWidth!==lastWidth||canvas.clientHeight!==lastHeight){sizePending=true;dirty()}
  })
  observer.observe(canvas)
  resize()
  return {scene,renderer,camera,queue,render,firstFrame,load,locate:players.locate,resize,walk,setQuality,pace,restore,
    get quality(){return quality},get level(){return level}}
}
export type World=Awaited<ReturnType<typeof createWorld>>
