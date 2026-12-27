import type { Frame, ReplayEvent } from './replayTypes.ts'

/** Only the visible level moves between two gauge readings. Keep event
 * writes and their timestamps untouched for the log and state inspector. */
export function levelCurve(events:ReplayEvent[]) {
  const intervals=events.flatMap(e=>{
    if(e.status!=='applied')return []
    const change=e.changes.find(c=>c.target==='lock_water' && c.path==='state.water_level')
    if(!change || change.time<=e.start ||
      typeof change.before!=='number' || typeof change.after!=='number')return []
    return [{index:e.index,start:e.start,end:change.time,from:change.before,to:change.after}]
  })
  return (time:number,index:number)=>{
    const span=intervals.find(s=>s.index<=index && s.start<=time && time<s.end)
    if(!span)return undefined
    const f=(time-span.start)/(span.end-span.start)
    return span.from+(span.to-span.from)*f*f*(3-2*f)
  }
}

export function lockLevel(frame:Frame):number {
  return frame.chamberLevel??Number(frame.items.lock_water?.state.water_level??0)
}
