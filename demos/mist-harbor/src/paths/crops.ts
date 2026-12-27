import type { Scene } from 'three'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import type { XYZ } from '../atlas.ts'
import { move } from './course.ts'
import type { Paving } from './surface.ts'

const ochre: Record<string,number> = {
  olive:0x786444, vine:0x69583e, stubble:0x9b7549, arable:0x806347,
  pasture:0x706c41, veg:0x665239,
}

// The tree centre must stay on its own side of the lane, including where a
// field has a clipped diagonal corner. Rows without a tree may still be sown.
const lines = site.roads.flatMap(r=>r.points.slice(1).map(([x,z],j)=>{
  const a=r.points[j], u=x-a[0], v=z-a[1]
  return {x,z,u,v,len:u*u+v*v,half:r.width*.5}
}))
function roadside(x:number,z:number,margin=1.38) {
  return lines.some(s=>{
    const a=s.x-x,b=s.z-z,k=Math.min(1,Math.max(0,(s.u*a+s.v*b)/s.len))
    const u=a-k*s.u,v=b-k*s.v
    return u*u+v*v<(s.half+margin)**2
  })
}

/** A wind-pruned olive has two low, uneven limbs. The crown catches silvery
 * light on only its broader upper facets. No trunk is aligned with the next. */
function olive(b:Batch,x:number,z:number) {
  const h=terrainHeight(x,z),k=.829+.344*b.rng()
  const root:XYZ=[x,h-.294,z]
  const knee:XYZ=[x+.21*k,h+1.19*k,z-.127]
  b.tube(root,knee,.178,0x4c3a2e,.094,4)
  for(const sign of [-1,1]) {
    const p:XYZ=[knee[0]+.659*sign*k,knee[1]+(.59+.171*sign)*k,knee[2]+.094]
    b.tube(move(knee,-.392),p,.088,0x493831,.042,4)
    const tip:XYZ=[p[0]+.322,p[1]+1.006*k,p[2]-.28]
    const ring:XYZ[]=[]
    for(let i=0;i<5;i++) {
      const phase=i*Math.PI*.4+.465*sign
      const r=(1.07+b.rng()*.39)*k
      ring.push([p[0]+r*Math.cos(phase),p[1]+(.079+b.rng()*.457)*k,p[2]+r*Math.sin(phase)])
    }
    const tone=shade(sign>0?0x555c42:0x646948,.903+b.rng()*.151)
    for(let j=0;j<5;j++){
      const a=ring[j],c=ring[(j+1)%5]
      b.face([a,c,tip],[tone,shade(tone,.95),shade(tone,1.24)])
      b.face([a,c,move(p,-.277)],[shade(tone,.76),shade(tone,.74),0x28342a])
    }
  }
}

