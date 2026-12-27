import type { Scene } from 'three'
import { fruitTrees, shadeTrees, skyline } from '../terrain/yards.ts'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { inTown } from '../district.ts'
import { terrainHeight } from '../terrain.ts'
import { gorse, pine, reeds } from '../terrain/botany.ts'
import { footpaths } from '../walk.ts'
import { crownSpace, onApproach } from './clearance.ts'

const bark = 0x584437
const leaf = [0x5d6b40,0x364c42,0x676536,0x3f533e,0x4e6447,0x6b793d]
const pear = [0x76783f,0x876432,0x776637,0x5d6c40,0x927340]

/** 盐街和桥头。每片以中心及两个半轴定位，在木桥检修通道和门阶外收口。 */
export function harborGardens(scene:Scene) {
  const b=new Batch(10631)
  const clumps=[
    // 旧盐街石阶之间的土坡，避开仓门和石廊。
    [-71.98,31.4,.87,.57],[-67.47,30.37,.83,.51],[-65.58,30.42,.53,.38],
    [-60.74,30.82,.48,.24],[-59.58,30.7,.73,.23],[-53.45,32.38,.37,.4],
    [-50.27,26.72,.54,.27],[-56.02,23.91,1.17,.6],[-54.22,23.64,.5,.34],
    [-60.4,34.16,.31,.55],
    // 南岸沿河有风，贴水一带只留低草。
    [-72.3,15.7,.81,.12],[-77,15.94,1.31,.25],[-79.41,16.08,.53,.36],
    [-77.18,23.21,.83,.44],[-73.51,22.91,.63,.41],[-74,23.62,.81,.43],
    // 泵房前庭和北侧桥基。
    [-71.16,-9.04,1.17,.51],[-75.59,-8.77,.97,.47],[-72.36,-7.24,.73,.55],
    [-62.71,-9.53,1.16,.33],[-63.21,-8.51,.49,.48],[-63.34,-13.82,.73,.36],
    [-65.32,-15.94,.66,.61],[-68.21,-16.63,1.21,.41],[-70.83,-16.97,.41,.28],
  ]
  for(const [i,[x,z,w,d]] of clumps.entries()) {
    const sheltered=z>19||z<0
    const n=8+Math.ceil(w*d*15), phase=6.28*b.rng()
    const petal=[0xd9aa59,0xc87d71,0xd4c799,0xe2c184][i%4]
    for(let j=0;j<n;j++) {
      const a=phase+2.4*j,r=Math.sqrt(j/n)
      const u=x+w*r*Math.cos(a),v=z+d*r*Math.sin(a),h=terrainHeight(u,v)
      const rise=Math.max(...[.24,-.24].flatMap(s=>[
        Math.abs(terrainHeight(u+s,v)-h),Math.abs(terrainHeight(u,v+s)-h)]))
      if(rise>.32||h<1.38)continue
      const shrub=sheltered&&!j&&rise<.23
      const size=shrub?.45+.19*b.rng():(.19+.27*b.rng())*(1-.31*r)
      if(onApproach(u,v,size+.075,true))continue
      if(shrub)shoreScrub(b,u,v,size)
      else shoreGrass(b,u,v,size,j%4===1&&rise<.19?petal:undefined)
    }
  }
  scene.add(b.mesh('Surveyed rock and harbour terraces · sea thrift'))
}

// 细梗用两条相交的色带，侧看也能从根部连到花托。与周围植被共用双面材质。
function stalk(b:Batch,root:XYZ,tip:XYZ,w:number,tone:number) {
  const [x,y,z]=root,[a,h,c]=tip,shadeRoot=shade(tone,.67)
  for(const [u,v] of [[w,0],[0,w]]){
    b.face([[x-u,y,z-v],[x+u,y,z+v],[a+u*.56,h,c+v*.56],[a-u*.56,h,c-v*.56]],
      [shadeRoot,shadeRoot,tone,tone])
  }
}

