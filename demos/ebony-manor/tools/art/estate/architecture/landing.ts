/**
 * West salon. Only architecture: this mezzanine does not introduce a case cell.
 * Coordinates are Y-up in the shared estate, with local +Z towards the observer.
 * The bookcase runs almost to the east corner. The grandfather clock just to
 * its south leaves a clear sightline to the room via the return on the landing.
 */
import { Bench, brass, bronze, cos, ebony, gold, half, lit, pi, sin, tex, wood } from './workshop'
import type { Finish } from './workshop'
import {enamelPlate,letters} from './circulation-letters'
import {railCrown,stairRod,runner} from './circulation-hall'

const floorY = 3.88, ceiling = 4.635
const centreX = -13.999, east = centreX + 5.50, south = 3.1, north = -5.9
const doorZ = -2.6, doorW = 1.65, doorH = 2.82
const pair = [-1,1]
const mahogany = 0x552f28, cocoa = 0x371e20, maple = 0x95643c
const spruce = 0x274b45, enamel = 0x133535, plaster = 0x578483
const claret=0x781f32, crimson=0x832b37, buff=0xe6bd81
const darkWood = wood(0x975f57), lightWood = wood(0xd8a57b)

function tablet(b:Bench,x:number,y:number,z:number,w:number,h:number,inset:Finish,bright=false) {
  b.box(x,y,z,w,h,.032,inset)
  const mouldings:[number,number,number,Finish][]=[
    [.019,.038,.026,cocoa],[.044,.026,.044,lightWood],[.071,.011,.038,bright?brass:bronze]
  ]
  for(const [inward,thickness,depth,material] of mouldings) {
    for(const d of pair) {
      b.box(x+d*(w/2-inward),y,z+depth,thickness,h-2*inward+thickness,.022,material)
      b.box(x,y+d*(h/2-inward),z+depth,w-2*inward+thickness,thickness,.022,material)
    }
  }
}

/** Oval laurel cartouche with a compass flower, echoed on the west facade. */
function rosette(b:Bench,x:number,y:number,z:number,r:number) {
  b.group(x,y,z,0,()=>{
    b.cyl(0,0,0,r,.045,cocoa,r,32,half)
    b.disk(0,0,.024,r*.921,enamel,0,32)
    for(const k of [1,.835,.32])b.ring(0,0,.033,r*k,.014,gold,0,32)
    for(let i=0;i<8;i++){
      const a=i*pi/4
      b.orb(r*.539*sin(a),r*.539*cos(a),.042,r*.071,r*.24,.021,i%2?bronze:brass,8,0,0,-a)
    }
    b.orb(0,0,.049,.176*r,.176*r,.038,brass,9)
  })
}
function pilaster(b:Bench,x:number,h:number) {
  b.box(x,h*.5,.164,.210,h,.14,darkWood)
  for(let i=-2;i<=2;i++) b.box(x+i*.029,h*.5,.235,.011,h-.446,.016,i===0?bronze:cocoa)
  for(const dir of pair) {
    b.box(x+dir*.088,h*.5,.233,.023,h-.19,.04,lightWood)
    b.box(x+dir*.108,h*.5,.249,.008,h-.199,.021,gold)
  }
  const caps:[number,number,number,Finish][]=[
    [.078,.311,.156,cocoa],[.169,.269,.031,bronze],[.236,.24,.102,darkWood],
    [h-.252,.243,.076,mahogany],[h-.193,.288,.036,bronze],[h-.128,.307,.084,lightWood],
    [h-.051,.345,.063,cocoa],
  ]
  for(const [y,w,H,m]of caps)b.box(x,y,.151,w,H,.244,m)
}

