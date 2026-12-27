import { LOD, Object3D, Vector3, type Scene } from 'three'
import type { XYZ, XZ } from './atlas.ts'
import { Batch, shade } from './paint.ts'
import { site, type Parcel } from './site.ts'
import { birch, gorse, reeds } from './terrain/botany.ts'

// The abandoned settling works on the north headland. Its water is standing
// water. No machinery or lights here consume events from the two lock pumps.
const ink=0x252529, iron=0x39393b, steel=0x53585a, verdigris=0x465958
const rust=0x734334, oxide=0x583b34, dry=0x817666, slate=0x56504a
const wet=0x414139, silt=0x4c4939, lichen=0x716b42, reed=0x87815a
const tau=2*Math.PI
type Yard={ mass:Batch, near:Batch }

/** All distances are relative to the finished grade of the plant parcels. */
function at(yard:Yard,x:number,z:number,yaw:number,draw:(body:Batch,detail:Batch)=>void) {
  const {mass,near}=yard
  mass.at(x,0,z,yaw,()=>near.at(x,0,z,yaw,()=>draw(mass,near)))
}

function rail(b:Batch,base:XYZ,tip:XYZ,count=3,h=1.04) {
  const p=(t:number,y:number):XYZ=>[
    base[0]+(tip[0]-base[0])*t,base[1]+(tip[1]-base[1])*t+y,base[2]+(tip[2]-base[2])*t
  ]
  for(let i=0;i<count;i++) b.beam(p(i/(count-1),0),p(i/(count-1),h),.042,iron)
  for(const y of [h*.48,h]) b.beam(p(0,y),p(1,y),.037,y===h?steel:oxide)
}

function line(b:Batch,path:XYZ[],r:number,c:number) {
  // Cut each ring on the bisector of the incoming and outgoing segments.
  // A chain of capped cylinders would leave gaps at the large cast elbows.
  const tangents=path.slice(1).map((p,i)=>new Vector3(...p).sub(new Vector3(...path[i])).normalize())
  const axis=tangents[0]
  const u=axis.clone().cross(Math.abs(axis.y)<.9?new Vector3(0,1,0):new Vector3(1,0,0)).normalize()
  let rim:XYZ[]=[]
  for(let i=0;i<path.length;i++){
    const prev=tangents[Math.max(0,i-1)],next=tangents[Math.min(tangents.length-1,i)]
    const normal=prev.clone().add(next).normalize()
    u.addScaledVector(normal,-u.dot(normal)).normalize()
    const v=normal.clone().cross(u), across=next.clone().sub(prev).normalize()
    const ring:XYZ[]=Array.from({length:10},(_,j)=>{
      const angle=tau*j/10
      const p=u.clone().multiplyScalar(Math.cos(angle)).addScaledVector(v,Math.sin(angle))
      p.addScaledVector(across,p.dot(across)*(1/normal.dot(prev)-1))
      return p.multiplyScalar(r).add(new Vector3(...path[i])).toArray()
    })
    if(!i) b.face([...ring].reverse(),c)
    else for(let j=0;j<10;j++){
      const k=(j+1)%10
      b.face([rim[j],rim[k],ring[k],ring[j]],shade(c,.937+.084*b.rng()))
    }
    rim=ring
  }
  b.face(rim,c)
  for(let i=1;i<path.length;i++) {
    const a=path[i-1], q=path[i]
    const dx=q[0]-a[0],dy=q[1]-a[1],dz=q[2]-a[2],length=Math.hypot(dx,dy,dz)
    const p=(d:number):XYZ=>[a[0]+d*dx/length,a[1]+d*dy/length,a[2]+d*dz/length]
    if(length>r*4.9) {
      for(const d of [Math.max(r,.23),length-Math.max(r,.23)])
        b.tube(p(d-.053),p(d+.053),r*1.195,oxide,r*1.195,10)
    }
  }
}

function controlWheel(b:Batch,x:number,y:number,z:number,r:number) {
  b.tube([x,y-.53,z],[x,y,z],r*.182,iron)
  b.tube([x,y-.41,z],[x,y-.26,z],r*.641,verdigris,r*.318)
  const rim=(angle:number):XYZ=>[x+r*Math.cos(angle),y,z+r*Math.sin(angle)]
  for(let i=0;i<12;i++) {
    const start=rim(i*tau/12)
    b.beam(start,rim((i+1)*tau/12),.043,rust)
    if(i%3===0) b.beam(start,[x,y-.035,z],.037,oxide)
  }
}

/** Polygonal concrete skin, wet inner wall and an irregular line of scum.
 * Even a low camera sees the reverse of the lip and the shadow below it. */
