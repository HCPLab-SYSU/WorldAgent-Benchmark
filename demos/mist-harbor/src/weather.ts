import { Group, MathUtils, Vector2, Vector3, Vector4, type Object3D, type PerspectiveCamera,
  type Scene, type WebGLRenderer } from 'three'
import type { Frame } from './replayTypes.ts'
import { dawn, release } from './weather/dawn.ts'
import { lookingGlass } from './weather/lookingGlass.ts'
import { reach } from './weather/reach.ts'
import { tideMaps } from './weather/tideMaps.ts'
import { wash } from './weather/wash.ts'
import { lockLevel } from './lockLevel.ts'

/** Water, air and reflected geometry read one immutable replay frame. */
export function createWeather(scene: Scene, renderer: WebGLRenderer, shore: (x:number,z:number)=>number) {
  const sea = new Group()
  sea.name = 'Water and spray'
  const maps = tideMaps(shore)
  const reflection = lookingGlass(scene,renderer,sea)
  const inputs = {
    seconds: {value:0}, level: {value:0}, gates: {value:new Vector2()}, floodOpen:{value:0}, legacyLock:{value:0},
    vessel: {value:new Vector4()}, power: {value:0},
    ...maps.uniforms,
  }
  const air = dawn(inputs.seconds)
  sea.add(reach({...inputs,...reflection.uniforms}))
  const disturb = wash(sea,inputs)
  scene.add(air,sea)
  const position = new Vector3(), heading = new Vector3()
  return {
    update(frame: Frame, camera: PerspectiveCamera, boat: Object3D, speed: number,
           trail: readonly Vector3[], open: number, fine=false,
           west=Number(frame.items.west_gate?.state.open===true),
           flood=Number(frame.items.flood_gate?.state.open===true)) {
      inputs.seconds.value = frame.time
      inputs.level.value = lockLevel(frame)
      inputs.legacyLock.value=Number(!frame.items.flood_gate)
      inputs.gates.value.set(open,frame.items.flood_gate?west:1)
      inputs.floodOpen.value=frame.items.flood_gate?flood:west
      inputs.power.value = MathUtils.smoothstep(Math.abs(speed),.2,14)
      boat.getWorldPosition(position)
      heading.set(1,0,0).transformDirection(boat.matrixWorld)
      heading.y = 0
      heading.normalize()
      inputs.vessel.value.set(position.x,position.z,heading.x,heading.z)
      disturb(trail)
      reflection.expose(camera,inputs.level.value,fine)
    },
    dispose() {
      release(air)
      release(sea)
      maps.dispose()
      reflection.dispose()
    },
  }
}