function doubleLamp(b:Bench,x:number,y:number,z:number){
  b.group(x,y,z,0,()=>{
    b.orb(0,0,0,.099,.229,.042,bronze,14)
    b.orb(0,0,.043,.057,.174,.025,gold,12)
    for(const dir of pair) {
      const u=dir*.145
      b.cable([[0,.064,.051],[u*.68,-.072,.155],[u,-.112,.228],[u,.002,.264]],.017,gold,9)
      b.cable([[0,.002,.048],[u*.54,.032,.135],[u*.947,-.049,.169]],.009,bronze,6)
      b.turn(u,0,.264,[[-.019,.022],[.026,.029],[.042,.071],[.055,.077],[.074,.053]],brass,12)
      b.orb(u,.164,.264,.079,.12,.079,lit,14)
      b.cyl(u,.266,.264,.046,.021,bronze,.03,10)
      b.orb(u,.294,.264,.019,.029,.019,brass,8)
    }
    b.light('bulb',0,.14,.306,2.98,.165)
  })
}

/** Existing CC0 oil paintings in rebated frames. No floor footprint. */
function salonPainting(b:Bench,x:number,slot:number,span:number){
  const y=2.41,w=Math.min(1.71,span-.78),h=w*(slot===27?.757:.71)
  b.box(x,y,.106,w+.26,h+.268,.088,cocoa)
  b.panel(x,y,.165,w,h,tex(slot,0xfff4de))
  const layers:[number,number,number,Finish][]=[
    [.014,.025,.18,brass],[.042,.026,.173,ebony],
    [.067,.029,.188,bronze],[.091,.028,.192,lightWood],
    [.115,.019,.187,brass],[.134,.016,.161,mahogany],
  ]
  for(const [r,wf,z,color] of layers)for(const d of pair) {
    b.box(x+d*(w/2+r),y,z,wf,h+r*2+wf,.023,color)
    b.box(x,y+d*(h/2+r),z,w+r*2,wf,.023,color)
  }
  for(const s of pair)for(const d of pair) {
    b.orb(x+s*(w/2+.074),y+d*(h/2+.066),.218,.048,.048,.012,brass,9)
    b.box(x+s*(w/2+.014),y+d*(h/2+.014),.196,.051,.051,.018,bronze,0,0,pi*.25)
  }
  b.box(x,y-h/2-.114,.214,.278,.053,.021,gold)
  b.box(x,y-h/2-.114,.231,.198,.015,.009,bronze)
  b.cable([[x-.38,y+h/2+.12,.137],[x,y+h/2+.491,.077],[x+.38,y+h/2+.12,.137]],.008,bronze,6)
  b.orb(x,y+h/2+.491,.08,.032,.032,.025,gold,9)
}

/** Match the bolection profiles and the dado heights on the salon's north wall. */
function wainscot(b:Bench,left:number,right:number,upper:boolean) {
  const w=right-left, x=(left+right)*.5
  if(w<.1)return
  b.box(x,ceiling/2,-.088,w,ceiling,.176,plaster)
  const mouldings:[number,number,number,Finish][]=[
    [.057,.176,.114,ebony],[.165,.136,.132,darkWood],[.234,.141,.02,bronze],
    [.59,.08,.717,lightWood],[.938,.089,.069,mahogany],[.979,.125,.031,lightWood],
    [1.009,.163,.048,darkWood],[1.045,.171,.014,brass],[4.22,.096,.06,gold],
    [4.283,.137,.062,lightWood],[4.358,.215,.087,darkWood],[4.463,.335,.106,lightWood],
    [4.555,.351,.098,cocoa],[4.61,.351,.018,brass]
  ]
  for(const [h,d,thick,c] of mouldings)b.box(x,h,.5*d,w,thick,d,c)
  const n=Math.max(1,Math.round(w/.94))
  const span=w/n
  for(let i=0;i<n;i++){
    const px=left+(i+.5)*span
    tablet(b,px,.589,.099,span-.072,.604,darkWood)
    b.box(px,4.135,.052,span*.82,.024,.032,bronze)
  }
  if(!upper)return
  const bays=Math.round(w/3.3)
  for(let i=0;i<bays;i++){
    const px=left+(i+.5)*w/bays,span=w/bays-.368
    tablet(b,px,2.639,.019,span,2.911,spruce,true)
    const a=.5*span-.214
    const h=1.234
    for(const d of pair) {
      b.box(px+d*a,2.639,.055,.017,2*h,.017,bronze)
      b.box(px,2.639+d*h,.055,2*a,.017,.017,bronze)
      for(const q of pair) {
        b.ring(px+d*(a-.102),2.639+q*(h-.102),.061,.102,.009,gold,0,18)
        b.box(px+d*(a-.10),2.639+q*(h-.10),.066,.056,.056,.021,brass,0,0,pi*.25)
      }
    }
    if(i>0)pilaster(b,px-w/(2*bays),4.20)
    if(i===Math.floor(bays/2)) {
      rosette(b,px,2.722,.064,.414)
      for(const d of pair){
        b.box(px,2.722+d*.75,.078,.014,.696,.023,bronze)
        b.box(px,2.722+d*1.036,.094,.099,.099,.033,brass,0,0,pi/4)
        b.box(px+d*(a+.382)*.5,2.723,.069,a-.385,.018,.024,gold)
      }
    } else {
      salonPainting(b,px,i===0?30:27,span)
      if(bays===3)doubleLamp(b,px-Math.sign(px)*1.52,2.168,.123)
      else doubleLamp(b,px+span*.46,2.232,.122)
    }
  }
}

