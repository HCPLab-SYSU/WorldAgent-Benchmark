/** Compile the terrain, garden architecture and reusable pine mesh separately.
 * All coordinates correspond to the exterior thresholds in world/places.ts.
 * The caller owns the final flush, just as in the other building passes. */
import { Bench } from './workshop'
import { landscape, paving, fir, treeLine, boundary } from './grounds-land'
import { formalGarden, winterCourt } from './grounds-garden'
import { ironGate } from './grounds-gate'

export function grounds(b: Bench): [number, number, number, number][] {
  b.begin('garden', 'land')
  landscape(b)
  paving(b)
  b.begin('garden', 'outside')
  boundary(b)
  ironGate(b)
  formalGarden(b)
  winterCourt(b)
  b.begin('pine', 'tree')
  fir(b)
  return treeLine()
}
