import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'

export const oak = 0x79533c, old = 0x543d31, iron = 0x343737, rope = 0x96704b, canvas = 0xc4b38e

export function creel(b: Batch, size = .26, lid = false) {
  const y = size * 1.32
  b.tube([0, -.014, 0], [0, y, 0], size * .71, 0x9a7044, size, 8)
  b.tube([0, y * .87, 0], [0, y + .012, 0], size, 0x725036, size * 1.035, 8)
  b.tube([0, y, 0], [0, y + .014, 0], size * .899, lid ? 0xb18a5d : 0x46362a, size * .91, 8)
  for (const sign of [-1, 1]) {
    b.beam([sign * size * .908, y, 0], [sign * size * .574, y + size * .713, 0], .024, rope)
  }
  b.box(0, y + size * .713, 0, size * 1.18, .029, .029, old)
}

// 整鱼与案板上的鱼共用同一套截面。平放时露出鱼眼和侧鳍，底部稍微沉入碎冰。
export function herring(b:Batch, length?:number, silver=0x98b1a6) {
  const p=(x:number,y:number,z=0):XYZ=>length
    ? [x*length/.516,.0335+z*.67,-y*.63]
    : [x,y,z]
  const section=(x:number,y:number,h:number,w:number):XYZ[]=>[
    p(x,y+h),p(x,y+.55*h,.81*w),p(x,y-.14*h,w),
    p(x,y-h),p(x,y-.14*h,-w),p(x,y+.55*h,-.81*w),
  ]
  const rings=[section(-.242,-.003,.01,.006),section(-.17,.004,.049,.033),
    section(-.089,.01,.063,.043),section(.036,.005,.058,.04),
    section(.136,-.009,.036,.032),section(.201,-.005,.015,.009)]
  const colours=[0x364c55,0x567775,silver,0xe6d9bb,silver,0x567775]
  for(let i=1;i<rings.length;i++)for(let j=0;j<6;j++){
    const k=(j+1)%6, a=rings[i-1], c=rings[i]
    const m=colours[j], n=colours[k]
    b.face([a[j],a[k],c[k],c[j]],[m,n,n,m])
  }
  b.face(rings[0],0x605340)
  b.face(rings.at(-1)!,0x486067)
  const back=p(.183,-.008), fork=p(.237,-.004)
  b.face([back,p(.264,.067,-.006),fork],0x4d6766)
  b.face([back,fork,p(.274,-.054,.004)],0x718b85)
  b.face([p(-.054,.064),p(.012,length?.078:.101,-.005),p(.061,.046)],0x506765)
  for(const s of length?[1]:[-1,1]){
    b.face([p(-.118,.004,s*.04),p(-.026,-.041,s*.057),p(-.082,0,s*.046)],0x627f7f)
    b.face([p(-.158,.032,s*.03),p(-.141,-.001,s*.04),
      p(-.151,-.032,s*.016),p(-.149,0,s*.038)],0x625650)
    const eye=(angle:number,r:number,d:number)=>p(-.193+r*Math.cos(angle),.01+r*Math.sin(angle),
      s*(.027+d+r*Math.cos(angle)*.38))
    for(const [r,tone,d] of [[.012,0xd9c090,0],[.007,0x182c34,.0013]]) {
      b.face(Array.from({length:8},(_,i)=>eye(i*Math.PI/4,r,d)),tone)
    }
  }
}

/** Shallow auction trays, braced shipping boxes and loose catches share a
 * footprint so the same stock sits on a table, a trolley or the floor. */
export function bin(b: Batch, fish = false, height = .312) {
  b.box(0, .019, 0, .754, .05, .512, old)
  for (const s of [-1, 1]) {
    b.box(0, height / 2, s * .249, .739, height, .031, 0x966b47)
    b.box(s * .361, height * .45, 0, .034, .91 * height, .478, oak)
    if (height > .19) {
      b.box(s * .358, height - .022, 0, .06, .043, .52, rope)
      b.box(0, height * .5, s * .265, .697, .01, .003, old)
    }
  }
  if (fish) {
    b.box(0, height - .083, 0, .657, .071, .456, 0x676c65)
    for (let j = 0; j < 4; j++) {
      b.at(.025 - b.rng() * .05, height - .055, -.156 + j * .104,
        j === 3 ? 3.163 : -.03 + b.rng() * .06, () => herring(b, .464 + b.rng() * .113, j % 2 ? 0xb4c5c2 : 0x889f9e))
    }
  }
}

