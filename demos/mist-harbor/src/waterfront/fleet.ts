import type { Scene } from 'three'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { bin, creel } from '../life/goods.ts'
import { innerLevel, type XYZ } from '../atlas.ts'
import { tieToShore, type Landing } from './harbour.ts'

type Boat = typeof site.boats[number]
const wood=0x775941, pale=0xa68058, seam=0x42312b, dark=0x26242a, tar=0x343238
const iron=0x535452, rust=0x743f31, wax=0xc2ae86, hawser=0x927453, canvas=0xaa966e
const tints=[0x38413b,0x784136,0x344446,0x2b3741,0x5c3930,0x4f554c,0x704e3b,0x585454]
const twopi=Math.PI*2

/** At each mould: distance along the keel, half-breadth and lift of the sheer.
 * Beam, length and orientation are the surveyed values, including the skiffs. */
function halfHull({length:L,beam:B,kind}:Boat) {
  const open = kind==='skiff'
  const freight = kind==='coaster' || kind==='repair'
  const sailing = kind==='sloop'
  const h = open ? .56+B*.052 : freight ? L*.05+.81 : .47+L*(sailing ? .052 : .067)
  const deck = h-(open ? .46 : freight ? .41 : .285)
  const moulds = [
    [-.5, sailing ? .17 : .49, .165],[-.461, sailing ? .5 : .746,.123],[-.36,.915,.048],
    [-.178,.99,.008],[.063,1,0],[.211,freight ? .992 : .91,.041],
    [.342,freight ? .841 : .694,.117],[.426,.412,.226],[.479,.155,.312],[.5,.014,.366],
  ].map(([u,w,r])=>({x:u*L, w:w*B/2,y:h+r*(open ? .51 : 1.12)}))
  const rail = (frac:number,k=1,extra=0):XYZ=>{
    const x=frac*L
    const i=Math.min(moulds.length-1,Math.max(1,moulds.findIndex(p=>p.x>=x)))
    const a=moulds[i-1], c=moulds[i]
    const t=(x-a.x)/(c.x-a.x)
    return [x,a.y+(c.y-a.y)*t+extra,k*(a.w+(c.w-a.w)*t)]
  }
  return {L,B,h,open,freight,sailing,deck,moulds,rail}
}
type Hull=ReturnType<typeof halfHull>

function clinker(b:Batch,g:Hull,paint:number,band:number) {
  const {moulds:m,deck,h,L}=g
  for (const sign of [-1,1]) {
    const courses = m.map(({x,y,w}):XYZ[]=>[
      [x*.86,-h*.77,sign*w*.14],[x*.925,-h*.34,sign*w*.733],
      [x*.976,.046,sign*w*.938],[x*.988,.127,sign*w*.969],
      [x*.994,y*.62,sign*w],[x*.997,y*.62+.054,sign*w*1.002],
      [x,y-.077,sign*w],[x,y,sign*w*1.026],[x,y+.014,sign*w*.919],
      [x,deck-.006,sign*w*.872],
    ])
    const colours=[0x3d2625,0x50322b,0x352933,paint,band,paint,seam,pale,0x564238]
    for (let i=1;i<m.length;i++) {
      const p=courses[i-1],q=courses[i]
      for (let j=0;j<colours.length;j++) {
        const c=colours[j],lo=shade(c,j===3 ? .63 : .86)
        b.face([p[j],q[j],q[j+1],p[j+1]],[lo,lo,c,shade(c,1.035)])
      }
      if(i===1||i===m.length-1) {
        const section=i===1?p:q
        for(let j=0;j<7;j++) {
          const [u,v]=[section[j],section[j+1]]
          b.face([u,v,[v[0],v[1],0],[u[0],u[1],0]],shade(colours[j],.86))
        }
      }
      if(sign<0) {
        const a=m[i-1],c=m[i]
        b.face([[a.x,deck,-a.w*.875],[a.x,deck,a.w*.875],[c.x,deck,c.w*.875],[c.x,deck,-c.w*.875]],
          [0x523b2f,0x684f3b,wood,0x5a4436])
      }
    }
    // Scattered scuffs catch the light only on the flatter middle plates.
    for(let j=0;j<8;j++) {
      const s=b.rng()*.48-.286, d=.024+.079*b.rng()
      const edge=g.rail(s,sign), end=g.rail(s+d,sign)
      const y=h*(.675+.139*b.rng())
      b.face([[edge[0],y,edge[2]+.012*sign],[edge[0]+.065,y+.018,edge[2]+.012*sign],
        [end[0],y+.009,end[2]+.007*sign]],shade(paint,.5+b.rng()*.95))
    }
    if(!g.open){
      const bar=[-.432,-.28,-.09,.088,.237,.393,.476]
      let last: XYZ|undefined
      for(const u of bar) {
        const base=g.rail(u,.953*sign),top=g.rail(u,.953*sign,g.freight ? .823 : .473)
        b.beam(base,top,.036,iron)
        if(last)b.beam(last,top,.036,shade(band,.81))
        last=top
      }
    }
  }
  // A raised foredeck hides the stem of the keel and the chain locker.
  const [l,edge,nose]=[g.rail(.325,-1),g.rail(.325,1),g.rail(.497,0)]
  b.face([l,edge,g.rail(.426,.957),nose,g.rail(.426,-.957)],[oak,dark,wood,pale,wood])
  b.tube([.368*L,h+.21,0],[.368*L,h+.38,0],.083,tar,.064,6)
  b.beam([.368*L,h+.34,-.139],[.368*L,h+.34,.139],.041,iron)
}
const oak=0x594034

