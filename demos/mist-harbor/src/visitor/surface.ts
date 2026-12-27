import { Box3, Mesh, InstancedMesh, SkinnedMesh, Sphere, Triangle, Vector3, Matrix4, Ray, type Scene } from 'three'
import { terrainHeight } from '../terrain.ts'
import { innerLevel } from '../atlas.ts'
import { lockLift } from '../weather/current.ts'

// Only the static scenery present when this index is created can stop the
// traveller. A moving story actor never acquires a dependency on this mesh.
const cell=(x:number,z:number)=>Math.floor(x/2)*4096+Math.floor(z/2)
const stride=2**24
type Surface={positions:Float32Array,indices:ArrayLike<number>,walkable:boolean}
const face=new Triangle(), foot=new Vector3(), near=new Vector3()

// 只给镜头用。每株树只记录种植矩阵的引用，枝叶共用近景网格。
function crownIndex() {
  type Tree={matrix:Matrix4,mesh:InstancedMesh,clusters:Sphere[],seen:number}
  const bins=new Map<number,Tree[]>()
  const chunk=3*12, slope=20, clearance=.13, aperture=.035, offset=.45
  // 过渡带宽为 (臂长 + 安全余量 - d) * (d + 偏移) / 斜率，取二次式的最大值。
  const padding=(length:number)=>aperture+(length+clearance+offset)**2/(4*slope)
  const margin=padding(9)
  let frame=0
  function add(mesh:InstancedMesh) {
    const g=mesh.geometry
    // 相邻面来自同一根枝条或一簇叶片。仅对靠近视线的小簇测三角形。
    const clusters:Sphere[]=[], box=new Box3(),ix=g.index!.array
    for(let i=0;i<ix.length;i+=chunk){
      box.makeEmpty()
      for(let j=i;j<Math.min(i+chunk,ix.length);j++)
        box.expandByPoint(near.fromBufferAttribute(g.attributes.position,ix[j]))
      clusters.push(box.getBoundingSphere(new Sphere()))
    }
    g.computeBoundingBox()
    for(const {matrix} of mesh.userData.plantings){
      box.copy(g.boundingBox!).applyMatrix4(matrix).expandByScalar(margin)
      const tree={matrix,mesh,clusters,seen:0}
      for(let x=Math.floor(box.min.x/12);x<=Math.floor(box.max.x/12);x++)
        for(let z=Math.floor(box.min.z/12);z<=Math.floor(box.max.z/12);z++){
          const key=x*4096+z
          let list=bins.get(key)
          if(!list)bins.set(key,list=[])
          list.push(tree)
        }
    }
  }
  // 旋转到枝尖前逐渐收臂。离轴间隙越大，允许的镜头距离越长。
  // 9 米臂长下最大过渡带宽小于 1.25 米，穿过枝间空隙时保留远景。
  function edge(ray:Ray,a:Vector3,b:Vector3,limit:number) {
    const gap=ray.distanceSqToSegment(a,b,near)
    if(gap>margin*margin)return limit
    const d=near.distanceTo(ray.origin)
    return Math.min(limit,d-clearance+Math.max(0,Math.sqrt(Math.max(0,gap))-aperture)*slope/(d+offset))
  }
  const span=new Box3(), bounds=new Box3(), end=new Vector3()
  function reach(ray:Ray,limit:number) {
    frame++
    span.makeEmpty().expandByPoint(ray.origin).expandByPoint(ray.at(limit,end))
    const pad=padding(limit)
    const {a,b,c}=face
    for(let x=Math.floor(span.min.x/12);x<=Math.floor(span.max.x/12);x++)
      for(let z=Math.floor(span.min.z/12);z<=Math.floor(span.max.z/12);z++){
        const list=bins.get(x*4096+z)
        if(!list)continue
        for(const tree of list){
          if(tree.seen===frame)continue
          tree.seen=frame
          const {matrix,mesh,clusters}=tree
          bounds.copy(mesh.geometry.boundingBox!).applyMatrix4(matrix).expandByScalar(pad)
          if(!bounds.intersectsBox(span)||!ray.intersectsBox(bounds))continue
          const p=mesh.geometry.attributes.position, ix=mesh.geometry.index!.array
          const scale=matrix.getMaxScaleOnAxis()
          for(let j=0;j<clusters.length;j++){
            const group=clusters[j]
            near.copy(group.center).applyMatrix4(matrix)
            const r=group.radius*scale+pad
            if(ray.distanceSqToPoint(near)>r*r||near.distanceToSquared(ray.origin)>(r+limit)**2)continue
            for(let i=j*chunk;i<Math.min((j+1)*chunk,ix.length);i+=3){
              a.fromBufferAttribute(p,ix[i]).applyMatrix4(matrix)
              b.fromBufferAttribute(p,ix[i+1]).applyMatrix4(matrix)
              c.fromBufferAttribute(p,ix[i+2]).applyMatrix4(matrix)
              if(ray.intersectTriangle(a,b,c,false,near))limit=Math.min(limit,near.distanceTo(ray.origin)-clearance)
              limit=edge(ray,a,b,limit)
              limit=edge(ray,b,c,limit)
              limit=edge(ray,c,a,limit)
            }
          }
        }
      }
    return limit
  }
  return {add,reach}
}