function doorLeaf(b:Bench,s:number){
  // 北扇分两折，活动段收平于墙边。转弯时手提箱不再扫过把手。
  const span=doorW*.5-.032,height=doorH-.08
  function section(width:number,lock:boolean){
    const x=-s*width/2
    b.box(x,height/2,0,width,height,.074,darkWood)
    for(const side of pair)b.group(x,0,.037*side,side===1?0:pi,()=>{
      for(const [y,h] of [[.459,.694],[1.382,.923],[2.286,.735]]){
        tablet(b,0,y,.011,width-.091,h,mahogany,true)
        b.box(0,y,.039,width-.269,h-.217,.026,lightWood)
      }
      b.box(0,.856,.052,width-.081,.024,.014,gold)
      if(!lock)return
      const u=-s*side*(width*.5-.083)
      b.box(u,1.078,.075,.083,.266,.026,bronze)
      // 贴墙一面改用嵌入拉手，折回后不顶住门柱。
      if(s<0){
        b.box(u,1.137,.09,.051,.108,.009,cocoa)
        b.box(u,1.173,.098,.059,.025,.022,brass)
      }else{
        b.cyl(u,1.137,.119,.027,.093,gold,.027,9,half)
        b.orb(u,1.137,.169,.051,.051,.04,brass,11)
      }
      b.orb(u,1.036,.093,.011,.018,.004,ebony,7)
    })
    for(const h of [.257,1.346,2.486])b.cyl(0,h,0,.022,.171,bronze,.022,10)
  }
  b.group(doorW*.5*s,.033,-.071,-s*half,()=>{
    if(s>0)section(span,true)
    else{
      const fold=.395
      section(fold,false)
      b.group(fold,0,0,half,()=>section(span-fold,true))
    }
  })
}
function doors(b:Bench) {
  b.box(0,(doorH+ceiling)*.5,-.088,doorW,ceiling-doorH,.176,plaster)
  for(const s of pair){
    doorLeaf(b,s)
    b.box(s*(doorW/2+.026),.5*doorH,-.08,.063,doorH,.411,darkWood)
  }
  for(const side of pair)b.group(0,0,side===1?0:-.174,side===1?0:pi,()=>{
    for(const sign of pair){
      // 贴门一侧采用浅包边，保留折页侧向净空。
      if(side<0){
        const x=sign*(doorW/2+.158)
        b.box(x,doorH/2,.053,.203,doorH,.104,darkWood)
        for(const d of pair)b.box(x+.074*d,doorH/2,.109,.017,doorH,.018,bronze)
      }else pilaster(b,sign*(doorW/2+.158),doorH+.081)
    }
    const trim:[number,number,number,Finish][]=[
      [.047,.138,.657,darkWood],[.128,.036,.69,brass],[.268,.22,.581,mahogany],
      [.389,.044,.642,gold],[.446,.079,.752,lightWood],[.526,.064,.822,darkWood],
      [.571,.023,.859,brass]
    ]
    for(const [at,h,extra,col] of trim)b.box(0,doorH+at,.124,doorW+extra,h,.292,col)
    for(let i=-6;i<=6;i++) b.box(i*.149,doorH+.274,.281,.064,.063,.031,bronze,0,0,pi/4)
    for(const s of pair){
      b.box(.563*s,doorH+.786,.104,1.237,.101,.265,mahogany,0,0,-s*.351)
      b.box(.563*s,doorH+.859,.124,1.32,.046,.276,lightWood,0,0,-s*.351)
      b.box(.563*s,doorH+.899,.132,1.34,.019,.287,gold,0,0,-s*.351)
    }
    rosette(b,0,doorH+.612,.277,.254)
    for(const h of [4.222,4.288,4.369,4.478,4.556])b.box(0,h,.064,doorW,.093,.192,mahogany)
  })
  b.box(0,.012,-.088,doorW,.026,.345,bronze)
}
function salonWalls(b:Bench) {
  b.group(east,floorY,doorZ,-half,()=>{
    b.begin('salon','wall',1)
    const offset=-doorW*.5
    wainscot(b,north-doorZ,offset,false)
    wainscot(b,-offset,south-doorZ,true)
    doors(b)
  })
  b.group(centreX,floorY,south,pi,()=>{
    b.begin('salon','wall',2)
    wainscot(b,-5.5,5.5,true)
    for(const s of pair)pilaster(b,5.324*s,4.2)
  })
}


