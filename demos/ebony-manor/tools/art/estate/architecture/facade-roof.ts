/** Slate, broken pitch roofs and snow. The upper storeys are scenery; no route uses them. */
import { BufferGeometry, Float32BufferAttribute } from 'three'
import { Bench, brass, bronze, cos, ebony, frost, gold, half, ink, iron, lantern, pi, sin, snow, stain, tex, TWO } from './workshop'
import type {Finish,Vec} from './workshop'
import { arch, brick, chiselled, copper, crest, lightwell, masonry, patina, peaked, recess, sash, slate, stone, trim } from './facade-detail'
const pair=[-1,1]
type RoofCourse=[height:number,halfWidth:number,halfDepth:number]
function band(b:Bench,base:RoofCourse,peak:RoofCourse,c:Finish){
  const [y,a,d]=base,[t,h,k]=peak
  for(const s of pair){
    b.face([-a*s,y,d*s],[a*s,y,d*s],[h*s,t,k*s],[-h*s,t,k*s],c)
    b.face([a*s,y,d*s],[a*s,y,-d*s],[h*s,t,-k*s],[h*s,t,k*s],c)
  }
}
function along(base:RoofCourse,peak:RoofCourse,f:number):RoofCourse {
  return base.map((a,i)=>a+(peak[i]-a)*f) as RoofCourse
}
function riseAt(x:number,z:number,k:number,u:number){
  const edge=Math.max(0,1-((k-.147)/.147)**2)
  const roll=.087+.064*cos(.78*x+.47*z)+.038*sin(1.43*x-.31*z)
  const bank=.081+.055*cos(1.63*x+.55*z)+.039*sin(.77*x-1.34*z)
  return (1-u*u)*(sin(k*pi)*roll+edge*bank)
}
// 四个坡面共用同一屋脊和斜脊。中段起伏随坡向变化，边线收回到铜皮上。
function drift(b:Bench,foot:RoofCourse,top:RoofCourse){
  const xyz:number[]=[],uv:number[]=[],idx:number[]=[]
  for(let face=0;face<4;face++){
    const first=xyz.length/3, cols=Math.ceil(foot[1+face%2]*1.8), rows=10
    for(let i=0;i<=rows;i++){
      const k=i/rows,[y,w,d]=along(foot,top,k)
      for(let j=0;j<=cols;j++){
        const u=j/cols*2-1
        const x=[w*u,w,-w*u,-w][face], z=[d,-d*u,-d,d*u][face]
        const rise=riseAt(x,z,k,u)
        xyz.push(x,y+rise,z)
        uv.push(x*.25,z*.25)
        if(i&&j){
          const v=first+(cols+1)*i+j
          idx.push(v-cols-2,v-cols-1,v-1,v-1,v-cols-1,v)
        }
      }
    }
  }
  const g=new BufferGeometry()
  g.setAttribute('position',new Float32BufferAttribute(xyz,3))
  g.setAttribute('uv',new Float32BufferAttribute(uv,2))
  g.setIndex(idx)
  g.computeVertexNormals()
  b.add(g,0,0,0,1,1,1,snow)
  g.dispose()
}
// 锌铜包脊以短搭接套箍固定。塔楼覆盖的中段不另做脊饰。
function ridge(b:Bench,top:RoofCourse){
  const [y,x,z]=top, len=2*Math.max(x,z)
  b.group(0,y,0,x>z?0:half,()=>{
    b.box(0,.026,0,len+.18,.103,.248,copper)
    b.bar([-len/2-.1,.11,0],[len/2+.1,.11,0],.093,patina,.093,8)
    b.bar([-len/2-.065,.171,0],[len/2+.065,.171,0],.062,snow,.062,7)
    for(const s of pair){
      const x=s*len/2
      b.cyl(x,.14,0,.153,.235,copper,.123,8)
      b.cyl(x,.276,0,.147,.073,bronze,.128,8)
      b.cyl(x,.406,0,.113,.203,patina,.042,8)
      b.orb(x,.519,0,.066,.104,.066,brass,8)
    }
    const n=Math.ceil(len/1.26)
    for(let i=1;i<n;i++)b.cyl(len*(i/n-.5),.103,0,.104,.052,bronze,.104,8,0,half)
  })
}
// 折坡上沿的挡雪铜杆钉在瓦缝上。托架沿坡面向下扎入，避免悬在瓦片前方。
function guard(b:Bench,span:number,depth:number,height:number,pitch:number){
  const y=height-.284, z=depth+.284*pitch, n=Math.ceil(span*2/.82)
  const run=span*(1-2/n)
  b.box(0,y,z+.089,run*2+.084,.053,.061,patina)
  b.box(0,y+.031,z+.104,run*2+.106,.023,.046,bronze)
  for(let i=1;i<n;i++){
    const x=span*(2*i/n-1)
    b.box(x,y-.045,z+.045,.062,.125,.156,copper,0,-Math.atan(pitch))
  }
}
type SnowSurface=(x:number,z:number)=>number
export function mansard(b:Bench,x:number,z:number,w:number,d:number,base:number,steep:number,cap:number):SnowSurface{
  const a=w/2+.643,h=d/2+.643,knee=Math.min(steep*.503,a*.58,h*.58)
  const edge:RoofCourse=[0,a,h],elbow:RoofCourse=[steep,a-knee,h-knee]
  const run=Math.max(.01,Math.min(a-knee,h-knee)-.02)
  const top:RoofCourse=[steep+cap,a-knee-run,h-knee-run]
  const crest:RoofCourse=[steep+.107,elbow[1]+.091,elbow[2]+.091]
  b.group(x,base,z,0,()=>{
    b.box(0,-.115,0,a*2-.18,.25,h*2-.18,chiselled)
    b.box(0,-.036,0,a*2+.143,.144,h*2+.15,slate)
    b.box(0,.055,0,a*2+.047,.075,h*2+.047,patina)
    const rows=Math.max(4,Math.ceil(steep/.266))
    const colors=[0x283649,0x34455a,0x304256,0x37495c]
    for(let i=0;i<rows;i++){
      const start=along(edge,elbow,i/rows),end=along(edge,elbow,(i+1)/rows)
      band(b,start,end,colors[(i*7)%4])
      if(i%2===0)band(b,[start[0],start[1]+.018,start[2]+.018],along(edge,elbow,(i+.23)/rows),0x405166)
    }
    band(b,[-.005,a+.12,h+.12],along(edge,elbow,.098),snow)
    band(b,along(edge,elbow,.953),[steep+.022,crest[1]+.04,crest[2]+.04],copper)
    band(b,[steep+.015,crest[1]+.046,crest[2]+.046],crest,snow)
    drift(b,crest,top)
    // Raised standing seams and the four hip flashings
    for(const s of pair) {
      for(const q of pair) {
        const p0:Vec=[s*a,.024,q*h],p1:Vec=[s*crest[1],crest[0],q*crest[2]]
        b.bar(p0,p1,.058,copper,.046,6)
        b.bar(p1,[s*top[1],top[0]+.013,q*top[2]],.096,copper,.082,7)
        b.bar([p1[0],p1[1]+.061,p1[2]],[s*top[1],top[0]+.078,q*top[2]],.081,snow,.062,7)
      }
      for(let i=0;i<2;i++){
        const u=elbow[1+i],v=elbow[2-i],n=Math.ceil(u*2/.82)
        b.group(0,0,0,(s<0?pi:0)+i*half,()=>guard(b,u,v,steep,knee/steep))
        for(let j=1;j<n;j++){
          const p=u*(2*j/n-1)
          const start:Vec=i===0?[p,.128,(h-.04)*s]:[(a-.04)*s,.128,p]
          const end:Vec=i===0?[p,steep,s*v]:[s*v,steep,p]
          b.bar(start,end,.015,0x52687a,.015,5)
        }
      }
      // Snow gathers irregularly along the roofline.
      for(let i=-Math.floor(a);i<Math.floor(a);i++){
        if(b.r<.44)continue
        const len=.24+b.r*.71
        b.orb(i+.42,.15,s*(h-.033),len,.084+.067*b.r,.128,snow,7)
      }
    }
    b.box(0,top[0]-.033,0,top[1]*2+.167,.151,top[2]*2+.177,snow)
    if(x!==0)ridge(b,top)
  })
  // 烟囱泛水与坡面使用同一组坡度和雪厚。斜脊两边各自求高。
  return (px,pz)=>{
    const dx=px-x,dz=pz-z, ax=crest[1]-Math.abs(dx),az=crest[2]-Math.abs(dz)
    const k=Math.max(0,Math.min(1,Math.min(ax,az)/(run+.091)))
    const [y,width,depth]=along(crest,top,k)
    return base+y+riseAt(dx,dz,k,ax<az?dz/depth:dx/width)
  }
}

