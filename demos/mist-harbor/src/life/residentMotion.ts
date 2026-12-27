import { MathUtils, Matrix3, Matrix4, Vector3, type BufferAttribute, type Mesh, type Scene } from 'three'
import { Batch } from '../paint.ts'

export type Posture = 'listen' | 'offer' | 'sort' | 'bid' | 'sit' | 'mend' | 'show'
export type Joint = {start: number, end: number, frame: Matrix4}
export type Repair = {sleeve: Joint, forearm: Joint, tip: number, thread: number}
export type Sample = {left: Joint, right: Joint, cargo:number}
type Resident = {version: number, pose: Posture, torso: number, head: Joint, eyes:number, arm?: [Joint, Joint], repair?: Repair, sample?: Sample}

export class ResidentBatch extends Batch {
  readonly people: Resident[] = []
}

// 码头和市集以现有街区为单位提交绘制，关节区间始终以各自网格为准。
export function residentGroup(scene:Scene) {
  const gestures:ReturnType<typeof animateResidents>[]=[]
  function add(b:ResidentBatch,name:string) {
    const mesh=b.mesh(name)
    if(b.people.length)gestures.push(animateResidents(b.people,mesh))
    scene.add(mesh)
    return mesh
  }
  function update(time:number,eye:Vector3) {
    for(const gesture of gestures)gesture(time,eye)
  }
  return {add,update}
}

// 同一街区可能连续几帧被视锥剔除。保留尚未上传的改动，每个区间只登记一次。
function mark(attribute: BufferAttribute, start: number, count: number) {
  for (const range of attribute.updateRanges) if (range.start === start) return
  attribute.addUpdateRange(start, count)
}

const ease = MathUtils.smoothstep
const turn = {listen: .46, offer: .29, sort: .23, bid: .33, sit: .37, mend: .21, show: .26}

