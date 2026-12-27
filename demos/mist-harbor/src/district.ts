import { footpaths } from './walk.ts'
import { approach } from './paths/entrance.ts'
import type { XZ } from './atlas.ts'
import { site } from './site.ts'
import { bankDistance } from './terrain/channel.ts'
import { naturalHeight } from './terrain/ridges.ts'

type Pad = { x:number; z:number; u:number; v:number; w:number; d:number; y:number; square:boolean; plaza:boolean }
type Stretch = { x:number; z:number; dx:number; dz:number; size:number; inverse:number; a:number; b:number; village:boolean; street:boolean }
type District = { pads:Pad[]; routes:Stretch[]; clear:XZ[][]; drainage:Stretch[] }

// Shared spatial bins for the survey, grading and planting passes. Not every
// sample should have to measure every terrace, field and country lane.
const blocks = new Map<number,District>()
const tile = (x:number) => Math.floor(x/16)
const blockAt = (x:number,z:number) => blocks.get(tile(x)*256 + tile(z))
function visit(footprint:XZ[],padding:number,add:(block:District)=>void) {
  const xs=footprint.map(p=>p[0]), zs=footprint.map(p=>p[1])
  const x0=tile(Math.min(...xs)-padding), x1=tile(Math.max(...xs)+padding)
  const z0=tile(Math.min(...zs)-padding), z1=tile(Math.max(...zs)+padding)
  for(let x=x0;x<=x1;x++) for(let z=z0;z<=z1;z++) {
    const key=x*256+z
    let block=blocks.get(key)
    if (!block) {
      block={pads:[],routes:[],clear:[],drainage:[]}
      blocks.set(key,block)
    }
    add(block)
  }
}

function fade(a:number,b:number,x:number) {
  const f=Math.max(0,Math.min(1,(x-a)/(b-a)))
  return f*f*(3-2*f)
}
const overlap=(a:number,b:number,t:number) => a + t*(b-a)
const rectangle=(x:number,z:number,x0:number,x1:number,z0:number,z1:number) =>
  Math.max(x0-x,x-x1,z0-z,z-z1)

export const worksDistance=(x:number,z:number) => rectangle(x,z,-96,-52,-116,-75)
export const saltDistance=(x:number,z:number) => rectangle(x,z,-274,-132,-180,-140)

/** Shared datum for the old west basin revetment, steps and quays. */
function harbour(x:number,z:number,y:number) {
  if (x > -71 || x < -461 || z < -121 || z > 113) return y
  const edge = -bankDistance(x,z)
  const shore = fade(-71,-84,x)*fade(-461,-438,x)*fade(-121,-97,z)*fade(113,88,z)
  return overlap(y,3.18,shore*fade(14,3.4,edge))
}

function shoulder(x:number,z:number,y:number) {
  if(x < -130 || x > 12 || z < 26 || z > 188)return y
  // The upper street turns across a spur here. Cut a ledge rather than
  // carrying the ridge through adjacent houses set only a few metres apart.
  const bench=17.55+.29*(x+110)+.06*(z-118)
  const terrace=fade(-125,-110,x)*fade(-46,-82,x)*fade(60,94,z)*fade(175,137,z)
  y=overlap(y,Math.min(y,bench),terrace)
  const slope = 8.2 + Math.max(0,z-42)*.397 + Math.max(0,x+37)*.063
  const amount = fade(-123,-80,x)*fade(12,-13,x)*fade(26,39,z)*fade(112,76,z)
  return overlap(y,Math.min(y,slope),amount)
}

// Cut a continuous shelf for the two rows of West Slope cottages. The
// survey samples opposite sides of a ravine; using their raw heights would
// put neighbouring thresholds up to ten metres apart across a cart lane.
// The six grades follow the bends of the old road between the orchards.
const villageLane=site.roads.find(r=>r.id==='R069')!
const villageLine=villageLane.points.slice(2,8)
const grades=[46.5,46.1,50.6,46.8,44.8,43.5]
const shelves=villageLine.slice(1).map(([x,z],i)=>{
  const [u,v]=villageLine[i],dx=x-u,dz=z-v
  return {u,v,dx,dz,inverse:1/(dx*dx+dz*dz),a:grades[i],b:grades[i+1]}
})
function villageDatum(x:number,z:number,y:number) {
  if(x < -812 || x > -534 || z < 75 || z > 201)return y
  let best=34*34,grade=y
  for (const l of shelves) {
    const dx=x-l.u,dz=z-l.v
    const t=Math.max(0,Math.min(1,(dx*l.dx+dz*l.dz)*l.inverse))
    const dist=(dx-t*l.dx)**2+(dz-t*l.dz)**2
    if(dist>=best)continue
    best=dist
    grade=overlap(l.a,l.b,t)
  }
  const distance=Math.sqrt(best)
  // A slight rise from the lane to each doorstep keeps the centreline
  // legible, then both outer verges merge back into the agricultural slope.
  return overlap(y,grade+.39*fade(villageLane.width/2+.52,7,distance),fade(34,13,distance))
}

