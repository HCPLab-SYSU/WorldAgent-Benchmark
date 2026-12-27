import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {Matrix4, Scene, Triangle, Vector3} from 'three'
import {sampleBundle} from '../tools/sample.mjs'
import {parseReplay} from '../src/replay.ts'
import {staging, roles} from '../src/blocking.ts'
import {models, part} from '../src/assets.ts'
import {ensemble} from '../src/ensemble.ts'
import {install} from '../src/equipment.ts'
import {townsfolk} from '../src/life/townsfolk.ts'
import {createVisitor} from '../src/visitor/model.ts'
import {createWalk} from '../src/visitor/walk.ts'
import {townSurface} from './townSurface.mjs'
import {checkBoarding} from './boarding.mjs'

const replay=parseReplay(sampleBundle()), stage=staging(replay)
globalThis.document={
  getElementById(id){
    const file=new URL('../public/models/'+id.slice(6)+'.glb',import.meta.url)
    return {textContent:readFileSync(file).toString('base64'),remove(){}}
  },
}
const assets=await models().finally(()=>{delete globalThis.document})
const {support,floor}=await townSurface()
const scene=new Scene(), cast=ensemble(scene,assets,support)
const machines=install(scene,assets)
const rig=id=>part(scene,'Role_'+id).parent
const joint=(id,name)=>part(rig(id),name).getWorldPosition(new Vector3())
function pose(time,index){
  const f=replay.sample(time,index)
  const devices=stage.actuators(f)
  cast.update(f,stage,devices)
  machines(f,devices)
  scene.updateMatrixWorld(true)
  return f
}
pose(0)

// 同一时刻的逐事件切片仍然独立。跨片跳读后，所有可见角色的骨骼必须逐值相同。
const meshes=roles.map(id=>part(rig(id),'Role_'+id))
const times=Array.from({length:471},(_,i)=>[i*replay.duration/470,undefined])
  .concat(replay.events.map(e=>[e.start,e.index])).sort(([a],[b])=>a-b)
function sample(t,index){
  pose(t,index)
  return meshes.flatMap(m=>m.parent.parent.visible?m.skeleton.bones.flatMap(n=>n.matrixWorld.toArray()):[])
}
const out=times.map(args=>sample(...args))
for(let i=out.length-1;i>=0;i--)assert.deepEqual(sample(...times[i]),out[i],'骨骼倒放不一致 '+times[i])

// 技师在路段接缝和手轮动作之间不能瞬移。
const transitions=new Set(replay.events.filter(e=>e.movements.some(m=>m.target_id==='engineer'))
  .flatMap(e=>[e.start,e.end]).filter(t=>t>0))
for(const t of transitions){
  const at=t=>{
    pose(t)
    return ['Pelvis','Head','FootL','FootR','FingersL','FingersR'].map(k=>joint('engineer',k))
  }
  const before=at(t-1e-6), after=at(t)
  assert.ok(before.every((p,i)=>p.distanceTo(after[i])<.0005),'技师动作跳变 '+t)
}

checkBoarding({replay,assets,cast,pose,rig,joint})
console.log(times.length,'个骨骼快照正逆向相同，技师换动作和父女落座检查通过。')

// 跨过泵房底座时下肢的修正不能把技师手指带离轮缘。
const valve=part(scene,'Handwheel'), rim=valve.geometry.attributes.position, vertex=new Vector3()
let grip=0, strokes=0
for(const ev of replay.events.filter(e=>e.action==='lower_water'&&e.end>e.start)){
  for(let i=0;i<=240;i++){
    pose(ev.start+i*(ev.end-ev.start)/240)
    let nearest=Infinity
    for(const hand of ['FingersL','FingersR']){
      const finger=valve.worldToLocal(joint('engineer',hand))
      for(let j=0;j<rim.count;j++)nearest=Math.min(nearest,vertex.fromBufferAttribute(rim,j).distanceTo(finger))
    }
    grip=Math.max(grip,nearest)
    strokes++
  }
}
assert.ok(strokes>0&&grip<.025,'技师手指脱离轮缘')
console.log(strokes,'次手轮采样，最近指关节与轮缘距离最大为',(grip*100).toFixed(2),'厘米。')

