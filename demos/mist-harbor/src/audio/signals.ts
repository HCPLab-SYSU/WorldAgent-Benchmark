import type { Frame, Replay, ReplayEvent } from '../replayTypes.ts'

export interface Transport {
  playing: boolean
  direction: 1 | -1
  speed: number
  seeking: boolean
  /** Changes on every explicit jump, including steps at the same timestamp. */
  discontinuity: number
}

export type Effect = 'bell' | 'transmit' | 'receive' | 'gateTravel' | 'gateSeal'
  | 'dropPlank' | 'windChain' | 'tie' | 'latch'

export type Signal = { source: string, effect: Effect, time: number, eventIndex: number }

/** Only recorded writes make the mechanisms sound. Transmission and receipt
 * are themselves events; filing a copy of a message is silent. */
function soundsFor(record: ReplayEvent): Signal[] {
  if (record.status !== 'applied') return []
  const result: Signal[] = []
  function add(source: string, effect: Effect, time: number) {
    result.push({ source, effect, time, eventIndex: record.index })
  }
  if (record.action === 'call_hospital' || record.action === 'receive_hospital_reply') {
    add(String(record.inputs.radio ?? 'radio'), record.action === 'call_hospital' ? 'transmit' : 'receive', record.end)
  }
  for (const { target, path, before, after, time } of record.changes) {
    if (before === after) continue
    if (target === 'radio' && path === 'state.navigation' && after === 'closed') {
      add('bell', 'bell', time)
    } else if ((target === 'west_gate' || target === 'east_gate' || target === 'flood_gate') && path === 'state.open') {
      add(target, after ? 'gateTravel' : 'gateSeal', time)
    } else if (target === 'evac_boat' && path === 'state.gangway') {
      add(target, after ? 'dropPlank' : 'windChain', time)
    } else if (target === 'evac_boat' && path === 'state.moored' && after === true) {
      add(target, 'tie', time)
    } else if (path === 'holder' && record.action === 'place_cargo_in_hospital_cabinet') {
      add(String(record.inputs.cabinet ?? 'hospital_cabinet'), 'latch', time)
    }
  }
  return result
}

type Cursor = Pick<Frame, 'time' | 'eventIndex'>
const includes = (cursor: Cursor, sound: Signal) =>
  cursor.time >= sound.time && cursor.eventIndex >= sound.eventIndex

/** Effects live on the forward interval between observations. Keeping track of
 * positions even when inaudible prevents late delivery after mute or scrubbing. */
export class SoundCursor {
  private readonly marks: Signal[]
  private last?: Cursor & Pick<Transport, 'direction' | 'discontinuity'>
  private opening = true
  private explicitRestart = false

  constructor(replay: Replay) {
    this.marks = replay.events.flatMap(soundsFor).sort((a, b) => a.time - b.time || a.eventIndex - b.eventIndex)
  }

  restart() {
    this.last = undefined
    this.opening = true
    this.explicitRestart = true
  }

  read({ time, eventIndex }: Cursor, control: Transport) {
    const { seeking, playing, direction, discontinuity } = control
    const previous = this.last
    const current = { time, eventIndex, direction, discontinuity }
    this.last = current
    const jump = seeking || (previous ? previous.discontinuity !== discontinuity ||
      (direction === 1 && (time < previous.time || eventIndex < previous.eventIndex)) :
      !this.explicitRestart && (time !== 0 || discontinuity !== 0))
    const reset = jump || direction !== previous?.direction
    const active = playing && !seeking
    if (jump || direction < 0 || (!active && time > 0)) this.opening = false
    let signals: Signal[] = []
    if (active && direction === 1 && !jump) {
      signals = this.marks.filter(s => includes(current, s) && (this.opening || !previous || !includes(previous, s)))
      this.opening = false
    }
    return { active, reset, signals }
  }
}
