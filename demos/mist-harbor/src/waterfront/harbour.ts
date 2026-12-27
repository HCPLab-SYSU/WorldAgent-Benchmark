import type { Scene } from 'three'
import { Batch, shade } from '../paint.ts'
import { site } from '../site.ts'
import { bankDistance } from '../terrain/channel.ts'
import { landHeight } from '../terrain/height.ts'
import { terrainHeight } from '../terrain.ts'
import { fishCatch, shipyard } from './yard.ts'
import { ResidentBatch, residentGroup } from '../life/residentMotion.ts'
import { berth } from './berths.ts'
import { innerLevel, type XZ, type XYZ } from '../atlas.ts'

const wet=0x323133, pine=0x624737, teak=0x805f47, iron=0x4b4a4a, slate=0x58574e
const ochre=0x8a6445, ash=0x928170, blue=0x394645, line=0x493b33
const coping=3.22
const mix=(a:number,b:number,t:number)=>a+(b-a)*t
const between=(a:XZ,b:XZ,t:number):XZ=>[mix(a[0],b[0],t),mix(a[1],b[1],t)]
const dist=(a:XZ,b:XZ)=>Math.hypot(b[0]-a[0],b[1]-a[1])
const yawOf=(a:XZ,b:XZ)=>-Math.atan2(b[1]-a[1],b[0]-a[0])
const point=(p:XZ,y:number):XYZ=>[p[0],y,p[1]]

/** Posts are placed in the same pass as their timber or masonry foundations.
 * A stern line cannot attach to a painted dot or to the wrong side of the boat. */
export type Landing={x:number;z:number;y:number}
export function tieToShore(boat:typeof site.boats[number],end:number,posts:Landing[]) {
  if(boat.kind==='skiff') return
  const {x,z,yaw,length,beam}=boat
  const c=Math.cos(yaw),s=Math.sin(yaw)
  let best:Landing|undefined
  let limit=boat.kind==='repair'?15:boat.kind==='coaster'?11:6
  for(const p of posts) {
    const u=(p.x-x)*c+(p.z-z)*s, v=(p.z-z)*c-(p.x-x)*s
    if(Math.abs(v)<beam*.48 || u*end<0) continue
    const d=Math.hypot(u-end*length*.441,Math.abs(v)-beam*.397)
    if(d<limit){limit=d;best={x:u,z:v,y:p.y}}
  }
  return best
}

function post(b:Batch,posts:Landing[],x:number,y:number,z:number,heavy:boolean) {
  const h=heavy ? .407 : .314,r=heavy ? .133 : .096
  b.box(x,y+.043,z,r*3.66,.079,r*3.16,wet)
  b.tube([x,y+.057,z],[x,y+h,z],r,iron,r*.81,6)
  b.tube([x,y+h-.054,z],[x,y+h+.013,z],r*1.24,ochre,r*1.29,6)
  posts.push({x,z,y:y+h-.116})
}

type Strip={p:XZ; q:XZ; wide:number; len:number; yaw:number; at:(u:number,w:number)=>XZ}
/** Rectangular features can be ordered on either axis. Choose the end with
 * more ground under it as the shore end. The last historic wharf points east. */
function strip(poly:XZ[]):Strip {
  const [a,b,c,d]=poly
  const width=dist(a,b),depth=dist(b,c)
  let p=width<depth?between(a,b,.5):between(a,d,.5)
  let q=width<depth?between(d,c,.5):between(b,c,.5)
  if(bankDistance(...q)<bankDistance(...p)) [p,q]=[q,p]
  const len=dist(p,q),yaw=yawOf(p,q),cos=Math.cos(yaw),sin=Math.sin(yaw)
  const at=(x:number,z:number):XZ=>[p[0]+cos*x+sin*z,p[1]-sin*x+cos*z]
  return {p,q,wide:Math.min(width,depth),len,yaw,at}
}

