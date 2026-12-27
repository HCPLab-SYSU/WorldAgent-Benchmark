import { en } from './locale.ts'
import type { PerspectiveCamera } from 'three'
import type { Replay, Frame } from './replayTypes.ts'
import { HarborMixer, type Locate } from './audio/mixer.ts'
import { prepare } from './audio/materials.ts'
import { SoundCursor, type Transport } from './audio/signals.ts'

/** One listener, one transport. Only a user gesture opens a device. */
export class HarborAudio {
  private readonly cursor: SoundCursor
  private readonly cancelPreparation = prepare()
  private output?: AudioContext
  private mixer?: HarborMixer
  private suspendTimer?: ReturnType<typeof setTimeout>
  private audible = false
  private muted = false
  private level = .8
  private closed = false

  constructor(replay: Replay) {
    this.cursor = new SoundCursor(replay)
  }

  async unlock(): Promise<void> {
    if (this.closed) return
    // A volume gesture during a pause must not advance suspended voices.
    if (this.output && !this.audible && this.output.state === 'suspended') return
    if (!this.output) {
      if (typeof AudioContext === 'undefined') throw new Error((en ? 'This browser does not support spatial audio.' : '当前浏览器不支持空间声音'))
      const output = new AudioContext({ latencyHint: 'interactive' })
      this.mixer = new HarborMixer(output)
      this.output = output
    }
    await this.output.resume()
  }

  restart() {
    this.cursor.restart()
    this.mixer?.clear()
  }

  setVolume(value: number) {
    if (!Number.isFinite(value)) return
    this.level = Math.max(0, Math.min(1, value))
    if (!this.level) this.silence(true)
    else if (this.audible) this.mixer?.volume(this.level)
  }

  setMuted(value: boolean) {
    this.muted = value
    if (value) this.silence(true)
  }

  private silence(discard: boolean) {
    if (discard) this.mixer?.clear()
    if (!this.audible) return
    this.audible = false
    this.mixer?.volume(0)
    // Let the short fade finish before suspending the whole graph. Pausing
    // keeps a ringing bell at the needle position; seeking cuts that tail.
    this.suspendTimer = setTimeout(() => {
      if (!this.audible) void this.output?.suspend().catch(() => {})
    }, 21)
  }

  update(frame: Frame, camera: PerspectiveCamera, locate: Locate, control: Transport) {
    if (this.closed) return
    const { active, reset, signals } = this.cursor.read(frame, control)
    if (!this.output || !this.mixer) return
    if (reset) this.mixer.clear()
    if (!active || this.muted || this.level === 0) {
      this.silence(false)
      return
    }
    this.mixer.mix(frame, camera, locate, control.speed, signals)
    if (!this.audible) {
      clearTimeout(this.suspendTimer)
      this.audible = true
      this.mixer.volume(this.level)
      void this.output.resume().catch(() => {})
    }
  }

  dispose() {
    if (this.closed) return
    this.closed = true
    this.cancelPreparation()
    clearTimeout(this.suspendTimer)
    this.mixer?.clear()
    void this.output?.close().catch(() => {})
    this.output = undefined
    this.mixer = undefined
  }
}
