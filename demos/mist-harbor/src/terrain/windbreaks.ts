import type { XYZ } from '../atlas.ts'
import type { Batch } from '../paint.ts'
import { inTown } from '../district.ts'
import { site } from '../site.ts'
import { reeds,gorse, type Habit } from './botany.ts'
import { Canopy } from './canopy.ts'
import { byStreetTree } from './yards.ts'
import { bankDistance } from './channel.ts'
import { grade, workingEdge } from './height.ts'
import { fracture } from './ridges.ts'
import type { Sectors } from './stone.ts'

type Surface = (x:number,z:number)=>number
const full = 2*Math.PI

function windward(x:number,z:number) {
  return fracture(.036*x+.028*z,.040*z-.008*x)*.86+fracture(x*.123,z*.151)*.39
}

// workingEdge 包含主码头的栈桥和独立建筑。镇内地块、道路和沟渠则由
// inTown 查询。仅当树冠会越界时才沿半径向内搜索，给路肩留出余量。
function room(x:number,z:number,radius:number) {
  const edge=Math.min(radius,workingEdge(x,z)-.14)
  if(!inTown(x,z,edge+.14))return Math.max(0,edge)
  let lo=0,hi=edge
  for(let i=0;i<6;i++) {
    const r=(lo+hi)*.5
    if(inTown(x,z,r+.14))hi=r
    else lo=r
  }
  return lo
}

// A cluster of low, split rocks with a strip of lichen on the exposed face.
function outcrop(b:Batch,[x,y,z]:XYZ,r:number,height:Surface) {
  const a:XYZ=[x-r,y-.29*r,z-.41*r], c:XYZ=[x+r,y-.27*r,z+.51*r]
  const d:XYZ=[x-.4*r,y-.3*r,z+.76*r], e:XYZ=[x+.68*r,y-.29*r,z-.71*r]
  // 碎石底面敞开，四个底角都要埋入坡面。跨过断崖的石块直接留空。
  const rim=[a,d,c,e]
  for(const p of rim){
    const floor=height(p[0],p[2])
    if(y-floor>r*.91)return
    p[1]=Math.min(p[1],floor-.19*r)
  }
  // 凹坡的两端都入土时，中间仍可能跨空。
  for(let i=0;i<4;i++){
    const p=rim[i],q=rim[(i+1)%4]
    for(const t of [.25,.5,.75]){
      const floor=height(p[0]+t*(q[0]-p[0]),p[2]+t*(q[2]-p[2]))
      if(floor<p[1]+t*(q[1]-p[1])+.08*r)return
    }
  }
  const l:XYZ=[x-.51*r,y+.35*r,z+.18*r], m:XYZ=[x+.27*r,y+.56*r,z-.23*r]
  const o:XYZ=[x+.35*r,y+.43*r,z+.32*r]
  b.face([a,l,d],0x494237)
  b.face([a,e,m,l],0x585249)
  b.face([d,l,o,c],0x3b3936)
  b.face([e,c,o,m],0x514d49)
  b.face([l,m,o],0x746635)
}

/** A few named shelter belts, separated by the salt meadows. The east
 * headland stays bare at its tip, keeping the lantern against the sky. */
const groves = [
  // x, z, extent along contour, depth, mature height, density
  [-36,54,21,6,8,24],[-10,39,12,6,6,19],[9,36,9,5,7,13],
  [36,32,9,5,5,12],[52,45,5,11,6,13],[68,50,10,4,8,12],
  [78,43,4,6,6,7],[-52,-31,7,5,7,13],[-76,-47,18,7,8,23],
  [-78,-121,22,5,11,34],[-46,-104,6,14,8,18],[-100,-89,6,23,8,20],
  [-9,-33,8,5,5,7],[14,-23,12,3,6,16],[46,-27,8,8,7,19],
  [-105,56,12,11,7,17],[-125,71,12,9,9,16],[-138,138,19,7,8,28],
  [-185,177,19,7,7,21],[-243,188,27,10,13,36],[-329,178,33,9,12,45],
  [-398,151,26,11,10,44],[-439,97,11,6,7,17],[-458,42,8,9,9,18],
  [-174,-132,10,6,7,15],[-374,-122,17,6,7,16],[-298,-186,14,8,10,25],
  // Three broken ranks behind the town. Leave a notch at the saddle
  // and a pasture in front, where small groups shelter the kitchen gardens.
  [-179,103,38,7,14,43],[-294,148,32,9,14,48],[-343,168,28,10,16,39],
  [-469,122,11,24,13,34],[-481,85,12,18,17,42],[-534,69,12,17,15,31],
  [-399,221,47,18,16,98],[-539,190,56,14,16,74],[-636,152,47,18,16,62],
  [-552,43,31,14,16,66],[-335,282,54,23,16,64],[-268,241,29,16,16,56],
  [-62,-49,14,6,9,20],[-86,-74,5,15,13,19],[-78,68,9,4,10,17],
  [-37,45,13,5,10,13],[1,38,11,4,10,14],[37,36,7,5,8,11],
  [47,-26,8,5,9,13],[17,-18,5,3,7,9],[60,44,7,4,10,10],
]

