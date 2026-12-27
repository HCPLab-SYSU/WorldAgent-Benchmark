import { neighbours } from '../cast.ts'
import { en } from '../locale.ts'
import { BufferGeometry, Color, MathUtils, Mesh, PlaneGeometry, ShaderMaterial, SkinnedMesh, Sphere, Vector3, type Scene } from 'three'
import { type Models, part } from '../assets.ts'
import { Batch } from '../paint.ts'
import { terrainHeight } from '../terrain.ts'
import { localGait } from './localGait.ts'
import { bin } from './goods.ts'
import { circuit, type Stop } from './circuit.ts'
import type { WalkingSurface } from '../visitor/surface.ts'

// 两座下水滑道横断船厂路。西段在造船棚前折返，东段沿两座滑道之间的路面巡回。
const westSlip:Stop[]=[[-325,-88.15],[-330,-88.45,8,1.57],[-340,-88],
  [-353.3,-82.31],[-353.05,-80.79],[-349,-81.55],[-339.64,-85.67],[-325,-85.74],[-323.73,-86.92]]
const circuits={
  auctions:[[-226,81.7],[-244,82.3],[-251,82.8],[-265,82.2,4,1.57],[-276,81.8],
    [-278.2,82.1],[-278.4,83.4],[-276,83.65],[-261,84,7,-1.57],[-246,84.4],[-226,83.4],[-224,82.3]],
  promenade:[[-221,81.9],[-205,77],[-186,72.9],[-168,65.1,5,1.12],[-159,61.6],
    [-141,52.8],[-133,51.4],[-140,54.3],[-160,63.9],[-187,74.9],[-205,79],[-217,82.73]],
  // 鱼行街在钟楼北阶和横街路口收窄。两股人流都要给阶脚和路边的车让出位置。
  fishRow:[[-168.8,84.9],[-188,93.15],[-217.4,104.55],[-224,105.2,3,1.6],
    [-238,106.35],[-254,107.9],[-270,105.95],[-275.8,105.7],[-276,106.85],
    [-260,109],[-257,109.1],[-254.4,108.46],[-251,109.18],[-246,108.95,4,-1.57],
    [-244,108.05],[-238.4,107.36],[-233,107.86],[-217,106.41],[-188,94.85],
    [-158,81.86],[-154.1,79],[-154.8,78.08],[-159,80.5]],
  square:[[-247,115.5],[-247,119.5,6,3.14],[-246.5,123.18],[-242,124.73],
    [-239.2,123.8],[-238,122.39,5,.05],[-237,118],[-238.32,115.33],[-242.4,115.29]],
  bellLane:[[-222,126.7],[-206.5,121.5],[-199.4,119.1],[-190,115.6],[-177,110.75],[-162.3,105.1],
    [-148,97.84],[-143.65,95.68],[-143,97.04],[-161.7,107],[-182,114.45],[-193,118.7,4,-1.58],[-202,121.8],[-220.5,127.9]],
  orchard:[[-189,143.48],[-215,149.92],[-226,152.25],[-256,154.69],[-282,154.1],
    [-301,150.7,6,-1.57],[-308,150.5],[-299,153.18],[-280,156.1],[-257,156.6],
    [-226,153.9],[-192,146.8],[-182,141.54],[-180,139.1,4,-1.32]],
  western:[[-283,82.8],[-306,78.42],[-314,76.72],[-340,76.43],[-361,69.6],[-372.6,59.2],
    [-374.6,57.28],[-373.65,56.3],[-361,67.58],[-341,74.47],[-314,74.69],[-287,80],[-282,81.28,5,1.4]],
  slipway:[[-277,-101.1],[-302,-92.13],[-303.6,-90.35],[-302,-89.67,5,2.8],
    [-277,-98.44],[-275.94,-99.82]],
  saltRoad:[[-133,-57.6],[-153.6,-74],[-179,-83.5],[-204,-96.65],[-228,-97.6],
    [-234,-96.16],[-204,-93.53],[-179,-80.6],[-154,-71.05],[-135,-54.9,6,.7]],
  farms:[[-607,148.67],[-638.8,166.1],[-682.8,158.03],[-706,141.16],[-716,134.05],
    [-713,138.71],[-683.2,159.89],[-639,167.86,6,-1.48],[-614,154.43]],
  wall:[[-278,105],[-300,101.37],[-326,98],[-354,93.5],[-365,87],[-363,90.53],
    [-356,95],[-326,99.9],[-299,103.86],[-283,106.2,4,-1.48]],
} satisfies Record<string,Stop[]>

