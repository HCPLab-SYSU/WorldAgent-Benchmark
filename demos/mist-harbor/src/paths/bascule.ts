import { Group, type Scene } from 'three'
import { bridge } from '../walk.ts'
import { Batch, shade } from '../paint.ts'
import type { XYZ } from '../atlas.ts'

/** The old Customs crossing. Local +Z always points from the trunnion
 * toward mid-channel. Nothing bears on the bottom of the fairway. */
const reach = Math.abs(bridge.south[2] - bridge.north[2]) * .5
const girder = 0x394043, lead = 0x585955, pitch = 0x28292a
const oxide = 0x733f34, oldPrimer = 0x8b5140, salt = 0xb49b76
const axleY = -.318, capY = 6.548, linkage = reach * .71
const spread = bridge.width / 2 + .276

function axle(b:Batch,x:number,y:number,z:number,r:number,depth:number,metal:number) {
  b.tube([x-depth/2,y,z],[x+depth/2,y,z],r,metal,r,12)
}

/** Faceted plate with a dark edge. The polygon in elevation is extruded
 * crosswise. Each web remains readable when seen from the vessel. */
function plate(b:Batch,x:number,path:[number,number][],thickness:number,color:number) {
  const edge = (dx:number):XYZ[] => path.map(([z,y])=>[x+dx,y,z])
  const front=edge(thickness*.5), back=edge(-thickness*.5)
  b.face(front,color)
  b.face(back,color)
  for(let j=0;j<path.length;j++){
    const k=(j+1)%path.length
    b.face([front[j],front[k],back[k],back[j]],shade(color,.78))
  }
}

function masonry(b:Batch,south:boolean) {
  // A dark, tidal footing and two courses each side of the clearly visible
  // high-water mark. Both upper aprons leave space for the approach stair.
  const depth = south ? 2.47 : 1.72
  const base = -bridge.south[1]
  b.box(0,base+.945,-.962,5.094,5.587,1.784,0x4a4540)
  const spans = [-5.64,base-.11,base+.24,base+.69,-2.871,-2.251,-1.57,-.961,-.39]
  for(let j=1;j<spans.length;j++){
    const y=spans[j-1], h=spans[j]-y
    const pigment=j<=2?0x323333:j===3?0x494840:0x685e51
    let x=-2.557
    while(x<2.55){
      let w=.664+b.rng()*.98
      if(x+w>2.127)w=2.557-x
      b.box(x+w/2,y+h/2,-.137-b.rng()*.029,w-.009,h-.009,.31,shade(pigment,.9+.18*b.rng()))
      x+=w
    }
  }
  // 南岸横梯贴着桥台上行。压顶石临水边不动，靠岸边退到梯段外。
  const capDepth=south ? .55 : .70
  b.box(0,-.347,-.024-capDepth/2,5.279,.348,capDepth,0x857865)
  const width=south ? 2.92 : 2.918
  b.box(0,-.216,-depth*.5,width,.382,depth,0x71675c)
  b.box(0,-.036,-depth*.5,width,.072,depth,0x847765)
  // Tidal timber rub strips bolted to the stone jambs.
  for (const side of [-1,1]) {
    const x=side*spread
    // 南岸东侧横向上桥，柱脚和承压板不能跨到梯段上方。
    const heel=south && side<0 ? .684 : 1.1825
    b.box(x,-.272,-(heel+.0175)/2,1.025,.506,heel-.0175,0x63574b)
    b.box(x,-.049,-(heel-.0265)/2,1.105,.137,heel-.0905,0x393534)
    const block=side*2.234
    b.box(block,base+1.275,.116,.17,3.986,.173,0x40362f)
    for (const dy of [.52,2.83]) b.box(block,base+dy,.139,.23,.072,.181,lead)
    b.box(block,base+3.104,.116,.178,.285,.179,0x917c62)
  }
}

