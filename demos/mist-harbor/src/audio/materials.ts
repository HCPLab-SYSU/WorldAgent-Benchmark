import type { Effect } from './signals.ts'

export type Bed = 'air' | 'breaker' | 'jetty' | 'screw' | 'west' | 'east'
export type Material = Bed | Effect
const seconds: Record<Material, number> = {
  air: 11, breaker: 13, jetty: 12, screw: 4, west: 4, east: 4,
  bell: 4.8, transmit: .54, receive: .93, gateTravel: 1.7, gateSeal: 2.4,
  dropPlank: 1.35, windChain: 1.2, tie: 1.06, latch: .47,
}

const hz = 24000
const sin = (cycles: number) => Math.sin(cycles * Math.PI * 2)
const bellShape = (u: number) => u < 0 || u > 1 ? 0 : sin(.5 * u) ** 2
const beds = new Set<Material>(['air', 'breaker', 'jetty', 'screw', 'west', 'east'])
const contacts = { gateTravel: .88, gateSeal: .69, dropPlank: .38, windChain: .58, latch: .09 }

/** A single seeded airflow split into pressure, midrange friction and spray. */
class Noise {
  state: number
  bass = 0
  mid = 0
  high = 0
  constructor(key: number) { this.state = key }
  sample() {
    let s = this.state
    s ^= s << 13
    s ^= s >>> 17
    s ^= s << 5
    this.state = s
    const x = s / 2147483648
    this.bass += .062 * (x - this.bass)
    this.mid += .36 * (x - this.mid)
    this.high += .79 * (x - this.high)
  }
}

/** Strike a bank of damped modes. A second-order recurrence keeps the cost
 * independent of the pitch and avoids sampling a long tail of trigonometry. */
function strike(data: Float32Array, at: number, pitch: number, decay: number, gain: number) {
  const start = Math.floor(at * hz)
  const end = Math.min(data.length, Math.ceil(start + hz * decay * 7))
  const d = Math.exp(-1 / (decay * hz))
  const coefficient = 2 * d * Math.cos(2 * Math.PI * pitch / hz)
  let prior = 0, x = sin(pitch / hz) * gain
  for (let i = start; i < end; i++) {
    data[i] += x
    const next = coefficient * x - d * d * prior
    prior = x
    x = next
  }
}

function resonances(id: Material, data: Float32Array) {
  if (id === 'bell') {
    // The slightly split rim modes beat against each other after the clapper.
    for (const [freq, decay, level] of [[193, 1.35, .42], [392, 1.04, .65], [394.3, .91, .48],
      [476, .74, .41], [601, .62, .31], [808, .51, .38], [1058, .4, .3], [1731, .21, .28], [2744, .134, .21]]) {
      strike(data, .015, freq, decay, level)
    }
  }
  if (id === 'jetty' || id === 'tie') {
    for (const t of id === 'jetty' ? [2.61, 2.84, 6.26, 10.1] : [.28, .42]) {
      strike(data, t, 115, .036, .34)
      strike(data, t, 261, .051, .16)
      strike(data, t + .019, 544, .03, .065)
    }
  }
  const stop = contacts[id as keyof typeof contacts]
  if (!stop) return
  const steel = id === 'gateSeal' || id === 'gateTravel'
  const base = steel ? 57 : id === 'latch' ? 285 : 127
  // The pitch sequence alternates as successive links leave the sprocket.
  for (let t = .01, i = 0; t < stop; t += .057 + .002 * i++) {
    strike(data, t, 864 + (i * 113) % 400, .049, .075)
    strike(data, t, 2350 - (i * 41) % 390, .021, .044)
  }
  const weight = id === 'gateTravel' || id === 'windChain' ? .4 : 1
  strike(data, stop, base, steel ? .19 : .075, .82 * weight)
  strike(data, stop, base * 2.21, .087, .56 * weight)
  strike(data, stop, base * 5.6, steel ? .36 : .11, .22 * weight)
  strike(data, stop + .095, base * 1.24, .05, .28 * weight)
}

