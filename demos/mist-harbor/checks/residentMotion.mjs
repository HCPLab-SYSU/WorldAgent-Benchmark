import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {Scene, Triangle, Vector3} from 'three'
import {createLife} from '../src/life.ts'
import {createWaterfront} from '../src/waterfront.ts'
import {animateResidents, ResidentBatch} from '../src/life/residentMotion.ts'
import {resident} from '../src/life/residents.ts'

// 同一批次包含左右手竞价者、同装束不同位置的听者、持物者和坐客。
const batch = new ResidentBatch()
const poses = [[2,'bid'],[9,'bid'],[4,'listen'],[4,'listen'],[6,'offer'],[3,'sort'],[7,'sit'],
  [2,'mend'],[4,'mend'],[8,'mend'],[7,'show'],[3,'show']]
const eye = new Vector3(-197,8,94), far = new Vector3(0,80,0)
const repairFrames = new Map()
batch.at(-197,6.5,94,1.1,()=>poses.forEach(([version,pose],i)=>{
  batch.at(i-4,0,0,-i*.3,()=>{
    if (pose==='mend') repairFrames.set(version,batch.localFrame().invert())
    resident(batch,version,pose)
  })
}))
const mesh = batch.mesh('Saltport · street life test')
const {position,normal} = mesh.geometry.attributes
const fixed = position.array, original = fixed.slice(), normals = normal.array.slice()
const update = animateResidents(batch.people,mesh)
const signature = ()=>createHash('sha256').update(position.array).update(normal.array).digest('hex')
const rest = signature()
update(1,far)
assert.equal(position.array,fixed)
assert.equal(position.version,0)
assert.equal(batch.people.length,poses.length)

// 选取每个手掌离鱼腹最近的顶点和鱼腹三角形，追踪同一对接触面。
function palmGap({start,end},{cargo,right}) {
  const {index} = mesh.geometry
  const tri=new Triangle(), point=new Vector3(), near=new Vector3()
  let best=Infinity, pick, face
  const read=(data,i)=>{
    tri.a.fromArray(data,3*index.getX(i))
    tri.b.fromArray(data,3*index.getX(i+1))
    tri.c.fromArray(data,3*index.getX(i+2))
  }
  for(let i=0;i<index.count;i+=3){
    const base=3*index.getX(i)
    if(base<cargo||base>=right.end)continue
    read(fixed,i)
    for(let j=start;j<Math.min(end,cargo);j+=3){
      point.fromArray(fixed,j)
      const d=point.distanceTo(tri.closestPointToPoint(point,near))
      if(d<best){best=d;pick=j;face=i}
    }
  }
  assert.ok(best<.003,'手掌未托住鱼腹')
  return data=>{
    read(data,face)
    point.fromArray(data,pick)
    const d=point.distanceTo(tri.closestPointToPoint(point,near))
    assert.ok(Math.abs(best-d)<.00005,'抬肘时手掌离开鱼腹')
    return d
  }
}

// 从同一只眼中寻找上下两个近乎竖直的点，避免点头被算作闭眼。
function blinkSample({eyes,head}) {
  let width=Infinity,a,b
  for(let i=eyes;i<head.end;i+=3)for(let j=i+3;j<head.end;j+=3){
    if(Math.abs(fixed[i+1]-fixed[j+1])<.009)continue
    const lateral=Math.hypot(fixed[i]-fixed[j],fixed[i+2]-fixed[j+2])
    if(lateral<width){width=lateral;a=i;b=j}
  }
  assert.ok(width<.004,'缺少眼睑')
  return {a,b,closed:0,open:0}
}

