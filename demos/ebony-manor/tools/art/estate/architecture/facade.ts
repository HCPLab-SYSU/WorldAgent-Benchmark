/**
 * Exterior stage for the continuous manor. The piano nobile is bound to the room
 * footprints; the attic, lantern and uninhabited upper floor lift off together.
 * Coordinates used only for scenery. Entrances remain open across shell changes.
 */
import {Bench, brass, bronze, cos, ebony, frost, gold, half, ink, iron, lantern, pi, sin, snow, stain, tex, TWO} from './workshop'
import type {Finish,Vec} from './workshop'
import {room, rooms} from '../commons/places'
import {holes, type Opening} from './plan'
import {arch,brick,chiselled,copper,crest,drainpipe,entrance,gallery,lightwell,masonry,patina,peaked,recess,sash,slate,stone,trim,wallLight} from './facade-detail'
import {chimney,dormer,lanternTower,mansard,turret} from './facade-roof'

const pair=[-1,1]
const shell=.32
const base=room('vestibule').h
// 3.88 m to the piano nobile plus its 4.65 m salon and an eaves beam.
const main=7.16,pavilion=8.346,westPavilion=8.924
const N=pi,S=0,E=half,W=-half
type Floor='ground'|'attic'
type Bay = {
  x:number; z:number; width:number; yaw:number
  height:number; upper?:number[]; drains?:number[]
  utility?:boolean; centre?:boolean; westSalon?:'library'|'west'|'garden'
  ground?:boolean
}
/**
 * Entrance axes align with the real room edges. Windows are in metre offsets
 * from the middle of each elevation, viewed from outdoors.
 */
