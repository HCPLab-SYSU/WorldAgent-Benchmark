import { en } from './locale.ts'
import { Mesh, Object3D, SkinnedMesh, AnimationMixer, LoopOnce, type AnimationAction } from 'three'
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js'
import { clone } from 'three/addons/utils/SkeletonUtils.js'
import type { Role } from './blocking.ts'

export type PoseBlend={name:string,t:number,weight:number}

export function part(object:Object3D, name:string) {
  const child=object.getObjectByName(name)
  if (!child) throw new Error((en ? 'Missing model part · ' : '缺少模型部件 · ')+name)
  return child
}

/** The web build uses independently cached GLBs. The portable file supplies the
 * very same bytes in inert data elements and needs no file-system permissions. */
async function readModel(name:string) {
  const reader=new GLTFLoader()
  const block=document.getElementById('asset-'+name)
  const packed=block?.textContent
  try {
    if (!packed) return await reader.loadAsync('./models/'+name+'.glb')
    // Once parsed, the GLB is owned by Three. Avoid retaining the base64
    // node and a second, full-sized binary string alongside its buffer.
    block?.remove()
    const pad=packed.endsWith('==')?2:packed.endsWith('=')?1:0
    const data=new Uint8Array(packed.length/4*3-pad)
    for(let start=0;start<packed.length;start+=262144){
      const bin=atob(packed.slice(start,start+262144))
      const at=start/4*3
      for(let i=0;i<bin.length;i++)data[at+i]=bin.charCodeAt(i)
    }
    return await reader.parseAsync(data.buffer,'')
  } catch (error) {
    throw new Error(en ? `Could not load ${name}.glb. Open the complete site or the standalone player.` : '读取 '+name+'.glb 失败。请打开完整站点或单文件放映版。',{cause:error})
  }
}

export async function models() {
  const ship=await readModel('launch')
  const building=await readModel('works')
  const people=await readModel('people')
  const boat=ship.scene
  const glass=part(boat,'CabinGlass')
  if (glass instanceof Mesh) {
    glass.material.depthWrite=false
    glass.userData.noShadow=true
  }
  const machine=(name:string)=> part(building.scene,name).clone()
  function actor(id:Role) {
    const body=clone(people.scene)
    const name='Role_'+id
    part(body,name)
    const others:Object3D[]=[]
    body.traverse(o=>{
      if (o.name.startsWith('Role_') && o.name!==name) others.push(o)
      if (o instanceof SkinnedMesh) o.frustumCulled=false
    })
    others.forEach(o=>o.removeFromParent())
    const socket=part(body,'CargoSocket')
    const mixer=new AnimationMixer(body)
    const actions=new Map(people.animations.map(c=>[c.name,mixer.clipAction(c)]))
    const poseName=(id:string)=>actions.has('Idle_'+id) ? 'Idle_'+id : 'Idle'
    let active:AnimationAction[]=[]
    // Direct time sampling also applies to joints and accessories.
    function animate(name:string,t:number,other=0,blend?:PoseBlend) {
      const control=name==='Levers' && actions.has('LeversWest') && actions.has('LeversEast')
      const names=control ? ['LeversWest','LeversEast'] : blend ? [name,blend.name] : [name]
      const live=names.map(clip=>{
        const key=clip==='Idle'||(clip==='Valve'&&!actions.has(clip)) ? poseName(id) : clip
        const action=actions.get(key)
        if (!action) throw new Error((en ? 'Missing character animation · ' : '缺少骨骼动作 · ')+key)
        return action
      })
      // 固定混合顺序，拖动或倒放到同一帧时不依赖上一帧的动作权重。
      if (active.length!==live.length || active.some((action,i)=>action!==live[i])) {
        for (const action of active) action.stop()
        active=[]
      }
      for (const [i,action] of live.entries()) {
        if (!active.includes(action)) {
          if (control) {
            action.setLoop(LoopOnce,1)
            action.clampWhenFinished=true
          }
          action.play()
          action.paused=true
        }
        const length=action.getClip().duration
        const time=i===1 && blend ? blend.t : t
        action.setEffectiveWeight(blend ? (i===0?1-blend.weight:blend.weight) : 1)
        action.time=control ? Math.min(length-.00001,(i===0?t:other)*length) : time%length
      }
      active=live
      mixer.update(0)
    }
    return {body, animate, socket}
  }
  const partOfBoat=(name:string)=>part(boat,name)
  return {boat, actor, machine, partOfBoat}
}
export type Models=Awaited<ReturnType<typeof models>>

/** Lenses on repeated equipment must not share an animated material. */
export function lens(object:Object3D, key:string) {
  const mesh=part(object,key)
  if (!(mesh instanceof Mesh) || Array.isArray(mesh.material)) throw new Error((en ? 'Cannot identify signal lens · ' : '信号镜片无法区分 · ')+key)
  mesh.material=mesh.material.clone()
  return (active:boolean, pilot=false) => {
    const color=active ? 0xbed5a2 : pilot ? 0x503226 : 0xc44920
    mesh.material.color.set(color)
    mesh.material.emissive.set(color)
    mesh.material.emissiveIntensity=active ? 1.55 : pilot ? .08 : 1.04
  }
}
