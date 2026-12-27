import assert from 'node:assert/strict'
import {Matrix4, PerspectiveCamera, Ray, Triangle, Vector3} from 'three'
import {direct} from '../src/director.ts'
import {screenCaption} from '../src/captions.ts'
import {part} from '../src/assets.ts'
import {anchor,deck} from '../src/blocking.ts'

// 从交付的 GLB 直接向下投射，独立核对跳板木条、包铁、铰链和甲板。
// 只保留接近踏面的三角形，避开长椅座板和栏杆。
function measuredDeck(assets){
  const bins=new Map(), bin=x=>Math.floor(5*x)
  for(const name of ['Launch','Gangway']){
    const mesh=assets.partOfBoat(name),g=mesh.geometry
    const vertex=i=>new Vector3().fromBufferAttribute(g.attributes.position,g.index?g.index.getX(i):i).add(mesh.position)
    for(let i=0;i<(g.index?.count??g.attributes.position.count);i+=3){
      const a=vertex(i),b=vertex(i+1),c=vertex(i+2)
      if(Math.min(a.y,b.y,c.y)>1.295||Math.max(a.y,b.y,c.y)<1.2001)continue
      if(Math.min(a.x,b.x,c.x)>-1||Math.max(a.x,b.x,c.x)<-4.3)continue
      const tri=new Triangle(a,b,c)
      for(let x=bin(Math.min(a.x,b.x,c.x));x<=bin(Math.max(a.x,b.x,c.x));x++){
        for(let z=bin(Math.min(a.z,b.z,c.z));z<=bin(Math.max(a.z,b.z,c.z));z++){
          const key=x*2048+z
          if(!bins.has(key))bins.set(key,[])
          bins.get(key).push(tri)
        }
      }
    }
  }
  const ray=new Ray(new Vector3(),new Vector3(0,-1,0)),hit=new Vector3()
  return (x,z)=>{
    ray.origin.set(x,1.295,z)
    let y=1.2
    for(const {a,b,c} of bins.get(bin(x)*2048+bin(z))??[]){
      if(ray.intersectTriangle(a,b,c,false,hit))y=Math.max(y,hit.y)
    }
    return y
  }
}

