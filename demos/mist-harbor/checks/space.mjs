/** Headless geometry and transport checks against the delivered models and the recorded voyage. */
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { Box3, Raycaster, Scene, Vector3 } from 'three'
import { sampleBundle } from '../tools/sample.mjs'
import { parseReplay } from '../src/replay.ts'
import { Transport } from '../src/transport.ts'
import { site, elevation } from '../src/site.ts'
import { cells, berths, mounts, coast, eastPass, walkToCourt, couriers } from '../src/atlas.ts'
import { path } from '../src/route.ts'
import { footpaths } from '../src/walk.ts'
import { anchor, deck, roles, staging } from '../src/blocking.ts'
import { bankDistance, shore } from '../src/terrain/channel.ts'
import { ground } from '../src/terrain.ts'
import { createPaths } from '../src/paths.ts'
import { createWaterfront } from '../src/waterfront.ts'
import { stages } from '../src/waterfront/landings.ts'
import { createBuildings } from '../src/buildings.ts'
import { models, part } from '../src/assets.ts'
import { ensemble } from '../src/ensemble.ts'
import { install } from '../src/equipment.ts'
import { lockLevel } from '../src/lockLevel.ts'

const replay = parseReplay(sampleBundle())
const stage = staging(replay)
const edges = Object.values(replay.edges)
const vector = p => new Vector3(...p)
const legs = points => points.slice(1).map((p, i) => [points[i], p])
const cross = ([x,z], [a,b], [u,v]) => (a-x)*(v-z) - (b-z)*(u-x)
function distance([x,z], [a,b], [c,d]) {
  const dx = c-a, dz = d-b
  const t = Math.min(1, Math.max(0, ((x-a)*dx + (z-b)*dz) / (dx*dx + dz*dz || 1)))
  return Math.hypot(x-a-t*dx, z-b-t*dz)
}
function gap([a,b], [c,d]) {
  if (cross(a,b,c)*cross(a,b,d) < 0 && cross(c,d,a)*cross(c,d,b) < 0) return 0
  return Math.min(distance(a,c,d), distance(b,c,d), distance(c,a,b), distance(d,a,b))
}

// The island survey uses metres. Count the mainland alone and leave room for
// local trims at quays and revetments (half a percent of the design area).
const rim = legs([...coast, coast[0]])
const hectares = Math.abs(rim.reduce((n, [a,b]) => n + cross([0,0],a,b), 0)) / 20_000
assert.ok(Math.abs(hectares / (70.23 * .85) - 1) < .005, `主岛面积 ${hectares} 公顷`)
for (const [i, segment] of rim.entries()) {
  assert.notDeepEqual(...segment)
  for (let j = 0; j < i-1; j++) {
    if (j || i !== rim.length-1) assert.ok(gap(segment, rim[j]) > 1e-7, `岸线自交 ${i}/${j}`)
  }
}
const grid = site.heights
assert.equal(grid.rows*grid.cols, grid.samples.length)
assert.ok(grid.samples.every(Number.isFinite) && grid.step > 0)
for (const [x,z] of coast) assert.ok(Number.isFinite(elevation(x,z)))

// Scenery roads connect through crossing ribbons and T junctions. They
// must never add an unrecorded link to the logical replay graph below.
const streets = site.roads.map(r => ({ ...r, lines: legs(r.points) }))
for (const road of streets) {
  assert.ok(road.width > 0 && road.lines.length, road.id)
  for (const [[x,z],[u,v]] of road.lines) {
    for (let j = 0; j <= 16; j++) {
      assert.ok(bankDistance(x+(u-x)*j/16, z+(v-z)*j/16) <= 0, `${road.id} 落入水中`)
    }
  }
}
const reachable = new Set([streets[0]])
for (const road of reachable) {
  for (const next of streets) {
    if (reachable.has(next)) continue
    const reach = (road.width+next.width)/2
    if (road.lines.some(a => next.lines.some(b => gap(a,b) <= reach))) reachable.add(next)
  }
}
assert.deepEqual(streets.filter(r => !reachable.has(r)).map(r => r.id), [], '场景中有孤立道路')

