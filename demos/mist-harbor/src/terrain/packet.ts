import { BufferAttribute, BufferGeometry, Float16BufferAttribute, Sphere, Vector3, type Scene } from 'three'
import { paintedMesh } from '../paint.ts'
import type { Survey } from './survey.ts'
import type { XYZ } from '../atlas.ts'

export type Panel={
  name:string; shadow:boolean; positions:Float32Array; normals:Int16Array; colors:Uint16Array
  glow:Float32Array; indices:Uint16Array|Uint32Array; bounds:number[]
}
export type SitePacket={vertices:Float64Array;indices:Uint32Array;panels:Panel[]}

// Vectors are reconstituted only for the survey consumers. Render buffers
// are transferred, never JSON encoded or regenerated on the UI thread.
export function installSite(scene:Scene,packet:SitePacket):Survey {
  for(const p of packet.panels){
    const geometry=new BufferGeometry()
    geometry.setIndex(new BufferAttribute(p.indices,1))
    geometry.setAttribute('position',new BufferAttribute(p.positions,3))
    geometry.setAttribute('normal',new BufferAttribute(p.normals,3,true))
    geometry.setAttribute('color',new Float16BufferAttribute(p.colors,3))
    geometry.setAttribute('glow',new BufferAttribute(p.glow,1))
    geometry.boundingSphere=new Sphere(new Vector3().fromArray(p.bounds),p.bounds[3])
    const mesh=paintedMesh(p.name,geometry)
    mesh.castShadow=p.shadow
    mesh.userData.noShadow=!p.shadow
    scene.add(mesh)
  }
  function triples(data:Float64Array|Uint32Array) {
    const array:XYZ[]=[]
    for(let i=0;i<data.length;i+=3)array.push([data[i],data[i+1],data[i+2]])
    return array
  }
  return {vertices:triples(packet.vertices),indices:triples(packet.indices)}
}
