import {
  BufferGeometry, DoubleSide, Float32BufferAttribute, Group, Mesh, ShaderMaterial,
  Vector4, type IUniform, type Vector3,
} from 'three'
import { hazeGLSL } from '../paint.ts'
import { tideGLSL } from './current.ts'
import { fieldGLSL } from './tideMaps.ts'

const history = /* glsl */ `
  uniform vec4 track[16]; // centre xz, velocity xz in display metres/second
  uniform vec4 vessel;
  uniform float seconds;
  uniform float power;
  uniform float level;
  varying vec3 spot;
  varying vec3 paint;
  varying float amount;
  ${tideGLSL}
  ${fieldGLSL}
  vec4 past(float age) {
    float k = min(14.9999,age*10.);
    int j = int(k);
    return mix(track[j],track[j+1],fract(k));
  }
  vec3 surface(vec2 p, float rise) {
    return vec3(p.x,head(p,level)+heightAt(p,seconds)+rise,p.y);
  }
`

const opacity = /* glsl */ `
  ${hazeGLSL}
  ${fieldGLSL}
  varying vec3 spot;
  varying vec3 paint;
  varying float amount;
  void main(){
    float d = length(spot-cameraPosition);
    float fade = saltAir(d,spot);
    float mask = smoothstep(-.11,.13,margin(spot.xz));
    vec2 froth = texture2D(eddies,spot.xz*.041).rg;
    float lift = smoothstep(.23,.56,froth.r+.15*(froth.g-.5));
    mask *= .19+.81*lift;
    vec3 hue = mix(paint,saltFog(normalize(spot-cameraPosition)),fade);
    gl_FragColor = vec4(saltLinear(hue),clamp(amount*mask*(1.-fade),0.,1.));
    #include <colorspace_fragment>
  }
`

function pass(name: string, geometry: BufferGeometry, inputs: Record<string,IUniform>, source: string) {
  const material = new ShaderMaterial({
    transparent:true,depthWrite:false,forceSinglePass:true,side:DoubleSide,
    uniforms:inputs,vertexShader:history+source,fragmentShader:opacity,
  })
  const mesh = new Mesh(geometry,material)
  mesh.name=name
  mesh.userData.keepMaterial=true
  mesh.frustumCulled=false
  return mesh
}

/** A translucent, tapering tongue of churned water follows the screw. */
function undertow(inputs: Record<string,IUniform>) {
  const vertices: number[] = [], faces: number[] = []
  for (let k=0;k<=60;k++) for (let i=0;i<=14;i++) {
    const id=vertices.length/3
    vertices.push(i/7-1,k/60,0)
    if (i && k) faces.push(id-16,id-15,id-1,id-15,id,id-1)
  }
  const geometry = new BufferGeometry()
  geometry.setIndex(faces)
  geometry.setAttribute('position',new Float32BufferAttribute(vertices,3))
  const mesh = pass('Prop wash',geometry,inputs,/* glsl */ `
    void main() {
      float age = position.y*1.5;
      vec4 at = past(age);
      float speed = length(at.zw);
      vec2 axis = speed>.01 ? at.zw/speed : vessel.zw;
      vec2 crosswise = vec2(-axis.y,axis.x);
      float swirl = sin(age*8.1-seconds*4.17);
      vec2 p = at.xy - 4.61*axis + crosswise*(position.x*(1.39+age*1.44)+swirl*.2);
      vec2 bubbles = texture2D(eddies,p*.013).gb;
      float turbulence = bubbles.x;
      float slip = abs(position.x+.19*(bubbles.y-.5));
      // 桨流由船尾分成两股，在中心留下深色水沟，向后消散。
      float seam = .23+.19*position.y+.16*(turbulence-.5);
      float roll = 1.-smoothstep(.045,.27,abs(slip-seam));
      float fold = smoothstep(.32,.74,turbulence)*roll;
      spot = surface(p,.022);
      amount = smoothstep(.1,6.,speed)*(1.-smoothstep(.04,1.,position.y))
          * (1.-smoothstep(.26,1.,slip))*(.47+.31*turbulence+.22*roll);
      paint = mix(vec3(.126,.285,.309),vec3(.36,.537,.502),turbulence);
      paint += vec3(.39,.352,.27)*fold;
      gl_Position = projectionMatrix*viewMatrix*vec4(spot,1.);
    }
  `)
  mesh.renderOrder=5
  return mesh
}

