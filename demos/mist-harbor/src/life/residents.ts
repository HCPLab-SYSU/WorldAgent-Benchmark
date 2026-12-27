import { Matrix4 } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'
import { portrait } from './portrait.ts'
import { palm } from './hands.ts'
import { herring } from './goods.ts'
import { ResidentBatch, type Joint, type Posture, type Repair, type Sample } from './residentMotion.ts'

// 上衣、领巾与鞋面共用六边形截面。
type Section = [height: number, halfWidth: number, depth: number, forward: number]
function cut(b: Batch, levels: Section[], pigment: number) {
  let last: XYZ[] = []
  for (const [y, w, d, z] of levels) {
    const ring: XYZ[] = [
      [-w * .72, y, z - d], [w * .72, y, z - d], [w, y, z + d * .12],
      [w * .55, y, z + d], [-w * .55, y, z + d], [-w, y, z + d * .12],
    ]
    if (!last.length) b.face(ring, shade(pigment, .76))
    else for (let i = 0; i < 6; i++) {
      const j = (i + 1) % 6
      b.face([last[i], ring[i], ring[j], last[j]], pigment)
    }
    last = ring
  }
  b.face(last.reverse(), pigment)
}

// 网的上半段搭在膝头，在左手下折向小腿。第六排的第七列留空，供梭尖穿过。
const knot: XYZ = [.074, .657, .457]
const eyelet: XYZ = [.052, .689, .45]
function lapNet(b: Batch) {
  const profile = [[.594,.273],[.59,.304],[.591,.335],[.607,.364],[.628,.394],[.649,.425],
    [.657,.457],[.636,.486],[.6,.503],[.56,.511],[.522,.519],[.486,.524],[.445,.529]]
  function point(i: number, j: number): XYZ {
    const [y,z] = profile[j], side = (i-6)/6
    const fall = Math.max(0, Math.abs(side)-2/3)
    return [.037*(i-6), y-fall*.115, z + .012*fall + Math.max(0,j-7)*.003*Math.sin(i*1.1)]
  }
  const shift = ([x,y,z]: XYZ, dx: number, dy = 0, dz = 0): XYZ => [x+dx,y+dy,z+dz]
  for (let j=0; j<profile.length; j++) for (let i=j%2; i<=12; i+=2) {
    const a = point(i,j)
    if (j) for (const d of [-1,1]) {
      if (i+d<0 || i+d>12) continue
      const c = point(i+d,j-1), r = i===0 || i===12 ? .004 : .0028
      b.face([shift(a,-r),shift(a,r),shift(c,r),shift(c,-r)],d>0?0x627f72:0x97a48b)
    }
    if ((j===0 || j===12) && i<12) {
      const c = point(i+2,j)
      b.face([a,c,shift(c,0,.008,.004),shift(a,0,.008,.004)],0x93734b)
    }
    if ((j>=3 && (i+j)%4===0) || j===6) {
      const r = j===6 ? .008 : .005
      b.face([shift(a,-r),shift(a,0,r,r),shift(a,r),shift(a,0,-r,-r)],j===6?0xc39b66:0x596857)
    }
  }
}

// 梭柄穿过拳心，尖端在下针原位略低于网面。木梭和绕线与手掌共用前臂变换。
function shuttle(b: Batch) {
  const tip: XYZ = [.028,.638,.461], end: XYZ = [.132,.853,.455]
  const l: XYZ = [.04,.697,.449], r: XYZ = [.07,.683,.449]
  const ridge: XYZ = [.055,.69,.461]
  b.face([tip,l,ridge],0xe0b376)
  b.face([tip,ridge,r],0x9b5e38)
  b.face([tip,r,l],0xb87847)
  b.beam(eyelet,end,.018,0xd49a55)
  for (const t of [.16,.21,.26,.79,.84,.89]) {
    const x=.052+.08*t, y=.689+.164*t, z=.45+.005*t+.009
    b.face([[x-.013,y+.004,z],[x+.011,y-.008,z],[x+.014,y-.002,z],[x-.01,y+.01,z]],0xf1d295)
  }
}