function ladder(b:Batch,at:(x:number,z:number)=>XZ,u:number,w:number,y:number) {
  for(const x of [u-.243,u+.243]) {
    const xz=at(x,w)
    b.beam(point(xz,-.375),point(xz,y+.49),.059,0x634c3b)
    b.beam(point(xz,y+.49),point(at(x,w-.275*Math.sign(w)),y+.11),.052,iron)
  }
  for(let h=.043;h<y;h+=.289) b.beam(point(at(u-.243,w),h),point(at(u+.243,w),h),.041,iron)
}

function parcels(b:Batch) {
  // Empty fish boxes. Keep a shaded open top with a narrow band of lit wood.
  const n=b.rng()<.67?2:1
  for(let k=0;k<n;k++) b.at(.044*k,k*.383,-.028*k,b.rng()*.129-.065,()=>{
    b.box(0,.038,0,.927,.074,.576,wet)
    for(const s of [-1,1]){
      b.box(0,.218,s*.26,.932,.345,.049,k?0x77533a:teak)
      b.box(s*.437,.214,0,.043,.324,.523,pine)
      b.box(s*.341,.199,.001,.055,.386,.594,iron)
    }
  })
}

function dockLight(b:Batch,at:XZ,y:number,tall:number) {
  b.at(at[0],y,at[1],.073,()=>{
    b.tube([0,0,0],[.077,tall,.082],.089,blue,.044,6)
    b.beam([.038,tall-.293,.072],[.539,tall+.021,.067],.037,iron)
    b.beam([.036,tall,.067],[.723,tall,.071],.053,iron)
    b.tube([.649,tall-.19,.07],[.649,tall-.022,.07],.079,0xe6aa5d,.138,6,1.24)
    b.tube([.649,tall-.044,.07],[.649,tall+.082,.07],.24,wet,.062,7)
  })
}

function finger(b:Batch,s:Strip,posts:Landing[],serial:number) {
  const {p,wide,len,at}=s
  const r=wide*.5, run=Math.min(len*.341,7.06)
  // The landward lip stays with the road. Keep the original freeboard at
  // the unloading end so hulls bear against the suspended rubber fenders.
  const level=innerLevel+1.349+Math.min(.552,(wide-2.15)*.23)
  const distance=bankDistance(...p)
  const start=Math.min(-.16,-distance-.43)
  const lip=Math.max(.359,3.41-distance)
  const height=(u:number)=>mix(coping+.05,level,Math.max(0,Math.min(1,(u-lip)/run)))
  const peg=(u:number,w:number,h=0)=>point(at(u,w),height(u)+h)
  for(const side of [-1,1]) {
    const w=side*(r-.106)
    for(const [a,d] of [[start,lip],[lip,lip+run],[lip+run,len]]) {
      b.beam(peg(a,w,-.211),peg(d,w,-.211),.247,wet)
      b.beam(peg(a,w,-.076),peg(d,w,-.076),.143,pine)
    }
    // A low rail on the inclined part, interrupted at the unloading place.
    for(const u of [lip,lip+run*.5,lip+run]) b.beam(peg(u,w,-.21),peg(u,w,1.022),.085,pine)
    b.beam(peg(lip,w,.946),peg(lip+run,w,.946),.065,teak)
  }
  const planks=Math.ceil((len-start)/.242)
  b.face([peg(start,-r,-.049),peg(lip,-r,-.049),peg(lip,r,-.049),peg(start,r,-.049)],line)
  b.face([peg(lip,-r,-.049),peg(lip+run,-r,-.049),peg(lip+run,r,-.049),peg(lip,r,-.049)],line)
  b.face([peg(lip+run,-r,-.049),peg(len,-r,-.049),peg(len,r,-.049),peg(lip+run,r,-.049)],line)
  for(let i=0;i<planks;i++) {
    const u=mix(start,len,i/planks),v=mix(start,len,(i+.955)/planks)
    const tone=shade(serial%3===0?0x736352:0x7e6851,.849+b.rng()*.24)
    b.face([peg(u,-r),peg(u,r),peg(v,r),peg(v,-r)],
      [shade(tone,.84),shade(tone,.94),tone,shade(tone,.94)])
    if(i%3===0 && u>lip && u<run+lip) b.beam(peg(u,-r,.019),peg(u,r,.019),.041,line)
  }
  const pairs=Math.ceil((len-lip)/4.489)
  let prior=lip
  for(let j=0;j<=pairs;j++) {
    const u=mix(lip,len-.247,j/pairs)
    b.beam(peg(u,-r,-.264),peg(u,r,-.264),.267,tarWood)
    for(const side of [-1,1]) {
      const w=(r-.167)*side,centre=at(u,w)
      const tip=height(u)+(b.rng()<.337 ? .783 : .162)
      b.tube(point(centre,-2.848),point(centre,innerLevel+.243),.191,0x302e29,.167,6)
      b.tube(point(centre,innerLevel+.206),point(centre,tip),.16,pine,.127,6)
      b.tube(point(centre,tip-.102),point(centre,tip-.033),.138,iron,.134,6)
      if(j&&j%2===side*.5+.5) b.beam(point(at(prior,w),innerLevel-.126),peg(u,w,-.331),.127,tarWood)
      if(u>=lip+run+.54) {
        const [x,z]=at(u-.406,w)
        post(b,posts,x,height(u-.406),z,false)
      }
    }
    prior=u
  }
  const side=serial%2===0?1:-1
  if(wide>2.72) {
    const work=len-.247-(len-lip-.247)/pairs-1.036
    if(work>lip+run+3.11) b.at(...at3(s,work,-side*(r-.54),level),s.yaw,()=>parcels(b))
  }
  if(serial<10) {
    const load=Math.min(len-4.78,lip+run+1.32)
    b.at(...at3(s,load,0,level+.009),s.yaw,()=>fishCatch(b,serial,side*(r-.63)))
  }
  if(serial%3!==2) ladder(b,at,len-2.006,side*(r+.188),level)
  if(serial%3!==1) dockLight(b,at(len-.908,(r-.261)*side),level,2.1+.72*b.rng())
  if(serial<10) b.at(p[0],0,p[1],s.yaw,()=>berth(b,serial,r,len,lip,level,pairs))
}