const mainFront=room('vestibule').z+room('vestibule').d/2
const mainBack=room('hall').z-room('hall').d/2
const left=room('study').x-room('study').w/2
const right=room('rear').x+room('rear').w/2
const eastCourt=room('east').x-room('east').w/2
const westCourt=room('glass').x+room('glass').w/2
const end=room('writer').z+room('writer').d/2
const terminus=room('merchant').x+room('merchant').w/2
const engine=room('generator')
// 从内墙的世界轴线换算成各立面的局部横轴。北墙和东墙从室外看时横轴反向。
function openings(bay:Bay):Opening[]{
  const side=bay.yaw===N?0:bay.yaw===E?1:bay.yaw===S?2:3
  const alongZ=side%2===1, direction=side<2?-1:1
  const openings:Opening[]=[]
  for(const r of rooms){
    const wall=alongZ?r.x+(side===1?1:-1)*r.w/2:r.z+(side===2?1:-1)*r.d/2
    if(!r.h||Math.abs(wall-(alongZ?bay.x:bay.z))>.001)continue
    for(const hole of holes[r.id]?.[side]||[]){
      const x=direction*((alongZ?r.z-bay.z:r.x-bay.x)+hole.x)
      if(Math.abs(x)+hole.size/2<=bay.width/2+.001)openings.push({...hole,x})
    }
  }
  return openings.sort((a,b)=>a.x-b.x)
}
const bays:Bay[]=[
  {x:-13,z:mainBack,width:13,yaw:N,height:westPavilion,upper:[-5.56],westSalon:'library',drains:[2.754]},
  {x:0,z:mainBack,width:13,yaw:N,height:pavilion,centre:true,drains:[-5.94,5.94]},
  {x:14.5,z:mainBack,width:16,yaw:N,height:main,upper:[-5.04,-2.4,.4,3.2,6],drains:[-1]},
  {x:left,z:2,width:16,yaw:W,height:westPavilion,upper:[-6.085,-3.365,-.645,2.614,5.13],westSalon:'west',drains:[1.076]},
  {x:-13,z:mainFront,width:13,yaw:S,height:westPavilion,upper:[-3.556,-.807,1.879,4.557],ground:false,westSalon:'garden'},
  {x:-8,z:mainFront,width:3,yaw:S,height:base},
  {x:0,z:mainFront,width:13,yaw:S,height:pavilion,upper:[-4.56,4.56],centre:true,drains:[-5.94,5.94]},
  {x:right,z:11,width:34,yaw:E,height:main,drains:[-16.22,9.91],
   upper:[-14.75,-11.85,-8.95,-6.05,-3.15,-.25,2.65,5.55,8.45,11.35,14.028]},
  {x:eastCourt,z:23,width:26,yaw:W,height:main,drains:[-9.54,1.5],
   upper:[-11,-8.139,-5.5,-2.75,0,2.99,5.96,9]},
  {x:18,z:end,width:23,yaw:S,height:main,upper:[-8.44,-5.65,-2.835,0,2.835,5.65,8.44],drains:[-4.243,7.045]},
  {x:terminus,z:32,width:8,yaw:E,height:main,upper:[-1.08,1.8]},
  {x:26,z:28,width:7,yaw:N,height:main,upper:[-1.51,1.51]},
  {x:left,z:engine.z,width:engine.d,yaw:W,height:base,utility:true},
  {x:westCourt,z:engine.z,width:engine.d,yaw:E,height:base,utility:true,drains:[-3.134]},
  {x:engine.x,z:25,width:engine.w,yaw:S,height:base,utility:true},
]
function footing(b:Bench,start:number,end:number,h:number,upper:boolean,utility=false) {
  const x=(start+end)/2,w=end-start
  if(w<.011)return
  const wall=utility?masonry(w,h):brick(w,h)
  b.box(x,h/2,shell/2,w,h,shell,wall)
  if(upper){
    b.box(x,h-.27,.358,w,.261,.206,stone)
    b.box(x,h-.434,.377,w,.058,.205,trim)
    b.box(x,h-.067,.392,w,.132,.314,chiselled)
    const count=Math.floor(w/.43)
    for(let i=0;i<count;i++)b.box(start+(i+.5)*w/count,h-.264,.45,.135,.223,.188,trim)
  }else{
    b.box(x,-.145,.164,w,1.547,.436,masonry(w,1.5))
    b.box(x,.543,.357,w,.11,.235,chiselled)
    b.box(x,.62,.388,w,.051,.244,snow)
    b.box(x,.148,.338,w,.075,.221,stone)
    b.box(x,h-.31,.373,w,.105,.189,chiselled)
    b.box(x,h-.193,.383,w,.142,.294,stone)
    b.box(x,h-.061,.395,w,.108,.339,trim)
    b.box(x,h+.017,.48,w,.051,.251,snow)
  }
}
function pier(b:Bench,x:number,h:number,upper:boolean) {
  if(upper) {
    b.box(x,h*.5,.342,.324,h,.234,stone)
    b.box(x,h*.5,.466,.127,h-.41,.077,trim)
    b.box(x,.144,.405,.42,.288,.313,chiselled)
    b.box(x,h-.525,.386,.469,.135,.321,trim)
    return
  }
  const n=11
  for(let j=0;j<n;j++)b.box(x,(j+.5)*h/n,.282,j%2?.361:.577,h/n-.012,.404,j%3?stone:trim)
}
/** The salon's north book wall is blind. Three shallow carved stone bays
 * mark the rhythm of its cabinetry on the snowy exterior, without false light. */
