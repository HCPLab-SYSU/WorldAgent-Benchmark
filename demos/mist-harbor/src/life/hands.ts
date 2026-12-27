import { Vector3 } from 'three'
import type { XYZ } from '../atlas.ts'
import { Batch, shade } from '../paint.ts'

// 掌心朝内，手指围住梭柄和提绳。抬手竞价时摊开手指，指节仍随整段前臂运动。
export function palm(b:Batch, wrist:XYZ, grip:XYZ, side:number, skin:number, open:boolean) {
  const start=new Vector3(...wrist), axis=new Vector3(...grip).sub(start)
  const length=axis.length()
  axis.normalize()
  const up=new Vector3(1,0,0).cross(axis).normalize()
  const across=axis.clone().cross(up)
  function point(t:number,x:number,y:number):XYZ {
    return start.clone().addScaledVector(axis,t*length)
      .addScaledVector(across,x*side).addScaledVector(up,y).toArray()
  }
  // 袖口藏住掌根，下半段稍扁，四枚指节在掌背下方折回。
  b.tube(wrist,point(.63,0,0),.04,skin,.035,7)
  function finger(base:XYZ, middle:XYZ, end:XYZ, size:number) {
    const ring=([x,y,z]:XYZ,r:number)=>[[0,1],[1,.32],[.77,-.84],[-.77,-.84],[-1,.32]]
      .map(([u,v])=>new Vector3(x,y,z).addScaledVector(across,u*r).addScaledVector(up,v*r).toArray())
    const a=ring(base,size), c=ring(middle,size*.91), d=ring(end,size*.68)
    const half=shade(skin,.89), light=shade(skin,1.07)
    for(let i=0;i<a.length;i++){
      const j=(i+1)%a.length
      b.face([a[i],a[j],c[j],c[i]],[skin,skin,light,skin])
      b.face([c[i],c[j],d[j],d[i]],[skin,light,half,skin])
    }
    b.face(d,half)
  }
  for(let i=0;i<4;i++){
    const x=(i-1.5)*.017, tip=[.98,1,.95,.84][i]
    finger(point(.485,x,.002),point(open?.91:.81,x*1.025,-.008),
      point(tip*(open?1.27:1),x*(open?1.27:.93),open?-.006:.014),.01)
  }
  finger(point(.24,-.022,-.006),point(.505,-.042,-.01),
    point(open?.77:.73,open?-.055:-.029,.003),.016)
}