// 花序中央的一朵向上舒展，四周的侧花向外翻。每朵的花心也是花托的顶点。
function flowerHead(b:Batch,[x,y,z]:XYZ,r:number,phase:number,dye:number) {
  const top:XYZ=[x,y+r*.68,z], nectar=0xefc97c
  const ring:XYZ[]=Array.from({length:5},(_,i)=>{
    const a=phase+i*Math.PI*.4
    return [x+r*.62*Math.cos(a),y+r*(.32+.13*Math.sin(3*a)),z+r*.62*Math.sin(a)]
  })
  for(let i=0;i<5;i++){
    const a=phase+i*Math.PI*.4,u=Math.cos(a)*r,v=Math.sin(a)*r
    const node=ring[i],next=ring[(i+1)%5],tone=shade(dye,.95+.12*Math.cos(2*a))
    b.face([[x,y,z],node,next],[0x626338,shade(tone,.79),tone])
    b.face([node,next,top],[tone,tone,nectar])
    const p=(base:XYZ,d:number,h:number,s:number):XYZ=>
      [base[0]+d*u-s*v,base[1]+r*h,base[2]+d*v+s*u]
    const light=shade(tone,1.17)
    b.face([top,p(top,.38,.14,-.25),p(top,.62,.26,.03),p(top,.36,.14,.23)],
      [nectar,tone,light,tone])
    for(const side of [-1,1]){
      b.face([node,p(node,.36,.08,side*.31),p(node,.27,.46,side*.11)],[nectar,tone,light])
    }
  }
}

// 每株仍取八次叶长，野草另取一次底色。用叶长决定花梗的高低，避免改变下一株的位置。
function shoreGrass(b:Batch,x:number,z:number,size:number,dye?:number) {
  const tone=dye?0x607843:[0x897b4a,0x7d7841,0x947b45,0x646439,0x62613b][Math.floor(b.rng()*5)]
  const phase=7*x+13*z
  for(let i=0;i<8;i++){
    const a=phase+2.4*i,u=Math.cos(a)*size,v=Math.sin(a)*size,t=b.rng()
    const m=x+.14*u,n=z+.14*v,y=terrainHeight(m,n)
    const root:XYZ=[m,y-.022,n]
    const h=size*(.33+.35*t)*(dye?.73:1)
    // 叶片向上坡伸展时，叶脊和尖端分别贴着各自脚下的坡面抬高。
    const point=(d:number,lift:number,s:number):XYZ=>{
      const px=m+d*u-s*v+.14*size*d,pz=n+d*v+s*u+.08*size*d
      return [px,Math.max(y+h*lift,terrainHeight(px,pz)+.09*h),pz]
    }
    const left=point(.15,.74,-.045),right=point(.15,.74,.045)
    const fold=point(.35,1,-.033),tip=point(.54+.11*t,.54+.39*t,.037)
    const sun=shade(tone,1.16)
    b.face([root,left,right],[0x33402b,tone,shade(tone,.84)])
    b.face([left,fold,right],[tone,sun,tone])
    b.face([right,fold,tip],[tone,sun,shade(tone,1.28)])
    if(!dye||i%2)continue
    const head:XYZ=[m+.28*u+.08*size,y+size*(.66+.39*t),n+.28*v+.04*size]
    stalk(b,root,head,.011*size,0x818246)
    flowerHead(b,head,size*(.104+.034*t),a,dye)
  }
}

// 灌木的内外两层叶簇由同一个枝杈托起。坡面上的五根主枝分别取地高。
function shoreScrub(b:Batch,x:number,z:number,size:number) {
  const phase=b.rng()*6.28,green=b.rng()<.5?0x5d703b:0x71713c
  for(let i=0;i<5;i++){
    const a=phase+2.4*i,u=Math.cos(a)*size,v=Math.sin(a)*size
    const m=x+.16*u,n=z+.16*v,y=terrainHeight(m,n)
    const lift=.44+.22*b.rng(),reach=.32+.16*b.rng()
    const joint:XYZ=[m+.12*u,y+size*lift*.51,n+.12*v]
    stalk(b,[m,y-.03,n],joint,.027*size,bark)
    for(const outer of [false,true]){
      const node:XYZ=outer?[m+reach*u-.11*v,y+size*lift*.74,n+reach*v+.11*u]:
        [m+.04*u+.14*v,y+size*lift,n+.04*v-.14*u]
      stalk(b,joint,node,.017*size,0x695433)
      const start=b.cursor
      for(let j=0;j<9;j++){
        const angle=a+2.4*j,r=size*(.21+.116*Math.cos(j*1.34+a)**2)
        const s=Math.cos(angle)*r,t=Math.sin(angle)*r,h=r*(j*.14-.37)
        const leaf=(d:number,l:number,w:number):XYZ=>
          [node[0]+d*s-w*t,node[1]+d*h+l*r,node[2]+d*t+w*s]
        const tone=shade(green,.79+j*.048+.07*Math.sin(angle))
        b.face([node,leaf(.52,.18,-.36),leaf(1,0,0),leaf(.65,.12,.33)],
          [0x35452d,tone,shade(tone,1.16),tone])
      }
      b.softenCrown(start,node,.56)
    }
  }
}