function clarifier(yard:Yard,[x,z,r]:[number,number,number],index:number) {
  const small=index===2
  const segments=small?8:28, da=tau/segments, rotation=small?da/2:0
  const top=small?2.26:3.04, water=top-[.52,1.03,.719][index]
  const inside=r-(small?.24:.315)
  const base=[0x756c5c,0x5e5f58,0x817562][index]
  const pool=[0x354647,0x364040,0x414a43][index]
  const point=(angle:number,radius:number,y:number):XYZ=>[Math.cos(angle)*radius,y,Math.sin(angle)*radius]
  at(yard,x,z,0,(b,d)=>{
    for(let i=0;i<segments;i++){
      const a=rotation+i*da, end=a+da
      const first=(size:number,y:number)=>point(a,size,y)
      const last=(size:number,y:number)=>point(end,size,y)
      const skin=(r0:number,y0:number,r1:number,y1:number,low:number,high:number)=>{
        b.face([first(r0,y0),first(r1,y1),last(r1,y1),last(r0,y0)],[low,high,high,low])
      }
      const pigment=shade(base,.92+.16*b.rng())
      skin(r,.018,r,.49,0x33322e,wet)
      skin(r,.49,r,top*.532,shade(pigment,.72),shade(pigment,.95))
      skin(r,top*.532,r,top-.21,shade(pigment,.94),shade(pigment,.776))
      skin(r+.018,top*.534,r+.018,top*.55,slate,wet)
      skin(r,top-.21,r+.064,top-.176,ink,iron)
      skin(r+.064,top-.176,r+.064,top,slate,dry)
      skin(r+.064,top,inside,top,shade(base,1.18),shade(base,1.04))
      skin(inside,top,inside,water,shade(pigment,.64),0x1f2728)
      // The water runs under the wall to avoid a bright seam at oblique angles.
      const t=shade(pool,.94+b.rng()*.077)
      b.face([[0,water,0],last(inside+.015,water),first(inside+.015,water)],
             [pool,shade(t,.751),shade(t,.78)])
      if(i%(small?1:3)===0) b.beam(first(r,.105),first(r,top-.17),.12,shade(base,.684))
      const spot=(p:number,h:number):XYZ=>{
        const l=first(r+.014,h),q=last(r+.014,h)
        return [l[0]+(q[0]-l[0])*p,h,l[2]+(q[2]-l[2])*p]
      }
      for(let j=0;j<4;j++){
        const k=d.rng()*.823,w=.057+d.rng()*.126
        const h=.49+d.rng()*.358
        d.face([spot(k,.231),spot(k+w,.231),spot(k+w*.672,h),spot(k+w*.136,h-.062)],
               [wet,silt,shade(pigment,.733),shade(pigment,.625)])
      }
      for(let j=0;j<(small?6:2);j++) {
        const k=.02+d.rng()*.78,w=.029+d.rng()*.144
        const h=top-.21, depth=d.rng()**2*(top-.53)+.103
        d.face([spot(k,h),spot(k+w,h),spot(k+.184*w,h-depth*.385),spot(k+.09*w,h-depth)],
               [oxide,slate,shade(pigment,.704),pigment])
      }
      if(i%7<3 || small) {
        const radius=inside*.987
        const w=.044+d.rng()*.404
        const p=first(radius,water+.012),q=last(radius,water+.012)
        const inward=(t:number,depth:number):XYZ=>[
          (p[0]+t*(q[0]-p[0]))*(1-depth/radius),water+.015,
          (p[2]+t*(q[2]-p[2]))*(1-depth/radius),
        ]
        d.face([p,q,inward(.69,w),inward(.27,w*.684)],
               [0x364038,0x444435,0x515336,silt])
      }
      // Leave breaks for the steps, feed mouth and bridge landing.
      if(!small && (i<4 || i>=10&&i<16 || i>=22&&i<26)) {
        d.beam(first(r-.08,top),first(r-.08,top+.92),.036,iron)
        for(const h of [.38,.91]) d.beam(first(r-.08,top+h),last(r-.08,top+h),.031,iron)
        if([3,15,25].includes(i)) d.beam(last(r-.08,top),last(r-.08,top+.92),.036,iron)
      }
    }
    // Broken glints stay inside the polygon, even in the octagonal forebay.
    for(let i=0;i<34;i++){
      const p=point(d.rng()*tau,Math.sqrt(d.rng())*inside*.732,water+.018)
      const w=.056+d.rng()*.142*r
      d.face([p,[p[0]+w*.408,p[1],p[2]-.035],[p[0]+w,p[1],p[2]-.046],
              [p[0]+w*.491,p[1],p[2]+.021]],shade(0x606a68,.66+.581*d.rng()))
    }
    if(small) {
      // Intake rack above the narrow end, with a black square opening.
      b.box(0,top-.283,-3.294,2.164,.541,.805,iron)
      for(let j=-6;j<=6;j++) d.beam([.149*j,top-.022,-3.51],[.149*j,water-.068,-2.234],.041,steel)
      rail(d,[-1.01,top,-3.33],[1.01,top,-3.33])
      return
    }
    // The radial scraper seized in a different position on each bed.
    const angle=index===0?.587:3.794
    b.tube([0,water-.1,0],[0,3.212,0],.654,slate,.564,12)
    b.tube([0,3.215,0],[0,3.334,0],.811,iron,.811,12)
    b.tube([0,3.334,0],[0,3.659,0],.362,verdigris,.316,10)
    b.tube([0,3.659,0],[0,3.78,0],.349,steel,.228,10)
    d.box(.105,3.797,0,.553,.095,.386,iron)
    d.tube([-.283,3.964,.079],[.396,3.964,.079],.139,verdigris,.139,9)
    for(const x of [.177,.286]) d.tube([x,3.964,.079],[x+.049,3.964,.079],.157,slate,.157,9)
    for(let i=0;i<6;i++) {
      const u=point(i*tau/6,.642,3.347)
      d.tube([u[0],3.313,u[2]],u,.039,slate,.039,6)
    }
    for(const offset of [-.04,.04]){
      const a=angle+offset
      b.beam([0,3.057,0],point(a,inside-.084,water+.287),.09,oxide)
      d.beam([0,3.318,0],point(a,inside-.096,water+.59),.044,iron)
    }
    for(let j=1;j<=5;j++){
      const h=3.056-(3.056-water-.29)*j/6
      d.beam(point(angle,inside*j/6,h),point(angle,inside*j/6,water-.031),.047,iron)
    }
  })
}

