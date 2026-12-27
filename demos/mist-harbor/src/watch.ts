import * as T from 'three'
import { mounts, type XYZ } from './atlas.ts'
import { Batch, shade } from './paint.ts'
import type { Frame } from './replayTypes.ts'

const tau=2*Math.PI
const iron=0x373636, copper=0x4c625b, chalk=0xcbbaa1, stone=0x817260, oxblood=0x70382c

function glowDisc() {
  const canvas=document.createElement('canvas')
  canvas.width=canvas.height=128
  const ctx=canvas.getContext('2d')!
  const g=ctx.createRadialGradient(64,64,0,64,64,64)
  for (const [i,a] of [[0,1],[.09,.95],[.24,.54],[.52,.17],[.80,.033],[1,0]]) {
    g.addColorStop(i,'rgba(255,255,255,'+a+')')
  }
  ctx.fillStyle=g
  ctx.fillRect(0,0,128,128)
  return new T.CanvasTexture(canvas)
}

// 灯室以本地坐标放样。光束、玻璃棱纹和旋转亮斑共用同一个灯轴。
const lampVertex=`
  varying vec3 p, eye;
  void main(){
    p=position;
    eye=(cameraPosition-modelMatrix[3].xyz)*mat3(modelMatrix);
    gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.);
  }`

function fresnelLens(){
  const profile:T.Vector2[]=[]
  for(let i=-4;i<=4;i++){
    const h=i*.18, r=.868-.073*Math.abs(i/4)
    profile.push(new T.Vector2(r-.09,h-.09),new T.Vector2(r+.017,h-.046),
      new T.Vector2(r+.024,h+.036),new T.Vector2(r-.068,h+.088))
  }
  const optic=new T.Mesh(new T.LatheGeometry(profile,48),new T.ShaderMaterial({
    uniforms:{power:{value:0}},
    vertexShader:lampVertex,
    fragmentShader:`
      varying vec3 p, eye;
      uniform float power;
      void main(){
        vec3 ray=normalize(eye-p);
        float ridge=.5+.5*cos(34.906585*p.y);
        float edge=pow(1.-clamp(dot(normalize(p.xz),ray.xz),0.,1.),2.);
        float core=exp(-3.1*p.y*p.y);
        float sector=pow(max(0.,normalize(p.xz).x),7.);
        float sparkle=pow(ridge,7.)*(.18+.55*sector);
        vec3 cool=mix(vec3(.017,.037,.046),vec3(.21,.32,.34),edge+.22*ridge);
        vec3 gold=mix(vec3(.61,.225,.046),vec3(1.43,.91,.31),.26*ridge+.54*core+.32*sector);
        gold+=vec3(1.,.88,.56)*(sparkle+.42*sector*core);
        gl_FragColor=vec4(mix(cool,gold,power),1.);
      }`,
  }))
  optic.name='Signal · prismatic lens'
  return optic
}

// 圆锥只是限制绘制范围。沿观察射线取靠近灯轴的点，
// 横向按雾中光柱的半径渐隐，纵向随距离衰减。端面也使用相同的计算。
function shaft(){
  const hull=new T.CylinderGeometry(4.85,.91,57,40).translate(0,28.5,0).rotateZ(-Math.PI/2)
  const sweep=new T.Mesh(hull,new T.ShaderMaterial({
    transparent:true,depthWrite:false,side:T.BackSide,blending:T.AdditiveBlending,
    vertexShader:lampVertex,
    fragmentShader:`
      varying vec3 p, eye;
      void main(){
        vec3 ray=normalize(p-eye);
        float d=max(dot(ray.yz,ray.yz),.00001);
        float t=clamp(-dot(eye.yz,ray.yz)/d,0.,distance(p,eye));
        vec3 at=eye+ray*t;
        float radius=.91+.06912*clamp(at.x,0.,57.);
        float radial=length(at.yz)/radius;
        float column=exp(-2.8*radial*radial)*(1.-smoothstep(.53,.985,radial));
        float fade=smoothstep(.38,1.67,at.x)*(1.-smoothstep(32.,56.8,at.x));
        float light=.305*column*fade*exp(-.042*max(at.x,0.));
        gl_FragColor=vec4(1.,.715,.373,light);
      }`,
  }))
  sweep.name='Signal · beam in mist'
  return sweep
}

/** A salt-stained daymark occupies a spur beside the hospital.
 * The upper Fresnel lamp is a recorded signal and stays unlit until activation. */
