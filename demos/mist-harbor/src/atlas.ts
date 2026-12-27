import { site } from './site.ts'

/** Saltport, in display metres. East +X, up +Y, south +Z. One set of landforms
 * and contact points feeds the 3D world, the nautical chart and the staging.
 * Logical distances, edge order and time come from the trace, never this map. */
export type XYZ = [x: number, y: number, z: number]
export type XZ = [x: number, z: number]

/** Mainland margin, tracing the inner two cuts from the lee of the radio station.
 * The upper pool closes against stone to the north. There is no eastern outlet. */
export const coast: XZ[] = site.coast

// Fixed quay freeboard matches the launch's deck when moored in the upper pool.
export const innerLevel = 1
const quay = innerLevel + 1.2

export const cells: Record<string,XYZ> = {
  // The radio yard, the old salt warehouses and two overlapping walks.
  control: [-61.8,3.05,20.3], dispatch_yard: [-57.1,2.65,26.9],
  wharf: [-45.85,quay,12.88], shelter: [-45.85,quay,20.4], shelter_rear: [-49.3,2.85,29.2],
  dry_store: [-41.9,4.6,34.6], supply_court: [-31.6,5.24,31.5], side_shelter: [-15.8,9.36,31.2],
  stair_rest: [1.3,13.1,30.7], beacon_keeper: [25.3,16.55,28.6],
  coast_path: [-35.2,3.65,22.6], coast_mid: [-16.1,6.65,18.55], cliff_path: [4.9,12.3,16.8],
  cliff_rise: [23.8,14.35,15.6], north_walk: [44.4,8.2,18.25],
  // One dry industrial bank along the former salt works.
  west_pump_room: [-57,3.2,-11.48], pump_control: [-49,3.2,-11.48], east_pump_room: [-41,3.2,-11.48],
  tide_monitor: [-34.5,3.36,-21.8], tide_service: [-43.7,4.75,-25.75],
  flood_channel: [-26,0,-25], tide_storage: [-21,0,-46], upper_inlet: [-11,0,-66],
  // The natural inlet turns into a straight, cut stone chamber.
  west_gate_cell: [-26,0,5.25], inner_basin: [-9.2,0,0], chamber: [8,0,0],
  east_gate_cell: [26.4,0,0], outer_bay: [51.6,0,0], sea_lane: [70.4,0,1.8],
  hospital_channel: [81.5,0,12.4], bay_turn: [71,0,-18.3], bay_north: [75,0,-42.6],
  bay_rest: [98.9,0,-35.4], rescue_cove: [103.2,0,-63.4], channel_buoy: [100.5,0,-6.5],
  // The return course is southbound. The pontoon is on the starboard side.
  hospital_dock: [73.02,1.2,25.15], hospital_court: [63.5,3.60,25.15], lighthouse: [57.9,5.8,18.14],
  pharmacy_entry: [63.5,3.6,34.1], pharmacy: [63.5,3.6,39.25], pharmacy_storage: [69.6,3.6,39.2],
  // Deliberately inaccessible fronts. These points never create walkable links.
  abandoned_beacon: [128,0,-48.7], breaker_rock: [88.6,0,-97.2], cliff_vegetation: [-22,14.5,42],
  coastal_pine: [27,24,43.2], deep_cliff: [3.3,22,49.1], east_seawall: [50,8,-32.1],
  east_wall: [30,4.4,-9.9], lock_wall: [14.8,4.2,9.1], north_dividing_wall: [33.2,13,-59.5],
  north_reef: [110.1,0,-86.8], north_seawall: [-51.88,7.4,-35.28], northern_breakwater: [-4,4.6,-79.1],
  offshore_reef: [74.3,0,-106.4], outer_reef: [136.5,0,-87.7], outer_shoal: [76,0,-69.5],
  south_cliff: [-79.8,26.6,45], south_rocks: [-12,22,47.1], tidal_flat: [12,0,-60.1],
  upstream_shoal: [-39.1,0,-56], west_breakwater: [-58.6,3,2.8], west_sea_rock: [-69.7,16.6,-24.5],
  wet_cliff: [14.9,23,52.1], wind_cliff: [45,10,40.1],
}
export const berths: Record<string,XYZ> = { wharf: [-44,0,8], hospital_dock: [78,0,27] }
export const mounts: Record<string,XYZ> = {
  flood_gate: [-26,0,-12], west_gate: [0,0,0], east_gate: [34,0,0],
  console: [-49,3.2,-13.69], wheel: [-49,4.28,-13.25],
  west_pump: [-57,3.2,-14.48], east_pump: [-41,3.2,-14.48],
  bell: [-59.8,6.23,16.68], radio: [-61.8,4.23,21.66],
  hospital_cabinet: [63.5,4.56,40.53], hospital_dock_signal: [57.9,19.3,15.04],
  lock_water: [8,0,0], gauge: [22.7,1.23,-7.65], cargo_hoist: [-41.24,quay,13.55],
}
export const eastPass = ['c05','c06','c21','c07','c08']
export const walkToCourt = ['c10','c11','c12','c19','c13','c20','c15']
export const couriers = ['c17','c16','c18']
export const village: [number,number,number,number,number][] = site.buildings.slice(4,11)
  .map(({x,z,width,depth,yaw})=>[x,z,width,depth,-yaw])
export const plans = {
  radio: [-61.8,3.05,21.6,7.4,8.4], shelter: [-45.85,quay,20.42,9.2,6.67],
  pumpHall: [-49,3.2,-13.7,24,8.6], clinic: [63.5,3.60,39.2,17.4,13.6],
} as const
