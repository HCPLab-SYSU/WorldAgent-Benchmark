import { MathUtils } from 'three'
import { shot, focus, type Shot } from './director.ts'
import type { Locate } from './ensemble.ts'
import type { Frame, ReplayEvent } from './replayTypes.ts'

/** Cut on a change of subject or a threshold. Use the recorded leg clock
 * for camera travel so the same doorway always frames the same crossing. */
export function clinicShot(frame:Frame,locate:Locate,receipt:ReplayEvent):Shot|undefined {
  const until=receipt.start-frame.time
  if(until<.66 && until>-.94) {
    // Over both shoulders. Leave the cabinet recess clear as the seal changes.
    const f=MathUtils.smoothstep(-until,-.66,.94)
    return focus('hospital_cabinet',locate,[.18-.16*f,1.99-.26*f,-3.22+.45*f],.28,'医院药柜',39-4*f)
  }
  const m=frame.movements[0]
  if(!m)return
  const edge=m.path[m.segmentIndex], id=m.target_id
  const p=m.segmentProgress, f=MathUtils.smoothstep(p,0,1)
  const carrying=frame.items.medicine_box?.holder.id===id
  if(edge==='c17' && m.cells[m.segmentIndex]==='hospital_dock') {
    // Establish the boat and waiting medic. The daughter's crossing brings
    // the frame in to her father's side. Keep the ramp moving left to right.
    if(id==='father')return shot('浮码头栈桥',[68.42,8.67-.74*f,15.52+.57*f],[69-2.19*f,3.52+.49*f,25.32],49)
    if(id==='child')return shot('父女会合',[68.73-2.04*f,7.13-1.32*f,18.38+2.33*f],[71.3-8.14*p,2.28+2.29*f,25.63],45)
    if(carrying)return shot('药箱上岸',[70.56-3.59*f,5.04+1.16*f,20.83-.83*f],[72.69-8.92*p,2.31+2.24*f,25.2],42)
  }
  if(edge==='c16' && m.cells[m.segmentIndex]==='hospital_court'){
    if(carrying) {
      // Face the courier from the open doorway. The marked box grows from
      // a small point between the waiting family and medic to fill the frame.
      return shot('药房门厅',[63.52,5.08-.09*f,35.96+.69*f],[63.51,4.89-.1*f,33.14],37)
    }
    if(id==='medic') {
      // Cut before the lintel crosses the lens. The next leg continues
      // this same pan without exposing the exterior wall's cutaway.
      if(p<.69)return shot('医院前庭',[59.86-.46*f,5.68,27.88+2.34*f],[63.35,4.57,26.04+7.34*p],49)
      return shot('药房门厅',[61.28,5.43,36.27],[63.47,4.69,33.05+1.3*(p-.69)/.31],48)
    }
  }
  if(edge==='c18' && m.cells[m.segmentIndex]==='pharmacy_entry'){
    if(carrying)return shot('医院药房',[61.16,5.31+.28*f,36.06+.23*f],[63.36,4.77,34.71+4.64*p],48)
    if(id==='medic')return shot('药房门厅',[61.28,5.43,36.27],[63.47,4.69,34.35+5.14*p],48)
  }
}
