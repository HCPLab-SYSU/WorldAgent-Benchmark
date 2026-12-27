/**
 * Stone tracery, sash windows, lanterns and porch joinery. All exterior
 * elevations are drawn in local coordinates with +Z looking out, sill at y=0.
 */
import {BufferGeometry, Float32BufferAttribute} from 'three'
import {Bench, brass, bronze, cos, ebony, frost, gold, half, ink, iron, lantern, pi, sin, snow, stain, tex, TWO, wood} from './workshop'
import type {Finish, Vec} from './workshop'

export const stone=0xd5bd9c, trim=0xf5e0bd, chiselled=0xaa8f79, recess=0x423437
export const copper=0x427475, slate=0x293950, patina=0x739c8f
export const oakDoor=0x452233
export const brick=(u:number,v:number)=>tex(13,0xc98673,u/2.35,v/2.05)
export const masonry=(u:number,v:number)=>tex(13,0xf5dec8,u/3.2,v/2.63)
const pair=[-1,1]

/** Radial wedge with depth and bevel-free corners; top half arches start at a=0. */
function wedge(b:Bench,x:number,y:number,z:number,ri:number,ro:number,t:number,a:number,d:number,col:Finish) {
  const p=(r:number,ang:number,depth:number):Vec=>[x+r*cos(ang),y+r*sin(ang),depth]
  const v0=p(ri,a,z),v1=p(ro,a,z),v2=p(ro,d,z),v3=p(ri,d,z)
  const w0=p(ri,a,z-t),w1=p(ro,a,z-t),w2=p(ro,d,z-t),w3=p(ri,d,z-t)
  b.face(v0,v1,v2,v3,col)
  b.face(w0,v0,v3,w3,recess)
  b.face(w1,w2,v2,v1,col)
  b.face(w0,w1,v1,v0,chiselled)
  b.face(w2,w3,v3,v2,chiselled)
}
export function arch(b:Bench,x:number,y:number,z:number,r:number,width:number,thickness:number,count=13) {
  for(let i=0;i<count;i++) {
    const t=i*pi/count,d=pi/count,centre=(i*2+1===count)
    wedge(b,x,y,z+(centre?.062:0),r-(centre?.075:0),r+width+(centre?.075:0),thickness,t+.005,t+d-.005,centre?trim:i%2?0xdac4a8:stone)
  }
}
export function peaked(b:Bench,x:number,y:number,z:number,w:number,h:number,thickness:number,depth:number,col:Finish) {
  const a=Math.atan2(h,w/2),span=Math.hypot(w/2,h)
  for(const s of pair) b.box(x+s*w/4,y+h*.5,z,span+thickness*.42,thickness,depth,col,0,0,-s*a)
}
export function crest(b:Bench,x:number,y:number,z:number,r:number,kind:'rose'|'plaque'='rose'){
  const rose=kind==='rose'
  b.cyl(x,y,z,r,.07,recess,r,24,half)
  b.disk(x,y,z+.041,r*.91,rose?stain:copper,0,32)
  b.ring(x,y,z+.035,r*.95,r*.063,rose?stone:gold,0,24)
  b.ring(x,y,z+.074,r*.82,r*.025,brass,0,24)
  for(let i=0;i<8;i++) {
    const a=i*pi*.25
    b.box(x+cos(a)*r*.5,y+sin(a)*r*.5,z+.075,r*.69,r*.037,.042,rose?ebony:gold,0,0,a)
    b.box(x+cos(a)*r*.62,y+sin(a)*r*.62,z+.092,r*.155,r*.155,.057,rose?gold:brass,0,0,a+pi/4)
  }
  b.cyl(x,y,z+.085,r*.2,.095,gold,r*.17,12,half)
}

export function wallLight(b:Bench,x:number,y:number,z:number,glow=true){
  b.group(x,y,z,0,()=>{
    b.box(0,-.24,0,.13,.49,.1,ink)
    b.cable([[0,-.15,.025],[0,-.42,.16],[0,-.36,.29],[0,-.24,.32]],.03,ink,5)
    b.box(0,-.23,.32,.36,.07,.36,ink)
    b.box(0,0,.32,.272,.42,.272,lantern)
    for(const i of pair)for(const j of pair)b.box(.132*i,0,.32+.132*j,.022,.44,.022,bronze)
    b.box(0,.209,.32,.38,.044,.38,ink)
    b.group(0,.29,.32,pi/4,()=>b.cyl(0,0,0,.292,.149,copper,.04,4))
    for(const k of pair) {
      b.box(0,k*.155,.46,.273,.018,.019,bronze)
      b.box(k*.14,.155,.32,.019,.018,.273,bronze)
    }
    b.box(0,.225,.32,.394,.021,.394,bronze)
    b.orb(0,.401,.32,.048,.062,.048,gold,8)
    if(glow)b.light('bulb',0,.01,.4,1.94,.24)
  })
}