assert.equal(Object.keys(cells).length, 64)
assert.deepEqual(Object.keys(cells).sort(), Object.keys(replay.cells).sort())
assert.equal(edges.length, 55)
const initial = replay.sample(0,-1)
const traversable = Object.keys(initial.cells).filter(id => initial.cells[id].state.enterable)
const connected = new Set(['wharf'])
for (const id of connected) {
  for (const e of edges) {
    if (e.a === id) connected.add(e.b)
    if (e.b === id) connected.add(e.a)
  }
}
assert.deepEqual(connected, new Set(traversable), '可达地点与快照不一致')
for (const {id, a, b, form} of edges) {
  const line = path(id, a, b), back = path(id, b, a).reverse()
  const water = form === 'border'
  assert.equal(Object.hasOwn(footpaths, id), !water)
  const endpoint = id => vector(water ? berths[id] ?? cells[id] : cells[id])
  assert.ok(vector(line[0]).distanceTo(endpoint(a)) < 1e-8, `${id} 起点错误`)
  assert.ok(vector(line.at(-1)).distanceTo(endpoint(b)) < 1e-8, `${id} 终点错误`)
  assert.equal(line.length, back.length)
  line.forEach((p,i) => assert.ok(vector(p).distanceTo(vector(back[i])) < 1e-8, `${id} 双向路径不一致`))
  for (const [p,q] of legs(line)) {
    const length = vector(p).distanceTo(vector(q))
    assert.ok(length > 0 && Number.isFinite(length), `${id} 存在无效折点`)
    const steps = Math.ceil(length/.25)
    for (let j = 0; j <= steps; j++) {
      const {x,y,z} = vector(p).lerp(vector(q), j/steps)
      if (water) assert.ok(y === 0 && shore(x,z) > 0, `${id} 航道穿岸`)
      else assert.ok(ground(x,z) <= y+.08, `${id} 步道埋入地形`)
    }
  }
}

const movements = replay.events.flatMap(e => e.movements.map(m => ({e,m})))
const routeOf = id => movements.filter(({m}) => m.target_id === id).flatMap(({m}) => m.path)
assert.deepEqual(routeOf('medic'), ['c10', ...walkToCourt, 'c16', 'c18'])
assert.deepEqual(routeOf('skipper'), couriers)
assert.deepEqual(routeOf('evac_boat'), eastPass.concat('c09','c22','c23'))
for (const {e,m} of movements) {
  const at = t => stage.travelling(replay.sample(t).movements.find(x => x.eventIndex === e.index)).position
  const times = [e.start, ...m.segmentEnds]
  for (const [i, id] of m.path.entries()) {
    const from = anchor(m.cells[i], m.target_id), to = anchor(m.cells[i+1], m.target_id)
    assert.ok(at(times[i]).distanceTo(from) < 1e-6, `${id} 起点漂移`)
    assert.ok(at(times[i+1]-1e-7).distanceTo(to) < 1e-4, `${id} 终点漂移`)
  }
}