/** Hard-edged wheelhouse with a slant to the windscreen and a thin roof lip. */
function pilot(b:Batch,g:Hull,x:number,len:number,width:number,rise:number,roof:number,lit:boolean) {
  const floor=g.deck,u=x-len/2,v=x+len/2,w=width/2
  const low=floor+.216,top=floor+rise,sill=floor+rise*.53
  const glass=0x394044, reflection=0x758586
  b.box(x,floor+.132,0,len+.194,.267,width+.126,dark)
  b.box(x,(low+sill)/2,0,len,sill-low,width,0x978673)
  for(const sign of [-1,1]) {
    const z=w*sign
    const lamp=lit && sign<0
    b.face([[u,sill,z],[v,sill,z],[v+.153,top,z*.928],[u+.122,top,z*.928]],
      lamp?[0x694d37,0xc99652,0xa87945,0x675142]:[glass,glass,reflection,glass],lamp ? .324 : 0)
    b.beam([u,sill,z],[v,sill,z],.097,wood)
    for (let i=0;i<4;i++) {
      const a=i/3
      b.beam([u+a*len,sill,z],[u+.122+a*(len+.031),top,z*.928],.089,wax)
    }
    b.box(u+len*.202,low+.42,z+.012*sign,.48,.72,.049,shade(roof,.74))
    b.box(v-.372,sill-.149,z+.036*sign,.37,.127,.057,tar)
    b.box(u+len*.202,low+.467,z+.048*sign,.341,.253,.022,0x455255)
    b.box(x,(low+sill)*.5-.202,z+.043*sign,len+.011,.043,.043,shade(roof,.77))
    b.beam([u+.04,top+.056,z*.972],[v-.01,top+.056,z*.972],.031,pale)
  }
  for(const side of [-1,1]) {
    const edge=side===1?v:u, slant=side===1 ? .153 : .122
    const lamp=lit && side>0
    b.face([[edge,sill,-w],[edge,sill,w],[edge+slant,top,w*.928],[edge+slant,top,-w*.928]],
      lamp?[0x8f693f,0x765230,0x857060,0xcfa861]:[glass,glass,reflection,glass],lamp ? .35 : 0)
    for(const j of [-1,1]) b.beam([edge,sill,w*j/3],[edge+slant,top,w*.928*j/3],.073,wax)
    b.box(edge,sill,0,.076,.061,width+.046,wood)
    b.box(edge,low+.162,0,.083,.09,width+.044,shade(roof,.91))
    if(side>0) {
      b.box(v+.036,sill-.201,0,.072,.187,.484,shade(roof,.81))
      for(const s of [-1,1]) b.box(v+.046,sill-.272,.42*w*s,.054,.213,.072,wood)
    } else {
      b.box(u-.03,low+.252,0,.073,.503,.456,shade(roof,.867))
    }
  }
  b.box(x+.041,top-.016,0,len+.539,.137,width+.378,shade(roof,.658))
  for(const side of [-1,1]) {
    const h=top+.183, cut=side*(w+.21)
    b.face([[u-.196,h,0],[v+.341,h,0],[v+.341,top+.054,cut],[u-.196,top+.054,cut]],roof)
    for(const end of [u-.196,v+.341]) b.face([[end,h,0],[end,top+.054,cut],[end,top+.054,0]],shade(roof,.8))
  }
  b.box(x-.111,top+.231,0,.497,.154,.46,shade(roof,1.18))
  return top+.277
}

