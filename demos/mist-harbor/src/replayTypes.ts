/** Shared vocabulary for the reader, sound, camera and scene. All indices start at zero. */
type Fields = Record<string, unknown>
export type Holder = { kind: string, id: string }
export type Item = { type: string, state: Fields, holder: Holder, properties: Fields }
export type Cell = { id: string, name: string, terrain: string, region: string }
export type Edge = { id: string, name: string, a: string, b: string, form: string, length: number }

export type Change = {
  target: string
  path: string
  time: number
  before: unknown
  after: unknown
}

export type Movement = {
  target_id: string
  mode: string
  duration: number
  length: number
  transit: string[]
  from_cell: string
  to_cell: string
  cells: string[]
  path: string[]
  /** Absolute world seconds at the end of each edge. */
  segmentEnds: number[]
}

export type ActiveMovement = Movement & {
  start: number
  end: number
  eventIndex: number
  progress: number
  segmentIndex: number
  segmentProgress: number
}

export type ReplayEvent = {
  index: number
  id: string
  round: string
  chapterIndex: number
  action: string
  actor: string | null
  inputs: Fields
  status: string
  start: number
  end: number
  movements: Movement[]
  changes: Change[]
}

export type Chapter = {
  index: number
  id: string
  title: string
  paragraphs: string[]
  start: number
  end: number
  /** Both bounds are inclusive, even where chapters share a timestamp. */
  firstEvent: number
  lastEvent: number
}

export interface Snapshot {
  items: Record<string, Item>
  cells: Record<string, { state: Fields }>
  edges: Record<string, { state: Fields }>
}

export interface Frame extends Snapshot {
  chamberLevel?: number
  time: number
  chapterIndex: number
  eventIndex: number
  movements: ActiveMovement[]
}

export interface Replay {
  title: string
  duration: number
  cells: Record<string, Cell>
  edges: Record<string, Edge>
  chapters: Chapter[]
  events: ReplayEvent[]
  /** Include all records started by time, optionally stopping at a specific event (-1 for the initial state). */
  sample(time: number, eventIndex?: number): Frame
}
