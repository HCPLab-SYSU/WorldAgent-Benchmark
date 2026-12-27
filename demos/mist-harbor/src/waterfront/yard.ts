import { ResidentBatch } from '../life/residentMotion.ts'
import type { XYZ } from '../atlas.ts'
import { Batch } from '../paint.ts'
import { bin, creel } from '../life/goods.ts'
import { resident } from '../life/residents.ts'

const shadow=0x2c2c2e, steel=0x434443, plated=0x67564b, green=0x4b5752, oxide=0x77412f
const oak=0x77553e, seam=0x423731, line=0x544537, ochre=0x956b3e

/** Four splayed legs support the slewing ring. The cab, ballast and stayed
 * boom swivel together while the hoist cable hangs vertically from the head. */
function crane(b:Batch,reach:number,rise:number,jibAngle:number,pigment:number) {
  const deck=5.77
  b.box(0,-.211,0,4.603,.57,4.317,0x675e51)
  for(const sign of [-1,1]) {
    const a=1.76*sign
    b.box(a,.156,0,.449,.332,3.838,0x605348)
    for(const side of [-1,1]) {
      b.box(a,.373,side*1.598,.818,.491,.77,shadow)
      b.beam([a,.344,side*1.598],[.773*sign,deck,.723*side],.358,steel)
      b.beam([a,.803,side*1.598],[-1.06*sign,4.087,.961*side],.122,pigment)
      b.beam([1.674*sign,.892,side*1.49],[.926*sign,4.924,-.86*side],.132,plated)
    }
    b.beam([sign*1.17,3.214,1.116],[sign*1.17,3.214,-1.116],.202,steel)
    b.beam([1.181,3.214,sign*1.116],[-1.181,3.214,sign*1.116],.201,steel)
    b.beam([-.258*sign,.233,1.769],[-.258*sign,5.817,1.939],.037,shadow)
  }
  for(let i=0;i<19;i++){
    const y=.235+i*.29,z=1.759+.031*y
    b.beam([-.257,y,z],[.257,y,z],.029,plated)
  }
  b.tube([0,5.04,0],[0,deck,0],1.584,steel,1.427,10)
  b.tube([0,deck-.13,0],[0,deck+.13,0],1.729,plated,1.729,14)
  b.at(0,deck,0,jibAngle,()=>{
    b.box(-.534,.297,0,5.073,.31,3.638,steel)
    for(const sign of [-1,1]) {
      b.box(-.473,.166,sign*1.371,5.166,.449,.221,pigment)
      b.box(-2.299,1.326,sign*.632,1.586,1.78,1.322,plated)
      b.beam([-2.69,2.067,sign*.9],[-.887,6.52,sign*.315],.105,steel)
      b.beam([.18,.485,sign*1.381],[-.891,6.517,sign*.314],.133,pigment)
      b.beam([-2.897,1.906,sign*1.293],[-2.897,.511,sign*1.293],.078,shadow)
      for(const j of [0,1,2]) b.box(-2.44,.805+j*.425,sign*1.318,1.057,.082,.057,steel)
    }
    b.tube([-.887,6.519,-.489],[-.887,6.519,.489],.177,shadow)
    // A recessed lamp and sloped cabin glass, facing the working end.
    b.box(.205,1.266,1.038,2.057,1.726,1.382,green)
    b.box(.076,2.351,1.026,1.866,1.372,1.357,0x383a3b)
    b.box(.156,3.028,1.017,2.384,.185,1.644,oxide)
    b.box(.167,2.278,1.731,1.901,1.116,.083,0x5b6b6e)
    b.box(1.084,2.23,1.028,.135,1.165,1.317,0x867453,0,0,-.143,.321)
    for(const x of [-.799,-.226,.347,.946]) b.box(x,2.283,1.795,.072,1.274,.078,pigment)
    b.box(.068,1.687,1.796,1.952,.068,.081,plated)
    b.box(1.175,2.246,1.018,.054,1.221,.064,steel,0,0,-.143)
    b.tube([-.489,3.154,1.101],[-.489,4.013,1.101],.068,ironGrey)
    b.tube([-.489,4.011,1.101],[-.489,4.234,1.101],.108,0xbc7d44,.106,6,.827)

    const root:XYZ=[1.06,.912,-.498]
    const p=(u:number,s:number,top:number):XYZ=>[
      root[0]+u*reach-.36*top,root[1]+rise*u+(.481+.781*(1-u))*top,
      root[2]+(.695-.515*u)*s,
    ]
    for (const side of [-1,1]) {
      for (let k=0;k<2;k++) b.beam(p(0,side,k),p(1,side,k),.105,pigment)
      b.beam(p(1,side,0),p(1,side,1),.085,steel)
      const n=Math.round(reach*.79)
      for(let i=0;i<n;i++) {
        b.beam(p(i/n,side,i%2),p((i+1)/n,side,1-i%2),.063,plated)
        if(i%2===0) b.beam(p(i/n,-1,0),p(i/n,1,0),.053,steel)
      }
      b.beam([-.887,6.52,side*.314],p(.79,side,1),.053,shadow)
    }
    const [x,y,z]=p(1,0,.69)
    b.beam([-.887,6.52,0],[x,y+.14,z],.041,shadow)
    b.tube([x,y,z-.303],[x,y,z+.303],.255,shadow,.255,10)
    const hook=3.41
    for (const sign of [-1,1]) b.beam([x+.097*sign,y,z],[x+.049*sign,hook,z],.035,shadow)
    b.tube([x,hook+.176,z],[x,hook-.309,z],.228,ochre,.155,7)
    b.beam([x,hook-.23,z],[x,hook-.596,z],.086,shadow)
    b.beam([x,hook-.586,z],[x+.164,hook-.616,z],.082,steel)
    b.beam([x+.164,hook-.616,z],[x+.244,hook-.498,z],.074,steel)
  })
}
const ironGrey=0x625e57

