import { berths, cells, type XYZ } from './atlas.ts'
import { footpaths, walkPath } from './walk.ts'

const tangents: Record<string, XYZ> = {
  wharf:[16,0,0], west_gate_cell:[18,0,-4.6], inner_basin:[16,0,0],
  chamber:[18,0,0], east_gate_cell:[19,0,0], outer_bay:[22,0,0],
  sea_lane:[16,0,6.8], hospital_channel:[.25,0,14.7], hospital_dock:[0,0,13.3],
}
const main = ['wharf','west_gate_cell','inner_basin','chamber','east_gate_cell',
  'outer_bay','sea_lane','hospital_channel','hospital_dock']
const fairways: Record<string,[string,string]> = {
  c05:['wharf','west_gate_cell'], c06:['west_gate_cell','inner_basin'], c21:['inner_basin','chamber'],
  c07:['chamber','east_gate_cell'], c08:['east_gate_cell','outer_bay'], c09:['outer_bay','sea_lane'],
  c22:['sea_lane','hospital_channel'], c23:['hospital_channel','hospital_dock'],
  c30:['flood_channel','west_gate_cell'], c45:['flood_channel','tide_storage'], c46:['tide_storage','upper_inlet'],
  c47:['outer_bay','bay_turn'], c48:['bay_turn','bay_north'], c49:['bay_north','bay_rest'],
  c50:['bay_rest','sea_lane'], c51:['bay_rest','rescue_cove'], c52:['bay_rest','channel_buoy'],
  c53:['channel_buoy','hospital_channel'], c54:['sea_lane','channel_buoy'],
}

export function path(id: string, a: string, b: string): XYZ[] {
  if (Object.hasOwn(footpaths,id)) return walkPath(id,a,b)
  const pair = fairways[id]
  if (!pair || a === b || !pair.includes(a) || !pair.includes(b)) {
    throw new Error('雾港航道与投影不符 · ' + id + ' (' + a + '–' + b + ')')
  }
  const start = berths[a] ?? cells[a], end = berths[b] ?? cells[b]
  if (!tangents[a] || !tangents[b]) return [[...start],[...end]]
  const dir = main.indexOf(b) > main.indexOf(a) ? 1 : -1
  return Array.from({length:33},(_,i) => {
    const t=i/32, s=t*t*(3-2*t)
    return start.map((x,j) => x+(end[j]-x)*s+dir*t*(1-t)*((1-t)*tangents[a][j]-t*tangents[b][j])) as XYZ
  })
}