function finial(b:Bench,x:number,y:number,z:number){
  b.box(x,y+.49,z,.172,.982,.174,darkWood)
  for(const h of [.082,.204,.804,.944]){
    b.box(x,y+h,z,.204,.072,.202,h>.89?mahogany:lightWood)
    b.box(x,y+h+.041,z,.209,.016,.213,bronze)
  }
  for(const d of pair)b.box(x+.064*d,y+.503,z+.087,.009,.535,.014,gold)
  railCrown(b,x,y+.991,z,.797)
}

function spindle(b:Bench,x:number,y:number,z:number,index:number){
  const burnished=index%3===1
  const radius=burnished?.027:.039
  b.turn(x,y,z,[[.075,.043],[.124,.042],[.152,.029],[.206,.051],[.251,radius],
    [.42,.022],[.53,.038],[.684,.036],[.743,.047],[.826,.025],[.893,.042],[.912,.038]],
    burnished?gold:mahogany,8)
  for(const h of [.252,.763])b.cyl(x,y+h,z,.044,.027,bronze,.043,8)
}
function balustrade(b:Bench,length:number,bays:number,spindles:number) {
  const width=length/bays
  for(const [y,h,d,col] of [[.052,.097,.153,mahogany],[.112,.025,.159,bronze],
    [.9,.048,.126,bronze],[.949,.058,.161,cocoa],[.993,.034,.148,maple],
    [1.016,.015,.059,gold]] as const)b.box(length/2,y,0,length,h,d,col)
  for(let i=0;i<=bays;i++) {
    finial(b,i*width,0,0)
    if(i===bays)continue
    for(let j=1;j<spindles;j++)spindle(b,i*width+j*width/spindles,0,0,j)
    const a=(i+.5)*width
    b.box(a,-.114,.012,width-.182,.094,.197,darkWood)
    for(const q of pair){
      b.box(a+q*width*.198,-.12,.116,.243,.01,.021,gold)
      b.box(a+q*.125,-.118,.121,.048,.048,.028,bronze,0,0,pi/4)
    }
    b.box(a,-.118,.121,.075,.075,.022,brass,0,0,pi/4)
  }
}

