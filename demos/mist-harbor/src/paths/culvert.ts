import type { XYZ, XZ } from '../atlas.ts'
import { site } from '../site.ts'
import { terrainHeight as height } from '../terrain.ts'
import { Batch, shade } from '../paint.ts'
import { move, slab } from './course.ts'

type Road = (typeof site.roads)[number]

function crossing(a:XZ,b:XZ,c:XZ,d:XZ) {
  const ax=b[0]-a[0], az=b[1]-a[1], bx=d[0]-c[0], bz=d[1]-c[1]
  const det=ax*bz-az*bx
  if(Math.abs(det)<1e-6)return
  const x=c[0]-a[0], z=c[1]-a[1]
  const u=(x*bz-z*bx)/det,v=(x*az-z*ax)/det
  if(u<0||u>1||v<0||v>1)return
  const angle=Math.atan2(az,ax), sin=Math.abs(Math.sin(angle-Math.atan2(bz,bx)))
  return {x:a[0]+ax*u,z:a[1]+az*u,angle,sin}
}

// 路缘、坡道踏步和桥面使用同一对伸缩缝。只缓存平面位置，高程按实测地面取。
type Span={x:number,z:number,angle:number,half:number,run:number,at:number}
const crossings=new Map<XZ,Span[]>()
function spans(r:Road,i:number) {
  const start=r.points[i-1]
  let list=crossings.get(start)
  if(!list){
    list=[]
    for(const stream of site.streams)for(let j=1;j<stream.length;j++) {
      const hit=crossing(start,r.points[i],stream[j-1],stream[j])
      if(!hit)continue
      const {x,z,angle,sin}=hit
      const half=Math.min(4.1,1.33/Math.max(.32,sin)), run=half+1.65
      list.push({x,z,angle,half,run,at:Math.hypot(x-start[0],z-start[1])})
    }
    crossings.set(start,list)
  }
  return list
}

export function overCulvert(r:Road,i:number,start:number,end:number) {
  return spans(r,i).some(({at,run})=>start<at+run && end>at-run)
}

// 桥两头分别接岸。沿纵坡起拱，横坡只在桥头跟随路面，
// 避免人从山径上桥时先撞到一堵等高的整幅桥台。
export function culvert(b:Batch,r:Road,i:number) {
  for(const {x,z,angle,half,run} of spans(r,i)) {
    const u=Math.cos(angle),v=Math.sin(angle), w=r.width*.502
    const bank=(s:number,t=0)=>height(x+u*s-v*t,z+v*s+u*t)
    const a=bank(-run), c=bank(run), slope=Math.abs(c-a)/(2*run)
    const narrow=w<1.25, stairs=narrow&&slope>.23
    // 踏石取每级中点标高，低岸第一块还会升高半级。
    const crown=slope>.22?.184:.418, base=stairs?.108:.068
    const deck=(s:number,t:number,dy=0):XYZ=>{
      const k=s/run, chord=(a+c+(c-a)*k)*.5
      const cut=bank(s), fall=(bank(s,t)-cut)*k*k
      const y=Math.max(cut,chord+crown*(1-k*k))+fall+base
      return [s,y+dy,t]
    }
    b.at(x,0,z,-angle,()=>{
      // 窄桥沿山道铺设踏石，桥侧压顶沿同一条坡线。
      const n=stairs?Math.ceil((Math.abs(c-a)+4*crown)/.153):Math.ceil(2*run/.53)
      const rail=narrow?.16:.238
      for(let j=0;j<n;j++) {
        const l=run*(2*j/n-1), h=run*(2*(j+1)/n-1)
        const mid=deck((l+h)*.5,0)[1]
        const p=(s:number,t:number,dy=0):XYZ=>stairs?[s,mid+dy,t]:deck(s,t,dy)
        const stone=shade(0x877767,1+.047*Math.cos(7.17*j))
        const width=w-.024
        const top=[p(l,-width),p(l,width),p(h,width),p(h,-width)]
        if(stairs) {
          slab(b,top,[stone,stone,shade(stone,.92),stone],0x594e43,.219)
          const lead=c>a?l:h, d=Math.sign(c-a)
          const tip=(t:number,k:number)=>p(lead+d*k,t,.004)
          b.face([tip(-w*.74,.008),tip(w*.67,.008),tip(w*.63,.028),tip(-w*.53,.043)],shade(stone,1.28))
        } else {
          // 凿石板错缝，缝下用整幅衬石封口。
          b.face(top.map(vertex=>move(vertex,-.014)),0x5d5348)
          const count=Math.ceil(2*w/.89)
          for(let k=0;k<count;k++){
            const edge=(m:number)=>width*(2*(m+(j%2&&m>0&&m<count?.38:0))/count-1)
            const left=edge(k)+.005, right=edge(k+1)-.005
            const tone=shade(stone,1+.052*Math.sin(j*2.17+k*7.71))
            b.face([p(l,left),p(l,right),p(h-.012,right),p(h-.012,left)],
              [tone,shade(tone,.93),tone,tone])
          }
        }
        for(const sign of [-1,1]){
          const cap=(s:number,t:number,dy=0)=>deck(s,t*sign,.255+.173*(1-(s/run)**2)+dy)
          const outer=w+.025, inner=w-rail
          const block=(lo:number,hi:number,edge:number,lip:number,dy:number)=>[
            cap(lo,edge,dy),cap(lo,lip,dy),cap(hi,lip,dy),cap(hi,edge,dy)]
          slab(b,block(l,h,inner,outer,-.065),0x514638,0x685847,.469)
          const tint=shade(0xa18b6e,1+.069*Math.cos(j*5.5))
          slab(b,block(l+.006,h-.006,inner-.025,outer+.025,0),tint,0x88735a,.078)
        }
      }
      // 拱券内外圈分别放样，拱脚也有实际厚度。桥台止于路板底面。
      const arc=(k:number,t:number,outside:boolean)=>{
        const q=k*Math.PI/11, radius=outside?half:half-.17
        return deck(radius*Math.cos(q),t,-.956+(outside?.835:.681)*Math.sin(q))
      }
      for(const sign of [-1,1]){
        const t=sign*w
        for(let k=0;k<11;k++){
          const l=arc(k,t,true),h=arc(k+1,t,true)
          const inner=arc(k,t,false), next=arc(k+1,t,false)
          const tone=shade(k===5?0xb5a084:0x98866e,1+.08*Math.sin(5.63*k))
          b.face([inner,next,h,l],[tone,shade(tone,.78),tone,tone])
          b.face([l,h,deck(h[0],t),deck(l[0],t)],0x5d5449)
          if(sign>0)b.face([inner,next,arc(k+1,-t,false),arc(k,-t,false)],0x473e35)
        }
        for(const end of [-1,1]){
          const s=end*half, tail=end*run
          b.face([deck(s,t),deck(tail,t),deck(tail,t,-.956),deck(s,t,-.956)],0x635748)
        }
        const s=sign*run
        b.face([deck(s,-w),deck(s,w),deck(s,w,-.956),deck(s,-w,-.956)],0x554a3b)
      }
    })
  }
}
