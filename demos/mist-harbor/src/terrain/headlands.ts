import type { XYZ, XZ } from '../atlas.ts'
import { site } from '../site.ts'
import { Batch, shade } from '../paint.ts'
import { reefCentres, rim } from './channel.ts'
import { landHeight, workingEdge } from './height.ts'
import { fracture } from './ridges.ts'
import { pigment, type Sectors } from './stone.ts'
import { pine, gorse } from './botany.ts'
import { lockLift } from '../weather/current.ts'

const ferric = [0x514944,0x46403f,0x4b403d,0x504440,0x5b5048]
const slate = [0x423e40,0x474343,0x474348,0x4e4d4c,0x514c49]
const salt = [0x777364,0x867a68,0x686559,0x706762]
const pick=(b:Batch,set:number[])=>set[Math.floor(b.rng()*set.length)]
const mix=(a:number,b:number,u:number)=>a+(b-a)*u
const between=(a:XYZ,c:XYZ,t:number):XYZ=>[mix(a[0],c[0],t),mix(a[1],c[1],t),mix(a[2],c[2],t)]

// 岩层中段向海错出一道斜台。分割只在岩面内部，四条边和邻面共用原端点。
function shelf(b:Batch,a:XYZ,c:XYZ,d:XYZ,e:XYZ,lo:number,hi:number,k:number) {
  const dx=e[0]-a[0],dz=e[2]-a[2],width=Math.hypot(dx,dz)
  const flip=k<-.2
  const r=Math.min(1,(c[1]-a[1]+d[1]-e[1])*.5/width)
  const point=(u:number,t:number,lip:number):XYZ=>{
    const p=between(between(a,c,t),between(e,d,t),flip?1-u:u)
    p[0]+=dz*lip*r
    p[2]-=dx*lip*r
    return p
  }
  const h=.43+.16*k
  const left=point(.09,h-.14,.044), right=point(.91,h+.18,.036)
  const nose=point(.42-.16*k,h,.147), inner=point(.51-.16*k,h+.093,.019)
  const stain=pigment(hi,k>.22?0x808348:0x948370,.31)
  const [p,q,s,t]=flip?[e,d,c,a]:[a,c,d,e]
  b.face([p,left,nose,t],[lo,lo,shade(lo,.68),lo])
  b.face([t,nose,right],[lo,shade(lo,.72),hi])
  b.face([p,q,left],shade(hi,.92))
  b.face([left,q,inner],[lo,hi,lo])
  b.face([inner,q,s,right],[shade(lo,.86),hi,hi,lo])
  b.face([right,s,t],shade(hi,.84))
  b.face([left,inner,nose],[hi,stain,stain])
  b.face([nose,inner,right],[stain,shade(stain,.84),hi])
}

function band(b:Batch,a:XYZ[],c:XYZ[],dark:number,light:number,broken=false) {
  for(let i=0;i<a.length;i++) {
    const j=(i+1)%a.length, f=.89 + .15*b.rng()
    const lo=shade(dark,f),hi=shade(light,f)
    if (broken && f>.951 && c[i][1]-a[i][1]>.48 && c[j][1]-a[j][1]>.48)
      shelf(b,a[i],c[i],c[j],a[j],lo,hi,19*(f-.987))
    else b.face([a[i],c[i],c[j],a[j]],[lo,hi,hi,lo])
  }
}

/** A broken plate with a long cleavage plane and two unequal cut corners.
 * Local -z is the exposed side. Adjacent splinters share the bed's dip. */