/** Open dories: thwarts seated on ribs, a pair of worn oars and a loose cover. */
function dory(b:Batch,g:Hull,paint:number,i:number) {
  const {L,deck,h,B}=g
  for(const p of [-.372,-.175,.043,.268]) {
    const [x,,w]=g.rail(p,.945)
    b.box(x,deck+.268,0,.251,.072,w*2,0x86654a)
    for(const sign of [-1,1]) b.box(x,deck+.128,w*sign*.731,.078,.268,.087,wood)
  }
  for(const side of [-1,1]) {
    const y=deck+.349
    b.tube([-.316*L,y,.254*side],[.194*L,y,.527*side],.027,shade(pale,.829),.033,5)
    b.box(-.326*L,y,.252*side,L*.127,.034,.127,wood,0,-side*.063)
  }
  const cloth=i%2?0x6b7975:0x866147
  b.face([[.152*L,h-.064,-B*.421],[.275*L,h+.23,0],[.411*L,h+.211,-B*.147],[.304*L,h+.059,-B*.367]],
    [shade(cloth,.76),cloth,shade(cloth,1.26),cloth])
  b.face([[.152*L,h-.064,-B*.421],[.178*L,h-.03,B*.423],[.275*L,h+.23,0]],shade(cloth,.88))
  b.face([[.178*L,h-.03,B*.423],[.299*L,h+.082,B*.35],[.411*L,h+.211,-B*.147],[.275*L,h+.23,0]],
    [shade(cloth,.83),cloth,shade(cloth,.92),shade(cloth,1.12)])
  // A low outboard, rudder or short spar changes the profile of each skiff.
  if(i%3===2) {
    b.box(-L*.491,h*.883,0,.344,.596,.434,0x36393b)
    b.box(-L*.482,h*1.335,0,.494,.203,.452,paint)
    b.beam([-L*.493,h*1.183,0],[-L*.341,h+.12,.283],.055,seam)
  }else {
    b.box(-L*.5,.376,0,.131,.896,.126,oak)
    b.beam([-L*.504,.803,0],[-L*.384,.916,-.284],.058,pale)
  }
  if(i%2===1) {
    const top:XYZ=[L*.189,2.23+.5*b.rng(),-.177]
    b.tube([L*.177,deck,-.192],top,.034,wood,.021,6)
    const [x,y,z]=top
    b.face([top,[x-.41,y-.075,z+.108],[x-.39,y-.288,z+.097],[x-.011,y-.32,z+.018]],0xc03c27)
    b.face([[x-.41,y-.075,z+.108],[x-.86,y-.23,z-.04],[x-.39,y-.288,z+.097]],0xe96431)
    b.tube([x,y-.71,z],[x,y-.43,z],.097,0x25222a,.085,7)
    b.tube([x,y-.668,z],[x,y-.49,z],.103,0xffba54,.102,7,2.1)
  }
  for(const s of [-1,1]) {
    b.at(-.061*L,deck+.014,s*.126*B,s*.373,()=>creel(b,.213,s<0))
    const trim=g.rail(-.209,s)
    b.beam(trim,[trim[0],trim[1]+.097,trim[2]],.048,iron)
    b.beam(g.rail(-.343,s),g.rail(.071,s),.031,paint)
  }
  // Part of the drift net is still on the gunwale. Unequal cork floats
  // follow the slack of its outer edge, leaving the thwarts visible.
  if(i%2===1) {
    const selvage=(k:number,drop:number):XYZ=>{
      const u=k/7
      const [x,y,z]=g.rail(-.338+u*.237,-1)
      return [x,y+.057-drop*(.176+.131*Math.sin(Math.PI*u))-.023*Math.cos(6*k),
        z-.016-drop*(.046+.017*Math.cos(1.16*k))]
    }
    for(let k=0;k<7;k++) {
      b.face([selvage(k,0),selvage(k+1,0),selvage(k+1,1),selvage(k,1)],
        [0x757453,0x858061,0x373d37,0x43483e])
      b.beam(selvage(k,0),selvage(k+1,0),.041,hawser)
      const [x,y,z]=selvage(k,.161)
      b.tube([x,y+.082,z-.018],[x+.043,y-.06,z-.059],.057,k%3===0?0xaf6643:0xb79c66,.05,5)
    }
  }
}

