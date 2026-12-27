import { cast } from './cast.ts'
import { en } from './locale.ts'
import { place } from './places.ts'
import type { Replay,ReplayEvent } from './replayTypes.ts'
const names:Record<string,string>=en?{
  ...cast,
  hospital_dock_signal:'Hospital Pontoon',west_gate:'Inner Harbor Gate',east_gate:'Outer Bay Gate',flood_gate:'North Flood Gate',
  west_pump:'West Pump',east_pump:'East Pump',medicine_box:'Medicine Chest',evac_boat:'Evacuation Boat',
}:{
  ...cast,
  hospital_dock_signal:'医院浮码头',west_gate:'内港闸',east_gate:'外湾闸',flood_gate:'北渠防洪闸',
  west_pump:'西泵',east_pump:'东泵',medicine_box:'药箱',evac_boat:'避难艇',
}
const verbs:Record<string,string>=en?{
  observe_tide:'Record the incoming tide',announce_closure:'Ring the harbor closure bell',close_gate:'Close ',open_gate:'Open ',
  moor_boat:'Moor the boat',verify_mooring:'Check the mooring lines',register_passenger:'Register ',
  start_pump:'Start ',stop_pump:'Stop ',confirm_pump_readiness:'Confirm both pumps are ready',
  lower_water:'Lower the lock water level',lower_gangway:'Lower the gangway',raise_gangway:'Raise the gangway',call_hospital:'Radio the hospital',
  board_person:'Board the boat',seal_cargo:'Seal the medicine chest',take_cargo:'Take the medicine chest',receive_hospital_reply:'Receive the hospital’s reply',
  record_hospital_reply:'Log the hospital’s reply',load_cargo_onto_boat:'Load the medicine chest',report_departure_ready:'Report ready to depart',
  confirm_balance:'Confirm equal water pressure',unmoor_boat:'Cast off',record_arrival:'Receive the Outer Bay signal',
  prepare_hospital_receiving:'Prepare for the boat’s arrival',activate_guidance_light:'Light the beacon',verify_arrival_code:'Verify the arrival code',
  disembark_person:'Step onto the pontoon',recognize_registered_evacuees:'Verify father and daughter against the register',
  place_cargo_in_hospital_cabinet:'Stow the chest in the hospital cabinet',inspect_cargo:'Check the seal',accept_cargo:'Accept the medicine chest',
  maintain_pump:'Service ',record_safe_report:'Log the safe arrival',resume_limited_navigation:'Reopen to limited traffic',
  guard_inlet:'Stand watch at the inlet',archive_rescue:'Archive the rescue log',navigate_boat:'Navigate the boat',walk_person:'Walk',
}:{
  observe_tide:'记录来潮',announce_closure:'敲响封航钟',close_gate:'关闭',open_gate:'开启',
  moor_boat:'系缆靠泊',verify_mooring:'复核缆绳',register_passenger:'登记',
  start_pump:'启动',stop_pump:'停止',confirm_pump_readiness:'确认双泵就绪',
  lower_water:'降低闸室水位',lower_gangway:'放下跳板',raise_gangway:'收起跳板',call_hospital:'呼叫医院',
  board_person:'登艇',seal_cargo:'密封药箱',take_cargo:'接过药箱',receive_hospital_reply:'收到医院回电',
  record_hospital_reply:'记录医院回电',load_cargo_onto_boat:'将药箱装艇',report_departure_ready:'报告离港准备就绪',
  confirm_balance:'确认水压平衡',unmoor_boat:'解除系缆',record_arrival:'收到外湾报码',
  prepare_hospital_receiving:'准备接船',activate_guidance_light:'点亮引航灯',verify_arrival_code:'核对抵达报码',
  disembark_person:'登上浮码头',recognize_registered_evacuees:'核对父女身份',
  place_cargo_in_hospital_cabinet:'将药箱放入药柜',inspect_cargo:'检查药箱封口',accept_cargo:'验收药箱',
  maintain_pump:'检修',record_safe_report:'记录平安回报',resume_limited_navigation:'恢复限制通航',
  guard_inlet:'留守来水口',archive_rescue:'归档救援记录',
}
export function describe(e:ReplayEvent,film:Replay) {
  const target=String(e.inputs.gate??e.inputs.pump??e.inputs.person??'')
  const subject=e.actor ? (names[e.actor]??e.actor)+' · ':''
  const to=film.cells[e.movements[0]?.to_cell]?.name
  let verb=verbs[e.action]??e.action
  if(e.action==='lower_water'&&e.inputs.level===1)verb=en?'Pump down to harbor level':'双泵降至内港水位'
  if(e.action==='lower_water'&&e.inputs.level===0)verb=en?'Drain to bay level':'泄水至外湾水位'
  if(e.action==='navigate_boat'&&e.movements[0]?.to_cell==='chamber')verb=en?'Enter through the Inner Harbor Gate':'驶过内港闸进入闸室'
  else if(e.action==='navigate_boat'&&e.movements[0]?.from_cell==='chamber')verb=en?'Exit through the Outer Bay Gate':'驶过外湾闸进入外湾'
  else if (to) verb=(e.movements[0]?.mode==='water'?(en?'Sail to ':'驶向'):(en?'Walk to ':'走向'))+place(to)
  else if (e.action.endsWith('strainer')) verb=en?
    (e.action==='clean_strainer'?'Clean ':'Inspect ')+(names[target]??'pump')+' strainer':
    (e.action==='clean_strainer'?'清理':'检查')+(names[target]??'')+'滤网'
  else if (['register_passenger','start_pump','stop_pump','maintain_pump','open_gate','close_gate'].includes(e.action)) verb+=names[target]??target
  return subject+verb+(e.status==='applied'?'':en?' ('+e.status+')':'（'+e.status+'）')
}
export function stamp(t:number) {
  const ms=Math.round(t*1000)
  return String(Math.floor(ms/60000)).padStart(2,'0')+':'+String(Math.floor(ms/1000)%60).padStart(2,'0')+'.'+String(ms%1000).padStart(3,'0')
}
export const numberOf=(v:number)=>String(v).padStart(2,'0')
export const chapterName=(i:number)=>en?'Chapter '+(i+1):'第'+('一二三四五六七八九十'[i]??(i+1))+'章'

// On a narrow page split a long paragraph at the full stop nearest its
// middle. Keep punctuation and every source character in the same order.
export function readingBlocks(paragraph:string):string[]{
  const english=en && !/[。！？]/.test(paragraph)
  if(paragraph.length<(english?380:155))return [paragraph]
  const mid=paragraph.length/2
  let split=0
  for(const mark of paragraph.matchAll(english?/[.!?][”’"']?\s+/g:/[。！？][”’」』]?/g)){
    const end=mark.index+mark[0].length
    if(end<48||paragraph.length-end<48)continue
    if(Math.abs(mid-end)<Math.abs(mid-split))split=end
  }
  return split?[paragraph.slice(0,split),paragraph.slice(split)]:[paragraph]
}