function ledge(b:Batch,x:number,z:number,run:number,depth:number,rise:number,
  dip:number,col:number,water?:number) {
  const outline = [[-1,.35],[-.95,-.16-.39*b.rng()],[-.08-.69*b.rng(),-1],
    [.19+.62*b.rng(),-.94],[1,-.43+.54*b.rng()],[.51,.84],[-.46,.74]]
  const lean = .39*(b.rng()-.5), cant=.06+.17*b.rng()
  const taper=.46+.41*b.rng(), bevel=.06+.14*b.rng()
  const cut=(level:number,width:number,offset:number):XYZ[]=>outline.map(([u,v])=>
    [x+run*(u*width+Math.max(0,level)*lean),rise*(level+u*dip+v*cant),z+depth*(v*width+offset)])
  const top=cut(1,taper,.21)
  if (rise>.7) {
    const heel=cut(-.5-1/rise,1.03,0)
    const knee=cut(.16,.96,-.06)
    if(water!==undefined) {
      // 沿潮位收口，保留原岩层的倾角。蓝绿湿痕止于一条断续的淡色盐线。
      for(let i=0;i<knee.length;i++)knee[i][1]=Math.min(water+.56+.15*Math.sin(4*i+run),.26*top[i][1])
      const wash=knee.map((p,i):XYZ=>[p[0],p[1]-(.057+.061*Math.sin(i*2+depth)**2),p[2]])
      band(b,heel,wash,0x19292e,0x314344)
      for(let i=0;i<knee.length;i++){
        const j=(i+1)%knee.length
        const dye=Math.sin(i*3.7+run)>.1 ? 0x726f56 : 0x48524a
        b.face([wash[i],knee[i],knee[j],wash[j]],[0x374544,dye,0x48524a,0x303e3d])
      }
    } else band(b,heel,knee,0x333236,pigment(col,0x38373c,.41))
    const lip=cut(1-bevel,taper+.14,.04)
    // One or two joints continue above the rest of the split.
    for (const p of lip) p[1]-=rise*.24*b.rng()
    const close=run<8 && depth<8
    band(b,knee,lip,water!==undefined?pigment(col,0x27343c,.64):shade(col,.86),shade(col,1.09),close && rise>1.45)
    band(b,lip,top,shade(col,.91),shade(col,1.06))
    // A narrow failure along the leading edge. One face catches the
    // light, the other breaks into shadow; taper to a point at each end.
    if (rise>1.35) {
      const i=dip<0?3:2, side=i===2?1:-1
      const [ax,ay,az]=lip[i], [cx,cy,cz]=knee[i]
      const middle:XYZ=[mix(ax,cx,.31),mix(ay,cy,.31),mix(az,cz,.31)-.084*depth]
      const inside:XYZ=[middle[0]+side*.12*run,middle[1]-.06*rise,middle[2]+.11*depth]
      const outside:XYZ=[middle[0]-side*.12*run,middle[1]+.09*rise,middle[2]+.14*depth]
      b.face([lip[i],middle,inside],shade(col,.65))
      b.face([inside,middle,knee[i]],shade(col,.74))
      b.face([lip[i],outside,middle],shade(col,1.14))
      b.face([middle,outside,knee[i]],shade(col,1.04))
    }
  } else {
    // Slabs that have broken loose settle on a long side. Tuck the base
    // into the bank so they cannot form a row of upright columns.
    const sole=cut(-.63-.19/rise,.56,.33), widest=cut(.13,1,0)
    for (let i=0;i<sole.length;i++) {
      const j=(i+1)%sole.length
      b.face([sole[i],widest[i],widest[j],sole[j]],shade(col,.8))
    }
    b.face(sole,shade(col,.66))
    band(b,widest,top,shade(col,.89),col)
  }
  const cap=rise>1.4 && b.rng()<.22 ? 0x665e43 : shade(col,1.07)
  b.face(top,cap)
}

/** The cutting behind the trestles has two distinct exposures, above and
 * below the walk. Read their heights from the slope. Leave both rails,
 * the lighthouse apron and the lock machinery clear, including the toes. */
function cuttings(sectors:Sectors) {
  const b=sectors.at(0,17)
  for (let x=-26;x<48;x+=.68+1.42*b.rng()) {
    for (let z=12.7;z<26;z+=.55) {
      if (workingEdge(x,z)<.61) continue
      const floor=landHeight(x,z-.66), peak=landHeight(x,z+.82)
      if (peak-floor<1.34 || b.rng()<.23) continue
      const width=.52+1.16*b.rng(), depth=.57+.37*b.rng()
      const clear=[-1,0,1].every(s=>[-1,1].every(t=>
        workingEdge(x+s*width*1.16,z+t*depth*1.12)>.04))
      if (!clear) continue
      const rise=(peak-floor)*(.56+.31*b.rng())
      const pitch=.24*fracture(x*.72,z)
      b.at(x,floor-.12,z,.26*(b.rng()-.5),()=>{
        ledge(b,0,0,width,depth,rise,pitch,pick(b,ferric))
        if (b.rng()<.71) {
          ledge(b,width*.5,-depth*.32,width*.48,depth*.72,rise*.61,pitch,pick(b,slate))
        }
      })
      z+=2
    }
  }
  // Lower, broken scree along the foot of the steeper runs.
  for (let x=-17;x<48;x+=.35+.71*b.rng()) {
    for (let z=12.43;z<23;z+=.35) {
      if (workingEdge(x,z)<.54) continue
      const y=landHeight(x,z)
      if (landHeight(x,z+.91)-y<1.05 || fracture(2*x,z)<-.26) continue
      // Seat at the downhill edge; in the steepest cuts the centre is
      // already well above the trail-side contact point.
      const seat=Math.min(y-.23,landHeight(x,z-.31)-.13)
      b.at(x,seat,z,b.rng()-.5,()=>{
        const h=.25+.43*b.rng()
        ledge(b,0,0,.23+.36*b.rng(),.41,h,.24,pick(b,ferric))
        ledge(b,-.28,-.14,.27,.3,h*.64,-.18,pick(b,ferric))
      })
      z+=2
    }
  }
}