// 对照台阶、引桥和室内踏面。跑步可腾空，落脚不能穿地。
function bottom(m){
  const points=m.geometry.attributes.position,indices=[],seen=new Set()
  for(let i=0;i<points.count;i++){
    if(points.getY(i)>=.001)continue
    const key=[points.getX(i),points.getY(i),points.getZ(i)].join()
    if(!seen.has(key))indices.push(i)
    seen.add(key)
  }
  assert.ok(indices.length)
  return indices
}
const soles=meshes.map(bottom)
const world=new Vector3()
let maxSink=0, turns=0, frames=0
for(const ev of replay.events)for(const m of ev.movements.filter(m=>m.mode==='walk')){
  const id=m.target_id,ix=roles.indexOf(id),mesh=meshes[ix]
  let last
  for(let t=ev.start;t<ev.end;t+=1/120){
    const move=pose(t).movements.find(m=>m.target_id===id)
    if(!move)continue
    const {position}=stage.travelling(move)
    const heading=rig(id).parent.rotation.y
    if(last!==undefined)turns=Math.max(turns,Math.acos(Math.cos(heading-last)))
    last=heading
    let landed=false
    for(const i of soles[ix]){
      mesh.getVertexPosition(i,world).applyMatrix4(mesh.matrixWorld)
      const h=support(world.x,world.z,position.y)
      if(!Number.isFinite(h))continue
      maxSink=Math.max(maxSink,h-world.y)
      landed=true
    }
    assert.ok(landed,'鞋底没有可用的支撑面 '+t)
    frames++
  }
  assert.ok(maxSink<.005&&turns<Math.PI/10,'脚底或转身异常 '+ev.index+' 穿入 '+maxSink)
}
assert.ok(frames>0)
console.log(frames,'次行走采样，相对实际踏面最大穿入',(maxSink*1000).toFixed(3),'毫米。')

// 实际蒙皮网格上逐点检查左右手指，向上投影到箱底各个三角面。
// 正值为空隙，负值为承托处皮肤进入箱底的深度，单位毫米。
const v=new Vector3(),p=new Vector3(),w=new Vector3(),tmp=new Matrix4()
function contacts(body,cargo) {
  const skin=body.getObjectByProperty('isSkinnedMesh',true)
  const {position,skinIndex}=skin.geometry.attributes
  const hands=['L','R'].map(side=>{
      const ids=[],unique=new Set()
      for(let i=0;i<position.count;i++){
        if (skin.skeleton.bones[skinIndex.getX(i)].name!=='Fingers'+side) continue
        const key=v.fromBufferAttribute(position,i).toArray().join(',')
        if (!unique.has(key)) {unique.add(key);ids.push(i)}
      }
      assert.ok(ids.length>0)
      return ids
  })
  const surfaces=[]
  const inv=new Matrix4().copy(cargo.matrixWorld).invert()
  cargo.traverse(mesh=>{
      if (!mesh.isMesh||!mesh.visible) return
      const {index,attributes}=mesh.geometry,pts=attributes.position
      const local=new Matrix4().multiplyMatrices(inv,mesh.matrixWorld)
      const vertex=i=>new Vector3().fromBufferAttribute(pts,index?index.getX(i):i).applyMatrix4(local)
      for(let j=0;j<(index?.count??pts.count);j+=3){
        const tri=new Triangle(vertex(j),vertex(j+1),vertex(j+2)),n=tri.getNormal(new Vector3())
        if(n.y>-.4||tri.getMidpoint(v).y>-.10)continue
        const {a,b,c}=tri
        surfaces.push({tri,n,x0:Math.min(a.x,b.x,c.x),x1:Math.max(a.x,b.x,c.x),z0:Math.min(a.z,b.z,c.z),z1:Math.max(a.z,b.z,c.z)})
      }
  })
  assert.ok(surfaces.length>0,cargo.name)
  return ()=>{
      tmp.copy(cargo.matrixWorld).invert().multiply(skin.matrixWorld)
      return hands.map(ids=>{
        let low=Infinity
        for (const i of ids) {
          skin.getVertexPosition(i,v).applyMatrix4(tmp)
          for (const {tri,n,x0,x1,z0,z1} of surfaces) {
            if(v.x<x0||v.x>x1||v.z<z0||v.z>z1)continue
            const gap=w.subVectors(tri.a,v).dot(n)/n.y
            if(gap>=low) continue
            p.copy(v);p.y+=gap
            if (tri.containsPoint(p))low=gap
          }
        }
        return low*1000
      })
  }
}
const stats=[]
function watch(body,cargo,name){
  const get=contacts(body,cargo),row={name,min:Infinity,max:-Infinity,n:0}
  stats.push(row)
  return ()=>{
    const d=get()
    row.min=Math.min(row.min,...d);row.max=Math.max(row.max,...d);row.n++
  }
}
for (const id of ['medic','skipper']){
  let sample
  for (let i=0;i<=replay.duration*24;i++){
      const t=i/24,f=replay.sample(t)
      if (f.items.medicine_box?.holder.id!==id)continue
      pose(t)
      sample??=watch(rig(id),part(scene,'medicine_box'),id)
      sample()
  }
}
const town=new Scene(),update=townsfolk(town,assets,{floor,support}),eye=new Vector3(-228,12,103)
const byName=new Map()
for (const time of [0,.22,.43,.77,1.18,2.5,5.37,9.2,11.63,16.7,23.12,27,31.36,35.43,40.7,44]){
  for (const [x,z] of [[-230,103],[-300,-78],[-657,155]]) {
    update(time,eye.set(x,12,z));town.updateMatrixWorld(true)
    for (const body of town.children){
      if(!body.visible)continue
      const goods=body.getObjectByName('Local goods')
      if(!goods)continue
      if(!byName.has(body.name))byName.set(body.name,watch(body,goods,body.name))
      byName.get(body.name)()
    }
  }
}
assert.equal(byName.size,16)
assert.ok(byName.has('Town · fishRow / 8'))
for (const {name,n,min,max} of stats)assert.ok(n>0&&max<2&&min>-4,name+' 双手承托异常')
assert.equal(stats.length,18)
console.log(byName.size,'位镇民和两名剧情人物双手与货物接触检查通过。')

