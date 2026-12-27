import { en } from './locale.ts'
import type { Frame, Replay, Snapshot } from './replayTypes.ts'
import { decode } from './trace/decode.ts'
import { levelCurve } from './lockLevel.ts'
import { addItems, checkTravel, commit, readState } from './trace/snapshot.ts'
import { inTransit } from './trace/travel.ts'
import { immutable, matches, verify } from './trace/fields.ts'

export type * from './replayTypes.ts'

interface Entry {
  time: number
  index: number
  apply: (state: Snapshot, validate: boolean) => Snapshot
}

/**
 * The event list describes when actions begin. The revision list describes
 * when their effects take hold. Neither the novel nor the final snapshot is
 * needed during playback. All readers use the same stateless seek function.
 */
export function parseReplay(input: unknown): Replay {
  const data = decode(input)
  const { graph, title, events, chapters, origin, duration } = data
  const initial = readState(data.initial, graph)
  const expected = readState(data.final, graph)
  const journeys = events.filter(e => e.movements.length)
  const chamber=levelCurve(events)
  const entries: Entry[] = data.introductions.map(({ time, index, items }) => ({
    time, index, apply: s => addItems(s, graph, items),
  }))
  const busyUntil = new Map<string, number>()
  for (const event of journeys) {
    for (const trip of event.movements) {
      for (const subject of trip.transit) {
        verify((busyUntil.get(subject) ?? 0) <= event.start + 1e-8, (en ? `${subject} has overlapping movements` : `${subject} 的移动时间重叠`))
        busyUntil.set(subject, event.start + trip.duration)
      }
    }
    entries.push({
      time: event.start, index: event.index,
      apply(state, validate) {
        if (validate) checkTravel(state, graph, event)
        return state
      },
    })
  }
  for (const event of events) {
    for (const change of event.changes) {
      entries.push({
        time: change.time, index: event.index,
        apply: (state, validate) => commit(state, graph, change, event.id, validate),
      })
    }
  }

  // Stable sort also preserves the original order of writes within an event.
  entries.sort((a, b) => a.time - b.time || a.index - b.index)
  let current = initial
  const revisions = entries.map(entry => {
    current = entry.apply(current, true)
    return { time: entry.time, index: entry.index, state: current }
  })
  for (const layer of ['items', 'cells', 'edges'] as const) {
    const keys = new Set([...Object.keys(current[layer]), ...Object.keys(expected[layer])])
    for (const id of keys) {
      verify(matches(current[layer][id], expected[layer][id]), (en ? `${id} has a mismatched final state. Check for missing changes or opening snapshots` : `${id} 的终态不符，请检查缺失的变更或章首快照`))
    }
  }

  function stateAt(time: number, index: number) {
    // A caller may inspect the end of a long action while excluding a
    // shorter, later action that has already finished. Such partial views
    // are rare. Filter the original entries instead of caching combinations.
    if (events[index + 1]?.start < time) {
      let prefix = initial
      for (const entry of entries) {
        if (entry.time > time) break
        if (entry.index <= index) prefix = entry.apply(prefix, false)
      }
      return prefix
    }
    const revision = revisions.findLast(r => r.time < time || (r.time === time && r.index <= index))
    return revision?.state ?? initial
  }

  function sample(seconds: number, limit = events.length - 1): Frame {
    verify(Number.isFinite(seconds), (en ? 'Choose a valid replay time' : '请选择有效的回放时间'))
    verify(Number.isInteger(limit) && limit >= -1 && limit < events.length, (en ? 'Event index out of range' : '事件位置超出范围'))
    const time = Math.min(duration, Math.max(origin, seconds))
    const eventIndex = Math.min(limit, events.findLastIndex(e => e.start <= time))
    const chapterIndex = events[eventIndex]?.chapterIndex ?? 0
    const movements: Frame['movements'] = []
    for (const event of journeys) {
      if (event.index > eventIndex) break
      if (time >= event.end) continue
      for (const trip of event.movements) {
        const position = inTransit(event, trip, time)
        if (position) movements.push(position)
      }
    }
    return { time, eventIndex, chapterIndex, movements, chamberLevel:chamber(time,eventIndex), ...stateAt(time, eventIndex) }
  }
  return immutable({ title, duration, chapters, events, sample, ...graph })
}