function datum(x:number,z:number,y:number) {
  y=villageDatum(x,z,y)
  y=harbour(x,z,shoulder(x,z,y))
  if(z>214 && x < -572) {
    const steep=rectangle(x,z,-695,-609,258,306)
    const base=53+.44*Math.max(0,y-53)
    y=overlap(y,Math.min(base,y),fade(42,1,steep))
  }
  y=overlap(y,5.6,fade(14,3.4,saltDistance(x,z)))
  return overlap(y,7.2,fade(25,3.35,worksDistance(x,z)))
}

// All parcel polygons are rotated rectangles ordered along their frontage.
// A steep back lot and a neighbouring plaza may have different datums.
function terrace(loop:XZ[],y:number,square:boolean,plaza=false) {
  const [a,b,c]=loop, u=b[0]-a[0], v=b[1]-a[1]
  const width=Math.hypot(u,v), depth=Math.hypot(c[0]-b[0],c[1]-b[1])
  const x=(c[0]+a[0])/2, z=(c[1]+a[1])/2
  const pad:Pad = {x,z,u:u/width,v:v/width,w:.5*width,d:.5*depth,y:datum(x,z,y),square,plaza}
  visit(loop,6,b=>b.pads.push(pad))
  return pad
}

for (const square of site.squares) {
  if (square.kind!=='court' || square.polygon[0][0]<0) terrace(square.polygon,square.level,true,square.name==='钟楼广场')
}
function distanceToPad(p:Pad,x:number,z:number) {
  const u=x-p.x,v=z-p.z
  return Math.max(Math.abs(u*p.u+v*p.v)-p.w,Math.abs(v*p.u-u*p.v)-p.d)
}

