import { Batch, shade } from '../paint.ts'
import type { XYZ } from '../atlas.ts'

const firs = [0x494932,0x35463a,0x505a47,0x34463d,0x394339]
const copses = [0x5f6237,0x686334,0x485636,0x515939,0x60603c]
const scrub = [0x556132,0x75713c,0x596038,0x485436,0x646930,0x68643d]
const bark = 0x49382c, tau = Math.PI*2
const choose = (b: Batch, dyes: number[]) => dyes[Math.floor(b.rng()*dyes.length)]
const move = ([x,y,z]:XYZ,u:number,v:number,w:number):XYZ => [x+u,y+v,z+w]

/** Three resolutions use the same skeleton and keep the same wind direction.
 * The small forks in the lee are longer than those on the salt-burned face. */
export type Detail = 0|1|2
export type Habit = 'fir'|'cedar'|'pine'|'birch'
type Surface = (x:number,z:number)=>number

// 根尖和逐株贴地检测共用同一组局部坐标。山坡朝下的一侧要扎得更深。
export const roots:XYZ[]=Array.from({length:5},(_,i)=>[.054*Math.cos(2.4*i),-.061,.054*Math.sin(2.4*i)])

function stem(b:Batch,base:XYZ,h:number,lean:number,bend:number,level:Detail,wood:number,surface?:Surface) {
  const trunk=(f:number):XYZ=>move(base,h*(lean*f*f+bend*Math.sin(5*f)),h*f,h*(.041*f+.028*Math.sin(7*f)))
  const radius=(t:number)=>h*(.024-.021*t)
  if(!level) {
    const foot=move(base,0,-.06*h,0), neck=trunk(.63)
    for(const [u,v] of [[.021*h,0],[0,.021*h]])
      b.face([move(foot,u,0,v),move(foot,-u,0,-v),neck],wood)
  } else {
    let t=-.08
    for(const end of level===2 ? [0,.16,.36,.51,.67,.83,.956]:[0,.29,.63,.93]) {
      b.tube(t<0?move(base,0,t*h,0):trunk(t),trunk(end),radius(t),wood,radius(end),level===2?6:3)
      t=end
    }
    if(level===2) {
      for(const [i,[dx,dy,dz]] of roots.entries()){
        const a=2.4*i, u=Math.cos(a)*h,v=Math.sin(a)*h
        const toe=move(base,dx*h,dy*h,dz*h)
        if(surface)toe[1]=Math.min(toe[1],surface(toe[0],toe[2])-.015*h)
        const elbow=move(base,.026*u,(.018+.004*i)*h,.026*v)
        b.tube(trunk(.088),elbow,.012*h,wood,.009*h,4)
        b.tube(elbow,toe,.009*h,wood,.004*h,4)
        const root=trunk(.17+.067*i), knuckle=move(root,.085*u,h*.044,.085*v)
        b.tube(root,knuckle,.008*h,wood,.003*h,3)
        b.tube(knuckle,move(knuckle,u*.035,h*.055,v*.035),.003*h,wood,0,3)
      }
    }
  }
  return trunk
}

/** An arching limb folds into a run of uneven hanging tips. The broad top
 * carries a single highlight, while broken curtains hang in its shadow. */
