import { Bone, Color, Group, MathUtils, SkinnedMesh, type Scene } from 'three'
import { part, type Models } from '../assets.ts'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { footing } from './footing.ts'
import { greeting } from './greeting.ts'
import type { WalkingSurface } from './surface.ts'

const leather=0x67402b, edge=0x412b26, brass=0xd39c54, canvas=0x596959, wool=0x973c32

// The crew GLB stores linear pigments, with the creases and wear baked
// into their value. Dye the blue wool only, preserving that modelling.
function oilskin(mesh:SkinnedMesh) {
  mesh.geometry=mesh.geometry.clone()
  const colors=mesh.geometry.getAttribute('color')
  const position=mesh.geometry.getAttribute('position')
  const ochre=new Color(0xeda833), storm=new Color(0xb27222), lining=new Color(0x493831)
  const jeans=new Color(0x333f48)
  for(let i=0;i<colors.count;i++) {
    const y=position.getY(i), g=colors.getY(i), b=colors.getZ(i), r=colors.getX(i)
    if(y>.78 && y<1.6 && b>g*1.08 && g>r*1.04) {
      const main=b>g*1.25 && g>.031
      const dye=main ? (y<.854?storm:ochre) : lining
      const value=main?g/.084:Math.min(g/.027,1.27)
      colors.setXYZ(i,dye.r*value,dye.g*value,dye.b*value)
    } else if(y>.18 && y<.98 && r>g*1.19 && r<g*1.45 && b>g*.69&&b<g*.91) {
      colors.setXYZ(i,jeans.r*g/.05,jeans.g*g/.05,jeans.b*g/.05)
    }
  }
}

// Section lofted in the visitor's bind pose, +Y up, +Z forward.
type Section=[y:number,width:number,depth:number,z:number,x?:number]
function loft(b:Batch,sections:Section[],dye:number,n:number,boxy=false) {
  let last:XYZ[]=[]
  const axis=(f:number)=>boxy?Math.sign(f)*Math.abs(f)**.45:f
  for(const [y,w,d,z,x=0] of sections) {
    const ring:XYZ[]=Array.from({length:n},(_,i)=>{
      const a=(i+.5)*Math.PI*2/n
      return [x+w*axis(Math.cos(a)),y,z+d*axis(Math.sin(a))]
    })
    if(!last.length)b.face(ring,shade(dye,.67))
    else for(let i=0;i<n;i++) {
      const j=(i+1)%n
      const tint=shade(dye,.944+.095*b.rng())
      b.face([last[i],ring[i],ring[j],last[j]],[shade(tint,.88),tint,tint,shade(tint,.93)])
    }
    last=ring
  }
  b.face(last.reverse(),dye)
}

function cap(b:Batch) {
  loft(b,[[1.678,.103,.136,.005],[1.736,.107,.138,-.002],[1.779,.094,.114,-.018],
    [1.812,.069,.079,-.043,.003],[1.827,.035,.039,-.063,.008]],wool,14)
  loft(b,[[1.665,.103,.132,.006],[1.674,.111,.142,.006],[1.716,.113,.143,.005],
    [1.723,.107,.138,.005]],0xb64b34,18)
  for(let i=0;i<36;i++){
    const a=i*Math.PI/18
    b.tube([.109*Math.cos(a),1.675,.006+.141*Math.sin(a)],
      [.111*Math.cos(a),1.712,.005+.142*Math.sin(a)],.0025,0x95392b,.002,3)
  }
  b.box(-.046,1.696,-.125,.035,.028,.006,0xd6bf89,0,.42)
  b.box(-.046,1.696,-.129,.014,.008,.006,edge,0,.42)
}