function maintenance(yard:Yard) {
  const [[x,az], [,bz]]=site.basins
  const mid=(az+bz)/2, height=3.238, n=18
  const {mass:b,near:d}=yard
  b.box(x,height-.09,mid,1.057,.181,az-bz-.61,iron)
  for(const s of [-1,1]){
    const side=x+s*.49
    b.beam([side,height-.214,az-.248],[side,height-.214,bz+.248],.096,steel)
    for(const z of [az,bz]) {
      const dir=Math.sign(mid-z)
      rail(d,[side,height,z+dir*.81],[side,height,mid-dir*.765],5)
    }
  }
  for(let i=0;i<38;i++) {
    const z=bz+.668+i*.367
    d.box(x,height+.012,z,.954,.026,.035,slate)
  }
  // Open-grid landing, with the stair set in the gap between retaining walls.
  b.box(x+.567,height-.122,mid,1.551,.232,1.431,slate)
  const dx=.271
  for(let i=0;i<n;i++){
    const y=height*(1-i/n)
    b.box(x+1.38+i*dx,y-.098,mid,dx+.008,.199,1.104,shade(iron,.89+b.rng()*.26))
  }
  for(const s of [-1,1]){
    const z=mid+s*.549
    rail(d,[x+1.284,height,z],[x+1.38+(n-1)*dx,height/n,z],5)
    b.beam([x+1.154,height-.216,z],[x+1.43+(n-1)*dx,-.058,z],.147,oxide)
    b.box(x+1.224,1.52,z,.131,3.088,.124,iron)
  }
  for(let j=0;j<4;j++) d.box(x+.526,height+.009,mid+j*.21-.316,1.168,.021,.056,steel)
}

function millWindow(b:Batch,d:Batch,x:number,y:number,w:number,h:number,arch:boolean) {
  const u=w/2, crown=arch?.262:0, top=y+h-crown
  const tint=d.rng()>.6 ? 0x45494a:0x3c4448
  b.face([[x-u,y,.041],[x+u,y,.041],[x+u,top,.041],[x-u,top,.041]],
         [0x242528,0x2f3030,tint,shade(tint,1.12)])
  if(arch){
    for(let j=0;j<6;j++){
      const a=j/3-1, q=(j+1)/3-1
      const k=(t:number,rise:number):XYZ=>[x+t*(u+rise*.971),top+(1-t*t)*crown+rise,.045]
      b.face([k(a,0),k(q,0),k(q,.148),k(a,.148)],shade(0x6b493f,.854+d.rng()*.312))
      if(j>0&&j<5) b.face([[x+a*u,top,.041],[x+q*u,top,.041],k(q,0),k(a,0)],tint)
      else b.face([[x+a*u,top,.041],[x+q*u,top,.041],k(j?q-1/3:a+1/3,0)],tint)
    }
  }else b.box(x,top+.063,.054,w+.304,.126,.177,dry)
  d.box(x,y-.071,.083,w+.27,.134,.211,slate)
  const panes=h>2.4?5:3
  for(let j=1;j<panes;j++) d.box(x,y+(top-y)*j/panes,.067,w,.032,.043,ink)
  for(const t of [-.5,0,.5]) {
    const height=top-y+crown*(1-t*t)
    d.box(x+u*t,y+height/2,.069,.032,height,.043,iron)
  }
  // A few panes have been replaced, others lost to the salt wind.
  const col=Math.floor(d.rng()*4),row=Math.floor(d.rng()*panes)
  const a=x-u+w*col/4,q=a+w/4,lo=y+(top-y)*row/panes,hi=lo+(top-y)/panes
  d.face([[a,lo,.048],[q,lo,.048],[q,hi,.048],[a,hi,.048]],
         [ink,0x2e3033,shade(tint,1.42),tint])
  d.face([[q,hi,.052],[q,lo+.11,.052],[a+(q-a)*.38,hi-.19,.052]],ink)
  if(d.rng()<.57) {
    d.beam([x-u,y+.145+d.rng()*.21,.136],[x+u,y+h*(.239+d.rng()*.245),.136],.125,0x655142)
    if(h>2.2) d.beam([x-u,y+.516,.168],[x+.448*u,y+.424,.168],.153,0x554337)
  }
}

/** Blocked-up window bays support the tank headers and the outfall pipe. */
function socket(b:Batch,d:Batch,face:number,x:number) {
  const seats=face===3?[[-2.187,3.435,.27],[-1.188,2.925,.195]]:
              face===2?[[5.593,2.54,.19],[4.652,2.54,.19]]:[[.721,1.826,.45]]
  b.box(x,2.249,.038,2.936,3.392,.11,0x554d44)
  b.box(x,2.248,.105,2.721,3.193,.057,slate)
  for(const [u,y,r] of seats){
    b.tube([u,y,.108],[u,y,.195],r*1.57,iron,r*1.56,12)
    b.tube([u,y,.187],[u,y,.291],r*1.227,oxide,r*1.228,12)
    for(let j=0;j<6;j++){
      const h=y+Math.sin(j*tau/6)*1.421*r,t=u+Math.cos(j*tau/6)*1.421*r
      d.tube([t,h,.191],[t,h,.216],.027,steel,.027,6)
    }
    for(let i=0;i<6;i++){
      const a=u+(d.rng()-.5)*1.85*r
      d.face([[a,y,.137],[a-.05,y,.137],[a-.03,y-.734-d.rng()*.38,.137]],oxide)
    }
  }
}

