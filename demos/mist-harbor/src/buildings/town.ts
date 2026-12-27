import type { Mesh, PerspectiveCamera, Scene } from 'three'
import { Batch } from '../paint.ts'
import { site, type Parcel } from '../site.ts'
import { ground, terrainHeight } from '../terrain.ts'
import { landmark } from './landmarks.ts'
import { homes, turn, type Courses } from './streets.ts'
import type { XYZ } from '../atlas.ts'
import { hearths } from '../weather/hearths.ts'

function base(p:Parcel,c:Courses,y:number) {
  // Inspect the mesh the viewer actually sees. The interpolated ground can
  // drop below the authored lot at the downhill corner of a stone terrace.
  let low=y
  for(let i=0;i<4;i++) {
    const [x,z]=p.polygon[i], [u,v]=p.polygon[(i+1)%4]
    const pieces=Math.ceil(Math.hypot(u-x,v-z)/.58)
    for(let j=0;j<pieces;j++) low=Math.min(low,terrainHeight(x+(u-x)*j/pieces,z+(v-z)*j/pieces))
  }
  const span=Math.max(.923,y-low+.583)
  const margin=p.kind==='market'?.053:.199
  c.shell.box(0,-span/2,0,p.width-margin,span,p.depth-margin,p.kind==='market'?0x766950:0x56514a)
  if(span>1.5) {
    for(const s of [-1,1]) {
      c.joinery.box(0,-.139,(p.depth-margin)*s*.5,p.width-margin,.269,.133,0x6b6151)
      c.joinery.box((p.width-margin)*s*.5,-.139,0,.133,.269,p.depth-margin,0x6b6151)
    }
  }
}

/** Keep detailed fittings off the horizon. Build each block only once, with
 * nested layers sharing a single transform, so a change of distance never
 * shifts a ridge, a lit window, or the edge of the market arcade. */
export function portTown(scene:Scene) {
  const pots:XYZ[]=[]
  const blocks = new Map<string,number[]>()
  for (let i=15;i<site.buildings.length;i++) {
    const p=site.buildings[i]
    if (p.kind==='plant') continue
    const block=Math.floor(p.x/69)+'/'+Math.floor(p.z/69)
    const plots=blocks.get(block)??[]
    plots.push(i)
    blocks.set(block,plots)
  }
  const layers: {mesh:Mesh,range:number,skyline:boolean}[]=[]
  for(const [key,plots] of blocks) {
    const parts:Courses={shell:new Batch(1027+plots[0]),joinery:new Batch(257+plots[0]),hardware:new Batch(571+plots[0])}
    for(const i of plots) {
      const p=site.buildings[i], y=ground(p.x,p.z)+.086
      const angle=-p.yaw+(p.front<0?Math.PI:0)
      turn(parts,p.x,y,p.z,angle,()=>{
        base(p,parts,y)
        if (!landmark(parts,p)) homes(parts,p,i,(u,h,v)=>{
          pots.push([p.x+u*Math.cos(angle)+v*Math.sin(angle),y+h,p.z-u*Math.sin(angle)+v*Math.cos(angle)])
        })
      })
    }
    for (const name of ['shell','joinery','hardware'] as const) {
      const mesh=parts[name].mesh('Port '+key+' / '+name)
      if(!mesh.geometry.attributes.position.count) continue
      mesh.userData.parcels=plots
      mesh.matrixAutoUpdate=false
      scene.add(mesh)
      layers.push({mesh,range:{shell:628,joinery:169,hardware:54}[name],skyline:name==='shell'})
    }
  }
  const smoke=hearths(scene,pots)
  return (camera:PerspectiveCamera,time:number)=>{
    smoke(time)
    const view = camera.position
    const altitude=Math.max(0,view.y-32)
    const zoom=Math.min(1.6,Math.max(.76,.364/Math.tan(camera.fov*Math.PI/360)))
    for(const {mesh,range,skyline} of layers) {
      const sphere=mesh.geometry.boundingSphere!
      // Air thins as the camera rises. Do not lose the whole port in the
      // island shot, nor force the tiniest rails into that distant view.
      const limit=Math.min(camera.far,range*(skyline?1+altitude/74:zoom))+sphere.radius
      const distance=sphere.center.distanceToSquared(view)
      mesh.visible=distance<limit*limit
      mesh.castShadow=mesh.visible && distance<(158+sphere.radius)**2
    }
  }
}
