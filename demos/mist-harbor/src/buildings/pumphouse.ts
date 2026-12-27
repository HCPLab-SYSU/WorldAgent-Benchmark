import type { Scene } from 'three'
import { plans } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { building } from './sight.ts'
import { coal, fir, iron, ochre, pitch, plaster, slack, smoked, spall, wet, type Bay } from './masonry.ts'
import { stack, tileRoof } from './tiles.ts'
import { pendants } from '../weather/interior.ts'
import { pendant } from './lamps.ts'

function pilaster(b:Batch, x:number, h:number) {
  b.box(x,h*.5,.041,.373,h,.196,0x684438)
  b.box(x,.355,.146,.513,.719,.186,0x544b43)
  b.box(x,.757,.143,.543,.073,.193,0x887263)
  for(let j=0;j<5;j++) b.box(x,h-.094-j*.112,.092-j*.018,.731-.07*j,.108,.314-j*.037,shade(0x724f3e,1-.073*j))
}

/** Shallow segmental brick arch above a mill-light, with a narrow fan of
 * old glazing. Both sides read from inside the pumping gallery. */
function millLight(b:Batch, x:number, half:number, head:number, light:number) {
  const col=light ? 0x927044 : 0x424348
  for (let i=0;i<8;i++) {
    const u=-1+i*.25, v=u+.25
    const a=.366*(1-u*u), c=.366*(1-v*v)
    if (i===7) b.face([[x+u*half,head,.018],[x+v*half,head,.018],[x+u*half,head+a,.018]],col,light)
    else b.face([[x+u*half,head,.018],[x+v*half,head,.018],[x+v*half,head+c,.018],[x+u*half,head+a,.018]],col,light)
    b.face([[x+u*half,head+a,.024],[x+v*half,head+c,.024],
      [x+v*(half+.172),head+c+.174,.036],[x+u*(half+.172),head+a+.174,.036]],
      shade(0x734739,.854+b.rng()*.25))
    if (i>0) b.box(x+u*half,head+a*.5,.032,.026,a,.039,coal)
  }
}

/** The two centrifugal units came in through the west end of a former
 * drying shed. Their suction pipes drop below the clear cross passage. */
function filterPit(b:Batch, x:number) {
  const cx=x-1.35
  b.tube([cx,.36,4.418],[cx,.36,3.718],.23,0x383935,.23,12)
  b.tube([cx,.365,3.732],[cx,-.093,3.732],.229,iron,.229,12)
  b.tube([cx,.36,3.973],[cx,.36,4.076],.273,0x654a3c,.273,12)
  b.box(x,.015,-.783,4.166,.032,2.993,0x3e3e3b)
  b.box(x,.023,.873,4.147,.037,.286,coal)
  for (let j=0;j<33;j++) b.box(x-2+j*.125,.039,.873,.044,.021,.277,iron)
  // The high header belongs to the back of the room. Leave the aisles
  // either side of the equipment open between the two external galleries.
  const c=x<0?0x574738:0x45514b
  for(const s of [-1,1]) {
    const px=x+s*.837
    b.tube([px,.12,-2.806],[px,3.504,-2.806],.127,c,.127,10)
    b.tube([px,3.503,-2.806],[px,3.503,-4.078],.127,c,.127,10)
    b.tube([px,.181,-2.811],[px,.181,-1.863],.167,c,.167,10)
    for(const y of [.341,2.505,3.413]) {
      b.tube([px,y,-2.811],[px,y+.065,-2.811],.16,iron,.16,9)
      b.tube([px,y+.066,-2.811],[px,y+.083,-2.811],.152,ochre,.152,9)
    }
  }
}

