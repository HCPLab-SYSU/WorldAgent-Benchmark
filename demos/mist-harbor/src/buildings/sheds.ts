import type { Scene } from 'three'
import { cells, plans } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { building } from './sight.ts'
import { coal, fir, floor, iron, pitch, plaster, slack, smoked, spall } from './masonry.ts'
import { leanTo } from './tiles.ts'
import { pendants } from '../weather/interior.ts'

function waitingSeat(b:Batch,length:number) {
  for (const z of [-.17,0,.17]) b.box(0,.442,z,length,.04,.157,0x745c49)
  for(const y of [.661,.831]) b.box(0,y,-.254,.993*length,.143,.035,fir,-.093)
  for(const s of [-1,1]) {
    const x=s*length*.384
    b.beam([x,.016,.196],[x,.427,.11],.052,iron)
    b.beam([x,.012,-.193],[x,.902,-.297],.048,iron)
    b.beam([x,.396,-.261],[x,.396,.21],.061,smoked)
  }
}

/** The old ticket counter sits behind the shelter's dry side; the edge
 * towards the pier is open for people carrying luggage and supplies. */
function ticketDesk(b:Batch) {
  b.box(0,.427,0,1.92,.853,.763,0x393738)
  for(let i=-5;i<=5;i++) b.box(i*.171,.467,.383,.163,.714,.028,shade(0x615041,.85+.193*b.rng()))
  b.box(0,.865,0,2.019,.075,.852,0x896e51)
  for(let j=0;j<2;j++) {
    const x=.456*j-.498
    b.box(x,.951,-.157,.383,.096,.305,0x3f3633)
    b.box(x,1.006,-.157,.359,.026,.279,0xb3a083)
    b.box(x,1.021,-.157,.021,.009,.286,0x805f3b)
  }
  b.box(.527,1.078,-.106,.49,.38,.427,0x665444)
  for(let i=0;i<3;i++){
    b.box(.527,.959+i*.116,.114,.432,.105,.043,0x4a3f34)
    b.box(.527,.967+i*.116,.149,.138,.033,.043,0x9a7a51)
  }
}

/** Worn tarpaulin tied over unsorted freight. Bent ridges, sagging sides,
 * and the shadows underneath distinguish it from the loose medicine case. */
function underCanvas(b:Batch) {
  const green=0x5d6255
  b.box(0,.224,0,1.347,.445,.746,0x453a32)
  for (const s of [-1,1]) {
    const mid=.17*s
    b.face([[-.726,.651,s*.437],[-.219,.765,s*.44],[.128,.779,s*.471],[.797,.487,s*.465],[.717,.104,s*.499],[-.702,.066,s*.481]],
      [0x626156,green,0x5b574c,0x504f4b,0x343733,0x464738])
    b.face([[-.724,.838,mid],[-.726,.651,.437*s],[-.219,.765,.44*s],[.128,.779,.471*s],[.098,.88,mid]],0x6a6959)
    b.face([[.098,.88,mid],[.128,.779,.471*s],[.797,.487,.465*s],[.724,.591,mid]],0x686958)
    b.face([[-.726,.651,.437*s],[-.724,.838,mid],[-.713,.016,mid],[-.702,.066,.481*s]],0x555043)
    b.face([[.724,.591,mid],[.797,.487,.465*s],[.717,.104,.499*s],[.741,.017,mid]],0x4c4d41)
  }
  b.face([[-.724,.838,-.17],[-.724,.838,.17],[.098,.88,.17],[.098,.88,-.17]],0x74705c)
  b.face([[.098,.88,.17],[.098,.88,-.17],[.724,.591,-.17],[.724,.591,.17]],0x767460)
  for (const x of [-.724,.731]) {
    const h=x<0?.838:.593
    b.face([[x,.018,-.171],[x,h,-.17],[x,h,.17],[x,.018,.171]],0x525345)
  }
}

function brace(b:Batch,x:number,z:number,height:number,sign:number) {
  b.box(x,height/2,z,.119,height,.122,smoked)
  b.box(x,.174,z,.22,.347,.23,iron)
  b.beam([x,height-.974,z],[x+sign*1.112,height-.095,z],.079,pitch)
  b.box(x,height-.093,z,.215,.162,.234,fir)
}