function satchel(b:Batch) {
  // Broad leather shoulder harness, buckles and two return straps.
  for (const s of [-1,1]) {
    const path:XYZ[]=[[.096*s,1.332,-.17],[.127*s,1.42,-.107],[.137*s,1.482,-.051],
      [.136*s,1.483,.041],[.119*s,1.428,.097],[.105*s,1.327,.145],[.099*s,1.204,.137],[.138*s,1.13,.064]]
    for(let i=1;i<path.length;i++)b.beam(path[i-1],path[i],.034,leather)
    b.box(.106*s,1.302,.158,.043,.033,.016,brass)
    b.box(.106*s,1.302,.168,.021,.015,.004,edge)
  }
  loft(b,[[.998,.123,.06,-.21],[1.022,.151,.08,-.211],[1.188,.158,.089,-.212],
    [1.311,.152,.085,-.209],[1.35,.13,.069,-.205]],canvas,12,true)
  loft(b,[[1.006,.127,.071,-.21],[1.025,.154,.084,-.211],[1.061,.156,.085,-.211]],leather,12,true)
  loft(b,[[1.204,.156,.09,-.221],[1.309,.162,.094,-.213],[1.357,.146,.085,-.205],
    [1.37,.119,.073,-.201]],0x835039,12,true)
  b.box(0,1.202,-.309,.254,.013,.009,edge)
  b.box(0,1.133,-.309,.177,.117,.063,0x48584b)
  b.box(0,1.168,-.346,.188,.046,.017,0x936144,.098)
  b.box(0,1.137,-.352,.023,.061,.014,leather)
  b.tube([0,1.127,-.359],[0,1.127,-.364],.007,brass,.007,7)
  for(const s of [-1,1]){
    const x=.111*s
    b.beam([x,1.069,-.294],[x,1.317,-.312],.019,edge)
    b.box(x,1.225,-.325,.031,.037,.015,brass)
    b.box(x,1.225,-.334,.017,.022,.004,edge)
    b.box(x,1.226,-.338,.005,.019,.004,brass)
  }
  // Rolled striped blanket with a cut edge on each open end.
  const seam=(x:number):XYZ=>[x,1.404+x*.062,-.217]
  b.tube(seam(-.203),seam(.203),.069,0x769499,.069,12)
  for (const s of [-1,1]) {
    b.tube(seam(.177*s),seam(.191*s),.07,0xdad2af,.07,12)
    b.tube(seam(.084*s),seam(.108*s),.076,leather,.076,12)
    b.beam([.098*s,1.407,-.291],[.112*s,1.302,-.305],.018,edge)
    b.box(.098*s,1.375,-.302,.028,.017,.01,brass)
    for(const [k,r] of [.06,.045,.036,.022].entries())
      b.tube(seam((.203+k*.001)*s),seam((.204+k*.001)*s),r,k%2?0x94a9a6:0x465d62,r,12)
  }
  // Brass clasp on the envelope flap and a leather map tube at the hip.
  b.tube([0,1.267,-.307],[0,1.267,-.32],.033,brass,.03,10)
  b.tube([0,1.267,-.32],[0,1.267,-.323],.023,edge,.023,10)
  for(let i=0;i<4;i++){
    const ray=(a:number,r:number):XYZ=>[r*Math.sin(a),1.267+r*Math.cos(a),-.325]
    const theta=i*Math.PI/2+.4
    b.face([ray(theta,.026),ray(theta+.785,.007),ray(theta-.785,.007)],i===0?0xcc5032:0xffdea2)
  }
  for(const s of [-1,1]){
    b.beam([.034*s,1.229,-.316],[.084*s,1.229,-.316],.003,0xba8854)
    b.beam([.034*s,1.303,-.316],[.084*s,1.303,-.316],.003,0xba8854)
  }
  b.tube([.156,1.026,-.255],[.188,1.317,-.237],.036,edge,.041,9)
  b.tube([.187,1.301,-.238],[.191,1.332,-.236],.044,brass,.044,9)
  b.tube([.16,1.044,-.254],[.161,1.06,-.253],.038,brass,.038,9)
}

export function createVisitor(scene:Scene,assets:Models,support:WalkingSurface['support']) {
  const body=new Group()
  body.name='Harbor visitor'
  const rig=assets.actor('father')
  // The original crew faces +X; keep the outer group on the public +Z axis.
  rig.body.rotation.y=-Math.PI/2
  body.add(rig.body)
  body.updateMatrixWorld(true)
  rig.body.traverse(o=>{if(o instanceof SkinnedMesh)oilskin(o)})
  function attach(joint:string,draw:(b:Batch)=>void) {
    const bone=part(rig.body,joint), b=new Batch(3901)
    draw(b)
    const mesh=b.mesh('Visitor · '+joint)
    mesh.geometry.applyMatrix4(bone.matrixWorld.clone().invert())
    bone.add(mesh)
  }
  attach('Head',cap)
  attach('Chest',satchel)
  const hello=greeting(body,rig.body)
  body.scale.setScalar(.96)
  const plant=footing(body,rig.body,support)
  body.visible=false
  scene.add(body)
  // 独立保存采样姿势和切换时的起点。混合器会跳过重复关键帧，不能让
  // 上一帧的坡地修正或转身姿势累加到下一帧的骨架上。
  const bones:Bone[]=[]
  rig.body.traverse(o=>{if(o instanceof Bone)bones.push(o)})
  const joints=bones.map(b=>({b,p:b.position.clone(),q:b.quaternion.clone(),
    start:b.position.clone(),rotation:b.quaternion.clone(),rawP:b.position.clone(),rawQ:b.quaternion.clone()}))
  let moving=false,elapsed=0,runMix=0
  function pose(gait:'Idle'|'Walk'|'Run',phase:number,dt:number,reset:boolean,realDt=dt) {
    const wasMoving=moving
    moving=gait!=='Idle'
    const change=moving!==wasMoving
    if(change||reset)elapsed=reset?.16:0
    for(const {b,p,q,start,rotation,rawP,rawQ} of joints){
      if(change&&!reset){
        start.copy(p)
        rotation.copy(q)
      }
      b.position.copy(rawP)
      b.quaternion.copy(rawQ)
    }
    // 旅人空手站立，使用船长直立的待机姿势。切换走跑时两段动画按同一
    // 步幅进度继续播放，避免把脚或手冻结在按下 Shift 那一帧的位置上。
    if(!moving)rig.animate('Idle_skipper',phase)
    else{
      const run=gait==='Run'
      runMix=change||reset?Number(run):MathUtils.clamp(runMix+(run?dt:-dt)/.18,0,1)
      if(runMix===Number(run))rig.animate(gait,phase)
      else{
        const stride=run?phase/.7:phase
        rig.animate('Walk',stride,0,{name:'Run',t:stride*.7,weight:MathUtils.smoothstep(runMix,0,1)})
      }
    }
    elapsed+=dt
    const weight=MathUtils.smoothstep(elapsed,0,gait==='Idle'?.16:.12)
    for(const {b,p,q,start,rotation,rawP,rawQ} of joints){
      rawP.copy(b.position)
      rawQ.copy(b.quaternion)
      if(weight<1){
        b.position.lerp(start,1-weight)
        b.quaternion.slerp(rotation,1-weight)
      }
      p.copy(b.position)
      q.copy(b.quaternion)
    }
    // 招呼只叠加到当前帧，不写回步态切换的缓存。
    if(reset)hello.reset()
    else hello.apply(realDt,gait==='Run')
    plant(dt,reset)
  }
  return {body,pose,hello}
}
