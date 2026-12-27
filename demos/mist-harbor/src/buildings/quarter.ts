import type { Scene } from 'three'
import { cells, village } from '../atlas.ts'
import { ground } from '../terrain.ts'
import { Batch, shade } from '../paint.ts'
import { coal, cream, fir, iron, pitch, plaster, slack, smoked, spall, type Bay } from './masonry.ts'
import { exhaust, leanTo, stack, tileRoof } from './tiles.ts'

// Plot order from the water upward. Height to eaves, render, roof pigment,
// ridge direction, length of hip return. Adjacent properties share a cornice
// only where one long salt barn has been divided into tenements.
const row: [number,number,number,boolean,number][] = [
  [5.82,0xb69c81,0x734039,false,.44],
  [6.17,0x977660,0x594443,true,0],
  [3.53,0xa58d74,0x624a43,false,1.7],
  [4.04,0xc4a675,0x674638,true,0],
  [6.92,0x987666,0x743e35,false,0],
  [5.26,0x9d896d,0x58483d,true,.86],
  [5.97,0xb6885d,0x814538,true,0],
  [3.15,0x796155,0x463a38,false,0],
  [6.66,0x9f7a62,0x684238,false,0],
  [5.12,0x8d7564,0x433c3a,false,1.49],
  [3.83,0xb49d7c,0x815042,true,.44],
  [4.31,0x8f6851,0x694237,true,0],
]

function shutter(b:Batch, x:number, y:number, height:number, facing:number) {
  b.at(x,y,0,facing*.23,()=>{
    b.box(facing*.204,height/2,.027,.406,height,.045,0x3b4442)
    for (const level of [.122,height-.14]) b.box(facing*.204,level,.059,.398,.058,.022,0x5f6054)
  })
}

function landing(b:Batch, w:number, y:number) {
  b.box(0,y-.065,.342,w,.13,.73,0x756957)
  const n=Math.ceil(w/.184)
  for(let i=0;i<=n;i++) {
    const x=w*(i/n-.5)
    b.box(x,y+.426,.69,.018,.864,.018,coal)
    if (i%4===0) b.beam([x,y-.646,.02],[x,y-.1,.53],.052,smoked)
  }
  for(const h of [.175,.876]) b.box(0,y+h,.69,w,.036,.04,coal)
  for(const s of [-1,1]) b.box(s*w/2,y+.876,.344,.043,.04,.693,coal)
}

// 门扇收在原有门框内。库门用穿带、斜撑和双把手，住户用腰枋和上亮窗。
function saltDoor(b:Batch,w:number,h:number,i:number,shed:boolean) {
  const wood=shed?0x635349:[0x435957,0x64524b,0x4b535c,0x445450][i%4]
  const trim=shade(wood,.80), brass=0xb68b53
  const span=w-.112, planks=shed?12:6
  b.box(0,h*.5,-.116,w-.038,h,.071,0x302c2b)
  for(let k=0;k<planks;k++){
    const x=span*((k+.5)/planks-.5)
    b.box(x,h*.5,-.074,span/planks-.009,h-.051,.022,shade(wood,.957+.065*Math.sin(k*2.31+i)))
  }
  const pull=(x:number,y:number)=>{
    b.box(x,y,-.056,.079,.205,.021,0x393635)
    for(const s of [-1,1])b.tube([x,y+s*.069,-.051],[x,y+s*.069,-.015],.017,brass,.014,7)
    b.tube([x,y-.078,-.014],[x,y+.078,-.014],.015,brass,.015,7)
  }
  if(shed){
    for(const side of [-1,1]){
      b.beam([side*.864,.169,-.048],[side*.035,h-.172,-.048],.074,fir)
      for(const y of [.171,h-.167]){
        b.box(side*span*.25,y,-.035,span*.5,.122,.066,trim)
        b.box(side*(span*.5-.245),y,-.001,.51,.057,.018,coal)
        for(const t of [.118,.439])b.box(side*(span*.5-t),y,.012,.024,.024,.017,iron)
      }
      pull(side*.135,1.052)
    }
    b.box(0,h*.5,-.035,.083,h,.088,pitch)
    return
  }
  for(const side of [-1,1])b.box(side*(span*.5-.047),h*.5,-.056,.094,h-.046,.037,trim)
  for(const y of [.122,1.127,h-.109])b.box(0,y,-.055,span-.174,.145,.039,trim)
  if(i%3!==0){
    const l=span*.5-.101
    b.face([[-l,1.202,-.052],[l,1.202,-.052],[l,h-.18,-.052],[-l,h-.18,-.052]],
      [0x292f39,0x343e44,0x78868a,0x64757a])
    b.box(0,1.55,-.046,.034,.722,.03,trim)
    b.box(0,1.564,-.047,2*l,.035,.029,trim)
  }
  b.box(0,.818,-.055,.265,.082,.026,brass)
  b.box(0,.809,-.039,.212,.024,.012,0x302b2a)
  pull(span*.5-.052,1.017)
}

