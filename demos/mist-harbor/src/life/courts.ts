import type { XYZ, XZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { terrainHeight } from '../terrain.ts'
import { awning, bench, bin, canvas, cart, creel, iron, oak, old, rope } from './goods.ts'
import { resident } from './residents.ts'

/** A diamond mesh hung from an uneven headline. Each strand is a strip, so
 * the eye can see through to the bank even at a water-level angle. */
function driftNet(b: Batch, span: number, height: number) {
  const pigment = b.rng() > .48 ? 0x495a52 : 0x655542
  const m = Math.round(span / .235)
  function point(i: number, row: number): XYZ {
    const u = i / m, sweep = Math.sin(u * Math.PI)
    return [(u - .5) * span + .023 * row,
      height - .16 * sweep - row * (.202 + .016 * sweep) - i * .004,
      .066 * Math.sin(4 * i / m + .41 * row) + .026 * row]
  }
  for (let r = 0; r < 6; r++) {
    for (let i = r % 2; i <= m; i += 2) {
      const a = point(i, r)
      for (const d of [-1, 1]) {
        if (i + d < 0 || i + d > m) continue
        const c = point(i + d, r + 1)
        b.face([a, c, [c[0] + .021, c[1], c[2]], [a[0] + .021, a[1], a[2]]], pigment)
      }
    }
  }
  for (let i = 0; i < m; i += 4) {
    const k = Math.min(i + 4, m)
    b.beam(point(i, 0), point(k, 0), .039, rope)
    b.beam(point(i, 6), point(k, 6), .021, old)
    const [x, y, z] = point(i + 1, 0)
    b.tube([x, y - .14, z], [x, y + .091, z], .058, i % 8 ? 0xad6642 : 0xb8a173, .085, 5)
  }
  for (const i of [0, m]) {
    const [x, y, z] = point(i, 0)
    b.beam([x, -.44, z], [x, y + .19, z], .104, old)
    b.beam([x, -.32, z - .55], [x, y - .25, z], .071, oak)
    b.beam([x, -.23, z + .55], [x, y - .25, z], .063, oak)
  }
}

function board(b: Batch) {
  for (const side of [-1, 1]) b.box(side * .806, .968, 0, .114, 2.418, .113, old)
  b.box(0, 1.486, 0, 1.533, 1.122, .094, 0x53443a)
  b.box(0, 2.129, 0, 1.948, .109, .535, 0x674638, .217)
  for (const [x, y, h, angle] of [[-.477, 1.68, .53, .042], [.022, 1.493, .671, -.051], [.499, 1.558, .517, .014]]) {
    b.box(x, y, .06, .392, h, .019, shade(canvas, .8 + b.rng() * .26), 0, 0, angle)
    b.box(x, y + .108, .072, .23, .039, .008, 0x766044, 0, 0, angle)
    b.box(x, y + .03, .072, .141, .014, .008, 0x7d6851, 0, 0, angle)
  }
}

function cistern(b: Batch, wheel: boolean) {
  for(let i=0;i<12;i++)b.contact(1.14,1.13*Math.sin(i*.524),1.13*Math.cos(i*.524))
  const stone = 0x817566
  if (!wheel) {
    // Worn stone inlay around the public spouts. Keep the crossing itself clear.
    const ray = (i: number, r: number): XYZ => [Math.sin(i * Math.PI / 16) * r, .022, Math.cos(i * Math.PI / 16) * r]
    for (let i = 0; i < 32; i += 2) {
      const tip = ray(i + 1, i % 8 ? 1.77 : 2.223)
      b.face([ray(i, 1.25), ray(i + 1, 1.25), tip], 0x836954)
      b.face([ray(i + 1, 1.25), ray(i + 2, 1.25), tip], 0xb69c76)
    }
  }
  b.tube([0, -.359, 0], [0, .134, 0], 1.397, 0x695b4a, 1.397, 12)
  b.tube([0, .129, 0], [0, .744, 0], 1.084, 0x625646, 1.051, 12)
  b.tube([0, .744, 0], [0, .754, 0], .856, wheel ? 0x2f3f3d : 0x4a6663, .855, 12)
  for (let i = 0; i < 12; i++) {
    const a = (i + .5) * Math.PI / 6
    b.at(.949 * Math.sin(a), 0, .949 * Math.cos(a), a, () => {
      b.box(0, .797, 0, .496, .171, .335, shade(stone, 1.1 + b.rng() * .13))
      b.box(0, .388, .093, .52, .048, .055, stone)
    })
  }
  if (wheel) {
    for (const s of [-1, 1]) {
      b.box(s * .962, 1.64, 0, .126, 2.142, .176, old)
      b.box(0, 2.645, s * .434, 2.651, .094, 1.142, 0x804436, .513 * s)
    }
    b.tube([-1.174, 1.876, 0], [1.23, 1.876, 0], .103, oak, .102, 8)
    b.tube([-.229, 1.876, 0], [.223, 1.876, 0], .156, rope, .156, 9)
    b.beam([1.219, 1.878, 0], [1.211, 1.53, .136], .057, iron)
    b.box(1.326, 1.533, .127, .257, .051, .051, old)
    b.beam([0, 1.873, .16], [0, 1.253, .16], .033, rope)
    b.tube([0, .969, .16], [0, 1.314, .16], .141, oak, .178, 7)
    b.tube([0, 1.214, .16], [0, 1.245, .16], .178, iron, .182, 7)
  } else {
    b.tube([0, .737, 0], [0, 1.94, 0], .289, 0x746253, .184, 8)
    b.tube([0, 1.927, 0], [0, 2.118, 0], .261, stone, .247, 8)
    b.tube([0, 2.118, 0], [0, 2.477, 0], .191, 0x40605a, .079, 6)
    for (const s of [-1, 1]) {
      b.box(0, 1.548, s * .356, .085, .106, .38, 0x44635d)
      b.box(0, 1.477, s * .535, .081, .168, .094, iron)
      b.tube([0, 1.347, s * .535], [0, 1.42, s * .535], .057, 0x79714e, .057, 7)
    }
  }
}

function rosemary(b: Batch) {
  b.contact(.954)
  b.tube([0, -.09, 0], [0, .523, 0], .311, 0x874934, .496, 9)
  b.tube([0, .455, 0], [0, .542, 0], .521, 0xa46345, .521, 9)
  b.tube([0, .54, 0], [0, .548, 0], .441, old, .441, 9)
  for (let i = 0; i < 23; i++) {
    const a = 2.4 * i, d = .18 + .356 * b.rng(), h = 1.317 - d + .274 * b.rng()
    const leaf: XYZ = [d * Math.sin(a), h, d * Math.cos(a)]
    const side: XYZ = [d * Math.sin(a + .54), h - .229, d * Math.cos(a + .54)]
    b.face([[leaf[0] * .42, .534, leaf[2] * .42], side, leaf], [0x344232, 0x505a3b, 0x8a905f])
    if (i % 3 === 1) b.face([leaf, [leaf[0] - .085, h - .085, leaf[2] - .015],
      [leaf[0] + .086, h - .128, leaf[2] + .068]], i % 2 ? 0xb59762 : 0x944938)
  }
}

function monument(b: Batch) {
  b.box(0, -.034, 0, 1.855, .54, 1.437, 0x685c4c)
  b.box(0, .683, 0, 1.558, .891, 1.023, 0x837568)
  b.box(0, 1.191, 0, 1.717, .183, 1.188, 0x998977)
  b.box(0, .735, .52, .851, .29, .047, 0x3c4f4e)
  b.box(0, .735, .55, .533, .037, .009, 0xb49a70)
  const bronze = 0x385351
  b.beam([0, 1.257, 0], [.165, 3.028, 0], .128, bronze)
  b.beam([-.512, 2.719, 0], [.734, 2.6, 0], .118, 0x695138)
  for (const s of [-1, 1]) {
    b.beam([0, 1.337, 0], [.486 * s, 1.50, 0], .109, bronze)
    b.beam([.466 * s, 1.476, 0], [.664 * s, 1.801, 0], .096, bronze)
    b.face([[.48 * s, 1.729, 0], [.786 * s, 1.579, 0], [.729 * s, 1.957, 0]], bronze)
  }
  for (let i = 0; i < 8; i++) {
    const p = (j: number): XYZ => [.172 + .139 * Math.sin(j * Math.PI / 4), 3.138 + .139 * Math.cos(j * Math.PI / 4), 0]
    b.beam(p(i), p(i + 1), .043, bronze)
  }
}

/** Plan in metres along each surveyed square, then seat every object at
 * its own point on the paved triangle. Leave the through streets empty. */
export function court(b: Batch, name: string, [a, next, opposite]: XZ[]) {
  const theta = -Math.atan2(next[1] - a[1], next[0] - a[0])
  const c = Math.cos(theta), s = Math.sin(theta)
  function at(u: number, v: number, yaw: number, draw: (batch: Batch) => void) {
    const x = (a[0] + opposite[0]) / 2 + c * u + s * v
    const z = (a[1] + opposite[1]) / 2 + c * v - s * u
    b.at(x, terrainHeight(x, z) + .03, z, theta + yaw, () => draw(b))
  }
  const local = (u: number, v: number, yaw: number, version: number, pose?: Parameters<typeof resident>[2]) =>
    at(u, v, yaw, () => resident(b, version, pose))
  // A dark woven foot under the rigid basket follows the slope of the yard.
  function yardBasket(u:number,v:number,yaw:number,r:number,lid=false) {
    const x=(a[0]+opposite[0])/2+c*u+s*v, z=(a[1]+opposite[1])/2+c*v-s*u
    const base=terrainHeight(x,z)+.03
    const rim:XYZ[]=[]
    for(let i=0;i<8;i++){
      const angle=i*Math.PI/4+theta+yaw
      const dx=.72*r*Math.sin(angle),dz=.72*r*Math.cos(angle)
      rim.push([x+dx,Math.min(base-.03,terrainHeight(x+dx,z+dz)-.025),z+dz])
    }
    for(let i=0;i<8;i++) {
      const p=rim[i],q=rim[(i+1)%8]
      b.face([p,q,[q[0],base+.023,q[2]],[p[0],base+.023,p[2]]],old)
    }
    at(u,v,yaw,()=>creel(b,r,lid))
  }
  switch (name) {
    case '晒网场':
      at(-3.76, -2.611, .117, () => driftNet(b, 5.39, 2.443))
      at(-4.03, .796, -.167, () => driftNet(b, 4.019, 2.109))
      at(4.415, -1.033, 1.421, () => driftNet(b, 5.96, 2.177))
      at(5.813, 2.282, .103, () => bin(b))
      yardBasket(-6.334, 2.431, -.17, .379, true)
      yardBasket(2.933, 1.782, .044, .376)
      at(2.071, -.653, .07, () => bin(b, false, .383))
      local(2.854, -.11, 1.053, 2, 'mend')
      local(-3.353, -1.867, 3.02, 7, 'sort')
      break
    case '鱼市':
      // 大棚和码头之间有陡坎，车轮、车脚和收鱼人都落在下层铺面上。
      at(4.48, -1.525, Math.PI / 2 + .033, cart)
      yardBasket(3.19, -1.46, .094, .313, true)
      local(7.53, -1.52, 1.353, 10, 'listen')
      local(8.67, -1.65, -1.661, 1, 'offer')
      local(-3.94, -.86, -.562, 8, 'listen')
      break
    case '钟楼广场':
      at(-2.045, -1.657, -.172, () => cistern(b, false))
      at(-9.939, 1.965, 1.42, board)
      at(2.913, 4.524, Math.PI, bench)
      at(-4.087, -5.906, 0, bench)
      at(9.333, -4.837, -.765, () => awning(b, 3.722, 2.316, 0x985d3d, true))
      at(8.323, -3.692, .776, cart)
      at(7.17, -3.246, .043, () => bin(b))
      at(7.752, -2.553, -.487, () => creel(b, .294))
      at(4.767, 4.448, .045, rosemary)
      at(-10.61, -4.511, .122, rosemary)
      local(7.596, -4.421, 1.04, 2, 'offer')
      local(5.323, 2.549, -.914, 3, 'listen')
      local(4.524, 3.531, 2.653, 10, 'listen')
      local(-8.252, 2.216, -1.527, 5)
      break
    case '礼拜堂小院':
      at(9.198, .751, -1.523, bench)
      at(-6.392, 6.456, -.016, bench)
      at(9.694, 5.675, -.65, board)
      at(8.642, 3.584, .27, rosemary)
      at(-9.017, 6.341, -.11, rosemary)
      local(9.369, -2.569, 2.148, 12)
      break
    case '校院':
      at(-8.39, -.931, 1.48, bench)
      at(5.861, -4.53, Math.PI, board)
      break
    case '渡口':
      at(-3.104, -1.124, -.862, cart)
      at(-3.985, 2.434, Math.PI, bench)
      at(-1.837, 2.381, .232, () => bin(b))
      local(-.127, 1.63, -.57, 9)
      local(-1.05, .297, .299, 6)
      break
    case '海员花园':
      at(1.711, 1.07, Math.PI, monument)
      at(6.295, .222, -1.574, bench)
      at(-3.516, 1.681, 1.597, bench)
      at(4.945, -3.882, -.047, rosemary)
      at(-3.351, -3.739, .13, rosemary)
      local(3.198, -1.012, -.861, 4)
      break
    case '井台':
      at(-.879, -.874, .167, () => cistern(b, true))
      at(3.239, -2.677, -.481, cart)
      at(.808, -.655, .021, () => creel(b, .244))
      local(-.159, .59, -2.814, 2)
      break
    case '水塔小院':
      at(-5.33, -2.947, .93, board)
      at(-5.196, .971, .44, () => bin(b, false, .536))
      break
  }
}