// 门襟与围裙贴着上衣的斜面裁。向前俯身时，领巾尾部仍压在胸口。
function tailoring(b:Batch,hip:number,shoulder:number,lean:number,coat:number,cap:number,seated:boolean,wax?:number) {
  const hem=hip+.158, height=shoulder-(wax?.063:.079)-hem
  const back=lean*.34+(wax?.148:.125), rise=lean+(wax?.162:.133)-back
  const stitch=(x:number,u:number,d=.002):XYZ=>[x,hem+height*u,back+rise*u+d]
  if(wax){
    const seam=shade(wax,.69)
    for(const s of [-1,1]){
      b.face([stitch(.157*s,0),stitch(.149*s,0),stitch(.105*s,1),stitch(.113*s,1)],seam)
    }
    b.face([stitch(-.089,.064),stitch(.079,.064),stitch(.086,.538),stitch(-.095,.538)],shade(wax,.86))
    b.face([stitch(-.095,.492,.004),stitch(.086,.492,.004),stitch(.086,.538,.004),
      stitch(-.095,.538,.004)],shade(wax,1.16))
    return
  }
  const trim=seated?.81:.74+.14*b.rng(), brass=seated?0xbe9c65:shade(0xbe9c65,.94+.12*b.rng())
  b.face([stitch(-.018,0),stitch(.014,0),stitch(.014,1),stitch(-.018,1)],shade(coat,trim))
  b.face([stitch(.014,0),stitch(.019,0),stitch(.019,1),stitch(.014,1)],shade(coat,1.18))
  for(const u of [.18,.498,.82]){
    const centre=stitch(0,u,.011)
    const rim=(j:number)=>stitch(.011*Math.cos(j*Math.PI/3),u+.011*Math.sin(j*Math.PI/3)/height,.003)
    for(let i=0;i<6;i++)b.face([centre,rim(i),rim(i+1)],i<3?brass:0x866441)
  }
  const knot:XYZ=[.037,shoulder-.022,lean+.146]
  const right:XYZ=[.086,shoulder-.016,lean+.125]
  const left:XYZ=[-.029,shoulder-.012,lean+.139]
  b.face([left,knot,stitch(.028,1,.011),stitch(-.028,1,.009)],shade(cap,.91))
  b.face([knot,right,stitch(.068,1,.013),stitch(.028,1,.011)],shade(cap,.73))
  b.face([stitch(-.028,1,.009),stitch(.028,1,.011),stitch(-.018,.59,.012),stitch(-.064,.74,.006)],cap)
  b.face([stitch(.028,1,.011),stitch(.068,1,.013),stitch(.068,.71,.006)],shade(cap,1.06))
}