// A portable page supplies model bytes in inert elements. Feed the same bytes
// through the actual loader in Node, leaving the scene and skinning code intact.
globalThis.document = {
  getElementById(id) {
    const url = new URL(`../public/models/${id.slice('asset-'.length)}.glb`, import.meta.url)
    return { textContent: readFileSync(url).toString('base64'), remove() {} }
  },
}
const assets = await models().finally(() => { delete globalThis.document })
const scene = new Scene(), cast = ensemble(scene, assets), machines = install(scene, assets)
const hull = assets.partOfBoat('Launch'), ramp = assets.partOfBoat('Gangway')
const bounds = obj => new Box3().setFromObject(obj)
const terrain = new Scene()
createPaths(terrain)
// 踏面即使因双面绘制仍能挡住射线，也可能在凹角处反折，投出黑色三角。
// 直接在上传的索引和法线上检查三角形的绕序，覆盖面层和它下面的承台。
{
  const a=new Vector3(),b=new Vector3(),c=new Vector3(),n=new Vector3()
  let triangles=0
  for(const mesh of terrain.children){
    if(!mesh.geometry?.index)continue
    const {index,attributes:{position,normal}}=mesh.geometry
    for(let i=0;i<index.count;i+=3){
      a.fromBufferAttribute(position,index.getX(i))
      b.fromBufferAttribute(position,index.getX(i+1)).sub(a)
      c.fromBufferAttribute(position,index.getX(i+2)).sub(a)
      n.fromBufferAttribute(normal,index.getX(i))
      b.cross(c)
      if(b.lengthSq()<1e-12)continue
      if(n.dot(b)<-.0005*b.length())assert.fail(mesh.name+' 反折，索引 '+i+'，坐标 '+a.toArray())
      triangles++
    }
  }
  assert(triangles>0)
  console.log('道路和支撑面绕序通过，共',triangles,'个三角形。')
}
createBuildings(terrain)
const waterfront = createWaterfront(terrain)
terrain.updateMatrixWorld(true)
const surfaces = []
terrain.traverse(mesh => { if (mesh.isMesh) surfaces.push({mesh, box: bounds(mesh)}) })
const down = new Raycaster(new Vector3(), new Vector3(0,-1,0), 0, 2)
let footError = 0
function support(v, id) {
  const candidates = surfaces.filter(({box:b}) =>
    v.x >= b.min.x && v.x <= b.max.x && v.z >= b.min.z && v.z <= b.max.z
    && v.y >= b.min.y-1.75 && v.y <= b.max.y+.25)
  down.ray.origin.copy(v).y += 1.75
  const hits = down.intersectObjects(candidates.map(s => s.mesh), false)
  const error = Math.min(Math.abs(ground(v.x,v.z)-v.y), ...hits.map(hit => Math.abs(hit.point.y-v.y)))
  // Stair contact follows the grade through the middle of a 14.7 cm riser.
  assert.ok(error < .10 && !hits.some(h => h.point.y > v.y+.16), `${id} 脚下悬空或通路受阻 ${v.toArray()}`)
  footError = Math.max(footError,error)
}
function pose(frame) {
  const devices = stage.actuators(frame)
  cast.update(frame,stage,devices)
  machines(frame,devices)
  waterfront.update(frame,assets.boat)
  scene.updateMatrixWorld(true)
  return devices
}
pose(replay.sample(0,-1))
const valve = part(scene,'Handwheel'), wheel = valve.getWorldPosition(new Vector3())
assert.ok(wheel.distanceTo(vector(mounts.wheel)) < 1e-5)
const rig = id => part(scene,'Role_'+id).parent
const grips = ['FingersL','FingersR'].map(name => part(rig('engineer'),name))
const sockets = new Map(['medic','skipper'].map(id => [id,part(rig(id),'CargoSocket')]))
const hoist = part(terrain,'cargo_hoist')
const float = part(terrain,'Gauge · chamber float')
const lines = ['LineAft','LineFore'].map(id => [part(terrain,'Hawser · '+id),assets.partOfBoat(id)])
const turning = replay.events.filter(e => e.action === 'lower_water' && e.end > e.start &&
  e.changes.some(c=>c.target==='lock_water' && c.path==='state.water_level' && c.after===0))
assert.equal(turning.length,1)
let gripError = 0, gripSamples = 0
function checkGrip() {
  // Hands alternate on the rim. At least one finger joint should remain
  // within a hand's thickness of the moving wheel throughout the stroke.
  const points = valve.geometry.attributes.position
  const v = new Vector3()
  let nearest = Infinity
  for (const grip of grips) {
    const local = valve.worldToLocal(grip.getWorldPosition(new Vector3()))
    for (let i=0; i<points.count; i++) nearest = Math.min(nearest,v.fromBufferAttribute(points,i).distanceTo(local))
  }
  assert.ok(nearest < .05, '工程师手指未触及平衡阀')
  gripError = Math.max(gripError, nearest)
  gripSamples++
}

