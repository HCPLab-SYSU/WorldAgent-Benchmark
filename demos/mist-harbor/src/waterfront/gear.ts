import { Mesh, MeshLambertMaterial, TubeGeometry, Vector3, CatmullRomCurve3, type Object3D, type Scene } from 'three'
import { part } from '../assets.ts'
import { cells, mounts, type XYZ } from '../atlas.ts'
import { Batch } from '../paint.ts'
import { swellAt } from '../weather/current.ts'
import { stages, cleats, type Stage } from './landings.ts'

const tar=0x302c2d, cast=0x3c3937, dull=0x55443a, oxide=0x763e30
const pulley=0x73634f, line=0x51433a, timber=0x6f5440, iron=0x504f4f

/** A stayed derrick rather than a travelling crane. Its slung tackle can move
 * in the wind without inventing a cargo transfer between two recorded states. */
export function saltDerrick() {
  const a=new Batch(417)
  const toe:XYZ=[0,0,0], peak:XYZ=[-.227,6.12,.061]
  const jib:XYZ=[2.64,4.74,-2.42], foot:XYZ=[0,.874,0]
  a.box(0,.18,0,.949,.356,.826,dull)
  a.tube(toe,[0,.704,0],.322,cast,.285,9)
  a.tube([0,.642,0],[0,.798,0],.361,oxide)
  a.tube([0,.74,0],peak,.197,timber,.127,7)
  a.tube([-.218,5.78,.059],peak,.168,tar,.175)
  for (const [x,z] of [[-.92,.637],[1.174,.442],[-.631,-.801]]) {
    a.box(x,.069,z,.349,.128,.305,cast)
    a.beam([x,.069,z],[-.06,2.147,.023],.133,dull)
  }
  a.tube(foot,jib,.153,timber,.117,7)
  // The working sheave sits above the water, outside the hull at this berth.
  for (const s of [-1,1]) {
    const guide:XYZ=[jib[0]+s*.077,jib[1]-.058,jib[2]+s*.077]
    a.tube([peak[0]+.097*s,peak[1]-.16,peak[2]+s*.092],guide,.016,tar,.016,5)
    a.tube(guide,[jib[0]-.013,jib[1],jib[2]-.014],.168,iron)
    a.tube([.019*s,5.89,0],[s*1.355,.154,.68],.013,cast,.013,5)
    a.box(s*1.355,.11,.68,.174,.216,.142,tar)
    a.tube([-.325,1.33+.21*s,.011],[.236,1.33+.21*s,-.028],.052,tar)
  }
  a.tube([-.49,1.395,-.05],[.472,1.395,-.05],.209,cast)
  a.tube([-.379,1.395,-.05],[.377,1.395,-.05],.235,line)
  for (const x of [-.403,.395]) a.tube([x,1.395,-.05],[x+.036,1.395,-.05],.306,oxide,.306,11)
  a.tube([-.514,1.395,-.05],[-.514,1.157,-.317],.035,iron)
  a.tube([-.51,1.157,-.317],[-.712,1.157,-.317],.046,dull)
  a.tube([.108,1.477,-.233],jib,.016,tar,.016,6)
  a.box(-.163,3.321,.031,.417,.238,.393,cast)
  // Splice the hook into a two-part tackle, hinged at the top block.
  const c=new Batch(41)
  for (const x of [-.069,.069]) c.tube([x,0,0],[x,-1.691,0],.014,line,.014,5)
  c.tube([0,-1.554,0],[0,-1.821,0],.117,pulley,.099)
  const hook:XYZ[]=[[0,-1.794,0],[0,-1.926,0],[-.072,-2.04,0],[-.041,-2.13,0],[.074,-2.144,0],[.113,-2.04,0]]
  hook.slice(1).forEach((p,i)=>c.tube(hook[i],p,.026,iron,.021,6))
  const spar=a.mesh('cargo_hoist'), block=c.mesh('Hook block')
  spar.position.set(...mounts.cargo_hoist)
  block.position.set(...jib)
  spar.add(block)
  spar.visible=false
  return {spar, block}
}

export function channelMark() {
  const b = new Batch()
  b.tube([0,-.73,0],[0,.133,0],.236,tar,.721,12)
  b.tube([0,.123,0],[0,.459,0],.722,oxide,.662,12)
  b.tube([0,.448,0],[0,.644,0],.669,0x944b36,.337,12)
  b.tube([0,.618,0],[0,1.732,0],.15,cast,.079,8)
  for (let j=0;j<3;j++) {
    const theta=Math.PI*2*j/3
    b.tube([.408*Math.cos(theta),.555,.408*Math.sin(theta)],[0,1.48,0],.028,oxide)
  }
  b.tube([0,1.565,0],[0,1.684,0],.263,iron)
  b.tube([0,1.687,0],[0,1.966,0],.114,0xd89860,.113,8,.68)
  b.tube([0,1.962,0],[0,2.061,0],.183,tar,.089)
  const body=b.mesh('Channel mark')
  const [x,,z]=cells.channel_buoy
  body.position.set(x,0,z)
  return {
    body, float(time:number) {
      body.position.y = swellAt(x,z,time)
      body.rotation.x = (swellAt(x,z-1,time)-swellAt(x,z+1,time))*.47
      body.rotation.z = (swellAt(x+1,z,time)-swellAt(x-1,z,time))*.47
    },
  }
}

/** The ship supplies the attachment nodes. On shore, the same cleat positions
 * used by the pier geometry anchor a round turn and a hanging slack line. */
export function lines(scene:Scene) {
  const material=new MeshLambertMaterial({color:0xa48c69})
  const ropes=['LineAft','LineFore'].map((name,index)=>{
    const start=new Vector3(), eye=new Vector3()
    const controls=Array.from({length:8},(_,i)=>new Vector3(i,0,0))
    const curve=new CatmullRomCurve3(controls)
    const tube=new Mesh(new TubeGeometry(curve,18,.032,6),material)
    tube.name='Hawser · '+name
    tube.visible=false
    scene.add(tube)
    let mounted:Object3D | undefined, deck:Object3D | undefined, berth:Stage|undefined
    return (boat:Object3D,stage?:Stage)=>{
      tube.visible=!!stage
      if (!stage) return
      if (deck!==boat) {
        mounted=part(boat,name)
        deck=boat
      }
      mounted!.getWorldPosition(eye)
      if (berth===stage && eye.distanceToSquared(start)<1e-9) return
      start.copy(eye)
      berth=stage
      const {x,z,yaw}=stages[stage], h=cells[stage][1]
      const onShore=(u:number,v:number,w:number)=>new Vector3(x+u*Math.cos(yaw)+w*Math.sin(yaw),h+v,z-u*Math.sin(yaw)+w*Math.cos(yaw))
      const d=index===0?-1:1
      const post=cleats[index]
      controls[0].copy(eye)
      const end=onShore(post+.136*d,.365,.39)
      for(let j=1;j<4;j++) {
        const f=j/4
        controls[j].lerpVectors(eye,end,f)
        controls[j].y-=.593*f*(1-f)
      }
      controls[4].copy(end)
      controls[5].copy(onShore(post,.327,.557))
      controls[6].copy(onShore(post-.156*d,.284,.39))
      controls[7].copy(onShore(post,.211,.254))
      curve.updateArcLengths()
      tube.geometry.dispose()
      tube.geometry=new TubeGeometry(curve,18,.032,6)
    }
  })
  return (boat:Object3D,id:string|undefined)=>{
    const stage=id==='wharf'||id==='hospital_dock'?id:undefined
    for(const place of ropes) place(boat,stage)
  }
}
