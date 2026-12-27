/** Render actual stereo samples in Chromium. No speakers or server needed. */
import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { chromium } from 'playwright-core'
import { build } from 'vite'
import { cells, mounts } from '../src/atlas.ts'
import { parseReplay } from '../src/replay.ts'
import { SoundCursor } from '../src/audio/signals.ts'

const path = new URL('../fixtures/mist-harbor.json', import.meta.url)
const replay = parseReplay(JSON.parse(readFileSync(path, 'utf8')))
const event = id => replay.events.find(e => e.id === id)
const after = id => replay.sample(event(id).start, event(id).index)
const opening = new SoundCursor(replay).read(replay.sample(0),
  { playing: true, direction: 1, speed: .25, seeking: false, discontinuity: 0 }).signals
async function script(name, relative) {
  const entry = fileURLToPath(new URL(relative, import.meta.url))
  const bundle = await build({
    configFile: false, logLevel: 'error',
    build: { write: false, lib: { entry, formats: ['iife'], name } },
  })
  return bundle[0].output[0].code
}
const browser = await chromium.launch(process.env.CHROME_PATH
  ? { executablePath: process.env.CHROME_PATH } : { channel: 'chrome' })
try {
  const page = await browser.newPage()
  await page.addScriptTag({ content: await script('Acoustics', '../src/audio/mixer.ts') })
  const rows = await page.evaluate(async ({ points, start, west, east, both, transit, opening }) => {
    const positions = Object.fromEntries(Object.entries(points).map(([id, [x, y, z]]) => [id, { x, y, z }]))
    const centre = positions.pump_control.x
    const hall = [centre, 5, -11], yard = [centre, 5, -7]
    const sailing = [49, 2.8, 4]
    const pier = [-45, 3, 12]
    async function listen(frame, [x, y, z], { level = .8, effects = [], sources, vanish, turn = 1 } = {}) {
      const context = new OfflineAudioContext(2, 48000, 48000)
      const mixer = new window.Acoustics.HarborMixer(context)
      const camera = {
        matrixWorld: { elements: [turn, 0, 0, 0, 0, 1, 0, 0, 0, 0, turn, 0, x, y, z, 1] },
        updateWorldMatrix() {},
      }
      const locate = id => !sources || sources.includes(id) ? positions[id] : undefined
      mixer.volume(level)
      mixer.mix(frame, camera, locate, .25, effects)
      if (vanish) {
        void context.suspend(.21).then(() => {
          mixer.mix(frame, camera, () => undefined, .25, [])
          return context.resume()
        })
      }
      const output = await context.startRendering()
      let peak = 0
      function rms(channel) {
        const pcm = output.getChannelData(channel)
        let power = 0
        for (let i = 0; i < pcm.length; i++) {
          peak = Math.max(peak, Math.abs(pcm[i]))
          if (i >= 24000) power += pcm[i] ** 2
        }
        return Math.sqrt(power / 24000)
      }
      const L = rms(0), R = rms(1)
      mixer.clear()
      return { L, R, energy: Math.hypot(L, R), peak }
    }
    const motor = { sources: ['evac_boat'] }
    const machines = { sources: ['west_pump', 'east_pump'] }
    return {
      aboard: await listen(transit, sailing),
      shore: await listen(transit, pier),
      engine: await listen(transit, sailing, motor),
      far: await listen(transit, pier, motor),
      reverseView: await listen(transit, sailing, { ...motor, turn: -1 }),
      gone: await listen(transit, sailing, { ...motor, vanish: true }),
      muted: await listen(transit, sailing, { level: 0 }),
      stopped: await listen(start, hall, machines),
      west: await listen(west, hall, machines),
      east: await listen(east, hall, machines),
      inside: await listen(both, hall, machines),
      outside: await listen(both, yard, machines),
      damped: await listen(start, hall),
      breeze: await listen(start, yard),
      opening: await listen(start, pier, { effects: opening }),
      background: await listen(start, pier),
      cut: await listen(start, pier, { sources: ['bell'], effects: opening, vanish: true }),
    }
  }, {
    points: { ...cells, ...mounts, evac_boat: cells.outer_bay },
    start: replay.sample(0), west: after('E004.3'), east: after('E004.4'), both: replay.sample(5),
    // End of the recorded departure, with the boat at the outer-bay anchor.
    transit: replay.sample(event('E006.6').end - .0001), opening,
  })
  console.table(Object.fromEntries(Object.entries(rows).map(([id, values]) =>
    [id, Object.fromEntries(Object.entries(values).map(([k, v]) => [k, +v.toFixed(5)]))])))
  const { aboard, shore, engine, far, reverseView, muted, gone, stopped, west, east,
    inside, outside, damped, breeze, opening: intro, background, cut } = rows
  for (const row of Object.values(rows)) assert.ok(row.peak < 1, '混音保留峰值余量')
  assert.ok(engine.energy > far.energy * 2 && aboard.energy > shore.energy, '同一次离港在岸上比艇上轻')
  assert.ok(engine.R > engine.L && reverseView.R < reverseView.L, '相机转身后声像反转')
  assert.ok(gone.energy < engine.energy * .3 && cut.energy < intro.energy * .3, '消失的声源不留旧声')
  assert.equal(muted.peak, 0)
  assert.ok(west.L > west.R && east.R > east.L, '两台泵独立开停和定位')
  assert.ok(inside.energy > outside.energy && inside.energy > stopped.energy * 3, '室内机械声')
  assert.ok(damped.energy < breeze.energy * .5, '进入泵站后风浪收窄')
  assert.ok(intro.energy > background.energy * 1.8, '封航钟和关闸声高于环境声')

  // Run the public transport as well as the offline mix. A paused camera
  // orbit and an unlock gesture must leave the actual audio clock at rest.
  await page.addScriptTag({ content: await script('Player', '../src/audio.ts') })
  const states = await page.evaluate(async ({ events, frame, point }) => {
    let device
    window.AudioContext = class extends AudioContext {
      constructor(options) {
        super(options)
        device = this
      }
    }
    const sound = new window.Player.HarborAudio({ events })
    const matrixWorld = { elements: [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, -45, 3, 12, 1] }
    const camera = { matrixWorld, updateWorldMatrix() {} }
    const update = playing => sound.update(frame, camera,
      id => id === 'bell' ? { x: point[0], y: point[1], z: point[2] } : undefined,
      { playing, direction: 1, speed: .25, seeking: false, discontinuity: 0 })
    const wait = ms => new Promise(resolve => setTimeout(resolve, ms))
    update(false)
    await sound.unlock()
    update(true)
    await wait(110)
    const started = device.state
    update(false)
    await wait(120)
    const paused = device.state, before = device.currentTime
    matrixWorld.elements[12] = -58
    update(false)
    await sound.unlock()
    await wait(90)
    const still = device.currentTime === before
    update(true)
    await wait(120)
    const resumed = device.currentTime > before
    sound.dispose()
    await wait(70)
    return { started, paused, still, resumed, end: device.state }
  }, { events: replay.events, frame: replay.sample(0), point: mounts.bell })
  assert.deepEqual(states, { started: 'running', paused: 'suspended', still: true, resumed: true, end: 'closed' })
  console.log('暂停换机位时 Web Audio 时钟冻结，恢复后推进，退出后关闭。')
} finally {
  await browser.close()
}