const tarWood=0x483933
function at3(s:Strip,u:number,w:number,h:number):XYZ {
  const [x,z]=s.at(u,w)
  return [x,h,z]
}

/** Old tide marks drift between the stone courses. One broken, pale line
 * against the blue-black toe, then the long streaks from corroded fixings. */
function saltFace(b:Batch,width:number) {
  const panels=Math.ceil(width/3.12), step=width/panels
  for(let i=0;i<panels;i++) {
    const a=i*step, d=(i+1)*step
    const h=innerLevel+.44+.167*b.rng()
    const z=-.015-.037*b.rng()
    const middle=mix(h,2.847,.36+.17*b.rng()), top=2.847
    const colour=shade(0x696057,.844+.166*b.rng())
    b.face([[a,h,z],[d-.009,h,z],[d-.009,middle,z],[a,middle,z]],
      [0x3a3d36,0x424339,0x554e48,shade(colour,.879)])
    b.face([[a,middle+.019,z],[d-.009,middle+.019,z],[d-.009,top,z],[a,top,z]],
      [0x4f4d48,0x554f4a,colour,shade(colour,1.11)])
    const grey=shade(0x565348,.86+b.rng()*.176)
    b.face([[a,innerLevel+.243,z],[d,innerLevel+.24,z],[d,h+.13,z-.009],[a,h-.052,z-.009]],
      [0x32332d,0x373a2e,grey,0x464737])
    for(let j=0;j<6;j++) {
      const u=a+b.rng()*step*.93, r=.02+.057*b.rng()
      const v=h+.23*b.rng()
      b.face([[u-r,v,z-.019],[u+r,v-.031,z-.016],[u+.03,v+r,z-.02]],0x817363)
    }
    if(b.rng()>.65) continue
    const u=a+.21*step+b.rng()*step*.489
    const stain=shade(0x534337,.78+.241*b.rng())
    b.face([[u,2.919,z-.017],[u+step*.117,2.916,z-.014],
      [u+.139,2.371,z-.014],[u+.041,1.647+.396*b.rng(),z-.01]],
      [0x3a3433,0x493833,stain,colour])
    b.face([[u-.12,2.911,z-.021],[u-.061,2.916,z-.024],[u-.081,2.062,z-.026]],stain)
  }
}