function slidingDoors(b:Batch,d:Batch,x:number,w:number,h:number) {
  b.box(x,h/2,.06,w,h,.111,ink)
  for(const sign of [-1,1]){
    const mid=x+w*.259*sign
    b.box(mid,h/2,.123,w*.479,h-.016,.079,sign<0?0x394142:0x484740)
    for(let j=-2;j<3;j++) d.box(mid+j*w*.087,h/2,.173,.025,h,.029,iron)
    d.beam([mid-sign*.209*w,.18,.188],[mid+sign*.209*w,h-.18,.188],.077,oxide)
    d.box(mid,1.07,.198,.107,.251,.062,ink)
  }
  b.box(x,h+.164,.187,w+.72,.157,.226,slate)
  d.box(x,h+.317,.314,w+.174,.065,.743,0x435151,.173)
  d.box(x,.084,.449,w+.372,.157,.878,slate)
}

/** Water-dark footings and tall arched lights survive on the generator hall.
 * The two lower buildings use shorter bays and later corrugated patches. */
function hall(yard:Yard,p:Parcel) {
  const large=p.name==='旧发电机房', shed=p.name==='配电间'
  const w=p.width,d=p.depth,rise=large?2.052:shed?.652:1.252, eave=p.height-rise
  const wall=large?0x886952:shed?0x89816c:0x796e5b
  const roof=large?0x4f5553:shed?0x675146:0x5c5752
  for(let face=0;face<4;face++){
    const angle=face*Math.PI/2
    const wide=face%2?d:w, inset=face%2?w/2:d/2
    const bays=large?(face%2?5:3):shed?(face%2?1:3):(face%2?2:4)
    const span=wide/bays
    at(yard,p.x+Math.sin(angle+p.yaw)*inset,p.z+Math.cos(angle+p.yaw)*inset,angle+p.yaw,(b,f)=>{
      for(let j=0;j<bays;j++){
        const x=(j+.5)*span-wide/2, a=x-span/2, q=x+span/2
        const color=shade(wall,.921+.125*b.rng())
        b.face([[a,-.21,0],[q,-.21,0],[q,.531,0],[a,.531,0]],
               [0x373531,0x373531,slate,shade(slate,.952)])
        b.face([[a,.531,0],[q,.531,0],[q,eave,0],[a,eave,0]],
               [shade(color,.698),shade(color,.72),color,shade(color,.967)])
        b.face([[a,eave-.25,.013],[q,eave-.398,.013],[q,eave+.002,.013],[a,eave+.002,.013]],
               [shade(color,.721),shade(color,.78),shade(color,.51),shade(color,.61)])
        b.box(a,eave/2,.05,large?.247:.151,eave,.176,shade(color,.743))
        if(face===0&&j===(large?1:shed?0:2)){
          slidingDoors(b,f,x,span*.816,large?3.74:shed?2.34:2.87)
          if(large) millWindow(b,f,x,4.28,span*.759,1.579,true)
        }else if(!large&&!shed&&((face===3&&j===0)||(face===2&&j===3)||(face===1&&j===1))){
          socket(b,f,face,x)
        }else if((shed&&face===2) || (face===1&&j===1)){
          b.box(x,eave*.501,.047,.924,.895,.096,iron)
          for(let k=-2;k<=2;k++) f.box(x,eave*.501+k*.134,.128,.786,.076,.088,ink,-.197)
        }else{
          millWindow(b,f,x,large?1.331:.97,span*(large?.617:.56),large?4.303:shed?1.564:2.368,large)
        }
        if(f.rng()<.832){
          const high=.746+f.rng()*.672
          f.face([[a,.443,.019],[a+span*.536,.397,.019],[a+.412,high*.592,.019],[a+.12,high,.019]],
                 [wet,wet,shade(color,.591),shade(color,.84)])
        }
        // Short runs under the lintels, and salt bloom above the plinth.
        for(let k=0;k<6;k++){
          const u=a+f.rng()*span
          const h=eave-.233-f.rng()*.206
          f.face([[u,h,.019],[u+.059,h,.019],[u+.033,h-f.rng()*.72-.14,.019]],
                 [shade(color,.66),shade(color,.75),shade(color,.962)])
        }
        if(j%2){
          f.box(a,.492,.108,.331,.983,.201,slate)
          f.box(a,.991,.111,.37,.075,.235,dry)
        }
      }
      if(face%2) b.face([[-wide/2,eave,0],[wide/2,eave,0],[0,eave+rise,0]],
                        [wall,shade(wall,.841),shade(wall,.641)])
      if(face%2===0) {
        b.box(0,eave-.106,.146,wide+.19,.136,.141,iron)
        const x=wide/2-.246
        line(f,[[x,eave-.106,.143],[x,.486,.143],[x,.245,.383]],.073,0x53463e)
      }else if(large) {
        // An unpowered ventilation louvre above the glazing.
        b.box(0,eave+.51,.064,1.58,.967,.136,iron)
        for(let i=0;i<6;i++) f.box(0,eave+.172+i*.131,.152,1.43,.067,.173,slate,-.269)
      }
    })
  }
  at(yard,p.x,p.z,p.yaw,(b,f)=>{
    const u=w/2+.177,v=d/2+.161
    for(const side of [-1,1]){
      const slope=(x:number,k:number,dy=0):XYZ=>[x,p.height-rise*k+dy,side*k*v]
      b.face([slope(-u,0),slope(u,0),slope(u,1),slope(-u,1)],
             [shade(roof,1.086),roof,shade(roof,.682),shade(roof,.813)])
      b.box(0,eave-.054,side*v,w+.386,.118,.095,iron)
      for(const edge of [-u,u]) b.beam(slope(edge,0),slope(edge,1),.095,iron)
      const count=Math.floor(w/.872)
      for(let j=1;j<count;j++){
        const x=-u+w*j/count
        f.beam(slope(x,.018,.022),slope(x,.995,.022),.029,shade(roof,1.17))
        if(f.rng()<.334) {
          const start=.076+.43*f.rng(), length=.207+.133*f.rng(), end=start+length
          f.face([slope(x,start,.021),slope(x+.832,start,.021),
                  slope(x+.832,end,.021),slope(x,end,.021)],shade(0x754737,.832+.275*f.rng()))
        }
      }
    }
    b.box(0,p.height,0,w+.41,.126,.191,iron)
    if(large){
      b.box(-.173,p.height+.089,0,w-.932,.878,2.12,slate)
      for(const s of [-1,1]){
        b.box(-.173,p.height+.156,1.074*s,w-1.387,.476,.079,0x354043)
        for(let j=-6;j<=6;j++) f.box(j*.714,p.height+.155,s*1.12,.041,.479,.058,iron)
        b.box(-.174,p.height+.613,s*.56,w-.426,.119,1.298,0x404847,s*.18)
      }
      // A service ladder reaches a small, cantilevered access deck.
      const x=-u-.171,z=5.176
      for(const dz of [-.246,.246]) f.box(x,eave*.52,z+dz,.055,eave*1.084,.057,iron)
      for(let j=0;j<22;j++) f.box(x,j*.291+.233,z,.038,.028,.596,oxide)
      b.box(x-.296,eave-.78,z,.977,.148,1.886,iron)
      rail(f,[x-.756,eave-.71,z-.915],[x-.756,eave-.71,z+.915])
      for(const dz of [-.708,.708])
        f.beam([x+.244,eave-1.77,z+dz],[x-.771,eave-.81,z+dz],.067,oxide)
    }else{
      for(const sign of [-1,1]){
        const x=w*.284*sign,z=-d*.183
        b.tube([x,p.height-.571,z],[x,p.height+.773,z],.203,iron,.191,8)
        b.tube([x,p.height+.714,z],[x,p.height+.886,z],.293,slate,.093,8)
      }
    }
  })
}