export function signalHouse(scene:T.Scene) {
  const [x,y,z]=mounts.hospital_dock_signal, base=5.8
  const building=new T.Group()
  building.position.set(x,base,z)
  scene.add(building)
  const stonework=new Batch(89)
  const polar=(a:number,r:number,h:number):XYZ=>[Math.sin(a)*r,h,Math.cos(a)*r]
  function masonry(low:number,high:number,r1:number,r2:number,hex:number,n=12,rotate=0) {
    for (let i=0;i<n;i++) {
      const u=(i-.5)*tau/n+rotate, w=u+tau/n
      const c=shade(hex,.925+stonework.rng()*.094)
      const face:XYZ[]=[polar(u,r1,low),polar(w,r1,low),polar(w,r2,high),polar(u,r2,high)]
      stonework.face(face,[shade(c,.86),shade(c,.93),c,shade(c,1.055)])
      stonework.face([[0,high,0],face[3],face[2]],hex)
    }
  }
  masonry(-.96,.32,2.66,2.64,0x584f44)
  masonry(.32,.46,2.64,2.59,0x98876f)
  for (let i=0;i<6;i++) masonry(.46+i*.29,.75+i*.29,2.34-i*.027,2.32-i*.027,stone,12,i%2*.12)
  masonry(2.2,2.38,2.28,2.21,iron)
  masonry(2.38,2.61,2.21,2.04,0x9c8770)
  const radius=(h:number)=> 2.04-(h-2.61)*.066
  const courses:[number,number,number][]=[
    [2.61,4.52,chalk],[4.52,6.37,0x793624],[6.37,10.94,chalk],
  ]
  for (const [a,b,c] of courses) masonry(a,b,radius(a),radius(b),c)
  // Erosion clusters are tied to ledges and runoff, rather than uniform noise.
  for (let j=0;j<12;j++) {
    const theta=j*tau/12
    stonework.at(0,0,0,theta,()=>{
      const mark=(u:number,h:number):XYZ=>[u,h,Math.cos(Math.PI/12)*radius(h)+.009]
      for (let k=0;k<9;k++) {
        const h=[4.51,6.37,10.86][Math.floor(stonework.rng()*3)]
        const u=(stonework.rng()-.5)*.59, w=.017+stonework.rng()*.106
        const extent=stonework.rng()**2*(h>10 ? 1.86:.44)+.017
        const d=h===6.37 ? 0x643325:0xa3927e
        stonework.face([mark(u,h),mark(u+w*.07,h-extent),mark(u+w*.64,h-extent*.77),
          mark(u+w,h),mark(u+.02,h+.04)],shade(d,.83+stonework.rng()*.18))
      }
    })
  }
  masonry(10.94,11.34,1.56,1.84,0x655446)
  masonry(11.34,11.56,1.83,1.95,0x8e7659)
  masonry(11.56,11.75,2.19,2.19,iron,24)
  masonry(11.75,11.80,2.19,2.15,0x937555,24)
  masonry(11.8,12.5,1.22,1.18,copper)
  masonry(12.5,12.59,1.27,1.27,iron)
  masonry(12.59,12.68,.94,.98,0x886541,24)
  masonry(14.306,14.4,.96,.9,0x71573e,24)
  masonry(14.4,14.58,1.39,1.42,iron)
  masonry(14.58,15.5,1.47,.27,0x4a5b54)
  masonry(15.5,15.7,.34,.34,iron)
  masonry(15.7,16.06,.22,.18,0x746044)
  masonry(16.06,16.16,.32,.27,copper)
  stonework.tube([0,16.16,0],[0,17.39,0],.04,iron,.023,6)
  stonework.beam([-.66,16.83,0],[.64,16.83,0],.052,iron)
  stonework.face([[-.79,16.83,0],[-.38,16.962,0],[-.49,16.83,0],[-.38,16.72,0]],oxblood)
  for (let j=0;j<24;j++) {
    const u=j*tau/24,w=(j+1)*tau/24
    for (const a of [12.29,12.81]) stonework.tube(polar(u,2.09,a),polar(w,2.09,a),.023,iron,.024,5)
    for (const h of [13.05,13.95]) stonework.tube(polar(u,.961,h),polar(w,.961,h),.018,0x956f47,.018,6)
    if (j%2) continue
    stonework.tube(polar(u,2.09,11.75),polar(u,2.09,12.82),.033,iron)
    stonework.beam(polar(u,1.47,10.53),polar(u,2.01,11.63),.126,iron)
    stonework.beam(polar(u,1.16,12.56),polar(u,1.16,14.42),.079,iron)
    for(const h of [12.64,14.35]){
      stonework.tube(polar(u,1.16,h-.046),polar(u,1.16,h+.046),.069,0x8d6846,.061,8)
      stonework.beam(polar(u,1.16,h),polar(u,.92,h),.055,copper)
    }
    stonework.tube(polar(u,1.47,14.58),polar(u,.29,15.49),.026,0x414644,.017,5)
  }
  for (const [i,h] of [[0,3.66],[4,5.26],[8,7.68],[1,9.35],[6,9.35]]) {
    stonework.at(0,0,0,i*tau/12,()=>{
      const r=radius(h)*.964
      stonework.box(0,h,r+.024,.38,.92,.101,iron,-.066)
      stonework.box(0,h,r+.079,.263,.795,.056,0x63523b,-.066)
      stonework.box(0,h-.505,r+.113,.59,.108,.27,stone)
      stonework.box(0,h+.08,r+.117,.359,.038,.028,iron,-.066)
    })
  }
  stonework.box(0,1.33,2.29,1.28,2.31,.211,0x322e29)
  for (let k=-3;k<=3;k++) stonework.box(k*.151,1.36,2.411,.142,2.15,.058,0x474534)
  stonework.box(0,2.535,2.38,1.44,.16,.59,stone)
  stonework.box(.344,1.22,2.48,.1,.12,.14,0x997648)
  stonework.box(0,.181,2.57,1.57,.199,.36,0x9e917d)
  stonework.box(0,.061,2.83,1.66,.146,.24,0x706454)
  building.add(stonework.mesh('Hospital signal tower'))

  const optic=fresnelLens(), sweep=shaft()
  optic.position.set(x,y,z)
  optic.userData.keepMaterial=true
  const halo=new T.Sprite(new T.SpriteMaterial({map:glowDisc(),transparent:true,blending:T.AdditiveBlending,
    color:0xffc674,depthWrite:false,toneMapped:false}))
  halo.position.copy(optic.position)
  halo.scale.set(9.4,8.1,1)
  sweep.position.copy(optic.position)
  scene.add(halo,optic,sweep)
  return (frame:Frame)=>{
    const signal=frame.items.hospital_dock_signal
    const on=signal?.state.guidance_light===true
    halo.visible=sweep.visible=on
    optic.material.uniforms.power.value=on?1:0
    const turn=.66+.64*Math.sin(frame.time*1.21)
    optic.rotation.y=turn
    sweep.rotation.set(0,turn,-.181,'YXZ')
    halo.material.opacity=.315+.088*Math.sin(turn)
  }
}

