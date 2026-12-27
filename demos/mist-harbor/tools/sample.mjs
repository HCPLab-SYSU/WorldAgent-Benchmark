import { readFileSync } from 'node:fs'

export const fixture = new URL('../fixtures/mist-harbor.json', import.meta.url)

/** The browser never receives a full source package, future snapshots for
 * replay, evaluation artefacts, or the trajectory's timing annotations. */
export function sampleBundle() {
  const { format, case: info, trace, world, rounds } = JSON.parse(readFileSync(fixture, 'utf8'))
  const { default_edge_length, edge_lengths } = world.navigation
  const introduced = new Set(Object.keys(trace.initial.items))
  const events = trace.events.map((e,i) => {
    const { event_id, round, action, actor, status, inputs, start, end, changes, movements } = e
    const publicEvent = { event_id, round, action, actor, status, inputs, start, end, changes, movements }
    if (round !== trace.events[i-1]?.round) {
      const fresh = Object.entries(e.snapshot_before.items).filter(([id]) => !introduced.has(id))
      if (fresh.length) {
        publicEvent.snapshot_before = { items: Object.fromEntries(fresh) }
        fresh.forEach(([id]) => introduced.add(id))
      }
    }
    return publicEvent
  })
  return {
    format, case: { id:info.id, title:info.title },
    rounds: rounds.map(({id,title,paragraphs,events}) => ({id,title,paragraphs,events})),
    world: {
      cells: world.cells.map(({id,name,region,terrain}) => ({id,name,region,terrain})),
      edges: world.edges.map(({id,name,a,b,form}) => ({id,name,a,b,form})),
      navigation: { default_edge_length, edge_lengths },
    },
    trace: { initial:trace.initial, events, final:trace.final },
  }
}
