import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { terrainHeight } from '../terrain.ts'
import { awning, bin, cart, creel, iron, oak, old } from './goods.ts'
import { resident } from './residents.ts'
import { gorse, reeds } from '../terrain/botany.ts'
import { onApproach } from './clearance.ts'

const granite=0x726c64, coping=0xb7a58b, bronze=0x354444

// Granite coping, dressed stone piers and cast iron guard rails share the
// same module on the town steps, the chapel green and the school yard.
function parapet(b:Batch,length:number,rail=true) {
  const segments=Math.ceil(length/2.64), gap=length/segments
  b.box(0,-.593,0,length,1.807,.441,granite)
  b.box(0,.293,0,length+.04,.119,.499,coping)
  for(let i=0;i<=segments;i++) {
    const x=-length*.5+gap*i
    b.box(x,-.301,0,.455,2.26,.504,shade(granite,1.19))
    b.box(x,.819,0,.556,.134,.602,coping)
    if(i===segments)continue
    b.box(x+gap*.5,.761,0,gap,.066,.085,rail?bronze:oak)
    if(rail) {
      const bars=Math.floor((gap-.44)/.183)
      b.box(x+gap*.5,.447,0,gap,.04,.041,bronze)
      for(let j=0;j<bars;j++)b.box(x+.22+(gap-.44)*(j+.5)/bars,.586,0,.032,.414,.032,iron)
    }
  }
}

function lantern(b:Batch) {
  b.contact(.648)
  b.tube([0,-.19,0],[0,.38,0],.216,bronze,.153,8)
  b.tube([0,.33,0],[0,2.83,0],.094,bronze,.058,7)
  for(const h of [.402,2.62,2.77]) b.tube([0,h,0],[0,h+.069,0],.12,old,.115,8)
  b.tube([0,2.81,0],[0,2.938,0],.08,bronze,.218,6)
  b.tube([0,2.938,0],[0,3.396,0],.177,0xe4b273,.245,6,.61)
  for(let i=0;i<6;i++) {
    const x=Math.cos(i*Math.PI/3),z=Math.sin(i*Math.PI/3)
    b.beam([x*.176,2.935,z*.176],[x*.249,3.399,z*.249],.03,bronze)
  }
  b.tube([0,3.396,0],[0,3.59,0],.322,bronze,.054,6)
  b.tube([0,3.567,0],[0,3.711,0],.071,bronze,.01,6)
}

// Large worn setts, two lighter gutters and a concentric band around the
// fountain. Keep the brass points of the existing compass rose visible.
function flagstones(b:Batch) {
  const stone=[0xa39581,0xa89681,0xa99a86,0xa89680,0x9d9081]
  const slab=(x:number,z:number,r:number,v:number,c:number,y=.044)=>
    b.face([[x,y,z],[x,y,v],[r,y,v],[r,y,z]],c)
  for(let i=0;i<22;i++) {
    const z=-6.6+i*.6
    let x=-11.61
    for(let j=0;x<11.61;j++) {
      const stop=Math.min(11.61,x+(j===0&&i%2===0?.57:.94+.383*b.rng()))
      if(stop-x>.047)slab(x,z,stop-.021,z+.579,stone[Math.floor(b.rng()*stone.length)])
      x=stop
    }
  }
  for(const sign of [-1,1]) {
    const x=sign*11.78,z=sign*6.767
    slab(x-.177,-6.964,x+.177,6.964,granite,.045)
    slab(-11.59,z-.171,11.59,z+.171,granite,.045)
    const u=sign*2.12
    slab(u-.106,-6.6,u+.106,6.6,0xbba990,.046)
  }
  b.at(-2.045,0,-1.657,0,()=>{
    const ring=(t:number,r:number):XYZ=>[r*Math.sin(t*Math.PI/16),.048,r*Math.cos(t*Math.PI/16)]
    for(let i=0;i<32;i++) {
      b.face([ring(i,1.25),ring(i+.994,1.25),ring(i+.994,2.27),ring(i,2.27)],0x75665a)
      b.face([ring(i,2.27),ring(i+.994,2.27),ring(i+.994,2.58),ring(i,2.58)],i%4?coping:granite)
    }
  })
}

