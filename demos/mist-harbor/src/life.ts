import type { Scene } from 'three'
import { site } from './site.ts'
import { terrainHeight } from './terrain.ts'
import { harborGardens, streetTrees } from './life/arbors.ts'
import { court } from './life/courts.ts'
import { civic } from './life/civic.ts'
import { lanes } from './life/lanes.ts'
import { allotment, clothes } from './life/gardens.ts'
import { bin, creel } from './life/goods.ts'
import { fishHall } from './life/market.ts'
import { resident } from './life/residents.ts'
import { residentGroup, ResidentBatch } from './life/residentMotion.ts'
import { westVillage } from './life/westVillage.ts'
import { highBank } from './life/highBank.ts'

/** 街景居民仍在原有地块中合批，动作只跟随回放，不加入剧情角色。 */
export function createLife(scene: Scene) {
  const rows = new Map<number, ResidentBatch>()
  function row(x: number) {
    const key = Math.floor(-x / 64)
    let b = rows.get(key)
    if (!b) {
      b = new ResidentBatch(991 + key * 191)
      rows.set(key, b)
    }
    return b
  }
  for (const p of site.buildings) {
    if (p.kind === 'market' && p.x < -84) fishHall(row(p.x), p)
  }
  for (const s of site.squares) {
    const [x, z] = s.polygon[0]
    if (x < -84 && z > -30) court(row(x), s.name, s.polygon)
  }
  site.gardens.forEach((yard, i) => {
    const x = yard[0][0]
    if (x < -86) allotment(row(x), yard, i)
  })
  // Selected plots have a deep rear court or a sheltered window bay. Skip
  // crowded rows, keep both doorway steps and the adjacent gutter clear.
  for (const i of [34, 48, 49, 57, 59, 61, 78, 81, 85, 111, 114, 116, 117, 121, 125, 127, 145]) {
    const p = site.buildings[i]
    if (p.kind === 'house' && p.x < -87 && p.height > 6.34) clothes(row(p.x), p, i)
  }
  for (const i of [31, 35, 45, 47, 51, 52, 54, 56, 61, 72, 114, 125, 127, 144]) {
    const p = site.buildings[i]
    if (p.x > -88) continue
    const yaw = -p.yaw + (p.front < 0 ? Math.PI : 0)
    const u = (i % 2 === 0 ? 1 : -1) * p.width * .206, v = p.depth / 2 + .993
    const x = p.x + u * Math.cos(yaw) + v * Math.sin(yaw)
    const z = p.z - u * Math.sin(yaw) + v * Math.cos(yaw)
    const b = row(x)
    const seat = p.kind === 'inn' || i % 2 === 1
    const shop = p.kind === 'shop'
    // The thresholds are level even on a sloping lane. Their lower faces
    // extend into the actual triangles, including the downhill corners.
    const left = shop ? -.472 : -.41, right = shop ? .99 : .41
    const sill = [left, right].flatMap(a => [-.322, .56].map(v =>
      terrainHeight(x + a * Math.cos(yaw) + v * Math.sin(yaw), z - a * Math.sin(yaw) + v * Math.cos(yaw))))
    const y = Math.max(...sill) + .026, depth = y - Math.min(...sill) + .127
    b.at(x, y, z, yaw, () => {
      b.box((left + right) / 2, -depth / 2, .103, right - left, depth, .93, 0x6c5d4c)
      if (p.kind === 'shop') {
        bin(b, false, .284)
        b.at(.023, .284, -.022, .076, () => bin(b, true, .192))
        b.at(.683, 0, -.032, .214, () => creel(b, .23))
      } else if (seat) b.at(0, 0, -.11, 0, () => resident(b, i, 'sit'))
      else creel(b, .31, true)
    })
  }
  streetTrees(row)
  civic(row)
  lanes(row)
  const crowd=residentGroup(scene)
  for (const [key, row] of rows) crowd.add(row,'Saltport · street life ' + key)
  rows.clear()
  westVillage(scene)
  highBank(scene)
  harborGardens(scene)
  return crowd.update
}