// Long, sloping shoulders shelter a dark hollow beneath the limb. Break
// the outer edge into hanging sprays, with gaps between adjacent forks.
type Fit=(p:XYZ)=>XYZ
function spray(b: Batch, [x,y,z]: XYZ, yaw: number, r: number, tone: number, fit:Fit) {
  const start=b.cursor
  const u = r*Math.cos(yaw), v = r*Math.sin(yaw)
  const p = (a: number, h: number, s: number): XYZ => fit([x+a*u-s*v, y+h*r, z+a*v+s*u])
  const heel = p(-.62,.18,.05), base = p(-.08,-.29,0)
  const crest = p(-.16,.52+b.rng()*.27,.13)
  const spine = p(.57,.43,-.09), end = p(1.19,.08-b.rng()*.2,-.06)
  const dark = shade(tone,.63), tip = shade(tone,1.14)
  for (const side of [-1,1]) {
    const hip = p(-.29,.14,side*(.52+b.rng()*.28))
    const lip = p(.38,.28+b.rng()*.14,side*(.60+b.rng()*.23))
    const skirt = p(.29,-.24,side*.56)
    const notch = p(.80,.02,side*.33)
    b.face([heel,hip,crest],tone)
    b.face([hip,crest,spine,lip],[tone,tip,tip,tone])
    b.face([spine,lip,notch,end],tone)
    b.face([hip,lip,skirt],[tone,tone,dark])
    b.face([heel,hip,skirt,base],dark)
    b.face([base,skirt,notch,end],dark)
    b.face([lip,skirt,notch],shade(tone,.89))
    const toe = p(.58,-.22-.26*b.rng(),side*.72)
    const curl = p(.86,.01,side*(.61+.2*b.rng()))
    b.face([lip,skirt,toe, curl],[tone,dark,dark,tone])
    b.face([lip,curl,notch],shade(tone,.94))
    if (b.rng() < .64) {
      const split = p(1.06,-.21-.28*b.rng(),side*.19)
      b.face([spine,end,split],[tone,tone,dark])
      b.face([notch,spine,split],dark)
    }
    const pin = p(.44,.36,side*.46)
    const tongue = p(.27,-.17-.26*b.rng(),side*(.83+.13*b.rng()))
    const outer = p(.14,.19,side*.96)
    b.face([pin,hip,outer],[tip,tone,tone])
    b.face([outer,hip,skirt,tongue],[tone,tone,dark,dark])
    b.face([pin,outer,tongue,lip],[tip,tone,dark,tone])
    // A second, flatter fringe breaks the faceted outer contour, especially
    // where the crowns sit against the chalk of a sunlit gable.
    const fork=p(.86,.12,side*.26)
    const strip=p(1.11,-.01,side*(.37+.19*b.rng()))
    const bud=p(1.29,-.09-b.rng()*.27,side*.28)
    b.face([fork,lip,strip],[tip,tone,tip])
    b.face([fork,strip,bud,end],[tip,tone,dark,tone])
    // Short, tapering dabs interrupt the outer profile in side light.
    for(let i=0;i<5;i++){
      const f=.23+i*.202, lift=.24-.25*f+.11*Math.sin(yaw*3+i*11+side)
      const s=side*(.91-.47*f)
      const corner=p(f+.09,lift+.11,s)
      const outerTip=p(f+.23,lift-.12-.18*Math.cos(i*7+yaw),s+side*.22)
      b.face([p(f-.11,lift,s-side*.19),corner,outerTip,p(f+.05,lift-.086,s)],
        [tone,tip,i%2?dark:tone,tone])
    }
    b.face([strip,notch,bud],dark)
    if(side===1){
      const edge=p(.31,.571,.34)
      const twig=p(.71,.467,.34)
      b.face([crest,edge,lip],[tip,tip,tone])
      b.face([edge,twig,lip],[tip,shade(tip,1.08),tone])
      b.face([crest,edge,twig,spine],tip)
    }
  }
  b.softenCrown(start,p(.23,.07,0),.66)
}

