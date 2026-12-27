import { en } from '../locale.ts'
import type { Change, Chapter, ReplayEvent } from '../replayTypes.ts'
import { amount, array, fields, identifier, label, matches, verify, type Fields } from './fields.ts'
import { readGraph, travel } from './travel.ts'
import { castZh as cast } from '../cast.ts'

export type Introduction = { time: number, index: number, items: Fields }

/** Mirror viewer.projection's public-only boundary on imported JSON. */
function publicOnly(input: unknown) {
  if (input === null || typeof input !== 'object') return
  for (const [k, child] of Object.entries(input)) {
    const name = k.toLowerCase().replaceAll('-', '_')
    verify(!/^(?:hidden|reference|oracle|expected|probe|answer|gt_)|^(?:gt|ground_truth|sentences|causal)$/.test(name),
      (en ? 'Private fields found. Select a read-only projection' : '发现非公开字段，请选择只读投影'))
    publicOnly(child)
  }
}

function write(value: unknown, id: string, start: number, end: number): Change {
  const row = fields(value, (en ? `${id} change` : `${id} 变更`))
  const target = identifier(row.target_id ?? row.target, (en ? `${id} change target` : `${id} 变更目标`))
  const path = label(row.path, (en ? `${id} change path` : `${id} 变更路径`))
  const time = amount(row.time === undefined ? end : row.time, (en ? `${id} effective time` : `${id} 生效时间`))
  verify(start <= time && time <= end, (en ? `${id} effective time falls outside the event` : `${id} 生效时间超出起止区间`))
  verify('before' in row && 'after' in row, (en ? `${id} is missing a before or after value` : `${id} 缺少变更前值或后值`))
  verify(/^(?:state|properties)(?:\.|$)|^holder$/.test(path), (en ? `${id} has an unsupported path ${path}` : `${id} 不支持路径 ${path}`))
  path.split('.').forEach(p => identifier(p, (en ? 'change path' : '变更路径')))
  return { target, path, time, before: row.before, after: row.after }
}

