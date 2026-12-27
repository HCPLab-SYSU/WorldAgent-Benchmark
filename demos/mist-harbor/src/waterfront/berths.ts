import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'

const tar=0x28272a, spar=0x694c39, rope=0x92795a, chain=0x423939
const brass=0xbc8240, cream=0xe0c79b, enamel=0x375552, rust=0x8a4033

/** A fender is a hollow, salt-worn casing with visible sidewalls. The two
 * ends of its sling return to the head of the same pile. */
function fender(b:Batch,x:number,y:number,z:number,r:number,top:number) {
  const rim=(i:number,k:number,d:number):XYZ=>{
    const a=i*Math.PI/6
    return [x+Math.cos(a)*r*k,y+Math.sin(a)*r*k,z+d]
  }
  for(let i=0;i<12;i++){
    const j=i+1
    b.face([rim(i,.59,.129),rim(i,1,.083),rim(j,1,.083),rim(j,.59,.129)],
      [0x232127,0x343238,0x393739,0x25232a])
    b.face([rim(i,1,.083),rim(i,1,-.105),rim(j,1,-.105),rim(j,1,.083)],0x201f23)
    b.face([rim(i,.59,-.12),rim(i,.59,.129),rim(j,.59,.129),rim(j,.59,-.12)],0x16191d)
    b.face([rim(i,.59,-.12),rim(i,1,-.105),rim(j,1,-.105),rim(j,.59,-.12)],tar)
  }
  for(const s of [-1,1]){
    b.beam([x+s*.109,top,z-.33],[x+s*.107,y+r*.51,z+.167],.043,rope)
    b.beam([x+s*.107,y+r*.51,z+.167],[x+s*.121,y+r*.51,z-.19],.04,rope)
  }
}

// A short, hand-cranked gin pole set against the outboard edge. Its hook
// stops above the vacant apron between the end of the ramp and the trawler.
function gin(b:Batch,height:number,reach:number,colour:number) {
  const tip:XYZ=[-.082,height,0], heel:XYZ=[.13,1.01,.071]
  const jib:XYZ=[reach,height-.948,.071]
  b.box(0,.064,0,.976,.128,.819,tar)
  b.tube([0,0,0],[0,.947,0],.33,colour,.242,8)
  b.tube([0,.946,0],tip,.214,spar,.127,7)
  for(const [h,r] of [[.243,.349],[.773,.284],[1.122,.224],[height-.452,.153],[height-.14,.153]])
    b.tube([-.082*h/height,h,0],[-.082*h/height,h+.155,0],r,tar,r,7)
  b.beam(heel,jib,.204,colour)
  for(const side of [-1,1]) {
    const z=side*.169
    b.beam([-.045,height-.23,z],[reach,height-.857,z],.041,chain)
    b.beam([-.037,1.87,z],[-.305,.066,side*.83],.125,spar)
    b.beam([-.08,height-.44,z],[-.438,.081,side*1.316],.037,tar)
    b.box(-.438,.077,side*1.316,.183,.155,.149,tar)
    b.beam([reach+.081*side,height-.95,.071],[reach+.049*side,height-2.591,.071],.034,tar)
  }
  b.tube([reach,height-.963,-.21],[reach,height-.963,.267],.221,tar,.221,9)
  b.tube([reach,height-2.419,.071],[reach,height-2.767,.071],.146,brass,.091,7)
  const hook:XYZ[]=[[0,0,0],[0,-.18,0],[.09,-.27,0],[.21,-.21,0],[.233,-.115,0]]
  b.at(reach,height-2.705,.071,.46,()=>hook.slice(1).forEach((p,i)=>b.beam(hook[i],p,.045,tar)))
  b.tube([-.278,1.494,-.357],[-.278,1.494,.339],.246,chain,.246,8)
  for(const z of [-.318,.303])
    b.tube([-.278,1.494,z],[-.278,1.494,z+.066],.311,colour,.311,9)
  b.beam([-.278,1.494,-.377],[-.591,1.621,-.377],.054,tar)
  b.beam([-.591,1.621,-.377],[-.591,1.621,-.571],.061,brass)
  b.beam([-.34,1.671,0],[-.08,height-.13,0],.03,rope)
}

