import * as T from 'three'
import { Batch, shade } from '../paint.ts'
import type { XYZ } from '../atlas.ts'
import { roots, specimen, type Habit } from './botany.ts'

type Sapling = { center:T.Vector3, ground:number, h:number, matrix:T.Matrix4, tint:T.Color, detail?:number, size?:number }
const thresholds=[.036,.139,.438]

/** At chart scale most individual branches are smaller than a pixel.
 * A lobed crest over a darker skirt holds the crown and its windward
 * edge together, even when looking down into a sheltered hollow. */
function silhouette(b:Batch,habit:Habit,source:T.BufferGeometry) {
  const broad=habit==='birch', pine=habit==='pine'
  // 远景沿同一株树的外轮廓取样，保留被风吹偏的树梢和最长侧枝。
  const p=source.attributes.position, dye=source.attributes.color
  const low:XYZ=[.045,broad?.34:pine?.47:.2,0]
  // 雪松冠幅窄，七个方向即可覆盖外圈，同时限制远景面数。
  const n=broad?11:habit==='cedar'?7:9, top:XYZ=[0,0,0]
  const tint=new T.Color()
  let total=0
  for(let i=0;i<p.count;i++) {
    const y=p.getY(i)
    if(y>top[1]){top[0]=p.getX(i);top[1]=y;top[2]=p.getZ(i)}
    if(y<low[1])continue
    tint.r+=dye.getX(i);tint.g+=dye.getY(i);tint.b+=dye.getZ(i)
    total++
  }
  const color=tint.multiplyScalar(1/total).getHex()
  const ring=new Set<number>()
  for(let i=0;i<n;i++) {
    const a=i*2*Math.PI/n, u=Math.cos(a), v=Math.sin(a)
    let reach=-Infinity,outer=0
    for(let j=0;j<p.count;j++){
      if(p.getY(j)<low[1])continue
      const d=p.getX(j)*u+p.getZ(j)*v
      if(d>reach){reach=d;outer=j}
    }
    ring.add(outer)
  }
  const rim=Array.from(ring,(i):XYZ=>[p.getX(i),p.getY(i),p.getZ(i)])
  const start=b.cursor
  for(let i=0;i<rim.length;i++){
    const u=rim[i],v=rim[(i+1)%rim.length]
    b.face([u,v,top],[color,shade(color,.87),shade(color,1.31)])
    b.face([u,v,low],shade(color,.61))
  }
  b.softenCrown(start,[.47*top[0],.61,.015],.68)
  b.face([[-.024,-.08,0],[.024,-.08,0],[.093,.57,.012]],0x372f29)
  b.face([[0,-.08,-.024],[0,-.08,.024],[.093,.57,.012]],0x372f29)
}

/** A nursery shares one branching pattern between distant, middle and
 * foreground trees. The lee side always faces inland, even on the horizon. */
export class Canopy {
  private groups=new Map<number,{habit:Habit,trees:Sapling[]}>()
  private readonly surface:(x:number,z:number)=>number
  private readonly room:(x:number,z:number,radius:number)=>number

  constructor(surface:(x:number,z:number)=>number,room:(x:number,z:number,radius:number)=>number) {
    this.surface=surface
    this.room=room
  }

  plant(x:number,y:number,z:number,h:number,habit:Habit,rng:()=>number) {
    const kind={fir:0,cedar:1,pine:2,birch:3}[habit]
    const seed=101+kind*1000+Math.floor(rng()*3)*217
    const group=this.groups.get(seed) ?? {habit,trees:[]}
    if(!group.trees.length)this.groups.set(seed,group)
    const spread=h*(.84+.29*rng())
    const yaw=rng()*1.47-.96
    const matrix=new T.Matrix4().makeRotationY(yaw)
      .scale(new T.Vector3(spread,h,spread*(.88+.24*rng()))).setPosition(x,y,z)
    const tint=new T.Color(.84+rng()*.32,.92,.77+rng()*.25).multiplyScalar(.68+rng()*.59)
    group.trees.push({center:new T.Vector3(x,y+.52*h,z),ground:y,h,matrix,tint})
  }