// Gates use distinct bearings and openings. Measure the inner faces in
// world space and test the installed opening against the centre of its edge.
function gateAt(id, edge, axis) {
  const centre = vector(mounts[id])
  const gate = scene.children.find(o => o.name === 'Gate' && o.position.equals(centre))
  const tower = part(gate,'Abutments'), leaf = part(gate,'Sluice')
  const points = tower.geometry.attributes.position
  let half = Infinity
  for (let i = 0; i < points.count; i++) {
    const v = new Vector3().fromBufferAttribute(points,i).applyMatrix4(tower.matrixWorld)
    half = Math.min(half, Math.abs(v[axis]-centre[axis]))
  }
  const {a,b} = replay.edges[edge]
  const knots = path(edge,a,b).map(([x,,z]) => [x,z])
  assert.ok(legs(knots).some(([u,v]) => distance([centre.x,centre.z],u,v) < .01), `${id} 闸线错位`)
  assert.ok(gate.visible && half*2 > bounds(hull).getSize(new Vector3()).z)
  // Only the inlet starts open. Measure each navigation gate's keel
  // clearance under the moving hull, not against a moored vessel.
  if (axis === 'x') assert.ok(bounds(leaf).max.y < bounds(hull).min.y)
  else assert.ok(bounds(leaf).max.y > bounds(hull).min.y)
  return {centre, half, leaf, id, keel:Infinity, side:Infinity}
}
const east = gateAt('east_gate','c08','z'), west = gateAt('west_gate','c21','z')
const flood = gateAt('flood_gate','c30','x')
let floodGap = Infinity, margin = Infinity, high = -Infinity, low = Infinity
const overlap = new Map()
function clearance(frame, devices) {
  const boat = bounds(hull), inlet = bounds(flood.leaf)
  const {min,max} = boat
  assert.equal(float.position.y,lockLevel(frame))
  const position=assets.boat.position
  const expected=position.x<west.centre.x ? 1 : position.x<east.centre.x ? lockLevel(frame) : 0
  // Include the small waves that wrap around the outlet and the larger
  // wind waves (0.207 m combined amplitude) out in the bay.
  assert.ok(Math.abs(position.y-expected)<(position.x<east.centre.x ? .06 : .21),`船身与水面分离 t=${frame.time}`)
  assert.ok(!devices.west || !devices.east,'两道通航闸同时开启')
  for (const gate of [west,east]) {
    const plate=bounds(gate.leaf)
    if (min.x > plate.max.x || max.x < plate.min.x) continue
    assert.ok(frame.items[gate.id].state.open && (gate===west?devices.west:devices.east)===1,
      `${gate.id} 未完全开启或过早合拢`)
    assert.equal(lockLevel(frame),gate===west?1:0)
    gate.first ??= frame.time
    gate.last = frame.time
    gate.keel = Math.min(gate.keel,min.y-plate.max.y)
    gate.side = Math.min(gate.side,gate.half-Math.max(gate.centre.z-min.z,max.z-gate.centre.z))
  }
  if (min.x <= inlet.max.x && max.x >= inlet.min.x) {
    assert.equal(frame.items.flood_gate.state.open, false)
    floodGap = Math.min(floodGap,min.z-inlet.max.z)
  }
  if (turning[0].start <= frame.time && frame.time < turning[0].end) {
    assert.equal(devices.west,0)
    assert.equal(devices.east,0)
    assert.ok(min.x>bounds(west.leaf).max.x && max.x<bounds(east.leaf).min.x)
    const {x,y,z}=assets.boat.position
    assert.equal(x,cells.chamber[0])
    assert.equal(z,cells.chamber[2])
    assert.ok(Math.abs(y-lockLevel(frame))<.05,'船体未随水位升降')
    high=Math.max(high,y)
    low=Math.min(low,y)
  }
  if (frame.movements.some(m => m.target_id === 'evac_boat')) {
    assert.equal(devices.gangway, 0)
    for (let j=0; j<=24; j++) {
      const x=min.x+(max.x-min.x)*j/24, z=min.z+(max.z-min.z)*j/24
      margin=Math.min(margin,shore(x,min.z),shore(x,max.z),shore(min.x,z),shore(max.x,z))
    }
  }
  if (devices.gangway === 1) {
    const home = frame.items.evac_boat.holder.id, pier = stages[home]
    assert.ok(frame.items.evac_boat.state.moored && pier)
    const tip = ramp.localToWorld(new Vector3(0,0,ramp.geometry.boundingBox.max.z))
    const local = tip.sub(new Vector3(pier.x,cells[home][1],pier.z)).applyAxisAngle(new Vector3(0,1,0),-pier.yaw)
    assert.ok(Math.abs(local.x) < .05 && Math.abs(local.y) < .05 && local.z > 0 && local.z < pier.depth,
      `${home} 跳板未搭岸`)
    overlap.set(home,local.z)
  }
}