/** The auction pier is recognisable by a two-tailed pennant and oil lamp. */
function saleMast(b:Batch) {
  b.tube([0,-.21,0],[0,6.84,0],.152,spar,.072,7)
  for(const h of [.35,.99,4.91,6.14]) b.tube([0,h,0],[0,h+.176,0],h<2?.163:.117,tar)
  b.beam([-1.116,5.23,0],[1.273,5.23,0],.106,spar)
  for(const side of [-1,1]) {
    b.beam([0,6.36,0],[1.074*side,5.23,0],.029,chain)
    b.beam([0,5.05,0],[2.01*side,.059,0],.032,chain)
    b.box(side*2.01,.064,0,.195,.132,.183,tar)
  }
  b.beam([1.113,5.227,0],[1.113,4.61,0],.035,tar)
  b.tube([1.113,4.628,0],[1.113,4.714,0],.266,tar,.092,7)
  b.tube([1.113,4.279,0],[1.113,4.628,0],.134,0xffc068,.166,7,1.37)
  b.tube([1.113,4.225,0],[1.113,4.29,0],.173,tar,.173,7)
  b.at(0,6.738,0,-1.197,()=>{
    b.face([[0,0,0],[.522,-.02,.135],[.57,-.667,.157],[0,-.737,0]],cream)
    b.face([[.522,-.02,.135],[1.29,-.192,-.018],[1.24,-.806,-.038],[.57,-.667,.157]],rust)
    b.face([[1.29,-.192,-.018],[2.05,-.109,-.089],[1.53,-.454,-.112],[1.24,-.806,-.038]],0xb25132)
    b.face([[1.24,-.806,-.038],[1.53,-.454,-.112],[2.17,-.751,-.069]],rust)
  })
}

function draining(b:Batch){
  for(const x of [-2.27,2.27]) {
    b.tube([x,-.43,0],[x,2.81,0],.109,spar,.08,6)
    b.tube([x,2.51,0],[x,2.67,0],.099,rope,.097,6)
  }
  const corner=(i:number,j:number):XYZ=>{
    const t=i/16,sag=4*t*(1-t)
    return [(t-.5)*4.54,2.58-.46*sag-j*(.237+.059*sag),.027*j+.126*Math.sin(i*1.62)*sag]
  }
  for(let i=0;i<16;i++) {
    b.beam(corner(i,0),corner(i+1,0),.043,rope)
    b.beam(corner(i,6),corner(i+1,6),.042,chain)
    if(i%2===1){
      const [x,y,z]=corner(i,0)
      b.tube([x,y-.191,z],[x,y+.048,z],.073,i%4===1?0xad6038:cream,.087,5)
    }
    for(let j=0;j<6;j++){
      const a=corner(i,j),d=corner(i+1,j),e=corner(i,j+1),f=corner(i+1,j+1)
      if(i===0||i===15)b.face([a,d,f,e],0x48514a)
      else{
        b.beam(a,f,.022,chain)
        b.beam(d,e,.022,chain)
      }
    }
  }
}

/** Local +x points seawards, +z across the finger. Select fittings by pier
 * to preserve open water between the two auction berths and the ferry. */
export function berth(b:Batch,id:number,r:number,len:number,lip:number,level:number,pairs:number){
  const step=(len-lip-.247)/pairs
  for(const side of [-1,1]) {
    const count=1+((id+(side>0?0:1))%3)
    for(let i=0;i<count;i++){
      if(id===0 && i>0)continue
      const x=len-.247-i*step,z=side*(r-.167)
      const h=level+1.04+.37*Math.sin(1.27*id+i*4+side)
      b.tube([x,level-.358,z],[x,h,z],.176,spar,.153,7)
      b.tube([x,h-.278,z],[x,h-.168,z],.168,chain,.17,7)
      b.tube([x,h-.044,z],[x,h+.014,z],.154,shade(rope,1.18),.159,7)
      if(!i && id%3!==2)b.tube([x,h-.157,z],[x,h-.047,z],.16,cream,.158,7)
      if((id+i+side)%3===0 || (i===0 && side>0))
        b.at(x,level,z,side<0?Math.PI:0,()=>fender(b,0,-.47,.347,.425,h-level-.214))
    }
  }
  if(id===1||id===5||id===7) {
    const large=id===5
    b.at(large?14.17:13.42,level,(r-.535)*(large?-1:1),large?1.721:-1.433,
      ()=>gin(b,large?6.75:5.55,large?3.88:3.21,large?rust:enamel))
  }
  if(id===3)b.at(14.14,level,r-.375,0,()=>saleMast(b))
  if(id===2||id===6)b.at(id===2?11.65:12.36,level,-r+.174,0,()=>draining(b))
  if(id===3 || id===4 || id===5 || id===9) {
    b.at(len-.192,level,0,Math.PI/2,()=>{
      b.box(0,-.189,0,2*r,.414,.305,spar)
      b.box(0,-.67,0,2*r-.129,.225,.26,chain)
      for(const sign of [-1,1]) {
        b.box(sign*(r-.267),-.624,0,.168,1.42,.21,tar)
        const x=sign*.452*r
        b.box(x,-.038,0,.402,.134,.262,tar)
        fender(b,x,-.618,.298,.483,-.027)
      }
    })
  }
}
