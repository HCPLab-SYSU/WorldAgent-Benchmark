import assert from 'node:assert/strict'
import {Scene} from 'three'
import {terrainHeight} from '../src/terrain.ts'
import {site} from '../src/site.ts'
import {doorsteps,threshold} from '../src/paths/frontage.ts'
import {approach} from '../src/paths/entrance.ts'
import {course} from '../src/paths/course.ts'

// 与城镇路线共用同一套建筑、街具和地面碰撞。
export function checkEntrances(surface){
  const routes=[]
  for(const [i,p] of site.buildings.entries()){
    const q=approach(p,i)
    if(!q)continue
    const {at:[x,y,z],normal:[u,v]}=threshold(p,i)
    const dx=(q.x-x)/q.run,dz=(q.z-z)/q.run
    // 船厂两座移门外缘见 dockyard.entry，留在闭门之外。普通门按门槛外沿停步。
    const stop=.45+([24,25].includes(i)?(.268-.24)/2+.206+.103/2-.02:0)
    const d=q.half-.232, t=stop/q.run
    assert.ok(q.half>0&&t<1)
    routes.push({i,y,route:side=>{
      const edge=[q.x-dz*side,q.z+dx*side]
      return [[edge[0]+dx*d,edge[1]+dz*d],edge,
        [x+dx*stop-side*((1-t)*v+t*dz),z+dz*stop+side*((1-t)*u+t*dx)]]
    }})
  }
  assert.equal(routes.length,268)

  // 前四户从 R070、c28、c29 接入。后三户共用 c29 上行的石阶及高街丁字口。
  const shared=[-46.55,41.42], lane=[-46.55,31.065]
  const old=[
    [[-63.06,32.75],[-62.39,29.1]], [[-56.67,30.57],[-51.30,30.34]],
    [[-49.83,32.72],[-47.64,30.49]], [[-70.24,33.49],[-69.4,28.04]],
    [[-54.12,41.42],shared,lane], [shared,lane],
    [[-37.736,40.91],[-42.31,41.023],[-45.03,41.42],shared,lane],
  ]
  const starts=[[-62.39,28.18],[-51.30,29.03],[-47.64,29.91],[-69.4,27.16]]
  for(const [j,points] of old.entries()){
    const i=j+4,{at,at:[,y]}=threshold(site.buildings[i],i)
    const strips=course([at,...points.map(([x,z])=>[x,y,z])],1.18)
    const [a,b]=starts[j]??[-46.55,30.38]
    routes.push({i,y,start:i>=8?3.334:i===6?3.142:undefined,route:side=>{
      const path=strips.map(s=>s.point(1,side))
      const first=strips[0]
      if(first.run>.45)path.unshift(first.point(.45/first.run,side))
      const [x,z]=points.at(-1),[u,,v]=path.at(-1)
      path.push([a+u-x,0,b+v-z])
      return path.reverse().map(([x,,z])=>[x,z])
    }})
  }
  const hall=site.buildings[20], angle=Math.PI-hall.yaw
  const u=Math.sin(angle),v=Math.cos(angle)
  const hallY=threshold(hall,20).at[1],wall=(hall.depth-.272)/2
  for(const bay of [-2.7,0,2.7]){
    routes.push({i:20,bay,y:hallY,route:side=>[12.69,wall+.02+.45].map(d=>
      [hall.x+v*(bay+side)+u*d,hall.z-u*(bay+side)+v*d])})
  }
  assert.equal(new Set(routes.map(r=>r.i)).size,276)
  const errors=[]
  let samples=0,maxStep=0,lines=0
  for(const {i,bay,y:doorY,start,route} of routes){
    // 旧街最窄 1.13 米，扣除扶手偏移、管半径和躯干半径，向扶手侧净余 23.6 厘米。
    // 普通门阶每隔 10 厘米走一列，最外列要带着人物碰撞体绕过扶手。
    const width=i<=10?.22:.40
    for(const lane of [0,-1,1,-2,2,-3,3,-4,4]){
      const side=width*lane/4
      const path=route(side)
      let y=start??terrainHeight(...path[0])
      lines++
      loop:for(const reverse of [false,true]){
        if(reverse)path.reverse()
        for(let k=1;k<path.length;k++){
          const [a,b]=path[k-1], [c,d]=path[k]
          const n=Math.max(1,Math.ceil(Math.hypot(c-a,d-b)/.046))
          for(let j=k===1?0:1;j<=n;j++){
            const x=a+(c-a)*j/n,z=b+(d-b)*j/n
            samples++
            const h=surface.floor(x,z,y)
            if(!Number.isFinite(h)){
              errors.push({i,bay,side,reverse,k,j,x,z,y,support:surface.support(x,z,y)})
              break loop
            }
            if(j||k>1){
              const step=Math.abs(h-y)
              maxStep=Math.max(maxStep,step)
              assert.ok(step<=.181,`${i} 号门在 (${x.toFixed(3)}, ${z.toFixed(3)}) 单步高差 ${step.toFixed(4)} 米`)
            }
            y=h
          }
        }
        if(!reverse&&i===20)assert.ok(Math.abs(y-doorY)<.001)
      }
    }
  }
  console.log({doors:276,routes:routes.length,lines,samples,maxStep,errors:errors.length})
  if(errors.length)console.table(errors)
  assert.equal(errors.length,0)

  // 门廊补面只用于碰撞，不能穿出建筑石基，也不能参与画面和阴影绘制。
  const scene=new Scene()
  doorsteps(scene)
  const g=scene.getObjectByName('Doorsteps · town hall portico').geometry
  assert.equal(g.drawRange.count,0)
  assert.equal(g.index.count,6)
  const pos=g.attributes.position
  for(let j=0;j<pos.count;j++){
    const x=pos.getX(j)-hall.x,z=pos.getZ(j)-hall.z,d=x*u+z*v
    assert.ok(Math.abs(x*v-z*u)<=8.65/2&&d>=wall-.0001&&d<=wall+1.1001)
    assert.ok(Math.abs(pos.getY(j)-hallY)<.0001)
  }
}
