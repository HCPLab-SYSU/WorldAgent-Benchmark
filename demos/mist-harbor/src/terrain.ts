import { MathUtils, Mesh, type Camera, type Scene } from 'three'
import { bedrock, Sectors } from './terrain/stone.ts'
import { cliffs, islands, farShore } from './terrain/headlands.ts'
import { woodland } from './terrain/windbreaks.ts'
import { survey, surfaceOf, type Survey } from './terrain/survey.ts'
import { installSite, type SitePacket } from './terrain/packet.ts'
import { study } from './weather/gouache.ts'

export { ground } from './terrain/height.ts'
export { shore } from './terrain/channel.ts'

let land: Survey | undefined
let sample: ReturnType<typeof surfaceOf> | undefined

/** Immutable, shared topology for streets, fields and the terrain renderer. */
export function terrainSurvey() { return land ??= survey() }
export function terrainHeight(x:number,z:number) {
  sample ??= surfaceOf(terrainSurvey())
  return sample(x,z)
}

/** The inlet, the old salt pans and the open-sea hills are one cut in
 * the mainland. All dry elevations are derived from the same footpaths. */
export function createTerrain(scene: Scene,packet?:SitePacket) {
  const start=scene.children.length
  if(packet){
    land=installSite(scene,packet)
    sample=undefined
  }else bedrock(scene,terrainSurvey())
  if(study)for(const patch of scene.children.slice(start)){
    if(patch instanceof Mesh)patch.material.userData.groundWash=true
  }
  const patches=new Sectors()
  cliffs(patches)
  islands(patches)
  const canopy=woodland(patches,terrainHeight)
  patches.add(scene,'Headlands and shelter belts')
  // The distant coast is a horizon silhouette beyond the surveyed area.
  // Let it dissolve as the observer climbs to the overhead chart.
  const distant=new Sectors()
  farShore(distant)
  const first=scene.children.length
  distant.add(scene,'Offshore horizon')
  const horizon=scene.children.slice(first).filter((m):m is Mesh=>m instanceof Mesh)
  const trees=canopy.add(scene)
  return (camera:Camera)=>{
    trees(camera)
    const visibility=1-MathUtils.smoothstep(camera.position.y,140,350)
    for(const m of horizon) {
      m.visible=visibility>.001
      if(!Array.isArray(m.material))m.material.opacity=visibility
    }
  }
}