/** Frontage faces local +Z. Width and depth are the finished wall faces.
 * Set the origin at the pavement. A deeper footing seats a house on a cut. */
export function terraceHouse(b:Batch,w:number,d:number,variant:number,base=1.8) {
  const i=Math.abs(Math.trunc(variant))%row.length
  b.box(0,-base/2,0,w+.067,base+.003,d+.046,0x504940)
  const [h,color,tile,cross,inset]=row[i], upper=h>5.2
  const shed=i===7||i===10||i===11
  const doorW=shed?2.17:1.004, doorH=shed?2.71:2.096
  const dx=shed?-.103*w:-w*.223
  const front:Bay[]=[[dx,doorW,i===11?1.037:0,i===11?3.29:doorH]]
  if (w>4.08) front.push([w*.242,.798,1.032,2.277,i===0||i===6?.61:0])
  if (upper) {
    const n=w>5.45?3:2
    for (let j=0;j<n;j++) {
      const x=(w-.48)*((j+.5)/n-.5)
      const sill=i===4?2.995:h-2.187
      front.push([x,.812,sill,h-.681,(j+i)%5===0?.47:0])
    }
  }
  b.at(0,0,d/2,0,()=>{
    // Ground level and upper storey are separate runs: the upper openings
    // need not be vertically aligned with the old stable doors below.
    if(upper) {
      const rise=Math.min(2.95,h-2.48)
      plaster(b,w,rise,color,front.filter(p=>p[2]<2.56))
      b.at(0,rise,0,0,()=>plaster(b,w,h-rise,color,
        front.filter(p=>p[2]>=2.56).map(([x,width,s,t,v])=>[x,width,s-rise,t-rise,v])))
    } else plaster(b,w,h,color,front)
    b.at(dx,i===11?1.0565:0,-.023,0,()=>saltDoor(b,doorW,i===11?2.221:doorH,i,shed))
    if (i===11) {
      b.box(dx,3.481,.62,.147,.176,1.241,pitch)
      b.tube([dx,2.329,1.19],[dx,3.467,1.19],.017,coal)
    }
    if (i===4||i===0) landing(b,w*.837,i===4?2.956:3.31)
    if (i===2||i===6||i===9) shutter(b,w*.242+.407,1.045,1.237,1)
    const pier=w*.5+dx-doorW*.5
    if(pier>.23)spall(b,-w*.5+pier*.5,.25,Math.min(.68,pier*.86),.617,shade(color,.793))
    if (i===2||i===3||i===6) {
      b.at(dx,2.638,.503,0,()=>leanTo(b,doorW+.735,1.018,.178,-.193,0x625548))
      for(const s of [-1,1]) b.beam([dx+s*.74,2.193,.039],[dx+s*.74,2.52,.693],.046,pitch)
    }
  })
  b.at(0,0,-d/2,Math.PI,()=>{
    plaster(b,w,h,shade(color,.92),[[-w*.24,.826,h-2.252,h-.982,0],[w*.175,.707,h-2.11,h-.986,i===4?.22:0]])
  })
  for(const s of [-1,1]) {
    b.at(s*w/2,0,0,s*Math.PI/2,()=>{
      const lights:Bay[]=[]
      const entrance=i===11&&s<0
      const n=d>7.5&&!entrance?3:2
      for(let j=0;j<n;j++) {
        const x=d*((j+.5)/n-.5)
        lights.push([x,shed?1.363:.738,h-2.053,h-.883,s>0&&(j*i)%4===1?.476:0])
      }
      if(entrance) {
        lights.push([0,1.136,0,2.17])
        b.box(0,1.078,-.144,1.07,2.148,.109,0x37403c)
        b.box(.364,1.123,-.069,.052,.091,.066,0x8f724b)
      }
      plaster(b,d,h,shade(color,.956),lights)
      if (s>0&&upper) {
        b.box(0,1.693,.01,d*.57,.501,.071,0x554336)
        b.box(-.317,1.672,.058,d*.352,.037,.012,0x927256)
      }
    })
  }
  const along=cross?d:w, length=cross?w:d, rise=along*(i===7?.181:.272)
  b.at(0,0,0,cross?Math.PI/2:0,()=>{
    tileRoof(b,along,length,h,rise,color,tile,inset,.124)
    if (i===8) {
      stack(b,-1.56,1.36,0,13.77,.786)
      stack(b,-1.81,-1.518,0,12.48,.578)
    } else if (i!==2 && i!==10) {
      exhaust(b,.19*along,.3*length,h,h+rise+.68,.64,color)
    }
  })
}