// 相交道路共享测站。斜交和未落在折点上的丁字口也限制横向高差。
type Station = { x:number; z:number; y:number; fixed:boolean; size:number; road:string }
const stations=new Map<string,Station>()
const links:{a:Station;b:Station;limit:number}[]=[]
function station(x:number,z:number,size:number,road:string) {
  const key=x.toFixed(3)+','+z.toFixed(3)
  const old=stations.get(key)
  if(old) {
    old.size=Math.max(old.size,size)
    return old
  }
  let y=datum(x,z,naturalHeight(x,z))
  let fixed=worksDistance(x,z)<=4 || saltDistance(x,z)<=9 ||
    road==='R069' && x>=-778 && x<=-568
  if(road==='R036' && x>=-115 || road==='R037' && x>=-112) {
    y=3.18
    fixed=true
  }
  if(road==='R071' || x===-64 && z===52) {
    y=9.6+.02*(z-52)+3.5*fade(-18,1,x)
    fixed=true
  }
  if(x < -90 && x > -438 && z>=-97 && z<=88 && -bankDistance(x,z)<5.3) {
    y=3.18
    fixed=true
  }
  const plaza=blockAt(x,z)?.pads.find(p=>p.plaza)
  if(plaza) {
    const d=distanceToPad(plaza,x,z)
    y=overlap(y,plaza.y,fade(7,2,d))
    if(d<2)fixed=true
  }
  const point={x,z,y,fixed,size,road}
  stations.set(key,point)
  return point
}
const traces=site.roads.map(r=>{
  const size=r.width/2
  const line=[station(...r.points[0],size,r.id)]
  const grade=r.kind==='walk' ? (r.id>'R071' ? .53 : .32) : r.kind==='lane' ? .33 : .30
  for(let i=1;i<r.points.length;i++) {
    const [x,z]=r.points[i-1], dx=r.points[i][0]-x,dz=r.points[i][1]-z
    const length=Math.hypot(dx,dz),n=Math.ceil(length/5)
    for(let j=1;j<=n;j++) {
      const a=line[line.length-1], b=station(x+dx*j/n,z+dz*j/n,size,r.id)
      links.push({a,b,limit:grade*length/n})
      line.push(b)
    }
  }
  return {r,size,line}
})
const nodes=Array.from(stations.values()).sort((a,b)=>a.x-b.x)
for(let i=0;i<nodes.length;i++) {
  const a=nodes[i]
  for(let j=i+1;j<nodes.length;j++) {
    const b=nodes[j]
    if(b.x-a.x>9)break
    if(a.road===b.road)continue
    const d=Math.hypot(b.x-a.x,b.z-a.z)
    if(d<a.size+b.size+2.4)links.push({a,b,limit:.17*d})
  }
}
// 对陡折做平滑，超出纵坡限值的土方沿相邻测站摊开。
for(let pass=0;pass<120;pass++) {
  if(pass<8)for(const {line} of traces) {
    const prev=line.map(p=>p.y)
    for(let i=1;i<line.length-1;i++) {
      const a=line[i-1],p=line[i],b=line[i+1]
      if(p.fixed)continue
      const u=Math.hypot(a.x-p.x,a.z-p.z),v=Math.hypot(b.x-p.x,b.z-p.z)
      p.y=overlap(p.y,overlap(prev[i-1],prev[i+1],u/(u+v)),.52)
    }
  }
  for(const {a,b,limit} of links) {
    const delta=b.y-a.y
    if(Math.abs(delta)<=limit)continue
    const spoil=delta-Math.sign(delta)*limit
    if(!a.fixed)a.y+=spoil*(b.fixed?1:.5)
    if(!b.fixed)b.y-=spoil*(a.fixed?1:.5)
  }
}
for(const {r,line,size} of traces)for(let i=1;i<line.length;i++) {
  const a=line[i-1],b=line[i],x=a.x,z=a.z,dx=b.x-x,dz=b.z-z
  const segment={x,z,dx,dz,size,inverse:1/(dx*dx+dz*dz),a:a.y,b:b.y,
    street:r.id!=='R070' && (r.id!=='R084'||z>=53),village:r.id==='R069'}
  visit([[x,z],[b.x,b.z]],size+9,block=>block.routes.push(segment))
}
for(const stream of site.streams)for(let i=1;i<stream.length;i++) {
  const a=stream[i-1],b=stream[i],x=a[0],z=a[1],dx=b[0]-x,dz=b[1]-z
  const segment={x,z,dx,dz,size:1.3,inverse:1/(dx*dx+dz*dz),a:0,b:0,street:false,village:false}
  visit([a,b],4,b=>b.drainage.push(segment))
}
for (const poly of [...site.fields.map(f=>f.polygon),...site.gardens,...site.salterns,...site.quays.map(q=>q.polygon)])
  visit(poly,2.5,b=>b.clear.push(poly))

// 先在尚未切出宅基地的路基上取得落脚点，再限制门前高差。
const lots=site.buildings.map((b,i)=>{
  const a=approach(b,i)
  if(!a?.half)return
  return {y:urbanHeight(a.x,a.z,naturalHeight(a.x,a.z)),run:a.run}
})
for(let i=15;i<site.buildings.length;i++) {
  const b=site.buildings[i],pad=terrace(b.polygon,b.level,false),a=lots[i]
  if(a)pad.y=Math.min(a.y+(b.kind==='school'||b.kind==='church'?.29:.48)*a.run,Math.max(a.y+.08,pad.y))
}

function along(l:Stretch,x:number,z:number) {
  return Math.max(0,Math.min(1,((x-l.x)*l.dx+(z-l.z)*l.dz)*l.inverse))
}
function setback(l:Stretch,t:number,x:number,z:number) {
  const dx=x-l.x-l.dx*t, dz=z-l.z-l.dz*t
  return Math.sqrt(dx*dx+dz*dz)-l.size
}
function inside(polygon:XZ[],x:number,z:number) {
  let odd=false
  for(let i=0,j=polygon.length-1;i<polygon.length;j=i++) {
    const a=polygon[i],b=polygon[j]
    if ((a[1]>z)!==(b[1]>z) && x < (b[0]-a[0])*(z-a[1])/(b[1]-a[1])+a[0]) odd=!odd
  }
  return odd
}

export function inTown(x:number,z:number,room=2.2) {
  if (worksDistance(x,z)<room+.8 || saltDistance(x,z)<room+.8) return true
  const b=blockAt(x,z)
  if(!b)return false
  for(const p of b.pads)if(distanceToPad(p,x,z)<room+.25)return true
  for(const l of b.routes)if(setback(l,along(l,x,z),x,z)<room)return true
  for(const l of b.drainage)if(setback(l,along(l,x,z),x,z)<room*.67)return true
  for(const p of b.clear)if(inside(p,x,z))return true
  return false
}

