import { site, type Parcel } from '../site.ts'
import type { XYZ, XZ } from '../atlas.ts'
import { ground } from '../terrain.ts'
import { shade } from '../paint.ts'
import { coal, fir, iron, pitch, slack, smoked, wet } from './masonry.ts'
import { stack } from './tiles.ts'
import { casement, pitches, render, turn, type Courses } from './streets.ts'

/** Sliding doors run to either side of the slip. Openings are full depth
 * at the shipwright's bay, leaving a shaded space under the travelling hoist. */
function entry(c:Courses,width:number,head:number) {
  const {shell,joinery,hardware}=c
  const span=width/2
  for (const s of [-1,1]) {
    const x=s*span*.496, metal=s<0?0x515349:0x485049
    shell.box(x,head/2,.089,span*.988,head,.18,metal)
    for(const f of [-1,1]) {
      joinery.box(x+span*f*.475,head/2,.206,.083,head,.103,pitch)
      joinery.beam([x-span*f*.472,.166,.194],[x+span*f*.472,head-.151,.194],.091,smoked)
    }
    joinery.box(x,.216,.193,.968*span,.182,.062,iron)
    joinery.box(x,head-.138,.193,.968*span,.143,.069,iron)
    for(let j=-4;j<=4;j++)hardware.box(x+j*span*.097,head*.5,.184,.031,head-.111,.027,0x333936)
    hardware.box(x-.352*s*span,1.231,.227,.223,.449,.06,coal)
    hardware.box(x-.352*s*span,1.231,.275,.044,.264,.079,0x827157)
    for(const f of [-1,1])hardware.tube([x+f*.311*span,head+.087,.148],[x+f*.311*span,head+.087,.261],.103,coal)
  }
  const slots=1.541
  shell.box(0,head+.123,.124,width*slots,.139,.198,coal)
  joinery.box(0,head+.263,.179,width*slots+.376,.088,.454,0x5f5b4f,.143)
  joinery.box(0,.023,-.144,width,.053,1.198,0x584f46)
}

/** The shed and the slipway have different bearings. Project the four rails
 * to the front wall in the shed's frame; the opening is offset toward the
 * slip, with both sliding leaves stacked under the western bank of windows. */
function slipPortal(c:Courses,p:Parcel,w:number,d:number,eave:number,head:number,color:number) {
  const {shell,joinery,hardware}=c
  const [a,b]=site.quays.find(q=>q.kind==='slipway'&&q.name==='修船滑道')!.polygon
  const angle=-p.yaw, cos=Math.cos(angle),sin=Math.sin(angle)
  const local=([x,z]:XZ):XZ=>[(x-p.x)*cos-(z-p.z)*sin,(x-p.x)*sin+(z-p.z)*cos]
  const [x0,z0]=local(a), [x1,z1]=local(b)
  const slope=(z1-z0)/(x1-x0)
  const rise=Math.max(3.38,ground((a[0]+b[0])/2,(a[1]+b[1])/2)+.126)-ground(p.x,p.z)-.086
  const end=(f:number):XYZ=>[x0+(x1-x0)*f,rise+.157,z0+(z1-z0)*f]
  const inside=(f:number,z:number,y:number):XYZ=>{
    const [x,,to]=end(f)
    return [x+slope*(to-z),y,z]
  }
  const front=d/2, portal=inside(.5,front,0)[0]
  const half=(inside(.827,front,0)[0]-portal)+.421
  const threshold=(f:number)=>inside(f,front,.123)
  shell.face([end(.128),end(.872),threshold(.872),threshold(.128)].map(([x,y,z]):XYZ=>[x,y-.135,z]),0x534c41)
  for(const f of [.173,.274,.726,.827]){
    joinery.beam(end(f),threshold(f),.119,iron)
    joinery.beam(threshold(f),inside(f,front-3.122,.123),.119,iron)
  }
  for (let k=1;k<=3;k++) {
    const point=(f:number):XYZ=>{
      const [x,y,z]=end(f), [u,v,q]=threshold(f)
      return [x+(u-x)*k/4,y+(v-y)*k/4-.096,z+(q-z)*k/4]
    }
    hardware.beam(point(.146),point(.867),.149,pitch)
  }
  for(let j=0;j<5;j++){
    const z=front-.55*j
    hardware.beam(inside(.137,z,.055),inside(.864,z,.055),.122,pitch)
  }
  const far=portal-half, near=portal+half
  const side=w/2+far
  turn(c,0,0,front,0,()=>{
    turn(c,-w/2+side/2,0,0,0,()=>render(shell,side,eave,color))
    turn(c,(w/2+near)/2,0,0,0,()=>render(shell,w/2-near,eave,color))
    shell.box(portal,eave-(eave-head)/2,-.071,2*half,eave-head,.143,color)
    casement(c,-w/2+2.037,1.577,2.747,3.497,.213)
    for(const x of [near,far,-w/2+.235]) shell.box(x,eave*.5,.046,.265,eave,.249,0x533127)
    shell.box(0,head+.107,.194,w-.33,.193,.208,coal)
    joinery.box(0,head+.286,.189,w-.17,.123,.368,0x574c44)
    const leaf=far-half*.544
    joinery.box(leaf-.611,head/2,.044,half,head,.104,0x464a45)
    shell.box(leaf,head/2,.161,half,head,.13,0x425252)
    for(const s of [-1,1]){
      joinery.beam([leaf+s*half*.481,.17,.241],[leaf-s*half*.481,head-.097,.241],.088,smoked)
      joinery.box(leaf+s*half*.484,head/2,.213,.117,head,.129,pitch)
      hardware.tube([leaf+s*.391*half,head+.079,.219],[leaf+s*.391*half,head+.079,.369],.145,iron)
      hardware.box(leaf+s*.39*half,1.328,.25,.163,.386,.063,coal)
    }
    for(let i=-6;i<=6;i++)hardware.box(leaf+i*half/14,head*.5,.231,.02,head-.227,.015,0x333734)
    for(const x of [far+.221,near-.221])slack(joinery,[x,head-.22,-.132],[x,head-.516,-d+.12],.679,.024)
    for(let i=0;i<3;i++){
      const z=-7.419-i*1.6
      joinery.box(portal,.507,z,5.231,.277,.482,smoked)
      for (const s of [-1,1]) {
        joinery.box(portal+s*2.471,.241,z,.553,.472,.682,wet)
        joinery.beam([portal+s*2.356,.594,z],[portal+s*2.973,1.894,z],.194,fir)
      }
    }
  })
  turn(c,portal,0,0,0,()=>trolley(c,head+.512,d))
}