// A low fork leans inland. The two old arms carry unequal platforms of
// foliage; a younger shoot has grown up through the gap between them.
function pollard(b: Batch, h: number, width: number, tone: number, fit:Fit, rise:(dx:number,dz:number)=>number) {
  b.contact(width*.83)
  const p = (x: number,y: number,z: number): XYZ => [x*width,y*h,z*width]
  const knee = p(-.094,.175,.036), fork = p(.073,.36,.016)
  const split = p(.009,.473,.009)
  b.tube([0,-.42,0],knee,.049*h,bark,.032*h,7)
  b.tube(knee,fork,.034*h,bark,.027*h,6)
  b.tube(fork,split,.029*h,bark,.021*h,5)
  for (let j=0; j<4; j++) {
    const a = 1.57*j+.4*b.rng()
    const toe=p(.25*Math.cos(a),-.025,.25*Math.sin(a))
    toe[1]+=Math.min(0,rise(toe[0],toe[2]))
    b.tube(p(-.023,.086,0),toe,h*.021,bark,h*.006,4)
  }
  const phase = b.rng()*6.28
  for (let j=0; j<6; j++) {
    const a = phase+2.41*j+.32*b.rng(), u = Math.cos(a), v = Math.sin(a)
    const reach = j===5 ? .13 : .55+.25*b.rng()-.045*j
    const lift = .526+j*.058+.078*b.rng()
    const elbow = p(.092+reach*.74*u-.09*v,lift-.13,.06+reach*.54*v+.13*u)
    const node = p(.17+reach*u,lift,reach*v)
    const crook = p(.029+reach*.37*u+.065*v,lift-.165-b.rng()*.064,.03+reach*.41*v)
    b.tube(j<3 ? fork : split,fit(crook),.018*h,bark,.014*h,5)
    b.tube(fit(crook),fit(elbow),.015*h,bark,.011*h,4)
    b.tube(fit(elbow),fit(node),.011*h,bark,.005*h,4)
    const r = width*(.436+b.rng()*.147)
    spray(b,node,a,r,shade(tone,.71+j*.077),fit)
    const spur = p(.12+reach*u-.26*v,lift+.084,reach*v+.25*u)
    b.tube(fit(elbow),fit(spur),.008*h,bark,.003*h,3)
    spray(b,spur,a+1.16,.79*r,shade(tone,.94+j*.055),fit)
    if (j%2===0) {
      const tuft = p(.2+reach*u+.22*v,lift-.056,reach*v-.22*u)
      b.tube(fit(elbow),fit(tuft),.009*h,bark,.003*h,3)
      spray(b,tuft,a-.76,.72*r,shade(tone,.81+j*.045),fit)
    } else {
      const snag = p(.25+reach*u-.16*v,lift-.14,reach*v-.04*u)
      b.tube(fit(crook),fit(snag),.008*h,bark,.003*h,3)
      b.tube(fit(snag),fit(p(.31+reach*u-.17*v,lift-.07,reach*v-.11*u)),.003*h,bark,0,3)
    }
  }
}

// Low leaves and a few salt-tolerant flower heads nest against the shady
// side of a trunk. Group colours on each plant instead of speckling a lawn.
function thrift(b:Batch,[x,y,z]:XYZ,size:number,dye:number) {
  for(let i=0;i<8;i++){
    const a=i*2.4, u=Math.cos(a)*size,v=Math.sin(a)*size
    const h=size*(.51+.37*b.rng())
    const heel:XYZ=[x+.26*u,Math.min(y-.17*size,terrainHeight(x+.26*u,z+.26*v)-.035),z+.26*v]
    const fold:XYZ=[x+.45*u,y+h*.75,z+.45*v]
    const lip:XYZ=[x+.75*u,y+h*.53,z+.75*v]
    b.face([heel,[fold[0]-.19*v,fold[1],fold[2]+.19*u],lip,fold],
      [0x26392e,0x66743e,0x728042,0x405733])
    if(i%2===1)continue
    const tip:XYZ=[x+.42*u,y+h+.17*size,z+.42*v]
    b.face([heel,[x+.28*u-.042*v,y,z+.28*v+.042*u],tip],0x596440)
    const [m,n,p]=tip, r=.117*size
    const top:XYZ=[m,n+r,p]
    const ring:XYZ[]=[[m-r,n,p],[m,n,p+r],[m+r,n,p],[m,n,p-r]]
    for(let j=0;j<4;j++) b.face([ring[j],ring[(j+1)%4],top],
      [dye,shade(dye,.87),shade(dye,1.18)])
  }
}