function worked(x:number,z:number) {
  if (x>=37 && x<=42.3 && Math.abs(z)<10.35) return true
  if (x>=-434 && x < -51 && z > -96 && z < 99) return true
  if (z >= -18.8 && z<=0 && x<37.5) return true
  if (z<14.2 && z>0 && x>=-6.2 && x<42) return true
  if (z>=14 && z<19.5 && x<=-34) return true
  return x>65.8 && z>18 && z<38.4
}

/** Three offset buttresses on the exposed shoulder of the northern horn.
 * They rise from inside the surveyed rock, clear of the workshop apron. */
function northHorn(b:Batch) {
  b.at(37,17,-33,-2.14,()=>{
    ledge(b,-1,0,7.1,7.5,28,-.045,0x484346)
    ledge(b,-4,-3.7,3.4,4.7,24,-.11,0x433f43)
    ledge(b,4.8,-4.2,4.1,5.6,18,.09,0x504b48)
    ledge(b,2,-6.8,2.2,3.6,15,.12,0x474447)
    ledge(b,9,-2.8,2.8,3.9,13,.06,0x474443)
  })
}

// Jointed slabs along the two ridgelines. The wide cap leans inland, while
// the beds below it shear along a common fault. The feet are buried in the
// existing hill, with the lowest exposed corners clear of both hill roads.
type Bedding = [x:number,z:number,width:number,depth:number,cap:number,base:number,
  yaw:number,dip:number,sod:number]
const fishersRidge:Bedding[]=[
  [-43,116,15,16,69,24,.15,-.17,.26],
  [-51,115,10,11,68.3,31,-.19,-.19,.79],
  [-44,104,11,6,65,32,-.23,-.08,.47],
  [-34,103,10,5,55,28,.29,-.31,.12],
  [-53,107,9,6,61,29,-.37,-.24,.12],
  [-59,113,5,7,55,32,.24,-.13,.49],
  [-58,124,5,7,62,35,-.12,.11,.17],
  [-51,133,9,10,61,33,.22,.18,.59],
  [-36,134,11,12,57,33,-.26,.23,.27],
  [-27,118,10,12,60,26,.31,-.36,.16],
  [-21,107,6,7,48,21,.41,-.21,.61],
  [-15,112,5,8,42,18,-.3,-.12,.12],
  [-17,124,9,8,45,21,.39,-.28,.46],
  [-32,149,11,8,46,25,.35,.15,.13],
  [-55,105,6,4.8,50,29,.11,-.4,.66],
  [-57,117,7,7,53,36,-.18,.39,.56],
  [-20,114,10,5,49,20,.54,-.52,.33],
  [-32,101,8,4,46,26,-.04,-.42,.21],
  [-15,117,7,6,36,23,.84,-.39,.72],
]
const southernRidge:Bedding[]=[
  [-326,237,24,17,76,27,-.17,.38,.38],
  [-304,233,21,12,66,21,.31,-.27,.62],
  [-284,234,18,11,65,24,.12,-.36,.16],
  [-322,224,19,8,59,24,.13,.39,.21],
  [-342,221,15,8,51,22,.04,.38,.62],
  [-388,231,28,14,81,24,-.29,-.11,.34],
  [-359,229,22,10,72,21,.11,-.31,.5],
  [-412,218,15,10,74,30,.17,.14,.1],
  [-177,246,18,15,71,35,.17,.08,.15],
  [-141,234,19,13,63,26,-.16,-.15,.56],
  [-369,216,21,9,65,25,-.13,-.38,.26],
  [-348,221,14,8,61,25,.15,-.32,.56],
  [-295,227,9,9,57,29,-.07,.52,.14],
  [-431,227,25,16,94,41,.17,.27,.45],
  [-453,206,19,14,84,36,.26,-.35,.51],
]