export function lightwell(b:Bench,w:number,h:number,n=3,rows=4,pane:Finish=frost,frame:Finish=ebony) {
  b.panel(0,h/2,.005,w,h,pane)
  for(let i=0;i<=n;i++) {
    const wide=i===0||i===n
    b.box((i/n-.5)*w,h/2,.044,wide?.066:.034,h+.045,.087,frame)
  }
  for(let j=0;j<=rows;j++){
    const wide=j===0||j===rows||j===rows-1
    b.box(0,j/rows*h,.049,w,wide?.064:.03,.085,frame)
  }
}

// 扇窗整片展开，玻璃纹样和天空明暗不会在每根铅条处重新起算。
function fanlight(){
  const g=new BufferGeometry(),p=[0,0,0],uv=[.5,.5],idx:number[]=[]
  for(let i=0;i<=16;i++){
    const a=pi*i/16
    p.push(cos(a),sin(a),0)
    uv.push(.5+.5*cos(a),.5+.5*sin(a))
    if(i)idx.push(0,i,i+1)
  }
  g.setAttribute('position',new Float32BufferAttribute(p,3))
  g.setAttribute('uv',new Float32BufferAttribute(uv,2))
  g.setIndex(idx)
  g.computeVertexNormals()
  return g
}
const halfPane=fanlight()

/** A divided-light casement. A fanlight adds a different rhythm to the lower floor. */
export function sash(b:Bench,x:number,sill:number,z:number,w:number,h:number,kind:'arch'|'jamb'|'utility'|'shutters'='jamb',pane:Finish=frost) {
  b.group(x,sill,z,0,()=>{
    const arched=kind==='arch',util=kind==='utility'
    const r=w*.5, rise=arched?h-r:h
    b.box(0,rise*.5,.024,w+.19,rise+.16,.054,recess)
    b.group(0,0,.07,0,()=>lightwell(b,w,rise,w>1.3?4:3,rise>1.78?4:3,pane))
    for(const s of pair){
      b.box(s*(r+.097),rise/2,.115,.14,rise+.16,.228,stone)
      b.box(s*(r+.058),rise/2,.233,.047,rise+.11,.06,trim)
    }
    if(arched){
      b.ring(0,rise,.153,r,.059,ebony,0,16,pi)
      b.add(halfPane,0,rise,.077,r,r,1,pane)
      for(let j=1;j<4;j++) {
        const mid=j*pi/4
        b.box(.5*r*cos(mid),rise+.5*r*sin(mid),.129,r,.039,.035,ebony,0,0,mid)
      }
      b.ring(0,rise,.15,r*.39,.024,ebony,0,12,pi)
      b.box(0,rise,.187,w+.48,.12,.237,stone)
      b.box(0,rise+.043,.253,w+.55,.052,.128,trim)
      arch(b,0,rise,.240,r+.056,.149,.212,11)
    }else{
      b.box(0,h+.1,.142,w+.40,.18,.269,stone)
      b.box(0,h+.201,.162,w+.48,.067,.304,trim)
      b.box(0,h+.249,.18,w+.5,.051,.30,snow)
      if(!util)b.box(0,h+.084,.286,.213,.21,.079,trim)
    }
    b.box(0,-.085,.146,w+.59,.124,.378,stone)
    b.box(0,-.009,.185,w+.61,.056,.413,snow)
    if(!util){
      for(const s of pair) b.box(s*(r-.052),-.21,.134,.19,.19,.217,chiselled,0,-.25)
      if(w>1.25) {
        b.box(0,rise/2,.128,.077,rise+.08,.128,stone)
        b.box(0,rise/2,.186,.022,rise+.08,.03,trim)
      }
    }
    if(kind==='shutters'){
      for(const s of pair) {
        const ox=s*(r+.413)
        b.box(ox,h/2,.11,.418,h,.131,copper)
        for(let i=1;i<9;i++)b.box(ox,i*h/9,.178,.349,.07,.035,patina,0,-.34)
        for(const y of [.14,h-.14])b.box(ox,y,.19,.358,.075,.033,iron)
      }
    }
  })
}
function leaf(b:Bench,w:number,h:number,s:number){
  b.group(w*s,0,0,s*1.34,()=>{
    const x=-s*w*.5
    b.box(x,h/2,0,w,h,.101,wood(0x763f30))
    for(const side of pair){
      // 外风门采用铅条镶玻璃与下护板，和内层雕花实木大门区分。
      const W=w*.747,H=h-1.486,y=1.282+H/2
      b.box(x,.589,.064*side,W,.823,.033,oakDoor)
      b.box(x,.125,.061*side,w-.068,.146,.025,bronze)
      b.panel(x,y,.054*side,W,H,stain,side<0?pi:0)
      for(const k of pair){
        b.box(x+k*W/2,.59,.086*side,.053,.872,.051,wood())
        b.box(x,.59+k*.417,.086*side,W,.056,.05,wood())
        b.box(x+k*W/2,y,.078*side,.067,H+.061,.061,ebony)
        b.box(x,y+k*H/2,.078*side,W,.073,.061,ebony)
        b.box(x,y+k*H/4,.071*side,W,.019,.027,bronze)
      }
      b.box(x,y,.073*side,.03,H,.036,bronze)
      b.box(x,.59,.092*side,.174,.174,.035,bronze,0,0,pi/4)
      const grip=x-s*w*.32
      b.box(grip,1.115,side*.116,.096,.279,.021,bronze)
      b.orb(grip,1.163,.153*side,.057,.057,.052,gold,8)
      b.box(grip,1.04,side*.131,.018,.041,.017,ink)
    }
    for(const y of [.28,h*.5,h-.28]){
      b.cyl(0,y,0,.036,.208,bronze,.036,8)
      b.box(-s*.1,y,.057,.207,.068,.029,iron)
    }
  })
}