function marketStand(b:Batch,cloth:number,version:number,foot=.023) {
  for(const x of [-1,0,1])b.contact(1.36,x,1.33)
  awning(b,3.313,2.099,cloth,true)
  b.box(0,.865,1.533,2.758,.093,.842,oak)
  for(const x of [-1.221,1.221]) {
    b.box(x,.31,1.548,.105,1.06,.522,old)
    b.box(x,.47,1.962,.096,.74,.064,oak)
  }
  b.box(0,.519,1.911,2.671,.604,.047,shade(cloth,.88))
  b.box(0,.264,1.936,2.659,.061,.012,coping)
  for(const x of [-.878,.018,.84]) b.at(x,.912,1.579,x*.142,()=>{
    if(x<0)creel(b,.274,true)
    else bin(b,true,.18)
  })
  b.at(-.521,foot,.629,.32,()=>resident(b,version,'offer'))
  b.at(.886,0,.347,-.14,()=>creel(b,.339))
}

function clockSquare(b:Batch,street:number) {
  flagstones(b)
  for(const s of [-1,1]) {
    b.at(s*7.1,0,-7.246,0,()=>parapet(b,9.392))
    // The retaining wall below the balustrade carries two flower beds.
    // Its foot is below the sloping verge, including the exposed ends.
    b.box(s*7.1,-1.326,-7.39,9.4,2.501,.56,0x71695c)
    b.box(s*7.1,-.461,-7.937,9.4,1.015,.795,0x4e4a38)
    b.box(s*7.1,-1.18,-8.385,9.4,2.409,.293,0x776f63)
    b.box(s*7.1,.012,-8.385,9.48,.074,.394,coping)
    for(let i=0;i<13;i++){
      const x=s*(2.73+.719*i), z=-7.94+.069*Math.cos(i*3)
      const h=.39+.31*b.rng()
      gorse(b,[x,-.03,z],h)
      if(i%3===0)reeds(b,[x+.17,0,z],h*1.45)
      const petals=[0xe5c680,0xaac0c6,0xd17b5c,0xe9dbc4][(i+2*s+4)%4]
      for(let j=0;j<5;j++){
        const a=x+.207*Math.cos(j*2.4),v=z-.108+.163*Math.sin(j*2.4)
        const y=h*(.69+.28*b.rng())
        b.tube([a,.065,v],[a,y,v],.012,0x52623a,.009,3)
        b.tube([a,y-.038,v],[a,y+.048,v],.039,petals,.08,5)
      }
    }
    b.at(s*2.404,.89,-7.246,0,()=>lantern(b))
    // Retaining cheeks below the two wings. The central stair is supplied
    // by the street builder, so leave its full 8.66 m width clear.
    // The survey axes differ by 0.013 radians. Work from the stair
    // centreline here to keep both inner ends flush against its parapet.
    b.at(-.73+s*6.933,0,12.59+s*.09,-.013,()=>{
      // 台地外缘退至路肩后面，基脚落到钟楼街下方。
      b.box(0,1.406,.806,5.162,3.315,2.356,granite)
      b.box(0,2.981,-.295,5.216,.181,.42,coping)
      for(const x of [-2.307,0,2.307]) {
        b.box(x,2.246,-.408,.449,1.965,.418,shade(granite,1.11))
        b.box(x,3.245,-.417,.548,.148,.549,coping)
      }
      b.box(0,3.244,-.417,4.58,.059,.074,bronze)
      b.box(0,3.609,-.417,4.58,.065,.071,bronze)
      for(let k=-11;k<=11;k++)b.box(k*.196,3.34,-.417,.033,.535,.033,bronze)
    })
    b.at(-.73+s*6.482,.035,5.776,0,()=>lantern(b))
  }
  // A short second flight faces the fishmongers' lane. Its top follows
  // the plaza, then the lower treads meet the rising bank at street level.
  b.box(0,-.507,-7.346,4.466,1.1,.816,granite)
  // 两米进深内等分实测高差，最下一级在渔行街路缘前结束。
  const count=Math.max(1,Math.ceil((.043-street)/.17)-1),run=2.05/count
  for(let i=0;i<count;i++) {
    const z=-7.754-run*(i+.5),y=.043+(street-.043)*(i+1)/(count+1)
    b.box(0,y-.58,z,4.41,1.16,run+.002,shade(0x908371,.927+.117*b.rng()))
    b.box(0,y-.029,z-run*.5+.012,4.454,.057,.049,coping)
    for(const s of [-1,1])b.box(s*2.262,y-.395,z,.299,1.29,run+.004,granite)
  }
  b.at(10.931,.036,.111,-1.526,()=>marketStand(b,0x3f7571,9))
  b.at(8.277,.046,1.061,1.295,()=>resident(b,7,'listen'))
  b.at(10.838,.033,3.629,-1.62,()=>marketStand(b,0xa44935,11))
  b.at(8.262,.046,3.596,1.882,()=>resident(b,8,'bid'))
}