export function bench(b: Batch, length = 2.04, back = true) {
  for(const s of [-1,0,1]) b.contact(.867,s*length*.365)
  b.box(0, .447, 0, length, .082, .43, 0x896042)
  for (const sign of [-1, 1]) {
    const x = sign * (length / 2 - .203)
    b.box(x, .125, 0, .14, .57, .407, 0x55483b)
    if (back) b.beam([x, .35, -.17], [x, .914, -.273], .063, old)
  }
  if (back) b.box(0, .81, -.253, length, .193, .05, oak, -.17)
}

function wheel(b: Batch, x: number) {
  const rim = (angle: number, r: number): XYZ => [x, .382 + Math.cos(angle) * r, Math.sin(angle) * r]
  for (let i = 0; i < 12; i++) {
    const a = i * Math.PI / 6, c = a + Math.PI / 6
    b.face([rim(a, .394), rim(c, .394), rim(c, .326), rim(a, .326)], oak)
    const p = rim(a, .394), q = rim(c, .394)
    b.face([p, q, [x * .885, q[1], q[2]], [x * .885, p[1], p[2]]], iron)
    b.face([rim(a, .326), rim(c, .326), [x * .885, q[1], q[2]], [x * .885, p[1], p[2]]], old)
    if (i % 2 === 0) b.beam([x, .382, 0], rim(a, .351), .038, old)
  }
  b.tube([x * .76, .382, 0], [x * 1.08, .382, 0], .078, 0x674432, .072, 7)
}

// Handles trail towards +Z. The axle bears on the two stiles and a short
// kickstand sets the height of the handles while the trolley is parked.
export function cart(b: Batch) {
  for (const s of [-1,1]) b.contact(.968,s*.455)
  b.box(0, .378, 0, 1.26, .097, .087, iron)
  for (const s of [-1, 1]) {
    wheel(b, .624 * s)
    b.box(.352 * s, .493, .48, .069, .104, 2.516, old, -.02)
    b.box(.348 * s, .213, .71, .069, .54, .072, oak)
    b.box(.469 * s, .784, 0, .065, .37, 1.44, oak)
    b.box(0, .731, .691 * s, .932, .267, .067, 0x916642)
  }
  b.box(0, .581, 0, .99, .083, 1.428, 0x926d52)
  b.at(.023, .623, -.349, .023, () => bin(b, true, .315))
  b.at(-.1, .623, .328, -.12, () => creel(b, .302, true))
}

/** A few unequal canvas widths on a gently slack ridge. The bands follow the
 * cloth to the scalloped edge instead of being painted on a rigid box. */
export function awning(b: Batch, width: number, depth: number, colour: number, freestanding: boolean) {
  const n = Math.ceil(width / .62)
  const point = (i: number, v: number): XYZ => {
    const u = i / n
    return [width * (u - .5), 2.74 - v * .368 - Math.sin(Math.PI * u) * .111
      - Math.sin(Math.PI * v) * .115 + Math.sin(12 * i + 2.4 * v) * .021, depth * v]
  }
  for (let i = 0; i < n; i++) {
    const col = shade(i % 3 === 0 ? canvas : colour, .925 + b.rng() * .114)
    for (const [u, v] of [[0, .37], [.37, .75], [.75, 1]]) {
      b.face([point(i, u), point(i + 1, u), point(i + 1, v), point(i, v)], col)
    }
    const [x, y, z] = point(i, 1), [x2, y2] = point(i + 1, 1)
    b.face([[x, y, z], [x2, y2, z], [x2, y2 - .145, z + .024],
      [(x + x2) / 2, (y + y2) / 2 - .204, z + .039], [x, y - .15, z + .027]], shade(col, .92))
  }
  for (const s of [-1, 1]) {
    const x = (width / 2 - .083) * s
    if (freestanding) b.box(x, 1.301, 0, .081, 2.94, .081, old)
    b.beam([x, -.8, depth - .052], [x, 2.442, depth], .083, old)
    b.beam([x, 2.69, 0], [x, 2.309, depth], .051, old)
  }
  b.box(0, 2.682, 0, width, .047, .067, old)
}