function stay(b:Batch,from:XYZ,to:XYZ,drop=.066,r=.021) {
  const middle:XYZ=[(from[0]+to[0])/2,(from[1]+to[1])/2-drop,(from[2]+to[2])/2]
  b.beam(from,middle,r,dark)
  b.beam(middle,to,r,tar)
}

function lookout(b:Batch,x:number,y:number,h:number,boom:number) {
  const top:XYZ=[x-.158,y+h,0]
  b.tube([x,y,0],top,.088,0x8d6b43,.048,7)
  b.tube([top[0],top[1]-.24,0],top,.061,shade(iron,.76),.071,6)
  b.beam([x-.12,y+h*.744,-boom],[x-.12,y+h*.744,boom],.048,wood)
  for(const sign of [-1,1]){
    const edge:XYZ=[x-.12,y+h*.744,sign*boom]
    b.beam(edge,[x,y+h*.64,0],.022,oak)
    b.beam([x-.136,y+h*.78,0],edge,.019,iron)
  }
  const fly:XYZ=[x-.69,y+h-.084,.181], foot:XYZ=[x-.694,y+h-.415,.177]
  b.face([top,fly,foot,[x-.158,y+h-.381,0]],0xc1482f)
  b.face([fly,[x-1.17,y+h-.211,.107],[x-.954,y+h-.319,.125],foot],0xeab15a)
  b.face([foot,[x-.954,y+h-.319,.125],[x-1.17,y+h-.56,.112]],0xeab15a)
  return top
}

function trawl(b:Batch,g:Hull,i:number,paint:number) {
  const {L,B,deck,h}=g
  const large=L>11
  const x=(i%4===0?-.133:.128)*L
  const roof=pilot(b,g,x,Math.min(L*.272,3.43),B*.586,large?2.277:1.78,
    [0x3d4949,0x744339,0x766047,0x4b3f37][i%4],i%5===3)
  const mast=lookout(b,x+.24,roof-.084,(large?3.61:2.073)+b.rng()*1.42,B*.296)
  b.beam([x+.36,roof-.192,-.16],[x+.56,roof+.761,-.15],.028,iron)
  b.tube([x+.49,roof+.01,.133],[x+.49,roof+.263,.133],.067,brassLamp,.086,6,i%3===1 ? .96 : 0)
  const f=x<0?1:-1
  stay(b,mast,g.rail(.417*f,0),.051)
  const stack:XYZ=[x-.693,roof-.21,-B*.155]
  b.tube(stack,[stack[0]-.138,roof+.746,stack[2]],.158,iron,.114,7)
  b.tube([stack[0]-.112,roof+.554,stack[2]],[stack[0]-.138,roof+.754,stack[2]],.149,tar)
  b.box(.232*L*f,deck+.127,0,L*.193,.271,B*.663,iron)
  b.box(.232*L*f,deck+.317,0,L*.195,.139,B*.693,i%2?wood:0x77775e)
  for(const s of [-.068,.067]) b.box((.232*f+s)*L,deck+.389,0,.067,.05,B*.695,tar)
  if(i%3===1) {
    b.at(.217*f*L,deck+.389,B*.147,.073,()=>bin(b,true,.251))
    b.at(.217*f*L,deck+.389,-B*.113,-.165,()=>creel(b,.288,true))
  }
  if (large || i%3===2) {
    const span=L*(x<0 ? .276 : -.362), top=h+(large?3.56:2.37)+.5*b.rng()
    for(const side of [-1,1]) {
      const davit:XYZ=[span+f*.385,top,side*B*.294]
      b.beam([span,deck,side*B*.364],davit,.123,paint)
      b.beam([span-f*.695,deck,side*B*.347],davit,.073,iron)
      stay(b,davit,mast,.107)
      b.beam(davit,[span,deck+.666,side*B*.253],.037,tar)
    }
    b.tube([span+f*.385,top,-B*.345],[span+f*.385,top,B*.345],.074,dullMetal)
    b.tube([span,deck+.599,-B*.27],[span,deck+.599,B*.27],.251,0x453b30,.227,8)
    for (let n=-1;n<=1;n++) b.box(span,deck+.632,n*B*.247,.606,.608,.057,0x3d4644)
    if(i%2===1) {
      // Net hung to dry, on the inside of the lifting frame.
      b.face([[span+f*.32,top-.21,-B*.237],[span+f*.32,top-.43,.16],[span,deck+.51,-.139],[span,deck+.64,-B*.195]],
        [0x666145,0x716142,0x443b33,0x635644])
    }
  } else {
    const base:XYZ=[-.287*L,h-.127,B*.332], high:XYZ=[-.394*L,h+2.31,.266*B]
    b.beam(base,high,.079,wood)
    b.beam([-.27*L,h+.33,B*.35],[high[0]-.42,high[1]-.33,high[2]],.067,paint)
    stay(b,high,mast,.066)
  }
}