/** Long ribbons left by the shoulders. The open arcs below sit over these
 * darker, submerged ribbons, so the wake reads as a single shape at distance. */
function shoulders(inputs:Record<string,IUniform>) {
  const points:number[]=[],indices:number[]=[]
  for(const side of [-1,1]) for(let j=0;j<=72;j++) for(let k=0;k<5;k++) {
    const i=points.length/3
    points.push(k/2-1,j/72,side)
    if(j&&k)indices.push(i-6,i-5,i-1,i-1,i-5,i)
  }
  const geometry=new BufferGeometry()
  geometry.setIndex(indices)
  geometry.setAttribute('position',new Float32BufferAttribute(points,3))
  const mesh=pass('Shoulder wash',geometry,inputs,/* glsl */ `
    void main(){
      float age=position.y*1.36;
      vec4 at=past(age);
      float speed=length(at.zw);
      vec2 axis=speed>.01 ? at.zw/speed : vessel.zw;
      vec2 lateral=position.z*vec2(-axis.y,axis.x);
      float spread=1.65+min(speed*.135,3.74)*age;
      vec2 p=at.xy+lateral*spread;
      vec2 water=texture2D(eddies,p*.024).rg;
      float roll=sin(age*14.-2.8*seconds+position.z);
      float width=.25+age*.48+.63*water.x;
      p+=lateral*(position.x*width+.34*(water.y-.5)+roll*.09);
      spot=surface(p,.029);
      amount=smoothstep(.4,7.,speed)*smoothstep(.0,.13,age)
            *(1.-smoothstep(.15,1.,position.y))*(1.-abs(position.x));
      // 外侧卷起一道断续亮边，内侧透出水底的暗部。
      float rim=smoothstep(-.36,.32,position.x+.32*(water.x-.5));
      paint=mix(vec3(.11,.258,.295),vec3(.718,.786,.72),rim*(.55+.45*water.y));
      amount*=.63+.25*water.x;
      gl_Position=projectionMatrix*viewMatrix*vec4(spot,1.);
    }
  `)
  mesh.renderOrder=5
  return mesh
}

/** The drawing consists of open broken rings, long shoulder wakes, and solid
 * shards of spray. Every piece is evaluated at its own launch time. Moving
 * the playhead never retains particles from a different passage. */