export function decode(input: unknown) {
  const file = fields(structuredClone(input), (en ? 'replay file' : '回放文件'))
  const historical = file.format === 1 && !('schema' in file)
  if (!historical) {
    verify(file.schema === 'worldagent.viewer.projection' && file.schema_version === 1, (en ? 'Unknown projection format or version' : '无法识别投影格式或版本'))
    publicOnly(file)
    verify(Array.isArray(file.activity) && Array.isArray(file.state_changes) && 'terminal' in file, (en ? 'Required projection fields are missing' : '只读投影字段不全'))
  }
  const meta = fields(historical ? file.case : file.metadata, (en ? 'case information' : '案例信息'))
  const storyId=historical ? meta.id : meta.case_id
  verify(storyId==='mist-harbor'||storyId==='Ark_003', (en ? 'Select a Mist Harbor replay file' : '请选择雾港的回放文件'))
  // Older exports have their own dramatis personae. Only substitute names
  // declared by that file and only in text, never identifiers or actions.
  if(historical&&storyId==='Ark_003'){
    const people=fields(file.world,(en ? 'map' : '地图')).instances
    const names=new Map<string,string>()
    if(Array.isArray(people))for(const p of people){
      if(p?.type==='person'&&typeof p.name==='string'&&p.name.length>1&&Object.hasOwn(cast,p.id))
        names.set(p.name,cast[p.id as keyof typeof cast])
    }
    const rewrite=(s:string)=>{
      for(const [name,replacement] of names)s=s.replaceAll(name,replacement)
      return s
    }
    for(const chapter of array(file.rounds,(en ? 'chapter' : '章节'))) {
      const note=fields(chapter,(en ? 'chapter' : '章节'))
      if(Array.isArray(note.paragraphs))note.paragraphs=note.paragraphs.map(v=>typeof v==='string'?rewrite(v):v)
    }
    const history=fields(file.trace,(en ? 'replay' : '回放'))
    const states=[history.initial,history.final,...array(history.events,(en ? 'events' : '事件')).map(v=>fields(v,(en ? 'record' : '记录')).snapshot_before)]
    for(const state of states){
      if(!state)continue
      const items=fields(fields(state,(en ? 'snapshot' : '快照')).items,(en ? 'entities' : '实体'))
      for(const id of Object.keys(cast)){
        if(!items[id])continue
        const props=fields(items[id],(en ? 'character' : '角色')).properties
        if(props&&typeof props==='object')for(const [key,v] of Object.entries(props))
          if(typeof v==='string')(props as Fields)[key]=rewrite(v)
      }
    }
  }
  const title = label(meta.title, (en ? 'case title' : '案例标题'))
  const graph = readGraph(fields(historical ? file.world : file.map, (en ? 'map' : '地图')))
  const log = historical ? fields(file.trace, (en ? 'trace' : '轨迹')) : file
  const initial = fields(log.initial, (en ? 'initial state' : '初态'))
  const final = fields(log.final, (en ? 'final state' : '终态'))
  const origin = amount(initial.now ?? 0, (en ? 'start time' : '起始时间'))
  const records = array(log.events, (en ? 'event records' : '事件记录'))
  verify(records.length, (en ? 'No events found' : '没有事件记录'))
  const outline = historical ? file.rounds : meta.rounds ?? meta.chapters
  const notes = array(outline ?? [], (en ? 'chapter list' : '章节清单')).map((n): Fields =>
    typeof n === 'string' ? { id: n } : fields(n, (en ? 'chapter details' : '章节信息')))
  const events: ReplayEvent[] = []
  const chapters: Chapter[] = []
  const introductions: Introduction[] = []
  let sequence = -1, last = origin
  for (let index = 0; index < records.length; index++) {
    const row = fields(records[index], (en ? `record ${index + 1}` : `第 ${index + 1} 条记录`))
    const id = !historical && row.event_id === '' ? `#${index + 1}` : identifier(row.event_id, (en ? 'event ID' : '事件编号'))
    if (!historical) {
      verify(typeof row.source === 'string' && typeof row.source_kind === 'string', (en ? `${id} is missing source fields` : `${id} 缺少来源字段`))
    }
    const order = historical ? index : amount(row.sequence, (en ? `${id} sequence number` : `${id} 记录序号`))
    const start = amount(row.start, (en ? `${id} start time` : `${id} 开始时间`))
    const end = amount(row.end, (en ? `${id} end time` : `${id} 结束时间`))
    const previous = events.at(-1)
    verify(end >= start && start >= origin && Number.isSafeInteger(order)
      && (!previous || start > previous.start || (start === previous.start && order > sequence)),
    (en ? `${id} has an invalid time or sequence number` : `${id} 时间或同刻记录顺序不正确`))
    sequence = order
    last = Math.max(last, end)

    // Only explicit round identifiers or an event manifest can assign a chapter.
    // Without them a projection remains a single sequence, with no invented prose.
    const source = typeof row.source === 'string' && (/^round_\d+$/.test(row.source) || notes.some(n => n.id === row.source))
      ? row.source : undefined
    const manifest = notes.find(n => Array.isArray(n.events) && n.events.includes(id))
    const round = identifier(historical ? row.round :
      row.round ?? source ?? manifest?.id ?? previous?.round ?? notes[0]?.id ?? 'projection', (en ? `${id} round` : `${id} 轮次`))
    if (previous?.round !== round) {
      const position = chapters.length
      const note = notes[position]
      verify(!chapters.some(c => c.id === round) && (!note || note.id === round), (en ? `${round} is out of chapter order` : `${round} 章节顺序不一致`))
      if (position) chapters[position - 1].end = start
      const heading = round === 'projection' ? (en?'Voyage log':'航行记录') : en?`Round ${position+1}`:`第 ${position + 1} 轮`
      chapters.push({
        index: position, id: round, title: label(note?.title ?? heading, (en ? 'chapter title' : '章名')),
        paragraphs: array(note?.paragraphs ?? [], (en ? 'chapter text' : '章节原文')).map(v => label(v, (en ? 'paragraph' : '段落'))),
        firstEvent: index, lastEvent: index, start, end,
      })
      if (historical && row.snapshot_before) {
        const items = fields(fields(row.snapshot_before, (en ? 'opening snapshot' : '章首快照')).items, (en ? 'opening entities' : '章首实体'))
        introductions.push({ time: start, index, items })
      }
    }
    const chapterIndex = chapters.length - 1
    chapters[chapterIndex].lastEvent = index
    const action = label(historical ? row.action : row.rule, (en ? `${id} action` : `${id} 动作名`))
    const actor = row.actor == null || row.actor === '' ? null : identifier(row.actor, (en ? `${id} actor` : `${id} 行动者`))
    const status = label(row.status, (en ? `${id} status` : `${id} 处理结果`))
    const inputs = fields(row.inputs ?? {}, (en ? `${id} inputs` : `${id} 输入`))
    const changes = array(row.changes, (en ? `${id} change` : `${id} 变更`)).map(v => write(v, id, start, end))
    const movements = array(row.movements ?? [], (en ? `${id} movement` : `${id} 移动`)).map(v => travel(v, graph.edges, id, start, end))
    if (status === 'applied' && end > start) {
      if (['walk_person', 'navigate_boat'].includes(action)) verify(movements.length, (en ? `${id} is missing a travel path` : `${id} 缺少移动路径`))
      for (const change of changes) {
        if (change.path !== 'holder') continue
        const from = fields(change.before, (en ? 'departure location' : '出发位置'))
        const to = fields(change.after, (en ? 'arrival location' : '到达位置'))
        if (from.kind === 'second_level_graph' && to.kind === from.kind && from.id !== to.id) {
          verify(movements.some(m => m.target_id === change.target), (en ? `${id} is missing the travel path for ${change.target}` : `${id} 缺少 ${change.target} 的移动路径`))
        }
      }
    }
    if (!['applied', 'interrupted', 'cancelled'].includes(status)) {
      verify(!(movements.length || changes.length), (en ? `${id} has changes despite not being applied` : `${id} 未生效却记录了变更`))
    }
    events.push({ id, index, start, end, action, actor, inputs, round, chapterIndex, status, changes, movements })
  }
  const duration = amount(final.now ?? last, (en ? 'end time' : '结束时间'))
  verify(duration >= last, (en ? 'The final state precedes the last event' : '终态早于事件结束'))
  chapters[chapters.length - 1].end = duration
  if (notes.length) {
    verify(notes.length === chapters.length, (en ? 'Chapter count does not match the trace' : '章节数量与轨迹不符'))
    for (const c of chapters) {
      const entries = notes[c.index].events
      const ids = events.slice(c.firstEvent, c.lastEvent + 1).map(e => e.id)
      verify(entries == null || matches(ids, entries), (en ? `${c.id} has missing or unordered events` : `${c.id} 事件缺失或顺序有误`))
    }
  }

  if (!historical) {
    for (const raw of array(file.checkpoints, (en ? 'public checkpoints' : '公开检查点'))) {
      const cp = fields(raw, (en ? 'checkpoint' : '检查点'))
      verify(Object.keys(cp).every(k => ['id', 'snapshot', 'time', 'clock'].includes(k)), (en ? 'Select a public checkpoint' : '请选择公开检查点'))
      const snap = fields(cp.snapshot, (en ? 'checkpoint snapshot' : '检查点快照'))
      if (!snap.items) continue
      const at = chapters.find(c => c.id === cp.id)
      const time = amount(cp.clock ?? cp.time ?? snap.now ?? at?.start, (en ? 'checkpoint time' : '检查点时间'))
      verify(origin <= time && time <= duration, (en ? 'Checkpoint outside the replay time range' : '检查点超出回放时间范围'))
      const first = events.findIndex(e => e.start === time)
      const index = at?.start === time ? at.firstEvent : first >= 0 ? first : events.findLastIndex(e => e.start < time)
      introductions.push({ index, time, items: fields(snap.items, (en ? 'checkpoint entities' : '检查点实体')) })
    }
  }
  return { title, graph, events, chapters, origin, duration, initial, final, introductions }
}