/** Cut-stone landings follow the paired edges of the surveyed footprint.
 * The surface is one course of worn flagstones along the water, with a dark,
 * algae-stained lower wall and individual sacrificial timber strakes. */
function workingFace(region:(p:XZ)=>Batch,poly:XZ[],posts:Landing[],fingers:Strip[]) {
  const half=poly.length/2
  for(let i=0;i<half-1;i++){
    const a=poly[i], d=poly[i+1], f=poly[poly.length-i-1], g=poly[poly.length-i-2]
    const b=region(between(a,d,.5))
    const len=dist(f,g)
    const yaw=yawOf(f,g), cos=Math.cos(yaw), sin=Math.sin(yaw)
    b.at(f[0],0,f[1],yaw,()=>saltFace(b,len))
    const at=(x:number,z:number):XZ=>[f[0]+cos*x+sin*z,f[1]-sin*x+cos*z]
    const edge=(u:number,y:number)=>point(between(f,g,u),y)
    const course=(u:number,v:number)=>point(between(between(f,g,u),between(a,d,u),v),coping)
    const n=Math.ceil(len/1.674)
    for(let j=0;j<n;j++){
      const u=j/n,v=(j+1)/n,c=shade(ash,.905+.157*b.rng())
      b.face([course(u,0),course(v,0),course(v,1.136),course(u,1.136)],[c,c,shade(c,.8),shade(c,.884)])
      b.face([edge(u,coping),edge(v,coping),edge(v,coping-.313),edge(u,coping-.313)],
        [c,c,0x685c50,0x726456])
    }
    for(const [y0,y1,c0,c1] of [[-1.766,innerLevel+.388,0x181e20,0x424137],[innerLevel+.388,2.917,0x424442,0x6d6359]]) {
      const panels=Math.ceil(len/3.622)
      for(let j=0;j<panels;j++){
        const u=j/panels,v=(j+1)/panels
        const tint=.937+b.rng()*.119
        b.face([edge(u,y0),edge(v,y0),edge(v,y1),edge(u,y1)],[shade(c0,tint),c0,shade(c1,tint),shade(c1,.927)])
      }
    }
    const fittings=Math.ceil(len/5.46)
    for(let j=0;j<fittings;j++) {
      const u=(j+.372)/fittings, base=edge(u,.001)
      if(fingers.some(s=>dist([base[0],base[2]],s.p)<s.wide*.5+1.9)) continue
      b.at(base[0],0,base[2],yaw,()=>{
        b.box(0,1.266,-.081,.246,3.563,.217,pine)
        for(const h of [innerLevel+.614,2.673]) b.box(0,h,-.087,.268,.106,.235,iron)
        b.face([[-.074,1.18,-.197],[-.058,.944,-.197],[-.019,2.671,-.197]],0x93644a)
      })
      const stake=course(u,.177)
      post(b,posts,...stake,true)
      if (b.rng()<.27) {
        const p=course(u+.73/len,.51)
        b.at(...p,yawOf(f,g),()=>parcels(b))
      } else if(b.rng()<.156) {
        const p=course(u,.812)
        dockLight(b,[p[0],p[2]],p[1],3.11)
      }
    }
    if(len>13) {
      const u=len*.546
      if(fingers.every(k=>dist(at(u,0),k.p)>k.wide*.5+2.1)) ladder(b,at,u,-.296,coping)
    }
  }
  const n=poly.length
  for(const [p,q,inside] of [[poly[0],poly[n-1],poly[1]],[poly[half-1],poly[half],poly[half-2]]]) {
    region(between(p,inside,.5)).face([point(p,-1),point(q,-1),point(q,coping),point(p,coping)],[wet,wet,slate,ash])
  }
}