function escarpment(b:Batch,slabs:Bedding[]) {
  const outline:XZ[]=[[-.97,.4],[-.91,-.52],[-.36,-1],[.54,-.91],[1,-.32],[.88,.61],[.12,.92],[-.68,.88]]
  for (const [x,z,w,d,h,base,yaw,dip,sod] of slabs) b.at(x,base,z,yaw,()=>{
    const rise=h-base, stone=pick(b,[0x38363b,0x413e40,0x3f3939,0x45413f])
    const seam=outline.map(()=>.89+.11*b.rng())
    const layer=(t:number,r:number,shift:number):XYZ[]=>outline.map(([u,v],i)=>[
      w*(u*r*seam[i]+shift), rise*t+u*w*dip+v*d*.13, d*(v*r*seam[i]+shift*.41)])
    const drift=.13+.29*b.rng()
    const foot=layer(0,1,0), shoulder=layer(.49,.91,drift*.23)
    const rim=layer(.86,.74,drift*.83), crown=layer(1,.51,drift)
    for(let i=0;i<rim.length;i++){
      rim[i][1]-=rise*.09*b.rng()
      shoulder[i][1]-=rise*.21*b.rng()
      crown[i][1]-=rise*.058*b.rng()
    }
    band(b,foot,shoulder,shade(stone,.72),stone,true)
    band(b,shoulder,rim,stone,shade(stone,1.18),true)
    band(b,rim,crown,shade(stone,.93),shade(stone,1.16))
    const cap=pigment(0x484744,0x868248,sod)
    b.face(crown,seam.map(k=>shade(cap,.78+2.2*(k-.88))))
    for(let i=0;i<rim.length;i++){
      const j=(i+1)%rim.length
      const edge=crown[i],next=crown[j],knee=shoulder[i]
      if((i+1)%3===0){
        const joint=between(knee,rim[i],.46)
        joint[0]+=w*outline[i][0]*.079
        joint[2]+=d*outline[i][1]*.082
        const dark=between(knee,shoulder[j],.18)
        b.face([joint,rim[i],dark],shade(stone,.6))
        b.face([joint,dark,knee],shade(stone,.7))
        b.face([joint,knee,rim[i]],shade(stone,1.3))
      }
      // Only the leeward corners hold soil. Wrap the grass just over the
      // break of slope so it still reads against the sky at sea level.
      if(b.rng()>sod)continue
      const apron=between(edge,rim[i],.18+.22*b.rng())
      apron[0]+=w*.021*outline[i][0]
      apron[2]+=d*.021*outline[i][1]
      const turn=between(next,rim[j],.081)
      const turf=pick(b,[0x807741,0x77753e,0x89854c])
      b.face([edge,next,turn,apron],[turf,turf,shade(turf,.78),shade(turf,.73)])
    }
  })
}

/** Break away material around sheltered coves. Never narrow the controlled
 * cuts, protrude into the ferry berths or bridge the upper and outer basins. */
