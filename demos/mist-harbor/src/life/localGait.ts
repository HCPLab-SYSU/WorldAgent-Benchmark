import { MathUtils, Vector3, type SkinnedMesh } from 'three'
import { part, type Models } from '../assets.ts'
import { terrainHeight } from '../terrain.ts'
import type { WalkingSurface } from '../visitor/surface.ts'

type Actor=ReturnType<Models['actor']>

// 独立采样两段原始动作，只有起步和收步的半秒需要第二次采样。
// 暂存混合前的值，避免定格时 Three 省略相同轨道的写入而叠加上次修正。
export function localGait({body,animate}:Actor,mesh:SkinnedMesh,loaded:boolean,support:WalkingSurface['support']) {
  const head=part(body,'Head'),base=head.quaternion.clone()
  const joints=mesh.skeleton.bones.map(bone=>({
    bone,from:bone.quaternion.clone(),start:bone.position.clone(),
    rest:bone.quaternion.clone(),end:bone.position.clone(),
  }))
  const sole:number[]=[],seen=new Set<string>(),point=new Vector3()
  const positions=mesh.geometry.attributes.position
  for(let i=0;i<positions.count;i++)if(positions.getY(i)<.001){
    const key=positions.getX(i)+','+positions.getZ(i)
    if(!seen.has(key)){sole.push(i);seen.add(key)}
  }
  let mixed=false
  function pose(cycles:number,clock:number,weight:number,look:number,nod:number){
    head.quaternion.copy(base)
    if(mixed)for(const j of joints){
      j.bone.position.copy(j.end)
      j.bone.quaternion.copy(j.rest)
    }
    mixed=weight>0&&weight<1
    if(weight>0)animate(loaded?'Carry':'Walk',(cycles%1)*(loaded?34/30:1))
    if(mixed)for(const j of joints){
      j.start.copy(j.bone.position)
      j.from.copy(j.bone.quaternion)
    }
    if(weight<1)animate(loaded?'CarryIdle':'Idle',clock)
    if(mixed)for(const j of joints){
      j.end.copy(j.bone.position)
      j.rest.copy(j.bone.quaternion)
      j.bone.position.lerp(j.start,weight)
      j.bone.quaternion.slerp(j.from,weight)
    }
    base.copy(head.quaternion)
    head.rotateY(look)
    head.rotateZ(nod)
  }
  // 近景按鞋底轮廓逐点取实测路面，保留抬脚和脚趾滚动，跨过坡折时也能贴地。
  function plant(lift:number){
    body.updateMatrixWorld(true)
    let low=Infinity
    for(const i of sole){
      mesh.getVertexPosition(i,point).applyMatrix4(mesh.matrixWorld)
      // 同一只鞋下可能同时有铺石、路缘和排水沟，取实际接触最高处。
      const level=support(point.x,point.z,point.y)
      const bed=Number.isFinite(level)?level:terrainHeight(point.x,point.z)+lift
      low=Math.min(low,point.y-bed)
    }
    // 鱼行街弯道的横坡在脚尖处可高出角色原点约 14 厘米。
    return MathUtils.clamp(-low,-.12,.15)
  }
  return {pose,plant}
}