function portal(b:Batch,south:boolean) {
  masonry(b,south)
  const top = capY
  for (const sign of [-1,1]) {
    const x=sign*spread
    // Built-up plate column. Taper of the web is much more legible in
    // silhouette than bolts and uniform painted lines.
    const heel=south && sign<0 ? -.541 : -.921
    plate(b,x,[[heel,0],[.09,0],[.197,top],[-.313,top]],.27,girder)
    b.beam([x+.018*sign,.08,heel+.025],[x+.018*sign,top,-.311],.136,lead)
    b.beam([x-.014*sign,.08,.102],[x-.014*sign,top,.201],.125,0x494b49)
    for(const h of [.348,2.087,4.34,5.928]){
      const z=heel+(-.313-heel)*h/top
      b.box(x,h,(z+.121)*.5,.379,.096,.201-z,0x464544)
    }
    plate(b,x,[[heel-.085,0],[.152,0],[.115,.4],[heel+.109,1.377]],.406,0x51413a)
    const run=sign*1.046
    b.beam([x,top-2.216,-.12],[run,top-.556,-.122],.162,girder)
    plate(b,x,[[.073,4.85],[.873,5.99],[.102,6.066]],.146,lead)
    b.box(x,top-.583,0,.52,.32,.95,0x303236)
    axle(b,x,top,0,.337,.549,pitch)
    axle(b,x,axleY,0,.332,.745,0x443632)
    axle(b,x+.397*sign,axleY,0,.197,.067,lead)
    if(sign>0){
      // One ladder and an inspection cage on the inland face.
      const wall=x+.22*sign
      for(const z of [-.562,-.141]) b.tube([wall,.047,z],[wall,6.219,z],.024,lead,.022,5)
      for(let j=0;j<18;j++) b.tube([wall,.187+j*.328,-.557],[wall,.187+j*.328,-.144],.017,lead,.017,5)
      for (const h of [3.03,4.05,5.027,6.099]){
        b.beam([wall,h,-.643],[wall+.467*sign,h,-.615],.039,girder)
        b.beam([wall+.467*sign,h,-.615],[wall+.467*sign,h,-.062],.04,girder)
        b.beam([wall+.467*sign,h,-.062],[wall,h,-.046],.039,girder)
      }
    }
  }
  b.box(0,top-.544,-.093,spread*2,.415,.31,girder)
  b.box(0,top-.722,-.093,spread*2+.122,.073,.375,lead)
  b.box(0,top-.426,.074,1.624,.371,.06,0x292728)
  b.box(0,top-.407,.109,1.448,.028,.022,0xb09b74)
  // A single hooded work light, deliberately weaker than the channel signal.
  b.box(0,top-.841,-.079,.398,.117,.271,0x42372f)
  b.box(0,top-.942,-.079,.286,.103,.152,0xdea561,0,0,0,.57)
}

function roadway(b:Batch,south:boolean) {
  const w=bridge.width*.5
  const n=Math.round(reach/.247)
  const far=reach-.012
  b.box(0,.18,far*.5,2*w,.237,far,0x4f4238)
  for(let j=0;j<n;j++){
    const z=(j+.5)*far/n, d=far/n
    const c=shade(0x786452,.88+b.rng()*.221)
    b.box(0,.276,z,2*w,.084,d-.009,c)
    if(b.rng()<.42){
      const x=b.rng()*1.69-.845
      b.face([[x-.442,.32,z],[x+.272,.32,z+.03],[x+.399,.32,z+.047],[x-.33,.32,z+.024]],shade(c,.797))
    }
  }
  for(const side of [-1,1]){
    const x=side*(w-.132)
    // Deep over the heel pin, narrowing towards the locking tooth.
    plate(b,x,[[.017,.236],[far,.236],[far,-.149],[.017,-.84]],.126,girder)
    b.beam([x,-.809,.047],[x,-.127,far-.079],.146,0x4b4541)
    b.box(x,.192,far*.5,.263,.113,far,0x53423b)
    for(let i=0;i<=7;i++){
      const z=.285+(far-.591)*i/7
      const h=.81-.633*z/far
      b.box(x+side*.075,(.166-h)*.5,z,.073,h+.19,.065,i%5===0?oxide:lead)
      const at=side*(w-.049)
      b.tube([at,.155,z],[at,1.39,z],.033,girder,.031,6)
      if(i===2||i===6)b.tube([at,1.194,z],[at,1.317,z],.034,salt,.034,6)
      if(side<0)b.box(0,-.018,z,2*w,.189,.096,pitch)
    }
    b.box(side*(w-.087),.382,far*.5,.177,.147,far-.11,0x493d35)
    for(const h of [.783,1.377]){
      const u=side*(w-.049)
      b.tube([u,h,.16],[u,h,far-.141],h>1?.035:.016,h>1?lead:girder,undefined,6)
    }
    b.box(side*(w-.257),.298,far*.5,.091,.043,far-.118,0x564940)
    plate(b,x,[[linkage-.722,.114],[linkage+.653,.114],[linkage+.244,-.423],[linkage-.21,-.451]],.276,oxide)
    axle(b,side*(w+.031),0,linkage,.135,.795,pitch)
    axle(b,side*spread,0,linkage,.165,.154,lead)
  }
  b.box(0,.299,far-.078,2*w,.042,.151,0x4c443d)
  // Overlap the two lips with a short sliding keeper below the surface.
  if (south) b.box(0,.258,far+.014,2*w-.244,.04,.116,lead)
}

