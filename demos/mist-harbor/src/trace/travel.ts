import { en } from '../locale.ts'
import type { ActiveMovement, Cell, Edge, Movement, ReplayEvent } from '../replayTypes.ts'
import { amount, array, fields, identifier, label, verify, type Fields } from './fields.ts'

/** The historical world stores lists. A viewer projection stores dictionaries. */
function index<T>(table: unknown, name: string, decode: (id: string, row: Fields) => T) {
  const result: Record<string, T> = {}
  const entries = Array.isArray(table) ? table.entries() : Object.entries(fields(table, name))
  for (const [key, value] of entries) {
    const row = fields(value, name)
    const id = identifier(row.id ?? key, (en ? `${name} ID` : `${name}编号`))
    verify(!result[id] && (typeof key === 'number' || key === id), (en ? `Duplicate or inconsistent ${name} ID ${id}` : `${name}编号 ${id} 重复或不一致`))
    result[id] = decode(id, row)
  }
  return result
}

export function readGraph(map: Fields) {
  const nav = fields(map.navigation ?? {}, (en ? 'navigation settings' : '导航配置'))
  const lengths = fields(nav.edge_lengths ?? {}, (en ? 'edge lengths' : '边长表'))
  const sizes = index(map.regions ?? {}, (en ? 'region' : '区域'), (_, row) => row.cell_size)
  const cells = index<Cell>(map.cells, (en ? 'location' : '地点'), (id, row) => ({
    id, name: String(row.name || id), terrain: String(row.terrain ?? ''), region: String(row.region ?? ''),
  }))
  const edges = index<Edge>(map.edges, (en ? 'route' : '通路'), (id, row) => {
    const a = identifier(row.a, (en ? `${id} origin` : `${id} 起点`))
    const b = identifier(row.b, (en ? `${id} destination` : `${id} 终点`))
    verify(cells[a] && cells[b] && a !== b, (en ? `${id} connects missing or identical locations` : `${id} 连接了地图中不存在或相同的地点`))
    const form = label(row.form, (en ? `${id} travel mode` : `${id} 通行方式`))
    // Only ratios are needed when the map omits metric lengths. A detail
    // link spans two logical cells under the Ark_003 navigation convention.
    const unit = amount(sizes[cells[a].region] ?? sizes[cells[b].region] ?? nav.default_edge_length ?? 1, (en ? 'cell size' : '格长'))
    const length = amount(lengths[id] ?? row.length ?? unit * (form === 'detail' ? 2 : 1), (en ? `${id} length` : `${id} 长度`))
    verify(length > 0, (en ? `${id} has zero length` : `${id} 长度为零`))
    return { id, a, b, form, length, name: String(row.name || id) }
  })
  verify(Object.keys(edges).length, (en ? 'No available routes on the map' : '地图没有可用通路'))
  return { cells, edges }
}

// Tolerance is for checking sums of exported durations, never for advancing the clock.
const near = (x: number, y: number) => Math.abs(x - y) < 1e-8

export function travel(value: unknown, edges: Record<string, Edge>, event: string, start: number, end: number): Movement {
  const row = fields(value, (en ? `${event} movement` : `${event} 移动`))
  const target_id = identifier(row.target_id, (en ? `${event} moving entity` : `${event} 移动主体`))
  const from_cell = identifier(row.from_cell, (en ? 'departure point' : '出发地点'))
  const to_cell = identifier(row.to_cell, (en ? 'arrival point' : '到达地点'))
  const mode = label(row.mode, (en ? 'travel mode' : '移动方式'))
  const duration = amount(row.duration, (en ? `${event} travel duration` : `${event} 移动时长`))
  const ids = (v: unknown, name: string) => array(v, name).map(i => identifier(i, name))
  const transit = ids(row.transit ?? [target_id], (en ? 'traveling entities' : '随行实体'))
  const path = ids(row.path, (en ? `${event} path` : `${event} 路径`))
  const cells = ids(row.cells, (en ? `${event} waypoints` : `${event} 途经地点`))
  verify(transit.includes(target_id) && new Set(transit).size === transit.length, (en ? `${event} has an invalid list of traveling entities` : `${event} 随行清单错误`))
  verify(cells.length === path.length + 1 && cells[0] === from_cell && cells.at(-1) === to_cell,
    (en ? `${event} waypoints do not match the path` : `${event} 所经地点与路径不符`))
  verify((duration === 0 || path.length) && (start + duration <= end || near(start + duration, end)),
    (en ? `${event} travel duration differs from the record` : `${event} 运动时长与记录不符`))

  let distance = 0
  const cumulative = path.map((edgeId, i) => {
    const link = edges[edgeId], here = cells[i], next = cells[i + 1]
    verify(link && ((link.a === here && link.b === next) || (link.b === here && link.a === next)),
      (en ? `Broken path in ${event}. ${edgeId} does not connect ${here} to ${next}` : `${event} 路径断开，${edgeId} 无法从 ${here} 到达 ${next}`))
    verify(mode === (link.form === 'border' ? 'water' : 'walk'), (en ? `${event} cannot use ${mode} on ${edgeId}` : `${event} 无法以 ${mode} 通过 ${edgeId}`))
    distance += link.length
    return distance
  })
  const length = amount(row.length ?? distance, (en ? `${event} distance` : `${event} 路程`))
  const segments = array(row.segments ?? [], (en ? `${event} segments` : `${event} 分段记录`))
  // In the original export speed was constant over a journey. Explicit
  // segment times in a modern projection supersede those length ratios.
  let segmentEnds = cumulative.map(d => start + duration * (d / distance))
  if (segments.length) {
    verify(segments.length === path.length, (en ? `${event} has an incorrect segment count` : `${event} 分段数量不符`))
    let clock = start
    segmentEnds = segments.map((v, i) => {
      const leg = fields(v, (en ? `${event} segment ${i + 1}` : `${event} 第 ${i + 1} 段`))
      const until = amount(leg.end, (en ? 'segment end time' : '分段终点时间'))
      verify(leg.edge === path[i] && leg.from === cells[i] && leg.to === cells[i + 1]
        && near(amount(leg.start, (en ? 'segment start time' : '分段起点时间')), clock) && until >= clock
        && (leg.duration == null || near(amount(leg.duration, (en ? 'segment duration' : '分段时长')), until - clock)),
      (en ? `${event} has a gap in the path or timing at segment ${i + 1}` : `${event} 第 ${i + 1} 段路径或时间不连续`))
      clock = until
      return until
    })
    verify(near(clock, start + duration), (en ? `${event} segment durations do not add up to the travel duration` : `${event} 分段时长之和与移动时长不符`))
  }
  return { target_id, from_cell, to_cell, mode, duration, transit, path, cells, length, segmentEnds }
}

/** Endpoint frames use the committed holder. A shared boundary enters the next segment. */
export function inTransit(event: ReplayEvent, move: Movement, time: number): ActiveMovement | undefined {
  const start = event.start
  const finish = start + move.duration
  const end = near(finish, event.end) ? event.end : finish
  if (time < start || time >= end || !move.duration) return
  let segmentIndex = move.segmentEnds.findIndex(t => t > time)
  if (segmentIndex < 0) segmentIndex = move.path.length - 1
  const a = move.segmentEnds[segmentIndex - 1] ?? start
  const b = move.segmentEnds[segmentIndex]
  const progress = (time - start) / (end - start)
  const segmentProgress = b === a ? 1 : Math.min(1, (time - a) / (b - a))
  return { ...move, start, end, eventIndex: event.index, progress, segmentIndex, segmentProgress }
}
