import {Color,DataTexture,LinearFilter,Vector3} from 'three'
import {site} from '../site.ts'
import {plans,type XYZ} from '../atlas.ts'
import {pendants} from './interior.ts'

// Two diffuse transfers between the six surfaces of each room, solved
// in linear RGB. Independent cells stop energy at the clinic partitions
// and between the three pump bays. Doors and furnishings are approximated.
type Cell={center:XYZ,size:XYZ,lights:XYZ[],window:number}
const rooms:Cell[]=[]
function addScaled(a:Color,b:Color,k:number){
  a.r+=b.r*k
  a.g+=b.g*k
  a.b+=b.b*k
}
function room(origin:readonly number[],shift:XYZ,size:XYZ,lights:XYZ[],window:number){
  const center=shift.map((v,i)=>v+origin[i]) as XYZ
  rooms.push({center,size,lights:lights.map(p=>p.map((v,i)=>v-shift[i]) as XYZ),window})
}
for(const [i,lamp] of pendants.pump.entries())room(plans.pumpHall,[8*i-8,2.42,0],[7.8,4.84,8.4],[lamp],4)
room(plans.clinic,[-5.64,1.94,0],[6.08,3.88,13.45],pendants.clinic.slice(1,3),1)
room(plans.clinic,[.48,1.94,-2.33],[6.1,3.88,8.83],[pendants.clinic[0]],5)
room(plans.clinic,[4.95,1.85,0],[2.82,3.7,13.4],[pendants.clinic[3]],0)
room(plans.radio,[0,1.78,0],[7.4,3.56,8.4],[[-.5,1.65,.1]],1)
room(plans.shelter,[0,1.76,0],[9.2,3.52,6.66],pendants.ticket,5)

function solve(cell:Cell){
  const surfaces=Array.from({length:6},(_,i)=>{
    const axis=i>>1, a=(axis+1)%3,b=(axis+2)%3
    const p=new Vector3().setComponent(axis,(i%2?-.5:.5)*cell.size[axis])
    const n=p.clone().normalize().negate()
    const area=cell.size[a]*cell.size[b]
    const albedo=new Color([0xb2adb0,0xabbab9,0xd2d4cb,0x977a60,0x94acb8,0xbcb6ab][i])
    // A diffuse sky aperture and the actual hanging lamp positions.
    const energy=new Color(.026,.03,.04)
    if(i===cell.window)energy.add(new Color(.65,.84,1.09))
    for(const light of cell.lights){
      const l=new Vector3(...light).sub(p)
      const r=l.lengthSq()
      addScaled(energy,new Color(1,.67,.41),2.6*Math.max(0,l.normalize().dot(n))/(r+1.5))
    }
    if(i===3)energy.add(new Color(.64,.56,.47))
    return {p,n,area,albedo,energy}
  })
  const links=surfaces.map(a=>{
    const weights=surfaces.map(b=>{
      const delta=b.p.clone().sub(a.p), r=delta.lengthSq()
      if(r===0)return 0
      delta.normalize()
      return b.area*Math.max(0,a.n.dot(delta))*Math.max(0,-b.n.dot(delta))/(Math.PI*r+.5*b.area)
    })
    const sum=Math.max(1,weights.reduce((v,w)=>v+w,0))
    return weights.map(w=>w/sum)
  })
  let outgoing=surfaces.map(s=>s.energy.clone().multiply(s.albedo))
  const result=outgoing.map(c=>c.clone())
  for(let step=0;step<2;step++){
    outgoing=surfaces.map((s,i)=>{
      const incoming=new Color(0,0,0)
      links[i].forEach((weight,j)=>addScaled(incoming,outgoing[j],weight))
      return incoming.multiply(s.albedo)
    })
    result.forEach((c,i)=>c.add(outgoing[i]))
  }
  return result
}

// Bake a small lookup of the six wall radiances. A normal-weighted lookup
// below gives floors, walls, faces and the underside of beams different fill.
const rows=rooms.map(solve)
function lookup(data:Uint8Array<ArrayBuffer>,w:number,h:number){
  const t=new DataTexture(data,w,h)
  t.minFilter=t.magFilter=LinearFilter
  t.needsUpdate=true
  return t
}
const table=new Uint8Array(6*rooms.length*4)
rows.forEach((row,y)=>row.forEach((c,x)=>{
  const i=(y*6+x)*4
  table.set(c.toArray().map(v=>Math.min(255,Math.round(v*210))),i)
  table[i+3]=255
}))
export const panels=lookup(table,6,rooms.length)