const coats={father:0x485261,dispatcher:0x506057,inlet_guard:0x535447,skipper:0x2e4149,engineer:0x9c713c,child:0x945039}
type Routine=[route:keyof typeof circuits,role:keyof typeof coats,dye:number,scale:number,pace:number,phase:number,load?:'catch'|'pack'|'apples']
const shifts:Routine[]=[
  ['auctions','inlet_guard',0xa85b36,1.04,1.16,.10,'catch'],
  ['auctions','dispatcher',0x3a7477,.96,1.28,.30],
  ['auctions','father',0x865545,1,1.03,.74,'pack'],
  ['auctions','skipper',0x61745c,.96,1.25,.84],
  ['promenade','skipper',0x404e69,1.01,1.3,.185],
  ['promenade','father',0x346762,.94,1.12,.412,'catch'],
  ['promenade','engineer',0x7a4330,.93,1.02,.766],
  ['promenade','dispatcher',0xa77335,.94,1.25,.924,'pack'],
  ['fishRow','dispatcher',0x994834,.943,1.18,.006,'pack'],
  ['fishRow','skipper',0xb17842,.997,1.28,.176,'catch'],
  ['fishRow','inlet_guard',0x53633f,.972,1.18,.285],
  ['fishRow','father',0x396365,1.034,1.14,.60],
  ['fishRow','engineer',0x53777e,.96,1.36,.84,'apples'],
  ['square','dispatcher',0x813f44,.93,.94,.057],
  ['square','skipper',0x956333,.992,.94,.568,'apples'],
  ['bellLane','inlet_guard',0x3a6366,1.02,1.25,.13,'pack'],
  ['bellLane','dispatcher',0x995447,.98,1.37,.55],
  ['bellLane','father',0x6b6941,.97,1.22,.893],
  ['orchard','skipper',0x844838,.97,1.25,.19],
  ['orchard','engineer',0x476965,.94,1.12,.59,'apples'],
  ['western','engineer',0x57657a,.963,1.14,.14],
  ['western','dispatcher',0xa97435,.96,1.12,.68,'catch'],
  ['slipway','father',0x557767,1.01,1.12,.37,'pack'],
  ['slipway','skipper',0x8d542f,.98,1.37,.76],
  ['saltRoad','engineer',0x44665e,.96,1.21,.25],
  ['saltRoad','inlet_guard',0x7c5949,.95,1.08,.76,'pack'],
  ['farms','father',0x4e6551,.97,1.18,.24,'apples'],
  ['farms','dispatcher',0x8f4a36,.95,1.07,.49],
  ['farms','engineer',0x724937,1.02,1.14,.83,'pack'],
  ['wall','dispatcher',0x535d76,.946,1.04,.15],
  ['wall','skipper',0x57816c,.96,1.17,.73,'pack'],
]