function inside(x:number,z:number) {
  const {a,b,c}=face
  const u=b.x-a.x, v=b.z-a.z, s=c.x-a.x, t=c.z-a.z
  const det=u*t-v*s
  if(Math.abs(det)<1e-7)return -Infinity
  const i=((x-a.x)*t-(z-a.z)*s)/det, j=((z-a.z)*u-(x-a.x)*v)/det
  if(i<-.0001||j<-.0001||i+j>1.0001)return -Infinity
  return a.y+(b.y-a.y)*i+(c.y-a.y)*j
}

export function walkingSurface(scene:Scene) {
  const groups:Surface[]=[],bins=new Map<number,number[]>()
  const trunks=new Map<number,number[][]>()
  const crowns=crownIndex()
  const identity=new Matrix4()
  scene.updateMatrixWorld(true)
  scene.traverse(o=>{
    if(o instanceof InstancedMesh&&o.userData.plantings)crowns.add(o)
    // The tree draw list changes with the camera. Use the planted positions
    // once so a trunk remains solid even while it is culled.
    for(const tree of o.userData.trunks??[]) {
      const [x,z,r]=tree
      for(let i=Math.floor((x-r-.3)/2);i<=Math.floor((x+r+.3)/2);i++)
        for(let j=Math.floor((z-r-.3)/2);j<=Math.floor((z+r+.3)/2);j++){
          const k=i*4096+j
          const list=trunks.get(k)??[]
          list.push(tree)
          trunks.set(k,list)
        }
    }
    if(!(o instanceof Mesh)||o instanceof InstancedMesh||o instanceof SkinnedMesh||o.userData.keepMaterial||!o.geometry.index)return
    if(/^(Offshore horizon|Working boats|Surveyed rock|Tidal cuts|Channel mark|Hawser|Agricultural terraces)|hardware$/.test(o.name))return
    const walkable=/^(Saltport|Working quay|South headland|High path|Salt pans|Clinic|Outer paths|Doorsteps|Town · kerbs|Hospital landing|Salt warehouse|Bascule leaf|Counterweighted bridge|Marine railway|Stone cut|Evaporator hall|Former weighing shed|Quay infirmary|Signal office|Cape windbreak)/.test(o.name)
    const p=o.geometry.attributes.position
    // Most street batches are already in world coordinates. Share their
    // immutable vertex data rather than duplicating it for collision.
    let positions:Float32Array
    if(o.matrixWorld.equals(identity)&&p.array instanceof Float32Array&&p.itemSize===3&&!('isInterleavedBufferAttribute' in p))positions=p.array
    else {
      positions=new Float32Array(3*p.count)
      const v=new Vector3()
      for(let i=0;i<p.count;i++)v.fromBufferAttribute(p,i).applyMatrix4(o.matrixWorld).toArray(positions,3*i)
    }
    groups.push({positions,indices:o.geometry.index.array,walkable})
  })
  function read(g:Surface,i:number) {
    const {indices,positions}=g
    face.a.fromArray(positions,indices[i]*3)
    face.b.fromArray(positions,indices[i+1]*3)
    face.c.fromArray(positions,indices[i+2]*3)
  }
  // A triangle number is local to its mesh. Buckets overlap by the body
  // radius, so a doorway on the grid boundary is tested from either side.
  let ready=false,building:Promise<void>|undefined
  function prepare(){return building??=build()}
  async function build() {
    const {a,b,c}=face
    let start=performance.now()
    for(const [id,g] of groups.entries()){
      for(let i=0;i<g.indices.length;i+=3){
        if((i&4095)===0 && performance.now()-start>9){
          await new Promise(resolve=>setTimeout(resolve,0))
          start=performance.now()
        }
        read(g,i)
        if(Math.max(a.y,b.y,c.y)<.1)continue
        const x0=Math.floor((Math.min(a.x,b.x,c.x)-.32)/2),x1=Math.floor((Math.max(a.x,b.x,c.x)+.32)/2)
        const z0=Math.floor((Math.min(a.z,b.z,c.z)-.32)/2),z1=Math.floor((Math.max(a.z,b.z,c.z)+.32)/2)
        for(let x=x0;x<=x1;x++)for(let z=z0;z<=z1;z++){
          const key=x*4096+z
          let list=bins.get(key)
          if(!list)bins.set(key,list=[])
          list.push(id*stride+i)
        }
      }
    }
    ready=true
  }
  const empty:number[]=[]
  // 脚尖连续几帧大多落在同一块铺石附近。把已访问的半米格里能支撑
  // 鞋底的面留下，碰撞和相机仍用带身体半径余量的完整两米格。
  const soles:Array<{ix:number,iz:number,faces:number[]} | undefined>=new Array(2048)
  function underfoot(x:number,z:number){
    const list=bins.get(cell(x,z))
    if(!list)return empty
    if(!ready||list.length<16)return list
    const ix=Math.floor(x*2),iz=Math.floor(z*2)
    const slot=(ix*37+iz)&(soles.length-1),cached=soles[slot]
    if(cached?.ix===ix&&cached.iz===iz)return cached.faces
    const faces:number[]=[]
    const {a,b,c}=face
    for(const code of list){
      const g=groups[Math.floor(code/stride)]
      if(!g.walkable)continue
      read(g,code%stride)
      const x0=Math.min(a.x,b.x,c.x),x1=Math.max(a.x,b.x,c.x)
      const z0=Math.min(a.z,b.z,c.z),z1=Math.max(a.z,b.z,c.z)
      // inside 允许两个重心坐标各向外延伸万分之一。
      const pad=.00021*Math.max(x1-x0,z1-z0)
      if(x1+pad<ix*.5||x0-pad>(ix+1)*.5||z1+pad<iz*.5||z0-pad>(iz+1)*.5)continue
      if(Math.abs((b.x-a.x)*(c.z-a.z)-(b.z-a.z)*(c.x-a.x))>=1e-7)faces.push(code)
    }
    soles[slot]={ix,iz,faces}
    return faces
  }
  // 脚底和投影也要取到桥面、台阶，不能用下方的海床或山坡代替。
  // 只有角色中心负责判定通行，脚尖探测不得改变人物的碰撞位置。
  function support(x:number,z:number,at:number) {
    let h=terrainHeight(x,z)
    if(h>at+.355)return NaN
    const list=underfoot(x,z)
    for(const code of list) {
      const g=groups[Math.floor(code/stride)]
      if(!g.walkable)continue
      read(g,code%stride)
      const y=inside(x,z)
      if(y<=h || y>at+.355 || y<at-.55)continue
      h=y
    }
    // 内港水面比外海高一米。按满闸判定，避免回放跳转后站进水里。
    if(h<at-.55||h<.35||h<innerLevel+.18&&h<lockLift(x,z,innerLevel,0)+.18)return NaN
    return h
  }
  function floor(x:number,z:number,at:number) {
    const h=support(x,z,at)
    if(!Number.isFinite(h))return NaN
    const key=cell(x,z)
    for(const [u,v,r,y,height=4] of trunks.get(key)??[])
      if(h<y+height&&h+1.73>y&&(x-u)**2+(z-v)**2<(r+.24)**2)return NaN
    for(const code of bins.get(key)??empty) {
      const g=groups[Math.floor(code/stride)]
      read(g,code%stride)
      const {a,b,c}=face
      if(Math.max(a.y,b.y,c.y)<h+.37||Math.min(a.y,b.y,c.y)>h+1.73)continue
      if(Math.min(a.x,b.x,c.x)>x+.245||Math.max(a.x,b.x,c.x)<x-.245||
         Math.min(a.z,b.z,c.z)>z+.245||Math.max(a.z,b.z,c.z)<z-.245)continue
      for(let dy=.57;dy<1.73;dy+=.31){
        foot.set(x,h+dy,z)
        face.closestPointToPoint(foot,near)
        if(foot.distanceToSquared(near)<.235**2)return NaN
      }
    }
    return h
  }
  // Move the lens inside the nearest intervening wall, roof, canopy or
  // hillside. The desired orbit is preserved while the obstruction passes.
  const ray=new Ray(), shoulder=new Vector3()
  function boom(target:Vector3,eye:Vector3) {
    const span=target.distanceTo(eye)
    ray.origin.copy(target)
    ray.direction.subVectors(eye,target).normalize()
    shoulder.set(-ray.direction.z,0,ray.direction.x).setLength(.145)
    let limit=span,lastCell=NaN
    for(let d=.1;d<limit+.2;d+=.2) {
      ray.at(d,foot)
      if(terrainHeight(foot.x,foot.z)>foot.y-.17){limit=Math.min(limit,d-.23);break}
      const key=cell(foot.x,foot.z)
      // 实例树随镜头切换细节，固定的树干记录在各级细节间保持一致。
      for(const [x,z,r,y,height=4] of trunks.get(key)??[]){
        if(foot.y>=y-.1&&foot.y<y+height&&(foot.x-x)**2+(foot.z-z)**2<(r+.15)**2){
          limit=Math.min(limit,d-.15)
          break
        }
      }
      if(key===lastCell)continue
      lastCell=key
      for(const code of bins.get(key)??empty) {
        read(groups[Math.floor(code/stride)],code%stride)
        for(let k=-1;k<=1;k++){
          ray.origin.copy(target).addScaledVector(shoulder,k)
          if(ray.intersectTriangle(face.a,face.b,face.c,false,near)){
            const q=near.distanceTo(ray.origin)
            if(q>.001)limit=Math.min(limit,q-.13)
          }
        }
      }
      ray.origin.copy(target)
    }
    // 最短臂长仍需留在墙的内侧。过近时上层会隐去旅人。
    return Math.max(.065,crowns.reach(ray,limit))
  }
  return {floor,support,boom,prepare}
}
export type WalkingSurface=ReturnType<typeof walkingSurface>
