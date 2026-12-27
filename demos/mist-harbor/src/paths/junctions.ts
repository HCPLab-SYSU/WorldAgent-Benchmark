import type { XZ } from '../atlas.ts'
import type { Paving, Tint } from './surface.ts'
import type { Station } from './setts.ts'

export const roadLift=.049

type Panel = {
  poly:XZ[], tint:Tint, station?:Station
  left:number, right:number, top:number, bottom:number
}

// 每个路段是顺时针的凸多边形。沿另一条路的边依次裁切，
// 留在外面的部分互不相交，最后留下的交集是路口的通行面。
function divide(poly:XZ[],mask:XZ[],outside:XZ[][]) {
  const start=outside.length
  let inside=poly
  for(let i=0;i<mask.length;i++){
    const [x,z]=mask[i], [a,b]=mask[(i+1)%mask.length]
    const distance=([u,v]:XZ)=>(u-x)*(b-z)-(v-z)*(a-x)
    const keep:XZ[]=[], cut:XZ[]=[]
    let p=inside[inside.length-1], d=distance(p)
    for(const q of inside) {
      const h=distance(q)
      if((d>1e-7 && h< -1e-7)||(d< -1e-7 && h>1e-7)){
        const t=d/(d-h)
        const hit:XZ=[p[0]+(q[0]-p[0])*t,p[1]+(q[1]-p[1])*t]
        keep.push(hit)
        cut.push(hit)
      }
      if(h>=-1e-7)keep.push(q)
      if(h<=1e-7)cut.push(q)
      p=q
      d=h
    }
    if(keep.length<3){
      // 只有包围盒相交，撤销前几条边的无效切割。
      outside.length=start
      outside.push(poly)
      return
    }
    if(cut.length>=3)outside.push(cut)
    inside=keep
  }
  return inside
}

/** 按道路等级从低到高登记，路口只铺一次。主路的石纹贯穿路口，
 * 支路接到主路边界，交集内部不画路沿和水沟。 */
export function roadBed(surface:Paving) {
  const panels:Panel[]=[]
  function add(poly:XZ[],tint:Tint,station?:Station) {
    const xs=poly.map(p=>p[0]), zs=poly.map(p=>p[1])
    panels.push({poly,tint,station,left:Math.min(...xs),right:Math.max(...xs),
      top:Math.min(...zs),bottom:Math.max(...zs)})
  }
  function lay() {
    for(const [i,p] of panels.entries()){
      let pieces=[p.poly]
      const station=p.station
      const open:Station|undefined=station && ((x,z)=>{
        const [u,v,w]=station(x,z)
        return [u,v,w<0?-9:9]
      })
      for(let j=panels.length-1;j>=0 && pieces.length;j--){
        if(j===i || (j<i && !station))continue
        const q=panels[j]
        if(q.right<=p.left||q.left>=p.right||q.bottom<=p.top||q.top>=p.bottom)continue
        const outside:XZ[][]=[]
        for(const piece of pieces){
          const crossing=divide(piece,q.poly,outside)
          if(crossing && j<i)surface.cover(crossing,roadLift,p.tint,open)
        }
        pieces=outside
      }
      for(const piece of pieces)surface.cover(piece,roadLift,p.tint,station)
    }
  }
  return {add,lay}
}
export type RoadBed=ReturnType<typeof roadBed>
