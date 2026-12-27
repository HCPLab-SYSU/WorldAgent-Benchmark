import { BufferAttribute, Frustum, Matrix4, Mesh, type Camera, type Scene } from 'three'

// 仅处理按区域连续生成的合批。系泊的渔船属于布景，避难艇、实例树木和船闸另行绘制。
const districts=[
  /^(Saltport · (street life|ground cover)|Port -?\d+\/-?\d+ \/ |Doorsteps ·|Town · kerbs |Agricultural terraces )/,
  /^(Outer paths ·|Surveyed rock and harbour terraces ·|Headlands and shelter belts ·|South headland ·|High path ·|Tidal cuts$)/,
  /^(Working quay ·|Working boats ·|Salt pans ·|Salt terraces$|Old waterworks ·|Clinic · receiving court$|Intakes ·|Stone cut ·)/,
]
const stride=3*6, fanout=8

function hierarchy(vertices:Float32Array, indices:ArrayLike<number>, margin:number){
  // 叶子仍与原索引相邻。每层按 min.xyz、max.xyz 紧排，父盒只合并连续子盒。
  let nodes=new Float32Array(Math.ceil(indices.length/stride)*6)
  for(let first=0,i=0;first<indices.length;first+=stride,i+=6){
    const end=Math.min(first+stride,indices.length)
    let x0=Infinity,y0=Infinity,z0=Infinity,x1=-Infinity,y1=-Infinity,z1=-Infinity
    for(let j=first;j<end;j++){
      const k=3*indices[j],x=vertices[k],y=vertices[k+1],z=vertices[k+2]
      x0=Math.min(x0,x);y0=Math.min(y0,y);z0=Math.min(z0,z)
      x1=Math.max(x1,x);y1=Math.max(y1,y);z1=Math.max(z1,z)
    }
    nodes[i]=x0-margin;nodes[i+1]=y0-margin;nodes[i+2]=z0-margin
    nodes[i+3]=x1+margin;nodes[i+4]=y1+margin;nodes[i+5]=z1+margin
  }
  const levels=[nodes]
  while(nodes.length>6*fanout){
    const parent=new Float32Array(Math.ceil(nodes.length/(6*fanout))*6)
    for(let i=0;i<parent.length;i+=6){
      const end=Math.min((i+6)*fanout,nodes.length)
      for(let axis=0;axis<3;axis++){
        let lo=Infinity,hi=-Infinity
        for(let j=i*fanout+axis;j<end;j+=6){
          lo=Math.min(lo,nodes[j]);hi=Math.max(hi,nodes[j+3])
        }
        parent[i+axis]=lo;parent[i+axis+3]=hi
      }
    }
    levels.push(parent)
    nodes=parent
  }
  return levels
}

// 从指定一端查找首个相交叶子。父盒相交而子盒都出镜时，继续检查同层的兄弟盒。
function edge(levels:Float32Array[],frustum:Frustum,level:number,first:number,step:1|-1):number{
  const data=levels[level],end=Math.min(first+fanout,data.length/6)
  outer: for(let i=step>0?first:end-1;i>=first&&i<end;i+=step){
    const offset=6*i
    // 与 Frustum.intersectsBox 一致，直接取沿平面法线最远的角点。
    for(let p=0;p<6;p++){
      const {normal:{x,y,z},constant}=frustum.planes[p]
      const distance=x*data[offset+(x>0?3:0)]+y*data[offset+(y>0?4:1)]+z*data[offset+(z>0?5:2)]+constant
      if(distance<0)continue outer
    }
    if(level===0)return i
    const hit=edge(levels,frustum,level-1,i*fanout,step)
    if(hit>=0)return hit
  }
  return -1
}

export function trimDistricts(scene:Scene) {
  const vp=new Matrix4(), previous=new Matrix4().multiplyScalar(0), frustum=new Frustum()
  for(const mesh of scene.children){
    if(!(mesh instanceof Mesh) || !districts.some(pattern=>pattern.test(mesh.name)))continue
    const geometry=mesh.geometry, index=geometry.index, position=geometry.attributes.position
    if(!index || index.count<6000 || geometry.groups.length ||
       geometry.drawRange.start!==0 || geometry.drawRange.count!==Infinity)continue
    if(!(position instanceof BufferAttribute) || !(position.array instanceof Float32Array) || position.itemSize!==3 || position.normalized)continue
    // 沿用居民动画预留的最大位移。旧街景批次无标记时也能容纳举手。
    const motion=mesh.userData.motionRadius??(/^Saltport · street life -?\d+$/.test(mesh.name) ? .85 : 0)
    const levels=hierarchy(position.array,index.array,.02+motion)

    // 使用本次绘制的投影，包括水面斜裁剪与日光阴影。只跳过首尾完全出镜的块，
    // 同深度三角形的顺序、碰撞索引和显存中的缓冲均保持原样。
    function clip(camera:Camera){
      vp.multiplyMatrices(camera.projectionMatrix,camera.matrixWorldInverse).multiply(mesh.matrixWorld)
      // 同次绘制的地块常共用世界变换，完整矩阵相同才复用六个裁剪面。
      if(!vp.equals(previous))frustum.setFromProjectionMatrix(previous.copy(vp))
      const top=levels.length-1, first=edge(levels,frustum,top,0,1)
      if(first<0){geometry.setDrawRange(0,0);return}
      const start=first*stride, end=(edge(levels,frustum,top,0,-1)+1)*stride
      geometry.setDrawRange(start,Math.min(end,index.count)-start)
    }
    function restore(){geometry.setDrawRange(0,Infinity)}
    mesh.onBeforeRender=(_renderer,_scene,camera)=>clip(camera)
    mesh.onBeforeShadow=(_renderer,_scene,_camera,shadow)=>clip(shadow)
    mesh.onAfterRender=mesh.onAfterShadow=restore
  }
}
