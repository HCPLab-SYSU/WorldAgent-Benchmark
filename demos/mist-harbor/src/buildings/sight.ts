import { MathUtils, type Mesh, type PerspectiveCamera, type Scene, Vector3 } from 'three'
import { Batch, setOpacity } from '../paint.ts'

type Plan = readonly [x:number, y:number, z:number, width:number, depth:number]
type Axis = 'x' | 'y' | 'z'
type Draw = (b:Batch) => void

/** Each screen is a piece of construction: a wall with its reveals and
 * pipework, a party wall, or a complete roof including rafters and stacks. */
type Screen = {
  object: Mesh
  axis: Axis
  level: number
  width: number
  offset: number
}

const { smoothstep } = MathUtils
const a = new Vector3(), b = new Vector3()

/** All elevations use local metres above finished floor. Screens are cut by
 * the current sight line, so an orbit still works with the clock frozen. */
export function building(scene: Scene, name: string, plan: Plan, height: number) {
  const [x, y, z, w, d] = plan
  const origin = new Vector3(x, y, z)
  const screens: Screen[] = []
  function staticWork(title: string, draw: Draw) {
    const batch = new Batch()
    draw(batch)
    const mesh = batch.mesh(name + ' / ' + title)
    mesh.position.copy(origin)
    scene.add(mesh)
    return mesh
  }
  function screen(title: string, axis: Axis, level: number, draw: Draw, offset = 0, width = axis === 'z' ? w : d) {
    const object = staticWork(title, draw)
    screens.push({ object, axis, level, width, offset })
    return object
  }

  // A roof and its upper storeys occupy a volume, a wall a narrow plane.
  // Leave the far wall up behind the subject even at a steep pitch.
  function interior(p: Vector3) {
    return 1 - smoothstep(Math.max(Math.abs(p.x) - w / 2, Math.abs(p.z) - d / 2, -p.y - .3, p.y - height), -.08, .56)
  }
  function update(camera: PerspectiveCamera, aim: Vector3) {
    a.subVectors(camera.position, origin)
    b.subVectors(aim, origin)
    // Looking up at the belfry or the upper storey from the quay is an
    // exterior shot. Only a low target can signal an indoor activity.
    const subject=interior(b)*(1-smoothstep(b.y,2.332,2.842))
    const focus = Math.max(interior(a), subject * (1 - smoothstep(a.distanceTo(b), 11.8, 14.2)))
    for (const s of screens) {
      let cut = 0
      if (focus) {
        const p = a[s.axis] - s.level, q = b[s.axis] - s.level
        if (s.axis === 'y') {
          cut = smoothstep(Math.max(p, q), -.36, -.09)
        } else {
          const t = p === q ? 0 : MathUtils.clamp(p / (p - q), 0, 1)
          const u = s.axis === 'x' ? 'z' : 'x'
          const edge = Math.abs(MathUtils.lerp(a[u], b[u], t) - s.offset) - s.width / 2
          // A surface just behind the object is its backdrop. Keep that
          // intact even when the camera is tight on the medicine shelf.
          const crossing=p*q<=0 ? 1 : Math.max(1-smoothstep(Math.abs(p),.26,.54),1-smoothstep(Math.abs(q),.045,.193))
          // A sightline already beyond the jamb must not dissolve an
          // adjacent wall when the camera moves through the doorway.
          cut = crossing * (1-smoothstep(edge,.082,.304))
        }
      }
      setOpacity(s.object, 1 - cut * focus)
    }
  }
  return { staticWork, screen, update }
}