const moving = new Uint8Array(fixed.length), joints = [], repairs = []
const lids=new Map(), blinks=batch.people.map(blinkSample), holds=[]
for (const {torso,head,eyes,arm,repair,sample,pose,version} of batch.people) {
  assert.equal(!!arm,pose==='bid')
  assert.equal(!!repair,pose==='mend')
  assert.equal(!!sample,pose==='show')
  lids.set(head,eyes)
  moving.fill(1,torso,head.end)
  joints.push(head)
  if(sample)for(const joint of [sample.left,sample.right]){
    holds.push(palmGap(joint,sample))
    moving.fill(1,joint.start,joint.end)
    joints.push(joint)
  }
  if (repair) {
    const {sleeve,forearm,thread} = repair
    joints.push(sleeve,forearm)
    moving.fill(1,sleeve.start,thread+12)
    repairs.push({...repair,inverse:repairFrames.get(version),low:1,high:0,reach:0,short:1,long:0})
  }
  if (!arm) continue
  const socket = new Vector3().setFromMatrixPosition(arm[0].frame)
  const local = socket.applyMatrix4(head.frame.clone().invert())
  assert.equal(Math.sign(local.x),version%2?-1:1,'竞价手臂选错侧')
  moving.fill(1,arm[0].start,arm[1].end)
  joints.push(...arm)
}
const samples = [], peaks = new Map(), v = new Vector3(), w = new Vector3()
let error = 0, headDifference = 0, maxGripGap=0
// 默认速度下十二秒。逐顶点核对静止部分，比较关节内的距离和法线长度。
for (let tick=0; tick<=360; tick++) {
  update(tick/150,eye)
  samples.push(signature())
  const p = position.array
  for (let i=0; i<p.length; i++) if (!moving[i]) {
    assert.equal(p[i],fixed[i],'鞋、静止手臂、包裹或座椅移动')
    assert.equal(normal.array[i],normals[i])
  }
  for (const joint of joints) {
    const {start,end} = joint
    for (let i=start; i<end; i+=3) {
      const drift = v.fromArray(fixed,i).distanceTo(w.fromArray(p,i))
      peaks.set(joint,Math.max(peaks.get(joint)??0,drift))
      const before = v.fromArray(fixed,i).distanceTo(w.fromArray(fixed,start))
      const after = v.fromArray(p,i).distanceTo(w.fromArray(p,start))
      if(i<(lids.get(joint)??end))error = Math.max(error,Math.abs(before-after))
      assert.ok(Math.abs(v.fromArray(normal.array,i).length()/32767-1)<.0001)
    }
  }
  for(const measure of holds)maxGripGap=Math.max(maxGripGap,measure(p))
  for(const blink of blinks){
    const gap=v.fromArray(p,blink.a).distanceTo(w.fromArray(p,blink.b))
    if(gap<.0045)blink.closed++
    if(gap>.0085)blink.open++
  }
  for (const job of repairs) {
    const {tip,thread,inverse} = job
    // 检查梭尖穿入的是空眼，出梭后才侧移收线。绳根不动，梭眼与梭尖保持定距。
    const point = v.fromArray(p,tip).applyMatrix4(inverse)
    job.low = Math.min(job.low,point.y)
    job.high = Math.max(job.high,point.y)
    job.reach = Math.max(job.reach,point.x)
    if (point.y<.663) assert.ok(Math.abs(point.x-.037)/.037+Math.abs(point.z-.457)/.03<.75)
    for (let i=thread; i<thread+6; i++) assert.equal(p[i],fixed[i],'线根离开网结')
    const before = v.fromArray(fixed,tip).distanceTo(w.fromArray(fixed,thread+6))
    const after = v.fromArray(p,tip).distanceTo(w.fromArray(p,thread+6))
    assert.ok(Math.abs(before-after)<.00005,'梭眼脱线')
    const length = v.fromArray(p,thread).distanceTo(w.fromArray(p,thread+9))
    job.short = Math.min(job.short,length)
    job.long = Math.max(job.long,length)
  }
  const [a,b] = batch.people.slice(2,4).map(({head})=>p[head.start+1]-fixed[head.start+1])
  headDifference = Math.max(headDifference,Math.abs(a-b))
}
assert.ok(error<.00005,'关节内拉伸')
assert.ok(headDifference>.005,'相邻听者同步')
for(const {closed,open} of blinks)assert.ok(closed>=2&&open>320,'眨眼节拍异常')
assert.equal(holds.length,4)
for (const {head,arm,sample} of batch.people) {
  assert.ok(peaks.get(head)>.02 && peaks.get(head)<.18)
  if (arm) assert.ok(peaks.get(arm[1])>.5 && peaks.get(arm[1])<mesh.userData.motionRadius)
  if(sample)for(const hand of [sample.left,sample.right]){
    assert.ok(peaks.get(hand)>.086&&peaks.get(hand)<.4,'鱼获未举起或超出裁剪余量')
  }
}
assert.equal(repairs.length,3)
for (const {forearm,low,high,reach,short,long} of repairs) {
  assert.ok(low<.642 && high>.77 && reach>.21,'缺少下针、提梭或侧向收线')
  assert.ok(short<.045 && long>.21,'收线长度不足')
  assert.ok(peaks.get(forearm)<.4,'补网超出裁剪余量')
}
assert.ok(position.updateRanges.length<=batch.people.length+joints.length+repairs.length,'未绘制时上传区间持续堆积')
assert.notEqual(position.array,fixed)
assert.deepEqual(fixed,original,'步行碰撞顶点被覆盖')
const version = position.version
update(360/150,eye)
assert.equal(position.version,version,'暂停时重复上传')
for (let i=samples.length-1; i>=0; i--) {
  update(i/150,eye)
  assert.equal(signature(),samples[i],'倒放姿势不一致 '+i)
}
update(109,new Vector3(-164,8,94))
update(.4,far)
assert.equal(signature(),rest,'离开后未复位')
update(.4,eye)
assert.equal(signature(),samples[60],'跳转后姿势不一致')

// 用实际街角和拍卖厅机位验证调用链。原地块中只上传局部区间。
const scene = new Scene(), render = createLife(scene), count = scene.children.length
const rows = scene.children.filter(m=>m.userData.motionRadius)
assert.ok(rows.length)
for (const camera of [eye,new Vector3(-266.15,6.85,93.75)]) {
  for (const row of rows) row.geometry.attributes.position.clearUpdateRanges()
  render(.8,camera)
  render(1.06,camera)
  assert.ok(rows.some(row=>row.geometry.attributes.position.updateRanges.length))
  for (const row of rows) {
    const p = row.geometry.attributes.position
    assert.ok(p.updateRanges.reduce((n,r)=>n+r.count,0)<p.array.length*.2)
  }
  assert.equal(scene.children.length,count)
}
const docks=createWaterfront(scene)
const quay=scene.children.filter(m=>m.userData.residentCount && !rows.includes(m))
const residents=meshes=>meshes.reduce((n,m)=>n+m.userData.residentCount,0)
assert.equal(residents(rows),42)
assert.equal(residents(quay),7)
const originalQuay=quay.map(row=>row.geometry.attributes.position.array)
for (const near of [new Vector3(-128,4,29),new Vector3(-258,5,-87)]) {
  docks.workers(.31,near)
  assert(quay.some((m,i)=>!m.geometry.attributes.position.array.every((n,j)=>n===originalQuay[i][j])))
  docks.workers(.31,far)
  for(const [i,m] of quay.entries())assert.deepEqual(m.geometry.attributes.position.array,originalQuay[i])
}
console.log('街景居民', {town:residents(rows),dock:residents(quay),frames:samples.length,maxDrift:Math.max(...peaks.values()),error,maxGripGap})
