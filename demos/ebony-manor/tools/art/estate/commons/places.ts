export type Point=[number,number]
export const places = {
  hall:['中央大厅','Grand Hall','c3_1',0,0,13,12,5.85],
  study:['书房','The Study','c1_1',-14.5,-2,10,8,3.8],
  kitchen:['厨房','Kitchen','c5_1',14.5,-2,10,8,3.8],
  dining:['餐厅','Dining Room','c5_2',14.5,6,10,8,3.8],
  butler:['管家房','Steward’s Room','c1_2',-14.5,6,10,8,3.8],
  corridor:['东翼长廊','East Gallery','c5_3',14.5,12,10,4,3.8],
  doctor:['医生房','Physician’s Room','c5_4',14.5,17.5,10,7,3.8],
  maid:['女佣房','Maid’s Room','c5_5',14.5,24.5,10,7,3.8],
  writer:['作家房','Writer’s Room','c5_6',14.5,32,10,8,3.8],
  merchant:['商人房','Merchant’s Room','c7_6',24.5,32,10,8,3.8],
  generator:['发电机房','Engine House','c1_6',-14.5,21,10,8,3.8],
  courtyard:['后庭','Winter Court','c3_0',0,-13,13,10,0],
  shed:['柴棚','Woodshed','c0_0',-22,-13,7,5,3.05],
  gate:['庄园大门','South Gate','c3_3',0,14.5,11,7,0],
  vestibule:['前厅','Vestibule','c3_2',0,8,13,4,3.8],
  west:['西廊','West Passage','c2_1',-8,2,3,16,3.8],
  east:['内廊','Inner Walk','c4_1',8,15,3,42,3.8],
  rear:['侧廊','Service Walk','c7_2',21,11,3,34,3.8],
  glass:['西翼暖房','Wintergarden','c1_4',-14.5,13.5,10,7,3.8],
} as const
export type Place=keyof typeof places
export const keys=Object.keys(places) as Place[]
export const stops=keys.slice(0,14)
export const rooms=keys.map(id=>{const [title,en,cell,x,z,w,d,h]=places[id];return {id,title,en,cell,x,z,w,d,h}})
export type Room=typeof rooms[number]
export const room=(id:Place)=>rooms.find(p=>p.id===id)!
export function inside(x:number,z:number){
  return rooms.find(p=>p.h>0&&Math.abs(p.x-x)<=p.w/2+.005&&Math.abs(p.z-z)<=p.d/2+.005)
}
export function closest(x:number,z:number){
  return inside(x,z)||rooms.reduce((a,b)=>Math.hypot(a.x-x,a.z-z)<Math.hypot(b.x-x,b.z-z)?a:b)
}
// Axial cells crossed during the passive trace. Visual metres are authoring coordinates only.
export const anchors:Record<string,Point>={
  ...Object.fromEntries(rooms.map(r=>[r.cell,[r.x,r.z]])),
  c1_0:[-14.5,-13],c2_0:[-8,-13],c2_1:[-8,0],c2_2:[-8,4.5],
  c3_4:[0,17.5],c3_5:[0,24.5],c3_6:[0,32],c4_1:[8,0],c4_2:[8,8],c4_4:[8,17.5],c4_6:[8,32],
  c5_1:[11.3,0],c5_2:[11.3,6],c5_3:[11.3,12],c5_4:[11.3,17.5],c5_5:[11.3,24.5],c5_6:[11.3,32],
  c6_1:[18,0],c6_2:[18,8],c6_6:[18,32],c7_1:[21,0],c7_2:[21,8],c7_3:[21,12],c7_4:[21,17.5],c7_5:[21,24.5],
  c1_1:[-12,0],c1_2:[-12,4.5],c7_6:[21,32],c0_0:[-22,-13],c3_1:[0,0]
}