// Use exact binary ticks so comparing a reverse frame never drifts to the
// other side of a simultaneous write due to decimal clock accumulation.
const clock = new Transport(replay), hz = 128
clock.speed = 1
function capture(forward, step) {
  const frame = clock.frame, devices = pose(frame)
  if (forward) {
    clearance(frame, devices)
    if (step%4 === 0) {
      for (const m of frame.movements) if (m.mode === 'walk') support(cast.locate(m.target_id), m.target_id)
    }
    if (turning.some(e => e.start <= frame.time && frame.time < e.end)) checkGrip()
    const socket = sockets.get(frame.items.medicine_box.holder.id)
    if (socket) assert.ok(socket.getWorldPosition(new Vector3()).distanceTo(cast.locate('medicine_box')) < 1e-6)
    for (const [id,p] of Object.entries(deck)) {
      if (frame.items[id].holder.id !== 'evac_boat') continue
      // 交接事件先登记乘客，父女随后依次走过仍搭在码头上的跳板。
      // 收板前两人必须到达原来的座位，航程中仍逐帧检查固定锚点。
      if ((id==='father'||id==='child') && frame.items.evac_boat.holder.id==='wharf' &&
          frame.items.evac_boat.state.gangway && (stage.sinceTransfer(frame,id)?.age??Infinity)<1.21) {
        assert.equal(devices.gangway,1)
        const {x,y,z}=assets.boat.worldToLocal(cast.locate(id).clone())
        assert.ok(x>-4 && x<-1.2 && y>=1.199 && y<=1.322 && z>-.5 && z<5.31)
        if(z>=1.79 && z<=4.32)assert.ok(Math.abs(x+1.85)<.12, id+' 登船时偏离跳板')
        continue
      }
      const local = vector(p)
      if (id === 'medicine_box') local.y += .203
      assert.ok(cast.locate(id).distanceTo(assets.boat.localToWorld(local)) < 1e-6, `${id} 离开了甲板锚点`)
    }
    assert.equal(!!cast.locate('inlet_guard'), !!frame.items.inlet_guard)
    assert.equal(!!cast.locate('cargo_hoist'), !!frame.items.cargo_hoist)
    assert.equal(hoist.visible, !!frame.items.cargo_hoist)
    for (const [line, eye] of lines) {
      assert.equal(line.visible, frame.items.evac_boat.state.moored)
      if (line.visible) assert.ok(line.geometry.parameters.path.getPoint(0).distanceTo(eye.getWorldPosition(new Vector3())) < .001)
    }
  }
  const result = [frame.time,frame.eventIndex,frame.chapterIndex,float.position.y,...Object.values(devices),
    ...assets.boat.position.toArray(),...assets.boat.quaternion.toArray(),
    ...[...roles,'medicine_box'].flatMap(id => cast.locate(id)?.toArray() ?? [])]
  if (step%16 === 0) result.push(...stage.trail(frame).flatMap(p => p.toArray()))
  assert.ok(result.every(Number.isFinite), `无效坐标 t=${frame.time}`)
  return result
}
const history = [capture(true,0)]
clock.play(1)
const steps = Math.ceil(replay.duration*hz)
for (let i=1; i<=steps; i++) {
  clock.advance(1/hz)
  history.push(capture(true,i))
}
assert.ok(clock.finished && !clock.playing)
assert.ok(gripSamples > 0, '未采到有效手轮操作')
assert.ok(cast.locate('medicine_box').distanceTo(vector(mounts.hospital_cabinet)) < .21)
assert.ok([west.keel,east.keel,west.side,east.side,floodGap,margin].every(x => x > 0 && Number.isFinite(x)), '船身净空不足或未经过闸区')
assert.ok(high-low>.94 && high-low<1.06,'船在闸室内应下降约一米')
assert.deepEqual([...overlap.keys()], ['wharf','hospital_dock'])
assert.ok(west.last<turning[0].start && turning[0].end<east.first)
for(const gate of [west,east]){
  const closing=replay.events.find(e=>e.action==='close_gate' && e.inputs.gate===gate.id)
  assert.ok(gate.last<closing.start)
}
clock.play(-1)
for (let i=steps-1; i>=0; i--) {
  clock.advance(i===steps-1 ? replay.duration-i/hz : 1/hz)
  assert.deepEqual(capture(false,i),history[i],`倒放与正放不符 t=${i/hz}`)
}
assert.ok(clock.atStart && !clock.playing)