/** The front edge of a dormer sits on the eave, its roof disappears into the slate slope. */
export function dormer(b:Bench,x:number,y:number,z:number,yaw=0,accent=false){
  b.group(x,y,z,yaw,()=>{
    b.box(0,.79,-.687,1.59,1.38,1.636,copper)
    b.box(0,.93,-.72,1.495,1.754,1.594,slate)
    b.box(0,.888,.113,1.364,1.43,.126,stone)
    b.group(0,.321,.18,0,()=>lightwell(b,.974,1.025,2,2))
    b.box(0,.241,.194,1.744,.172,.399,trim)
    b.box(0,.331,.207,1.79,.092,.398,snow)
    for(const i of pair){
      b.box(i*.62,.91,.236,.138,1.21,.133,trim)
      b.box(i*.914,.147,.004,.167,.253,.241,copper)
      b.orb(i*.921,.255,.024,.084,.094,.078,brass,7)
    }
    b.face([-.769,1.42,.207],[.769,1.42,.207],[.002,2.139,.207],[-.002,2.139,.207],copper)
    peaked(b,0,1.39,.134,1.816,.831,.12,.341,stone)
    peaked(b,0,1.468,-.71,1.982,.87,.092,2.26,slate)
    peaked(b,0,1.613,-.70,2.107,.871,.18,2.336,snow)
    b.box(0,1.462,.271,1.77,.092,.133,trim)
    if(accent)crest(b,0,1.704,.251,.184,'plaque')
    else b.box(0,1.713,.239,.199,.199,.075,brass,0,0,pi/4)
    b.cyl(0,2.498,.153,.063,.431,bronze,.023,6)
    b.orb(0,2.742,.153,.068,.094,.068,gold,7)
  })
}
export function chimney(b:Bench,roof:SnowSurface,x:number,z:number,y:number,h:number,yaw=0,n=2){
  b.group(x,y,z,yaw,()=>{
    const w=n*.416+.116
    b.box(0,h/2,0,w,h,.709,brick(w,h))
    // 砖砌烟囱根部的折边铜皮嵌进雪层，坡上侧留一小段雪脊。
    for(let side=0;side<4;side++)b.group(0,0,0,side*half,()=>{
      const len=(side%2?.709:w)/2, depth=(side%2?w:.709)/2
      function sample(u:number,offset:number,up:number):Vec {
        const a=u*(len+offset),d=depth+offset
        const [px,,pz]=b.locate(a,0,d)
        return [a,roof(px,pz)-y+up,d]
      }
      for(let i=0;i<4;i++){
        const a=i*.5-1,c=a+.5
        b.face(sample(a,.164,-.054),sample(c,.164,-.054),sample(c,.031,.188),sample(a,.031,.188),copper)
        b.face(sample(a,.031,.188),sample(c,.031,.188),sample(c,-.018,.235),sample(a,-.018,.235),patina)
      }
    })
    for(const p of [.31,h-.615,h-.228]){
      b.box(0,p,0,w+.103,.123,.789,chiselled)
      b.box(0,p+.108,0,w+.158,.095,.833,stone)
    }
    b.box(0,h-.071,0,w+.229,.133,.912,recess)
    b.box(0,h+.022,0,w+.259,.087,.924,snow)
    b.box(0,h+.07,0,w+.197,.044,.862,snow)
    for(let i=0;i<n;i++){
      const m=.41*(i-(n-1)/2)
      b.turn(m,h,0,[[.052,.192],[.132,.192],[.167,.158],[.372,.138],[.406,.164],[.472,.164]],0x9b5947,12)
      b.cyl(m,h+.174,0,.164,.03,0x713c39,.164,12)
      b.cyl(m,h+.47,0,.168,.09,0x713c39,.161,10)
      b.cyl(m,h+.526,0,.177,.037,snow,.177,10)
      b.disk(m,h+.548,0,.097,ink,-half,10)
    }
  })
}
/** Eight-sided lead-roofed turret on a stepped corbel. */
export function turret(b:Bench,x:number,z:number,y:number,h:number,r:number){
  b.group(x,y,z,pi/8,()=>{
    const ledge=r*.9239
    b.turn(0,0,0,[[-1,.06],[-.7,r*.48],[-.57,r*.59],[-.53,r*.58],[-.17,r*.931],[0,r],[.055,r],[.09,r*.86]],stone,8)
    b.cyl(0,h/2,0,r,h,masonry(r*6,h),r,8)
    for(const [l,radius,c]of [[0,1.075,chiselled],[.137,1.102,trim],[h*.29,1.037,chiselled],[h*.315,1.07,snow],[h-.32,1.038,trim],[h-.174,1.086,chiselled],[h,1.163,copper]] as [number,number,Finish][]){
      b.cyl(0,l,0,r*radius,.13,c,r*radius,8)
    }
    const pitch=r*1.89
    for(let i=0;i<8;i++){
      const a=(i+.5)*pi/4
      b.group(0,0,0,a,()=>{
        const width=r*.414
        b.box(0,h*.602,ledge+.035,width+.195,h*.474,.07,chiselled)
        b.group(0,h*.397,ledge+.088,0,()=>lightwell(b,width,h*.418,2,3))
        b.box(0,h*.354,ledge+.074,width+.197,.064,.26,snow)
        peaked(b,0,h*.863,ledge+.102,width+.212,.186,.062,.105,trim)
      })
      // 压条经过折坡处，避免跨过瓦面形成悬空直杆。
      const c=i*pi/4
      const pt=(rad:number,height:number):Vec=>[sin(c)*rad,h+height,cos(c)*rad]
      const lower=pt(r*1.239,.136),knee=pt(r*1.059,.37),waist=pt(r*.842,.785)
      b.bar(lower,knee,.043,bronze,.043,5)
      b.bar(knee,waist,.043,bronze,.043,5)
      b.bar(waist,pt(.084,pitch+1.037),.049,bronze,.02,6)
      b.group(0,0,0,c,()=>{
        b.box(0,h*.587,r,.082,h*.505,.086,stone)
        b.box(0,h-.365,r,.178,.248,.183,trim)
        b.cyl(0,h+.129,r*1.188,.088,.192,copper,.066,7)
      })
    }
    b.turn(0,h,0,[[.03,r*1.235],[.095,r*1.235],[.357,r*1.04],[.766,r*.826],[pitch+.98,.067]],slate,8)
    b.turn(0,h,0,[[.081,r*1.24],[.182,r*1.211],[.308,r*1.083]],snow,8)
    b.turn(0,h,0,[[.782,r*.84],[pitch+1.041,.083]],snow,8)
    b.cyl(0,h+pitch+1.361,0,.059,.867,bronze,.013,9)
    b.orb(0,h+pitch+1.15,0,.135,.149,.135,gold,9)
  })
}