function libraryFront(b:Bench){
  for(const x of [-2.56,.999,4.549]){
    const radius=.927
    b.box(x,1.79,.355,1.908,2.326,.085,chiselled)
    b.box(x,1.79,.414,1.712,2.196,.058,stone)
    for(const i of pair){
      b.box(x+.930*i,1.78,.435,.195,2.314,.194,trim)
      b.box(x+.931*i,1.78,.541,.072,1.951,.059,chiselled)
      for(const y of [.641,2.894]) b.box(x+.933*i,y,.492,.275,.119,.232,chiselled)
    }
    b.box(x,.497,.465,2.377,.183,.315,stone)
    b.box(x,.607,.479,2.41,.066,.301,snow)
    b.box(x,2.959,.437,2.216,.117,.235,trim)
    b.disk(x,2.918,.385,radius,stone,0,28)
    arch(b,x,2.918,.511,radius-.061,.184,.174,11)
    crest(b,x,2.535,.462,.511,'plaque')
    b.box(x,1.434,.487,.556,.556,.046,chiselled,0,0,pi/4)
    b.box(x,1.434,.51,.39,.39,.042,trim,0,0,pi/4)
  }
}
function salonWindow(b:Bench,x:number) {
  b.group(x,.816,shell,0,()=>{
    const width=2.238,h=3.089
    b.box(0,h/2,.062,width+.185,h+.17,.145,recess)
    b.panel(0,h/2,.148,width,h,frost)
    for(const s of pair){
      b.box(s*1.199,h/2,.15,.144,h+.24,.234,stone)
      b.box(s*1.211,h/2,.261,.063,h+.235,.049,trim)
    }
    for(const u of [-1.121,-.374,.374,1.121]) {
      b.box(u,h/2,.174,.066,h,.108,ebony)
      b.box(u,h/2,.233,.016,h,.021,bronze)
    }
    for(const y of [0,.652,1.302,1.954,2.639,3.089])b.box(0,y,.183,width,.053,.089,ebony)
    for(let j=-1;j<=1;j++){
      const ring:Vec[]=[]
      for(let i=0;i<=24;i++)ring.push([j*.749+.318*cos(i*TWO/24),2.875+.177*sin(i*TWO/24),.215])
      b.cable(ring,.016,bronze,24)
    }
    for(const y of [-.117,h+.107]){
      b.box(0,y,.153,2.711,.18,.3,stone)
      b.box(0,y+.117,.178,2.714,.064,.4,snow)
    }
  })
}
function elevation(b:Bench,bay:Bay,level:Floor){
  const upper=level==='attic'
  if(!upper&&bay.ground===false)return
  const h=upper?bay.height-base:base
  if(h<=.01)return
  const w=bay.width
  b.group(bay.x,upper?base:0,bay.z,bay.yaw,()=>{
    const axes=upper?[]:openings(bay)
    let start=-w/2
    for(const port of axes){
      if(port.kind!=='door')continue
      const left=port.x-port.size/2
      footing(b,start,left,h,false)
      b.box(port.x,(port.top+h)/2,.146,port.size,h-port.top,.293,stone)
      entrance(b,port.x,0,.259,port.size,port.top,!!bay.centre)
      start=port.x+port.size/2
    }
    footing(b,start,w/2,h,upper,bay.utility)
    for(const {kind,x,size,top} of axes){
      if(kind==='door')continue
      const tall=top>base
      if(tall){
        // 大厅北面彩窗跨过楼层线，石质窗套向前出挑越过腰线。
        const spring=top-.18-size/2
        b.box(x,(.612+spring)/2,.468,size+.255,spring-.612,.315,stone)
        b.cyl(x,spring,.468,size/2+.129,.315,stone,size/2+.129,32,half)
      }
      sash(b,x,.716,tall?.623:shell,size,top-.716-(bay.utility?.28:.18),
        bay.utility?'utility':'arch',kind==='stained'?stain:frost)
    }
    const windows=upper?bay.upper||[]:[]
    if(upper&&bay.westSalon==='library')libraryFront(b)
    for(const x of windows) {
      if(bay.westSalon==='west'&&x<1.12)salonWindow(b,x)
      else if(bay.westSalon==='library')sash(b,x,.862,shell,.86,2.955,'arch')
      else if(bay.westSalon)sash(b,x,.76,shell,1.677,3.208,'arch')
      else if(bay.centre)sash(b,x,.674,shell,1.752,2.985,'arch')
      else sash(b,x,.406,shell,1.251,1.822,w>11?'shutters':'jamb')
    }
    for(const sign of pair) {
      pier(b,sign*(w/2-.13),h,upper)
      if(bay.centre&&upper&&bay.yaw===S)pier(b,sign*2.997,h,upper)
    }
    // 一根外排水管从屋檐直通勒脚，跨楼层位置依照两层窗套留空。
    if(!upper&&bay.drains){
      b.box(0,bay.height-.104,.662,w,.138,.207,copper)
      b.box(0,bay.height-.052,.772,w,.052,.062,patina)
      for(const offset of bay.drains)drainpipe(b,offset,0,.601,bay.height)
    }
    if(!upper&&bay.utility&&bay.yaw===E){
      // 机房朝花园的实墙保留素砖盲拱，以浅砌石与玻璃暖房的拱脚呼应。
      for(const x of [-1.443,1.443]){
        b.box(x,1.506,.341,1.99,1.617,.053,brick(1.99,1.617))
        arch(b,x,2.31,.503,.99,.147,.193,13)
        for(const s of pair)b.box(x+s*1.063,1.486,.394,.15,1.648,.187,stone)
        b.box(x,2.28,.438,2.414,.109,.209,trim)
        b.box(x,2.347,.461,2.442,.043,.252,snow)
        b.box(x,1.474,.392,.443,.443,.094,stone,0,0,pi/4)
        b.box(x,1.474,.452,.265,.265,.063,copper,0,0,pi/4)
      }
    }
    if(bay.centre&&upper) {
      for(const i of [-1,0,1])sash(b,i*1.51,.187,shell,1.031,3.353,'arch')
      gallery(b,4.629,0,1.938,18)
      b.box(0,3.824,.375,5.682,.118,.296,stone)
      b.box(0,3.964,.394,5.925,.14,.346,trim)
      for(const i of pair) {
        const low=bay.yaw===N?1.89:0
        b.box(2.47*i,1.945+low/2,.44,.253,3.83-low,.242,stone)
        b.box(2.47*i,1.945+low/2,.582,.119,3.61-low,.089,trim)
      }
    }
  })
}
function quoin(b:Bench,x:number,z:number,upper:boolean,top:number){
  const h=upper?top-base:base
  if(h<=0)return
  b.group(x,upper?base:0,z,0,()=>{
    b.box(0,h/2,0,.814,h,.814,stone)
    const n=Math.max(2,Math.floor(h/.432))
    for(let i=0;i<n;i++)b.box(0,h*(i+.5)/n,0,i%2?.837:.886,h/n-.024,i%2?.886:.837,i%3?stone:trim)
    for(const y of [.22,h-.22])b.box(0,y,0,1.001,.16,1.001,chiselled)
    b.box(0,h-.066,0,1.053,.162,1.053,trim)
    if(!upper)b.box(0,.038,0,.946,.692,.946,masonry(.9,.7))
  })
}
function conservatory(b:Bench,upper:boolean){
  const {x,z,w,d}=room('glass')
  const r=3.866,rise=2.075
  const angle=Math.acos(1-rise/r)
  const span=r*sin(angle)
  b.group(x,0,z,0,()=>{
    if(!upper){
      for(const sign of pair)b.group(sign*w/2,0,0,sign*half,()=>{
        b.box(0,.046,.144,d,1.37,.42,masonry(d,1.37))
        b.box(0,.709,.232,d,.124,.57,trim)
        b.box(0,.791,.231,d,.042,.574,snow)
        // 玻璃贴合室内两扇窗。端墙留实垛承托拱脚，封住与南北墙相接的竖缝。
        let from=-d/2
        const mullion=(a:number,c:number)=>{
          const mid=(a+c)/2
          b.box(mid,2.177,.182,c-a,2.896,.389,masonry(c-a,2.9))
          b.box(mid,2.166,.391,c-a-.145,2.658,.047,patina)
          b.box(mid,2.166,.423,c-a-.256,2.517,.042,copper)
          b.box(mid,2.845,.459,.229,.229,.048,gold,0,0,pi/4)
        }
        for(const win of holes.glass![sign>0?1:3]!){
          mullion(from,win.x-win.size/2)
          from=win.x+win.size/2
          b.group(win.x,.824,.301,0,()=>lightwell(b,win.size,win.top-.824,4,4,frost,copper))
          b.box(win.x,3.497,.313,win.size,.26,.186,copper)
          for(const s of pair){
            const u=win.x+s*win.size/2
            b.cyl(u,2.133,.465,.06,2.955,copper,.06,8)
            b.cyl(u,3.547,.465,.106,.215,patina,.159,8)
            b.ring(win.x+s*win.size/4,2.755,.438,.512,.034,patina,0,12,pi)
          }
        }
        mullion(from,d/2)
        b.box(0,3.692,.243,d,.184,.671,copper)
      })
      return
    }
    const pos=(x:number,t:number,f=0):Vec=>[x,3.788+(r+f)*cos(t)-r+rise,(r+f)*sin(t)]
    for(const s of pair){
      const lip=d/2-span
      b.box(0,3.746,s*(span+lip/2),w+1.13,.157,lip+.269,patina)
      b.box(0,3.846,s*(span+.031),w+1.14,.074,.194,snow)
    }
    for(let i=0;i<16;i++){
      const from=(i/8-1)*angle,to=from+angle/8
      b.face(pos(-5.517,from),pos(-5.517,to),pos(5.517,to),pos(5.517,from),i===0||i===15?snow:0x617b85)
      b.bar(pos(-5.5,from,.018),pos(5.5,from,.018),.038,patina,.038,6)
      for(const sign of pair) {
        const k=sign*5.49
        b.face([k,3.753,pos(k,from)[2]],[k,3.753,pos(k,to)[2]],pos(k,to),pos(k,from),frost)
      }
    }
    for(let i=0;i<=10;i++){
      const posX=(i-5)*1.097
      const pts=Array.from({length:11},(_,k)=>pos(posX,(k/5-1)*angle,.039))
      b.cable(pts,.067,copper,16)
      b.cable(pts.map(([a,t,c])=>[a,t+.058,c]),.052,snow,16)
    }
    for(const sign of pair) {
      for(let i=-4;i<=4;i++){
        const z0=i*.692
        const high=3.789+Math.sqrt(r*r-z0*z0)-r+rise
        b.box(5.52*sign,(high+3.731)/2,z0,.065,high-3.731,.052,copper)
      }
      b.box(5.492*sign,3.8,0,.18,.136,d,patina)
      crestSide(b,sign*5.562,4.79,0,sign*half,.571)
    }
  })
}
function crestSide(b:Bench,x:number,y:number,z:number,yaw:number,r:number){
  b.group(x,y,z,yaw,()=>crest(b,0,0,0,r))
}
function gable(b:Bench,x:number,y:number,z:number,yaw:number,w:number,h:number){
  b.group(x,y,z,yaw,()=>{
    const a=w*.5
    b.face([-a,0,0],[a,0,0],[.006,h,0],[-.006,h,0],brick(w,h))
    for(const k of pair){
      b.face([a*k,0,0],[a*k,0,-1.592],[.002*k,h,-1.591],[.002*k,h,0],stone)
    }
    b.box(0,.018,.022,w+.385,.187,.315,trim)
    b.box(0,.165,.051,w+.39,.109,.348,stone)
    peaked(b,0,0,.058,w+.571,h+.301,.21,.315,trim)
    peaked(b,0,.22,-.697,w+.772,h+.458,.181,2.063,slate)
    peaked(b,0,.376,-.69,w+.923,h+.562,.176,2.116,snow)
    peaked(b,0,.025,.234,w-.047,h-.049,.072,.117,chiselled)
    // 石檐内圈铜条在转角收口，斜边下设成对的短托石。
    peaked(b,0,.062,.245,w+.536,h+.266,.05,.047,copper)
    for(const side of pair) {
      for(let i=1;i<8;i++){
        const f=i/8
        b.box(side*a*(1-f),h*f-.061,.149,.098,.151,.149,stone,0,0,-side*Math.atan2(h,a))
      }
    }
    crest(b,0,h*.383,.211,h*.237)
    for(const k of pair) {
      b.box(w*.246*k,h*.232,.092,h*.102,h*.102,.146,stone,0,0,pi*.25)
      b.box(w*.246*k,h*.232,.171,h*.069,h*.069,.036,copper,0,0,pi*.25)
      b.cyl(w*.246*k,h*.232,.194,.047,.033,brass,.032,8,half)
      b.cyl(k*(a+.137),.201,.103,.082,.553,bronze,.02,7)
      b.orb(k*(a+.137),.494,.103,.068,.092,.068,gold,7)
    }
    b.cyl(0,h+.695,0,.089,.86,bronze,.018,8)
    b.orb(0,h+1.015,0,.127,.151,.127,brass)
  })
}
function roofs(b:Bench){
  const westRoof=mansard(b,-13,2,13,16,westPavilion,2.503,1.685)
  b.box(-6.492,8.633,2,.215,.681,16.4,brick(4,1))
  const eastRoof=mansard(b,14.5,11,16,34,main,2.604,1.985)
  const southRoof=mansard(b,18,32,23,8,main+.032,2.418,1.259)
  const mainRoof=mansard(b,0,2,13,16,pavilion,2.721,1.963)
  const engineRoof=mansard(b,engine.x,engine.z,engine.w,engine.d,base,1.631,.991)
  chimney(b,engineRoof,-16.29,19.24,4,4.809,half,3)
  chimney(b,engineRoof,-11.123,22.19,4,3.534,0,1)
  for(const [x,z,h,yaw] of [[-16.1,-2.6,5.99,0],[-15.45,6.35,5.33,half],[-9.42,.744,5.568,0],[10.175,-2.147,6.419,half],[18.6,1.082,5.494,0],[11.326,14.5,5.739,half],[18.177,24.44,6.168,0],[19.009,32.322,4.224,0],[26.044,31.227,4.413,half]]) {
    chimney(b,x<-6.5?westRoof:z>28?southRoof:eastRoof,x,z,x<-6.5?westPavilion-.032:7.128,h,yaw)
  }
  for(const [x,z] of [[-4.638,5.652],[4.638,5.652],[-4.638,-1.79],[4.638,-1.79]])chimney(b,mainRoof,x,z,pavilion,5.627,half,3)
  gable(b,0,pavilion-.279,10.672,S,5.612,2.94)
  gable(b,0,pavilion-.279,-6.672,N,5.612,2.94)
  for(const [x,z,yaw] of [[-13,10.679,S],[14.5,-6.677,N],[18,36.675,S],[5.831,21.877,W],[23.183,11.053,E]])gable(b,x,(x<-6.5?westPavilion:main)-.21,z,yaw,4.427,2.544)
  for(const x of [-4.528,4.528]){
    dormer(b,x,pavilion,-6.399,N,true)
    dormer(b,x,pavilion,10.399,S,true)
  }
  for(const x of [-15.78,-12.751,-9.75,9.898,19.072])dormer(b,x,x<-6.5?westPavilion:main,-6.378,N)
  dormer(b,-8.56,westPavilion,10.399,S)
  for(const z of [-2.1,1.924,6.119])dormer(b,left-.377,westPavilion,z,W)
  for(const x of [11.539,14.622,21.195,24.812])dormer(b,x,main,36.417,S)
  for(const z of [14.563,18.021,25.761,29.195,32.083])dormer(b,6.111,main,z,W)
  for(const z of [-2.718,.671,4.082,7.661,14.66,18.303,21.877,25.172])dormer(b,22.884,main,z,E)
  turret(b,left,mainFront,4.369,6.366,1.52)
  for(const [x,z] of [[right,mainBack],[eastCourt,end],[terminus,end]])turret(b,x,z,4.369,5.07,1.52)
  b.group(0,1.68,0,0,()=>lanternTower(b,0,1.66))
}

export function facade(b:Bench){
  for(const top of [false,true]) {
    b.begin('estates',top?'roof':'shell')
    for(const bay of bays)elevation(b,bay,top?'attic':'ground')
    for(const [x,z,y]of [[left,mainBack,westPavilion],[left,mainFront,westPavilion],[left,17,base],[left,25,base],[westCourt,17,base],[westCourt,25,base],[right,mainBack,main],[terminus,28,main],[terminus,end,main],[eastCourt,end,main]])quoin(b,x,z,top,y)
    conservatory(b,top)
  }
  roofs(b)
}