const dullMetal=0x62615a
const brassLamp=0xb38c50

function fenders(b:Batch,g:Hull) {
  for(const side of [-1,1]) for(const station of [-.233,.139]) {
    const [x,y,z]=g.rail(station,side)
    const r=Math.min(.311,.179+g.L*.0079)
    const ring=(i:number,k:number,d:number):XYZ=>{
      const theta=twopi*i/12
      return [x+Math.cos(theta)*k*r,y-.474+Math.sin(theta)*k*r,z+side*d]
    }
    for(let j=0;j<12;j++) {
      b.face([ring(j,.578,.17),ring(j+1,.578,.17),ring(j+1,1,.13),ring(j,1,.13)],
        [0x27262a,0x29252b,0x383336,0x343033])
      b.face([ring(j,1,.13),ring(j+1,1,.13),ring(j+1,1,.014),ring(j,1,.014)],dark)
    }
    for(const k of [-1,1]) {
      b.beam([x+k*.064,y+.023,z],[x+k*.064,y-.329,z+side*.152],.022,hawser)
    }
  }
}

function sloop(b:Batch,g:Hull,i:number) {
  const {L,h,deck,B}=g
  b.box(-.097*L,deck+.256,0,.314*L,.55,B*.596,wood)
  b.box(-.097*L,deck+.59,0,.339*L,.141,B*.619,0xa49071)
  for (const side of [-1,1]) for(let j=0;j<3;j++)
    b.box(-.177*L+j*.069*L,deck+.376,side*B*.301,.344,.151,.034,tar)
  const base:XYZ=[L*.089,deck,0], mast:XYZ=[L*.061,h+L*(i%2 ? .854 : .972),0]
  b.tube(base,mast,.119,pale,.046,8)
  const peak:XYZ=[mast[0],mast[1]-.18,0]
  stay(b,peak,g.rail(.449,0),.019,.025)
  stay(b,peak,g.rail(-.461,0),.113,.022)
  for(const s of [-1,1]) {
    const spread:XYZ=[L*.072,h+L*.485,s*.411*B]
    b.beam([L*.072,h+L*.485,0],spread,.048,wood)
    b.beam(spread,peak,.02,tar)
    b.beam(spread,g.rail(.018,s*.964),.021,iron)
  }
  const root:XYZ=[L*.079,h+1.351,0],end:XYZ=[-L*.401,h+1.522,.22]
  b.tube(root,end,.082,oak,.066)
  b.tube(root,end,.155,canvas,.116,7)
  for(let j=0;j<7;j++) {
    const f=(j+.2)/7
    const u=root[0]+f*(end[0]-root[0]),y=root[1]+f*(end[1]-root[1]),z=end[2]*f
    b.tube([u,y,z],[u-.036,y,z],.164-.038*f,wood)
  }
  stay(b,end,[mast[0],mast[1]-.54,.024],.115)
  b.face([mast,[mast[0]-.846,mast[1]-.174,.261],[mast[0],mast[1]-.312,0]],0xa14e32)
}