// Preserve the GLB's baked highlights, faces, trim, leather and boots.
// Each coat gets its own colour buffer. The heavy skin/index data are shared.
function overdye(mesh:SkinnedMesh,base:number,tone:number) {
  const source=mesh.geometry, g=new BufferGeometry()
  g.index=source.index
  for(const [id,a] of Object.entries(source.attributes))g.setAttribute(id,a)
  const cloth=new Color(base), pigment=new Color(tone), c=new Color()
  const colors=source.getAttribute('color').clone()
  for(let i=0;i<colors.count;i++){
    c.fromBufferAttribute(colors,i)
    const v=c.g/cloth.g
    if(v<.23||v>1.67||Math.abs(c.r/cloth.r-v)+Math.abs(c.b/cloth.b-v)>.19*v)continue
    colors.setXYZ(i,pigment.r*v,pigment.g*v,pigment.b*v)
  }
  g.setAttribute('color',colors)
  mesh.geometry=g
  mesh.boundingSphere=new Sphere(new Vector3(0,.957,0),1.42)
  mesh.frustumCulled=true
}

// The existing porter stance supplies a two-handed socket driven by the
// chest and pelvis. Produce and fish are distinct from the plot's medicine.
function goods(kind:NonNullable<Routine[6]>) {
  const b=new Batch(414)
  if(kind==='pack') {
    // 箱身收窄让出袖口。底托一直伸到双手指节，和货筐共用承托高度。
    b.box(0,.001,0,.445,.364,.612,0x927049)
    b.box(0,-.188,0,.454,.035,.647,0x60452e)
    b.box(0,.184,0,.451,.026,.62,0xa98758)
    for(const z of [-.19,.19]){
      b.box(0,-.004,z,.461,.407,.034,0x423934)
      b.box(-.233,.054,z,.016,.046,.055,0xac8953)
      b.box(-.242,.054,z,.005,.026,.037,0x4e3b2e)
    }
    b.box(.229,.03,0,.013,.136,.187,0xc9bfa2)
  }else{
    b.at(0,-.1995,0,Math.PI/2,()=>bin(b,kind==='catch',.297))
    if(kind==='apples')for(let i=0;i<4;i++)for(let j=0;j<6;j++){
      const x=(i-1.5)*.102,z=(j-2.5)*.108
      const y=.095+.036*b.rng()
      b.tube([x,y-.048,z],[x,y+.044,z],.052,(i+j)%3?0xa44229:0xe69943,.041,6)
    }
  }
  const box=b.mesh('Local goods')
  // 手指的蒙皮顶点在挂点下方约 20 厘米，预留约 2 毫米的指腹接触量。
  box.position.y=.0055
  if(kind!=='pack')box.scale.set(.86,1,.86)
  return box
}

const talk=en?{
  auctions:['Market hand','Hear that bell? The first basket of fish is in.'],
  promenade:['Dockhand','Watch your step. Wet ropes are the same color as the stones.'],
  fishRow:['Neighbor','Follow this road past the fish market. Look uphill and you’ll see the clock tower.'],
  square:['Local','Sweetest water on the island. The crews fill their flasks here before they sail.'],
  bellLane:['Clock Street local','Count the lamps down from the clock tower steps. There’s a fish stall by the third one.'],
  orchard:['Orchard hand','The sea wind bends our trees sideways, but the fruit comes in sweet every year.'],
  western:['Old sailor','When the tide goes out, you can see a white ring around each piling.'],
  slipway:['Shipwright','Hear that plane at work? Just one more plank and the hull’s done.'],
  saltRoad:['Salt worker','Pull your hat down low by the salt pans on a sunny day.'],
  farms:['Villager','Round this bend you can see the village and the sea all in one go.'],
  wall:['Stonemason','Steep here. Keep close to the stone wall, out of the wind.'],
}:{
  auctions:['鱼行伙计','听见那头的铃没？头一筐鱼到了。'],
  promenade:['码头脚夫','脚下当心，缆绳泡过水，跟石头一个颜色。'],
  fishRow:['街坊','顺着这条路走，过了鱼市往坡上看，就是钟楼。'],
  square:['广场街坊','这口井的水最甜，渔船出门前都来灌上一壶。'],
  bellLane:['钟楼街住户','从钟楼的台阶往下数，第三盏灯旁边有个卖鱼的摊子。'],
  orchard:['果园工','海风把树都吹歪了，结的果子倒是年年甜。'],
  western:['老船工','潮落的时候，桩子上那一圈白印就露出来了。'],
  slipway:['船坞木匠','听这刨子声。那条船只差最后一块舷板了。'],
  saltRoad:['盐工','晴天沿着盐池走，记得把帽檐压低些。'],
  farms:['西坡村民','过了这道弯，就能看见村子和海在一块儿了。'],
  wall:['石匠','这一带坡陡。靠着石墙走，风小些。'],
}
export type Local={index:number,name:string,trade:string,words:string,position:Vector3}
type Reply={index:number,elapsed:number}