export function cliffs(sectors:Sectors) {
  cuttings(sectors)
  northHorn(sectors.at(37,-33))
  escarpment(sectors.at(-44,113),fishersRidge)
  escarpment(sectors.at(-318,228),southernRidge)
  for(let i=0;i<rim.length;i++) {
    const [x,z]=rim[i], [a,c]=rim[(i+1)%rim.length]
    const angle=Math.atan2(c-z,a-x), length=Math.hypot(a-x,c-z)
    const inReach=Math.abs(x)<96 && Math.abs(z)<101
    if (length<1.2 || worked((x+a)*.5,(z+c)*.5)) continue
    const nearBay = inReach && (z < -20 || z>7 && z<54)
    const exposure=fracture(.22*(x+a),.22*(z+c))
    if (!nearBay && exposure<-.19) continue
    const n=Math.ceil(length/(inReach?3.9:19.3))
    const b=sectors.at(x,z)
    for (let j=0;j<n;j++) {
      const t=(j+.44+.11*b.rng())/n
      const u=mix(x,a,t),v=mix(z,c,t), supply=landHeight(u,v)
      if(worked(u,v) || supply<1.03)continue
      const h=supply*(.43+.55*b.rng())
      const reach=length/n
      const depth=inReach ? Math.min(2.4,.78+h*.47) : 3.5+Math.min(11,h*.6)
      const colour=pick(b,v<-8?slate:ferric), pitch=.22*fracture(u,v)
      // The coastline winds with water on its left. Make the splinters
      // descend seaward, where they can interrupt the vertical bank.
      const water=nearBay ? lockLift(u,v,0,1) : undefined
      b.at(u,0,v,Math.PI-angle+.28*(b.rng()-.5),()=>{
        ledge(b,0,-.07*depth,reach*(.58+.53*b.rng()),depth,h,pitch,colour,water)
        if (!inReach || supply<2.2) return
        const spur=.16+.57*b.rng()
        ledge(b,.37*reach,-.62*depth,reach*spur,depth*.74,h*(.12+.42*b.rng()),pitch,pick(b,slate),water)
        const count=Math.floor(5*b.rng())
        for (let k=0;k<count;k++) {
          const w=.33+1.05*b.rng()
          ledge(b,(b.rng()-.5)*reach,-(.8+.47*b.rng())*depth,w,w*.69,
            .08+w*(.14+.45*b.rng()),pitch,pick(b,slate))
        }
      })
    }
  }
}

function stump(b:Batch,p:XYZ) {
  const [x,y,z]=p
  b.tube([x,y-.93,z],[x,y+.34,z],1.18,0x5e5146,1.04,8)
  b.tube([x,y+.34,z],[x,y+2.08,z],.9,0x8d7b63,.71,8)
  b.tube([x,y+2.08,z],[x,y+2.51,z],.72,0x713c30,.68,8)
  for (const a of [.6,1.42,3.35,5.44]) {
    const u=x+.37*Math.cos(a),v=z+.37*Math.sin(a)
    b.tube([u,y+2.45,v],[u+.16,y+2.91+.96*b.rng(),v+.31],.05,0x3f3833,.029,5)
  }
}

/** Every offshore footprint comes from the chart. The intertidal ledge,
 * tilted fracture planes and leaning crest share the same centre of mass. */
export function islands(sectors:Sectors) {
  const thickets:{brush:Batch,foot:XYZ,h:number}[]=[]
  for (const footprint of site.islets) {
    const n=footprint.length
    const x=footprint.reduce((s,p)=>s+p[0],0)/n, z=footprint.reduce((s,p)=>s+p[1],0)/n
    const b=sectors.at(x,z)
    const radius=footprint.reduce((s,p)=>s+Math.hypot(p[0]-x,p[1]-z),0)/n
    const rock=reefCentres.find(r=>Math.hypot(x-r.x,z-r.z)<2)
    const h=rock ? rock.rise : radius*(.42+.76*b.rng())
    const axis:XZ=[.32+.4*b.rng(),-.21+.56*b.rng()]
    const shoulder=footprint.map(([u,v])=>((u-x)*axis[0]+(v-z)*axis[1])/radius)
    const slice=(f:number,w:number,ang:number):XYZ[]=>footprint.map(([u,v],j)=>{
      const y=h*(f+ang*shoulder[j])
      return [mix(x,u,w)+f*.11*radius,y,mix(z,v,w)-f*.05*radius]
    })
    const base:XYZ[]=footprint.map(([u,v])=>[u,-1.64,v])
    const wash=slice(0,1,0), edge=slice(.19,.97,.11)
    const cap=slice(.67,.76,.34), top=slice(.91,.41,.13)
    const stone=pick(b,z>0?ferric:slate), dye=shade(stone,1.08)
    band(b,base,wash,0x2d292a,0x293538)
    band(b,wash,edge,0x343536,shade(stone,.85))
    band(b,edge,cap,stone,dye)
    band(b,cap,top,shade(stone,.93),dye)
    const crest:XYZ=[x+radius*.17,h*.97,z-.063*radius]
    // On larger unoccupied skerries the lee half of a rock shelf can
    // shelter a small, salt-pruned stand. Keep the ruined beacon alone.
    if(radius>11 && h>5 && !rock) {
      const start=Math.floor(Math.abs(x+z))%n
      for(let j=0;j<5;j++) {
        const edge=top[(start+j)%n],f=.36+.118*j
        const foot=crest.map((q,k)=>mix(q,edge[k],f)) as XYZ
        foot[1]-=.12
        thickets.push({brush:b,foot,h:Math.min(8.6,.36*radius)*[.77,1.11,.66,.47,.34][j]})
      }
    }
    for(let i=0;i<n;i++){
      const j=(i+1)%n
      b.face([top[i],crest,top[j]],shade(h>6 ? 0x645a3d : pick(b,salt),.8+.19*b.rng()))
      if (radius>7 && i%3===1) {
        const [u,y,v]=top[i]
        if (h>16) pine(b,[u,y-.32,v],3.4+b.rng()*5.67,false)
        else gorse(b,[u,y-.21,v],.59+.94*b.rng())
      }
    }
    if (rock?.id==='abandoned_beacon') stump(b,crest)
  }
  for(const {brush,foot,h} of thickets)pine(brush,foot,h,false)
}

