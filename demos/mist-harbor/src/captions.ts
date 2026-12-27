import type {Replay,ReplayEvent} from './replayTypes.ts'

// 和镜头共用相对时刻。登记记录可以同秒生效，观众看到的是先后两次过板。
export const passageTimes={board:.19,bench:.756,seated:1.21,shore:.80,landed:1.575}

const inserts:Record<string,string>={
  '北渠防洪闸':'close_gate','内港闸':'open_gate','内港闸 · 合拢':'close_gate',
  '内港闸 · 越线':'navigate_boat','外湾闸 · 越线':'navigate_boat',
  '随水下降':'lower_water','闸室水尺':'lower_water',
  '后甲板':'load_cargo_onto_boat','外湾闸':'open_gate','外湾闸 · 合拢':'close_gate',
  '引航灯':'activate_guidance_light','医院药柜':'accept_cargo','封航钟':'announce_closure',
}

const cue=(event:ReplayEvent,start=event.start,span=Math.max(event.inputs.gate ? .75 : .64,event.end-event.start))=>
  ({event,start,span})

// 只从当前切片已经发生的同刻记录中选字幕，时间轴和逐事件查看始终使用原游标。
export function screenCaption(replay:Replay,i:number,time:number,view?:string) {
  const cursor=replay.events[i]
  if(!cursor||view==='雾港 · 归航'||view==='旧盐港'||view==='船闸全景')return
  if(!view)return cue(cursor)
  let action=inserts[view],actor:string|undefined,offset=0,end=0
  const {board,bench,seated,shore,landed}=passageTimes
  if(view==='内港跳板'||view==='船尾长椅'){
    const first=view==='内港跳板'
    action='board_person'
    actor=first?'father':'child'
    offset=first?board:bench
    end=first?bench:seated
  }else if(view==='医院浮码头'&&cursor.actor==='medic'){
    const first=time<cursor.start+shore
    action='disembark_person'
    actor=first?'child':'father'
    offset=first?0:shore
    end=first?shore:landed
  }
  if(!action)return cue(cursor)
  for(let j=i;j>=0&&replay.events[j].start===cursor.start;j--){
    const e=replay.events[j]
    if(e.action!==action||e.status!=='applied'||actor&&e.actor!==actor)continue
    if(!actor)return cue(e)
    if(end>offset)return cue(e,e.start+offset,end-offset)
  }
}
