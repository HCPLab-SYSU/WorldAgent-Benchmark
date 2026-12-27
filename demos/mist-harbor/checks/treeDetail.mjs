// 在项目根目录执行 node checks/treeDetail.mjs。
import assert from 'node:assert/strict'
import {Frustum,Matrix4,PerspectiveCamera,Scene,Vector3} from 'three'
import {terrainHeight} from '../src/terrain.ts'
import {Sectors} from '../src/terrain/stone.ts'
import {woodland} from '../src/terrain/windbreaks.ts'

const scene=new Scene(),canopy=woodland(new Sectors(),terrainHeight)
const update=canopy.add(scene),camera=new PerspectiveCamera(51,16/9,.1,5000)
const focal=camera.projectionMatrix.elements[5]
const key=(m,i=0)=>Math.fround(m[i+12])+','+Math.fround(m[i+14])
const trees=new Map(),vp=new Matrix4(),frustum=new Frustum()
for(const [seed,{trees:stand}] of canopy.groups){
  for(const tree of stand)trees.set(key(tree.matrix.elements),{seed,tree})
}
let instances=0,visible=0
// 绕山坡转向、穿过林带再拉远。检查实际上传的种植矩阵、颜色、树种和唯一性。
for(let i=0;i<=48;i++){
  const a=i*Math.PI/24,d=15+900*(i/48)**3
  camera.position.set(-180+d*Math.sin(a),12+d*.7,120+d*Math.cos(a))
  camera.lookAt(-180,18,120)
  update(camera)
  frustum.setFromProjectionMatrix(vp.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse))
  const drawn=new Set()
  for(const m of scene.children){
    assert.equal(m.visible,m.count>0)
    const seed=Number(m.name.split(' / ')[1])
    const matrix=m.instanceMatrix.array,color=m.instanceColor.array
    for(let j=0;j<m.count;j++){
      const id=key(matrix,j*16),record=trees.get(id)
      assert.equal(record.seed,seed)
      assert(!drawn.has(id),'重复绘制 '+id)
      drawn.add(id)
      const {matrix:plant,tint}=record.tree
      for(let k=0;k<16;k++)assert.equal(matrix[j*16+k],Math.fround(plant.elements[k]))
      assert.equal(color[j*3],Math.fround(tint.r))
      assert.equal(color[j*3+1],Math.fround(tint.g))
      assert.equal(color[j*3+2],Math.fround(tint.b))
      instances++
    }
  }
  for(const [id,{tree}] of trees)if(frustum.containsPoint(tree.center)){
    assert(drawn.has(id),'视锥内漏绘 '+id)
    visible++
  }
}

// 让同一株树在三个切换点附近往返，模拟跟随镜头上下起伏。
const {tree,seed}=trees.values().next().value
const levels=scene.children.filter(m=>m.name.includes(' / '+seed+' / '))
function levelAt(size){
  camera.position.copy(tree.center)
  camera.position.z+=tree.h*focal/size
  camera.lookAt(tree.center)
  update(camera)
  for(const m of levels)for(let j=0;j<m.count;j++)
    if(key(m.instanceMatrix.array,j*16)===key(tree.matrix.elements))return Number(m.name.split(' / ')[2])
  assert.fail('镜头正中的树未绘制')
}
const switches=[]
for(const [size,detail] of [[.438,2],[.139,1],[.036,0]]){
  let last=levelAt(size*1.1),changes=0
  assert.equal(last,detail)
  for(let i=0;i<24;i++){
    const next=levelAt(size*(i%2?1.008:.992))
    if(next!==last)changes++
    last=next
  }
  switches.push(changes)
  assert.equal(levelAt(size*1.1),detail)
  levelAt(size*.72)
  assert.equal(levelAt(size*1.008),detail,'切镜后保留了旧机位的简化树冠')
}

// 逐树形测量同一机位的边界，排除运动本身造成的透视缩放。
const jumps=[],point=new Vector3()
function edges(mesh){
  const p=mesh.geometry.attributes.position,edge=[-Infinity,-Infinity,-Infinity,-Infinity]
  for(let j=0;j<p.count;j++){
    point.fromBufferAttribute(p,j).applyMatrix4(vp)
    edge[0]=Math.max(edge[0],point.x*1280)
    edge[1]=Math.max(edge[1],-point.x*1280)
    edge[2]=Math.max(edge[2],point.y*720)
    edge[3]=Math.max(edge[3],-point.y*720)
  }
  return edge
}
for(const seed of canopy.groups.keys()){
  const group=scene.children.filter(m=>m.name.includes(' / '+seed+' / '))
  for(const pitch of [0,.6,1.47])for(let i=0;i<12;i++){
    camera.position.setFromSphericalCoords(focal/.438,Math.PI/2-pitch,i*Math.PI/6)
    camera.position.y+=.52
    camera.lookAt(0,.52,0)
    camera.updateMatrixWorld()
    vp.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse)
    const near=edges(group[2]),middle=edges(group[1])
    jumps.push(Math.max(...near.map((x,k)=>Math.abs(x-middle[k]))))
  }
}
const p95=jumps.sort((a,b)=>a-b)[Math.floor(.95*jumps.length)]
console.log({trees:trees.size,instances,visible,switches,p95})
assert.deepEqual(switches,[1,1,1],'镜头微动时重复切换细节')
assert(p95<10,'近景切到中景时，树冠边缘偏移超过 10 像素')
