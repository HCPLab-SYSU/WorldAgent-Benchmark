import type { Frame, Replay } from './replayTypes.ts'

/** Time and the input-order cursor are separate. Passing a boundary as a
 * continuous timestamp takes all writes, while stepping takes one record. */
export class Transport {
  readonly replay: Replay
  frame: Frame
  playing = false
  direction: 1|-1 = 1
  speed = .2
  seeking = false
  individual = false
  discontinuity = 0

  constructor(replay:Replay) {
    this.replay = replay
    this.frame = replay.sample(0,-1)
  }
  get finished() {
    return this.frame.time >= this.replay.duration && this.frame.eventIndex === this.replay.events.length-1
  }
  get atStart() { return this.frame.eventIndex === -1 }
  /** True only for an intentional replay from the end. */
  play(direction: 1|-1) {
    const restart = direction === 1 && this.finished
    if (restart || (direction === -1 && this.frame.time <= 0)) this.seek(restart ? 0 : this.replay.duration)
    this.direction = direction
    this.playing = true
    this.seeking = this.individual = false
    return restart
  }
  pause() { this.playing = false }
  advance(delta:number) {
    if (!this.playing || this.seeking) return
    const t = this.frame.time + this.direction * this.speed * Math.max(0,delta)
    this.frame = t <= 0 && this.direction < 0 ? this.replay.sample(0,-1) : this.replay.sample(t)
    if (this.direction > 0 ? this.finished : this.atStart) this.pause()
  }
  seek(t:number) {
    this.discontinuity++
    this.individual = false
    this.frame = t <= 0 ? this.replay.sample(0,-1) : this.replay.sample(t)
  }
  chapter(index:number) {
    const c = this.replay.chapters[index]
    if (!c) return
    this.discontinuity++
    this.individual = false
    this.frame = this.replay.sample(c.start,c.firstEvent)
  }
  select(index:number) {
    const event = this.replay.events[index]
    if (!event && index !== -1) return
    this.pause()
    this.discontinuity++
    this.individual = !!event
    this.frame = event ? this.replay.sample(event.start,index) : this.replay.sample(0,-1)
  }
  step(direction:1|-1) {
    this.select(Math.max(-1,Math.min(this.frame.eventIndex+direction,this.replay.events.length-1)))
  }
}
