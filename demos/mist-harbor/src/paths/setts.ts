import type { MeshLambertMaterial } from 'three'
import type { XYZ } from '../atlas.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import { Batch, shade } from '../paint.ts'
import { roadLift, type RoadBed } from './junctions.ts'
import { course, move } from './course.ts'
import { overCulvert } from './culvert.ts'

// Running distance, transverse distance and half-width in metres. Each
// section has its own cut, so even narrow uphill alleys keep their courses.
export type Station=(x:number,z:number)=>XYZ

export function stoneCourses(material:MeshLambertMaterial) {
  const paint=material.onBeforeCompile
  material.customProgramCacheKey=()=>'salt/street'
  material.onBeforeCompile=(shader,renderer)=>{
    paint.call(material,shader,renderer)
    shader.vertexShader='attribute vec3 street; varying vec3 vStreet;\n'+
      shader.vertexShader.replace('#include <begin_vertex>','#include <begin_vertex>\n vStreet=street;')
    shader.fragmentShader='varying vec3 vStreet;\n'+shader.fragmentShader.replace('#include <color_fragment>',`
      #include <color_fragment>
      if(vStreet.z<-.01) {
        // Worn cart tracks and small fieldstones lining the village lane.
        float verge=-vStreet.z-abs(vStreet.y);
        float rut=abs(abs(vStreet.y)-.81-.055*sin(vStreet.x*.57));
        float s=vStreet.x*2.35;
        float rock=fract(52.982*fract(floor(s)*.06711056));
        float rim=1.-smoothstep(.19,.25,verge);
        float joint=(1.-smoothstep(.0,.055,min(fract(s),1.-fract(s))))*(1.-smoothstep(.12,.6,fwidth(s)));
        diffuseColor.rgb*=.94+.1*smoothstep(.23,.73,verge)-.105*(1.-smoothstep(.06,.23,rut));
        diffuseColor.rgb=mix(diffuseColor.rgb,vec3(.25,.208,.162)*(.80+.36*rock-.27*joint),rim);
      } else if(vStreet.z>.01) {
        float inset=vStreet.z-abs(vStreet.y);
        float walk=vStreet.z>1.7 ? .69 : .15;
        vec2 pixel=max(fwidth(vStreet.xy),vec2(.0001));
        float blur=.012+pixel.y*.5;
        float curb=1.-smoothstep(walk-blur,walk+blur,inset);
        float gutter=(1.-smoothstep(.064-blur,.092+blur,abs(inset-walk-.098)))
          *(1.-smoothstep(.13,.69,pixel.y));
        // 石面和路沿分别取样。混合两个坐标系会把边界的石缝拉成锯齿。
        bool side=inset<walk;
        vec2 pitch=side ? vec2(.77,walk) : vec2(.34,.62);
        vec2 local=vec2(vStreet.x,side ? inset : vStreet.y);
        // 石匠留下的边沿和水磨缺口沿街道坐标固定，不随相机移动。
        vec2 worn=sin(local.yx*15.7+sin(local*8.4))+sin(local.yx*29.1+local*3.2)*.47;
        vec2 paving=(local+worn*(side?.0012:.0035))/pitch;
        vec2 fw=pixel/pitch;
        if(!side)paving.y+=mod(floor(paving.x),2.)*.5;
        vec2 cell=floor(paving);
        float salt=fract(52.982*fract(dot(cell,vec2(.06711056,.00583715))));
        vec2 joint=(.5-abs(fract(paving)-.5))*pitch;
        vec2 edge=1.-smoothstep(vec2(.0),vec2(.016)+pixel*.5,joint);
        float chamfer=1.-smoothstep(.004,.019+.014*salt+.38*(pixel.x+pixel.y),joint.x+joint.y);
        float cut=max(chamfer,max(edge.x,edge.y));
        float close=1.-smoothstep(.12,.64,max(fw.x,fw.y));
        vec2 rim=(1.-smoothstep(vec2(.011),vec2(.034)+pixel*.5,joint))*(1.-cut);
        float lip=dot(rim,sign(.5-fract(paving))*vec2(.097,.065));
        float value=1.+((salt-.5)*.286-.38*cut+lip)*close;
        value*=1.-.36*gutter;
        vec3 stone=mix(diffuseColor.rgb,vec3(.326,.273,.208),curb*.70);
        stone*=1.+vec3(.112,.012,-.123)*(salt-.5)*close;
        stone*=mix(vec3(1.),vec3(.836,.91,.965),gutter);
        diffuseColor.rgb=stone*value;
      }
    `)
  }
}

// Well Lane shares the last block of Clock Street in the opposite direction.
// Only the wider street owns the paving here. Neither side is a junction.
export const sharedBlock=(id:string,i:number)=>id==='R043' && i===5
const sections=site.roads.flatMap(r=>r.points.slice(1).flatMap(([x,z],i)=>{
  if(sharedBlock(r.id,i))return []
  const dx=r.points[i][0]-x,dz=r.points[i][1]-z
  return {x,z,dx,dz,inv:1/(dx*dx+dz*dz),r}
}))

