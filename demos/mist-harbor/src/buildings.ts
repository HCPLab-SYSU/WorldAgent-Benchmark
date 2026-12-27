import type { Scene, PerspectiveCamera, Vector3 } from 'three'
import type { Frame, Replay } from './replayTypes.ts'
import { clinic } from './buildings/dispensary.ts'
import { pumpingGallery } from './buildings/pumphouse.ts'
import { quarter } from './buildings/quarter.ts'
import { ticketHall, windbreak } from './buildings/sheds.ts'
import { wireless } from './buildings/wireless.ts'
import { portTown } from './buildings/town.ts'

export function createBuildings(scene:Scene) {
  quarter(scene)
  const interiors=[ticketHall(scene),pumpingGallery(scene),windbreak(scene),clinic(scene)]
  const station=wireless(scene)
  const town=portTown(scene)
  return {
    update(camera:PerspectiveCamera,target:Vector3,frame:Frame,replay:Replay) {
      for(const house of interiors) house(camera,target)
      station(camera,target,frame,replay)
      town(camera,frame.time)
    },
  }
}
