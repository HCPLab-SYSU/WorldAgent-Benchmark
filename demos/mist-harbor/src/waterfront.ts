import type { Object3D, Scene } from 'three'
import type { Frame } from './replayTypes.ts'
import { lockLevel } from './lockLevel.ts'
import { pier } from './waterfront/landings.ts'
import { channelMark, lines, saltDerrick } from './waterfront/gear.ts'
import { gaugeFloat, lockWalls, works } from './waterfront/works.ts'
import { westernQuays } from './waterfront/harbour.ts'
import { fleet } from './waterfront/fleet.ts'

export function createWaterfront(scene: Scene) {
  const mark=channelMark(), derrick=saltDerrick(), shoe=gaugeFloat()
  scene.add(pier('wharf'),pier('hospital_dock'),works(),lockWalls(),mark.body,derrick.spar,shoe)
  const {posts,workers}=westernQuays(scene)
  fleet(scene,posts)
  const moor=lines(scene)
  return {
    workers,
    update(frame: Frame,boat: Object3D) {
      const {items,time}=frame
      const launch=items.evac_boat
      moor(boat,launch?.state.moored===true ? launch.holder.id : undefined)
      const level=items.lock_water?.state.water_level
      shoe.visible=typeof level==='number'
      if (typeof level==='number') shoe.position.y=lockLevel(frame)
      derrick.spar.visible=!!items.cargo_hoist
      derrick.block.rotation.z=.032*Math.sin(2.29*time)
      derrick.block.rotation.x=.017*Math.sin(1.71*time+.77)
      mark.float(time)
    },
  }
}