function switchRack(b:Batch) {
  b.box(.136,1.413,-3.854,2.991,2.782,.291,0x353639)
  for(const s of [-1,1]) {
    const x=.136+s*.706
    const c=s>0?0x5d5644:0x475658
    b.box(x,1.432,-3.61,1.361,2.517,.214,c)
    b.box(x,1.956,-3.496,.788,.452,.051,coal)
    b.box(x,1.971,-3.46,.636,.269,.033,0xa29b77)
    b.beam([x,1.861,-3.434],[x-s*.207,2.041,-3.434],.015,coal)
    for(let j=0;j<3;j++) b.box(x,1.092+j*.128,.009-3.513,.892,.056,.033,coal)
    for(let j=0;j<2;j++) {
      const u=x+.165-j*.271
      b.tube([u,2.656,-3.71],[u,3.465,-3.71],.052,iron)
      b.tube([u,3.465,-3.71],[s*4.184,3.465,-3.71],.052,iron)
    }
  }
  b.box(0,.02,.071,2.916,.039,1.731,wet)
  b.box(0,.012,1.36,2.665,.024,.658,0x3c3b35)
  for(let i=-4;i<=4;i++) b.box(i*.284,.025,1.36,.011,.014,.647,0x292a28)
}

function shedRoof(b:Batch,h:number) {
  // The line of the main ridge follows the quay. Its clerestory faces
  // away from the salt spray. A separately patched bay extends to the east.
  b.at(-4,0,0,Math.PI/2,()=>tileRoof(b,8.6,16,h,2.161,0x7a5343,0x67413a,0,.177))
  b.at(8,0,0,0,()=>tileRoof(b,8,8.6,h,1.267,0x7b6958,0x4c5053,1.488,.194))
  b.box(-2,6.926,-.623,9.335,.739,2.037,0x473e38)
  for(let j=0;j<11;j++) {
    const x=-6.147+j*.827
    b.box(x,7.033,-1.652,.786,.338,.031,j===3?0x7c6550:0x525859)
  }
  b.box(-2,7.353,-.584,9.696,.088,2.412,0x554842,.092)
  for (const x of [-11.7,-7.76,-3.85,.116,3.86,7.958,11.824]) {
    b.beam([x,h-.274,-4.08],[x,h-.274,4.08],.115,iron)
    const peak=x>10 ? h-.073 : h+.944
    for (const s of [-1,1]) {
      b.beam([x,h-.241,s*4.08],[x,peak,0],.112,pitch)
      b.beam([x,h-.275,s*2.131],[x,peak-.103,0],.058,iron)
    }
  }
  // Only the upper portion belongs to the roof layer. Keep the fireplace
  // and the soot-dark iron hatch on the perimeter wall when it cuts away.
  stack(b,-10.706,-2.936,0,14.038,.878)
  b.tube([-9.34,h,-3.091],[-9.34,10.524,-3.091],.183,0x4b3936,.143,9)
  b.tube([-9.34,10.484,-3.091],[-9.34,10.696,-3.091],.188,coal)
  slack(b,[-10.706,9.43,-2.936],[-5.552,7.359,-1.646],.43)
}