const stairWest=.681, stairEast=2.265, upperStart=2.889
const back=-5.856, front=-4.062, galleryZ=(back+front)*.5
function stair(b:Bench) {
  const rise=(floorY-upperStart)/6, run=(stairEast-stairWest)/6
  const length=stairEast-stairWest, depth=front-back
  const handZ=front-.049
  for(let i=0;i<6;i++){
    const x=stairEast-(i+.5)*run, y=upperStart+(i+1)*rise
    b.box(x,y-rise*.5-.019,galleryZ,run+.011,rise+.03,depth,darkWood)
    b.bevel(x+.011,y-.028,galleryZ,run+.035,.05,depth+.038,.011,lightWood)
    b.box(x+.004,y-.006,galleryZ,run+.025,.022,1.28,claret)
    b.box(x+run*.5+.008,y-rise*.5-.024,galleryZ,.022,rise,1.279,crimson)
    for(const d of pair) {
      b.box(x+.012,y+.007,galleryZ+d*.529,run+.03,.008,.031,brass)
      b.box(x+.012,y+.008,galleryZ+d*.599,run+.03,.008,.014,buff)
      b.box(x+run*.5+.021,y-rise*.5-.012,galleryZ+d*.532,.014,rise,.032,gold)
    }
    b.group(x+run*.5+.023,y-rise+.011,galleryZ,half,()=>{
      stairRod(b,0,0,0,.681)
      runner(b,0,.074,0,1.006,rise-.014,0,true,2*i)
    })
    runner(b,x+.012,y+.009,galleryZ,1.006,run,half,false,2*i+1)
    if(i<5) {
      spindle(b,x,y-.091,handZ,i)
      b.box(x,y+.013,handZ,.09,.061,.092,bronze)
    }
  }
  const dy=floorY-upperStart, r=Math.atan2(dy,length)
  const span=Math.hypot(length,dy)
  const mx=(stairEast+stairWest)*.5,my=(floorY+upperStart)*.5
  b.box(mx,my-.101,galleryZ,span+.072,.126,depth-.093,mahogany,0,0,-r)
  b.box(mx,my-.031,handZ,span+.087,.225,.172,cocoa,0,0,-r)
  for(const y of [-.09,.06])b.box(mx,my+y,handZ+.091,span+.087,.022,.032,gold,0,0,-r)
  b.bar([stairEast,upperStart+.961,-4.04],[stairWest,floorY+.957,handZ],.057,mahogany,.057,12)
  b.bar([stairEast,upperStart+1.011,-4.04],[stairWest,floorY+1.007,handZ],.017,gold,.017,8)
}

// 每开间用浅弧木裙连接两根栏柱。拱下仍然留出三米以上的净高。
function apron(b:Bench,width:number){
  const point=(i:number)=>{
    const t=i/16*2-1
    return [t*(width*.5-.068),-.102-.173*t*t*t*t]
  }
  for(let i=0;i<16;i++){
    const [x,y]=point(i),[u,v]=point(i+1)
    b.face([x,y,.083],[u,v,.083],[u,0,.083],[x,0,.083],enamel)
    b.face([x,y,-.07],[u,v,-.07],[u,v,.083],[x,y,.083],mahogany)
    b.face([u,v,-.07],[x,y,-.07],[x,0,-.07],[u,0,-.07],cocoa)
    b.face([x,y,.101],[u,v,.101],[u,v+.037,.101],[x,y+.037,.101],lightWood)
    b.face([x,y,.083],[u,v,.083],[u,v,.101],[x,y,.101],bronze)
    b.face([x,y+.037,.101],[u,v+.037,.101],[u,v+.052,.101],[x,y+.052,.101],gold)
  }
  for(const s of pair){
    const x=s*(width*.5-.192)
    b.box(x,-.056,.089,.067,.067,.017,bronze,0,0,pi/4)
    b.box(x,-.056,.102,.035,.035,.015,brass,0,0,pi/4)
  }
}

