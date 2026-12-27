import type { XYZ } from '../atlas.ts'
import { type Batch, shade } from '../paint.ts'
import { along, move, type Strip } from './course.ts'

export function fanLanding(b:Batch,joint:XYZ,ring:XYZ[],closed=false) {
  const foot=(p:XYZ)=>move(p,-.416)
  // 外边围成连续的石基。灰缝只留在石坪内。
  const inset=(p:XYZ,q:XYZ)=>along(p,q,.005/Math.hypot(p[0]-q[0],p[2]-q[2]))
  const count=closed?ring.length:ring.length-1
  for(let j=0;j<count;j++) {
    const a=ring[j],c=ring[(j+1)%ring.length], tone=[0x796c59,0x827360,0x786954,0x726452][j%4]
    const u=closed||j?inset(a,c):a, v=closed||j<count-1?inset(c,a):c
    if(u!==a)b.face([joint,a,u],0x504637)
    if(v!==c)b.face([joint,v,c],0x504637)
    const at=(p:XYZ,t:number)=>along(joint,p,t)
    b.face([joint,at(u,.463),at(v,.463)],[shade(tone,.91),tone,shade(tone,1.03)])
    b.face([at(u,.463),at(u,.47),at(v,.47),at(v,.463)],0x504637)
    b.face([at(u,.47),u,v,at(v,.47)],[tone,shade(tone,.94),tone,shade(tone,1.09)])
  }
  const border=closed?ring:[joint,...ring]
  for(const [i,p] of border.entries()){
    const q=border[(i+1)%border.length]
    b.face([p,foot(p),foot(q),q],[0x756654,0x443b34,0x443b34,0x756654])
  }
}

type Approach={path:Strip[],end:0|1}

// 先从路口往外退到一条完整的横断面，再把各条路接到同一座石坪。
// 锐角内侧在角平分线上收窄。两条路的外角间加一道短边，托住斜转的脚。
export function stoneCourt(b:Batch,center:XYZ,legs:Approach[],radius:number) {
  const [x,y,z]=center
  const arms=legs.map(({path,end})=>{
    const index=end?path.length-1:0, s=path[index]
    const [u,,v]=s.point(1-end)
    const angle=Math.atan2(v-z,u-x)
    return {path,index,s,end,angle,dx:Math.cos(angle),dz:Math.sin(angle)}
  }).sort((a,b)=>b.angle-a.angle)
  const ring:XYZ[]=[]
  const add=(p:XYZ)=>{
    const last=ring.at(-1)
    if(!last||Math.hypot(last[0]-p[0],last[2]-p[2])>.001)ring.push(p)
  }
  for(const [i,{path,index,s,end,angle,dx,dz}] of arms.entries()){
    const prev=arms[(i+arms.length-1)%arms.length], next=arms[(i+1)%arms.length]
    const before=prev.angle-angle+(i===0?2*Math.PI:0)
    const after=angle-next.angle+(i===arms.length-1?2*Math.PI:0)
    const limit=(a:number)=>a>=Math.PI?s.half:Math.min(s.half,radius*Math.tan(a/2))
    const edge=(d:number):XYZ=>[x+radius*dx-d*dz,y,z+radius*dz+d*dx]
    const left=edge(limit(before)),right=edge(-limit(after))
    add(left)
    add(right)
    if(after>Math.PI){
      const a=angle-after/2
      add([x+.68*Math.cos(a),y,z+.68*Math.sin(a)])
    }
    path[index]={...s,run:s.run-radius,point:(u,side=0,h=0)=>{
      const sill=along(right,left,.5+(end?-1:1)*side/(2*s.half))
      return along(move(sill,h),s.point(1-end,side,h),end?1-u:u)
    }}
  }
  const a=ring[0],c=ring.at(-1)!
  if(Math.hypot(a[0]-c[0],a[2]-c[2])<.001)ring.pop()
  fanLanding(b,center,ring,true)
}