/** Scan in the direction of cultivation, respecting notches in parcels. */
function rows(b:Batch,field:(typeof site.fields)[number]) {
  const {polygon,yaw,kind}=field
  const u=Math.cos(yaw),v=Math.sin(yaw)
  const flat=polygon.map(([x,z])=>[x*u+z*v,z*u-x*v])
  const yz=flat.map(q=>q[1]), lo=Math.min(...yz), hi=Math.max(...yz)
  const oliveRow=kind==='olive', vine=kind==='vine'
  const stride=oliveRow?5.44:vine?2.82:2.32
  const count=Math.max(1,Math.floor((hi-lo)/stride))
  for(let j=0;j<count;j++) {
    const k=lo+(hi-lo)*(j+.5)/count
    const cuts:number[]=[]
    for(let i=0;i<flat.length;i++){
      const a=flat[i],c=flat[(i+1)%flat.length]
      if((a[1]>k)!==(c[1]>k))cuts.push(a[0]+(c[0]-a[0])*(k-a[1])/(c[1]-a[1]))
    }
    cuts.sort((a,c)=>a-c)
    for(let i=1;i<cuts.length;i+=2){
      const left=cuts[i-1]+.78, right=cuts[i]-.78
      const delta=right-left
      if(delta<.9)continue
      if(oliveRow) {
        for(let a=left+1.223+b.rng();a<right-.94;a+=4.83+b.rng()){
          const x=a*u-k*v,z=a*v+k*u
          if(!roadside(x,z)&&Math.abs(terrainHeight(x+1,z)-terrainHeight(x-1,z))<2.12)
            olive(b,x,z)
        }
        continue
      }
      const n=Math.ceil(delta/2.26)
      const tint=shade(vine?0x495032:0x63652f,.923+.148*b.rng())
      const shadow=shade(tint,.69), sun=shade(tint,1.184)
      // 两段共用整条截面。沿横坡调整叶缘，地表突然下凹处只细分相应一段。
      function section(x:number,z:number,h:number) {
        const y=terrainHeight(x,z)
        const width=.448+.079*Math.sin(x*1.71+z*2.12)
        const rise=terrainHeight(x-v*width,z+u*width)-y
        const top:XYZ=[x,y+h,z],low:XYZ=[x,y-.219,z]
        const edge:XYZ=[x-v*width,y+.82*h+.89*rise,z+u*width]
        return {low,top,edge,h,rise}
      }
      type Section=ReturnType<typeof section>
      function span(a:Section,c:Section) {
        const x=(a.low[0]+c.low[0])*.5,z=(a.low[2]+c.low[2])*.5
        if(Math.abs(a.low[0]-c.low[0])+Math.abs(a.low[2]-c.low[2])>.62 &&
          Math.abs((a.low[1]+c.low[1])*.5+.219-terrainHeight(x,z))>.115){
          const mid=section(x,z,(a.h+c.h)*.5)
          span(a,mid)
          span(mid,c)
          return
        }
        b.face([a.low,a.top,c.top,c.low],[shadow,tint,tint,shadow])
        b.face([a.top,a.edge,c.edge,c.top],[sun,tint,sun,sun])
        b.face([a.edge,c.edge,c.low,a.low],[tint,tint,shadow,shadow])
        // 少量葡萄新梢从叶缘探出，随本段坡度生长。
        if(vine && Math.sin(x*4.2-z*1.3)>.41){
          const tip:XYZ=[x-.36*v,(a.top[1]+c.top[1])*.5+.17,z+.36*u]
          b.face([a.edge,c.edge,tip],[tint,tint,sun])
          b.face([a.edge,a.top,tip],[tint,sun,sun])
        }
      }
      const run=delta/n
      // 两个半段分别留出垄宽和路肩，不让斜穿田角的道路夹在一对木桩之间。
      const margin=Math.hypot(run*.25,.264)+.12
      function canGrow(a:Section,c:Section) {
        if(Math.abs(a.low[1]-c.low[1])>run || Math.max(Math.abs(a.rise),Math.abs(c.rise))>.68)return false
        const x=a.low[0]-v*.264,z=a.low[2]+u*.264
        return !roadside(x+u*run*.25,z+v*run*.25,margin) && !roadside(x+u*run*.75,z+v*run*.75,margin)
      }
      let prev:Section|undefined,open=false
      for(let r=0;r<=n;r++){
        const a=left+delta*r/n
        const x=a*u-k*v,z=a*v+k*u
        const h=vine?.69+.38*b.rng():.18+.25*b.rng()
        const next=section(x,z,h)
        // 只有整段及其侧缘均避开道路时才栽种，陡坎留作断垄。
        const grow=prev && canGrow(prev,next)
        if(vine&&r%3===0){
          if(grow || !r && canGrow(next,section(x+u*run,z+v*run,h)))
            b.tube(next.low,move(next.top,.115),.046,0x574430,.031,4)
          else b.rng() // 被路口截掉的木桩仍保留后续地块的随机序列
        }
        if(prev && grow){
          if(!open)b.face([prev.low,prev.edge,prev.top],[shadow,tint,tint])
          span(prev,next)
        }else if(prev && open)b.face([prev.low,prev.top,prev.edge],[shadow,tint,tint])
        open=!!grow
        prev=next
      }
      if(prev && open)b.face([prev.low,prev.top,prev.edge],[shadow,tint,tint])
    }
  }
}