function chimney(yard:Yard,p:Parcel) {
  const x=p.x-1.574,z=p.z-p.depth/2-1.524
  const {mass:b,near:d}=yard
  b.box(x,1.933,z,2.568,3.917,2.487,0x624a3c)
  b.box(x,3.354,z+1.463,1.713,1.123,1.922,0x493936)
  const lifts=[3.851,4.106,8.759,13.807,17.329,18.171,18.72]
  const wall=[slate,0x724330,0x804936,0x704537,0x4d3832,0x392d29]
  const r=(h:number)=>1.139-(h-3.85)*.0338
  for(let i=0;i<lifts.length-1;i++){
    const a=lifts[i],q=lifts[i+1],lip=i===0?.091:0
    b.tube([x,a,z],[x,q,z],r(a)+lip,wall[i],r(q)+lip,15)
    if(i) d.tube([x,a,z],[x,a+.084,z],r(a)+.033,iron,r(a)+.03,15)
  }
  b.tube([x,18.47,z],[x,18.796,z],.769,0x493530,.764,15)
  b.tube([x,18.794,z],[x,18.811,z],.553,0x1d1c20,.555,15)
  for(let j=0;j<49;j++){
    const a=3.988+j*.281
    d.box(x,a,z-r(a)-.129,.428,.029,.047,iron)
  }
  for(const s of [-1,1]) d.beam([x+.202*s,3.874,z-r(3.874)-.129],
                                [x+.202*s,17.842,z-r(17.842)-.129],.045,oxide)
  for(let j=0;j<19;j++){
    const a=d.rng()*tau
    const mark=(h:number,t:number):XYZ=>[x+Math.cos(t)*(r(h)+.008),h,z+Math.sin(t)*(r(h)+.008)]
    d.face([mark(17.33,a),mark(17.33,a+.138),mark(17.14-d.rng()*2.181,a+.062)],oxide)
  }
}

