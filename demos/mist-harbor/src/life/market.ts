import { Batch } from '../paint.ts'
import type { Parcel } from '../site.ts'
import { ground } from '../terrain.ts'
import { awning, bin, canvas, creel, iron, oak, old } from './goods.ts'
import { resident } from './residents.ts'

function scale(b: Batch) {
  b.tube([0, 0, 0], [0, .071, 0], .158, iron, .12, 8)
  b.box(0, .401, 0, .039, .719, .049, iron)
  b.box(0, .706, 0, .84, .037, .037, 0x957049, 0, 0, -.064)
  for (const s of [-1, 1]) {
    const x = .357 * s, y = .297 - .023 * s
    for (const dz of [-.136, .136]) b.beam([x, .7 - .023 * s, 0], [x, y, dz], .01, iron)
    b.tube([x, y - .04, 0], [x, y, 0], .09, 0x977047, .155, 8)
  }
}

function counter(b: Batch, width: number) {
  for (const side of [-1, 1]) {
    const x = side * (width / 2 - .113)
    for (const z of [-.346, .346]) b.box(x, .398, z, .079, .796, .081, old)
    b.box(x, .25, 0, .047, .067, .744, old)
    b.box(0, .743, .351 * side, width - .133, .09, .06, old)
  }
  b.box(0, .818, 0, width, .084, .875, oak)
  b.box(.124, .775, -.456, .45, .16, .036, 0x3d4745)
  b.box(.124, .79, -.477, .262, .022, .006, canvas)
}

/** Counters run parallel to the ridge. Keep a 2.9 m through aisle for the
 * auction, with a second gap across the hall in line with the centre bay. */
export function fishHall(b: Batch, p: Parcel) {
  const auction = p.name === '渔获拍卖厅'
  const rotation = -p.yaw + (p.front < 0 ? Math.PI : 0)
  const floor = ground(p.x, p.z) + .086
  b.at(p.x, floor, p.z, rotation, () => {
    for (const side of [-1, 1]) b.at(0, 0, side * 2.417, side > 0 ? 0 : Math.PI, () => {
      if (auction) {
        // Lots are stacked in small groups. Slip cases and the beam scale
        // stand to one side of the auctioneer rather than blocking the aisle.
        b.at(5.43, 0, 0, 0, () => {
          counter(b, 3.4)
          b.at(-.944, .863, -.02, 0, () => scale(b))
          b.at(.866, .863, -.068, .056, () => bin(b, true, .19))
          b.box(0, .871, -.112, .341, .02, .399, canvas, 0, .124)
        })
        b.at(5.44, 0, .815, Math.PI, () => resident(b, side > 0 ? 2 : 4, side > 0 ? 'bid' : 'offer'))
        for (let j = 0; j < 5; j++) {
          const x = -7.37 + j * 1.125, n = [2, 1, 3, 3, 2][j]
          for (let k = 0; k < n; k++) {
            b.at(x, k * .273, -.143 + .109 * b.rng(), .2 * b.rng(), () => bin(b, k === n - 1, .271))
          }
        }
        b.at(-2.45, 0, .61, -2.04, () => resident(b, 5 + side, 'listen'))
        b.at(-6.411, 0, .77, -.101, () => creel(b, .329, true))
      } else {
        const aisle = p.width / 2 - 1.91
        for (const [x, w] of [[-aisle + .125, 2.53], [-4.164, 3.283], [3.112, 2.877], [6.616, 3.408]]) {
          b.at(x, 0, .028 * b.rng(), 0, () => {
            counter(b, w)
            for (const s of [-1, 1]) {
              b.at(s * (w * .5 - .513), .864, -.064, s * .084, () => bin(b, true, .136 + b.rng() * .049))
            }
            if (x < -6) return
            if (x < 0 && side > 0) b.at(0, .859, 0, 0, () => scale(b))
            else b.at(0, .861, .085, .02, () => creel(b, .261, x > 5))
          })
        }
        b.at(-3.341, 0, .774, 3.43, () => resident(b, side > 0 ? 3 : 7, 'show'))
        b.at(2.862, 0, .944, Math.PI - .096, () => resident(b, side > 0 ? 6 : 11, 'offer'))
        b.at(7.3, 0, .82, -.02, () => bin(b, false, .384))
        b.at(-7.41, 0, .797, .181, () => creel(b, .264))
      }
    })
    if (!auction) {
      // This lean-to shades the apron. Its outer legs end before the kerb.
      for (const [x, y, w, d, tint] of [[-5.931, 0, 4.68, 1.893, 0x934d3d], [4.426, -.24, 3.29, 1.364, 0x4b625f]]) {
        b.at(x, y, p.depth / 2 - .31, 0, () => awning(b, w, d, tint, false))
        for (const s of [-1, 1]) {
          const u = x + s * w * .37
          b.beam([u, y + 2.666, 4.19], [u, p.height - 2.129, 4.25], .034, iron)
        }
      }
    } else {
      b.at(4.48, 2.92, 4.32, .008, () => {
        for (const x of [-.491, .418]) b.box(x, .591, 0, .022, 1.117, .022, iron)
        b.face([[-1, .05, 0], [-.49, .314, 0], [.014, .268, 0], [.7, 0, 0], [-.252, -.222, 0],
          [-.784, -.18, 0]], 0x42605b)
        b.face([[.425, -.034, 0], [.966, .296, 0], [.937, -.256, 0]], 0x476767)
        b.box(-.671, .075, 0, .074, .074, .034, canvas)
      })
    }
  })
}