function clockface(b:Bench,r:number) {
  b.cyl(0,0,0,r+.161,.245,chiselled,r+.171,24,half)
  b.disk(0,0,.141,r+.085,ink,0,40)
  b.disk(0,0,.146,r,0xf2d79d,0,48)
  b.ring(0,0,.143,r+.045,.052,gold,0,40)
  b.ring(0,0,.152,r*.706,.014,bronze,0,40)
  for(let i=0;i<12;i++){
    const t=i*pi/6
    b.box(r*.841*sin(t),r*.841*cos(t),.159,i%3?.037:.071,r*.195,.033,ink,0,0,-t)
  }
  // Original wind-rose crest, not a clock reading or a gameplay timepiece.
  for(let i=0;i<8;i++) {
    const t=i*pi/4,p=i%2?.46:.707
    const v=[r*.131*sin(t+.5*pi),r*.131*cos(t+.5*pi)]
    for(const k of pair){
      const apex:Vec=[r*p*sin(t),r*p*cos(t),.21]
      const edge:Vec=[v[0]*k,v[1]*k,.175]
      const center:Vec=[0,0,.248]
      b.face([edge[0]*.001,edge[1]*.001,.248],edge,apex,center,k===1?bronze:0x344552)
    }
  }
  b.orb(0,0,.22,.116,.116,.087,gold,10)
}