/** Smaller elements at building lines and near the port. Broad spans in
 * the uncultivated hills preserve the gestures of the original survey. */
export function districtSpacing(x:number,z:number) {
  const core=rectangle(x,z,-470,-73,-144,187)
  const block=blockAt(x,z)
  if (block) {
    let spacing=13
    for (const p of block.pads) {
      const d=distanceToPad(p,x,z)
      if (Math.abs(d)<1.55) spacing=1.62
      else if (d<5) spacing=Math.min(spacing,2.86)
    }
    const nearLot=spacing<=2.86
    if (block.routes.length || block.drainage.length) spacing=Math.min(spacing,core<0?3.95:6.6)
    for (const r of block.routes) {
      const gap=setback(r,along(r,x,z),x,z)
      if(gap>=2)continue
      // Resolve the narrow bank between the kerb and a downhill foundation.
      if(r.street && nearLot && Math.abs(gap)<.85) {
        spacing=Math.min(spacing,.94)
        if(gap>-.36 && gap<.70) {
          const level=overlap(r.a,r.b,along(r,x,z))
          for(const p of block.pads) {
            if(p.square || Math.abs(distanceToPad(p,x,z))>.81)continue
            if(Math.abs(p.y-level)>.6) {
              const verge=distanceToPad(p,x,z)+gap
              spacing=Math.min(spacing,verge<.4?.092:verge<.62?.17:.36)
            }
            spacing=Math.min(spacing,.61)
          }
        }
      }
      if(r.street && gap>-.9)spacing=Math.min(spacing,2.74)
      spacing=Math.min(spacing,core<0&&z>46&&x<-96?1.76:3.47)
    }
    if (block.clear.length) spacing=Math.min(spacing,8)
    return spacing
  }
  return Math.min(21,4.9+Math.max(0,core)*.061)
}

export function urbanHeight(x:number,z:number,naturalY:number) {
  const salt=saltDistance(x,z), factory=worksDistance(x,z)
  if(factory<3.35)return 7.2
  if(salt<3.4)return 5.6
  const block=blockAt(x,z)
  let y=naturalY
  let paved=0, crown=0, village=0
  const townStreet=fade(-81,-97,x)*fade(-475,-442,x)*fade(36,48,z)*fade(198,183,z)
  if (block) {
    // Blend overlapping shoulders instead of letting road order decide the
    // elevation at a junction. A narrow depression receives each stream.
    let sum=0,total=0,most=0,deck=0,weights=0,coverage=0
    for (const l of block.routes) {
      const t=along(l,x,z), gap=setback(l,t,x,z)
      if (gap>8.5) continue
      if(l.village)village=Math.max(village,fade(1.12,.33,gap))
      if(l.street && gap<3.7) {
        // Extend the grade through each survey joint. Clamping the height
        // at both ends creates a flat spot every six metres on a hill.
        const station=((x-l.x)*l.dx+(z-l.z)*l.dz)*l.inverse
        const beyond=Math.abs(station-t)/Math.sqrt(l.inverse)
        const reach=fade(3.7,1.49,gap)
        const w=reach*fade(4.2,0,beyond)*fade(5.9,0,gap+l.size)**2
        const extension=(station-t)*(l.b-l.a)
        deck+=w*(overlap(l.a,l.b,t)+extension)
        weights+=w
        coverage=Math.max(coverage,reach)
      }
      const weight=overlap(fade(8,-.47,gap)**2,fade(3.4,.1,gap)**2*(l.size>=2?4:1),townStreet)
      paved=Math.max(paved,townStreet*fade(1.44,.44,gap))
      sum+=weight*overlap(l.a,l.b,t)
      total+=weight
      most=Math.max(most,Math.min(1,weight))
    }
    if (total>.001) y=overlap(y,sum/total,most)
    if(weights>.001)y=overlap(y,deck/weights,coverage)
    paved=Math.max(paved,coverage)
    crown=y
    for(const l of block.drainage) {
      const d=setback(l,along(l,x,z),x,z)
      if(d<2)y-=.26*fade(2,-.47,d)
    }
  }
  y=datum(x,z,y)
  if (block) {
    let pad:Pad|undefined, best=Infinity, plaza=1
    for (const p of block.pads) {
      const d=distanceToPad(p,x,z)
      if (d>4.9) continue
      if(p.square) {
        if(p.plaza)plaza=fade(-1.5,1.2,d)
        y=overlap(y,p.y,fade(4.85,.12,d)*(p.plaza?1:1-paved*fade(-.21,.58,d)))
      }
      else if(d<best) {pad=p;best=d}
    }
    // Hold the camber across the carriageway. Let the verge and the
    // entrance steps take the level change up to the next terrace.
    if(paved>0) y=overlap(y,crown,paved*plaza*fade(0,.115,best))
    if (pad) y=overlap(y,pad.y,fade(4.42,.84,best)*(1-Math.max(paved*fade(0,.115,best),village*fade(.05,.98,best))))
  }
  y=overlap(y,5.6,fade(7,3.4,salt))
  return overlap(y,7.2,fade(6,3.35,factory))
}