function spray(b:Batch,start:XYZ,a:number,r:number,drop:number,width:number,tone:number,level:Detail|'fork'|'far') {
  const u=Math.cos(a),v=Math.sin(a)
  const curl=.16*Math.sin(a*2.21)
  const pt=(l:number,w:number,d:number):XYZ=>{
    const turn=w+curl*l*l
    return move(start,r*(u*l-v*turn),-d*drop,r*(v*l+u*turn))
  }
  const arch=pt(.49,0,-.126),nose=pt(.94,0,.28)
  const tip=pt(1.025,.014,.89+.16*u),shadeSide=shade(tone,.686)
  if(!level||level==='far'){
    // 远景只剩两片主枝，用下垂枝尖的幅度和落差补足外缘。
    const corner=level==='far'?pt(.63,-width*1.3,.43):pt(.63,-width,.22)
    const lip=level==='far'?pt(.63,width*1.3,.42):pt(.63,width,.15)
    b.face([start,corner,tip],[tone,tone,shadeSide])
    b.face([start,lip,tip],[tone,tone,shadeSide])
    if(u>.06)b.face([corner,lip,tip],shadeSide)
    return
  }
  const shell=b.cursor
  const under=pt(.28,0,.637)
  for(const s of [-1,1]){
    const w=width*s
    const elbow=pt(.51+.05*s,w*.89,.19+s*curl)
    const cuff=pt(.825,w*.72,.38-.107*Math.sin(a+s))
    const toe=pt(.79+.13*s,w*.94,.92+s*.21+.15*v)
    b.face([start,arch,elbow],tone)
    b.face([arch,nose,cuff,elbow],shade(tone,1.074))
    if(level!==1)b.face([start,elbow,under],[tone,tone,shadeSide])
    b.face([nose,cuff,tip],[tone,tone,shadeSide])
    if(level!==2){
      b.face([elbow,cuff,toe],[tone,tone,shadeSide])
      b.face(level==='fork'?[under,elbow,toe,tip]:[under,elbow,toe],shadeSide)
      b.face([toe,cuff,tip],[shadeSide,tone,shadeSide])
      if(level==='fork')continue
    }else{
      const split=pt(.693,w*.916,.59+.127*Math.cos(a*2.6+s))
      const heel=pt(.614,w*1.175,.769+.198*Math.cos(a*5))
      const fringe=pt(.9,w*.43,.644+.093*u)
      b.face([elbow,cuff,split],[tone,tone,shadeSide])
      b.face([elbow,split,heel],[tone,shadeSide,shadeSide])
      b.face([under,elbow,heel],shadeSide)
      b.face([split,cuff,toe],[shadeSide,tone,shadeSide])
      b.face([toe,cuff,fringe],[shadeSide,tone,shadeSide])
      b.face([heel,split,toe,under],shadeSide)
      b.face([toe,fringe,tip,under],shadeSide)
      b.face([tip,cuff,fringe],shadeSide)
    }
    // Drooping tufts overhang the low arm; the downward cut depends on
    // the branch angle rather than repeating a sawtooth at every level.
    for(let i=0;i<2;i++){
      const f=.293+.212*i
      const spread=1+.25*Math.cos(11*a+i*6.95+s)
      const left=pt(f,w*.37,-.07+.12*i)
      const end=pt(f+.174,w*1.316*spread,.734+.361*Math.sin(3.77*i+a+s)+.198*i)
      // 中景用腹面省下的两个三角形保留近景的下垂枝尖。
      if(level===1){
        b.face([left,elbow,end],[tone,tone,shadeSide])
        continue
      }
      const right=pt(f+.17,w*.48,.102+.09*i)
      const bend=pt(f+.073,w*.925*spread,.087+.09*i)
      const lip=pt(f+.19,w*.93*spread,.26+.077*i)
      b.face([left,bend,lip,right],shade(tone,1.094))
      b.face([bend,lip,end],[tone,tone,shadeSide])
      b.face([left,bend,end],shade(tone,.83))
      b.face([right,lip,end],shadeSide)
    }
  }
  b.softenCrown(shell,pt(.5,0,.31),.64)
  if(level===2)b.tube(pt(0,0,.31),pt(.707,0,.33),.029*r,bark,.009*r,3)
}