function cargo(b:Batch,g:Hull,i:number,repair:boolean) {
  const {L,B,deck,h}=g
  const house=pilot(b,g,-.324*L,L*.204,B*.726,2.681,0x514841,!repair)
  const vent:XYZ=[-.392*L-.29,house+2.17,.077]
  b.tube([-.392*L,house-.73,.077],vent,.402,iron,.349,12)
  b.tube([vent[0]+.067,vent[1]-.49,.077],vent,.38,tar,.37,11)
  b.tube([vent[0]+.09,vent[1]-.77,.077],[vent[0]+.057,vent[1]-.477,.077],.398,rust)
  const tall=lookout(b,-.26*L,house-.13,repair?2.85:4.49,1.15)
  b.box(.014*L,deck+.336,0,L*.396,.627,B*.76,tar)
  if(repair) {
    // Open ribs in a hull awaiting a new deckhouse.
    for(let j=0;j<8;j++){
      const x=(-.145+j*.051)*L
      for(const s of [-1,1]) b.beam([x,deck+.181,s*1.94],[x,h+1.65,s*2.041],.114,i%2?rust:wood)
      b.beam([x,h+1.65,-2.041],[x,h+1.65,2.041],.095,iron)
    }
    b.box(.18*L,deck+.87,.16,.558,.586,2.937,0x734a42)
  }else {
    for(const s of [-1,1]) {
      b.face([[-.184*L,h+.408,0],[.214*L,h+.408,0],[.216*L,h+.234,s*B*.393],[-.184*L,h+.234,s*B*.393]],
        [canvas,shade(canvas,.97),0x6f5c44,0x564738])
      for(let k=0;k<6;k++) {
        const x=(-.164+k*.071)*L
        b.beam([x,h+.43,0],[x,h+.266,s*B*.387],.049,wood)
      }
    }
  }
  const post:XYZ=[L*.288,h+5.82,0]
  b.tube([L*.295,deck,0],post,.176,iron,.114)
  const tip:XYZ=[L*.027,h+4.037,.124]
  b.tube([L*.288,h+.644,.015],tip,.117,wood,.084)
  stay(b,tip,post,.03,.041)
  stay(b,post,tall,.501,.033)
  b.beam(tip,[tip[0],h+2.16,tip[2]],.036,tar)
  b.box(tip[0],h+2.086,tip[2],.198,.257,.124,iron)
}

function lineToPost(b:Batch,g:Hull,x:number,z:number,y:number,end:number) {
  const start=g.rail(end*(g.open ? .355 : .365),Math.sign(z)*.94,.028)
  b.box(start[0],start[1],start[2],.194,.102,.109,iron)
  stay(b,start,[x,y,z],Math.min(.191,Math.abs(z-start[2])*.122),.043)
}

export function fleet(scene:Scene,landings:Landing[]) {
  // Batch by part of the harbour, keeping the northern shipyard separate from
  // the market. The moving launch has its own rig and must not be stamped here.
  const groups = new Map<string,Batch>()
  for(const [i,boat] of site.boats.entries()) {
    if(boat.kind==='evac') continue
    const {x,z,yaw,kind}=boat
    const key=(z<-35?'yard':'south')+' '+Math.floor((-x-87)/71)
    const b=groups.get(key) ?? new Batch(8864+i)
    groups.set(key,b)
    const g=halfHull(boat)
    const paint=tints[(i*7+Math.floor(i/3))%tints.length]
    // All the survey craft are inside the west gate. Hull moulds and
    // pick-up buoys use the local waterline, quay posts use world heights.
    b.at(x,innerLevel,z,-yaw,()=>{
      clinker(b,g,paint,i%2?0xbba98a:0x95734f)
      if (g.open) dory(b,g,paint,i)
      else if (g.sailing) sloop(b,g,i)
      else if (g.freight) cargo(b,g,i,kind==='repair')
      else trawl(b,g,i,paint)
      if(!g.open) fenders(b,g)
      for(const end of [-1,1]){
        const mooring=tieToShore(boat,end,landings)
        if (mooring) lineToPost(b,g,mooring.x,mooring.z,mooring.y-innerLevel,end)
        else if (end===1) {
          // A skiff out in the basin rides to its own unlit cork pick-up.
          const u=g.L*.727
          b.tube([u,-.1,.163],[u,.22,.163],.133,rust,.106)
          stay(b,g.rail(.404,.2),[u,.081,.163],.221,.026)
        }
      }
    })
  }
  for(const [name,b] of groups) {
    const mesh=b.mesh('Working boats · '+name)
    mesh.matrixAutoUpdate=false
    scene.add(mesh)
  }
}