// Two separate wharf platforms. The gaps line up with the three timber
// fingers, leaving a straight path for carts between boat and auction.
function quayTrade(b:Batch,west:boolean) {
  const half=west?7.4:5.4
  b.box(0,-.121,0,half*2,.317,3.39,old)
  for(let i=0;i<14;i++) {
    const z=(i-6.5)*.242
    b.box(0,.06,z,half*2,.072,.236,shade(0x8c765d,.88+.175*b.rng()))
  }
  for(const s of [-1,1]) {
    b.at(s*(half-.296),.092,.981,0,()=>lantern(b))
    b.box(s*(half-.073),.015,0,.162,.316,3.447,old)
  }
  if(west) {
    b.at(-3.811,.101,-1.481,.017,()=>marketStand(b,0xad5c33,13,.008))
    b.at(-.344,.101,-1.485,-.024,()=>marketStand(b,0x356565,15,.008))
    b.at(-2.133,.102,-.013,2.169,()=>resident(b,4,'listen'))
    b.at(4.914,.097,-.44,-1.164,()=>cart(b))
  } else {
    b.at(3.818,.1,.33,-1.823,()=>resident(b,5,'sort'))
    b.at(-3.674,.1,-.713,.519,()=>cart(b))
    b.at(-1.932,.1,-1.19,.461,()=>creel(b,.423,true))
  }
  const pile=west?2.279:1.458
  for(let i=0;i<3;i++)for(let j=0;j<2;j++) {
    const height=(i+2*j)%3+1
    for(let k=0;k<height;k++)b.at(pile+(i-1)*.814,.101+k*.32,j*.656-.667,k*.041,
      ()=>bin(b,k===height-1,.32))
  }
}

export function civic(row:(x:number)=>Batch) {
  for(const x of [-261,-232]) {
    const b=row(x)
    b.at(x,terrainHeight(x,77.066),77.066,0,()=>quayTrade(b,x===-261))
  }
  for(const {name,polygon} of site.squares) {
    const [a,corner,c]=polygon,x=(a[0]+c[0])*.5,z=(a[1]+c[1])*.5
    const yaw=-Math.atan2(corner[1]-a[1],corner[0]-a[0]), b=row(x)
    const at=(u:number,v:number,t:number,fn:()=>void)=>{
      const px=x+u*Math.cos(yaw)+v*Math.sin(yaw),pz=z+v*Math.cos(yaw)-u*Math.sin(yaw)
      b.at(px,terrainHeight(px,pz),pz,t+yaw,fn)
    }
    if(name==='钟楼广场') {
      const street=terrainHeight(x-9.85*Math.sin(yaw),z-9.85*Math.cos(yaw))+.06
      at(0,0,0,()=>clockSquare(b,street-terrainHeight(x,z)))
    }
    if(name==='礼拜堂小院'||name==='校院'||name==='海员花园') {
      const h=Math.hypot(a[0]-corner[0],a[1]-corner[1])*.5-.58
      const v=name==='礼拜堂小院'?-7.74:name==='校院'?-5.49:-5.94
      for(const s of [-1,1]) {
        // 让出转角道路和偏轴的教堂门廊。端柱、柱帽及其灯座共用标高。
        const blocked=(u:number)=>onApproach(x+s*u*Math.cos(yaw)+v*Math.sin(yaw),
          z+v*Math.cos(yaw)-s*u*Math.sin(yaw),.58,true)
        let inner=2.4,outer=h
        while(inner<outer&&blocked(inner))inner+=.16
        while(outer>inner&&blocked(outer))outer-=.16
        if(outer-inner<1.1)continue
        at(s*(outer+inner)*.5,v,0,()=>{
          parapet(b,outer-inner,name!=='校院')
          if(name!=='校院')b.at(-s*(outer-inner)*.5,.886,0,0,()=>lantern(b))
        })
      }
    }
  }
}