const ways=site.quays.filter(q=>q.kind==='slipway').map(({polygon:[a,b,,d]})=>{
  const width=Math.hypot(b[0]-a[0],b[1]-a[1]), length=Math.hypot(d[0]-a[0],d[1]-a[1])
  const u=(b[0]-a[0])/width,v=(b[1]-a[1])/width
  return (x:number,z:number)=>{
    const across=(x-a[0])*u+(z-a[1])*v, along=(z-a[1])*u-(x-a[0])*v
    return across>-2.65 && across<width+2.65 && along>-.58 && along<length+.58
  }
})

/** Stop the edge stones at each junction. Also leave the approaches to
 * public squares clear of the higher wall that retains the side banks. */
function crossing(x:number,z:number,own:typeof site.roads[number]) {
  for(const {r,dx,dz,x:a,z:b,inv} of sections) {
    if(r===own)continue
    const u=x-a,v=z-b
    if(Math.abs(u)>Math.abs(dx)+5||Math.abs(v)>Math.abs(dz)+5)continue
    const t=Math.min(1,Math.max(0,(u*dx+v*dz)*inv))
    if((u-t*dx)**2+(v-t*dz)**2<(r.width*.5+.44)**2)return true
  }
  return false
}

function masonry(b:Batch,a:XYZ,c:XYZ,d:XYZ,e:XYZ,stone:number,depth:number) {
  b.face([a,c,d,e],[stone,shade(stone,.96),stone,shade(stone,1.056)])
  const tint=shade(stone,.69),toe=shade(stone,.39)
  for(const [u,v] of [[a,c],[c,d],[d,e],[e,a]])
    b.face([u,v,move(v,-depth),move(u,-depth)],[tint,tint,toe,toe])
}

/** Carry the stone paving from the landward end of each wooden pier up to
 * the fish market. Cut the kerb at the hauling path instead of blocking it. */
export function shorePaths(bed:RoadBed,gaps:XYZ[]) {
  for(const {kind,polygon:[a,b,c,d]} of site.quays) {
    if(kind!=='finger'||a[0]>-100||a[1]<10)continue
    const x=(c[0]+d[0])*.5,z=(c[1]+d[1])*.5
    const w=Math.min(1.75,.5*Math.hypot(b[0]-a[0],b[1]-a[1]))
    let best=18,dx=0,dz=0
    for(const s of sections){
      if(s.r.id!=='R036')continue
      const t=Math.max(0,Math.min(1,((x-s.x)*s.dx+(z-s.z)*s.dz)*s.inv))
      const u=s.x+t*s.dx-x,v=s.z+t*s.dz-z
      if(Math.hypot(u,v)<best){dx=u;dz=v;best=Math.hypot(u,v)}
    }
    if(best>=18||best<2.5)continue
    const u=dx/best,v=dz/best
    const [s]=course([[x,0,z],[x+dx,0,z+dz]],2*w)
    bed.add([s.point(0,-w),s.point(0,w),s.point(1,w),s.point(1,-w)].map(([a,,b])=>[a,b]),
      ()=>0x887f72,(a,b)=>[(a-x)*u+(b-z)*v,(b-z)*u-(a-x)*v,w])
    gaps.push([x+dx-u*1.8,w+.65,z+dz-v*1.8])
  }
}

// 把铸铁箅子嵌进街沿排水带。按纵横坡拟合一块刚性铁板，
// 碰到坡折则让开，避免铁条的一端悬起或没入石板。
function grate(b:Batch,x:number,z:number,dx:number,dz:number) {
  const point=(u:number,v:number)=>[x+dx*u-dz*v,z+dz*u+dx*v] as const
  const level=(u:number,v:number)=>terrainHeight(...point(u,v))
  const h=level(0,0), a=(level(.3,0)-level(-.3,0))/.6,c=(level(0,.126)-level(0,-.126))/.252
  for(let i=-6;i<=6;i++)for(let j=-4;j<=4;j++){
    const u=i*.05,v=j*.0315
    if(Math.abs(level(u,v)-h-a*u-c*v)>.003)return
  }
  const at=(u:number,v:number,y:number):XYZ=>{
    const [m,n]=point(u,v)
    return [m,h+roadLift+a*u+c*v+y,n]
  }
  const plate=(l:number,r:number,back:number,front:number,y:number,tone:number,depth:number)=>{
    masonry(b,at(l,back,y),at(l,front,y),at(r,front,y),at(r,back,y),tone,depth)
  }
  plate(-.30,.30,-.126,.126,.0045,0x272727,.021)
  const frame=0x665b50
  for(const sign of [-1,1]){
    const x=sign*.274,z=sign*.106
    plate(x-.018,x+.018,-.118,.118,.013,frame,.009)
    plate(-.256,.256,z-.012,z+.012,.013,frame,.009)
    for(const edge of [-.085,.085]) {
      const peak=at(x,edge,.02)
      const rim=(j:number)=>at(x+.013*Math.cos(j*Math.PI/3),edge-.013*Math.sin(j*Math.PI/3),.0125)
      for(let j=0;j<6;j++)b.face([peak,rim(j),rim(j+1)],0x948066)
    }
  }
  for(let j=-4;j<=4;j++){
    const x=j*.054
    b.face([at(x-.015,-.094,.012),at(x-.015,.094,.012),at(x+.015,.094,.012),
      at(x+.015,-.094,.012)],j%3?0x6c6860:0x7a6c59)
    for(const side of [-1,1])b.face([at(x+side*.015,-.094,.012),at(x+side*.015,.094,.012),
      at(x+side*.021,.094,.0045),at(x+side*.021,-.094,.0045)],0x484442)
  }
}