export function entrance(b:Bench,x:number,y:number,z:number,w:number,h:number,formal:boolean){
  b.group(x,y,z,0,()=>{
    const r=w/2
    // Door leaves hinge outward; the centre remains clear for every character.
    for(const s of pair){
      b.box(s*(r+.09),h*.5,.068,.177,h,.48,ebony)
      leaf(b,r,h-.06,s)
      const px=s*(r+.32)
      b.box(px,h*.5,.177,.458,h,.36,stone)
      for(const o of [-.09,0,.09]) b.box(px+o,h*.5,.371,.04,h-.36,.062,trim)
      for(const edge of [.18,h-.18]){
        b.box(px,edge,.258,.568,.272,.428,chiselled)
        b.box(px,edge+.149,.262,.6,.067,.454,trim)
      }
      if(formal){
        const a=s*(r+.68)
        wallLight(b,a,2.227,1.383)
        b.box(a,.279,1.193,.619,.56,.611,masonry(.6,.54))
        b.box(a,.592,1.193,.697,.10,.694,trim)
        b.cyl(a,h*.49+.18,1.193,.212,h-.744,stone,.188,12)
        // 柱头的线脚与短檐托共同承住阳台，托座收进柱础的投影范围。
        b.turn(a,h,1.193,[[-.43,.195],[-.39,.216],[-.362,.216],[-.31,.199],[-.237,.229],[-.166,.233]],trim,12)
        b.cyl(a,h-.35,1.193,.219,.024,chiselled,.219,12)
        b.turn(a,.625,1.193,[[0,.295],[.049,.287],[.103,.24],[.162,.223],[.184,.21]],stone,12)
        b.box(a,h+.082,1.342,.409,.167,.643,trim)
        for(const [hi,radius] of [[.7,.26],[h-.207,.218],[h-.09,.257]]) b.cyl(a,hi,1.193,radius,.099,trim,radius,16)
        b.box(a,h,1.193,.54,.18,.545,stone)
      }else wallLight(b,s*(r+.88),2.227,.19)
    }
    b.box(0,h+.112,.147,w+1.097,.238,.415,trim)
    const d=formal?1.7:.64
    b.box(0,h+.241,d/2,w+2.41,.159,d,stone)
    b.box(0,h+.344,d/2,w+2.54,.071,d+.119,chiselled)
    b.box(0,h+.44,d/2,w+2.634,.119,d+.2,trim)
    if(formal){
      b.box(0,h+.378,d+.083,w+2.586,.038,.051,copper)
      b.box(0,h+.4,d+.103,w+2.583,.013,.023,bronze)
      for(const s of pair){
        b.box(s*(r+1.265),h+.378,d*.5,.051,.038,d+.147,copper)
        b.box(s*(r+1.283),h+.4,d*.5,.023,.013,d+.166,bronze)
      }
    }
    b.box(0,h+.525,d/2,w+2.673,.076,d+.219,snow)
    for(let i=-7;i<=7;i++)b.box((w+2.2)*i/15,h+.175,d,.11,.156,.121,trim)
    b.box(0,h+.099,d+.01,.46,.387,.152,chiselled)
    crest(b,0,h+.115,d+.108,.207,'plaque')
    b.box(0,-.13,.455,w+1.39,.248,d+1.24,masonry(w+1,1.5))
    // 门廊底面设嵌板，门槛用带铜防滑条的青石，保持原有落脚高度。
    const depth=formal?2.02:1.22, middle=depth/2-.036
    b.box(0,-.018,middle,w+.27,.045,depth,0x57545a)
    for(const side of pair){
      b.box(side*(r+.062),.006,middle,.104,.005,depth-.031,chiselled)
      b.box(side*(r-.05),.005,middle,.032,.007,depth-.051,bronze)
    }
    for(const f of [.034,.079])b.box(0,.006,depth-.036-f,w-.122,.006,.021,brass)
    for(const i of [-1,0,1]){
      const wide=w*.281
      b.box(i*wide,-.003,middle-.045,wide-.013,.021,depth-.21,tex(13,0x9e9aa0,.59,.92))
      if(formal){
        b.box(i*wide,h+.155,d*.588,wide-.063,.037,d*.701,chiselled)
        b.box(i*wide,h+.138,d*.588,wide-.14,.042,d*.639,stone)
      }
    }
  })
}