export function woodland(sectors:Sectors,height:Surface) {
  let stream=823471
  const random=()=>((stream=Math.imul(stream,1664525)+1013904223)>>>0)/4294967296
  const plots=new Map<number,XYZ[]>()
  const key=(x:number,z:number)=>x*512+z
  const canopy=new Canopy(height,room)

  function shrub(b:Batch,base:XYZ,h:number) {
    const size=room(base[0],base[2],h*1.01)/1.01
    if(size>.12)gorse(b,base,size,height)
  }
  function grass(b:Batch,base:XYZ,h:number) {
    const size=room(base[0],base[2],h*1.19)/1.19
    if(size>.09)reeds(b,base,size,height)
  }

  function understory(x:number,z:number,y:number,h:number) {
    const b=sectors.at(x,z)
    const r=Math.min(1.46,.095*h)
    const a=b.rng()*full
    for(let i=0;i<5;i++){
      const dist=r*(.36+i*.39)
      const u=x+dist*Math.cos(a+1.37*i),v=z+dist*Math.sin(a+1.37*i)
      if(workingEdge(u,v)<.85 || inTown(u,v,.81))continue
      const floor=height(u,v)
      if(floor<.54 || Math.abs(floor-y)>.89*dist)continue
      const base:XYZ=[u,floor-.08,v]
      if(i===0 || i===2)outcrop(b,base,r*(.49+.55*b.rng()),height)
      else if(i===1 && b.rng()>.34)shrub(b,base,r*(.71+.72*b.rng()))
      else grass(b,base,r*(.43+.34*b.rng()))
    }
  }

  function tree(x:number,z:number,h:number,garden=false,kind?:Habit) {
    if(inTown(x,z,Math.max(1.67,h*.28)) || workingEdge(x,z)<1.43+.17*h) return
    if(x<-71 && byStreetTree(x,z))return
    if(x>36 && z>10 && z<23) return
    const y=height(x,z)
    if(y<=.52 || y>(kind?154:133))return
    const coast=bankDistance(x,z)
    if(coast>-1.1)return
    const u=Math.floor(x/6), v=Math.floor(z/6)
    for (let i=u-1;i<=u+1;i++)for (let j=v-1;j<=v+1;j++) {
      const others=plots.get(key(i,j))
      if(others)for (const [px,ph,pz] of others) {
        if ((px-x)**2+(pz-z)**2 < (.125*(h+ph))**2) return
      }
    }
    const slope=Math.abs(height(x-.67,z)-height(x+.67,z))+Math.abs(height(x,z-.67)-height(x,z+.67))
    if (slope>(kind==='pine'?2.06:1.69)) return
    const record:XYZ=[x,h,z], others=plots.get(key(u,v))
    if (others)others.push(record)
    else plots.set(key(u,v),[record])
    const exposure=windward(x,z)
    const exposed=coast>-9 || slope>.95
    const habit:Habit=garden && random()<.74 ? 'birch'
      : exposed && random()<.65 ? 'pine'
      : y<34 && exposure+.38*random()<.05 && random()<.63 ? 'birch'
      : random()<.22 ? 'cedar' : 'fir'
    canopy.plant(x,y,z,h,kind??habit,random)
    if(x>-155 && z>-145 && z<108)understory(x,z,y,h)
  }


  for (const [x,z,w,d,h,count] of groves) {
    for (let i=0;i<count;i++) {
      const a=i*2.3999+random()*.63, r=Math.sqrt(random())
      const u=x+Math.cos(a)*w*r, v=z+Math.sin(a)*d*r
      tree(u,v,h*(.63+.59*random()))
    }
  }

  const [left,top,right,bottom]=site.islandBounds
  const count=Math.ceil((right-left)*(bottom-top)/34)
  for(let i=0;i<count;i++){
    const x=left+(right-left)*random(), z=top+(bottom-top)*random()
    if (x>-58 && z>9 && z<36 || x>22 && z>18 && z<73)continue
    if (x>-18 && z>-19 && z<8)continue
    const stand=windward(x,z)
    if(stand<-.16 || random()>stand+.22)continue
    const y=height(x,z)
    if(y<4 || y>130)continue
    const scale=(1-.56*grade(58,131,y))*(.68+.32*grade(4,16,y))
    const mature=(7.1+10.21*random())*scale
    tree(x,z,mature)
    if(stand>.36 && random()<.77) {
      const direction=full*random()
      tree(x+4.9*Math.cos(direction),z+4.9*Math.sin(direction),mature*.77)
    }
  }

  // Spiny shrubs and salt grass occupy pockets at the foot of bare
  // outcrops. Keep them away from the deck, ramps and swept machinery.
  for (let i=0;i<2150;i++) {
    const x=random()*205-110,z=random()*184-113
    if (workingEdge(x,z)<1.04 || inTown(x,z))continue
    if (x>52 && z>13 && z<22 || x < -32 && x>-60 && z>-9 && z<14)continue
    const y=height(x,z)
    if(y<.47 || y>42 || fracture(x*.37,z*.24)<.01)continue
    const b=sectors.at(x,z)
    const depth=.37+random()*.78
    if (random()<.63)shrub(b,[x,y-.11,z],depth)
    for (let j=0;j<3;j++){
      const a=random()*full
      const u=x+Math.cos(a)*depth, v=z+Math.sin(a)*depth
      const h=height(u,v)
      if(h>.47 && Math.abs(h-y)<.82 && workingEdge(u,v)>.49 && !inTown(u,v,.56))
        grass(b,[u,h-.06,v],.22+random()*.38)
    }
  }

  // Trees in the gaps behind terraces. Test the real parcel margins as well
  // as paths and garden beds, keeping the raised civic entrance unobstructed.
  for (const lot of site.buildings) {
    if(lot.x > -89 || lot.z < 35 || lot.kind==='townhall')continue
    const u=Math.cos(lot.yaw),v=Math.sin(lot.yaw)
    const direction=lot.front<0?-1:1
    for(let j=0;j<3;j++) {
      const side=(j===0?-.5:j===1?.5:random()-.5)*lot.width
      const back=-direction*(.5*lot.depth+2.54+random()*3.32)
      const x=lot.x+u*side-v*back, z=lot.z+v*side+u*back
      if(x>-255 && x<-224 && z>113 && z<145)continue
      tree(x,z,5.6+random()*5.73,true)
    }
  }

  // Sheltered folds in the pasture above the school, perimeter of the
  // market and upper end of the main street. Keep open sky above the saddle.
  for(const [x,z,w,d,h,n] of [
    [-168,107,33,17,9,42],[-122,122,31,15,14,68],[-115,148,25,17,13,54],
    [-190,157,33,11,12,34],[-253,211,38,14,15,48],[-374,163,34,12,13,41],
    [57,54,19,9,6,34],[44,42,9,7,5,18],[-126,84,8,14,7,24],
    [-79,99,15,14,12,47],[-65,94,16,7,14,42],[-45,109,19,17,11,35],
    [-97,84,11,18,8,23],[-138,93,18,13,10,33],[-191,104,42,17,8,55],
  ]) {
    for(let j=0;j<n;j++) {
      const a=j*2.395,r=Math.sqrt(random())
      const u=x+r*w*Math.cos(a),v=z+r*d*Math.sin(a)
      const size=h*(.54+random()*.67)
      // Wind on the summit leaves only stunted needles above the bare scarp.
      const scale=1-.68*grade(27,48,height(u,v))
      tree(u,v,size*scale,j%3!==1)
    }
  }

  // Clumps track folds in the land instead of filling the whole contour.
  // The long axis runs between the given points. Each nucleus has one
  // mature tree, a lower broken edge and occasional broadleaved recruits.
  const folds=[
    // North channel saddle and the two flanks above the dockyard.
    [-588,-294,-489,-290,24,10],[-562,-202,-445,-216,17,13],
    [-494,-145,-409,-127,25,15],[-381,-197,-339,-231,18,14],
    [-349,-146,-296,-138,15,13],[-421,-72,-349,-79,14,12],
    [-247,-208,-162,-238,16,14],[-154,-192,-71,-168,15,12],
    [-646,-323,-785,-282,21,11],[-892,-220,-792,-166,18,14],
    // The narrowing ravine between the pans and west pasture.
    [-667,-84,-595,-39,17,14],[-589,-132,-536,-72,14,14],
    [-509,-89,-491,-26,18,15],[-576,6,-490,54,16,11],
    [-789,-25,-713,-66,21,13],[-900,16,-802,87,20,13],
    // Split ranks sheltering the fields, with clearings facing the sea.
    [-866,69,-785,132,18,12],[-776,191,-687,207,18,11],
    [-732,269,-656,338,21,13],[-622,310,-563,245,24,13],
    [-529,320,-446,283,19,14],[-536,194,-465,151,24,15],
    // Broken southern escarpment and wind-scoured eastern spur.
    [-350,267,-271,272,22,12],[-215,293,-135,282,13,10],
    [-147,208,-84,182,15,12],[-72,195,5,223,23,12],
    [-20,157,57,138,14,11],[71,115,113,166,14,10],
    [86,-154,9,-122,17,10],[16,-83,-36,-110,16,11],
  ]
  for(const [x,z,endX,endZ,span,h] of folds) {
    const length=Math.hypot(endX-x,endZ-z)
    for(let k=0;k<length/10;k++) {
      const t=(k+random())*10/length
      const cx=x+(endX-x)*t+span*(random()-.5)
      const cz=z+(endZ-z)*t+span*(random()-.5)
      const size=h*(.74+.47*random())*(1-.44*grade(92,151,height(cx,cz)))
      const a=full*random(), radius=span*(.32+.49*random())
      for(let j=0;j<13;j++) {
        const f=Math.sqrt(j/13), r=f*radius, dir=a+2.4*j+.37*random()
        const u=cx+r*Math.cos(dir),v=cz+r*Math.sin(dir)
        const habit:Habit=height(u,v)>83 || j===0 ? 'pine' :
          j>7&&random()<.43?'birch' : random()<.23?'cedar':'fir'
        tree(u,v,size*(1.19-.52*f)*(.75+.53*random()),false,habit)
      }
    }
  }

  // Orchards and small hedgerows stop at gates. Offset seed points away
  // from the tilled plot and test both sides against the public paths.
  for(const [i,field] of site.fields.entries()) {
    if(i%3===1)continue
    const p=field.polygon
    const cx=p.reduce((v,a)=>v+a[0],0)/p.length,cz=p.reduce((v,a)=>v+a[1],0)/p.length
    const [x,z]=p[i%p.length], [u,v]=p[(i+1)%p.length]
    const len=Math.hypot(x-u,z-v)
    if(len<9)continue
    const side=Math.sign((x-cx)*(z-v)+(z-cz)*(u-x))
    for(let d=3;d<len-2;d+=2.9+random()*3) {
      const r=(2.37+1.42*random())*side
      tree(x+((u-x)*d+(z-v)*r)/len,z+((v-z)*d+(u-x)*r)/len,
        3.67+4.35*random(),true,i%4?'birch':'cedar')
    }
  }
  // Interrupted lengths of gorse mark the old plot boundaries. Keep the
  // gaps at corners wide enough for the footpath and a handcart to pass.
  for(const [i,{polygon:p}] of site.fields.entries()) {
    const cx=p.reduce((sum,q)=>sum+q[0],0)/p.length,cz=p.reduce((sum,q)=>sum+q[1],0)/p.length
    const [x,z]=p[i%p.length],[u,v]=p[(i+1)%p.length]
    const len=Math.hypot(x-u,z-v),side=Math.sign((x-cx)*(z-v)+(z-cz)*(u-x))
    for(let d=3.2;d<len-2;d+=1.28+random()*.67) {
      if(Math.sin(.31*d+2*i)+random()<.37)continue
      const r=side*(.85+random()*.51)
      const a=x+((u-x)*d+(z-v)*r)/len,c=z+((v-z)*d+(u-x)*r)/len
      if(inTown(a,c,.96) || workingEdge(a,c)<1.3)continue
      const y=height(a,c)
      if(y<1 || Math.abs(height(a+.65,c)-y)>.42 || Math.abs(height(a,c+.65)-y)>.42)continue
      const b=sectors.at(a,c)
      shrub(b,[a,y-.154,c],.88+.69*random())
      if(d%4>1.5)grass(b,[a+.31,height(a+.31,c+.31)-.044,c+.31],.54+.49*random())
    }
  }
  return canopy
}
