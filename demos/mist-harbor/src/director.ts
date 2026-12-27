import { cast } from './cast.ts'
import { MathUtils, Vector3 } from 'three'
import { cells, mounts, type XYZ } from './atlas.ts'
import type { Frame, Replay, ReplayEvent } from './replayTypes.ts'
import type { Locate } from './ensemble.ts'
import { clinicShot } from './clinicShots.ts'
import { passageTimes } from './captions.ts'

export type Shot={ name:string; eye:Vector3; aim:Vector3; fov:number }
export const shot=(name:string,eye:XYZ,aim:XYZ,fov=40):Shot=>({name,eye:new Vector3(...eye),aim:new Vector3(...aim),fov})
const ease=(p:number)=>MathUtils.smoothstep(p,0,1)
function dolly(start:Shot,end:Shot,p:number) {
  const f=ease(p)
  return {name:start.name,eye:start.eye.lerp(end.eye,f),aim:start.aim.lerp(end.aim,f),fov:MathUtils.lerp(start.fov,end.fov,f)}
}
export function harbor() {return shot('旧盐港',[-106,5,-22],[-210,5,64],36)}
export const landmarks:Record<string,()=>Shot>={
  harbor,
  market:()=>shot('渔市码头',[-252,5,22],[-205,5.7,53],40),
  berth:()=>shot('晾网泊位',[-185,4,33],[-166,4,49],48),
  wharf:()=>shot('鱼市岸街',[-183,24,61],[-248,7,93],49),
  shops:()=>shot('渔行街',[-168,9,83],[-177,9,94],48),
  arcade:()=>shot('鱼市大棚',[-229,7.3,80.15],[-229,6.19,89.11],45),
  nets:()=>shot('晒网场',[-185,8.19,88],[-177,5.59,82.1],44),
  town:()=>shot('钟楼广场',[-253,25,100],[-238,15.4,132],45),
  upper:()=>shot('坡地民居',[-215,27,91],[-177,11,112],44),
  yard:()=>shot('北岸船坞',[-306,6,-48],[-331,9,-75],42),
  brine:()=>shot('北岸盐场',[-142,46,-111],[-209,5.6,-158],43),
  works:()=>shot('旧水利设施',[-109.52,28.68,-126.08],[-74.12,11.28,-95.11],48.5),
  village:()=>shot('西坡村',[-637,108,77],[-669,42,151],48),
  regional:()=>shot('双闸工区',[90,38,-4],[-9,4,5],51),
  chamber:()=>shot('船闸全景',[17,40,22],[17,1,0],47),
  island:()=>shot('全岛',[-389,904,258],[-399,1,1],54),
  top:()=>shot('正上方俯瞰',[-399,961,1.01],[-399,1,1],54),
  ridge:()=>shot('东岬礁脊',[131,9,-24],[37,7,-20],50),
  clinic:()=>shot('东岬医院',[110,10.3,8],[61,6.5,27],41),
  ward:()=>shot('医院病房',[58,5.43,33.3],[55.8,4.85,41.44],58),
  grove:()=>shot('东岬松林',[49,15,12],[66,14,39],35),
}
export const subjects:Record<string,[string,XYZ,number]>={
  evac_boat:['避难艇',[-12.6,6.3,-4.8],1.91],
  medic:[cast.medic+' · 医护',[3.4,2.77,-4.7],1.0],
  engineer:[cast.engineer+' · 技师',[3.32,3.05,4.57],1.04],
  medicine_box:['药箱',[-2.2,1.94,-3.56],.04],
  east_gate:['外湾闸',[17.3,8,-8],3.1],
  west_gate:['内港闸',[17.3,8,-5],3.1],
  flood_gate:['北渠防洪闸',[4.6,7.3,18],3.1],
  gauge:['闸室水尺',[1.9,1.43,5.7],.41],
  wheel:['共控台',[1.63,.8,1.87],.01],
  radio:['港务电台',[-2.67,1.18,-2.5],.04],
  hospital_cabinet:['医院药柜',[.08,1.95,-2.97],.23],
}
export const actors:Record<string,string>={
  father:cast.father+' · 乘客',child:cast.child+' · 乘客',boatswain:cast.boatswain+' · 水手',skipper:cast.skipper+' · 船长',
  dispatcher:cast.dispatcher+' · 调度',inlet_guard:cast.inlet_guard+' · 值守',
}
export function focus(id:string,locate:Locate,offset?:XYZ,lift?:number,name?:string,fov=39):Shot {
  if (Object.hasOwn(landmarks,id)) return landmarks[id]()
  const point=locate(id)
  if (!point) return harbor()
  const def=subjects[id]
  const eye=point.clone().add(new Vector3(...(offset??def?.[1]??[3,2.68,4.6] as XYZ)))
  const aim=point.clone()
  aim.y+=lift??def?.[2]??1
  return {name:name??def?.[0]??actors[id]??'定点观察',eye,aim,fov}
}