function trolley(c:Courses,y:number,depth:number) {
  const {shell,joinery,hardware}=c
  const point=depth*.55
  shell.box(0,y,.61,.182,.33,depth+.68,0x63382e)
  for(const s of [-1,1])joinery.box(0,y+s*.178,.61,.338,.06,depth+.68,0x70382e)
  joinery.box(0,y-.116,point,.561,.422,.731,0x453632)
  joinery.tube([-.442,y-.289,point],[.442,y-.289,point],.198,iron)
  for(const s of [-1,1]) {
    hardware.tube([s*.286,y-.369,point],[s*.138,y-1.831,point],.019,coal,.019,6)
    hardware.tube([s*.438,y-.289,point],[s*.517,y-.289,point],.156,0x76614a)
  }
  hardware.tube([0,y-1.839,point-.103],[0,y-1.839,point+.102],.161,iron)
  hardware.beam([0,y-1.941,point],[0,y-2.242,point],.057,0x6d5447)
  hardware.beam([0,y-2.242,point],[.168,y-2.144,point],.057,0x6d5447)
}

export function shipwright(c:Courses,p:Parcel) {
  const {shell,joinery,hardware}=c
  const slip=p.name==='干坞工棚', engine=p.name==='机修车间'
  const w=p.width-.26,d=p.depth-.24,h=p.height,eave=h-(slip?1.844:1.712)
  const portal=w*(slip?.414:.362), head=eave-(slip?1.167:1.373)
  const color=engine?0x805441:slip?0x82503f:0x8e725b
  const roof=slip?0x4a4f4b:engine?0x693d31:0x5f5550
  pitches(c,w,d,eave,h,color,roof,0)
  if(slip) slipPortal(c,p,w,d,eave,head,color)
  else turn(c,0,0,d/2,0,()=>{
    entry(c,portal,head)
    shell.box(0,(eave+head)/2,-.15,portal+.476,eave-head,.297,color)
    for(const s of [-1,1]){
      const span=(w-portal)*.5
      turn(c,s*(w/2-span/2),0,0,0,()=>render(shell,span,eave,color))
      const x=s*w*.391
      casement(c,x,head*.322,w*.145,head*.602,s>0?.337:.076)
      for(const u of [s*(w*.5-.144),s*(portal*.5+.113)]) {
        shell.box(u,eave*.5,.017,.313,eave,.206,shade(color,.84))
        joinery.box(u,.342,.038,.423,.697,.392,0x584c42)
        joinery.box(u,eave-.263,.077,.42,.369,.196,0x625444)
      }
    }
  })
  turn(c,0,0,-d/2,Math.PI,()=>{
    render(shell,w,eave,color)
    for(const x of [-.263*w,0,.263*w])casement(c,x,eave*.638,w*.182,eave*.234,0)
    if(slip)joinery.box(0,1.639,-.13,w-.391,3.28,.173,0x312d30)
  })
  for(const s of [-1,1]){
    turn(c,w*s/2,0,0,s*Math.PI/2,()=>{
      render(shell,d,eave,color)
      for(let j=0;j<4;j++) {
        const u=d*((j+.5)/4-.5)
        casement(c,u,eave*.298,d*.165,eave*.52,(j===2||engine&&j===1)?.316:0)
        if(j) joinery.box(u-d/8,eave*.465,.082,.21,eave*.93,.191,shade(color,.78))
      }
      joinery.box(0,eave-.276,.128,d,.128,.323,0x5a473f)
    })
    if (slip || !engine) {
      const z=s*d*.279
      for(let j=0;j<4;j++){
        const x=w*((j+.5)/4-.5),y=eave+(h-eave)*.441
        joinery.box(x,y+.054,z,w*.162,.097,1.427,0x393e3e,Math.atan((h-eave)*2/d)*s)
        hardware.box(x,y+.116,z,w*.151,.045,1.293,0x66716d,Math.atan((h-eave)*2/d)*s)
      }
    }
  }
  if (engine) {
    stack(shell,-w*.334,-d*.243,0,12.17,.833)
    stack(shell,-w*.334,-d*.063,0,10.84,.48)
  }
  if (slip) {
    for(const x of [-w*.382,w*.382]) {
      shell.tube([x,h-1.226,-d*.299],[x,h+1.915,-d*.299],.187,0x473b33,.151,8)
      joinery.tube([x,h+1.737,-d*.299],[x,h+1.913,-d*.299],.242,0x544035)
    }
    shell.box(0,h+.251,0,w*.689,.984,1.82,0x403b38)
    shell.box(0,h+.765,0,w*.718,.171,2.045,0x4a4941)
    for(let i=-6;i<=6;i++) joinery.box(i*.985,h+.367,.925,.856,.511,.066,i%4?0x4b555a:0x886f50)
  }
}