// 滑道横穿滨岸路。石板按实际街面收坡，木板端头用埋入式扁铁压住。
// 分缝下保留整片承重层，缝宽不影响旅人落脚。
function crossingApron(b:Batch,s:Strip,length:number,bays:number,top:(x:number)=>number) {
  const radius=s.wide/2, pitch=length/bays
  for(const sign of [-1,1]){
    const lip=(u:number)=>point(s.at(u,sign*radius),top(u)+.195)
    const toe=(u:number)=>{
      const xz=s.at(u,sign*(radius+2.1))
      return point(xz,terrainHeight(...xz)+.036)
    }
    for(let j=0;j<bays;j++){
      const a=j*pitch,d=(j+1)*pitch
      const inner=lip(a),outer=lip(d),left=toe(a),right=toe(d)
      b.face([inner,left,right,outer],0x50483e)
      const at=(u:number,v:number,dy=.018):XYZ=>{
        const x=mix(a,d,u), base=mix(inner[1],outer[1],u),street=mix(left[1],right[1],u)
        return point(s.at(x,sign*(radius+v)),mix(base,street,v/2.1)+dy)
      }
      const cut=j%2?[.097,.498,1.26,2.1]:[.097,.876,1.69,2.1]
      for(let k=1;k<cut.length;k++){
        const l=cut[k-1]+.006,r=cut[k]-.006
        const tone=shade(0x94816a,.94+.075*Math.sin(j*7.31+4.29*k+sign))
        b.face([at(.017,l),at(.017,r),at(.983,r),at(.983,l)],
          [shade(tone,.91),tone,shade(tone,1.065),tone])
        b.face([at(.017,l),at(.983,l),at(.983,l,0),at(.017,l,0)],slate)
      }
      // 三块木板共用一段护铁，硬边留一线磨亮的倒角。
      const l=j%3===0?.021:0,r=j%3===2?.979:1
      b.face([at(l,0),at(l,.084),at(r,.084),at(r,0)],[iron,0x66584b,0x54483e,iron])
      b.face([at(l,.084),at(l,.095,.011),at(r,.095,.011),at(r,.084)],0xb29b7a)
      for(const x of [.185,.815]){
        const head=Array.from({length:6},(_,i)=>{
          const a=i*Math.PI/3
          return at(x+.018*Math.sin(a)/pitch,.042+.018*Math.cos(a),.024)
        })
        b.face(head,[0xb29873,0x867467,0x685950,iron,iron,0x938276])
      }
      if(!j||j===bays-1){
        const u=j===0?0:1,p=at(u,2.1),q=at(u,0)
        b.face([q,p,[p[0],p[1]-.5,p[2]],[q[0],q[1]-.895,q[2]]],slate)
      }
    }
  }
}

/** The launching ways stay above the quay until the rails are clear of the
 * masonry, then disappear under water. A cradle stands level between them. */