/** Lantern tower, visible from the valley. */
export function lanternTower(b:Bench,x:number,z:number) {
  b.group(x,0,z,0,()=>{
    b.box(0,12,0,4.4,7.4,4.4,brick(4.4,7.4))
    for(let i=0;i<4;i++)b.group(0,11.916,0,i*half,()=>{
      for(const s of pair){
        b.box(1.92*s,1,2.232,.315,5.75,.21,stone)
        for(const h of [-.587,1.833,3.37])b.box(1.92*s,h,2.279,.454,.125,.255,trim)
        b.box(.5*s,2.496,2.24,.622,.83,.094,ink)
        for(let j=0;j<5;j++)b.box(.5*s,2.158+j*.162,2.306,.59,.09,.084,copper,0,-.437)
        arch(b,.5*s,2.88,2.322,.287,.157,.112,7)
      }
      // 风玫瑰下沿高于主屋脊，仍然保留通风百叶及原有塔尖高度。
      b.group(0,.68,2.271,0,()=>clockface(b,.946))
      b.box(0,1.895,2.229,4.745,.184,.307,chiselled)
      b.box(0,1.995,2.263,4.797,.069,.382,snow)
      b.box(0,3.604,2.27,4.835,.217,.344,trim)
      b.box(0,3.811,2.301,4.926,.199,.448,copper)
      for(let j=-3;j<=3;j++)b.box(j*.44,3.407,2.278,.212,.206,.237,stone)
    })
    const cap=(y:number,d:number,up:number,f:Finish)=>b.group(0,y,0,pi/4,()=>b.cyl(0,0,0,d*Math.SQRT2,.16,f,up*Math.SQRT2,4))
    cap(15.863,2.756,2.709,slate)
    cap(15.993,2.773,2.515,snow)
    band(b,[16,2.61,2.61],[16.664,1.49,1.49],copper)
    band(b,[16.11,2.58,2.58],[16.71,1.49,1.49],snow)
    b.cyl(0,16.75,0,1.783,.243,patina,1.654,8)
    b.cyl(0,17.505,0,1.418,1.422,lantern,1.418,8)
    for(let i=0;i<8;i++){
      const ang=i*pi/4
      b.cyl(1.43*sin(ang),17.53,1.43*cos(ang),.137,1.57,copper,.11,8)
      b.group(0,17.52,0,ang+pi/8,()=>{
        const d=1.418*cos(pi/8)+.023
        b.box(0,0,d,.041,1.41,.051,bronze)
        for(const y of [-.62,.264,.624])b.box(0,y,d,1.101,.056,.064,copper)
        for(const s of pair){
          b.box(s*.186,.451,d,.523,.041,.047,bronze,0,0,-s*pi/4)
          b.box(.547*s,.581,d-.014,.235,.137,.201,patina)
        }
      })
    }
    b.cyl(0,18.289,0,1.698,.107,gold,1.697,8)
    b.turn(0,18.322,0,[[0,1.724],[.157,1.633],[.226,1.577],[.599,1.511],[1.064,1.347],[1.478,.987],[1.805,.44],[2.268,.106]],copper,24)
    b.turn(0,18.322,0,[[.862,1.453],[1.064,1.384],[1.493,1.034],[1.821,.484],[2.286,.11]],snow,24)
    for(let j=0;j<12;j++) {
      const a=j*TWO/12
      b.cable([[1.69,.14],[1.563,.591],[1.406,1.092],[1.038,1.522],[.46,1.835],[.093,2.289]].map(([p,h])=>[sin(a)*p,18.322+h,cos(a)*p] as Vec),.032,bronze,8)
    }
    b.orb(0,20.54,0,.23,.267,.23,gold,14)
    b.cyl(0,21.023,0,.059,1.438,ink,.031,8)
    b.box(0,21.274,0,2.047,.065,.061,bronze)
    for(const s of pair){
      b.face([.661,21.274,0],[.59,21.274+s*.214,0],[1.123,21.28,0],[1.123,21.268,0],brass)
      for(const x of [-.894,-.741,-.588])
        b.box(x,21.274+s*.084,0,.269,.095,.077,patina,0,0,-s*.719)
    }
    b.orb(0,21.676,0,.089,.117,.089,gold,8)
  })
}