/** Flaked-out canvas over stacks of sea-salt briquettes, with folded triangular ends. */
function wrappedLoad(b:Batch,x:number,z:number,len:number,width:number,h:number,col:number) {
  const edges=6
  for(let i=0;i<edges;i++) {
    const u=x+len*(i/edges-.5), v=u+len/edges
    const f=(j:number)=>h+.111+.046*Math.cos(j*4.59)
    const g=(j:number)=>h-.083+.059*Math.cos(j*1.39)
    for(const s of [-1,1]) {
      const r=z+s*width*.5
      b.face([[u,-.171,r],[v,-.171,r],[v,g(i+1),r],[u,g(i),r]],[seam,0x51473d,col,0x796c51])
      b.face([[u,g(i),r],[v,g(i+1),r],[v,f(i+1),z],[u,f(i),z]],[col,col,0xa89e79,col])
      if(i%2===1) {
        b.beam([u,f(i)+.012,z],[u,g(i)+.021,r+.018*s],.053,seam)
        b.beam([u,g(i)+.021,r+.018*s],[u,-.057,r+.023*s],.048,line)
      }
    }
  }
  for(const s of [-1,1]) {
    const side=x+s*len/2
    b.face([[side,-.14,z-.5*width],[side,h-.07,z-.5*width],[side,h+.113,z],[side,h-.07,z+.5*width],[side,-.141,z+.5*width]],
      [seam,0x6c654d,col,col,seam])
  }
}

function barrels(b:Batch,count:number) {
  for(let j=0;j<count;j++) {
    const x=.716*(j%3),z=.668*Math.floor(j/3)
    b.tube([x,-.092,z],[x,.416,z],.282,oak,.335,8)
    b.tube([x,.406,z],[x,.881,z],.335,0x855533,.282,8)
    for(const h of [.156,.702]) b.tube([x,h,z],[x,h+.054,z],.311,ironGrey,.313,8)
  }
}

function ribs(b:Batch) {
  for(let i=0;i<4;i++) {
    for(let j=0;j<6;j++) b.box(.071*i,.107+.194*i,-.933+.391*j,6.74-.309*i,.166,.305,shadeTimber(i+j))
    for(const s of [-1,1]) b.box(1.986*s,.109+.194*i,.044,.159,.179,2.442,seam)
  }
}

function shadeTimber(v:number) { return [0x78583e,0x654b37,0x7d6049,0x957156][v%4] }

export function shipyard() {
  const yard=new ResidentBatch(707)
  // Coordinates are on the two dry shoulders of the marine railway and the
  // salt-loading hardstand. The ninety-degree slew keeps the hook off the street.
  yard.at(-331.94,3.214,-75.85,-1.501,()=>crane(yard,13.8,7.49,-.232,0x704436))
  yard.at(-216.36,3.216,-86.72,-1.31,()=>crane(yard,10.7,6.14,.32,0x4b5751))
  yard.at(-298.31,3.187,-81.88,-.289,()=>ribs(yard))
  yard.at(-336.47,3.18,-78.33,-.2,()=>ribs(yard))
  yard.at(-246.11,3.184,-86.42,.015,()=>{
    wrappedLoad(yard,0,0,5.411,2.11,1.73,0x8c8464)
    wrappedLoad(yard,1.23,-2.21,3.84,1.84,1.369,0x656b58)
    wrappedLoad(yard,-10.8,-3.07,4.6,2.16,1.11,0x9d9072)
  })
  yard.at(-239.794,3.187,-86.778,.11,()=>barrels(yard,5))
  yard.at(-208.57,3.189,-85.06,.286,()=>barrels(yard,3))
  yard.at(-257.83,3.238,-87.51,.316,()=>resident(yard,5,'listen'))
  return yard
}

/** Cargo at the landing only. The covered auction hall and the net courtyards
 * are separate site meshes. No background worker acquires a replay identity. */
export function fishCatch(b: Batch,serial: number, direction:number) {
  const z=direction
  b.at(0,0,z,.107,()=>bin(b,true,.271))
  if(serial%3===2) {
    b.at(.12,.271,z-.039,.042,()=>bin(b,true,.227))
    b.at(.92,0,z-.04,.249,()=>creel(b,.274,true))
    b.at(-.836,0,z-.04,-.43,()=>creel(b,.309))
  }
  if([1,3,6,9].includes(serial)) b.at(.782,0,z*.53,-.51,()=>resident(b,serial+2,'listen'))
  if(serial===0 || serial===4) {
    b.at(1.057,0,z*.647,2.309,()=>resident(b,serial+4,'mend'))
    b.at(1.777,0,z*.641,-.209,()=>creel(b,.207))
  }
}