/** 各关节始终从生成时的世界坐标求姿势，跳章或倒放不依赖前一帧。 */
export function animateResidents(people: Resident[], mesh: Mesh) {
  const position = mesh.geometry.attributes.position as BufferAttribute
  const normal = mesh.geometry.attributes.normal as BufferAttribute
  const rest = position.array as Float32Array
  const radius = people.some(person => person.arm) ? .85 : people.some(person => person.repair||person.sample) ? .4 : .18
  mesh.userData.motionRadius = radius
  mesh.userData.residentCount = people.length
  mesh.geometry.boundingSphere!.radius += radius

  const v = new Vector3(), rotation = new Matrix3(), tilt = new Matrix4()
  function bind({start, end, frame}: Joint) {
    const inverse = frame.clone().invert()
    const transform = new Matrix4()
    const normals = normal.array.slice(start, end)
    return (pitch: number, yaw = 0, rise = 0, parent?: Matrix4) => {
      if (pitch || yaw) transform.makeRotationY(yaw).multiply(tilt.makeRotationX(pitch))
        .premultiply(frame).multiply(inverse)
      else transform.identity()
      if (parent) transform.premultiply(parent)
      transform.elements[13] += rise
      rotation.setFromMatrix4(transform)
      // Batch 的法线为有符号归一化短整数，直接旋转原始分量，避免累计舍入。
      for (let i = start; i < end; i += 3) {
        v.fromArray(rest, i).applyMatrix4(transform).toArray(position.array, i)
        v.fromArray(normals, i - start).applyMatrix3(rotation)
        normal.array[i] = MathUtils.clamp(Math.round(v.x),-32767,32767)
        normal.array[i + 1] = MathUtils.clamp(Math.round(v.y),-32767,32767)
        normal.array[i + 2] = MathUtils.clamp(Math.round(v.z),-32767,32767)
      }
      mark(position, start, end - start)
      mark(normal, start, end - start)
      return transform
    }
  }

  function bindRepair({sleeve, forearm, thread}: Repair) {
    const shoulder = bind(sleeve), elbow = bind(forearm)
    const fixed = new Vector3().fromArray(rest,thread)
    const width = new Vector3().fromArray(rest,thread+3).sub(fixed)
    const original = normal.array.slice(thread,thread+12)
    return (lift: number, draw: number) => {
      // 先向上出梭，再向外展肘收线，回程先对准网眼才下针。
      const upper = shoulder(-.15*draw,.13*draw)
      const hand = elbow(-.49*lift+.05*draw,.62*draw,0,upper)
      // 线根钉在网结，放出的另一端穿在梭眼里，只有这段线可改变长度。
      for (let i=thread+6; i<thread+12; i+=3) {
        v.fromArray(rest,i).applyMatrix4(hand).toArray(position.array,i)
      }
      if (lift || draw) {
        v.sub(fixed).crossVectors(width,v).normalize()
        for (let i=thread; i<thread+12; i+=3) normal.setXYZ(i/3,v.x,v.y,v.z)
      } else normal.array.set(original,thread)
      mark(position,thread+6,6)
      mark(normal,thread,12)
    }
  }

  const actors = people.map(({version, pose, torso, head, eyes, arm, repair, sample}) => {
    const neck = new Vector3().setFromMatrixPosition(head.frame)
    const turnHead = bind(head), shoulder = arm && bind(arm[0]), elbow = arm && bind(arm[1])
    const mend = repair && bindRepair(repair)
    const present = sample && [bind(sample.left),bind(sample.right)]
    // 同款衣帽的邻居也有不同的节拍，不消耗街景共用的随机序列。
    const phase = MathUtils.euclideanModulo(neck.x * .73 + neck.z * 1.31 + version * 2.41, 2 * Math.PI)
    const working = pose === 'mend' || pose === 'sort'
    // 眼线位于颈关节上方 92 毫米。先完成转头，再沿头部的局部竖轴闭眼。
    const blinkAxis = new Vector3()
    const look = (pitch:number,yaw:number,rise:number,blink:number) => {
      const transform=turnHead(pitch,yaw,rise)
      if(!blink)return
      blinkAxis.setFromMatrixColumn(transform,1)
      for(let i=eyes;i<head.end;i+=3){
        const delta=(neck.y+.092-rest[i+1])*.91*blink
        v.fromArray(position.array,i).addScaledVector(blinkAxis,delta).toArray(position.array,i)
      }
    }
    let lastTime = -1, lastWeight = 0, lastDrop = 0, lastBend = 0
    return (clock: number, eye: Vector3) => {
      const weight = 1 - ease(neck.distanceToSquared(eye), 24 ** 2, 42 ** 2)
      if (weight === lastWeight && (!weight || lastTime === clock)) return false
      lastTime = clock
      lastWeight = weight
      // 步行索引在首帧前引用原数组。只为进入近景的地块分离一次绘制坐标，
      // 保持 BufferAttribute 和 GPU 缓冲不变。法线不参与碰撞。
      if (position.array === rest) position.array = rest.slice()

      // 外衣、领口随吸气略抬，手与道具的相对位置、膝盖和鞋底保持不变。
      const rise = .005 * weight * Math.sin(clock * (1.42 + .033 * phase) + phase)
      for (let i = torso + 1; i < head.start; i += 3) position.array[i] = rest[i] + rise
      mark(position, torso, head.start - torso)

      // 视线先停留，再转向邻摊。做活的人多低头，听者偶尔点头。
      const beat = clock * (.77 + .042 * phase) + phase
      const glance = ease(Math.sin(beat), .4, .95) - .72 * ease(-Math.sin(beat), .58, .98)
      const nod = ease(Math.sin(beat * 1.43 + phase), .81, 1)
      const yaw = turn[pose] * glance + .038 * Math.sin(beat * 1.86)
      const pitch = (working ? .175 : pose === 'offer' ? .08 : .012) + .12 * nod + .032 * Math.sin(beat)
      const moment = MathUtils.euclideanModulo(clock+phase*1.93+.31,3.65+phase*.37)
      const blink = weight*ease(moment,0,.057)*(1-ease(moment,.082,.187))
      if (mend) {
        const t = MathUtils.euclideanModulo(clock + phase*.83, 3.46 + phase*.082)
        const lift = ease(t,.18,.96) * (1-ease(t,2.15,3.15))
        const draw = ease(t,.63,1.64) * (1-ease(t,1.87,2.77))
        mend(weight*lift, weight*draw)
        const focus = .07+.24*draw+.02*glance - (version%4-1.5)*.166
        look(weight*(.39-.13*lift+.025*nod),weight*focus,rise,blink)
      } else if (present) {
        // 双肘在同一根横轴上，展示鱼获时同步转动，鱼腹与两掌的距离保持不变。
        const t = MathUtils.euclideanModulo(clock+phase*1.5,4.97+phase*.31)
        const lift = ease(t,.32,1.23)*(1-ease(t,2.41,3.76))
        const angle = weight*(-.46*lift-.034*lift*Math.sin(t*4))
        for(const elbow of present)elbow(angle)
        look(weight*(.31-.25*lift+.04*nod),weight*(.7*yaw-(version%4-1.5)*.166),rise,blink)
      } else look(weight * pitch, weight * yaw, rise,blink)

      if (shoulder && elbow) {
        // 叫价时先抬臂、再伸肘，略作停顿后收回。默认回放速度下每 7 至 10 秒一次。
        const t = MathUtils.euclideanModulo(clock + phase * 1.76, 7.2 + .42 * phase)
        const bid = ease(t, .12, .69) * (1 - ease(t, 1.52, 2.37))
        const drop = weight * (1 - bid)
        const extend = ease(t, .24, .78) * (1 - ease(t, 1.39, 2.19))
        const bend = weight * (1 - extend)
        if (lastDrop !== drop || lastBend !== bend) {
          const upper = shoulder(1.55 * drop)
          elbow(-.63 * bend, 0, 0, upper)
          lastDrop = drop
          lastBend = bend
        }
      }
      return true
    }
  })
  return (time: number, eye: Vector3) => {
    let changed = false
    for (const update of actors) {
      if (update(time * 5, eye)) changed = true
    }
    if (changed) position.needsUpdate = normal.needsUpdate = true
  }
}