/** Unregistered extras only. Random access, pausing and reverse playback
 * reproduce the same exact stride, carrying pose and gaze at every time. */
export function townsfolk(scene:Scene,assets:Models,{floor,support}:Pick<WalkingSurface,'floor'|'support'>) {
  let closest:Local|undefined, rangeToGuest=0
  const patch=new PlaneGeometry(.94,.76).rotateX(-Math.PI*.5)
  const shade=new ShaderMaterial({
    transparent:true,depthWrite:false,
    vertexShader:'varying vec2 st;void main(){st=uv*2.-1.;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);}',
    fragmentShader:'varying vec2 st;void main(){gl_FragColor=vec4(.042,.055,.065,.39*(1.-smoothstep(.015,.99,dot(st,st))));}',
  })
  const cast=shifts.map(([lane,role,dye,size,pace,phase,load],index)=>{
    const actor=assets.actor(role)
    const {body,socket}=actor
    const mesh=part(body,'Role_'+role) as SkinnedMesh
    overdye(mesh,coats[role],dye)
    body.name='Town · '+lane+' / '+index
    body.scale.setScalar(size)
    if(load)socket.add(goods(load))
    const shadow=new Mesh(patch,shade)
    shadow.userData.keepMaterial=true
    scene.add(body,shadow)
    const stops=lane==='slipway'&&load?westSlip:circuits[lane]
    const {sample,duration}=circuit(stops,pace,(load?1.2:1.42)*size)
    const [trade,words]=load==='catch'?(en?['Fishmonger','These herring are still dripping seawater. Coming through!']:['鱼贩','这筐鲱鱼还带着海水呢，借过，借过。']):
      load==='apples'?(en?['Apple grower','Fresh off the west slope. Mind the top layer, they bruise easily.']:['果农','西坡刚摘的苹果。上面这层可碰不得。']):
      load==='pack'?(en?['Courier','I’ve got to get this bundle there before the shop opens.']:['送货人','小店开门前，得先把这捆货送到。']):talk[lane]
    const local:Local={index,name:neighbours[index],trade,words,position:body.position}
    const {pose,plant}=localGait(actor,mesh,!!load,support)
    // 跟随广场石板和普通街道路面的铺装厚度，鞋底横跨石板间的窄缝。
    const lift=lane==='square'?.044:.049
    const inward=lane==='promenade'||lane==='western'?1:-1
    const space=load?.88:.73
    let passing=0, priorX=0, priorZ=0
    return (time:number,eye:Vector3,guest?:Vector3,reply?:Reply)=>{
      const clock=time*5+phase*duration
      const p=sample(clock)
      const dx=eye.x-p.x,dz=eye.z-p.z
      body.visible=dx*dx+dz*dz<135*135
      shadow.visible=false
      if(!body.visible){passing=0;return}
      let x=p.x,z=p.z
      const h=terrainHeight(x,z)+lift
      const range=dx*dx+dz*dz+(eye.y-h)**2
      body.visible=h>0&&range<135*135
      if(!body.visible){passing=0;return}
      // 每个人的短暂侧望、低头查看包裹都跟随回放时钟，靠近旅人时让位给招呼。
      const beat=clock*(.61+phase*.19)+index*2.4
      let look=(.08+.10*(1-p.weight))*Math.sin(beat)+.048*Math.sin(beat*1.71)
      let nod=.025*Math.sin(beat*.73)-(load?.105:.043)*MathUtils.smoothstep(Math.cos(beat*.56),.69,1)
      if(guest&&Math.abs(guest.y-h)<1.38){
        const dx=guest.x-x,dz=guest.z-z,d=Math.hypot(dx,dz)
        if(d>=2.16||Math.hypot(dx-priorX,dz-priorZ)>.7)passing=0
        priorX=dx
        priorZ=dz
        if(d<2.8){
          const sn=Math.sin(p.yaw),cs=Math.cos(p.yaw)
          // 按旅人在行走线的哪一侧让路。擦肩前记住这次的选边，
          // 免得脚步跨过中心线时来回换边。带筐者要给货物多留一点空间。
          const side=dx*sn+dz*cs,forward=Math.abs(dx*cs-dz*sn)
          const weight=(1-MathUtils.smoothstep(forward,.52,2.04))*(1-MathUtils.smoothstep(d,1.7,2.16))
          if(weight>0&&(passing||Math.abs(side)<space)){
            if(!passing)passing=Math.abs(side)<.025?inward:-Math.sign(side)
            const delta=(sign:number)=>sign*MathUtils.clamp(space+side*sign,0,1.1)*weight
            const clear=(move:number)=>{
              const a=x+move*sn,b=z+move*cs,base=terrainHeight(a,b)+lift
              return Math.abs(floor(a,b,base)-base)<.115
            }
            let shift=delta(passing)
            if(shift&&!clear(shift)){
              const other=delta(-passing)
              if(clear(other)){passing=-passing;shift=other}
              else shift=0
            }
            x+=shift*sn
            z+=shift*cs
          }else passing=0
          const facing=Math.atan2(z-guest.z,guest.x-x)-p.yaw
          const greet=1-MathUtils.smoothstep(d,1.2,2.8)
          look=MathUtils.lerp(look,.54*Math.sin(facing),greet)
          nod+=.057*greet*Math.sin(beat*2)
        }
        // 与旅人共用手势时间。抱着货物的人只转头，不松开货箱。
        if(reply?.index===index){
          const {elapsed}=reply
          const ease=MathUtils.smoothstep
          const attention=ease(elapsed,.12,.41)*(1-ease(elapsed,.91,1.4))*(1-ease(d,3.3,5.2))
          const turn=Math.atan2(z-guest.z,guest.x-x)-p.yaw
          look=MathUtils.lerp(look,.81*Math.sin(turn),attention)
          const bow=ease(elapsed,.32,.61)*(1-ease(elapsed,.61,.99))
          nod+=attention*(.055-.224*bow)
        }
        const distance=Math.hypot(guest.x-x,guest.z-z)
        if(distance<rangeToGuest){closest=local;rangeToGuest=distance}
      }else passing=0
      body.position.set(x,x===p.x&&z===p.z?h:terrainHeight(x,z)+lift,z)
      body.rotation.y=p.yaw
      pose(p.cycles,clock,p.weight,look,nod)
      if(range<40*40){
        const sx=(terrainHeight(x+.22,z)-terrainHeight(x-.22,z))/.44
        const sz=(terrainHeight(x,z+.22)-terrainHeight(x,z-.22))/.44
        shadow.position.copy(body.position)
        const stone=support(x,z,body.position.y)
        shadow.position.y=(Number.isFinite(stone)?stone:body.position.y)+.006
        shadow.rotation.set(-Math.atan(sz),0,Math.atan(sx))
        shadow.visible=true
        body.position.y+=plant(lift)*(1-MathUtils.smoothstep(range,28**2,40**2))
      }
      mesh.castShadow=range<60*60
    }
  })
  return (time:number,eye:Vector3,guest?:Vector3,reply?:Reply)=>{
    closest=undefined
    rangeToGuest=3.6
    for(const update of cast)update(time,eye,guest,reply)
    return closest as Local|undefined
  }
}