function bridge(b:Bench) {
  const x0=-6.478, x1=stairWest+.016
  const span=x1-x0, center=(x1+x0)/2, depth=front-back
  // Shallow truss above the north lintel avoids a column in the hall.
  b.box(center,floorY-.107,galleryZ,span,.197,depth,darkWood)
  b.tile(center,floorY-.005,galleryZ,span,depth,tex(8,0xcbb098,span/2.6,depth/2.6))
  b.box(center,floorY+.002,galleryZ,span,.011,1.261,claret)
  for(const side of pair){
    for(const [y,w,c] of [[.61,.022,gold],[.562,.014,buff],[.465,.021,bronze]] as const)
      b.tile(center,floorY+.01,galleryZ+side*y,span,w,c)
    for(let i=1;i<26;i++){
      const x=x0+.276*i
      b.tile(x,floorY+.012,galleryZ+.508*side,.049,.049,buff,pi/4)
    }
  }
  runner(b,center,floorY+.011,galleryZ,.897,span,half,false,12,36)
  for(const [y,w,shade] of [[-.206,.071,mahogany],[-.174,.02,gold],[-.057,.04,lightWood],[-.024,.024,brass]] as const)
    b.box(center,floorY+y,front,span,w,.183,shade)
  for(let i=0;i<=4;i++){
    const x=x0+i*span/4
    if(i<4){
      b.group(x+span/8,floorY-.227,front,0,()=>apron(b,span/4))
      b.box(x+span/8,floorY-.214,galleryZ,span/4-.175,.039,depth-.216,wood(0xcc9775))
      for(const s of pair)b.box(x+span/8+s*.716,floorY-.24,galleryZ,.036,.027,depth-.221,bronze)
    }
    b.box(x,floorY-.254,galleryZ,.145,.128,depth,mahogany)
    b.box(x,floorY-.351,front-.067,.17,.237,.327,darkWood)
    b.box(x,floorY-.453,front-.066,.199,.031,.349,bronze)
    b.box(x,floorY-.486,front-.066,.165,.039,.319,cocoa)
    b.box(x,floorY-.348,front+.104,.087,.087,.021,gold,0,0,pi/4)
  }
  b.group(x0+.023,floorY,front-.049,0,()=>balustrade(b,span-.038,4,8))
}