// Face local +Z. The apron, kerchief, longer oilskin and cuffs separate the
// shapes against neighbouring stalls without any artificial outline.
export function resident(b: Batch, version: number, pose: Posture = 'listen') {
  b.contact(.61,0,pose==='sit'||pose==='mend'?.39:.08)
  const coat = [0x47575a, 0x6c5042, 0x3e4846, 0x915f3b, 0x594348, 0x636242][version % 6]
  const cap = [0x344242, 0x996849, 0x393a3a, 0x784338, 0xada183][version % 5]
  const face = [0xb68c69, 0x9b6f50, 0xc09876, 0xaa795b][version % 4]
  const pants = version % 3 ? 0x353a3c : 0x47423b
  const apron = pose === 'offer' || pose === 'sort' || pose === 'show'
  const seated = pose === 'sit' || pose === 'mend'
  const handed = version % 2 ? -1 : 1
  const lean = (pose === 'sort' || pose === 'mend' ? .19 : pose === 'offer' ? .09 : .024)
    + (version % 5 - 2) * .012
  const h = 1.62 + (version * 7 % 10) * .022
  const hip = seated ? .546 : .516 * h
  const shoulder = hip + .304 * h - lean * .39
  const broad = .193 + .012 * (version % 3)
  const joint = (start: number, pivot: XYZ): Joint => ({
    start, end: b.cursor, frame: b.localFrame().multiply(new Matrix4().makeTranslation(...pivot)),
  })
  let arm: [Joint, Joint] | undefined
  let repair: Repair | undefined
  let left: Joint | undefined, sample: Sample | undefined
  for (const side of [-1, 1]) {
    const knee: XYZ = [side * .116, seated ? .502 : h * .284, seated ? .386 : .026 - side * handed * .044]
    const step = (seated ? .37 : .014) - side * handed * (.064 + .012 * (version % 4))
    const foot: XYZ = [side * .145, .085, step]
    b.at(foot[0], 0, step, side * .118, () => {
      cut(b, [[-.016, .069, .137, .05], [.054, .067, .137, .05], [.123, .058, .078, .011]], 0x392f29)
    })
    b.tube(foot, [foot[0] + .36 * (knee[0] - foot[0]), .24, step + .36 * (knee[2] - step)],
      .062, 0x3c342f, .074, 6)
    b.tube([side * .077, hip, 0], knee, .087, pants, .073, 6)
    b.tube(knee, foot, .079, shade(pants, .86), .055, 6)
    const elbow: XYZ = [side * (broad + .022), shoulder - .303, lean * .65 + .045]
    const hand: XYZ = [side * .238, hip - .164, .072]
    if (apron || seated) {
      hand[0] = side * (seated ? .106 : .157)
      hand[1] = seated ? .728 : pose === 'offer' ? 1.055 : pose === 'show' ? 1.0905+.0015*side : .98
      hand[2] = seated ? .4 : .414
      elbow[2] += .101
    }
    // 一只手拢住外衣、扶膝或探向案板，避免成排的人形左右对称。
    if (pose === 'listen' && side === handed && version % 3 !== 0) {
      elbow[0] += side * .054
      hand[0] = side * .075
      hand[1] = hip + .16
      hand[2] = lean + .175
    }
    if (pose === 'sit') {
      hand[0] = side * .118
      hand[1] = .653 + side * handed * .023
      hand[2] -= .071 * (side === handed ? 1 : 0)
    }
    const sewing = pose === 'mend' && side === 1
    if (pose === 'mend') {
      hand[0] = sewing ? .115 : -.122
      hand[1] = sewing ? .779 : .704
      hand[2] = sewing ? .397 : .388
    }
    if (pose === 'sort') {
      hand[1] += side * handed * .042
      hand[2] += side * handed * .076
    }
    if (pose === 'bid' && side === handed) {
      elbow[0] += side * .09
      elbow[1] += .307
      elbow[2] += .25
      hand[1] = shoulder + .274
      hand[2] = .373
    }
    const grip: XYZ = [hand[0] - side * .013, hand[1] + (pose === 'listen' ? -.097 :
      pose === 'bid' && side === handed ? .098 : -.024), hand[2] + (pose === 'listen' ? .034 : .1)]
    if (pose === 'mend') {
      grip[0] = sewing ? .076 : -.074
      grip[1] = sewing ? .753 : .674
      grip[2] = sewing ? .472 : .468
    }
    const upper = b.cursor
    const socket: XYZ = [side * (broad - .017), shoulder - .063, lean]
    b.tube(socket,
      [elbow[0], elbow[1] - .037, elbow[2]], .088, coat, .067, 6)
    const sleeve = (pose === 'bid' && side === handed) || sewing ? joint(upper, socket) : undefined
    const lower = b.cursor
    b.tube([elbow[0], elbow[1], elbow[2] - .039], hand, .077, shade(coat, .91), .049, 6)
    const cuff = (f: number): XYZ => [hand[0] + (elbow[0] - hand[0]) * f, hand[1] + (elbow[1] - hand[1]) * f,
      hand[2] + (elbow[2] - hand[2]) * f]
    b.tube(cuff(.179), cuff(-.028), .059, shade(coat, .702), .054, 5)
    palm(b,hand,grip,side,face,pose==='bid' && side===handed)
    // 两段袖管略有搭接，关节取搭接中心。袖口与手掌随前臂整体转动。
    if (sleeve || pose === 'show') {
      const pivot: XYZ = [elbow[0], elbow[1] - .0185, elbow[2] - .0195]
      if (!sleeve) {
        if (!left) left=joint(lower,pivot)
        else {
          const cargo=b.cursor
          b.at(0,1.15,.478,0,()=>herring(b))
          sample={left,right:joint(lower,pivot),cargo}
        }
      } else if (sewing) {
        const tip = b.cursor
        shuttle(b)
        const forearm = joint(lower, pivot)
        repair = {sleeve, forearm, tip, thread: b.cursor}
        const edge = ([x,y,z]: XYZ, d: number): XYZ => [x+d,y,z+d*.6]
        b.face([edge(knot,-.002),edge(knot,.002),edge(eyelet,.002),edge(eyelet,-.002)],0xe0bd79)
      } else arm = [sleeve, joint(lower, pivot)]
    }
  }
  if (pose === 'offer') {
    b.box(0, 1.127, .452, .374, .106, .176, version % 2 ? 0xc6a982 : 0xb3a589)
    for (const x of [-.109, .109]) b.box(x, 1.127, .452, .014, .111, .183, 0x775335)
  }
  const torso = b.cursor
  cut(b, [[hip - (seated ? .084 : version % 2 ? .19 : .084), .215, .147, .006],
    [hip + .158, .166, .125, lean * .34], [shoulder - .079, broad + .031, .133, lean],
    [shoulder + .028, .134, .084, lean]], coat)
  if (apron) {
    const wax = version % 2 ? 0x95836a : 0x4c5b58
    b.face([[-.17, hip - .215, .168], [.17, hip - .215, .168], [.157, hip + .158, .148 + lean * .34],
      [-.157, hip + .158, .148 + lean * .34]], shade(wax, .86))
    b.face([[-.157, hip + .158, .148 + lean * .34], [.157, hip + .158, .148 + lean * .34],
      [.113, shoulder - .063, lean + .162], [-.113, shoulder - .063, lean + .162]], wax)
    for (const s of [-1, 1]) b.beam([s * .092, shoulder - .067, lean + .158],
      [s * .131, shoulder + .031, lean + .04], .034, wax)
    tailoring(b,hip,shoulder,lean,coat,cap,seated,wax)
  } else tailoring(b,hip,shoulder,lean,coat,cap,seated)
  const collar = shoulder + .016
  b.at(0, collar, lean + .021, (version % 4 - 1.5) * .166, () => {
    cut(b, [[-.031, .139, .119, -.008], [.063, .093, .092, .004]], shade(cap, .78))
    const head = b.cursor
    const eyes=portrait(b,version,cap,face)
    if (b instanceof ResidentBatch) {
      b.people.push({version, pose, arm, repair, sample, torso, eyes, head: joint(head, [0, .052, .023])})
    }
  })
  if (seated) {
    b.box(0, .422, 0, .445, .056, .374, 0x795540)
    for (const x of [-.148, .148]) b.box(x, .171, 0, .066, .449, .307, 0x573e32)
    if (pose === 'mend') lapNet(b)
  }
}