export function ticketHall(scene:Scene) {
  const [, , ,w,d]=plans.shelter
  const house=building(scene,'Former weighing shed',plans.shelter,4.76)
  house.staticWork('Waiting benches',b=>{
    floor(b,w,d,0x826749,.258)
    b.at(1.419,0,2.573,Math.PI,()=>waitingSeat(b,3.493))
    b.at(-3.934,0,-1.172,Math.PI/2,()=>waitingSeat(b,2.598))
    b.at(-3.791,0,1.797,Math.PI/2,()=>ticketDesk(b))
    b.at(3.193,0,-2.522,.171,()=>underCanvas(b))
    b.at(3.827,0,2.267,-1.614,()=>underCanvas(b))
  })
  house.screen('Bonded wall','z',d/2,b=>b.at(0,0,d/2,0,()=>{
    plaster(b,w,4.37,0x795744,[[-2.15,1.759,0,2.617],[1.038,2.204,1.354,2.581,.081],[3.33,1.25,1.342,2.577,0]],0x87775e)
    spall(b,2.08,.38,2.509,.689,0x705244)
    b.at(-3.482,0,-.277,Math.PI,()=>{
      b.box(.162,1.901,0,.935,1.019,.048,0x4c4134)
      for(let i=0;i<5;i++){
        const x=(i%3)*.248-.102, y=2.083-Math.floor(i/3)*.298
        b.box(x,y,.033,.219,.268,.009,shade(0xb8a285,.85+.16*b.rng()),0,0,.118*b.rng()-.054)
        for(let j=0;j<3;j++) b.box(x-.018,y+.048-j*.054,.039,.13,.012,.005,0x6d604b)
      }
    })
  }))
  house.screen('Weather end','x',-w/2,b=>b.at(-w/2,0,0,-Math.PI/2,()=>{
    plaster(b,d,3.121,0x916f56,[[-1.913,.779,1.157,2.36,0],[.246,1.196,1.236,2.583,.041]])
    b.face([[-d/2,3.119,0],[d/2,3.119,0],[d/2,4.347,0]],0x7f6652)
  }))
  house.screen('Quayside arcade','z',-d/2,b=>{
    for (const x of [-4.365,-1.831,2.18,4.337]) brace(b,x,-3.152,3.346,x>0?-1:1)
    b.box(0,3.247,-3.151,w,.209,.179,0x574235)
    b.box(-2.991,1.013,-3.167,2.594,.096,.083,0x55463b)
    b.box(3.251,.914,-3.143,2.118,.081,.066,pitch)
    slack(b,[-4.22,2.866,-3.154],[-1.834,2.867,-3.154],.29,.014)
  })
  house.screen('Cliff stair opening','x',w/2,b=>{
    brace(b,4.382,3.138,4.171,-1)
    b.beam([4.382,4.112,3.138],[4.331,3.285,-3.152],.097,smoked)
    b.beam([4.382,4.108,1.958],[4.366,3.286,3.138],.107,smoked)
  })
  house.screen('Sheet canopy','y',3.27,b=>{
    b.at(0,0,0,Math.PI,()=>leanTo(b,9.836,7.414,4.638,3.36,0x505454))
    for(const x of [-4.425,-1.828,2.182,4.367]) {
      b.beam([x,3.338,-3.18],[x,4.382,3.26],.123,fir)
      b.beam([x,3.211,-3.152],[x,3.272,3.274],.084,pitch)
      b.beam([x,3.252,.229],[x,4.218,2.53],.071,smoked)
    }
    for(const [x,y,z] of pendants.ticket){
      b.tube([x,3.78,z],[x,y+.151,z],.012,coal)
      b.tube([x,y+.014,z],[x,y+.19,z],.212,iron,.065,9)
      b.tube([x,y-.008,z],[x,y+.017,z],.124,0xffd896,.141,9,.74)
    }
  })
  return house.update
}

export function windbreak(scene:Scene) {
  const [x,y,z]=cells.side_shelter
  const rest=building(scene,'Cape windbreak',[x,y,z,4.8,3.9],3.07)
  rest.staticWork('Hall floor',b=>{
    floor(b,4.8,3.9,0x786752,.313)
    b.box(0,-1.417,0,4.613,2.672,3.721,smoked)
    b.at(0,0,1.283,Math.PI,()=>waitingSeat(b,3.473))
  })
  rest.screen('Sea wall','z',1.884,b=>b.at(0,0,1.891,0,()=>{
    plaster(b,4.636,3.253,0x7b6753,[[-.37,1.826,1.333,1.964,0]])
  }))
  rest.screen('Posts','z',-1.796,b=>{
    for(const s of [-1,1]) brace(b,s*2.202,-1.787,2.625,-s)
    b.box(0,2.546,-1.781,4.691,.182,.116,0x5a493a)
  })
  rest.screen('Wind roof','y',2.619,b=>{
    b.at(0,0,0,Math.PI,()=>leanTo(b,5.018,4.38,3.45,2.591,0x594e44))
    for(const x of [-2.213,0,2.213]) b.beam([x,2.522,-1.778],[x,3.218,1.784],.122,fir)
  })
  return rest.update
}