  add(scene:T.Scene) {
    const stands=Array.from(this.groups,([seed,{habit,trees}])=>{
      let outline:T.BufferGeometry
      const levels=([0,1,2,-1] as const).map(level=>{
        const brush=new Batch(seed)
        if(level===-1)silhouette(brush,habit,outline)
        else specimen(brush,habit,level)
        const source=brush.mesh(habit)
        if(level===0)outline=source.geometry
        const mesh=new T.InstancedMesh(source.geometry,source.material,trees.length)
        mesh.name='Windbreak · '+habit+' / '+seed+' / '+level
        mesh.instanceMatrix.setUsage(T.DynamicDrawUsage)
        mesh.setColorAt(0,trees[0].tint)
        mesh.instanceColor!.setUsage(T.DynamicDrawUsage)
        mesh.frustumCulled=false // individual crowns culled below
        mesh.userData.noShadow=level<1
        mesh.castShadow=mesh.receiveShadow=level>0
        mesh.count=0
        scene.add(mesh)
        return mesh
      })
      // 取所有细节等级中最宽的枝条。只收窄去往人行道或墙面的树，
      // 树高、树位、色调和相邻树的随机序列保持一致。
      let radius=0
      for(const mesh of levels){
        const p=mesh.geometry.attributes.position
        for(let i=0;i<p.count;i++)radius=Math.max(radius,p.getX(i)**2+p.getZ(i)**2)
      }
      const extent=Math.sqrt(radius), point=new T.Vector3()
      // 镜头检测借用原始种植矩阵。渲染用的 instanceMatrix 每帧都会重排。
      levels[2].userData.plantings=trees
      levels[2].userData.trunks=trees.map(({center,ground,h,matrix})=>{
        const x=center.x,z=center.z
        const m=matrix.elements
        const width=Math.max(Math.hypot(m[0],m[2]),Math.hypot(m[8],m[10]))*extent
        let scale=this.room(x,z,width)/width
        matrix.scale(point.set(scale,1,scale))
        // 实例共享几何。贴到最陡的下坡根，陡坎旁先缩短横向根幅，
        // 避免仅为一条越过崖边的根把整棵树埋进山里。
        let base
        for(;;){
          base=ground-.055
          for(const tip of roots){
            point.fromArray(tip).applyMatrix4(matrix)
            base=Math.min(base,ground+this.surface(point.x,point.z)-point.y-.006*h)
          }
          if(base>=ground-.035*h || scale<.5)break
          scale*=.86
          matrix.scale(point.set(.86,1,.86))
        }
        matrix.setPosition(x,base,z)
        center.y=base+.52*h
        return [x,z,Math.max(.1,.026*h*scale),ground,h]
      })
      return {levels,trees}
    })
    const vp=new T.Matrix4(), last=new T.Matrix4(), frustum=new T.Frustum(), sphere=new T.Sphere()
    // One list serves the main and reflected views. Reserve the actual
    // shadow neighbourhood too, so trees behind the camera shade the road.
    return (camera:T.Camera)=>{
      camera.updateMatrixWorld()
      vp.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse)
      if(last.equals(vp))return
      last.copy(vp)
      frustum.setFromProjectionMatrix(vp)
      const focal=camera.projectionMatrix.elements[5]
      for(const {trees,levels} of stands){
        for(const mesh of levels)mesh.count=0
        for(const tree of trees) {
          const {center,h,matrix,tint}=tree
          const d=center.distanceTo(camera.position)
          if(d>52) {
            sphere.set(center,h*.93)
            if(!frustum.intersectsSphere(sphere)){
              sphere.center.y*=-1
              if(!frustum.intersectsSphere(sphere)){
                tree.detail=undefined
                continue
              }
            }
          }
          const size=h*focal/d
          let detail=size>thresholds[2]?2:size>thresholds[1]?1:size>thresholds[0]?0:-1
          // 降档距离不变。升回相邻档时多靠近约 3%，避免跟随镜头微动反复切换。
          // 换落点、切镜或大幅变焦时直接取新档，不继承远处镜头的轮廓。
          if(tree.detail===detail-1 && size<thresholds[detail]*1.03 && size<(tree.size??0)*1.04)detail--
          tree.detail=detail
          tree.size=size
          const mesh=levels[detail<0?3:detail]
          mesh.setMatrixAt(mesh.count,matrix)
          mesh.setColorAt(mesh.count,tint)
          mesh.count++
        }
        for(const mesh of levels) {
          mesh.visible=mesh.count>0
          if(!mesh.visible)continue
          mesh.instanceMatrix.clearUpdateRanges()
          mesh.instanceMatrix.addUpdateRange(0,mesh.count*16)
          mesh.instanceColor!.clearUpdateRanges()
          mesh.instanceColor!.addUpdateRange(0,mesh.count*3)
          mesh.instanceMatrix.needsUpdate=true
          mesh.instanceColor!.needsUpdate=true
        }
      }
    }
  }
}
