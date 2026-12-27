import assert from 'node:assert/strict'
import {BufferGeometry, Float32BufferAttribute, Mesh, OrthographicCamera, Scene} from 'three'
import {trimDistricts} from '../src/visibility.ts'

// 左右交错的地块包围盒会跨过画面，但子块均在外面。最后留一片不满整块的三角形。
const scene=new Scene()
function district(name,motionRadius){
  const g=new BufferGeometry(),positions=[],indices=[]
  for(let i=0;i<2401;i++){
    const x=i===2400?1.6:Math.floor(i/48)%2 ? 8 : -8
    positions.push(x,0,0, x+.1,0,0, x,.1,0)
    indices.push(i*3,i*3+1,i*3+2)
  }
  g.setAttribute('position',new Float32BufferAttribute(positions,3))
  g.setIndex(indices)
  const mesh=new Mesh(g)
  mesh.name=name
  mesh.userData.motionRadius=motionRadius
  scene.add(mesh)
  return mesh
}
const still=district('Doorsteps · -128')
const waving=district('Saltport · street life 3',.85)
const legacy=district('Saltport · street life -1')
const fixed=district('Saltport · street life 4',0)
trimDistricts(scene)

const view=new OrthographicCamera(-1,1,1,-1,.1,20),shadow=view.clone()
function draw(mesh,camera,x){
  camera.position.set(x,0,5)
  camera.updateMatrixWorld()
  const g=mesh.geometry,index=g.index,version=index.version
  if(camera===shadow)mesh.onBeforeShadow(null,scene,view,shadow)
  else mesh.onBeforeRender(null,scene,view)
  const {start,count}=g.drawRange
  if(camera===shadow)mesh.onAfterShadow()
  else mesh.onAfterRender()
  assert.equal(g.index,index)
  assert.equal(index.version,version)
  assert.deepEqual(g.drawRange,{start:0,count:Infinity})
  return [start/3,count/3]
}

assert.deepEqual(draw(still,view,0),[0,0])
assert.deepEqual(draw(fixed,view,0),[0,0])
assert.deepEqual(draw(legacy,view,0),[2400,1])
// 建树后手臂才移入镜头。阴影和主视图交错调用，镜头跳回时要恢复原范围。
for(let i=2400*9;i<waving.geometry.attributes.position.array.length;i+=3)
  waving.geometry.attributes.position.array[i]-=.72
assert.deepEqual(draw(waving,view,0),[2400,1])
assert.deepEqual(draw(waving,shadow,-8),[0,2352])
assert.deepEqual(draw(waving,view,8),[48,2352])
assert.deepEqual(draw(waving,view,0),[2400,1])
still.position.x=-1.6
still.updateMatrixWorld()
assert.deepEqual(draw(still,view,0),[2400,1])
console.log('街区裁剪通过，空视野、手势余量、阴影、镜头跳转和索引还原均正确。')