function pipeYard({mass:b,near:d}:Yard) {
  // The two large headers cross above the service walk. Cast saddles remain
  // on the concrete even where the old return has been blanked off.
  for(const [i,z] of [-86.187,-85.188].entries()) {
    const h=i?3.084:3.594
    line(b,[[-80.242,2.13,z],[-79.689,2.13,z],[-79.341,2.452,z],[-79.341,h-.185,z],
            [-79.012,h,z],[-75.112,h,z],[-74.845,h-.159,z],[-74.116,h-.159,z]],
            i?.193:.268,i?iron:0x4b5450)
    b.box(-75.248,h/2,z,.23,h-.18,.29,steel)
    b.box(-75.248,.171,z,.497,.364,.524,slate)
    b.box(-75.248,h-.23,z,.514,.176,.653,iron)
    d.beam([-75.249,h-1.006,z],[-76.117,h-.184,z],.078,oxide)
    d.tube([-79.832,2.13,z],[-79.634,2.13,z],.351,iron,.342,11)
  }
  for(const x of [-73.593,-72.652]){
    line(b,[[x,2.226,-87.434],[x,2.91,-88.01],[x,3.053,-88.337],[x,3.053,-91.54],
            [x,2.759,-91.87],[x,1.34,-91.87]],.186,verdigris)
  }
  // The eastern manifold formerly supplied the engine feedwater.
  line(b,[[-70.282,1.08,-95.523],[-69.613,1.08,-95.523],[-69.33,1.08,-95.941],
          [-69.33,1.08,-100.547],[-68.956,1.08,-100.937],[-67.445,1.08,-100.937]],.197,iron)
  for(const z of [-97.394,-99.734]){
    b.box(-69.33,.435,z,.416,.911,.43,slate)
    controlWheel(d,-69.33,1.678,z,.247)
    d.tube([-69.33,1.08,z-.194],[-69.33,1.08,z+.194],.276,verdigris,.276,9)
  }
  // Two nonidentical lifting pipes on the far clarifier.
  for(const [i,z] of [-101.701,-100.542].entries()){
    const x=-78.693+i*.569
    line(b,[[-80.297,1.385,z],[x-.212,1.385,z],[x,1.172,z],[x,.06,z]],
            .227,shade(oxide,1.16))
    controlWheel(d,x-.762,1.903,z,.249)
    b.box(x,.126,z,.846,.247,.883,slate)
  }
  b.box(-71.123,.228,-102.164,1.862,.465,2.207,slate)
  b.box(-71.13,1.128,-102.164,1.465,1.856,1.716,verdigris)
  for(let i=0;i<8;i++) d.box(-71.13,1.116,-102.871+.19*i,1.603,1.496,.059,iron)
  for(const x of [-71.626,-71.126,-70.626]){
    d.tube([x,2.019,-102.39],[x,2.662,-102.39],.061,iron)
    for(const y of [2.225,2.364,2.465]) d.tube([x,y,-102.39],[x,y+.084,-102.39],.125,0x705542,.079)
  }
  // Drooping, unpowered feeders terminate at a carrier, not a live lamp.
  b.tube([-69.241,-.204,-103.606],[-69.241,6.647,-103.606],.135,0x55443a,.092,7)
  b.box(-69.241,6.122,-103.606,.164,.181,2.141,oxide)
  for(const offset of [-.413,0,.413]) {
    const a:XYZ=[-69.241,6.284,-103.606+offset]
    b.tube([-69.241,6.116,-103.606+offset],a,.079,iron)
    const gable:XYZ=[-67.891,6.163,-103.581+offset]
    const shed:XYZ=[-71.68,4.241,-108.053+offset]
    for(const end of [shed,gable]) {
      d.tube([end[0],end[1]-.598,end[2]],end,.048,iron)
      d.tube([end[0],end[1]-.111,end[2]],end,.085,oxide)
      let prev=a
      for(let j=1;j<=6;j++){
        const t=j/6
        const point:XYZ=[a[0]+t*(end[0]-a[0]),a[1]+t*(end[1]-a[1])-.998*t*(1-t),a[2]+t*(end[2]-a[2])]
        d.beam(prev,point,.021,ink)
        prev=point
      }
    }
  }
  b.box(-67.813,5.639,-103.581,.37,.134,1.309,iron)
  // Sand filters on the old washdown pad, linked to the northern settler.
  for(const [k,x] of [-86.422,-83.991].entries()){
    const z=-109.526,r=k?.756:1.123,h=k?2.19:3.509
    b.tube([x,.035,z],[x,.294,z],r+.127,slate,r+.127,13)
    b.tube([x,.274,z],[x,h-.316,z],r,k?0x554434:0x454b47,r,13)
    b.tube([x,h-.318,z],[x,h,z],r,steel,r*.623,13)
    for(const dy of [.179,.534,.868]) {
      const y=.254+dy*(h-.547)
      d.tube([x,y,z],[x,y+.078,z],r+.035,iron,r+.035,13)
    }
    b.tube([x,h,z],[x,h+.214,z],r*.216,oxide,r*.21,10)
    line(b,[[x,h+.134,z],[x,h+.491,z],[x,h+.642,z+.189],
            [x,h+.642,-107.624],[x,h+.401,-107.324],[x,1.188,-107.324],
            [x,1.03,-107.159],[x,1.03,-106.482]],.122,iron)
  }
  // Bed isolation at hand height, alongside the southern service entrance.
  line(b,[[-81.631,1.186,-82.226],[-79.963,1.186,-82.226],
          [-79.611,.982,-82.226],[-79.611,.04,-82.226]],.193,verdigris)
  b.box(-79.657,.137,-82.226,.857,.281,.731,slate)
  b.tube([-80.803,1.186,-82.226],[-80.531,1.186,-82.226],.267,oxide,.267,12)
  controlWheel(d,-80.684,1.787,-82.226,.34)
}

