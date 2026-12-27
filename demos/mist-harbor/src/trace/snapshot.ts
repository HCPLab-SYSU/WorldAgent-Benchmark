import { en } from '../locale.ts'
import type { Change, Item, Replay, ReplayEvent, Snapshot } from '../replayTypes.ts'
import { fields, identifier, immutable, label, matches, verify, type Fields } from './fields.ts'

type Graph = Pick<Replay, 'cells' | 'edges'>

function readItem(data: unknown, id: string): Item {
  const row = fields(data, id)
  const location = fields(row.holder, (en ? `${id} holder` : `${id} 持有关系`))
  const kind = location.kind
  verify(kind === 'second_level_graph' || kind === 'item', (en ? `${id} has an unknown holder type` : `${id} 持有者类型不明`))
  return {
    type: label(row.type, (en ? `${id} type` : `${id} 类型`)),
    holder: { kind, id: identifier(location.id, (en ? `${id} holder ID` : `${id} 持有者编号`)) },
    properties: fields(row.properties ?? {}, (en ? `${id} properties` : `${id} 属性`)),
    state: fields(row.state, (en ? `${id} state` : `${id} 状态`)),
  }
}

/** Follow recorded ownership all the way to a cell, including cargo on a passenger. */
function ancestry(items: Snapshot['items'], graph: Graph, subject: string) {
  const chain = new Set<string>()
  let id = subject
  while (true) {
    verify(items[id], (en ? `No introduction for entity ${id}` : `缺少实体 ${id} 的出现记录`))
    verify(!chain.has(id), (en ? `${subject} has a circular holder chain` : `${subject} 的持有关系存在循环`))
    chain.add(id)
    const { holder } = items[id]
    if (holder.kind === 'second_level_graph') {
      verify(graph.cells[holder.id], (en ? `${subject} is at an unknown location ${holder.id}` : `${subject} 所在地点 ${holder.id} 未登记`))
      return { chain, cell: holder.id }
    }
    id = holder.id
  }
}

export function addItems(current: Snapshot, graph: Graph, incoming: Fields): Snapshot {
  // Chapter boundaries introduce entities. Existing entities are changed
  // exclusively by the log, never by copying a future checkpoint into place.
  const fresh = Object.keys(incoming).filter(id => !Object.hasOwn(current.items, id))
  if (!fresh.length) return current
  const items = { ...current.items }
  for (const id of fresh) items[identifier(id, (en ? 'entity ID' : '实体编号'))] = readItem(incoming[id], id)
  for (const id of fresh) ancestry(items, graph, id)
  return immutable({ ...current, items })
}

export function readState(raw: Fields, graph: Graph): Snapshot {
  verify(!Object.keys(fields(raw.transit ?? {}, (en ? 'entities in transit' : '在途清单'))).length, (en ? 'Unfinished movement in the initial or final snapshot. Select a complete trace' : '起止快照有未完成的移动，请选择完整轨迹'))
  function states(layer: 'cells' | 'edges') {
    return Object.fromEntries(Object.entries(fields(raw[layer] ?? {}, layer)).map(([id, value]) => {
      verify(Object.hasOwn(graph[layer], id), (en ? `Map entry not found for ${id}` : `地图中找不到 ${id}`))
      return [id, { state: fields(fields(value, id).state, (en ? `${id} state` : `${id} 状态`)) }]
    }))
  }
  const items = fields(raw.items, (en ? 'entity list' : '实体清单'))
  verify(Object.keys(items).length, (en ? 'No entities in the snapshot' : '快照没有任何实体'))
  return addItems({ items: {}, cells: states('cells'), edges: states('edges') }, graph, items)
}

export function checkTravel(state: Snapshot, graph: Graph, event: ReplayEvent) {
  for (const trip of event.movements) {
    const target = trip.target_id
    verify(ancestry(state.items, graph, target).cell === trip.from_cell, (en ? `${event.id} departure point differs from the record` : `${event.id} 出发地点与记录不一致`))
    for (const passenger of trip.transit) {
      verify(ancestry(state.items, graph, passenger).chain.has(target), (en ? `${passenger} did not travel with ${target}` : `${passenger} 未随 ${target} 移动`))
    }
    if (event.status === 'applied' && trip.from_cell !== trip.to_cell) {
      const arrival = event.changes.find(c => c.target === target && c.path === 'holder')
      verify(arrival, (en ? `${event.id} has no matching arrival record` : `${event.id} 缺少对应的到达记录`))
      const position = fields(arrival.after, (en ? 'arrival location' : '到达位置'))
      verify(position.kind === 'second_level_graph' && position.id === trip.to_cell, (en ? `${event.id} arrival location does not match the path` : `${event.id} 到达位置与路径不符`))
      verify(Math.abs(arrival.time - event.start - trip.duration) < 1e-8, (en ? `${event.id} arrival time does not match travel duration` : `${event.id} 到达时间与移动时长不符`))
    }
  }
}

/** A write creates a new version of one entity. Other objects remain shared. */
export function commit(state: Snapshot, graph: Graph, change: Change, event: string, check: boolean): Snapshot {
  const { target, path, before, after } = change
  const groups = (['items', 'cells', 'edges'] as const).filter(g => Object.hasOwn(state[g], target))
  verify(groups.length === 1, (en ? `${event} has an ambiguous or missing change target ${target}` : `${event} 找不到唯一的变更目标 ${target}`))
  const group = groups[0]
  const row = structuredClone(state[group][target])
  const parts = path.split('.')
  const leaf = parts.pop()!
  let node = fields(row, target)
  for (const name of parts) node = fields(node[name], `${target}.${path}`)
  if (check) {
    const old = Object.hasOwn(node, leaf) ? node[leaf] : null
    verify(matches(old, before), (en ? `${event} has a mismatched before value for ${target}.${path}` : `${event} 的 ${target}.${path} 变更前值与轨迹不符`))
  }
  node[leaf] = after
  if (group === 'items') {
    const items = { ...state.items, [target]: readItem(row, target) }
    if (path === 'holder') ancestry(items, graph, target)
    return immutable({ ...state, items })
  }
  verify(path.startsWith('state.') || path === 'state', (en ? `${target} has an invalid map change path` : `${target} 的地图变更路径无效`))
  const next = { state: fields(row.state, target) }
  return immutable({ ...state, [group]: { ...state[group], [target]: next } })
}
