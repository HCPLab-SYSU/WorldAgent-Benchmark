import type { XYZ, XZ } from '../atlas.ts'
import type { Paving } from '../paths/surface.ts'
import { course } from '../paths/course.ts'
import { shade } from '../paint.ts'
import { site } from '../site.ts'
import { fracture } from './ridges.ts'

/** Water-worn gullies. The narrow wet ribbon breaks up into boulders as
 * the stream crosses steeper cuts; it never spans a ravine as a flat quad. */
export function runnels(ground: Paving) {
  for (const channel of site.streams) {
    const points=channel.map(([x,z]):XYZ=>[x,0,z])
    for (const {point} of course(points,2.12)) {
      function band(left:number,right:number) {
        return [point(0,left),point(0,right),point(1,right),point(1,left)]
          .map(([x,,z]):XZ=>[x,z])
      }
      ground.cover(band(-1.61,1.61),.014,(x,z)=>shade(0x484735,1+.16*fracture(x,z)))
      ground.cover(band(-1.06,1.06),.024,(x,z)=>shade(0x3a5154,1+.2*fracture(x,z)))
      ground.cover(band(.17,.64),.029,(x,z)=>shade(0x556968,1+.23*fracture(x,z)))
    }
  }
}
