import type { PerspectiveCamera, Vector3 } from 'three'
import { plans } from '../atlas.ts'
import type { Frame } from '../replayTypes.ts'
import { makeTake, masonry, type Material } from './materials.ts'
import type { Signal } from './signals.ts'

export type Locate = (id: string) => Vector3 | undefined
const clamp = (n: number) => Math.max(0, Math.min(1, n))

// Nominal near gain and distance to -3 dB in display metres. The bell and
// radio must carry across the bay; ropes and a cabinet latch stay local.
const levels: Record<Material, [gain: number, radius: number]> = {
  air: [.072, 1], breaker: [.18, 27], jetty: [.205, 12], screw: [.62, 18],
  west: [.4, 15], east: [.4, 15], bell: [1, 112], transmit: [.28, 56],
  receive: [.53, 69], gateTravel: [.69, 51], gateSeal: [.77, 50], tie: [.26, 20],
  dropPlank: [.68, 34], windChain: [.43, 29], latch: [.49, 11],
}

interface Channel {
  sound: Material
  anchor: string
  player: AudioBufferSourceNode
  panner: PannerNode | StereoPannerNode
  colour: BiquadFilterNode
  trim: GainNode
  send: GainNode
}

/** Keep audio buffers across edits of the playhead, but never the previous
 * listener's queued attacks, mechanical resonance or gain automation. */
export class HarborMixer {
  private readonly ctx: BaseAudioContext
  private readonly buffers = new Map<Material, AudioBuffer>()
  private readonly beds = new Map<string, Channel>()
  private readonly hits = new Set<Channel>()
  // Includes sources in their short release, even after leaving beds or hits.
  private readonly sounding = new Set<Channel>()
  private readonly ir: AudioBuffer
  private readonly master: GainNode
  private readonly compressor: DynamicsCompressorNode
  private reflections?: ConvolverNode
  private prominenceUntil = 0

  constructor(context: BaseAudioContext) {
    this.ctx = context
    this.ir = masonry(context)
    this.master = context.createGain()
    this.master.gain.value = 0
    this.master.connect(context.destination)
    this.compressor = context.createDynamicsCompressor()
    this.compressor.threshold.value = -14
    this.compressor.knee.value = 12
    this.compressor.attack.value = .003
    this.compressor.ratio.value = 4
    this.compressor.release.value = .23
    this.compressor.connect(this.master)
  }

  volume(value: number) {
    this.master.gain.setTargetAtTime(clamp(value), this.ctx.currentTime, .004)
  }

  private channel(sound: Material, anchor: string, offset: number): Channel {
    const ctx = this.ctx
    const recording = makeTake(sound)
    let buffer = this.buffers.get(sound)
    if (!buffer) {
      buffer = ctx.createBuffer(1, recording.data.length, recording.hz)
      buffer.getChannelData(0).set(recording.data)
      this.buffers.set(sound, buffer)
    }
    const player = ctx.createBufferSource()
    player.buffer = buffer
    player.loop = recording.loop
    const trim = ctx.createGain(), send = ctx.createGain()
    trim.gain.value = send.gain.value = 0
    const colour = ctx.createBiquadFilter()
    colour.type = 'lowpass'
    colour.frequency.value = 12000
    colour.Q.value = -2
    let panner: PannerNode | StereoPannerNode
    if (sound === 'air') {
      panner = ctx.createStereoPanner()
      panner.pan.value = anchor === 'left' ? -.83 : .83
    } else {
      panner = ctx.createPanner()
      panner.panningModel = sound === 'breaker' || sound === 'jetty' ? 'equalpower' : 'HRTF'
      panner.rolloffFactor = 0 // distance and air loss are computed together below
    }
    player.connect(colour).connect(panner).connect(trim).connect(this.compressor)
    if (!this.reflections) {
      this.reflections = ctx.createConvolver()
      this.reflections.buffer = this.ir
      this.reflections.connect(this.compressor)
    }
    trim.connect(send).connect(this.reflections)
    const part = { sound, anchor, player, panner, trim, colour, send }
    this.sounding.add(part)
    player.onended = () => {
      this.hits.delete(part)
      this.sounding.delete(part)
      for (const node of [player, colour, panner, trim, send]) node.disconnect()
    }
    player.start(0, offset % buffer.duration)
    return part
  }

  private release(part: Channel) {
    const now = this.ctx.currentTime
    part.trim.gain.setTargetAtTime(0, now, .008)
    part.player.stop(now + .05)
  }

  clear() {
    for (const channel of this.sounding) {
      channel.trim.disconnect()
      channel.player.stop()
    }
    this.beds.clear()
    this.hits.clear()
    this.sounding.clear()
    this.reflections?.disconnect()
    this.reflections = undefined
    this.prominenceUntil = 0
  }

