import assert from 'node:assert/strict'
import {Ray,Raycaster,Triangle,Vector3} from 'three'
import {course} from '../src/paths/course.ts'
import {footpaths} from '../src/walk.ts'
import {cliffEdge,towerEdge} from '../src/paths/highwalk.ts'

// 从桥面和石坪的实际三角形分别取高。检查每道斜接线内外各 4 毫米，
// 靠木板的一边只允许看到板面和板缝下的托板，另一边只能是平石。
export function checkLandings(scene){
  const ray=new Ray(new Vector3(),new Vector3(0,-1,0)),hit=new Vector3()
  let count=0
  const forks=[
    [cliffEdge(),1,.76,1.68],
    [towerEdge(-1),-1,.29,1.39],
    [towerEdge(1),1,.99,1.8],
  ]
  for(const [[west,joint,east],side,left,right] of forks){
    const stone=[],wood=[]
    for(const {name,geometry} of scene.children){
      const deck=name==='South headland · trestles'
      if(!deck&&name!=='High path · old salt steps'&&name!=='Outer paths · stone flights and culverts')continue
      const {index,attributes:{position:p,normal}}=geometry
      for(let i=0;i<index.count;i+=3){
        const k=index.getX(i)
        if(normal.getY(k)<.8||Math.abs(p.getX(k)-joint[0])>4||Math.abs(p.getZ(k)-joint[2])>4)continue
        const v=j=>new Vector3().fromBufferAttribute(p,index.getX(i+j))
        const faces=deck?wood:stone
        faces.push(new Triangle(v(0),v(1),v(2)))
      }
    }
    const level=faces=>{
      let y=-Infinity
      for(const {a,b,c} of faces)if(ray.intersectTriangle(a,b,c,false,hit))y=Math.max(y,hit.y)
      return y
    }
    for(const [end,span,dir] of [[west,left,-1],[east,right,1]]){
      const [x,y,z]=joint, dx=end[0]-x,dz=end[2]-z,run=Math.hypot(dx,dz)
      for(let i=1;i<=36;i++){
        const t=span*i/(36*run),h=y+(end[1]-y)*t
        const offset=.004*side*dir/run
        const u=x+t*dx, v=z+t*dz
        const at='栈道斜接 ('+u.toFixed(3)+', '+v.toFixed(3)+')'
        ray.origin.set(u-dz*offset,h+.06,v+dx*offset)
        assert.ok(Math.abs(level(stone)-h)<.002,at+' 石坪未接齐')
        assert.ok(level(wood)<h-.04,at+' 木板越界')
        ray.origin.set(u+dz*offset,h+.06,v-dx*offset)
        assert.ok(Math.abs(level(wood)-h)<.026,at+' 木板或承托缺失')
        assert.ok(level(stone)<h-.04,at+' 石坪伸入栈道')
        count++
      }
    }
  }
  checkAlley(scene)
  console.log('高栈道和灯塔转角的木石接缝通过，共',count,'组双侧取样。')
}

function checkAlley(scene){
  const pavement=scene.children.find(o=>o.name==='Salt pans · lower streets')
  const bed=scene.children.filter(o=>o.name.startsWith('Saltport · ground cover '))
  assert.ok(pavement&&bed.length)
  const {c28,c29}=footpaths
  const last=course([...c28,c29[1]],1.81)[c28.length-2]
  const next=course([c28.at(-2),...c29],1.69)[1]
  const cast=new Raycaster(),{ray}=cast
  for(const side of [-1,1]){
    const a=new Vector3(...last.point(0,side*last.half))
    const b=new Vector3(...next.point(0,side*next.half))
    // 从路肩向内检查窄边立面。采样深度只到石板厚度一半，不能误中下层路基。
    ray.direction.subVectors(a,b)
    ray.direction.set(-ray.direction.z,0,ray.direction.x).normalize().multiplyScalar(side)
    cast.far=.04
    for(const t of [.1,.33,.62,.9,.995]){
      ray.origin.lerpVectors(a,b,t).addScaledVector(ray.direction,-.02)
      ray.origin.y-=.007
      const hit=cast.intersectObject(pavement,false)[0]
      assert.ok(hit&&Math.abs(hit.distance-.02)<.001,'避风屋后巷边缘缺口或错台 '+side+' '+t)
    }
    // 原联络街伸出后巷的浅灰矩形。两侧都应露出土坡。
    ray.direction.set(0,-1,0)
    cast.far=4
    for(const x of [-50.03,-49.74]){
      ray.origin.set(x,4,29.2+side*1.25)
      assert.equal(cast.intersectObjects(bed,false).length,0,'后巷旁露出重复铺装 '+x+' '+side)
    }
  }
  console.log('避风屋后巷边缘与路基已接齐，转角没有多铺的底片。')
}
