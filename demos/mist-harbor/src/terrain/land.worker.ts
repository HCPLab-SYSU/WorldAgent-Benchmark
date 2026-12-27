import { Mesh, Scene } from 'three'
import { survey } from './survey.ts'
import { bedrock } from './stone.ts'
import type { SitePacket } from './packet.ts'

const site=survey()
const scene=new Scene()
bedrock(scene,site)
const vertices=new Float64Array(site.vertices.length*3), indices=new Uint32Array(site.indices.length*3)
site.vertices.forEach((p,i)=>vertices.set(p,i*3))
site.indices.forEach((p,i)=>indices.set(p,i*3))
const data:SitePacket={vertices,indices,panels:[]}
const transfer:Transferable[]=[vertices.buffer,indices.buffer]
for(const mesh of scene.children) {
  if(!(mesh instanceof Mesh))continue
  const g=mesh.geometry,attrs=g.attributes,s=g.boundingSphere
  const positions=attrs.position.array,normals=attrs.normal.array,colors=attrs.color.array
  const glow=attrs.glow.array,indices=g.index.array
  data.panels.push({name:mesh.name,shadow:mesh.castShadow,positions,normals,colors,glow,indices,
    bounds:[...s.center.toArray(),s.radius]})
  transfer.push(positions.buffer,normals.buffer,colors.buffer,glow.buffer,indices.buffer)
}
self.postMessage(data,{transfer})