for (const e of replay.events) {
  clock.step(1)
  assert.deepEqual(clock.frame, replay.sample(e.start,e.index))
}
for (const c of replay.chapters) {
  clock.chapter(c.index)
  assert.equal(clock.frame.eventIndex,c.firstEvent)
  assert.equal(clock.frame.chapterIndex,c.index)
  if (c.index && replay.events[c.firstEvent-1].start === c.start) {
    clock.step(-1)
    assert.equal(clock.frame.chapterIndex,c.index-1)
    assert.equal(clock.frame.time,c.start)
    clock.step(1)
    assert.equal(clock.frame.eventIndex,c.firstEvent)
  }
}
clock.seek(0)
clock.speed = .5
clock.play(1)
clock.advance(20)
clock.pause()
clock.advance(5)
const ten = capture(false)
clock.seek(replay.duration)
clock.seek(10)
assert.deepEqual(capture(false),ten)
assert.equal(clock.frame.items.medicine_box.holder.id,'evac_boat')
assert.equal(clock.frame.items.medic.holder.id,'wharf')
clock.play(-1)
clock.seeking = true
clock.advance(2)
assert.equal(clock.frame.time,10)
clock.seeking = false
clock.advance(2)
assert.equal(clock.frame.time,9)
console.log(`主岛 ${hectares.toFixed(4)} 公顷，${streets.length} 条街路相通。案例 64 地点、55 条边双向可定位。`)
for(const gate of [west,east])console.log(`${gate.id} 侧向与船底保守余量 ${gate.side.toFixed(3)} / ${gate.keel.toFixed(3)} m。`)
console.log(`船体下降 ${(high-low).toFixed(3)} m，防洪闸相隔 ${floodGap.toFixed(3)} m，离岸最小余量 ${margin.toFixed(3)} m。两泊位跳板搭岸 ${[...overlap.values()].map(x=>x.toFixed(3)).join(' / ')} m。`)
console.log(`正逆向 ${history.length} 个时刻构件和人物位置一致。步行动线抽样最大竖向偏差 ${(footError*100).toFixed(2)} cm，技师握持手指关节与最近手轮顶点相距至多 ${(gripError*100).toFixed(2)} cm。`)