function slip(b:Batch,s:Strip) {
  const {len,wide,at}=s
  const r=wide/2
  const crest=Math.min(len-7.5,Math.max(0,-bankDistance(...s.p))+3.621)
  const y0=Math.max(3.27,landHeight(...s.p)+.09)
  const top=(x:number)=>x<crest ? mix(y0,3.34,x/crest) : mix(3.34,-1.11,(x-crest)/(len-crest))
  const atY=(x:number,z:number,h=0)=>at3(s,x,z,top(x)+h)
  // The shore road crosses both slipways. Keep the raised cheek walls
  // seaward of its pavement and recess the sleepers under a timber crossing.
  const crossing=Math.max(0,Math.min(crest-2.2,wide>11?12.6:9.5))
  b.face([atY(0,-r),atY(0,r),atY(0,r,-.75),atY(0,-r,-.75)],slate)
  for(const [a,d] of [[0,crest],[crest,len]]) {
    b.face([atY(a,-r),atY(a,r),atY(d,r),atY(d,-r)],
      [0x645c50,0x5c544b,0x4a4941,0x565449])
    for (const side of [-1,1]) {
      const x=side*(r-.257)
      b.beam(atY(Math.max(a,crossing),x),atY(d,x),.422,slate)
      b.face([atY(a,r*side),atY(d,r*side),point(at(d,side*r),-1.83),point(at(a,side*r),-1.83)],
        [slate,0x534e46,0x252c2a,0x323632])
      for(const f of [.226,.327]) b.beam(atY(a,side*wide*f,.157),atY(d,side*wide*f,.157),.119,iron)
    }
  }
  for(let u=.383;u<len;u+=.766) b.beam(atY(u,-r*.8,.068),atY(u,r*.8,.068),.154,tarWood)
  const bays=Math.ceil(crossing/.34)
  // 横道铺板和钢轨之间留有伸缩缝，在缝下铺连续的承木，脚底不会跌到滑道底面。
  if(bays)b.face([atY(0,-r,.164),atY(0,r,.164),atY(crossing,r,.164),atY(crossing,-r,.164)],tarWood)
  const rails=[-.327,-.226,.226,.327].map(f=>wide*f)
  const edges=[-r,...rails,r]
  for(let j=0;j<bays;j++){
    const a=j*crossing/bays,d=(j+.982)*crossing/bays
    const timber=shade(0x77614c,.9+.037*((j*7)%6))
    for(let k=1;k<edges.length;k++){
      const z0=edges[k-1]+(k===1?0:.082),z1=edges[k]-(k===edges.length-1?0:.082)
      const plank=(x:number,z:number)=>atY(x,z,.195)
      b.face([plank(a,z0),plank(a,z1),plank(d,z1),plank(d,z0)],timber)
      for(const u of [a,d])b.face([plank(u,z0),plank(u,z1),atY(u,z1),atY(u,z0)],tarWood)
    }
  }
  if(bays)crossingApron(b,s,crossing,bays,top)
  for(let j=0;j<6;j++){
    const u=crest-1.872+j*.936
    const y=3.884
    for(const side of [-1,1]){
      const w=.251*wide*side
      b.beam(atY(u,w,.19),point(at(u,w),y),.164,pine)
      b.beam(point(at(u,w),y),point(at(u,side*wide*.319),y+1.349),.216,teak)
    }
    b.beam(point(at(u,-wide*.261),y),point(at(u,wide*.261),y),.25,teak)
  }
  for(const side of [-1,1]){
    const z=side*wide*.319
    b.beam(point(at(crest-2.061,z),5.191),point(at(crest+3.291,z),5.191),.253,teak)
  }
}

export function westernQuays(scene:Scene) {
  const quays=site.quays.filter(q=>q.polygon.every(p=>p[0]<-85))
  const piers=quays.filter(q=>q.kind==='finger').map(q=>strip(q.polygon))
  const groups = new Map<string,ResidentBatch>(), posts:Landing[]=[]
  const region=(p:XZ)=>{
    const key=(p[1]<0?'shipyard ':'market ')+Math.floor(-p[0]/68)
    const b=groups.get(key)??new ResidentBatch(51362+groups.size)
    groups.set(key,b)
    return b
  }
  for(const q of quays) {
    if(q.kind==='quay') workingFace(region,q.polygon,posts,piers)
    if(q.kind==='slipway') slip(region(q.polygon[0]),strip(q.polygon))
  }
  piers.forEach((s,i)=>finger(region(s.p),s,posts,i))
  const crew=residentGroup(scene)
  for(const [name,b] of groups) {
    const mesh=crew.add(b,'Working quay · '+name)
    mesh.matrixAutoUpdate=false
  }
  crew.add(shipyard(),'Marine railway and salt loaders')
  return {posts,workers:crew.update}
}