function inspect(e:ReplayEvent,locate:Locate) {
  if (e.inputs.gate) return focus(String(e.inputs.gate),locate)
  if (e.action==='lower_water') return focus('gauge',locate)
  if (e.inputs.pump) return focus(String(e.inputs.pump),locate,[3.8,2.94,4.56],1.45,e.inputs.pump==='west_pump'?'西泵房':'东泵房')
  if (e.inputs.basin || e.inputs.pumps) return focus('wheel',locate)
  if (e.actor==='dispatcher') return focus('radio',locate)
  if (e.actor==='hospital_dock_signal') return focus('hospital_dock_signal',locate,[8.5,2.6,-7],-.43,'引航灯')
  if (e.inputs.cargo || e.action.includes('cargo')) return focus('medicine_box',locate)
  if (e.inputs.boat || e.actor==='boatswain'||e.actor==='skipper') return focus('evac_boat',locate)
  if (e.actor==='father'||e.actor==='child') return focus(e.actor,locate,[-2.83,2.4,-3.87],.82,'避难乘客')
  return focus(e.actor??'wharf',locate)
}

// A paired transit has two separate log entries with a stationary interval
// between them. Older single-leg replays keep their original sailing shots.
function lockSequence(replay:Replay) {
  const events=replay.events.filter(e=>e.status==='applied')
  const leg=(from:string,to:string)=>events.find(e=>e.movements.some(m=>
    m.target_id==='evac_boat' && m.from_cell===from && m.to_cell===to))
  const entering=leg('wharf','chamber'),leaving=leg('chamber','outer_bay')
  if(!entering||!leaving)return
  const gate=(id:string,action:string,before:number)=>events.findLast(e=>
    e.inputs.gate===id && e.action===action && e.start<=before)
  const lockIn=gate('west_gate','open_gate',entering.start)
  const lockOut=gate('east_gate','open_gate',leaving.start)
  const shut=gate('west_gate','close_gate',leaving.start)
  const load=events.find(e=>e.action==='load_cargo_onto_boat')
  const [wx]=mounts.west_gate,[ex]=mounts.east_gate,[cx]=cells.chamber
  function gauge(){
    const [x,,z]=mounts.gauge
    return shot('闸室水尺',[x+1.52,2.86,z+5.49],[x,1.47,z],38)
  }
  const lowering=events.filter(e=>e.action==='lower_water'&&e.end>e.start)
  const last=events.find(e=>e.action==='close_gate'&&e.inputs.gate==='east_gate'&&e.start>=leaving.end)
  const entryView=(name:string,x:number)=>shot(name,[wx+12,16.6,13.65],[x,2.5,0],48)
  const exitView=(name:string,x:number)=>shot(name,[ex-14,16.85,13.65],[x,2.6,0],49)
  return (frame:Frame,locate:Locate):Shot|undefined=>{
    const {time}=frame
    const descent=lowering.find(e=>e.start<=time&&time<e.end)
    if(descent) {
      const f=(time-descent.start)/(descent.end-descent.start)
      if(descent.start<entering.start) {
        if(f<.28)return focus('wheel',locate,[2.11,1.54,3.1],.34,'双泵共控室',43)
        return gauge()
      }
      // Keep the horizon and the masonry fixed for the full lowering
      // stroke. Following the hull vertically would hide the change of head.
      if(f<.13)return focus('wheel',locate,[1.82,1.16,2.24],.1,'双泵共控室',41)
      if(f<.87)return shot('随水下降',[cx+8.7,4.42,6.94],[cx,2.29,0],49)
      return gauge()
    }
    if(load&&time>=load.start&&time<load.start+.19) {
      return dolly(shot('后甲板',[-44.86,4.12,3.24],[-46.87,2.92,8.6],45),
        shot('后甲板',[-44.9,4,3.64],[-47,2.97,8.61],44),(time-load.start)/.19)
    }
    if(lockIn&&time>=lockIn.start&&time<entering.start)
      return shot('内港闸',[wx+16.4,6.53,-3.24],[wx,3.6,.16],45)
    if(time>=entering.start&&time<entering.end) {
      const boat=locate('evac_boat')
      if(boat){
        if(boat.x<wx-11)return focus('evac_boat',locate,[-12.6,6.1,-5.8],1.92,'内侧泊道',42)
        return entryView('内港闸 · 越线',wx+(boat.x-wx)*.5)
      }
    }
    if(shut&&time>=Math.max(entering.end,shut.start)&&time<shut.start+.82)
      return time<shut.start+.51 ? entryView('内港闸 · 合拢',(wx+cx)/2) : landmarks.chamber()
    if(lockOut&&time>=lockOut.start&&time<leaving.start)
      return shot('外湾闸',[ex+17.8,6.35,-3.31],[ex,3.38,0],44)
    if(time>=leaving.start&&time<leaving.end) {
      const boat=locate('evac_boat')
      if(boat){
        if(boat.x<ex-10)return focus('evac_boat',locate,[-12.4,7.18,-4.4],1.89,'闸室水道',47)
        return exitView('外湾闸 · 越线',ex+Math.min(5,(boat.x-ex)*.5))
      }
    }
    if(last&&time>=last.start&&time<last.start+.83)
      return exitView('外湾闸 · 合拢',ex+5)
  }
}

