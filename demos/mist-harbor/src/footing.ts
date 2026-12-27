import { Quaternion, SkinnedMesh, Vector3, type Object3D } from 'three'
import { part } from './assets.ts'
import type { WalkingSurface } from './visitor/surface.ts'

// tools/blender/people.py 中 Sit、SitChild 相对站姿的双踝中心偏移，单位为模型米。
export const benchStep={father:.482,child:.422}

// 剧情人物和旅人都使用网格的绑定姿态。脚跟和鞋尖分别受不同骨骼控制。
export function shoeSoles(body:Object3D) {
  const mesh=body.getObjectByProperty('isSkinnedMesh',true) as SkinnedMesh
  const sole=new Map<Object3D,Vector3[]>()
  const {position,skinIndex}=mesh.geometry.attributes
  for (let i=0;i<position.count;i++) {
    if (position.getY(i)>.001) continue
    const j=skinIndex.getX(i),joint=mesh.skeleton.bones[j]
    const samples=sole.get(joint)??[]
    const p=new Vector3().fromBufferAttribute(position,i).applyMatrix4(mesh.skeleton.boneInverses[j])
    if(!samples.some(q=>p.equals(q)))samples.push(p)
    sole.set(joint,samples)
  }
  return sole
}

// 在骨架空间中求解，保留 GLB 的步幅、摆腿、踮脚和两段腿长。
// 只旋转踝关节的目标轨迹，坡度不传给躯干、药箱或角色定位点。
export function footing(body:Object3D,support?:WalkingSurface['support']) {
  const pelvis=part(body,'Pelvis')
  const mesh=body.getObjectByProperty('isSkinnedMesh',true) as SkinnedMesh
  const child=mesh.name==='Role_child'
  const origin=new Vector3()
  const sole=shoeSoles(body)
  const legs=['L','R'].map(side=>{
    const thigh=part(body,'Thigh'+side),shin=part(body,'Shin'+side),foot=part(body,'Foot'+side)
    const toe=part(foot,'Toe'+side), up=new Vector3(), probe=new Vector3()
    const heel=sole.get(foot)??[],tip=sole.get(toe)??[]
    const joints=[thigh,shin,foot].map(bone=>({bone,saved:new Quaternion()}))
    const upper=shin.position.length(),lower=foot.position.length()
    const hip=new Vector3(),ankle=new Vector3(),a=new Vector3(),b=new Vector3()
    const thighQ=new Quaternion(),shinQ=new Quaternion(),footQ=new Quaternion()
    const normal=new Vector3(),axis=new Vector3(),bend=new Vector3(),change=new Quaternion()
    const sign=side==='L'?1:-1
    const bind=mesh.skeleton.boneInverses[mesh.skeleton.bones.findIndex(bone=>bone===foot)]
    const flat=new Quaternion().setFromRotationMatrix(bind).invert().normalize()
      .premultiply(change.setFromAxisAngle(up.set(0,1,0),sign*.135))
    function sample(tilt:Quaternion) {
      for (const {bone,saved} of joints) saved.copy(bone.quaternion)
      thighQ.multiplyQuaternions(pelvis.quaternion,thigh.quaternion)
      shinQ.multiplyQuaternions(thighQ,shin.quaternion)
      footQ.multiplyQuaternions(shinQ,foot.quaternion).premultiply(tilt)
      hip.copy(thigh.position).applyQuaternion(pelvis.quaternion)
      a.copy(shin.position).applyQuaternion(thighQ)
      b.copy(foot.position).applyQuaternion(shinQ)
      ankle.copy(origin).add(hip).add(a).add(b)
    }
    function bench(weight:number) {
      sample(tilt)
      // 人物原点随落座后移。直接在甲板上插值两端的脚印，再换回骨架坐标。
      // 父亲仅略微分开双脚，保持鞋底水平。孩子脚离地后逐渐交回原动画摆动。
      if (child) {
        probe.set(benchStep.child*weight+sign*.021*(1-weight),
          .092+.006*weight-.12*weight*(1-weight),-sign*(.102-.007*weight))
        ankle.lerp(probe,1-weight**3)
      } else {
        ankle.set(benchStep.father*weight+sign*(.059-.002*weight),.092,-sign*(.125+.024*weight))
        footQ.copy(flat)
      }
      solve(weight)
      // GLB 关键帧间的插值和理论脚印有微小误差，让两个端点精确回到源姿态。
      const edge=Math.min(weight,1-weight)
      if (edge<.00001) for (const {bone,saved} of joints) {
        bone.quaternion.normalize().slerp(change.copy(saved).normalize(),1-edge/.00001)
      }
    }
    function target(tilt:Quaternion,surface?:WalkingSurface['support']) {
      sample(tilt)
      // 站姿和迈步姿态插值后，鞋底会短暂穿过地面。只抵消穿入量，
      // 保留跑步时双脚离地的腾空阶段。
      up.set(0,1,0).applyQuaternion(tilt).applyQuaternion(change.copy(footQ).invert())
      let lift=0
      for (const p of heel) lift=Math.max(lift,-ankle.y-up.dot(p))
      for (const p of tip) lift=Math.max(lift,-ankle.y-up.dot(probe.copy(p).applyQuaternion(toe.quaternion).add(toe.position)))
      ankle.y+=lift
      ankle.applyQuaternion(tilt)
      // 在已经倾斜的鞋底上逐点找实际踏面。台阶棱和桥板可高于路径切面，
      // 只把撞入铺装的那只脚抬起，不能牵动上身的握轮和托箱姿势。
      if(surface){
        const scale=body.scale.x, base=body.position
        let rise=0
        for(const row of [heel,tip])for(const p of row){
          probe.copy(p)
          if(row===tip)probe.applyQuaternion(toe.quaternion).add(toe.position)
          probe.applyQuaternion(footQ).add(ankle).multiplyScalar(scale)
            .applyQuaternion(body.quaternion).add(base)
          const delta=surface(probe.x,probe.z,base.y)-probe.y
          if(delta>rise && delta<.13)rise=delta
        }
        ankle.y+=rise/scale
      }
      // 坡下的支撑脚不能拉长小腿。必要时压低重心，让前腿屈膝。
      const dx=ankle.x-hip.x-pelvis.position.x,dz=ankle.z-hip.z-pelvis.position.z
      return ankle.y-hip.y+Math.sqrt(Math.max(0,(upper+lower-.001)**2-dx*dx-dz*dz))
    }
    function solve(seated:number) {
      axis.copy(ankle).sub(pelvis.position).sub(hip)
      const distance=axis.length()
      normal.copy(axis).normalize()
      const projection=(upper*upper-lower*lower+distance*distance)/(2*distance)
      bend.set(1,0,-sign*(.037+(.17-.037)*seated))
      bend.addScaledVector(normal,-normal.dot(bend)).normalize()
        .multiplyScalar(Math.sqrt(Math.max(0,upper*upper-projection*projection)))
        .addScaledVector(normal,projection)
      axis.sub(bend)
      thighQ.premultiply(change.setFromUnitVectors(a.normalize(),bend.normalize()))
      shinQ.premultiply(change.setFromUnitVectors(b.normalize(),axis.normalize()))
      foot.quaternion.copy(shinQ).invert().multiply(footQ)
      shin.quaternion.copy(thighQ).invert().multiply(shinQ)
      thigh.quaternion.copy(pelvis.quaternion).invert().multiply(thighQ)
    }
    function reset() {
      for (const {bone,saved} of joints) bone.quaternion.copy(saved)
    }
    return {target,solve,reset,bench}
  })
  const tilt=new Quaternion(),transition=new Quaternion(),lateral=new Vector3()
  let adjusted=false
  function slope(q:Quaternion,yaw:number,grade:number) {
    const angle=yaw-body.rotation.y
    return q.setFromAxisAngle(lateral.set(Math.sin(angle),0,Math.cos(angle)),grade)
  }
  return {
    // Three 会跳过相邻帧中相同的通道。先还原上次采样，避免重复修正。
    reset() {
      if (!adjusted) return
      pelvis.position.copy(origin)
      for (const leg of legs) leg.reset()
      adjusted=false
    },
    walk(grade:number,yaw:number,blend=0,previous?:{grade:number,yaw:number},surface=support) {
      if (Math.abs(grade)<.0001 && !blend && !surface) return
      slope(tilt,yaw,grade)
      if (blend) tilt.slerp(slope(transition,previous?.yaw??0,previous?.grade??0),blend)
      origin.copy(pelvis.position)
      for (const leg of legs) pelvis.position.y=Math.min(pelvis.position.y,leg.target(tilt,surface))
      for (const leg of legs) leg.solve(0)
      adjusted=true
    },
    bench(weight:number) {
      if (weight<=0 || weight>=1) return
      tilt.identity()
      origin.copy(pelvis.position)
      for (const leg of legs) leg.bench(weight)
      adjusted=true
    },
  }
}