/** The next coast across open water. Keep a wide pass off the leading
 * light, with only the low, uninhabited end of the nearer cape above it.
 * The rear slopes are closed as well: they can be seen from sea and air. */
export function farShore(sectors:Sectors) {
  const treeline:{brush:Batch,foot:XYZ,h:number}[]=[]
  const chains: [number,number,number,number[],number][] = [
    [523,-296,22,[0,8,17,25,33,31,29,35,37,43,67,64,55,78,79,63,42,43,40,28,23,21,17,7,0],.1],
    [458,119,17,[0,14,21,18,34,36,49,51,63,49,34,35,31,19,22,6,0],.27],
    [354,-138,11,[0,6,7,11,13,9,15,20,19,18,32,25,26,27,16,19,13,11,6,7,5,0],-.08],
    [319,77,6,[0,4,6,7,9,10,16,18,17,14,15,11,7,6,5,0],-.23],
  ]
  for(const [x,z,step,shape,lean] of chains) {
    const b=sectors.at(x,z)
    let previous:XYZ[]=[]
    // Break steep steps into a blunt brow and a near-vertical drop. Small
    // shelves are narrower near the top of a ridge than at its foot.
    const skyline = shape.flatMap((h,j)=>{
      if (!j || Math.abs(h-shape[j-1])<step*.46) return [[j,h]]
      const brow = Math.max(h,shape[j-1])*(.85+.14*b.rng())
      return [[j-(h>shape[j-1] ? .68 : .32),brow],[j,h]]
    })
    for(const [j,h] of skyline){
      const height=h-.5
      const u=x+step*(j*lean+.42*b.rng())
      const v=z+j*step
      const width=step*(.9+.97*b.rng())+.66*height
      const row:XYZ[]=[
        [u-width,-2,v],[u-.87*width,.19*height,v+.19*step*b.rng()],
        [u-.53*width,height*(.42+.22*b.rng()),v],
        [u-.27*width,height*(.63+.31*b.rng()),v],[u,height,v],
        [u+.27*width,.72*height,v+.16*step],[u+.86*width,-1,v],
      ]
      // Exposed summits remain bare. The ridge between two sampled
      // stations supplies exact roots for overlapping silhouettes.
      if(previous.length && h>6 && previous[4][1]>7 && Math.sin(j*.94+x)>.04) {
        const width=step>12?5:3
        for(let t=0;t<width;t++){
          const foot=previous[4].map((q,k)=>mix(q,row[4][k],(t+.4)/width)) as XYZ
          const height=(step>12?9.7:5.8)*(.86+.33*Math.cos(4.3*t+j*7))
          // At 300–600 m the crossed trunk is thinner than a pixel.
          // Sink the lowest branches into the skyline and close the gap
          // with a tapered skirt of low scrub, even at tablet resolution.
          foot[1]-=height*(.13+.049*Math.sin(3.7*t+j))
          treeline.push({brush:b,foot,h:height})
        }
      }
      if(previous.length) for(let k=1;k<row.length;k++) {
        const color=shade(k===1?0x33373b:0x404447,.87+.22*b.rng())
        b.face([previous[k-1],previous[k],row[k]],color)
        b.face([previous[k-1],row[k],row[k-1]],shade(color,.91))
      }
      previous=row
    }
  }
  for(const {brush,foot,h} of treeline) {
    const [x,y,z]=foot
    const crown:XYZ=[x,y+.62*h,z]
    for(const [u,v] of [[.147,.09],[-.084,.161]]) {
      brush.face([[x-u*h,y,z-v*h],[x+u*h,y,z+v*h],crown],0x394339)
    }
    pine(brush,foot,h,false)
  }
}
