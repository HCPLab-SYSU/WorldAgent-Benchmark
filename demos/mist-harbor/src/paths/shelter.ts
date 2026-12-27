import type { XYZ } from '../atlas.ts'
import type { Batch } from '../paint.ts'
import { footpaths as routes } from '../walk.ts'
import { along, course, paved, pavingStrips, type Strip } from './course.ts'

// 屋内木地板的东西两边平行于 z 轴。将石坡和台阶靠屋的一端切齐，
// 另一端保留原来的斜接线，让踏面、侧板和路基一起收口。
function squareEnd(strip:Strip,end:0|1):Strip {
  const [x,y,z]=strip.point(end)
  return {...strip,point(t,side=0,h=0) {
    const sill:XYZ=[x,y+h,z+side]
    return end ? along(strip.point(0,side,h),sill,t) : along(sill,strip.point(1,side,h),t)
  }}
}

export function shelterApproaches(b:Batch) {
  const width=1.598, stone=0x746857
  const west=course(routes.c34.slice(0,-1),width)
  west[west.length-1]=squareEnd(west.at(-1)!,1)
  pavingStrips(b,west,stone)

  const front=routes.c35.slice(0,-1)
  front[0]=along(front[0],front[1],.728)
  paved(b,front,width,stone)

  // 歇脚处沿下一段方向斜切，接齐转角内外侧。
  const east=course([...routes.c36.slice(1),routes.c37[1]],width).slice(0,-1)
  east[0]=squareEnd(east[0],0)
  pavingStrips(b,east,stone)
}