function conifer(b:Batch,p:XYZ,h:number,habit:Habit,level:Detail,surface?:Surface,spread=1,instanced=false) {
  const flag=habit==='pine', slim=habit==='cedar'
  const tone=choose(b,firs),phase=tau*b.rng()
  const lean=(flag?.245:slim?.018:.047)+b.rng()*.102
  const width=h*spread*(flag?.326:slim?.168:.246)*(.91+.238*b.rng())
  const bend=(flag?-.093:-.061)*b.rng()
  const trunk=stem(b,p,h,lean,bend,level,bark,surface)
  // Leave gaps where a windward branch has snapped. Make the same
  // decision at every resolution, independent of the bark geometry.
  const growth=(i:number)=>.5+.5*Math.sin(i*97.73+phase*8.1)
  const start=(flag?.533:slim?.247:.363)+.105*growth(6)
  const count=flag?17:slim?21:19
  for(let i=0;i<count;i++){
    const f=i/count
    const t=start+(.969-start)*f+.07*(growth(i)-.5)
    const a=phase+i*2.394+.52*growth(i*3)
    const lee=Math.cos(a)
    const strength=growth(7*i+3)
    const scale=(1.09-.768*f*f)*(1+(flag?.403:.159)*lee)
    const r=width*scale*(.622+.502*strength)
    const depth=h*(flag?.108:slim?.192:.151)*(1.-.528*f)*(.741+.59*growth(i*11+2))
    const tint=shade(tone,.72+.289*t+.107*strength)
    if(i<4 && strength<.26 && lee<.3)continue
    // Lift the shoulder above a visible, rising fork. A broken limb
    // along the lower edge gives the crown a wind-cut asymmetry.
    const root=trunk(t-.096)
    const arm=trunk(t)
    spray(b,arm,a,r,depth,.49+.18*growth(i*5+1),tint,instanced&&level===0?'far':level)
    if(level===2 && i%2===0 && f<.85){
      const fork=move(arm,.439*r*lee,-depth*.18,.439*r*Math.sin(a))
      b.tube(root,fork,.009*h,bark,.004*h,3)
      if(i%4===0)spray(b,fork,a+.811,r*.51,depth*.55,.49,tint,'fork')
    }else if(level) {
      b.face([root,move(arm,0,.012*h,0),move(arm,.28*r*lee,-depth*.17,.28*r*Math.sin(a))],bark)
    }
  }
  // Bent, bifurcating leader. The leeward tuft reaches above the crown.
  for(let j=0;j<3;j++) {
    const a=phase+j*2.094
    const tip=trunk(.986-.024*j)
    const joint=trunk(.907)
    b.face([tip,move(joint,.034*h*Math.cos(a),0,.034*h*Math.sin(a)),joint],tone)
    spray(b,tip,a,h*(.064+.011*j),.086*h,.51,shade(tone,1.06),0)
  }
}
export function pine(b:Batch,p:XYZ,h:number,near:boolean,surface?:Surface,spread=1) {
  conifer(b,p,h,'fir',near?2:0,surface,spread)
}

