import {Bench,tex,wood,gold,bronze,brass,ebony,mahog,oak,walnut,ivory,pi,half,lit,fire,sin,cos,TWO} from './workshop'
import {coatRail,wingColour} from './circulation'
import {arcades} from './circulation-arches'
import {hallFrieze,porcelain,musicCarpet,stairRod,railCrown,runner} from './circulation-hall'
import {hallRoof} from './plan'
import {frame,fern,chandelier} from './luminaires'
import type {Room} from '../commons/places'

function newel(b:Bench,x:number,y:number,z:number){
  b.box(x,y+.496,z,.188,.998,.191,wood())
  for(const h of [.113,.823,.99]){
    b.box(x,y+h,z,.255,.084,.255,mahog)
    b.box(x,y+h+.045,z,.249,.013,.249,h===.823?bronze:gold)
  }
  for(let i=0;i<4;i++)b.group(x,y,z,i*half,()=>{
    b.box(0,.469,.097,.134,.553,.012,ebony)
    b.box(0,.469,.105,.097,.506,.01,wood(0xc49973,.24,.73))
    b.box(0,.468,.113,.011,.396,.009,bronze)
    for(const d of [-1,1])b.box(0,.469+d*.183,.118,.041,.041,.01,gold,0,0,pi/4)
  })
  railCrown(b,x,y+1.039,z)
}
function stair(b:Bench){
 // 首级、末级和转台跟行走曲线共用原坐标，裙板只在梯身外沿加厚。
 const n=15,H=2.873,rise=H/n,run=.2,w=2.56,z0=-1.24
 const heel=z0-(n-.5)*run
 const north=-5.875, landingZ=(north+heel)*.5
 b.group(3.49,0,z0,0,()=>{
   for(let i=0;i<n;i++) {
     const z=-i*run, y=rise*i, length=w+Math.max(0,3-i)*.108
     b.box(0,y+rise/2,z,length,rise+.005,run+.014,wood(0xe3b497,2,1))
     b.bevel(0,y+rise-.023,z+.008,length+.067,.049,run+.027,.014,0xca9c70)
     b.box(0,y+rise/2,z+run/2+.009,1.764,rise,.021,0x781f32)
     b.box(0,y+rise+.006,z+.004,1.766,.016,run+.025,0x832b37)
     runner(b,0,y+rise+.015,z+.01,1.312,run+.002,0,false,2*i+1)
     runner(b,0,y+rise/2,z+run/2+.021,1.312,rise,0,true,2*i)
     stairRod(b,0,y+(i?.016:.002),z+run/2+.02,.907)
     for(const sign of [-1,1]){
       const end=length/2
       b.box(sign*(end+.879)*.5,y+rise-.039,z+.114,end-.876,.019,.025,walnut)
       b.box(sign*(end+.891)*.5,y+rise-.052,z+.111,end-.895,.008,.018,bronze)
       for(const d of [.671,.809]){
         b.box(d*sign,y+rise+.018,z,.025,.009,run+.018,gold)
         b.box(d*sign,y+rise/2,z+run/2+.024,.025,rise,.006,gold)
       }
       b.tile(.746*sign,y+rise+.024,z,.074,.074,brass,pi/4)
       if(i%7===0)newel(b,sign*1.225,y+rise,z)
       else b.turn(sign*1.225,y+rise-.015,z,[[0,.055],[.08,.042],[.17,.041],[.23,.06],[.316,.029],[.55,.042],[.695,.049],[.76,.027],[.9,.041],[.96,.04]],i%2===0?gold:walnut,9)
     }
   }
   for(const side of [-1,1]){
      b.bar([side*1.225,rise+.98,0],[side*1.225,H+.98,-run*(n-1)],.065,walnut,.067,14)
      b.bar([side*1.225,rise+1.033,0],[side*1.225,H+1.033,-run*(n-1)],.019,bronze)
      b.bar([side*1.225,rise+.921,0],[side*1.225,H+.921,-run*(n-1)],.043,mahog,.043,8)
      for(const s of [-1,1]){
        const x=side*1.225+s*.058
        b.bar([x,rise+.974,0],[x,H+.974,-run*(n-1)],.011,gold,.011,6)
      }
   }
   const pitch=Math.atan2(rise,run),span=Math.hypot(H,n*run)
   // 每级后缘的底角比理想斜面低近一个踏步，斜底板下缘须连续盖住锯齿。
   b.group(0,H*.5-.146,-run*(n-1)/2,0,()=>{
     b.box(0,0,0,w+.018,.185,span+.079,wood(0xb08972,2,3))
     for(const s of [-1,1]){
       b.box(1.285*s,.032,0,.071,.282,span+.062,mahog)
       b.box(1.322*s,-.052,0,.017,.024,span+.052,gold)
       b.box(1.097*s,-.105,0,.065,.043,span-.064,bronze)
     }
     for(let i=1;i<6;i++)b.box(0,-.109,(i/6-.5)*span,2.176,.041,.046,mahog)
   },pitch)
 })
 // 东侧观景台和转台齐缝拼接，前缘退让大厅东门。
 b.box(3.466,H-.079,landingZ,2.595,.178,heel-north,walnut)
 b.tile(3.464,H+.012,landingZ,2.574,heel-north,tex(8,0xd1ab97))
 b.box(3.466,H+.017,landingZ,2.418,.012,1.471,0x882339)
 b.tile(3.466,H+.024,landingZ,2.372,1.415,tex(0,0xe1baae))
 for(const s of [-1,1]) b.box(3.466,H+.029,landingZ+s*.694,2.371,.009,.023,brass)
 // 靠门套的最后一掌宽退到门楣外侧，东门上沿不会插进观景台。
 b.box(5.439,H-.096,-3.36,1.351,.206,5.05,walnut)
 b.box(6.272,H-.096,-3.623,.314,.206,4.524,walnut)
 b.box(5.439,H-.174,-.844,1.351,.138,.112,mahog)
 b.box(5.439,H-.137,-.784,1.351,.023,.027,brass)
 for(let j=0;j<6;j++){
   const z=-1.158-.876*j
   b.box(j?5.596:5.439,H-.218,z,j?1.641:1.34,.051,.087,mahog)
   b.box(4.806,H-.106,z,.119,.202,.091,bronze)
 }
 b.box(5.459,H+.016,-3.36,1.296,.023,4.99,0x882339)
 b.tile(5.459,H+.029,-3.36,1.209,4.967,tex(0,0xe1baae,1,2))
 for(let i=0;i<13;i++)b.turn(4.838,H,-1.12-i*.224,[[0,.041],[.32,.078],[.49,.031],[.67,.06],[.95,.034]],bronze,8)
 b.box(4.838,H+.971,-2.437,.111,.123,3.121,mahog)
 for(let i=1;i<6;i++) b.turn(4.8+i*.207,H,-.84,
   [[0,.049],[.134,.049],[.19,.063],[.372,.031],[.677,.052],[.739,.035],[.824,.062],[.95,.046]],
   i%2?walnut:bronze,8)
 b.box(5.425,H+.964,-.84,1.25,.094,.122,walnut)
 newel(b,6.035,H,-.918)
 newel(b,4.8,H,-.84)
 for(let z of [-5.3,-1.55]){
   b.turn(5.87,0,z,[[.01,.215],[.37,.195],[.481,.151],[.556,.145],[2.376,.107],[2.526,.189],[2.84,.258]],mahog,12)
   // 观景台柱头和梁底咬合，纵槽在两道柱箍之间收口。
   for(let i=0;i<12;i++)b.group(5.87,0,z,i*pi/6,()=>{
     b.bar([0,.54,.137],[0,2.381,.102],.015,wood(0xe4ab80,.09,2),.012,6)
   })
   b.box(5.87,H-.282,z,.432,.083,.463,wood())
   b.box(5.87,H-.236,z,.463,.036,.511,bronze)
   b.box(5.87,H-.197,z,.483,.062,.554,mahog)
   for(const h of [.32,.533,2.458,2.667]) b.cyl(5.87,h,z,.201,.046,brass)
 }
}
function consoleTable(b:Bench){
  for(const s of [-1,1])for(const u of [-1,1])b.turn(s*.676,0,u*.216,[[0,.052],[.051,.064],[.128,.039],[.571,.062],[.61,.093],[.727,.077]],mahog,10)
  b.bevel(0,.737,0,1.671,.117,.632,.038,walnut)
  b.box(0,.802,0,1.697,.026,.652,gold)
  b.tile(0,.817,0,1.657,.599,tex(10))
  b.turn(0,.82,0,[[0,.111],[.053,.099],[.189,.173],[.312,.089],[.389,.086],[.432,.114]],0x39717a,22)
  for(const y of [.855,1.032,1.242])b.ring(0,y,0,y>1.2?.103:y>1?.163:.106,.012,gold,half)
  for(let i=0;i<17;i++){
    const a=i*2.4,x=sin(a)*(.122+b.r*.15),z=cos(a)*(.132+b.r*.128),h=1.423+b.r*.27
    b.bar([0,1.214,0],[x,h,z],.006,0x39512b)
    // 淡色花瓣与叶片分层，茎的数量和随机流不变。
    const bloom=i%3===0?0xb03939:0xf8d8ae
    for(let j=0;j<5;j++){
      const t=a+j*TWO/5
      b.orb(x+.033*sin(t),h,z+.033*cos(t),.034,.027,.046,bloom,7,t,-.49)
    }
    b.orb(x,h+.018,z,.032,.033,.032,i%3===0?0x7d1e29:0xd99c50,7)
    b.orb(x*.54+.051*sin(a),1.214+(h-1.214)*.54,z*.54+.051*cos(a),.033,.013,.087,i%2?0x395734:0x587046,7,a,-.36)
  }
}
export function hall(b:Bench){
  stair(b)
  musicCarpet(b)
  hallFrieze(b)
  porcelain(b)
  b.begin('hall','high',1)
  chandelier(b,0,hallRoof,.02,hallRoof-4.07,12,1.48)
}
export function gallery(b:Bench,r:Room){
  const {w,d,id}=r
  if(id==='vestibule'||id==='corridor'){
    const x=id==='vestibule'?4.036:1.247
    b.group(x,0,-1.361,0,()=>consoleTable(b))
    b.onWall(0,()=>frame(b,x,2.259,.18-d/2,1.8,1.233,tex(id==='vestibule'?29:30)))
    if(id==='vestibule')b.onWall(0,()=>coatRail(b))
  }else{
    // 门口与廊道折角留空，盆栽只在无出口的端窗旁落地。
    fern(b,.661,-d/2+.862,.742)
    if(id!=='rear')fern(b,-.65,d*.5-.85,.752)
  }
  b.begin(id,'high',1)
  arcades(b,r,wingColour(id))
  const len=Math.max(w,d),n=Math.max(1,Math.round(len/7.2))
  for(let i=0;i<n;i++){
    const a=len*((i+.5)/n-.5)
    chandelier(b,w>d?a:0,3.8,w>d?0:a,.593,5,.492)
  }
}

