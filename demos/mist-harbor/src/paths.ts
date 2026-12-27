import { Mesh, type Scene, type Camera } from 'three'
import { runnels } from './terrain/runnels.ts'
import { doorsteps } from './paths/frontage.ts'
import { Batch } from './paint.ts'
import { highwalk } from './paths/highwalk.ts'
import { clinic } from './paths/clinic.ts'
import { ridge, west } from './paths/streets.ts'
import { customsBridge } from './paths/bascule.ts'
import { paving } from './paths/surface.ts'
import { islandRoutes } from './paths/island.ts'
import { arable } from './paths/crops.ts'
import { cliffRails } from './paths/cliffRails.ts'

/** Static surfaces are submitted by district. The time-varying actors and
 * public chart use the centre lines in walk.ts without importing the meshes. */
export function createPaths(scene: Scene) {
  function district(name: string, seed: number, build: (b: Batch) => void) {
    const b = new Batch(seed)
    build(b)
    scene.add(b.mesh(name))
  }
  district('South headland · trestles', 182, highwalk)
  district('High path · old salt steps', 411, ridge)
  district('Salt pans · lower streets', 835, west)
  district('Clinic · receiving court', 283, clinic)
  customsBridge(scene)
  const first=scene.children.length
  const surface=paving()
  runnels(surface)
  arable(scene,surface)
  const gaps=doorsteps(scene)
  islandRoutes(scene,surface,gaps)
  surface.finish(scene)
  cliffRails(scene)
  // The replay and camera are free to jump. Refresh visibility from the
  // current lens rather than carrying forward a previous district choice.
  const groups=scene.children.slice(first).flatMap(mesh=>{
    if(!(mesh instanceof Mesh))return []
    const sphere=mesh.geometry.boundingSphere!
    return [{mesh,sphere,range:mesh.userData.pathRange??324, retained:mesh.userData.overview}]
  })
  return (camera:Camera)=>{
    const scale=1+Math.max(0,camera.position.y-37)/112
    for(const {mesh,sphere,range,retained} of groups){
      const d=sphere.center.distanceToSquared(camera.position)
      mesh.visible=d<(range*(retained?scale:1)+sphere.radius)**2
      mesh.castShadow=!mesh.userData.noShadow && d<(145+sphere.radius)**2
    }
  }
}