export function streetTrees(row: (x: number) => Batch) {
  // 狭窄的绿带保留矮株，把枝叶外缘也算入道路和门前通道的退距。
  function room(x:number,z:number,r:number) {
    return !inTown(x,z,r)&&!onApproach(x,z,r)
  }
  const paths=['c13','c20','c37','c38','c39','c40'].flatMap(id=>
    footpaths[id].slice(1).map(([u,,v],i)=>{
      const [x,,z]=footpaths[id][i],dx=u-x,dz=v-z
      return {x,z,dx,dz,len:dx*dx+dz*dz}
    }))
  function besideSteps(u:number,v:number,pad:number){
    return paths.some(({x,z,dx,dz,len})=>{
      const t=Math.min(1,Math.max(0,((u-x)*dx+(v-z)*dz)/len))
      return (u-x-t*dx)**2+(v-z-t*dz)**2<pad*pad
    })
  }
  // Pockets of sea thrift beside the high walk. Keep the steps and
  // timber deck clear, leaving quiet patches between sheltering rocks.
  for(const [x,z,length,depth] of [
    [10.4,20.3,2.1,1.12],[15.6,19,2.9,1.31],[19.8,18.2,1.9,.82],
    [23.5,19.7,2.7,1.14],[31.4,20.2,2.3,.92],[11.1,23.8,2.2,1.3],
    [6.2,20.8,.94,.71],[34.8,13.7,2.6,.65],[40.8,13.8,1.8,.84]
  ]){
    const b=row(x)
    for(let j=0;j<46;j++){
      const a=j*2.399,r=Math.sqrt((j+.42)/46)
      const u=x+r*length*Math.cos(a),v=z+r*depth*Math.sin(a)
      const h=terrainHeight(u,v)
      if(h<3||besideSteps(u,v,j<4?1.97:1.54)||inTown(u,v,.24)||Math.abs(h-terrainHeight(u+.18,v))>.19)continue
      const foot:XYZ=[u,h-.045,v]
      if(j<4)gorse(b,foot,.54+b.rng()*.36,terrainHeight)
      else if(j%4===0)thrift(b,foot,.24+b.rng()*.23,j%3?0xefcc88:0xd58268)
      else reeds(b,foot,.15+b.rng()*.38,terrainHeight)
    }
  }
  const plant = (x: number,z: number,h: number,w: number,paved=false) => {
    const b = row(x)
    const palette=x<-541 || (z>101 && Math.sin(x*.93+z*.32)>.79) ? pear : leaf
    const tone = palette[Math.floor(b.rng()*palette.length)]
    const yaw=b.rng()*1.48-.96,y=terrainHeight(x,z),c=Math.cos(yaw),s=Math.sin(yaw)
    const rise=(dx:number,dz:number)=>terrainHeight(x+c*dx+s*dz,z-s*dx+c*dz)-y
    const {fit}=crownSpace(x,z,yaw,w*2.6)
    b.at(x,y,z,yaw,()=>pollard(b,h,w,tone,fit,rise))
    if(paved)return
    // Roots, grasses and flowering thrift follow the slope individually.
    const phase=b.rng()*6.28, hue=b.rng()<.65?0xe4c989:0xc87f65
    for(let i=0;i<6;i++){
      const a=phase+.67*i, r=.59+b.rng()*.61
      const u=x+r*Math.sin(a),v=z+r*Math.cos(a)
      const flowers=i===0||i===3
      const size=flowers?.34+.27*b.rng():.31+.49*b.rng()
      if(!room(u,v,size*(flowers?.81:1.21)))continue
      const base:XYZ=[u,terrainHeight(u,v)-.036,v]
      if(flowers)thrift(b,base,size,hue)
      else reeds(b,base,size,terrainHeight)
    }
  }
  for (const [x,z,h] of site.trees) plant(x,z,h*1.47,Math.min(2.21,h*.66))
  for (const [x,z,h,paved] of shadeTrees) {
    plant(x,z,h,h*(paved?.35:.39),paved)
    const b = row(x)
    // A stone tree pit for the paved square; on the quay and in the
    // greens the roots are hidden by untrimmed grass and low shrubs.
    if (paved) {
      b.at(x,terrainHeight(x,z),z,.11,()=>{
        b.tube([0,-.15,0],[0,.09,0],.87,0x554437,.87,10)
        for (let j=0; j<10; j++) {
          const a = j*Math.PI/5
          b.box(.88*Math.sin(a),.037,.88*Math.cos(a),.54,.25,.16,0x93836c,0,a)
        }
      })
    }
    for (const [u,v,size] of [[.47,-.21,.62],[-.36,-.44,.44],[-.51,.15,.33]]) {
      const foot: XYZ = [x+u,paved?terrainHeight(x,z)+.072:terrainHeight(x+u,z+v)-.04,z+v]
      if (size>.5) gorse(b,foot,size,paved?undefined:terrainHeight)
      else reeds(b,foot,size,paved?undefined:terrainHeight)
    }
  }
  for (const [x,z,h] of skyline) {
    const b=row(x)
    const {room:radius}=crownSpace(x,z,0,.4*h)
    pine(b,[x,terrainHeight(x,z),z],h,true,terrainHeight,Math.min(1,radius/(h*.32)))
    for(let i=0;i<11;i++) {
      const a=i*2.4, r=.82+1.87*b.rng()
      const u=x+r*Math.cos(a),v=z+r*Math.sin(a)
      const size=i%3===0?.58:.73+b.rng()*.82
      if(!room(u,v,size*(i%3===0?1.21:1.03)))continue
      const base:XYZ=[u,terrainHeight(u,v)-.1,v]
      if(i%3===0)reeds(b,base,size,terrainHeight)
      else gorse(b,base,size,terrainHeight)
    }
  }

  // Plant the rear boundaries of residential plots in runs interrupted
  // by the cross-streets. Sample each bush on its own piece of hillside.
  for (const p of site.buildings) {
    if(p.x>-75 || p.z<35 || !['house','shop','inn','farm'].includes(p.kind))continue
    const b=row(p.x), u=Math.cos(p.yaw), v=Math.sin(p.yaw)
    const setback=(p.depth*.5+1.8+b.rng()*.86)*(p.front<0?1:-1)
    const reach=p.width*.89, seed=2*b.rng()-1
    for(let k=0;k<=reach;k++){
      const s=k-reach*.5+p.width*seed*.29
      const t=setback+.31*Math.sin(k*1.73)
      const x=p.x+s*u-t*v, z=p.z+s*v+t*u
      let size=.78+.52*b.rng()
      if(!room(x,z,1.03*size)){
        if(!room(x,z,.71))continue
        size=.67
      }
      const y=terrainHeight(x,z)
      if(y<2 || Math.abs(terrainHeight(x+.56,z)-y)>.73)continue
      gorse(b,[x,y-.136,z],size,terrainHeight)
      if(k%3===0)reeds(b,[x,y-.063,z],Math.min(size*.83,.68+b.rng()*.73),terrainHeight)
    }
  }
  for(const [x,z,h] of fruitTrees)plant(x,z,h,1.84)

  // Group shrubs along the two narrow greens at the fork in Fish Row.
  // In West Slope the same low clumps follow the lane outside the orchard
  // fences. The gaps protect the steps and the carts' turning circle.
  for(const [x,z,dx,dz] of [
    [-198,105,3,-5],[-186,99,2,3],[-191,107,-1,2.4],[-214,86,3,-1.1],
    [-282,95,-4,.8],[-288,101,-4,-1.2],[-218,118,2,-3],[-175,117,-3,1.2],
    [-174,128,-4,1.4],[-239,101,5,.8],
    [-657,160,14,2.6],[-661,167,6,.8],[-684,151,-1,4],[-672,146,3,.5],
  ]){
    const b=row(x), n=Math.ceil(Math.hypot(dx,dz)*1.33)
    for(let i=0;i<=n;i++){
      const u=x+i/n*dx+.32*b.rng(),v=z+i/n*dz+.41*b.rng()
      const size=.47+.56*b.rng()
      if(!room(u,v,size*1.03))continue
      const h=terrainHeight(u,v)
      if(Math.abs(terrainHeight(u+.4,v)-h)>.36||Math.abs(terrainHeight(u,v+.42)-h)>.36)continue
      gorse(b,[u,h-.094,v],size,terrainHeight)
      if(i%3===0&&room(u-.36,v-.44,.45))
        thrift(b,[u-.36,terrainHeight(u-.36,v-.44)-.03,v-.44],.54,0xddbc78)
    }
  }
}