/** A cut assigns a viewpoint to an existing interval. It cannot reschedule
 * the launch, insert a story action or determine a gate's state. */
export function direct(replay:Replay) {
  const lock=lockSequence(replay)
  const chapters=replay.chapters.map(c=>{
    const events=replay.events.slice(c.firstEvent,c.lastEvent+1).filter(e=>e.status==='applied')
    const first=(s:string)=>events.find(e=>e.action===s)
    const passages=events.filter(e=>e.movements.some(m=>m.target_id==='evac_boat'))
    return {
      passages,
      closing:events.find(e=>e.action==='close_gate'&&e.inputs.gate==='east_gate'),
      gangway:first('lower_gangway'),loaded:first('load_cargo_onto_boat'),
      boarded:first('board_person'),landed:first('disembark_person'),
      valve:events.find(e=>e.action==='lower_water'&&e.end>e.start),
      receipt:first('place_cargo_in_hospital_cabinet'),departure:first('unmoor_boat'),
    }
  })
  return (frame:Frame,locate:Locate,individual:boolean,eventMode=false):Shot=>{
    const {chapterIndex:chapter,time,eventIndex}=frame
    const e=replay.events[eventIndex]
    if(eventMode) {
      if(!e)return harbor()
      if(e.inputs.gate||e.action==='lower_water'||e.action==='navigate_boat')return inspect(e,locate)
      if(e.actor && locate(e.actor) && e.actor!=='hospital_dock_signal')
        return focus(e.actor,locate)
      return inspect(e,locate)
    }
    if (individual&&e) return inspect(e,locate)
    const lockShot=lock?.(frame,locate)
    if(lockShot)return lockShot
    const c=replay.chapters[chapter]
    const {passages,closing,gangway,valve,receipt,departure,loaded,boarded,landed}=chapters[chapter]
    const sailing=passages.find(s=>s.start<=time&&time<s.end)
    const m=frame.movements[0]
    const elapsed=time-c.start
    const length=c.end-c.start
    const tail=Math.min(length*.12,1.96)
    if (chapter===replay.chapters.length-1 && (replay.duration-time)<=tail && tail>0) {
      return dolly(shot('雾港 · 归航',[115,21,3],[27,4,9],39),
        shot('雾港 · 归航',[254,145,-28],[-153,9,29],40),1-(replay.duration-time)/tail)
    }
    if (chapter===0) {
      const opening=Math.min(1.06,length*.46)
      if (eventIndex<0||elapsed<opening) return dolly(harbor(),shot('旧盐港',[-112,5.55,-21],[-216,5.4,62],36),elapsed/opening)
      if (elapsed<opening+.56) return dolly(
        shot('封航钟',[-61.3,6.06,13.42],[-59.8,6.26,16.68],34),
        shot('封航钟',[-61,6.11,13.97],[-59.8,6.26,16.68],32),(elapsed-opening)/.56)
    }
    if (!lock && valve && departure && time>=valve.start && time<departure.start) {
      // The near rail, seated passengers and medic beyond the gangway
      // share one frame only once the trace has transferred the case.
      const insert=loaded?Math.min(.39,(departure.start-loaded.start)*.4):0
      if(loaded && time>=loaded.start && time<loaded.start+insert &&
        frame.items.medicine_box?.holder.id==='evac_boat') {
        return dolly(shot('后甲板',[-44.86,3.12,3.24],[-46.87,1.92,8.6],45),
          shot('后甲板',[-44.9,3,3.64],[-47,1.97,8.61],44),(time-loaded.start)/insert)
      }
      const start=Math.max(valve.start,(loaded?.start??valve.start)+insert)
      return dolly(shot('双泵共控室',[-46.89,6.03,-10.28],[-49,4.58,-13.38],43),
        shot('双泵共控室',[-47.07,5.47,-11.496],[-49,4.28,-13.25],42),
        (time-start)/Math.max(.01,departure.start-start))
    }
    if (sailing) {
      const f=(time-sailing.start)/(sailing.end-sailing.start)
      if (sailing.movements.some(m=>m.path.includes('c08'))) {
        if (f<.16) return dolly(shot('外湾闸',[53.4,5.56,-5.13],[34,3.55,.3],43),
          shot('外湾闸',[51.8,5.41,-4.92],[34,3.55,.3],43),f/.16)
        // Slip from the port quarter to the centreline in one movement.
        // Leave the floating camera behind as the stern crosses the sill.
        if (f<.79) {
          const p=ease((f-.34)/.39)
          return focus('evac_boat',locate,[-13.27-8.2*p,3.77+.61*p,-5.87+7.99*p],
            1.91+.94*p,f<.51?'内侧泊道':'闸室水道',40-p)
        }
        return shot('外湾闸 · 越线',[9,4.1,4.35],[34.9,2.61,.29],38)
      }
      if (f<.26) return dolly(shot('引航灯',[49.6,21.84,-.75],[63,15.22,16],44),
        shot('引航灯',[51.1,21.25,.49],[62.8,15.5,16],42),f/.26)
      if (f<.69) return focus('evac_boat',locate,[15.1,5.67,-12.3],2.3,'外湾航道',39)
      return dolly(shot('医院浮码头',[99.7,9.65,34.83],[77.2,3.3,20.4],44),
        shot('医院浮码头',[97.2,9.13,34.45],[76,2.53,24.14],41),(f-.69)/.31)
    }
    if (closing && time>=closing.start && time<closing.start+.83 &&
        passages.some(s=>s.end<=closing.start && s.movements.some(m=>m.path.includes('c08')))) {
      return shot('外湾闸 · 合拢',[9,4.1,4.35],[34.9,2.61,.29],38)
    }
    if (gangway && !passages.length && !receipt) {
      if (time<gangway.start) return dolly(
        shot('内港码头',[-26.2,9.42,.2],[-45.6,3.57,12.8],43),
        shot('内港码头',[-29.2,8.49,1.5],[-45.6,3.68,12.9],40),elapsed/Math.max(.01,gangway.start-c.start))
      if (m?.target_id==='medic') {
        // 提箱后跟着父女由右向左穿过跳板，再从船尾看两人转身落座。
        const age=boarded?time-boarded.start:0
        const {board,bench,seated}=passageTimes
        if(age>=board&&m.to_cell==='wharf'&&frame.items.child?.holder.id==='evac_boat'){
          if(age<bench)return dolly(
            shot('内港跳板',[-51.1,5.12,11.29],[-45.86,3.06,12.39],38),
            shot('内港跳板',[-50.52,4.36,10.63],[-46.62,2.99,9.08],40),(age-board)/(bench-board))
          return dolly(
            shot('船尾长椅',[-45.65,4.34,11.88],[-47.24,2.91,8.93],46),
            shot('船尾长椅',[-46.15,4.05,10.4],[-47.76,3,7.89],44),(age-bench)/(seated-bench))
        }
        return focus('medic',locate,[-5.2,3.18,-2.91],1.13,'内港码头',36)
      }
      const sweep=m?.target_id==='child' ? .54+.46*m.progress : (m?.progress??0)*.54
      return dolly(shot('候船棚',[-51.94,5.71,10.63],[-45.91,3.25,15.14],45),
        shot('候船棚',[-51,4,11],[-46,3,14.3],45),sweep)
    }
    if (receipt) {
      const clinic=clinicShot(frame,locate,receipt)
      if(clinic)return clinic
    }
    if (m) {
      const id=m.target_id, f=m.progress, edge=m.path[m.segmentIndex]
      if (id==='engineer') return focus(id,locate,[3.25,2.79,4.58],1.04,
        m.to_cell==='west_pump_room'?'西泵房':'双泵房',40)
      if (m.path.includes('c12')) {
        // 父女下船后接回医护的栈道镜头。浮码头与内港的行走方向相反。
        const age=landed?time-landed.start:-1
        if(age>=0&&age<passageTimes.landed&&gangway&&time>=gangway.start&&frame.items.child?.holder.id==='hospital_dock')
          return dolly(
            shot('医院浮码头',[75.1,4.78,19.5],[77.32,2.02,23.85],43),
            shot('医院浮码头',[69.9,4.45,20.3],[73.78,2.02,25.2],41),age/passageTimes.landed)
        if(f<.315) return focus(id,locate,[5.5,4.31,-7.77],.95,'沿岸高栈道',37)
        if(f<.615) return focus(id,locate,[-3.4,2.44,-6.31],1.16,'崖侧栈道',38)
        if(f<.84) {
          const p=ease((f-.615)/.225)
          const reveal=focus(id,locate,[-7.3,3.56+p*2,-6.42],1.23,'灯塔坡',43)
          reveal.aim.x+=1.31
          return reveal
        }
        return dolly(shot('医院引桥',[47.5,12.2,13.32],[53.1,6.7,22.46],46),
          shot('医院引桥',[49,11.35,14],[58,5.3,23.7],42),(f-.84)/.16)
      }
      if (edge==='c17') return shot('浮码头栈桥',[66.45,6.41,18.62],[68.5,3.58,25.8],52)
      if (edge==='c16') {
        const image=focus(id,locate,undefined,1.1,'药房门厅',37)
        image.eye.set(63,5.69,37.73)
        return image
      }
      if (edge==='c18') return focus(id,locate,[1.9,2.73,-3.8],1.2,'医院药房',40)
      if (edge==='c11') return focus(id,locate,[4.8,3.72,-4],1.05,'栈道入口',42)
      if (edge==='c10') return focus(id,locate,[-4.1,3,-3.6],1,'候船棚',43)
      return focus(id,locate,[5,4,6],1,replay.cells[m.to_cell]?.name)
    }
    return e ? inspect(e,locate) : harbor()
  }
}