export function gallery(b:Bench,w:number,h:number,depth:number,count:number) {
  const rail=(x:number,z:number,yaw:number,width:number,n:number)=>{
    b.group(x,h,z,yaw,()=>{
      b.box(0,.04,0,width,.078,.158,stone)
      b.box(0,.846,0,width,.095,.142,iron)
      b.box(0,.916,0,width+.04,.054,.172,snow)
      // 上下扁铁扣住菱形饰条的端点，并给角柱留出榫位。
      for(const y of [.215,.673])b.box(0,y,0,width,.031,.054,copper)
      for(let i=0;i<=n;i++){
        const p=width*(i/n-.5)
        if(i%3===0){
          b.box(p,.46,0,.105,.82,.11,copper)
          for(const y of [.131,.751]) b.box(p,y,0,.132,.061,.134,bronze)
          b.orb(p,.975,0,.095,.112,.095,brass,9)
        }else b.box(p,.46,0,.039,.792,.038,ink)
        if(i<n){
          const cx=p+.5*width/n
          const dx=width/n*.5
          for(const s of pair)b.box(cx+s*dx*.5,.444,0,.037,Math.hypot(.458,dx),.044,bronze,0,0,s*Math.atan2(dx,.458))
          b.box(cx,.673,0,.056,.056,.071,gold,0,0,pi/4)
        }
      }
    })
  }
  rail(0,depth,0,w,count)
  for(const s of pair)rail(s*w*.5,depth*.5,s*half,depth,6)
}

export function drainpipe(b:Bench,x:number,y:number,z:number,height:number) {
  b.cyl(x,y+height*.5+.022,z,.076,height-.58,copper,.076,10)
  const knots=Math.max(2,Math.round(height/1.27))
  for(let i=0;i<knots;i++) {
    const t=y+(i+.42)*height/knots
    b.cyl(x,t,z,.094,.072,bronze,.094,10)
    b.box(x,t,z-.15,.038,.05,.35,iron)
  }
  b.cyl(x,y+height-.269,z,.076,.224,patina,.142,12)
  b.cyl(x,y+height-.177,z,.147,.067,copper,.147,12)
  b.cable([[x,y+.364,z],[x,y+.264,z+.023],[x,y+.172,z+.11],[x,y+.137,z+.247]],.077,copper,6)
  b.cyl(x,y+.137,z+.246,.089,.061,bronze,.089,10,half)
  b.disk(x,y+.137,z+.279,.064,ink,0,10)
}