/** Detached salt store and keeper's house face the paths from inside
 * their own retaining walls; neither blocks an edge through the apron. */
function outbuildings(scene:Scene) {
  const store=new Batch(173)
  store.at(-41,cells.dry_store[1],37.8,Math.PI,()=>{
    store.box(0,-.45,0,9.6,.92,4.8,0x524a42)
    store.at(0,0,2.4,0,()=>{
      plaster(store,9.6,4.38,0x9c775f,[[.9,2.73,0,3.01],[-2.643,1.41,2.06,3.346,0]])
      store.box(.9,1.487,-.169,2.65,2.966,.137,0x4c4037)
      for(let j=-7;j<=7;j++) store.box(.9+j*.172,1.48,-.103,.16,2.968,.034,shade(0x514637,.92+store.rng()*.145))
      store.box(.93,3.28,.094,5.71,.073,.115,iron)
      for(const j of [-1,1]) store.beam([.9+j*1.19,.216,-.05],[.9,2.818,-.05],.089,pitch)
      spall(store,-2.76,.291,3.16,1.624,0x785444)
      store.box(-2.65,1.301,.056,1.357,.682,.092,0x786251)
      for (let j=0;j<3;j++) store.box(-2.65,1.181+j*.161,.118,.695+j*.082,.023,.035,0xbba079)
    })
    for(const s of [-1,1]) store.at(4.8*s,0,0,s*Math.PI/2,()=>plaster(store,4.8,4.38,0x9b826b,[[0,1.85,2.36,3.565,0]]))
    store.at(0,0,-2.4,Math.PI,()=>plaster(store,9.6,4.38,0x826b58))
    store.at(0,0,0,Math.PI/2,()=>tileRoof(store,4.8,9.6,4.38,1.56,0x9b8062,0x633b32))
  })
  scene.add(store.mesh('Old salt magazine'))
  const keeper = new Batch(918)
  keeper.at(25.55,cells.beacon_keeper[1],31.82,Math.PI,()=>{
    keeper.box(0,-1,0,6.68,2,4.814,0x524a41)
    keeper.at(0,0,2.398,0,()=>{
      plaster(keeper,6.53,3.157,0xac9976,[[-1.91,.81,.9,2.224,0],[.24,1.04,0,2.16],[1.83,.86,1.02,2.14,0]])
      keeper.box(.24,1.06,-.137,1.019,2.112,.106,0x343738)
      shutter(keeper,-2.302,.9,1.32,-1)
      shutter(keeper,-1.514,.9,1.32,-1)
      keeper.beam([-2.55,.971,.127],[-1.202,2.062,.127],.087,pitch)
    })
    for(const s of [-1,1]) keeper.at(s*3.265,0,0,s*Math.PI/2,()=>plaster(keeper,4.796,3.157,0x967c63))
    keeper.at(0,0,-2.398,Math.PI,()=>plaster(keeper,6.53,3.157,0x90755d,[[-1.45,.846,.96,2.23,0]]))
    keeper.at(0,0,0,Math.PI/2,()=>tileRoof(keeper,4.796,6.53,3.157,1.371,0x977756,0x5c4239,.896))
    exhaust(keeper,-1.324,.841,3.157,5.52,.621,cream)
    keeper.tube([2.23,3.817,.631],[2.427,6.132,.679],.064,smoked,.027)
    slack(keeper,[2.401,5.831,.679],[-1.303,5.24,.841],.625)
  })
  scene.add(keeper.mesh('Watch keeper’s cottage'))
}

export function quarter(scene:Scene) {
  const b = new Batch(1803)
  // East of the industrial bridge the seven plots have separate entrances
  // and steps. Keep the workers' homes and both storehouses on these lots.
  const variants=[4,5,10,1,6,10,3]
  village.forEach(([x,z,w,d,yaw],i)=>{
    const y=ground(x,z)+.086
    b.at(x,y,z,yaw,()=>terraceHouse(b,w-.343,d-.315,variants[i]??i,5.36))
  })
  scene.add(b.mesh('Salt terraces'))
  outbuildings(scene)
}
