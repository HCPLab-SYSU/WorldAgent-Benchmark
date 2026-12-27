import assert from 'node:assert/strict'
import {readFileSync} from 'node:fs'
import {Mesh,PlaneGeometry,Scene,Vector3} from 'three'
import {models,part} from '../src/assets.ts'
import {createWalk} from '../src/visitor/walk.ts'

globalThis.document={
  getElementById(id){
    const file=new URL('../public/models/'+id.slice(6)+'.glb',import.meta.url)
    return {textContent:readFileSync(file).toString('base64'),remove(){}}
  },
}
const assets=await models().finally(()=>{delete globalThis.document})

// 独立高架踏面隔离地形起伏，两侧立墙构成 84 厘米宽的通道。
const scene=new Scene(),deck=new Mesh(new PlaneGeometry(32,32).rotateX(-Math.PI/2))
deck.name='Working quay'
deck.position.y=32
scene.add(deck)
for(const x of [-.42,.42]){
  const wall=new Mesh(new PlaneGeometry(14,3).rotateY(Math.PI/2))
  wall.position.set(x,33.5,0)
  scene.add(wall)
}
const walk=createWalk(scene,assets),body=walk.body
await walk.prepare()
const skin=body.getObjectByProperty('isSkinnedMesh',true)
const sole=[],v=new Vector3(),pos=skin.geometry.attributes.position,seen=new Set()
for(let i=0;i<pos.count;i++)if(pos.getY(i)<.001){
  const key=v.fromBufferAttribute(pos,i).toArray().join()
  if(!seen.has(key))sole.push(i)
  seen.add(key)
}
assert.ok(sole.length)

const idle=new Set(),go=new Set(['KeyW']),run=new Set(['KeyW','ShiftLeft']),back=new Set(['KeyS'])
const joints=['ToeL','ToeR','FingersL','FingersR'].map(k=>part(body,k))
const wrist=part(body,'HandR'),dt=1/60
let frames=0,sink=0,before,previous
function tick(keys,count){
  let hand=0,foot=0,travel=0
  for(let j=0;j<count;j++){
    walk.update(dt,keys)
    body.updateMatrixWorld(true)
    frames++
    for(const i of sole){
      skin.getVertexPosition(i,v).applyMatrix4(skin.matrixWorld)
      sink=Math.max(sink,deck.position.y-v.y)
    }
    // 统计连续两帧位移的矢量差，捕捉单帧僵住或突然甩向反方向的动作。
    const positions=joints.map(b=>b.getWorldPosition(new Vector3()))
    if(before)for(const [i,p] of positions.entries()){
      const delta=v.copy(p).add(before[i]).addScaledVector(previous[i],-2).length()
      if(i<2)foot=Math.max(foot,delta)
      else{
        hand=Math.max(hand,delta)
        travel=Math.max(travel,p.distanceTo(previous[i]))
      }
    }
    before=previous
    previous=positions
  }
  return {foot,hand,travel}
}
function reset(){
  before=previous=undefined
  assert.ok(walk.place(0,0,32))
  tick(idle,2)
}
for(let i=0;i<44;i+=4){
  reset()
  assert.ok(tick(go,10+i).foot<.07,'起步脚尖跳变')
  assert.ok(tick(run,12+i%32).travel<.22,'按下 Shift 时手指突然甩出')
  assert.ok(tick(go,14).foot<.11,'松开 Shift 时脚尖跳变')
  const z=body.position.z
  assert.ok(tick(back,1).foot<.12,'反向第一帧脚尖跳变')
  assert.ok(body.position.z>z,'反向首帧未响应')
  assert.ok(tick(back,17).foot<.12&&body.position.z-z>.42&&Math.cos(body.rotation.y)>.98,'反向转身异常')
  const stop=body.position.clone()
  assert.ok(tick(idle,15).foot<.14&&body.position.equals(stop),'松键后滑步')
}

// 在招呼后段开始冲刺，此时冻结挥手相位也必须把收手动作播完。
for(const lead of [10,16,23,31]){
  reset()
  tick(go,lead)
  walk.nearby={index:0,position:body.position.clone().add(new Vector3(1,0,-1))}
  walk.greet()
  tick(go,47)
  assert.ok(walk.greeting&&wrist.getWorldPosition(v).y>deck.position.y+1.4,'行走中未举手')
  tick(go,38)
  assert.ok(tick(run,23).hand<.10&&!walk.greeting,'冲刺打断招呼时手臂跳变')
}
reset()
tick(new Set(['KeyD']),10)
assert.ok(walk.blocked&&body.position.x>.1&&body.position.x<.19,'未被侧墙挡住')
tick(new Set(['KeyD','KeyW']),20)
assert.ok(!walk.blocked&&body.position.z<-.4&&body.position.x<.19,'未沿墙移动')
assert.ok(sink<.002,'换步时鞋底穿入踏面')
console.log(frames,'帧旅人按键检查通过，涵盖起停、走跑切换、反向、行进招呼和贴墙移动。')