  mix(frame: Frame, camera: PerspectiveCamera, locate: Locate, speed: number, signals: Signal[]) {
    camera.updateWorldMatrix(true, false)
    const m = camera.matrixWorld.elements
    const listener = this.ctx.listener
    const x = m[12], y = m[13], z = m[14]
    listener.positionX.value = x
    listener.positionY.value = y
    listener.positionZ.value = z
    listener.forwardX.value = -m[8]
    listener.forwardY.value = -m[9]
    listener.forwardZ.value = -m[10]
    listener.upX.value = m[4]
    listener.upY.value = m[5]
    listener.upZ.value = m[6]

    // The acoustic shell uses the same footprint as the visible walls. A soft
    // edge avoids an abrupt cut while orbiting through a roof or doorway.
    const room = ([cx, floor, cz, w, d]: readonly number[], height: number) =>
      clamp((w / 2 + .95 - Math.abs(x - cx)) / 1.9) * clamp((d / 2 + .95 - Math.abs(z - cz)) / 1.9)
      * clamp((height / 2 + 1 - Math.abs(y - floor - height / 2)) / 1.7)
    const pumps = room(plans.pumpHall, 4.9)
    const indoors = Math.max(pumps, room(plans.radio, 4), room(plans.clinic, 5))
    const chamber = locate('chamber')
    const channel = chamber ? clamp((33 - Math.abs(x - chamber.x)) / 17)
      * clamp((12 - Math.abs(z - chamber.z)) / 6) * clamp((10 - y) / 7) : 0
    // If play beat the idle loader, finish the opening group *before* arming
    // the first attack so generating wind cannot eat the bell's clapper.
    if (!this.beds.size) {
      makeTake('air')
      makeTake('breaker')
      makeTake('jetty')
    }
    for (const s of signals) makeTake(s.effect)
    const now = this.ctx.currentTime
    for (const s of signals) {
      if (!locate(s.source)) continue
      this.hits.add(this.channel(s.effect, s.source, 0))
      this.prominenceUntil = now + .64
    }

    const position = (part: Channel, factor: number) => {
      const { sound, panner, player } = part
      const [level, radius] = levels[sound]
      let distance = 0
      if ('positionX' in panner) {
        const source = locate(part.anchor)
        if (!source) return false
        panner.positionX.value = source.x
        panner.positionY.value = source.y
        panner.positionZ.value = source.z
        distance = Math.hypot(source.x - x, source.y - y, source.z - z)
      }
      const environment = sound === 'air' || sound === 'breaker' || sound === 'jetty'
      const machine = sound === 'west' || sound === 'east'
      let wet = .025 + channel * .33
      let cut = 1500 + 12000 / (1 + distance / 43)
      if (environment) {
        factor *= (1 - .76 * indoors) * (1 - .25 * channel) * (now < this.prominenceUntil ? .5 : 1)
        cut *= 1 - .89 * indoors
        wet = 0
      } else if (machine) {
        wet = .075 + .65 * pumps
        factor *= .83 + .47 * pumps
        cut *= .32 + .68 * pumps
      } else if (sound === 'screw') {
        factor *= 1 - .66 * indoors
        cut *= 1 - .81 * indoors
      } else if (sound === 'latch' || sound === 'receive' || sound === 'transmit') {
        wet += indoors * .41
      }
      const levelAtEar = factor * level / Math.hypot(1, distance / radius)
      part.colour.frequency.setTargetAtTime(cut, now, .045)
      part.trim.gain.setTargetAtTime(levelAtEar, now, player.loop ? .042 : .003)
      part.send.gain.setTargetAtTime(wet, now, .038)
      return true
    }
    for (const hit of this.hits) {
      if (!position(hit, 1)) {
        this.release(hit)
        this.hits.delete(hit)
      }
    }

    // Natural pitch even during the slow film. A seek starts a bed at its
    // corresponding audible phase instead of replaying its first attack.
    const maintain = (sound: Material, key: string, factor = 1, phase = 0, rate = 1) => {
      let part = this.beds.get(key)
      if (factor <= 0 || (sound !== 'air' && !locate(key))) {
        if (part) this.release(part)
        this.beds.delete(key)
        return
      }
      if (!part) {
        part = this.channel(sound, key, phase + frame.time / Math.max(.01, speed))
        this.beds.set(key, part)
      }
      part.player.playbackRate.setTargetAtTime(rate, now, .12)
      position(part, factor)
    }
    maintain('air', 'left')
    maintain('air', 'right', .93, 4.28)
    maintain('breaker', 'outer_bay')
    maintain('breaker', 'sea_lane', .74, 5.6)
    maintain('jetty', 'wharf')
    maintain('jetty', 'hospital_dock', .95, 3.83)
    maintain('west', 'west_pump', frame.items.west_pump?.state.running === true ? 1 : 0)
    maintain('east', 'east_pump', frame.items.east_pump?.state.running === true ? 1 : 0)
    const transit = frame.movements.find(v => v.target_id === 'evac_boat' && v.mode === 'water')
    const thrust = transit ? Math.min(1, transit.progress * 8, (1 - transit.progress) * 10) : 0
    maintain('screw', 'evac_boat', transit && frame.items.evac_boat ? .75 + .25 * thrust : 0, 0, .83 + .17 * thrust)
  }
}