function layer(id: Material) {
  const noise = new Noise(91 + id.charCodeAt(0) * 7919 + id.charCodeAt(1))
  return (t: number) => {
    noise.sample()
    const low = noise.bass, rub = noise.mid - low, foam = noise.high - noise.mid
    switch (id) {
      case 'air': {
        const gust = .55 + .25 * sin(t * .16) + .1 * sin(t * .42) + .07 * sin(t * .81 + .2)
        return (low + .2 * rub + .048 * foam) * gust + .013 * gust ** 3 * sin(309 * t + 4 * sin(.4 * t))
      }
      case 'breaker': {
        const swell = .5 + .5 * sin(t * .237 + .09 * sin(t * .11))
        const white = swell ** 4 * (.74 + .26 * sin(t * 2 + .12 * sin(7 * t)))
        return low * (1 + swell) + rub * (.13 + .79 * white) + foam * (.05 + .42 * white)
      }
      case 'jetty':
      case 'tie': {
        const stretch = id === 'tie' ? bellShape(t / .79) : bellShape((t - 1.3) / .57) +
          bellShape((t - 5.55) / .74) + bellShape((t - 9.6) / .38)
        const groan = sin(144 * t + 3.7 * sin(1.2 * t)) + .32 * sin(419 * t + 7 * sin(1.2 * t))
        const friction = groan * (.51 + .49 * sin(24 * t + .6 * sin(5 * t))) + rub + .3 * foam
        const slap = (.55 + .45 * sin(.63 * t + .12 * sin(t))) ** 4
        return stretch * friction * .19 + (.19 + .78 * slap) * (low + .22 * rub)
      }
      case 'screw':
      case 'west':
      case 'east': {
        const diesel = id === 'screw'
        const phase = (diesel ? 36 : id === 'west' ? 23 : 26) * t + (diesel ? .22 : .031) * sin(t * .5)
        const stroke = (.5 + .5 * sin(phase)) ** 6
        const bearing = sin(phase * 2) + .61 * sin(phase * 3) + .27 * sin(phase * 6 + .09 * sin(phase))
        const load = diesel ? .24 * sin(phase) : .27 * sin(phase * 15 + .06 * sin(phase * 2))
        return .33 * bearing + load + (low * 2.5 + .74 * rub) * (.36 + 1.12 * stroke) + .16 * foam
      }
      case 'bell': return (rub + foam) * Math.exp(-Math.abs(t - .015) * 80)
      case 'receive':
      case 'transmit': {
        const reply = id === 'receive'
        const squelch = bellShape(t / (reply ? .91 : .52))
        const carrier = reply ? bellShape((t - .07) / .16) * sin(1440 * t) +
          bellShape((t - .27) / .23) * sin(971 * t) : bellShape((t - .13) / .19) * sin(1012 * t)
        const grain = .95 * rub * (.68 + .32 * sin(18 * t + .4 * sin(7 * t))) + .27 * foam
        return Math.tanh(grain * squelch + .84 * carrier) + .5 * foam * bellShape((t - (reply ? .78 : .36)) / .1)
      }
      case 'gateSeal':
      case 'gateTravel':
      case 'windChain':
      case 'dropPlank':
      case 'latch': {
        const stop = contacts[id]
        const impact = bellShape((t - stop + .013) / .06)
        const travel = bellShape(t / (stop + .09)) ** .33
        return (low * 1.51 + .44 * rub + .09 * foam) * travel + (rub + .54 * foam) * impact
      }
    }
  }
}

/** The last 180 ms of the extra take are
 * blended into the head, including noise, to prevent periodic seam clicks. */
function* record(id: Material) {
  const at = layer(id)
  const data = new Float32Array(Math.round(seconds[id] * hz))
  const loop = beds.has(id)
  // Yield between blocks so a 13-second swell never monopolizes a film frame.
  for (let first = 0; first < data.length; first += 8192) {
    const end = Math.min(first + 8192, data.length)
    for (let i = first; i < end; i++) data[i] = at(i / hz)
    yield
  }
  resonances(id, data)
  if (loop) {
    const overlap = Math.floor(.18 * hz)
    for (let i = 0; i < overlap; i++) {
      const phase = i / overlap / 4
      data[i] = data[i] * sin(phase) + at((data.length + i) / hz) * sin(.25 - phase)
    }
  }
  let sum = 0, peak = .0001
  for (let i = 0; i < data.length; i++) {
    if (!loop) data[i] *= Math.min(1, i / 100, (data.length - i - 1) / 680)
    sum += data[i] * data[i]
    peak = Math.max(peak, Math.abs(data[i]))
  }
  const multiplier = Math.min(.9 / peak, .132 / Math.sqrt(sum / data.length))
  for (let i = 0; i < data.length; i++) data[i] *= multiplier
  return { data, hz, loop }
}

type Take = { data: Float32Array, hz: number, loop: boolean }
const takes = new Map<Material, Take>()
const jobs = new Map<Material, ReturnType<typeof record>>()
function advance(id: Material) {
  const ready = takes.get(id)
  if (ready) return ready
  let job = jobs.get(id)
  if (!job) {
    job = record(id)
    jobs.set(id, job)
  }
  const block = job.next()
  if (block.done) {
    jobs.delete(id)
    takes.set(id, block.value)
    return block.value
  }
}

/** Offline playback also works on an immediate click. Finish only the
 * requested material, preserving the work done in previous idle periods. */
export function makeTake(id: Material): Take {
  let clip = advance(id)
  while (!clip) clip = advance(id)
  return clip
}

export function prepare() {
  const queue: Material[] = ['air', 'breaker', 'jetty', 'bell', 'gateSeal', 'tie',
    'west', 'east', 'transmit', 'dropPlank', 'receive', 'windChain', 'gateTravel', 'screw', 'latch']
  function next(deadline?: IdleDeadline) {
    if (!queue.length) return
    const end = performance.now() + Math.min(6, deadline?.timeRemaining() ?? 5)
    do {
      if (advance(queue[0])) queue.shift()
    } while (queue.length && performance.now() < end)
    if (queue.length) schedule()
  }
  function schedule() {
    if (typeof requestIdleCallback === 'function') requestIdleCallback(next, { timeout: 170 })
    else setTimeout(next, 20)
  }
  schedule()
  return () => { queue.length = 0 }
}

/** Short concrete reflections with a softer, decorrelated stereo tail. */
export function masonry(context: BaseAudioContext) {
  const rate = context.sampleRate
  const ir = context.createBuffer(2, Math.floor(.84 * rate), rate)
  for (const channel of [0, 1]) {
    const samples = ir.getChannelData(channel)
    const noise = new Noise(893731 + 73 * channel)
    for (let i = Math.floor(.027 * rate); i < samples.length; i++) {
      noise.sample()
      samples[i] = (.125 * noise.mid + .16 * noise.bass) * Math.exp(-i / rate * 9)
    }
    for (const ms of [13, 21, 28, 39, 63]) samples[Math.round(rate * .001 * (ms + 1.9 * channel))] += 4 / ms
  }
  return ir
}