function overflow(yard:Yard) {
  // The discharge has no connection to the navigable channel. A stained
  // concrete sump holds the last shallow puddle below the rusting outfall.
  at(yard,-58.236,-84.043,0,(b,d)=>{
    b.box(0,.148,0,4.873,.267,4.318,slate)
    b.box(0,.293,0,4.358,.027,3.804,0x303939)
    for(const s of [-1,1]){
      b.box(s*2.306,.388,0,.268,.821,4.303,0x736d5d)
      b.box(0,.387,s*2.025,4.363,.817,.276,dry)
    }
    line(b,[[-3.427,1.826,-.678],[-1.307,1.826,-.678],[-.925,1.518,-.678],
            [-.651,1.388,-.404],[-.651,1.388,.286]],.436,0x503c32)
    b.tube([-.651,1.388,.238],[-.651,1.388,.398],.514,oxide,.509,13)
    b.tube([-.651,1.388,.398],[-.651,1.388,.406],.398,ink,.401,13)
    for(let j=-2;j<=2;j++){
      const half=Math.sqrt(.401**2-(j*.148)**2)
      d.box(-.651+j*.148,1.388,.424,.024,2*half,.039,steel)
    }
    for(let j=0;j<10;j++){
      const x=-.651+.451*Math.sin(j*tau/10), h=1.388+.451*Math.cos(j*tau/10)
      d.tube([x,h,.392],[x,h,.444],.032,iron,.032,6)
    }
    b.box(-1.947,.812,-.678,.501,1.213,1.082,slate)
    b.box(-1.947,1.468,-.678,.634,.156,1.176,iron)
    d.tube([-1.991,1.826,-.678],[-1.911,1.826,-.678],.478,steel,.478,11)
    for(let j=0;j<9;j++) d.box(1.331,.81,-1.56+.39*j,1.704,.073,.064,iron)
    for(const z of [-1.527,1.534]) d.box(1.331,.761,z,1.765,.107,.172,iron)
    rail(d,[2.313,.777,-1.638],[2.313,.777,1.638])
    for(let i=0;i<21;i++){
      const x=d.rng()*3.67-1.906,z=1.21+d.rng()*.64
      d.face([[x,.321,z],[x+.23,.321,z-.17],[x+.336,.321,z+.028]],shade(0x555333,.68+d.rng()*.62))
    }
    for(let j=0;j<9;j++) reeds(d,[d.rng()*2.51-1.706,.331,1.268+d.rng()*.384],.613+d.rng()*.642)
  })
}

function weeds(b:Batch,x:number,z:number,size:number) {
  for(let i=0;i<13;i++){
    const t=tau*b.rng(),u=x+Math.cos(t)*size*b.rng(),v=z+Math.sin(t)*size*b.rng()
    const h=size*(.158+b.rng()*.55)
    b.face([[u-.103,.025,v],[u+.081,.019,v+.07],[u+h*(.21+Math.cos(t)*.46),h,v+h*Math.sin(t)*.5]],
           [wet,silt,b.rng()<.5?lichen:reed])
  }
}

/** Birch seedlings have taken hold on the broken north landing. Rushes and
 * damp spreads follow low points around the outlet and the concrete joint. */
function regrowth({mass:b,near:d}:Yard) {
  for(const [x,z,h] of [[-90.141,-108.98,5.84],[-88.107,-111.233,3.82],
                        [-55.518,-98.12,2.187]]) birch(b,[x,.053,z],h,true)
  for(const [x,z,k] of [
    [-90.241,-108.93,1.475],[-88.12,-111.01,1.331],[-88.58,-111.43,.68],
    [-67.721,-109.352,1.56],[-72.51,-101.02,.971],[-59.721,-88.117,1.761],
    [-55.491,-96.241,.862],[-55.8,-91.674,1.058],[-57.138,-81.441,.617],
    [-84.428,-79.947,.371],[-78.583,-88.957,.507],[-64.802,-79.631,.892],
    [-89.738,-91.691,.898],[-91.478,-92.483,.744],[-90.872,-93.359,.459],
  ]){
    gorse(b,[x,.041,z],k)
    for(let i=0;i<6;i++){
      const a=d.rng()*tau
      reeds(d,[x+k*Math.cos(a)*.509,.042,z+k*Math.sin(a)*.511],k*(.214+.352*d.rng()))
    }
  }
  for(const [x,z,r] of [[-78.641,-82.027,.434],[-78.84,-86.079,.731],
                        [-68.72,-98,.562],[-92.112,-94.629,.611],[-55.344,-86.319,.515]]){
    // Broad, irregular dark patches between damaged joints.
    const p=(i:number):XYZ=>{
      const a=i*tau/11
      const scale=.687+.239*Math.sin(i*3.128+x)
      return [x+Math.cos(a)*r*scale,.072,z+Math.sin(a)*1.867*r*scale]
    }
    for(let i=0;i<11;i++) d.face([[x,.072,z],p(i),p((i+1)%11)],[0x424643,0x515144,silt])
    for(let i=0;i<8;i++){
      const v=z+(d.rng()-.48)*r
      d.face([[x-.216*r,.078,v],[x+.361*r,.078,v-.021],[x+.115*r,.078,v+.009]],
             shade(0x62625b,.75+.44*d.rng()))
    }
  }
}

// This broken retaining wall is inset from R085. The gap in the southern
// return aligns with the walk between the first bed and the pumping shed.
const edge:XZ[]=[[-79.011,-78.281],[-82.959,-78.942],[-93.053,-80.839],
  [-93.053,-110.744],[-81.917,-114.011],[-62.058,-112.174],[-53.793,-103.372],
  [-54.622,-82.154],[-59.861,-78.896],[-72.78,-77.298],[-75.068,-77.646]]

