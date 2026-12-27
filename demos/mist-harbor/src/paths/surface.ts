import { Float32BufferAttribute, ShapeUtils, Vector2, type Scene } from 'three'
import { stoneCourses, type Station } from './setts.ts'
import type { XYZ, XZ } from '../atlas.ts'
import { Batch } from '../paint.ts'
import { terrainSurvey } from '../terrain.ts'

export type Tint = (x:number,z:number) => number

function turn(a:XZ,b:XZ,p:XZ) {
  return (b[0]-a[0])*(p[1]-a[1]) - (b[1]-a[1])*(p[0]-a[0])
}

/** Split concave fields only. Most parcels and every ordinary street
 * section can be cut against the terrain in one pass. */
function convexPieces(points:XZ[]):XZ[][] {
  const n=points.length
  let left=false, right=false
  for(let i=0;i<n;i++){
    const d=turn(points[i],points[(i+1)%n],points[(i+2)%n])
    if(d>1e-7) left=true
    if(d<-1e-7) right=true
  }
  if(left && right) {
    return ShapeUtils.triangulateShape(points.map(([x,z])=>new Vector2(x,z)),[])
      .map(ids=>ids.map(i=>points[i]))
  }
  return [left ? points : [...points].reverse()]
}

function clip(poly:XYZ[],a:XZ,b:XZ) {
  const dx=b[0]-a[0], dz=b[1]-a[1]
  const distance=(p:XYZ)=>dx*(p[2]-a[1])-dz*(p[0]-a[0])
  let prev=poly[poly.length-1], d=distance(prev)
  const result: XYZ[]=[]
  for(const point of poly) {
    const h=distance(point)
    if((h>1e-7 && d< -1e-7)||(h< -1e-7 && d>1e-7)) {
      const u=d/(d-h)
      result.push([prev[0]+u*(point[0]-prev[0]),prev[1]+u*(point[1]-prev[1]),prev[2]+u*(point[2]-prev[2])])
    }
    if(h>=-1e-7)result.push(point)
    prev=point
    d=h
  }
  return result
}

const bucket=(x:number)=>Math.floor(x/16)
const key=(x:number,z:number)=>x*512+z

// 批次最终以 Float32 存储。接近切点的两个顶点可能在写入时
// 变成同一点，先按实际精度剔除这类零面积角，保留其余有效扇面。
function clean(tile:XYZ[]) {
  for(let j=0;j<tile.length && tile.length>=3;){
    const p=tile[(j+tile.length-1)%tile.length], q=tile[j], r=tile[(j+1)%tile.length]
    const x=Math.fround(p[0]),z=Math.fround(p[2])
    const area=(Math.fround(q[0])-x)*(Math.fround(r[2])-z)-
      (Math.fround(q[2])-z)*(Math.fround(r[0])-x)
    if(area< -1e-9)j++
    else {
      tile.splice(j,1)
      j=Math.max(0,j-1)
    }
  }
}

/** Clip every overlay to the actual island triangles. At a crest the road
 * and crops acquire the same cut and normals as the stone beneath them,
 * avoiding floating ribbons or buried switchbacks from endpoint interpolation.
 * The spatial index is discarded once all the districts are in the scene. */
export function paving() {
  const {vertices,indices}=terrainSurvey()
  const blocks=new Map<number,number[]>()
  const seen=new Uint32Array(indices.length)
  let serial=0
  for(let i=0;i<indices.length;i++){
    const t=indices[i], a=vertices[t[0]], b=vertices[t[1]], c=vertices[t[2]]
    const left=bucket(Math.min(a[0],b[0],c[0])), right=bucket(Math.max(a[0],b[0],c[0]))
    const top=bucket(Math.min(a[2],b[2],c[2])), bottom=bucket(Math.max(a[2],b[2],c[2]))
    for(let x=left;x<=right;x++) for(let z=top;z<=bottom;z++){
      const id=key(x,z)
      const group=blocks.get(id)
      if(group)group.push(i)
      else blocks.set(id,[i])
    }
  }

  const districts=new Map<number,{batch:Batch,uv:number[]}>()
  function cover(poly:XZ[],offset:number,tint:Tint,station?:Station) {
    for(const section of convexPieces(poly)){
      serial++
      const xs=section.map(p=>p[0]), zs=section.map(p=>p[1])
      const x0=Math.min(...xs),x1=Math.max(...xs),z0=Math.min(...zs),z1=Math.max(...zs)
      for(let x=bucket(x0);x<=bucket(x1);x++)for(let z=bucket(z0);z<=bucket(z1);z++){
        const faces=blocks.get(key(x,z))
        if(!faces)continue
        for(const i of faces) {
          if (seen[i]===serial)continue
          seen[i]=serial
          const t=indices[i], a=vertices[t[0]], b=vertices[t[1]], c=vertices[t[2]]
          if(Math.max(a[0],b[0],c[0])<x0||Math.min(a[0],b[0],c[0])>x1||
            Math.max(a[2],b[2],c[2])<z0||Math.min(a[2],b[2],c[2])>z1) continue
          let tile=[a,b,c]
          for(let j=0;j<section.length && tile.length>=3;j++){
            tile=clip(tile,section[j],section[(j+1)%section.length])
          }
          clean(tile)
          if(tile.length<3)continue
          const id=key(Math.floor(a[0]/178),Math.floor(a[2]/178))
          let group=districts.get(id)
          if(!group) {group={batch:new Batch(),uv:[]};districts.set(id,group)}
          group.batch.face(tile.map(([u,h,v])=>[u,h+offset,v]),tile.map(([u,,v])=>tint(u,v)))
          for(const [u,,v] of tile) {
            if(station)group.uv.push(...station(u,v))
            else group.uv.push(0,0,0)
          }
        }
      }
    }
  }
  function finish(scene:Scene) {
    for(const [id,{batch:b,uv}] of districts){
      const mesh=b.mesh('Saltport · ground cover '+id)
      mesh.geometry.setAttribute('street',new Float32BufferAttribute(uv,3))
      stoneCourses(mesh.material)
      mesh.userData.noShadow=true
      mesh.userData.pathRange=466
      mesh.userData.overview=true
      mesh.castShadow=false
      // 路口同一标高且只铺一次。保留深度写入，让坡顶遮住背坡。
      mesh.renderOrder=1
      mesh.material.polygonOffset=true
      mesh.material.polygonOffsetFactor=-.4
      mesh.material.polygonOffsetUnits=-1
      scene.add(mesh)
    }
  }
  return {cover,finish}
}
export type Paving=ReturnType<typeof paving>