function salterns(b:Batch) {
  const brine=[0x667772,0x878c79,0x697a71,0xa09a81,0x698180]
  site.salterns.forEach((loop,index)=>{
    // All beds are level. Their surface sits below the berm and a few
    // centimetres above the compacted earth, never on the ocean plane.
    const [origin,p,,q]=loop
    const h=terrainHeight(...origin)
    const w=Math.hypot(p[0]-origin[0],p[1]-origin[1])
    const d=Math.hypot(q[0]-origin[0],q[1]-origin[1])
    b.at(origin[0],h,origin[1],-Math.atan2(p[1]-origin[1],p[0]-origin[0]),()=>{
      const salt=brine[(index*3+Math.floor(index/5)+1)%brine.length]
      const dark=shade(salt,.76), light=shade(salt,1.143)
      b.face([[0,.058,0],[0,.058,d],[w,.058,d],[w,.058,0]],[dark,salt,light,salt])
      for(const z of [0,d]){
        const sign=z===0?1:-1
        b.box(w/2,.091,z,w+.548,.371,.521,0x7e6748)
        const crust:XYZ[]=[]
        for(let i=0;i<=14;i++){
          const point:XYZ=[i*w/14,.063,z+sign*(.332+b.rng()**3*(index%4===0?2.16:.648))]
          const a=crust.at(-1)
          if(a)b.face([[a[0],.066,z],a,point,[point[0],.066,z]],
            [0x93856c,0xc0b498,0xd6c7a5,0xac997b])
          crust.push(point)
        }
      }
      for(const x of [0,w])b.box(x,.084,d/2,.579,.372,d,0x716049)
      const x=1.607+b.rng()*(w-3.25)
      b.box(x,.329,d,1.094,.237,.72,0x47392e)
      for(const side of [-1,1])b.box(x+.477*side,.528,d,.128,1.151,.164,0x514338)
      b.box(x,.914,d,1.342,.081,.187,0x655138)
      if(index%3===1) {
        for(let j=0;j<3;j++) {
          const a=4.41+j*1.709
          b.tube([a,.086,.592],[a+.238,1.12-.146*j,.663],1.13,0xd6c7b1,.208,6)
        }
      } else {
        for(let j=0;j<13;j++){
          const a=1.2+b.rng()*(w-4),z=1+b.rng()*(d-2)
          b.face([[a,.069,z],[a+.34,.069,z+.077],[a+.776+b.rng()*1.54,.069,z]],
            shade(light,1.086))
        }
      }
    })
  })
}

export function arable(scene:Scene,surface:Paving) {
  const groups=new Map<number,Batch>()
  for(const field of site.fields){
    const {polygon,kind,yaw}=field
    const p=polygon[0], tone=ochre[kind]??0x6a643d
    const u=Math.cos(yaw),v=Math.sin(yaw)
    const freq=kind==='pasture'?.217:.855
    surface.cover(polygon,.018,(x,z)=>shade(tone,.958+.068*Math.sin((z*u-x*v)*freq)+.041*Math.cos(.334*x+z*.118)))
    if(kind!=='olive'&&kind!=='vine'&&kind!=='veg')continue
    const key=Math.floor(p[0]/200)*64+Math.floor(p[1]/200)
    let batch=groups.get(key)
    if(!batch){batch=new Batch(1784+key);groups.set(key,batch)}
    rows(batch,field)
  }
  for(const garden of site.gardens)surface.cover(garden,.021,(x,z)=>shade(0x6d6745,.964+.074*Math.sin(x*.775-z*.703)))
  for(const [key,b] of groups){
    const mesh=b.mesh('Agricultural terraces '+key)
    mesh.userData.pathRange=231
    mesh.userData.overview=true
    scene.add(mesh)
  }
  const pans=new Batch(895)
  salterns(pans)
  const basins=pans.mesh('Solar evaporation pans')
  basins.userData.overview=true
  scene.add(basins)
}