function returnPassage(b:Bench) {
  // 门额与背板盖住两侧高度差，洞口下沿齐桥面，两侧光线可贯通。
  b.group(-6.50,floorY,-4.905,half,()=>{
    b.box(0,3.186,0,2.202,.908,.212,mahogany)
    for(const d of pair)b.group(0,2.947,d*.109,d>0?0:pi,()=>{
      b.box(0,0,.012,1.648,.247,.023,enamel)
      letters(b,d>0?'WEST GALLERY':'GRAND HALL',0,.026,.118,1.48)
      for(const s of pair)b.box(0,s*.125,.018,1.689,.016,.034,bronze)
    })
    b.box(-1.075,1.354,0,.083,2.769,.178,darkWood)
    b.box(1.063,1.354,0,.088,2.769,.178,darkWood)
    for(const s of pair){
      b.box(.982*s,1.356,0,.159,2.754,.218,darkWood)
      for(const h of [.083,2.587])b.box(.982*s,h,0,.192,.132,.257,mahogany)
      b.box(.982*s,1.361,.117,.034,2.441,.021,bronze)
      b.box(.982*s,1.361,-.117,.034,2.441,.021,bronze)
      b.box(0,2.703,.115*s,2.131,.104,.139,lightWood)
      b.box(0,2.784,.119*s,2.184,.041,.149,brass)
    }
  })
  const corner=-6.472, terminus=-1.417, w=corner-east, d=terminus-back
  const mx=(east+corner)/2,mz=(back+terminus)/2
  b.box(mx,floorY-.091,mz,w,.171,d,darkWood)
  b.tile(mx,floorY-.003,mz,w,d,tex(8,0xcdb29b,.876,1.63))
  b.tile(mx,floorY+.005,mz,1.546,d-.299,claret)
  runner(b,mx,floorY+.008,mz,1.162,d-.528,0,false,0,16)
  for(const s of pair){
    for(const [p,width,c]of [[.739,.021,buff],[.598,.012,gold]] as const){
      b.tile(mx+p*s,floorY+.006,mz,width,d-.41,c)
      b.tile(mx,floorY+.007,mz+s*(d/2-1.233+p),p*2,width,c)
    }
  }
  b.group(east+.037,floorY,terminus-.046,0,()=>balustrade(b,w-.118,1,8))
  // 回廊面向会客室的一面使用同款嵌板与八瓣花。
  b.group(-6.612,floorY,-2.618,-half,()=>{
    b.box(0,.982,-.031,2.398,1.968,.058,spruce)
    tablet(b,0,.984,.022,1.954,1.698,enamel,true)
    rosette(b,0,1.135,.082,.34)
    for(const s of pair){
      b.box(s*1.074,.982,.062,.139,1.94,.139,darkWood)
      b.box(s*1.074,.982,.136,.026,1.797,.017,bronze)
      b.box(.615*s,1.135,.07,.541,.018,.017,bronze)
    }
    b.box(0,1.953,.039,2.404,.058,.266,mahogany)
    b.box(0,1.991,.04,2.409,.028,.264,gold)
    // The door is taller than the original hall cornice. Cap the viewport
    // immediately across it so the back of the eaves never shows through.
    b.box(0,2.774,-.032,2.398,1.563,.058,plaster)
    tablet(b,0,2.752,.018,2.211,1.322,spruce)
    for(let j=-2;j<=2;j++){
      b.box(j*.351,2.774,.066,.2,.2,.029,bronze,0,0,pi/4)
      b.box(j*.351,2.774,.087,.147,.147,.02,enamel,0,0,pi/4)
      b.box(j*.351,2.774,.104,.061,.061,.02,brass,0,0,pi/4)
    }
    b.box(0,3.513,.016,2.415,.084,.166,darkWood)
    b.box(0,3.568,.016,2.431,.029,.181,gold)
    b.box(0,3.63,-.025,2.446,.097,.181,mahogany)
    b.box(0,.068,.047,2.385,.119,.202,darkWood)
  })
  // 楼梯上方望向转角的端景。
  b.group(east,floorY,galleryZ,half,()=>{
    tablet(b,0,1.274,.197,1.467,2.31,spruce,true)
    rosette(b,0,1.552,.244,.364)
    // 面向西侧墙时，折返通往会客室的方向在左手边。
    enamelPlate(b,'WINTER SALON',.921,.279,1.047,enamel,.217)
    b.box(0,.674,.254,.516,.022,.023,gold)
    for(const d of pair)b.box(-.207,.674+.045*d,.258,.142,.028,.024,brass,0,0,d*.694)
    for(const s of pair) b.box(.557*s,1.3,.253,.011,1.791,.013,bronze)
    b.box(0,.071,.245,1.751,.135,.105,darkWood)
  })
  b.group(mx,floorY,back-.027,0,()=>{
    b.box(0,1.255,-.069,w,2.583,.152,plaster)
    for(const s of pair)pilaster(b,s*.826,2.569)
    tablet(b,0,1.284,.067,1.371,2.271,spruce,true)
    doubleLamp(b,0,1.443,.147)
    b.box(0,2.58,.017,w,.12,.221,darkWood)
    b.box(0,2.659,.038,w,.042,.239,brass)
    b.box(0,3.109,-.067,w,.962,.151,plaster)
    tablet(b,0,3.116,.014,w-.18,.679,spruce)
    b.box(0,3.516,.029,w,.094,.193,darkWood)
    b.box(0,3.568,.019,w,.029,.155,gold)
    b.box(0,3.629,.012,w,.098,.183,mahogany)
  })
}

