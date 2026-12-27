import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { parseReplay } from '../src/replay.ts'
import { SoundCursor } from '../src/audio/signals.ts'
import { makeTake } from '../src/audio/materials.ts'

const fixture = new URL('../fixtures/mist-harbor.json', import.meta.url)
const replay = parseReplay(JSON.parse(readFileSync(fixture, 'utf8')))
const head = new SoundCursor(replay)
const play = { playing: true, speed: .25, direction: 1, seeking: false, discontinuity: 0 }
const effects = (time, options, event) =>
  head.read(replay.sample(time, event), { ...play, ...options }).signals.map(s => [s.effect, s.source])
const preview = { playing: false }
const opening = [['bell', 'bell'], ['gateSeal', 'flood_gate']]
assert.deepEqual(effects(0, preview), [])
assert.deepEqual(effects(.005), opening)
assert.deepEqual(effects(.01), [])
assert.deepEqual(effects(4), [['tie', 'evac_boat']])
assert.deepEqual(effects(6), [['dropPlank', 'evac_boat'], ['transmit', 'radio']])
assert.deepEqual(effects(10), [['windChain', 'evac_boat'], ['receive', 'radio'], ['gateTravel', 'west_gate']])
assert.deepEqual(effects(13), [['gateSeal', 'west_gate']])
assert.deepEqual(effects(17), [['gateTravel', 'east_gate']])

// Forward crossings sound once, including when a long render frame spans the
// change. Reverse, drag, a chapter cut or an event step never owe us a hit.
const closing = replay.events.find(e => e.id === 'E003.3')
const t = closing.changes[0].time
const shut = [['gateSeal', 'east_gate']]
play.discontinuity++
assert.deepEqual(effects(t + .03, { seeking: true }), [])
assert.deepEqual(effects(t + .06), [])
assert.deepEqual(effects(t + .06, preview), [])
assert.deepEqual(effects(t + .07), [])
assert.deepEqual(effects(t - .18, { direction: -1 }), [])
assert.deepEqual(effects(t), shut)
assert.deepEqual(effects(t + .1), [])
play.discontinuity++
assert.deepEqual(effects(t - .1), [])
assert.deepEqual(effects(t + .14, { speed: 2 }), shut)
play.discontinuity++
assert.deepEqual(effects(t, preview, closing.index), [])
assert.deepEqual(effects(t + .1), [])
play.discontinuity++
assert.deepEqual(effects(replay.chapters[3].start, preview), [])
assert.deepEqual(effects(replay.duration), [['tie', 'evac_boat'], ['dropPlank', 'evac_boat'], ['latch', 'hospital_cabinet']])
play.discontinuity++
assert.deepEqual(effects(0, preview), [])
assert.deepEqual(effects(.01), [])
head.restart()
assert.deepEqual(effects(.01), opening)

const delayed = new SoundCursor({ events: [
  { ...closing, index: 0, start: 1, end: 3, changes: [{ ...closing.changes[0], time: 2 }] },
  { ...closing, index: 1, status: 'rejected', start: 3, end: 3, changes: [] },
] })
const at = (time, eventIndex) => delayed.read({ time, eventIndex }, play).signals
assert.deepEqual(at(1, 0), [])
assert.deepEqual(at(2, 0), [{ time: 2, eventIndex: 0, effect: 'gateSeal', source: 'east_gate' }])
assert.deepEqual(at(3, 1), [])

for (const sound of ['air', 'breaker', 'jetty', 'screw', 'west', 'east', 'bell', 'gateSeal',
  'gateTravel', 'windChain', 'dropPlank', 'tie', 'receive', 'transmit', 'latch']) {
  const { data, loop } = makeTake(sound)
  assert.ok(data.every(x => Math.abs(x) < 1), sound)
  assert.ok(Math.sqrt(data.reduce((sum, x) => sum + x * x, 0) / data.length) > .04, sound)
  if (!loop) assert.ok(data[0] === 0 && data.at(-1) === 0, sound)
}
console.log('声音按记录生效时间触发。拖过关闸无补响，逆向退回后正放仅响一次。')