// Street reflectors carry the limewash supplied by the building generator.
// Rasterize the plan and trace each texel to the nearest facade in 12
// directions. Occluded houses cannot light the opposite side of a block.
const pigments=new Map<number,Color>()
export function limewash(index:number,color:number){pigments.set(index,new Color(color))}
let atlas:DataTexture|undefined
export function streetBounce(){
  if(atlas)return atlas
  const w=896,h=512, ids=new Uint16Array(w*h),field=new Uint8Array(w*h*4)
  const lots=site.buildings.map((p,index)=>{
    const cx=p.x+800,cz=p.z+224,c=Math.cos(p.yaw),s=Math.sin(p.yaw)
    const r=Math.hypot(p.width,p.depth)*.5+1
    if(index>=15)for(let z=Math.max(0,Math.floor(cz-r));z<Math.min(h,cz+r);z++)
      for(let x=Math.max(0,Math.floor(cx-r));x<Math.min(w,cx+r);x++){
        const dx=x+.5-cx,dz=z+.5-cz
        if(Math.abs(c*dx+s*dz)<p.width*.5&&Math.abs(c*dz-s*dx)<p.depth*.5)ids[z*w+x]=index
      }
    return {cx,cz,c,s,p,dye:pigments.get(index)??new Color(0xb2a592)}
  })
  const rays=Array.from({length:12},(_,i)=>{
    const a=Math.PI*(i+.5)/6
    return Array.from({length:14},(_,j)=>Math.round((j+1)*Math.cos(a))+w*Math.round((j+1)*Math.sin(a)))
  })
  const done=new Uint8Array(w*h)
  for(const {cx,cz,p} of lots.slice(15)){
    const r=Math.hypot(p.width,p.depth)*.5+14
    for(let z=Math.max(15,Math.floor(cz-r));z<Math.min(h-15,cz+r);z++)
    for(let x=Math.max(15,Math.floor(cx-r));x<Math.min(w-15,cx+r);x++){
      const k=z*w+x
      if(done[k])continue
      done[k]=1
      const sum=new Color(0,0,0)
      let cover=0,level=0
      for(const ray of rays)for(let j=0;j<ray.length;j++){
        const id=ids[k+ray[j]]
        if(!id||id===ids[k])continue
        const b=lots[id]
        const u=x+.5-b.cx,v=z+.5-b.cz
        const a=b.c*u+b.s*v,d=b.c*v-b.s*u
        const sun=Math.abs(a)/b.p.width>Math.abs(d)/b.p.depth?
          -Math.sign(a)*(.89*b.c+.267*b.s):Math.sign(d)*(.89*b.s-.267*b.c)
        const weight=(1-j/14)*Math.min(1,b.p.height/(j+1))/12
        addScaled(sum,b.dye,weight*(.21+.92*Math.max(0,sun)))
        cover+=weight
        level+=weight*b.p.level
        break
      }
      field.set([sum.r,sum.g,sum.b,cover?level/(85*cover):0].map(v=>Math.round(Math.min(255,Math.max(0,v*255)))),4*k)
    }
  }
  atlas=lookup(field,w,h)
  return atlas
}
const vec=(p:XYZ)=>'vec3('+p.map(n=>n.toFixed(3)).join(',')+')'
export const bounceGLSL=`
uniform sampler2D streetIrradiance;
uniform sampler2D roomRadiance;
uniform float bounceGain;
vec3 panelLight(int i,int cell){
  return texelFetch(roomRadiance,ivec2(i,cell),0).rgb*1.2143;
}
vec3 indirectRoom(vec3 p,vec3 n){
  const vec3 center[8]=vec3[8](${rooms.map(r=>vec(r.center)).join(',')});
  const vec3 span[8]=vec3[8](${rooms.map(r=>vec(r.size)).join(',')});
  int cell=0;
  if(p.z<0.)cell=int(clamp(floor((p.x+52.878)/8.)+1.,0.,2.));
  else if(p.x>48.)cell=p.x<60.922?3:(p.x>67.042?5:4);
  else cell=p.x< -57.?6:7;
  vec3 q=clamp(2.*(p-center[cell])/span[cell],-1.,1.);
  vec3 plus=max(n,0.),minus=max(-n,0.);
  // Nearby patches occupy more of the receiving hemisphere. Reduce
  // indirect light at wall/ceiling joints without darkening a flat wall.
  vec3 edge=abs(q);
  float crease=max(min(edge.x,edge.y),max(min(edge.x,edge.z),min(edge.z,edge.y)));
  float visibility=1.-.52*smoothstep(.62,1.,crease);
  vec3 x=panelLight(0,cell),xx=panelLight(1,cell);
  vec3 y=panelLight(2,cell),yy=panelLight(3,cell);
  vec3 z=panelLight(4,cell),zz=panelLight(5,cell);
  vec3 wp=(.101+.37*plus*plus)*(1.+.62*q);
  vec3 wm=(.101+.37*minus*minus)*(1.-.62*q);
  return visibility*(x*wp.x+xx*wm.x+y*wp.y+yy*wm.y+z*wp.z+zz*wm.z);
}
`