export function shoulders(blocks:Map<number,Batch>,r:typeof site.roads[number],gaps:XYZ[]) {
  if(r.width<3.4)return
  const line=r.points.map(([x,z]):XYZ=>[x,0,z])
  for(const [index,{point:p,run,half:w}] of course(line,r.width).entries()) {
    if(sharedBlock(r.id,index)||(!index&&(r.id==='R036'||r.id==='R037')))continue
    // A long chord can disappear into the bank at a break of slope.
    // Keep long coping blocks on level ground, split only uneven spans.
    const count=Math.ceil(run/1.08)
    for(let i=0;i<count;i++) {
      if(overCulvert(r,index+1,i*run/count,(i+1)*run/count))continue
      for(const side of [-1,1]) {
        const edge=side*(w-.69)
        const t=(i+.5)/count
        const [x,,z]=p(t,edge)
        if(crossing(x,z,r)||ways.some(inside=>inside(x,z))) continue
        if((Math.abs(x+241)<3.64 && z>104 && z<112) ||
          (r.id==='R039'&&x>-261&&x<-223))continue
        if(gaps.some(([a,radius,c])=>(x-a)**2+(z-c)**2<radius*radius))continue
        const id=Math.floor(x/99)*100+Math.floor(z/99)
        let b=blocks.get(id)
        if(!b){b=new Batch(121-id); blocks.set(id,b)}
        const u=(i+.008)/count,v=(i+.992)/count
        const pt=(q:number,l:number,h:number):XYZ=>{
          const [a,,c]=p(q,l*side)
          const [m,,n]=p(q,Math.min(l,w)*side)
          return [a,terrainHeight(m,n)+h,c]
        }
        const stone=shade(0xb5a28a,.87+.19*b.rng())
        const inner=w-.69, outer=w-.5
        const kerb=(left:number,right:number,depth:number)=>{
          const mid=(left+right)*.5
          const uneven=(l:number)=>Math.abs(pt(mid,l,0)[1]-(pt(left,l,0)[1]+pt(right,l,0)[1])*.5)>.028
          if(depth<2 && (uneven(inner)||uneven(outer))){
            kerb(left,mid,depth+1)
            kerb(mid,right,depth+1)
            return
          }
          masonry(b!,pt(left,inner,.15),pt(right,inner,.15),pt(right,outer,.15),pt(left,outer,.15),stone,.245)
        }
        kerb(u,v,0)
        if(i>=2&&i<count-2&&i%11===(side>0?5:9)){
          const [a,,c]=p(0),[m,,n]=p(1)
          const [x,,z]=p(t,side*(inner-.165))
          if(!crossing(x,z,r))grate(b,x,z,(m-a)/run,(n-c)/run)
        }
        // Short blocks back the uphill shoulder. Keep frontage paths open.
        const [a,,c]=p(t,w*side)
        const [m,,n]=p(t,(w+1.25)*side)
        const rise=terrainHeight(m,n)-terrainHeight(a,c)
        if(crossing(a,c,r)||a>-82||c<25||
          gaps.some(([x,radius,z])=>(x-a)**2+(z-c)**2<radius*radius))continue
        // 上城路下方的窄台地掩住了挡墙后的落差，沿这一侧再探到两米处。
        let cliff=rise<-.88
        if(!cliff&&r.id==='R040'&&index===1&&side===1&&rise<-.4){
          const [farX,,farZ]=p(t,(w+2)*side)
          cliff=terrainHeight(farX,farZ)-terrainHeight(a,c)<-4
        }
        if(cliff) {
          // A low stone sill and iron handrail protect the downhill edge.
          const left=i/count,right=(i+1)/count
          masonry(b,pt(u,w-.18,.235),pt(v,w-.18,.235),pt(v,w,.235),pt(u,w,.235),stone,.42)
          for(const q of [left+.035/count,right-.035/count])
            b.beam(pt(q,w-.09,.2),pt(q,w-.09,1.015),.047,0x393e3e)
          for(const h of [.59,1.01])b.beam(pt(left,w-.09,h),pt(right,w-.09,h),.053,0x41484a)
          continue
        }
        if(rise<.41)continue
        const h=.19+Math.min(.74,rise*.77)
        masonry(b,pt(u,w,h),pt(v,w,h),pt(v,w+.34,h),pt(u,w+.34,h),shade(stone,.84),h+.22)
        masonry(b,pt(u,w-.038,h+.088),pt(v,w-.038,h+.088),
          pt(v,w+.378,h+.088),pt(u,w+.378,h+.088),stone,.105)
      }
    }
  }
}