function yardFloor(yard:Yard,buildings:Parcel[]) {
  const {mass:b,near:d}=yard
  const point=(x:number,z:number):XYZ=>[x,.024,z]
  for(let j=0;j<edge.length;j++){
    const [x,z]=edge[j],[u,v]=edge[(j+1)%edge.length]
    b.face([point(x,z),point(u,v),point(-73.7,-96)],[0x53543b,0x515138,0x837761])
    if(j===edge.length-1) break
    const length=Math.hypot(u-x,v-z),steps=Math.ceil(length/2.65)
    const at=(k:number,y:number):XYZ=>[x+(u-x)*k,y,z+(v-z)*k]
    const interrupted=j===1||j===4||j===6
    for(let i=0;i<steps;i++){
      const lo=i/steps,hi=(i+1)/steps
      const height=interrupted&&i%4>1?.343:.777
      const p=at((lo+hi)/2,height/2-.061)
      b.box(...p,length/steps+.014,height+.119,.191,shade(slate,.86+b.rng()*.262),0,Math.atan2(z-v,u-x))
      const foot=at(lo,-.076),head=at(lo,height+1.034)
      d.beam(foot,head,.073,iron)
      if(height>.6){
        for(const dy of [.284,.862]) d.beam(at(lo,height+dy),at(hi,height+dy),.034,iron)
        if(i%3!==0) d.beam(at(lo,height+.283),at(hi,height+.852),.025,oxide)
      }
      const tuft=at(lo,.029)
      if(d.rng()>.26) weeds(d,tuft[0]+(-74-tuft[0])*.021,tuft[2]+(-95-tuft[2])*.021,.327+d.rng()*.394)
    }
  }
  for(const p of buildings) {
    b.box(p.x,-.011,p.z,p.width+.511,.254,p.depth+.513,slate,0,p.yaw)
  }
  // Wide work surfaces are patches of uneven concrete, not a second road.
  const rows:[number,number,number,number,number,number][]=[
    [-78.853,-104.329,3.747,26.773,2,11],[-74.985,-90.704,14.61,2.709,6,1],
    [-74.386,-80.474,13.382,1.76,5,1],[-87.881,-111.282,6.611,3.671,3,2],
    [-66.912,-110.746,5.286,3.829,3,2],[-92.314,-94.533,13.335,2.175,6,1],
  ]
  for(const [x,z,w,h,n,m] of rows) {
    for(let i=0;i<n;i++) for(let j=0;j<m;j++){
      const u=x+w*i/n,v=z+h*j/m
      const y=.043+.011*b.rng()
      b.face([[u,y,v],[u+w/n-.028,y,v],[u+w/n-.039,y,v+h/m-.022],[u,y,v+h/m-.027]],
             shade(0x79735f,.817+b.rng()*.249))
      if(d.rng()<.47){
        const crack:XYZ=[u+.119,y+.004,v+.413]
        d.face([[u,y+.004,v+.263],crack,[u+.469,y+.004,v+1.104],
                [u+.126,y+.004,v+.524]],silt)
      }
    }
  }
  for(const i of [0,edge.length-1]){
    const [x,z]=edge[i],s=i===0?1:-1
    b.box(x,.994,z,.464,2.114,.423,slate)
    b.box(x,2.079,z,.533,.127,.478,dry)
    d.at(x,0,z,s*.89,()=>rail(d,[0,.311,0],[s*1.634,.311,0],3,1.369))
  }
  for(const [x,z,r] of [[-91.5,-109.37,1.357],[-83.57,-79.761,.67],[-59.09,-89.78,1.193],
                        [-74.291,-101.78,1.341],[-67.086,-109.199,1.259],[-92.18,-93.51,.566]]){
    for(let j=0;j<8;j++){
      const u=x+(d.rng()-.5)*r*2.1,v=z+(d.rng()-.5)*r*2.1
      const h=r*(.056+d.rng()*.32)
      d.tube([u,.021,v],[u+.071,h,v+.081],h*1.254,d.rng()>.44?wet:lichen,h*.563,5)
      weeds(d,u,v,r*.744)
    }
  }
}

export function createWaterworks(scene:Scene):void {
  const buildings=site.buildings.filter(p=>p.kind==='plant')
  const generator=buildings.find(p=>p.name==='旧发电机房')
  if(!generator) throw new Error('地图缺少旧发电机房地块')
  const yard:Yard={mass:new Batch(361),near:new Batch(432)}
  yardFloor(yard,buildings)
  for(const p of buildings) hall(yard,p)
  chimney(yard,generator)
  site.basins.forEach((basin,index)=>clarifier(yard,basin,index))
  maintenance(yard)
  pipeYard(yard)
  overflow(yard)
  regrowth(yard)
  const silhouette=yard.mass.mesh('Old waterworks · settling beds and generator hall')
  silhouette.position.y=generator.level
  scene.add(silhouette)
  // No hysteresis here. Seeking to the same shot from either direction must
  // give exactly the same rails, mullions and fine deposits.
  const hardware=yard.near.mesh('Waterworks · scraper drives, rails and weathering')
  const range=new LOD()
  const centre=new Vector3(-74,4,-95)
  range.position.copy(centre)
  range.position.y+=generator.level
  hardware.position.copy(centre).negate()
  range.addLevel(hardware,0)
  range.addLevel(new Object3D(),138)
  scene.add(range)
}