function balance(b:Batch) {
  for(const side of [-1,1]){
    const x=side*spread
    const arm=x+.323*side
    plate(b,arm,[[-3.45,.374],[.037,.493],[linkage+.16,.123],
      [linkage+.165,-.115],[.037,-.293],[-3.45,-.329]],.196,oxide)
    b.beam([arm,.376,-3.514],[arm,.504,.049],.098,oldPrimer)
    b.beam([arm,.509,.049],[arm,.141,linkage+.195],.088,oldPrimer)
    b.beam([arm,-.306,.018],[arm,-.104,linkage+.142],.067,0x523c37)
    axle(b,arm,0,0,.283,.346,girder)
    axle(b,arm+.18*side,0,0,.16,.048,0x726456)
    axle(b,x+.176*side,0,linkage,.113,.605,lead)
    axle(b,x,0,linkage,.174,.159,0x4f4036)
    b.box(arm,.186,-2.97,.219,.773,.196,0x564337)
    for(const k of [.82,1.37,3.55,5.68]){
      const top=.487-.049*k, bottom=-.286+.027*k
      b.box(arm,(top+bottom)/2,k,.235,top-bottom,.073,0x614237)
    }
    b.beam([arm,.097,-1.5],[0,.008,-2.747],.116,lead)
  }
  // A cross-channel weight of cast iron plates bolted into a steel cradle.
  b.box(0,-.067,-2.953,4.175,.831,1.038,0x514843)
  b.box(0,-.501,-2.953,4.582,.113,1.185,girder)
  for(let j=-3;j<=3;j++) {
    b.box(j*.56,-.058,-2.975,.547,.903,1.067,shade(0x5d5650,.91+b.rng()*.13))
  }
  for(const side of [-1,1]) b.box(0,.228,-2.953+side*.562,4.293,.076,.101,0x3b3939)
  b.box(0,.042,linkage-.183,4.404,.146,.163,oxide)
}

/** Each leaf and the parallel balance beam have the same pivot offset in
 * plan. Equal rotation keeps the two hanger pins vertically aligned. The
 * replay records no bridge operation, so its displayed crossing stays down. */
export function customsBridge(scene:Scene) {
  const spans=[bridge.south,bridge.north].map((bearing,index)=>{
    const side=new Group(), south=index===0
    side.name=south?'South customs abutment':'North customs abutment'
    side.position.set(...bearing)
    if (south) side.rotation.y=Math.PI
    const base=new Batch(620+index)
    portal(base,south)
    const steel=new Batch(819+index)
    roadway(steel,south)
    const flap=steel.mesh('Bascule leaf')
    flap.position.y=axleY
    const beams=new Batch(301+index)
    balance(beams)
    const rocker=beams.mesh('Balance arms and weight')
    rocker.position.y=capY
    const bars=new Batch()
    for (const x of [-spread,spread]) {
      const h=capY-axleY
      bars.tube([x,0,0],[x,h,0],.044,girder,.037,6)
      bars.tube([x,.304,0],[x,.655,0],.062,0x754836,.062,6)
      bars.tube([x,h-.484,0],[x,h-.061,0],.054,lead,.054,6)
    }
    const rods=bars.mesh('Vertical pull rods')
    rods.position.z=linkage
    flap.add(rods)
    side.add(base.mesh('Counterweighted bridge portal'),flap,rocker)
    scene.add(side)
    return {flap,rocker,rods}
  })
  return (angle:number)=>{
    for(const s of spans) {
      s.flap.rotation.x=s.rocker.rotation.x=-angle
      s.rods.rotation.x=angle
    }
  }
}