export function pumpingGallery(scene:Scene) {
  const h=4.862
  const hall=building(scene,'Evaporator hall',plans.pumpHall,h)
  // 两道检修门扣除左右木框后，各留约 1.30 米净宽。
  const yardDoors:Bay[]=[[-5.2,1.407,0,2.522],[-2.75,1.413,0,2.522]]
  hall.staticWork('Conduits and pits',b=>{
    b.box(0,-.661,0,24,1.306,8.6,0x47413f)
    for(let i=0;i<12;i++) {
      const a=-12+i*2, c=shade(0x756b59,.91+b.rng()*.162)
      b.face([[a,0,-4.29],[a,0,4.29],[a+1.986,0,4.29],[a+1.986,0,-4.29]],
        [shade(c,.55),c,shade(c,.91),shade(c,.66)])
    }
    for(let i=0;i<36;i++) {
      const x=-11.664+i*.665
      b.box(x,.004,2.221,.658,.012,1.45,shade(0x7a7467,.87+b.rng()*.176))
    }
    // 石门槛压住院路斜接处的缝隙，随地坪保留，墙面隐去时也能落脚。
    for(const [x,w] of yardDoors)b.box(-x,-.055,-4.25,w+.026,.14,.384,0x807563)
    for (const x of [-8,8]) filterPit(b,x)
    switchRack(b)
  })
  hall.screen('Riverside brickwork','z',4.3,b=>b.at(0,0,4.3,0,()=>{
    const front:Bay[]=[
      [-10.026,2.104,.987,3.565,0],[-6.041,2.104,.987,3.565,.103],
      [-1.921,2.104,.987,3.565,.339],[2.014,2.104,.987,3.565,0],
    ]
    b.at(-4,0,0,0,()=>plaster(b,16,h,0x775240,
      front.map(([x,w,s,t,l])=>[x+4,w,s,t,l]),0x736353))
    for(const [x,w,,head,lit] of front) millLight(b,x,w/2,head,lit??0)
    for(const x of [-11.815,-8,-4,0,3.89]) pilaster(b,x,h)
    b.at(8,0,0,0,()=>{
      plaster(b,8,h,0x83786a,[[-2.314,1.666,1.358,3.088,0],[.513,2.146,1.358,3.088,.076]])
      spall(b,2.863,.24,1.656,2.11,0x68584a)
      b.box(.187,3.25,.163,6.793,.084,.513,0x4b4142,.206)
      b.tube([2.357,.18,.152],[2.357,h,.152],.087,iron)
    })
    for(const x of [-9.35,6.65]) {
      b.box(x,.363,.012,.758,.719,.079,wet)
      b.tube([x,.36,.027],[x,.36,.123],.332,iron,.315,12)
    }
  }))
  hall.screen('Yard wall','z',-4.3,b=>b.at(0,0,-4.3,Math.PI,()=>{
    plaster(b,24,h,0x805947,[[-9.27,2.19,2.881,4.019,0],...yardDoors,
      [.03,2.811,3.086,4.234,.076],[6.345,2.43,2.677,4.082,0]],0x796c5e)
    b.box(9.989,1.269,-.288,1.427,2.531,.311,0x553f37)
    b.box(10.096,.861,-.452,1.061,1.481,.19,coal)
    b.tube([10.009,2.257,-.473],[10.009,4.033,-.473],.195,iron)
    for (const x of [-11.622,-6.461,.31,3.718,10.317]) {
      b.tube([x,.276,.113],[x,h,.113],.055,pitch)
    }
  }))
  hall.screen('Western doors','x',-12,b=>b.at(-12,0,0,-Math.PI/2,()=>{
    plaster(b,8.6,h,0x6c5144,[[2.22,1.893,0,2.777],[-2.304,2.175,1.334,3.996,0]])
    b.box(1.708,3.171,.163,4.621,.089,.501,0x51443b,.143)
    b.box(.39,1.399,.067,1.638,2.786,.069,0x414342)
    for(const y of [.65,2.197]) b.box(.39,y,.11,1.621,.066,.052,coal)
  }))
  hall.screen('Lean-to end','x',12,b=>b.at(12,0,0,Math.PI/2,()=>{
    plaster(b,8.6,h,0x726757,[[-1.644,2.615,1.25,3.455,.073],[1.546,1.765,1.25,3.455,0]])
    for (const x of [-3.783,3.871]) b.tube([x,.26,.099],[x,h,.099],.09,smoked)
  }))
  for(const x of [-4,4]) {
    hall.screen('Cross aisle '+x,'x',x,b=>b.at(x,0,0,-Math.PI/2,()=>{
      plaster(b,8.6,h,0x716050,[[2.22,2.168,0,2.819],[-1.678,2.517,1.072,2.673,0]],0x766756,false)
      b.box(0,3.908,-.167,8.2,.19,.172,fir)
      b.tube([-4.072,3.183,.074],[3.898,3.183,.074],.057,iron)
    }))
  }
  hall.screen('Dryer lantern and furnaces','y',h-.212,b=>{
    shedRoof(b,h)
    b.beam([-11.82,h-.36,.92],[11.82,h-.36,.92],.088,iron)
    for(const light of pendants.pump)pendant(b,light,h-.36)
  })
  return hall.update
}