function spindrift(inputs: Record<string,IUniform>) {
  const points: number[] = [], keys: number[] = [], motion: number[] = [], indices: number[] = []
  let state = 36852
  function random() {
    state = (Math.imul(214013,state)+2531011)>>>0
    return state/4294967296
  }
  function feature(kind:number,side:number) {
    const phase=random()
    const life = kind===3 ? .23+.48*random() : .83+.67*random()
    const along = kind===3 ? 2.16+2.24*random() : kind===2 ? -4.96+9.65*random()
      : kind===1 ? .42+2.74*random() : -4.56-random()*.65
    const spread = kind===0 ? random()*1.15 : kind===1 ? .14+random()*1.14 : .24*random()
    const expansion = kind===0 ? .48+random() : kind===1 ? 1.88+2.66*random()
      : kind===2 ? .33*random() : 1.06+2.4*random()
    const tint = .30+.69*random()
    const add = (x:number,z:number,y:number) => {
      points.push(x,y,z)
      keys.push(phase,life,kind,side)
      motion.push(along,spread,expansion,tint)
    }
    if (kind===3) {
      const r = .011+random()*.039, i=points.length/3
      add(-r,0,0); add(.71*r,-r,0); add(.56*r,.78*r,-.25*r); add(.84*r,.08*r,r*1.9)
      indices.push(i,i+2,i+1,i,i+1,i+3,i,i+3,i+2,i+1,i+2,i+3)
      return
    }
    const radius = (kind===2 ? .17 : kind===1 ? .32 : .415) * (.61+random())
    const aspect = kind===1 ? 1.78 : 1.56
    const start = random()*6.28, length = 1.33+random()*3.41
    const thickness = .22+random()*.55
    const count = Math.ceil(length*2.45)
    for (let j=0;j<=count;j++) {
      const i=points.length/3
      const angle = start+length*j/count
      const scale = radius*(.94+.12*random())*(.78+.36*j/count)
      const u = scale*aspect*Math.cos(angle), v=scale*Math.sin(angle)
      const width = Math.min(.87,thickness*Math.sin(Math.PI*j/count)*(.65+.55*random()))
      add(u,v,0); add(u*(1-width),v*(1-width),.006)
      if (j>0) indices.push(i-2,i-1,i,i-1,i+1,i)
    }
  }
  for (let i=0;i<863;i++) {
    feature(i<290 ? 0 : i<562 ? 1 : i<661 ? 2 : 3, (i&1) ? -1:1)
  }
  const geometry = new BufferGeometry()
  geometry.setAttribute('position',new Float32BufferAttribute(points,3))
  geometry.setAttribute('cycle',new Float32BufferAttribute(keys,4))
  geometry.setAttribute('source',new Float32BufferAttribute(motion,4))
  geometry.setIndex(indices)
  const mesh = pass('Peeling foam and flying spray',geometry,inputs,/* glsl */ `
    attribute vec4 cycle;
    attribute vec4 source;
    void main() {
      float phase = fract(seconds/cycle.y + cycle.x);
      float age = phase * cycle.y;
      bool idle = cycle.z == 2.;
      bool drop = cycle.z == 3.;
      vec4 at = past(age);
      float velocity = length(at.zw);
      vec2 axis = (idle || velocity<.01) ? vessel.zw : at.zw/velocity;
      vec2 center = idle ? vessel.xy : at.xy;
      float scale = drop ? 1. : .51+phase*.63;
      float x = source.x + position.x*scale;
      float y = .041 + position.y;
      float side = source.y + source.z*age + position.z*scale;
      if (cycle.z>0.) side += gunwale(source.x);
      if (drop) {
        x += velocity*age*.62;
        // For a droplet landing after T, initial vertical speed is gT/2.
        y += 4.905*age*(cycle.y-age);
      }
      vec2 p = center + axis*x + cycle.w*vec2(-axis.y,axis.x)*side;
      spot = surface(p,y);
      float force = idle ? .51-.37*power : smoothstep(.27,7.,velocity);
      amount = force * smoothstep(0.,.12,phase) * (1.-smoothstep(.46,1.,phase));
      amount *= (.44+.46*source.w) * (cycle.z==1. ? .69 : .88);
      paint = mix(vec3(.376,.505,.511),vec3(.857,.827,.712),source.w*.82);
      if (drop) {
        // 让细小的水滴在远景融入船舷浪，避免亚像素白点跳动。
        amount *= 1.-smoothstep(14.,36.,distance(cameraPosition,spot));
        paint += vec3(.066,.062,.053);
      }
      gl_Position = projectionMatrix*viewMatrix*vec4(spot,1.);
    }
  `)
  mesh.renderOrder=6
  return mesh
}

export function wash(water: Group, inputs: Record<string,IUniform>) {
  const samples = Array.from({length:16},()=>new Vector4())
  const data = {...inputs,track:{value:samples}}
  const plume = undertow(data), ridges = shoulders(data), rings = spindrift(data)
  water.add(plume,ridges,rings)
  return (trail: readonly Vector3[]) => {
    let moving = false
    for (let i=0;i<samples.length;i++) {
      const here = trail[i] ?? trail.at(-1)
      if (!here) { samples[i].set(0,0,0,0); continue }
      const t0 = Math.max(0,i-1), t1 = Math.min(trail.length-1,i+1)
      const p=trail[t0] ?? here, q=trail[t1] ?? here
      const rate = 10/Math.max(1,t1-t0)
      const vx=(p.x-q.x)*rate, vz=(p.z-q.z)*rate
      samples[i].set(here.x,here.z,vx,vz)
      moving ||= (vx*vx+vz*vz)>.01
    }
    plume.visible = ridges.visible = moving
    rings.visible = trail.length>0
  }
}