export function birds(scene:T.Scene) {
  const flock=new T.Group()
  const wing=new T.BufferGeometry()
  wing.setAttribute('position',new T.Float32BufferAttribute([
    .09,.01,0, -.08,0,0, .132,.052,.39, -.062,.062,.34, -.212,.009,.67,
  ],3))
  wing.setIndex([0,1,3,0,3,2,2,3,4])
  wing.computeVertexNormals()
  const down=new T.MeshBasicMaterial({color:0x727274,side:T.DoubleSide})
  const body=new T.IcosahedronGeometry(.078,0).scale(2.13,.77,.81)
  const group=Array.from({length:17},(_,i)=>{
    const bird=new T.Mesh(body,down),l=new T.Mesh(wing,down),r=new T.Mesh(wing,down)
    r.scale.z=-1
    bird.add(l,r)
    bird.userData.noShadow=l.userData.noShadow=r.userData.noShadow=true
    flock.add(bird)
    return (t:number)=>{
      const harbor=i>=12
      const a=harbor ? (i-12)*.36+.192*t : .75*i+t*(.243+i*.002)
      const near=i<7
      const h=near?18.4:28
      const f=near?26:42
      if(harbor) {
        bird.position.set(-175+28*Math.cos(a),15.5+1.1*(i-12)+Math.sin(a*3)*1.48,14+18*Math.sin(a))
      } else {
        bird.position.set((near?74:-41)+f*Math.cos(a),h+i*.78+Math.sin(a*2)*1.7,(near?-8:-14)+f*.6*Math.sin(a))
      }
      bird.rotation.set(.13*Math.cos(a),Math.atan2(-.6*Math.cos(a),-Math.sin(a)),.111*Math.cos(2*a),'YXZ')
      l.rotation.x=.134+.577*Math.max(0,Math.sin(t*.81+i))*Math.sin(t*9+i)
      r.rotation.x=-l.rotation.x
    }
  })
  scene.add(flock)
  return (t:number)=>{for (const tick of group) tick(t)}
}
