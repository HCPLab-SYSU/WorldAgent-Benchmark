import { cells, type XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { ground } from '../terrain.ts'
import { footpaths as routes } from '../walk.ts'
import { cliffEdge, towerEdge, towerSlope } from './highwalk.ts'
import { shelterApproaches } from './shelter.ts'
import { fanLanding, stoneCourt } from './landings.ts'
import { along, course, flightRails, handrails, move, paved, pavingStrips, slab, type Strip } from './course.ts'

const iron = 0x3a3935, timber = 0x483831, pipe = 0x4e4437

function wall(b:Batch,s:Strip,side:number,height:number) {
  const n = Math.ceil(s.run/1.35)
  // 北端给横向巷口留出最后一段。
  const count=side<0?n-1:n
  for (let i=0; i<count; i++) {
    const a=side*(s.half-.066), d=side*(s.half-.252)
    const u=i/n, v=(i+.985)/n
    const h=height*(.95+b.rng()*.091)
    const p=[s.point(u,a,h),s.point(u,d,h),s.point(v,d,h),s.point(v,a,h)]
    slab(b,p,shade(0x726658,.891+b.rng()*.18),0x51483e,h+.49)
  }
}

function arch(b:Batch,x:number,y:number,z:number,yaw:number) {
  b.at(x,y,z,yaw,()=>{
    b.tube([0,-.295,0],[0,3.27,0],.084,iron,.044,7)
    b.tube([0,-.282,0],[0,.324,0],.151,iron,.093,7)
    b.tube([0,3.15,0],[0,3.15,.597],.027,0x584e41,.026,6)
    b.tube([0,2.91,0],[0,3.15,.341],.018,0x625244)
    b.tube([0,3.15,.56],[0,3.034,.56],.038,iron)
    b.tube([0,2.99,.56],[0,3.094,.56],.152,pipe,.071,6)
    b.tube([0,2.789,.56],[0,2.995,.56],.078,0xcca777,.117,6,.64)
    b.tube([0,2.781,.56],[0,2.811,.56],.091,iron)
    b.box(0,.584,.062,.22,.288,.131,0x49423c)
  })
}

// 直梯的内角突出于泵房通道的延长线。由此角向外分扇铺石，
// 不让条带对角线越出凹角，水平铺面和下面的承台用同一圈边界。
function pumpLanding(b:Batch,stair:Strip,exit:Strip) {
  const inside=stair.point(1,stair.half), near=stair.point(1,-stair.half)
  const far=exit.point(0,-exit.half), end=exit.point(0,exit.half)
  const rim=[inside,end,far,near]
  b.face(rim.map(p=>move(p,-.012)),0x463f37)
  for(const [a,c] of [[near,far],[end,inside]]) {
    b.face([a,c,move(c,-.49),move(a,-.49)],[0x635849,0x635849,0x393331,0x393331])
  }
  // 内侧的扇心是一块整石。外环在灰缝处露出低 12 毫米的承台。
  const ring=[end,along(end,far,.5),far,along(far,near,.33),along(far,near,.66),near]
  const hub=ring.map(p=>along(inside,p,.36))
  b.face([inside,hub[0],hub[2],hub[5]],0x73675a)
  for(let i=0;i<ring.length-1;i++){
    const a=along(ring[i],ring[i+1],i?.009:0)
    const c=along(ring[i+1],ring[i],i===ring.length-2?0:.009)
    const color=shade(0x706454,.95+.051*Math.sin(i*2.41))
    b.face([along(inside,a,.366),a,c,along(inside,c,.366)],
      [shade(color,.84),color,shade(color,1.09),color])
  }
}

function bank(b: Batch) {
  // 码头和南桥台的接缝都沿南北方向。沿每条纵边延长或截短到
  // 同一条缝，保留横向净宽，避免斜坡尽头一侧缺石、另一侧压上平台。
  function meetPlatform(s:Strip):Strip {
    const x=s.point(1)[0]
    return {...s,point:(u,side=0,h=0)=>{
      const a=s.point(0,side), c=s.point(1,side)
      const p=s.point(u,side,h), dx=u*(x-c[0])
      return [p[0]+dx,p[1],p[2]+dx*(c[2]-a[2])/(c[0]-a[0])]
    }}
  }
  const [court,shore,quay]=course(routes.c01.slice(1,5),1.82)
  pavingStrips(b,[court,shore,meetPlatform(quay)],0x706353)
  const [lane,flight]=course(routes.c02.slice(5,8),1.739)
  const approach=meetPlatform(flight)
  pavingStrips(b,[lane,approach],0x675d51)
  // 北端转向泵房的石坪先接齐整幅梯脚，再向东转弯。
  // 若踏步也跟着斜接，西侧末两级和栏杆会伸进船厂路。
  const north=routes.c02.slice(11,-1)
  const stair=course(north.slice(0,2),1.914)[0]
  const exit=course(north,1.914)[2]
  pavingStrips(b,[stair,exit],0x675d51)
  pumpLanding(b,stair,exit)
  wall(b,{...approach,half:1.822/2},1,.263)
  wall(b,course(north.slice(0,2),1.953)[0],-1,.174)
  arch(b,-59.02,2.746,14.76,.487)
  // 东侧末级进入泵房转弯区，末柱落在倒数第二级。西侧保留船厂路开口。
  const n=Math.ceil(Math.abs(stair.rise)/.147)
  handrails(b,{...stair,point:(u,side=0,h=0)=>
    stair.point(side>0?Math.min(u,1-1.5/n):u,side,h)},n,-1)
}

function station(b:Batch) {
  // Two separate rear doors open onto the same gravelled service court.
  paved(b,routes.c41.slice(2),1.608,0x655e54)
  paved(b,routes.c42.slice(2),1.59,0x6d6356)
  paved(b,routes.c43,1.6,0x706454)
  const [x,y,z]=cells.tide_monitor
  b.box(x,y-.43,z,2.44,.854,2.474,0x584e42)
  const ends:XYZ[]=[[x+.929,y,z-1.62],[x+1.035,y,z-.157],[x+.89,y,z+1.141]]
  for (let i=0;i<ends.length;i++) {
    const p=ends[i]
    b.tube(move(p,-.53),move(p,1.028),.042,iron,.039,5)
    if (i>0) for (const h of [.944,.462])
      b.tube(move(ends[i-1],h),move(p,h),.025,iron,.026,6)
  }
  // Small chart cabinet. The reader on the platform can look over the lip.
  const a:XYZ=[x+.829,y,z-.74]
  b.box(a[0],y+.435,a[2],.117,.872,.098,iron)
  b.box(a[0],y+.92,a[2],.34,.096,.569,timber,0,0,.24)
  b.box(a[0]-.011,y+.975,a[2],.294,.015,.505,0xafa289,0,0,.24)
  const [u,h,v]=cells.tide_service
  b.box(u,h-.53,v,2.17,1.046,2.105,0x514940)
  for (const side of [-1,1]) {
    const p:XYZ=[u+side*.827,h,v-.772]
    b.beam(p,move(p,.965),.072,iron)
  }
  b.box(u,h+.91,v-.772,1.736,.068,.063,pipe)
  b.box(u,h+.34,v-.772,1.712,.034,.047,iron)
}

function yardGear(b:Batch,x:number,z:number,theta:number) {
  const floor=ground(x,z)
  b.at(x,floor-.056,z,theta,()=>{
    const posts:XYZ[]=[[-1.67,2.32,.03],[1.56,2.23,-.06]]
    for (const p of posts) b.tube([p[0],-.784,0],p,.087,timber,.054,5)
    b.beam(move(posts[0],-.094),move(posts[1],-.094),.073,pipe)
    // Two worn panels on the drying frame. Irregular verticals are narrow
    // enough to read as old netting when the viewer walks past at eye level.
    for (let i=0; i<16; i++) {
      const u=i/15
      const a=along(posts[0],posts[1],.15+.72*u)
      const toe:XYZ=[a[0]+.131,.563-.156*Math.sin(u*Math.PI),a[2]+.144]
      b.beam(move(a,-.114),toe,.013,0x574b3e)
      if (i===4 || i===6 || i===11) {
        const crown=move(a,-.214)
        b.tube(move(crown,-.296),crown,.057,0x814d39,.082,6)
        b.tube(move(crown,-.11),move(crown,-.064),.084,0xa29271,.081,6)
      }
    }
    for (let i=0;i<7;i++) {
      const h=1.824-i*.21, dz=.165*i/7
      const p:XYZ=[-1.197,h,.019+dz], q:XYZ=[1.121,h-.071,-.048+dz]
      const mid=move(along(p,q,.53),-.059*i/3)
      b.beam(p,mid,.013,0x51453a)
      b.beam(mid,q,.013,0x51453a)
    }
    b.box(-.32,.208,.468,.831,.449,.593,0x6e5440)
    for (const h of [.1,.38]) b.box(-.32,h,.757,.909,.074,.044,0x4c3d32)
    b.tube([.504,0,.556],[.504,.652,.556],.234,0x796049,.218,9)
    for (const h of [.164,.54]) b.tube([.504,h,.556],[.504,h+.032,.556],.24,iron,.238,9)
  })
}

export function west(b:Batch) {
  bank(b)
  station(b)
  // 第一块石板平接电台后门门槛，转过墙角后再沿巷道斜接。
  const [door,...yard]=course(routes.c26.slice(3),1.63)
  const [x,y,z]=door.point(0)
  pavingStrips(b,[{...door,point:(t,side=0,h=0)=>
    along([x-side,y+h,z],door.point(1,side,h),t)},...yard])
  paved(b,routes.c27.slice(0,5),1.74)
  // 后巷的末段由 1.81 米收至仓前的 1.69 米。两侧均与下一段共用切口，
  // 路基、石板和灰缝使用同一组端点，避免在转角留下错台。
  const alley=course([...routes.c28,routes.c29[1]],1.81).slice(0,-1)
  const store=course([routes.c28.at(-2)!,...routes.c29],1.69).slice(1)
  const last=alley.at(-1)!, next=store[0]
  alley[alley.length-1]={...last,point:(t,side=0,h=0)=>
    along(last.point(0,side,h),next.point(0,side*next.half/last.half,h),t)}
  const rear=course(routes.c31.slice(3),1.71)
  const east=course(routes.c32,1.694)
  stoneCourt(b,cells.dry_store,[{path:store,end:1},{path:rear,end:1},{path:east,end:0}],1.27)
  for(const path of [alley,store,rear,east])pavingStrips(b,path)
  const branch=routes.c33.slice()
  // 支路先借用桥头平台，在平台内起坡，避开斜穿主路的高边。
  branch[0]=move(along(branch[0],branch[1],.11),-.038)
  paved(b,branch,1.712)
  // 石路与木桥采用同一横截面，弯道两边既不重叠也不留楔形缝。
  const entry=course([...routes.c11.slice(1),routes.c12[1]],2.22)
  pavingStrips(b,entry.slice(0,-1),0x7d705c)
  yardGear(b,-36.55,29.626,.312)
  arch(b,-53.206,ground(-53.206,24.79),24.79,.364)
}

// c37、c39 的末段共用一条中线。石坪在栈道木板的外沿收口，
// 另外两边分别贴住北坡的石路、看守屋台阶的末级。三处标高各不相同。
function cliffFork(b:Batch,flights:Strip[]) {
  const half=.799
  const toe=flights.at(-1)!
  const corner=toe.point(1,-half), end=toe.point(1,half)
  const start:XYZ=[corner[0]-2*half,corner[1],corner[2]]
  const north=course([routes.c36.at(-2)!,...routes.c37.slice(0,-2),along(start,corner,.5)],half*2).slice(1)
  const last=north.pop()!
  const ramp:Strip={...last,point:(t,side=0,h=0)=>
    along(last.point(0,side,h),move(along(start,corner,.5+.5*side/half),h),t)}
  pavingStrips(b,[...north,ramp],0x746857)
  pavingStrips(b,flights,0x746857)

  const [west,joint,east]=cliffEdge()
  const edge=(p:XYZ,q:XYZ,x:number)=>along(p,q,(x-p[0])/(q[0]-p[0]))
  const left=edge(west,joint,start[0]), right=edge(joint,east,end[0]+.05)
  fanLanding(b,joint,[left,start,corner,end,right])
}

// 从最后一段梯的两条外边线延伸到桥边。在较短的一侧也留出平石，
// 让末级的立面、压顶和栏杆不穿进木板。南侧与 R084 的平台共边。
function towerStair(b:Batch,strips:Strip[],lamp:boolean) {
  const s=strips.at(-1)!
  const [west,joint,east]=towerEdge(lamp?-1:1)
  const slope=towerSlope()
  const hit=(side:number,edge:XYZ):XYZ=>{
    const a=s.point(0,side),c=s.point(1,side)
    const dx=edge[0]-joint[0],dz=edge[2]-joint[2]
    const cross=(p:XYZ)=>dx*(p[2]-joint[2])-dz*(p[0]-joint[0])
    const t=cross(a)/(cross(a)-cross(c))
    const [x,,z]=s.point(t,side)
    return [x,joint[1],z]
  }
  const left=hit(-s.half,lamp?east:west)
  const right=hit(s.half,lamp?west:slope.point(0,slope.half))
  pavingStrips(b,strips,lamp?0x857864:0x746857)
  fanLanding(b,joint,[left,s.point(1,-s.half),s.point(1,s.half),right])
}

export function ridge(b:Batch) {
  shelterApproaches(b)
  const path=routes.c38.slice()
  path[0]=along(path[0],path[1],.728)
  const north=course(path,1.598)
  const west=course(routes.c39,1.598).slice(0,-2)
  const keeper=course(routes.c40,1.598).slice(0,-1)
  const lighthouse=course(routes.c14,1.602).slice(0,-1)
  stoneCourt(b,cells.beacon_keeper,[{path:north,end:1},{path:west,end:0},{path:keeper,end:0}],1.12)
  pavingStrips(b,north,0x746857)
  towerStair(b,keeper,false)
  cliffFork(b,west)
  towerStair(b,lighthouse,true)
  paved(b,routes.c55.slice(0,-3),1.604,0x786b59)
  flightRails(b,west.slice(-2))
  flightRails(b,keeper.slice(1,2))
  flightRails(b,keeper.slice(-2))
  flightRails(b,lighthouse.slice(-1))
}
