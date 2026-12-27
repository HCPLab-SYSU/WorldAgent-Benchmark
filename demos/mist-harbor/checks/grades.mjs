import assert from 'node:assert/strict'
import { site } from '../src/site.ts'
import { terrainHeight } from '../src/terrain.ts'
import { Batch } from '../src/paint.ts'
import { flights } from '../src/paths/island.ts'
import { roadLift } from '../src/paths/junctions.ts'
import { Vector3 } from 'three'

// 按实际地表三角形插值，每半米沿路测一次，横穿车行面共取九点。
const samples=[]
for(const {id,points,width} of site.roads){
  if(id>'R069' && !['R082','R085','R086'].includes(id))continue
  for(let i=1;i<points.length;i++){
    const [x,z]=points[i-1], [a,b]=points[i]
    const length=Math.hypot(a-x,b-z), n=Math.ceil(length/.5)
    const u=(a-x)/length, v=(b-z)/length
    for(let j=0;j<n;j++){
      const run=(j+.5)*length/n
      const cx=x+u*run,cz=z+v*run
      const at=(r,d=0)=>terrainHeight(cx-v*r+u*d,cz+u*r+v*d)
      const grade=Math.abs(at(0,.25)-at(0,-.25))/.5
      const roll=Math.abs(at(width/2)-at(-width/2))/width
      let cross=0
      for(let k=-4;k<4;k++)cross=Math.max(cross,Math.abs(at((k+1)*width/8)-at(k*width/8))*8/width)
      samples.push({id,cx,cz,grade,roll,cross})
    }
  }
}
for(const [lo,hi,g,r,c] of [
  ['R036','R037',.31,.17,.8], // 两段桥头在上层桥台下方另有石坪
  ['R038','R068',.65,.25,.55],
  ['R069','R069',.65,.25,.55],
  ['R082','R082',.55,.22,.4],
  ['R085','R086',.3,.1,.1],
]){
  const rows=samples.filter(p=>p.id>=lo&&p.id<=hi)
  assert.ok(rows.length)
  const peaks=[]
  for(const [name,limit] of [['grade',g],['roll',r],['cross',c]]){
    const p=rows.reduce((a,b)=>a[name]>b[name]?a:b)
    const label=p.id+' ('+p.cx.toFixed(2)+', '+p.cz.toFixed(2)+') '+name
    assert.ok(p[name]<=limit,label+' '+p[name]+' > '+limit)
    peaks.push(name+'='+p[name].toFixed(3))
  }
  console.log(lo,hi,rows.length,...peaks)
}

// 人能踏着土路通过时，单靠碰撞测试发现不了路床遮住石阶。
// 在实际上传的三角面上取样，包含折角的外沿和两端的接坡石。
// 石面净空与扶手接地分开测。立柱底座应当埋入踏面。
const stone=new Batch(),rails=new Batch()
for(const r of site.roads)flights(stone,r,rails)
const {index,attributes:{position}}=stone.mesh('山路踏石').geometry
const a=new Vector3(),b=new Vector3(),c=new Vector3(),p=new Vector3(),normal=new Vector3()
let faces=0,checked=0,min=Infinity
for(let i=0;i<index.count;i+=3){
  a.fromBufferAttribute(position,index.getX(i))
  b.fromBufferAttribute(position,index.getX(i+1)).sub(a)
  c.fromBufferAttribute(position,index.getX(i+2)).sub(a)
  normal.crossVectors(b,c)
  if(Math.abs(normal.y)<1e-6)continue
  faces++
  for(let j=0;j<=8;j++)for(let k=0;k+j<=8;k++){
    p.copy(a).addScaledVector(b,j/8).addScaledVector(c,k/8)
    const gap=p.y-terrainHeight(p.x,p.z)-roadLift
    if(gap<.001)assert.fail(`踏面埋入路床 (${p.x.toFixed(3)}, ${p.z.toFixed(3)})，净空 ${gap.toFixed(4)} 米`)
    min=Math.min(min,gap)
    checked++
  }
}
assert.ok(faces>0)
console.log('山路踏面',faces,'个三角形，',checked,'次路床净空采样，最小值',min.toFixed(4),'米')