// Attach scalloped crowns to a broad, wind-sheared shoulder, with dark
// returns below the skirt. The sides are staggered to break radial ridges.
function leaves(b:Batch,base:XYZ,r:number,h:number,tone:number,level:Detail,phase=tau*b.rng(),mainCrown=false) {
  const start=b.cursor
  const top=move(base,.167*r,h*.928,.109*r)
  const n=level===2||level===1&&mainCrown?8:level===1?6:5
  const far=mainCrown&&level===0
  const bottom=far?move(base,0,-.08*h,0):base
  const rim:XYZ[]=[], ledge:XYZ[]=[]
  const shadow=shade(tone,.641)
  for(let j=0;j<n;j++){
    const k=far?Math.round(j*8/n):j
    const a=phase+(k+.18*(k%2))*tau/(far?8:n)+(far?.26:0)
    const scale=(.927+.17*Math.sin(k*2.31+phase))*(far?1.14:1)
    const u=Math.cos(a)*r*scale, v=Math.sin(a)*r*scale
    rim.push(move(base,u,h*(.39+.15*Math.sin(k*3.93+phase)),v))
    ledge.push(move(base,.696*u+.146*r-.21*v,h*(.741+.082*Math.cos(phase+j*3.26)),.671*v+.18*u))
  }
  for(let j=0;j<n;j++){
    const k=(j+1)%n, l=rim[j],m=rim[k],a=ledge[j],c=ledge[k]
    const dye=shade(tone,.97+.079*Math.sin(j*2.1)), upper=shade(dye,1.098)
    b.face([l,m,bottom],[tone,tone,shadow])
    if(!level) {
      b.face([l,m,top],[tone,dye,upper])
      continue
    }
    b.face([l,m,c,a],[dye,dye,tone,tone])
    b.face([a,c,top],[tone,upper,upper])
    if(level===1 && j%2 && !mainCrown)continue
    const u=l[0]-base[0],v=l[2]-base[2]
    const peak=move(a,.212*u-.214*v,.026*h,.212*v+.214*u)
    const toe=move(l,.103*u-.308*v,-.156*h,.103*v+.308*u)
    if(level===2 || j%2===0)b.face([a,peak,c],upper)
    b.face([l,peak,toe],[dye,tone,shadow])
    b.face([toe,m,peak],[shadow,dye,tone])
    if(level===2) {
      b.face([a,l,peak],tone)
      b.face([m,c,peak],tone)
      b.face([l,m,toe],shadow)
    }
  }
  b.softenCrown(start,move(base,.04*r,h*.41,0),.76)
}
function groveTree(b:Batch,p:XYZ,h:number,level:Detail) {
  const tone=choose(b,copses),phase=tau*b.rng(), wood=0x625044
  const trunk=stem(b,p,h,.137,.034,level,wood)
  for(let i=0;i<5;i++){
    const angle=phase+i*2.39,u=h*Math.cos(angle),v=h*Math.sin(angle)
    const foot=trunk(.24+.045*i)
    const twig=move(foot,.142*u,.127*h,.142*v)
    const node=move(twig,.06*u,.047*h,.06*v)
    if(level===2) {
      b.tube(foot,twig,h*.014,wood,.008*h,4)
      b.tube(twig,node,h*.008,wood,.004*h,3)
      b.tube(twig,move(twig,-.081*v,h*.149,.081*u),.005*h,wood,0,3)
    }else if(level===1){
      // 简化树冠内部的枝条，给外圈八个叶尖和侧枝上的小树冠留出面数。
      b.face([foot,move(foot,0,h*.037,0),node],wood)
    }
    // 枝位只由树种和枝序决定，避免远近切换时随树皮细分数变化。
    leaves(b,twig,.221*h,(level?.327:.372)*h,shade(tone,.8+i*.044),level,angle,true)
    if(level) leaves(b,node,.156*h,.254*h,tone,level===2?1:0,angle+1.3)
  }
  leaves(b,trunk(.535),h*.27,.457*h,tone,level,phase+.83,true)
}

export function birch(b:Batch,p:XYZ,h:number,near:boolean) {
  groveTree(b,p,h,near?2:1)
}

export function specimen(b:Batch,kind:Habit,level:Detail) {
  if(kind==='birch') groveTree(b,[0,0,0],1,level)
  else conifer(b,[0,0,0],1,kind,level,undefined,1,true)
}

export function gorse(b: Batch,foot: XYZ,h: number,surface?:Surface) {
  const tone=choose(b,scrub), t=tau*b.rng()
  const datum=surface?.(foot[0],foot[2])??foot[1]
  leaves(b,foot,h*.71,h*.97,tone,1)
  for(let i=0;i<3;i++){
    const a=t+2.4*i
    const offset=move(foot,h*.44*Math.cos(a),-.036*h,h*.44*Math.sin(a))
    if(surface)offset[1]+=surface(offset[0],offset[2])-datum
    leaves(b,offset,h*.51,h*(.61+.29*b.rng()),shade(tone,.86+.23*b.rng()),0)
  }
}

export function reeds(b: Batch,[x,y,z]: XYZ,h: number,surface?:Surface) {
  const dye=choose(b,[0x908054,0x887044,0x967c46,0x625431,0x595336])
  const datum=surface?.(x,z)??y
  for (let i=0;i<8;i++) {
    const a=i*2.39,u=h*Math.cos(a),v=h*Math.sin(a)
    const foot:XYZ=[x+.25*u,y-.21*h,z+.25*v],tip=h*(.42+.59*b.rng())
    if(surface)foot[1]+=surface(foot[0],foot[2])-datum
    const joint=move(foot,.17*u+.15*h,tip*.78,.19*v+.07*h)
    const broad=move(joint,.064*v,0,-.064*u)
    b.face([foot,joint,broad],[0x403826,dye,dye])
    b.face([joint,broad,move(joint,.15*u+.35*h,.22*tip,.23*v+.18*h)],shade(dye,1.12))
  }
}
