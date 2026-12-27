import { cells, type XYZ } from './atlas.ts'

// Display geometry only. The time assigned to an edge comes from the record,
// including the cross-region approach through the clinic doors.
const links: Record<string, [string, string]> = {}
function link(id: string, a: string, b: string, ...bends: XYZ[]) {
  links[id] = [a, b]
  return [cells[a], ...bends, cells[b]]
}

const quay = cells.wharf[1]
const pier: XYZ = [-53.8,quay,16.05]
const steps: XYZ = [-57.1,2.54,15.49]
const landing: XYZ = [-50.52,quay,15.99]
const rear: XYZ = [-48,quay,23.755]
const apron: XYZ = [66.8,3.6,25.15]
const ramp: XYZ = [72.3,1.2,25.15]
const eastExit: XYZ = [-43.8,3.2,-18]
const plantYard: XYZ = [-43.8,3.27,-20.36]
export const bridge = {
  south: [-66.8,4.4,14.85] as XYZ,
  north: [-66.8,4.4,-6.15] as XYZ,
  width: 3.2,
}
const forecourt: XYZ = [-61.8,3.05,15.73]

/** Control lines shared by the shore cut, the walking poses and the chart.
 * Common landings are the same point, even where two lanes share a flight. */
export const footpaths: Record<string, XYZ[]> = {
  c01: link('c01','control','wharf',[-61.8,3.05,17.4],forecourt,
    steps,pier,landing,[-47.91,quay,15.45]),
  c02: link('c02','wharf','west_pump_room',[-47.91,quay,15.45],landing,pier,steps,forecourt,
    [-62.73,3.05,15.93],[-65.34,4.4,16.39],[-66.8,4.4,16.39],bridge.south,bridge.north,
    [-66.8,4.4,-7.87],[-66.8,3.2,-10.62],[-65.31,3.2,-11.48],[-61,3.2,-11.48]),
  c03: link('c03','west_pump_room','pump_control'),
  c04: link('c04','pump_control','east_pump_room'),
  c10: link('c10','wharf','shelter',[-45.85,quay,17.085]),
  c11: link('c11','shelter','coast_path',[-41.25,quay,20.4],[-40.47,quay,20.4],
    [-38.22,2.87,21.31],[-37.65,2.87,21.54]),
  c12: link('c12','coast_path','coast_mid',[-32.02,3.87,21.91],
    [-29.92,4.34,21.06],[-26.73,4.66,20.98],[-23.67,5.09,21.34],[-20.42,5.99,20.67]),
  c19: link('c19','coast_mid','cliff_path',[-12.08,7.44,16.61],
    [-8.67,8.8,15.68],[-5.53,9.15,14.92],[-1.42,10.52,14.44],[1.78,11.98,15.43]),
  c13: link('c13','cliff_path','cliff_rise',[8.26,12.56,17.51],[11.44,13.45,17.37],
    [15.94,13.82,15.95],[19.07,14.35,15.16]),
  c20: link('c20','cliff_rise','north_walk',[26.63,13.89,16.43],
    [30.84,12.22,17.42],[33.17,12.22,17.18],[37.91,10.27,16.46],[40.47,9.51,16.86],
    [43.04,8.2,17.77]),
  c14: link('c14','lighthouse','north_walk',[54.7,5.8,18.14],
    [51.66,6.65,16.98],[48.8,7.07,16.5],[46.026,8.2,17.565]),
  c15: link('c15','north_walk','hospital_court',[45.68,8.2,19.83],
    [49.69,5.91,22.91],[51.27,5.91,23.75],[55.07,3.6,25.15]),
  c16: link('c16','hospital_court','pharmacy_entry',[63.5,3.6,32.4]),
  c17: link('c17','hospital_dock','hospital_court',ramp,apron),
  c18: link('c18','pharmacy_entry','pharmacy'),
  c24: link('c24','pharmacy','pharmacy_storage'),
  // 两个房间斜对，沿门洞法线进出，转弯留在室内。
  c25: link('c25','pharmacy_entry','pharmacy_storage',[65.9,3.6,36.96],[68.1,3.6,36.96]),
  c26: link('c26','control','dispatch_yard',[-60.2,3.05,20.3],[-60.2,3.05,24.41],
    [-60.5,3.05,25.8],[-59.68,3.05,26.92]),
  c27: link('c27','dispatch_yard','shelter',[-55.37,2.65,26.73],[-50.3,quay+.13,24.8],
    [-48,quay,24.56],rear,[-48,quay,20.4]),
  c28: link('c28','dispatch_yard','shelter_rear',[-53.16,2.78,28.76]),
  c29: link('c29','shelter_rear','dry_store',[-46.06,3.42,30.59],[-43.31,4.49,33.62]),
  c31: link('c31','shelter','dry_store',[-48,quay,20.4],rear,[-48,quay,24.56],
    [-46.24,2.69,26.11],[-43.5,3.43,28.24],[-41.9,4.42,31.88]),
  c32: link('c32','dry_store','supply_court',[-38.45,4.6,34.41],[-34.6,5.04,32.72]),
  c33: link('c33','coast_path','supply_court',[-33.12,4.17,25.47],[-32.9,4.93,28.6]),
  c34: link('c34','supply_court','side_shelter',[-27.23,6.11,31.94],
    [-22.48,8.43,31.42],[-18.2,9.36,31.2]),
  c35: link('c35','coast_mid','side_shelter',[-15.63,6.65,19.57],[-15.33,7.1,21.41],[-15.8,9.36,27.41],[-15.8,9.36,29.25]),
  c36: link('c36','side_shelter','stair_rest',[-13.4,9.36,31.2],[-9.77,10.59,31.25],
    [-5.17,11.19,30.48],[-1.14,13.1,30.05]),
  c37: link('c37','stair_rest','cliff_path',[3.13,13.1,28.91],[4.62,12.64,23.76],[4.54,12.3,17.87]),
  c38: link('c38','cliff_rise','beacon_keeper',[23.58,14.35,16.72],[23.42,14.93,20.84],[25.05,16.55,25.25]),
  c39: link('c39','beacon_keeper','cliff_path',[20.44,16.33,27.6],[13.1,15.44,24.52],
    [8.44,13.5,20.95],[5.86,12.43,18.91],[4.54,12.3,17.87]),
  c40: link('c40','beacon_keeper','north_walk',[28.87,16.29,28.27],
    [32.79,14.14,26.76],[37.04,12.93,25.04],[39.85,10.77,22.91],[43.151,8.2,19.545]),
  c41: link('c41','pump_control','tide_monitor',[-46.25,3.2,-11.48],[-46.25,3.2,-18],
    [-46.08,3.26,-20.36],plantYard),
  c42: link('c42','east_pump_room','tide_service',[-43.8,3.2,-11.48],eastExit,plantYard,
    [-43.91,3.27,-21.47],[-43.7,4.75,-24.69]),
  c43: link('c43','tide_service','tide_monitor',[-40.06,4.69,-25.08],[-35.76,3.36,-23.35]),
  c44: link('c44','east_pump_room','tide_monitor',[-43.8,3.2,-11.48],eastExit,plantYard),
  c55: link('c55','lighthouse','hospital_dock',[61.1,5.8,18.14],[64.45,5.35,18.36],
    [66.34,3.6,21.48],apron,ramp),
}

export function walkPath(id: string, a: string, b: string): XYZ[] {
  const pair = links[id]
  if (!pair || !(pair[0] === a && pair[1] === b || pair[0] === b && pair[1] === a))
    throw new Error('雾港没有这段步道 · ' + id + ' (' + a + '–' + b + ')')
  const line = footpaths[id].map((p): XYZ => [...p])
  return pair[0] === a ? line : line.reverse()
}
