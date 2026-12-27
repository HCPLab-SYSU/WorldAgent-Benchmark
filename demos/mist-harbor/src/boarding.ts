import { CatmullRomCurve3, MathUtils, Vector3 } from 'three'
import { anchor, deck } from './blocking.ts'
import { benchStep } from './footing.ts'

type Passenger = keyof typeof benchStep
const {smoothstep}=MathUtils
const hinge=-1.85, level=1.2

// 船体局部坐标。跳板的低包边、铰链和四根防滑条随船转向。
// 船还在航行或跳板正在收起时不走这条路线。
export function gangwayFloor(x:number,z:number) {
  if(Math.abs(x-hinge)>.565||z<1.73||z>4.32)return level
  if(z<1.817)return 1.238
  if(z>4.147){
    if(Math.abs(z-4.218)<.012&&Math.abs(x-hinge-Math.round((x-hinge)/.136)*.136)<.013)return 1.248
    return z>4.285&&z<4.306?1.245:1.24
  }
  const board=(z-1.817)*17/2.33
  if(Math.abs(board%4-2.5)<.151)return 1.264
  return Math.abs(x-hinge)>.482?1.254:1.248
}

function approach(from:number,to:number,k:number) {
  return from+Math.atan2(Math.sin(to-from),Math.cos(to-from))*k
}

// 登、离艇在轨迹中是即时交接。只在泊稳后的空档播放，原来的
// 持有人、事件切片和后续走路的起点都保留。同一时刻可以直接跳读。
export function crossing(id:Passenger,scale:number,boarding:boolean,shoreYaw:number) {
  const child=id==='child',pier=boarding?'wharf':'hospital_dock'
  const shore=anchor(pier,id).sub(anchor(pier,'evac_boat')).setY(level)
  if (!boarding) {
    shore.applyAxisAngle(new Vector3(0,1,0),Math.PI/2)
    shoreYaw+=Math.PI/2
  }
  const seated=new Vector3(...deck[id])
  const standing=seated.clone().setY(level)
  standing.x+=benchStep[id]*scale
  // 先走到护栏尽头再转向。父亲走深处，孩子留在出口一侧。
  const p=(x:number,z:number)=>new Vector3(x,level,z)
  const points=[shore,p(hinge,4.32),p(hinge,3.81),p(hinge,2.31),
    p(hinge,1.79),p(-1.9,1.4),p(-2.2,1),
    child?p(-2.96,.56):p(-2.95,.45),standing]
  const path=new CatmullRomCurve3(boarding?points:points.reverse())
  const span=path.getLength()
  // 上船父亲在先，离船孩子在先。收起跳板前已在椅上，放板时先起身。
  const start=boarding?(child?.187:0):(child?.19:.405)
  const stop=boarding?(child?1.03:.89):(child?1.268:1.562)
  const end=boarding?stop+.176:stop
  const startYaw=boarding?shoreYaw:0, endYaw=boarding?0:shoreYaw
  const ramp=.115

  return (age:number)=>{
    if (age<0||age>=end)return
    const seat=boarding?smoothstep(age,stop,end):1-smoothstep(age,start-.18,start)
    if(seat>0)return {position:standing.clone().lerp(seated,seat),yaw:0,seat,step:0,weight:0}
    const t=Math.max(0,Math.min(stop,age)-start), length=stop-start
    const u=(t<ramp?t*t/(2*ramp):length-t<ramp?length-ramp-(length-t)**2/(2*ramp):t-ramp/2)/(length-ramp)
    const position=path.getPointAt(u)
    // 鞋尖先触板，后脚还留在低处。两脚都上板之后才抬高身体的基准面。
    position.y+=.0465*smoothstep(position.z,2.1,2.45)*(1-smoothstep(position.z,3.6,3.95))
    const delta=path.getPointAt(Math.min(1,u+.32/span)).sub(path.getPointAt(Math.max(0,u-.32/span)))
    const heading=Math.atan2(-delta.z,delta.x)
    const turn=approach(startYaw,heading,smoothstep(t,0,.115))
    const yaw=approach(turn,endYaw,smoothstep(t,length-.162,length))
    const weight=smoothstep(Math.min(t,length-t),0,ramp)
    return {position,yaw,seat,step:u*span/scale/1.42,weight}
  }
}