/** The cutaway camera never sees this ceiling. Eye-level visitors get a full entablature. */
function ceilingAndPendant(b:Bench) {
  b.begin('salon','high',-1)
  const ivory=0xd9c4a1, shadow=0x452825
  b.group(centreX,floorY+ceiling,(south+north)/2,0,()=>{
    b.box(0,.066,0,11.1,.154,9.06,ivory)
    for(const i of [-1,0,1])for(const j of [-1,0,1]){
      const x=i*3.59,z=j*2.92
      b.box(x,-.017,z,3.47,.025,2.79,0xdfcca8)
      for(const side of pair){
        b.box(x+side*1.713,-.064,z,.112,.094,2.80,darkWood)
        b.box(x+side*1.625,-.048,z,.046,.051,2.68,brass)
        b.box(x,-.064,z+side*1.398,3.52,.094,.115,darkWood)
        b.box(x,-.048,z+side*1.323,3.287,.051,.042,brass)
        for(const turn of pair){
          b.ring(x+side*1.49,-.042,z+turn*1.183,.136,.012,bronze,half,20)
          b.orb(x+side*1.49,-.045,z+turn*1.183,.038,.031,.038,brass,9)
        }
      }
      if(i || j){
        b.cyl(x,-.045,z,.177,.026,shadow,.172,20)
        b.ring(x,-.058,z,.167,.018,brass,half,20)
        b.orb(x,-.064,z,.1,.056,.1,gold,12)
      }
    }
    for(const d of pair){
      b.box(d*1.796,-.111,0,.187,.197,9.,mahogany)
      b.box(0,-.111,d*1.46,11.,.197,.184,mahogany)
      b.box(d*1.796,-.212,0,.07,.018,9.,bronze)
      b.box(0,-.212,d*1.46,11.,.018,.07,bronze)
    }
    b.turn(0,0,0,[[-.989,.04],[-.965,.091],[-.942,.087],[-.892,.168],[-.862,.17],[-.85,.23],[-.777,.23],[-.746,.124],[-.711,.08],[-.65,.112],[-.585,.078],[-.47,.042],[-.234,.037],[-.206,.123],[-.181,.14],[-.13,.154],[-.099,.289],[-.054,.37],[-.014,.391]],bronze,28)
    b.orb(0,-1.,0,.073,.103,.073,brass,14)
    for(const r of [.091,.207,.245,.396,.477,.65]) b.ring(0,-.082,0,r,.02,gold,half,48)
    for(let i=0;i<10;i++){
      const a=i*pi/5
      b.group(0,0,0,a,()=>{
        b.orb(0,-.09,.52,.048,.031,.137,bronze,10)
        b.cable([[0,-.801,.127],[0,-.87,.258],[0,-.905,.41],[0,-.847,.542],[0,-.747,.616],[0,-.677,.616]],.023,brass,9)
        b.cable([[0,-.377,.044],[0,-.537,.209],[0,-.705,.288],[0,-.791,.418],[0,-.802,.532]],.012,gold,7)
        b.orb(0,-.705,.29,.033,.05,.033,bronze,10)
        b.turn(0,-.665,.617,[[-.041,.03],[-.012,.087],[.01,.091],[.032,.047],[.112,.043]],gold,16)
        b.orb(0,-.491,.617,.063,.119,.063,lit,14)
        for(let j=1;j<8;j++){
          const q=j/8.
          b.orb(.617*q*sin(pi/5),-.74-.172*sin(pi*q),.617*(1+q*(cos(pi/5)-1)),.019,.023,.019,ivory,7)
        }
        b.orb(0,-.983,.411,.026,.084,.026,0xbddddd,7)
      })
    }
  })
  b.box(-7.39,floorY+3.69,-3.618,2.18,.115,4.82,0xab8462)
  b.group(-7.487,floorY,-1.321,pi,()=>{
    b.box(0,1.837,-.077,2.122,3.694,.166,plaster)
    tablet(b,0,1.879,.029,1.789,2.754,spruce,true)
    salonPainting(b,0,29,2.137)
    doubleLamp(b,0,1.428,.084)
    for(const s of pair)pilaster(b,.944*s,3.627)
    b.box(0,3.578,.087,2.125,.135,.175,darkWood)
  })
}
export function landing(b:Bench){
  ceilingAndPendant(b)
  salonWalls(b)
  b.begin('salon','high',3)
  stair(b)
  bridge(b)
  returnPassage(b)
}