// 镜头进入 28 米内才完全启用鞋底修正。先在各区定位，再跟到每人身旁。
// 岸街、城墙下各有两位行人会踩过高出石板的路缘。
const walkers=town.children.filter(o=>o.name.startsWith('Town · '))
assert.equal(walkers.length,31)
const feet=walkers.map(body=>{
  const mesh=body.getObjectByProperty('isSkinnedMesh',true)
  return {body,mesh,shoe:bottom(mesh)}
})
let landings=0,footGap=0
for(const time of [0,5.1,11.4,23.4,33.5,44]){
  const views=new Map()
  for(const [x,z] of [[-220,96],[-332,99],[-198,-74],[-318,-86],[-665,143]]){
    update(time,eye.set(x,12,z))
    for(const body of walkers)if(body.visible)views.set(body,body.position.clone())
  }
  assert.equal(views.size,walkers.length)
  for(const {body,mesh,shoe} of feet){
    update(time,eye.copy(views.get(body)))
    assert.ok(body.visible)
    body.updateMatrixWorld(true)
    let gap=Infinity
    for(const k of shoe){
      mesh.getVertexPosition(k,world).applyMatrix4(mesh.matrixWorld)
      gap=Math.min(gap,world.y-support(world.x,world.z,world.y))
    }
    assert.ok(Math.abs(gap)<.002,body.name+' 鞋底偏离路面 '+gap+' 米，时刻 '+time)
    footGap=Math.max(footGap,Math.abs(gap))
    landings++
  }
}
console.log(walkers.length,'位镇民，',landings,'组近景落脚，鞋底最大偏差',(footGap*1000).toFixed(3),'毫米。')

// 片尾的两对镇民曾经在岸街重叠。回放和倒放都要留出肩宽与货物的位置。
const groups=['auctions / 1','auctions / 2','promenade / 4','promenade / 5']
  .map(name=>town.getObjectByName('Town · '+name))
eye.set(-211,9,81)
let spacing=Infinity
for(let n=0;n<=160;n++){
  update(40.4+Math.min(n,160-n)*.05,eye)
  for(let i=0;i<4;i+=2){
    const a=groups[i],b=groups[i+1]
    assert.ok(a.visible&&b.visible)
    spacing=Math.min(spacing,a.position.distanceTo(b.position))
  }
}
assert.ok(spacing>.94,'岸街镇民穿过彼此')

// 果农从渔行街迎面经过。旅人在路线两侧各站几处，留出果筐宽度并检查侧移连续。
const guest=new Vector3(-169,5.21,85.85)
const grower=town.getObjectByName('Town · fishRow / 12')
let clearance=Infinity
for(const offset of [0,.2,.45,.8,-.4,-.7,1.2,-1.2]){
  guest.z=85.85+offset
  let prior
  for(let i=0;i<=94;i++){
    update(.91+i*.01,guest,guest)
    const p=grower.position
    assert.ok(grower.visible&&Number.isFinite(floor(p.x,p.z,p.y)))
    clearance=Math.min(clearance,guest.distanceTo(p))
    if(prior)assert.ok(prior.distanceTo(p)<.12,'避让时突然横移')
    prior=p.clone()
  }
}
assert.ok(clearance>.84,'果筐碰到旅人')
console.log('渔行街 8 处站位，果农与旅人中心最小间距',clearance.toFixed(3),'米。')