/** A slab may straddle a lot boundary even if its vertices all follow
 * the survey. Keep the whole facet under the lowest floor it touches. */
export function footingLimit(x:number,z:number,rx:number,rz:number) {
  const block=blockAt(x,z)
  let limit=Infinity
  if(block)for(const b of block.pads) {
    if(b.square)continue
    const u=x-b.x, v=z-b.z
    const along=Math.abs(u*b.u+v*b.v)
    const across=Math.abs(v*b.u-u*b.v)
    if(along<=b.w+Math.abs(rx*b.u)+Math.abs(rz*b.v)
      && across<=b.d+Math.abs(rx*b.v)+Math.abs(rz*b.u))limit=Math.min(limit,b.y+.018)
  }
  return limit
}

// At the toe of an upper lane one corner of a triangle can touch a
// foundation while its opposite vertex is already on the carriageway.
// Limit the excavation to a narrow sloping apron around that foundation.
export function apronLimit(x:number,z:number,limit:number) {
  const b=blockAt(x,z)
  if(!b || !b.routes.some(r=>r.street && setback(r,along(r,x,z),x,z)<.65))return limit
  let toe=Infinity
  for(const p of b.pads) {
    if(p.square)continue
    toe=Math.min(toe,p.y+.018+Math.max(0,distanceToPad(p,x,z)-.038)*5.5)
  }
  return Math.max(limit,toe)
}

// 避难所的斜坡从农舍背后穿过。宅基地回填不得覆盖原有路床。
const shelterPath=footpaths.c34.slice(1).map(([x,,z],i)=>{
  const [u,,v]=footpaths.c34[i],dx=x-u,dz=z-v
  return {u,v,dx,dz,inverse:1/(dx*dx+dz*dz)}
})
export function lotHeight(x:number,z:number,y:number) {
  const block=blockAt(x,z)
  if(!block)return y
  let street=0
  for(const l of block.routes) {
    if(l.street)street=Math.max(street,fade(2.8,.95,setback(l,along(l,x,z),x,z)))
  }
  if(street && z>42 && x<0) {
    y=overlap(y,urbanHeight(x,z,naturalHeight(x,z)),street*fade(42,46,z)*fade(0,-9,x))
  }
  let best=Infinity, limit=y
  for(const p of block.pads){
    if (p.square)continue
    const d=distanceToPad(p,x,z)
    if (d>=best || d>3.2)continue
    best=d
    limit=overlap(y,p.y,fade(3.2,.53,d)*(1-street*fade(.05,.51,d)))
  }
  if(limit>y && x>-35 && x<-12 && z>28 && z<35) {
    let gap=Infinity
    for(const l of shelterPath) {
      const dx=x-l.u,dz=z-l.v
      const t=Math.max(0,Math.min(1,(dx*l.dx+dz*l.dz)*l.inverse))
      gap=Math.min(gap,Math.hypot(dx-l.dx*t,dz-l.dz*t))
    }
    return overlap(y,limit,fade(1.48,2.26,gap))
  }
  return limit
}

export function urbanColor(x:number,z:number,y:number,normalY:number,base:number) {
  if(normalY<.76)return base
  if(saltDistance(x,z)<1)return 0x78664d
  if(worksDistance(x,z)<.5)return 0x5a5349
  const block=blockAt(x,z)
  if(!block)return base
  for (const p of block.pads) {
    if(distanceToPad(p,x,z)<.76)return z < -32 ? 0x625746 : 0x756149
  }
  for (const l of block.routes) {
    if(setback(l,along(l,x,z),x,z)<.58) return y>30 ? 0x5b533e : 0x7a664c
  }
  return base
}