export function checkBoarding({replay,assets,cast,pose,rig,joint}){
  const floor=measuredDeck(assets)
  const view=direct(replay),camera=new PerspectiveCamera(43,16/9,.035,2600)
  const passengers=['father','child'].map(id=>{
    const mesh=part(rig(id),'Role_'+id)
    const sole=[],seen=new Set(),p=mesh.geometry.attributes.position
    for(let i=0;i<p.count;i++)if(p.getY(i)<.001){
      const key=p.getX(i)+','+p.getZ(i)
      if(!seen.has(key))sole.push(i)
      seen.add(key)
    }
    assert.ok(sole.length)
    return {id,mesh,sole}
  })
  let gap=0,sink=0,separation=Infinity,samples=0
  const boat=new Matrix4(),v=new Vector3()
  const start=replay.events.find(e=>e.action==='board_person').start
  const stop=replay.events.find(e=>e.action==='disembark_person').start
  for(const [time,duration] of [[start,1.21],[stop,1.58]]){
    const previous={},orders=new Set(),cuts=[]
    for(let i=-1;i<=Math.ceil(duration*240);i++){
      const frame=pose(time+i/240)
      // 逐帧检查电影镜头。切换机位时要保留两人的头脚，避免父女先后重叠。
      if(i>=0){
        const shot=view(frame,cast.locate,false)
        if(cuts.at(-1)!==shot.name)cuts.push(shot.name)
        const caption=screenCaption(replay,frame.eventIndex,frame.time,shot.name)
        const actor=shot.name==='内港跳板'?'father':shot.name==='船尾长椅'?'child':
          shot.name==='医院浮码头'?(frame.time<time+.8?'child':'father'):'medic'
        assert.equal(caption?.event.actor,actor,shot.name+' 字幕与镜头人物不一致')
        assert.equal(screenCaption(replay,frame.eventIndex,frame.time).event.actor,'medic','事件游标被改写')
        assert.ok(caption.start<=frame.time+1e-8&&caption.span>0)
        if(actor!=='medic')assert.equal(caption.event.action,time===start?'board_person':'disembark_person')
        if(['内港跳板','船尾长椅','医院浮码头'].includes(shot.name)){
          camera.position.copy(shot.eye)
          camera.lookAt(shot.aim)
          camera.fov=shot.fov
          camera.updateProjectionMatrix()
          camera.updateMatrixWorld()
          const heads=passengers.map(({id})=>{
            for(const k of ['Head','FootL','FootR']){
              const p=joint(id,k).project(camera)
              assert.ok(Math.max(Math.abs(p.x),Math.abs(p.y))<.94&&Math.abs(p.z)<1,shot.name+' 人物出画 '+frame.time)
            }
            return joint(id,'Head').project(camera)
          })
          const [a,b]=heads
          assert.ok(Math.hypot((a.x-b.x)*1280,(a.y-b.y)*720)>135,shot.name+' 头部重叠 '+frame.time)
        }
      }
      boat.copy(assets.boat.matrixWorld).invert()
      separation=Math.min(separation,cast.locate('father').distanceTo(cast.locate('child')))
      for(const {id,mesh,sole} of passengers){
        const root=cast.locate(id).clone().applyMatrix4(boat)
        const pelvis=joint(id,'Pelvis').applyMatrix4(boat)
        if(previous[id])assert.ok(previous[id].distanceTo(pelvis)<.045,id+' 登离船时突然移位 '+frame.time)
        previous[id]=pelvis
        if(root.z>1.79&&root.z<4.32){
          assert.ok(Math.abs(root.x+1.85)<.12,id+' 越过跳板边缘')
          assert.ok(Math.abs(assets.partOfBoat('Gangway').rotation.x)<1e-7)
          orders.add(id)
        }
        let low=Infinity
        for(const j of sole){
          mesh.getVertexPosition(j,v).applyMatrix4(mesh.matrixWorld).applyMatrix4(boat)
          low=Math.min(low,v.y-floor(v.x,v.z))
          if(v.z>1.79&&v.z<4.15)assert.ok(Math.abs(v.x+1.85)<.49,id+' 鞋尖踏空')
        }
        sink=Math.max(sink,-low)
        if(id==='father'||root.y<1.201||root.z>1.4)gap=Math.max(gap,low)
        samples++
      }
    }
    assert.deepEqual(cuts,time===start?['内港码头','内港跳板','船尾长椅']:['医院浮码头','沿岸高栈道'])
    assert.deepEqual([...orders],time===start?['father','child']:['child','father'])
    for(const {id} of passengers){
      const end=time===start?assets.boat.localToWorld(new Vector3(...deck[id])):anchor('hospital_dock',id)
      assert.ok(cast.locate(id).distanceTo(end)<1e-6)
    }
  }
  assert.ok(separation>.82&&sink<.002&&gap<.01,JSON.stringify({separation,sink,gap}))

  // 落座时脚不随骨盆向后滑。孩子腿短，坐稳后双脚自然悬在甲板上方。
  for(const {id} of passengers){
    const at=dt=>{
      pose(start+dt)
      return ['Pelvis','FootL','FootR'].map(k=>assets.boat.worldToLocal(joint(id,k)))
    }
    const stand=at(id==='child'?1.03:.89),sit=at(1.21)
    assert.ok(stand[0].y-sit[0].y>.08)
    for(const j of [1,2]){
      if(id==='father'){
        assert.ok(Math.abs(stand[j].y-sit[j].y)<.005)
        assert.ok(Math.abs(stand[j].x-sit[j].x)<.005)
      }else assert.ok(sit[j].y>stand[j].y+.07)
    }
  }
  console.log(samples,'组登离船姿势，最近间距',separation.toFixed(3),'米，最大穿入',
    (1000*sink).toFixed(2),'毫米，行走时最大离地',(1000*gap).toFixed(2),'毫米。')
}