// 保持电影定格，只有旅人和被招呼的镇民按交互时间活动。
const walk=createWalk(new Scene(),assets),keys=new Set()
assert.ok(walk.arrive(0))
function tick(dt){
  const view=walk.update(dt,keys)
  walk.nearby=update(0,view.eye,walk.body.position,walk.reply)
}
tick(0)
assert.equal(walk.nearby?.index,8)
const speaker=town.getObjectByName('Town · fishRow / 8')
const head=part(speaker,'Head'),before=head.quaternion.clone().normalize(),nearby=speaker.position.clone()
const turned=()=>head.quaternion.clone().normalize().angleTo(before)
const wrist=()=>walk.body.worldToLocal(part(walk.body,'HandR').getWorldPosition(new Vector3())).y
const rest=wrist()
walk.greet()
for(let i=0;i<6;i++){tick(.1);walk.greet()}
assert.ok(walk.greeting&&wrist()>rest+.58)
assert.ok(turned()>.13,'镇民没有回应')
assert.ok(speaker.position.distanceTo(nearby)<1e-6,'定格时镇民移动')
for(let i=0;i<12;i++)tick(.1)
assert.ok(!walk.greeting&&Math.abs(wrist()-rest)<.04)
assert.ok(turned()<1e-5,'镇民点头未恢复')
walk.greet()
tick(2)
assert.ok(walk.greeting&&wrist()>rest+.58&&turned()>.10,'低帧率漏掉招呼')
assert.ok(walk.arrive(1)&&!walk.greeting&&!walk.nearby)
console.log('旅人抬手、镇民点头、连续按键和换地点复位通过。')

// 以四组不同步高、踏面深度和帧间隔重走直梯和斜梯。渲染帧率不影响这里的时间步长。
let stepHeight
const visitor=createVisitor(new Scene(),assets,(x,z)=>stepHeight(x,z))
const skin=visitor.body.getObjectByProperty('isSkinnedMesh',true)
const pelvis=part(visitor.body,'Pelvis')
const shoe=bottom(skin)
const knees=['L','R'].map(s=>['Thigh','Shin','Foot'].map(name=>part(visitor.body,name+s)))
const hipPoint=new Vector3(),axis=new Vector3(),bend=new Vector3()
let peak=0, errors=0, stepFrames=0,folds=0
for(const [fps,height,depth,tilt] of [[60,.17,.36,0],[47,.145,.41,0],[53,.161,.39,.21],[72,.14,.37,-.19]]){
  for(const dir of [-1,1]){
    stepHeight=(x,z)=>8+dir*height*Math.floor((z+x*tilt)/depth)
    let last
    for(let j=0;j<5*fps;j++){
      const z=1.8*j/fps
      visitor.body.position.set(0,stepHeight(0,z),z)
      visitor.pose('Walk',z/1.3632%1,1/fps,j===0)
      visitor.body.updateMatrixWorld(true)
      let gap=Infinity
      for(const k of shoe){
        skin.getVertexPosition(k,world).applyMatrix4(skin.matrixWorld)
        gap=Math.min(gap,world.y-stepHeight(world.x,world.z))
      }
      if(!(gap>-.002&&gap<.035))errors++
      for(const [hip,knee,foot] of knees){
        hip.getWorldPosition(hipPoint)
        foot.getWorldPosition(axis).sub(hipPoint).normalize()
        knee.getWorldPosition(bend).sub(hipPoint).projectOnPlane(axis)
        if(bend.z<-.001)folds++
      }
      const y=pelvis.getWorldPosition(world).y
      if(last!==undefined)peak=Math.max(peak,Math.abs(y-last))
      last=y
      stepFrames++
    }
  }
}
assert.equal(errors,0,'旅人台阶接触异常')
assert.equal(folds,0,'膝盖反折')
assert.ok(peak<.05,'旅人在台阶上重心突变')
console.log(stepFrames,'次旅人上、下楼采样通过，骨盆每帧最大高度变化',(peak*100).toFixed(2),'厘米。')
