import * as T from 'three'
import type { XYZ } from './atlas.ts'
import { footprint, streetShade } from './weather/occlusion.ts'
import { roomGLSL } from './weather/interior.ts'
import { streetBounce,panels,bounceGLSL } from './weather/bounce.ts'
import { lightMode } from './weather/lightMode.ts'
import { layColour, prime, strokePosition, study, washes, washUniforms } from './weather/gouache.ts'

/** The shadow camera, the sun in the sky and its reflection share a bearing. */
export const sunDirection = new T.Vector3(-.89,.434,-.267).normalize()

/** All passes use the same marine air, including the virtual eye below the sea. */
export const hazeGLSL = `
const vec3 saltSun = vec3(${sunDirection.toArray().join(',')});
vec3 saltFog(vec3 viewDir) {
  float forward = pow(max(0.,dot(saltSun,viewDir)),8.);
  return mix(vec3(.671,.728,.735),vec3(.863,.861,.816),forward);
}
// Mean density along the segment through an exponential height profile.
// Use the lower endpoint as origin to keep steep downward rays finite.
float layerMean(float bottom,float span,float falloff) {
  float t = max(.0005,span*falloff);
  return exp(-bottom*falloff)*(1.-exp(-t))/t;
}
float saltAir(float d,vec3 place) {
  float eye=abs(cameraPosition.y), end=max(0.,place.y);
  float bottom=min(eye,end), span=abs(eye-end);
  float marine=layerMean(bottom,span,.121);
  float air=layerMean(bottom,span,.0095);
  // Protect the inside of the crescent quay and the lock approach. Allow
  // the low bank to build in the exposed reach beyond the headlands.
  vec2 basin=(place.xz+vec2(210.,3.))/vec2(223.,118.);
  float exposed=smoothstep(.72,1.24,length(basin));
  float distanceInAir=max(0.,d-15.);
  float thickening=smoothstep(99.,346.,distanceInAir);
  float tau=distanceInAir*(air*(.00107+.00186*thickening)
    +marine*(.00156+.00238*exposed+.00311*thickening));
  tau*=1.-.62*smoothstep(80.,490.,eye)*smoothstep(.21,.78,span/max(.1,d));
  return 1.-exp(-tau);
}
// Broad cloud shadows projected down the same sunlight rays on land and sea.
float cloudLight(vec3 p) {
  vec2 uv=p.xz-p.y*saltSun.xz/saltSun.y;
  float veil=sin(dot(uv,vec2(.022,.032)))+.61*sin(dot(uv,vec2(.047,-.012))+.9)
            +.28*sin(dot(uv,vec2(.057,.074)));
  return smoothstep(-.68,.57,veil);
}
vec3 saltLinear(vec3 value) {
  return mix(pow((value+.055)/1.055,vec3(2.4)),value/12.92,lessThanEqual(value,vec3(.04045)));
}
`

function finish(material: T.MeshLambertMaterial, vertexGlow: boolean) {
  material.fog = false
  material.side = T.DoubleSide
  material.customProgramCacheKey = () => vertexGlow ? 'salt/lamplight' : 'salt/paint'
  material.onBeforeCompile = program => {
    const vary = 'varying vec3 vHarbor; varying float vLamp;'+strokePosition
    program.vertexShader = (vertexGlow ? 'attribute float glow; ' : '') + vary + '\n' +
      program.vertexShader.replace('#include <project_vertex>',`
        #include <project_vertex>
        vec4 saltPosition = vec4(transformed,1.);
        #ifdef USE_INSTANCING
          saltPosition = instanceMatrix*saltPosition;
        #endif
        vHarbor = (modelMatrix * saltPosition).xyz;
        ${prime}
        vLamp = ${vertexGlow ? 'glow' : '0.'};
      `)
    program.uniforms.streetShade={value:streetShade()}
    program.uniforms.streetIrradiance={value:streetBounce()}
    program.uniforms.roomRadiance={value:panels}
    program.uniforms.bounceGain=lightMode.bounce
    if(study)Object.assign(program.uniforms,washes(),{groundWash:{value:!!material.userData.groundWash}})
    const contacts=material.userData.occupants??[new T.Vector3(0,-100,0)]
    program.uniforms.occupants={value:contacts}
    const count='#define OCCUPANT_COUNT '+contacts.length+'\n'
    // Three supplies these geometry flags to the vertex stage only.
    const brushFlags=study?(program.instancing?'#define PAINT_CANOPY\n':program.skinning?'#define PAINT_COSTUME\n':''):''
    program.fragmentShader = count + brushFlags + vary + washUniforms + '\nuniform sampler2D streetShade;\n' + hazeGLSL + bounceGLSL + roomGLSL + program.fragmentShader
      .replace('#include <shadowmap_pars_fragment>',`
        #include <shadowmap_pars_fragment>
        #include <shadowmask_pars_fragment>
      `)
      .replace('#include <opaque_fragment>',`
        // Let large painted faces carry both the light and their age.
        // No highlight is painted along every edge of a building.
        vec3 outward = inverseTransformDirection(normal,viewMatrix);
        float incident = dot(outward,saltSun);
        float cloud=cloudLight(vHarbor);
        float daylight=smoothstep(-.16,.60,incident);
        float sun=(.39*daylight+.61*smoothstep(.056,.167,incident))*getShadowMask()*(.25+.75*cloud);
        float upper=smoothstep(-.67,.91,outward.y);
        vec3 pigment = sRGBTransferOETF(vec4(diffuseColor.rgb,1.)).rgb;
        float distanceToEye = length(vHarbor-cameraPosition);
        vec3 dir = (vHarbor-cameraPosition)/max(.01,distanceToEye);
        vec3 fill=mix(vec3(.399,.415,.474),vec3(.747,.799,.845),upper);
        fill+=smoothstep(.48,.91,pigment.r)*vec3(.126,.108,.087);
        vec2 streetUV=(vHarbor.xz+vec2(800.,224.))/vec2(896.,512.);
        vec2 wall=texture2D(streetShade,streetUV).rg;
        float occlusion=wall.r*(1.-smoothstep(.02,2.8,abs(vHarbor.y-wall.g*85.)));
        fill*=1.-.37*occlusion;
        vec3 lit=pigment*(fill+sun*vec3(.535,.461,.329));
        // Broad wind-weathered pigment, anchored to the surface in world
        // space. Restrict the chalk streaks to architectural faces.
        #if !defined(USE_SKINNING) && !defined(USE_INSTANCING)
          vec2 uv=vec2(vHarbor.x+.73*vHarbor.z,vHarbor.y+.04*vHarbor.z);
          float grain=sin(dot(uv,vec2(1.42,2.13)))+.7*sin(dot(uv,vec2(2.91,-.94)));
          grain+=.48*sin(dot(uv,vec2(.91,7.35))+.57*grain);
          float streak=sin(uv.y*42.+.76*grain+uv.x*1.8)+.81*sin(uv.x*8.+.45*grain);
          float wear=(.022*grain+.033*(smoothstep(.89,1.21,streak)-.21))*
            (1.-smoothstep(8.,68.,distanceToEye))*(1.-abs(outward.y));
          lit*=1.+wear;
        #endif
        float glancing=pow(1.-clamp(dot(-dir,outward),0.,1.),4.);
        lit+=vec3(.098,.091,.064)*sun*glancing;
        lit+=vec3(.019,.031,.036)*(1.-abs(outward.y));
        ${layColour}
        #ifdef USE_INSTANCING
        float interior=0.;
        #else
        float interior;
        lit=cabinLight(vHarbor,outward,pigment,lit,interior);
        #endif
        // Roll the brightest limewash back towards ivory without clipping
        // the colour differences between adjacent sunlit walls.
        vec3 excess=max(vec3(0.),lit-.774);
        lit=lit-excess+excess/(1.+3.75*excess);
        float wet=1.-smoothstep(.15,1.06,vHarbor.y);
        lit*=mix(vec3(1.),vec3(.62,.70,.72),wet);
        float fade=saltAir(distanceToEye,vHarbor);
        // Cool half-tones separate the first ridge from the distant sky.
        vec3 haze=mix(vec3(.334,.436,.477),saltFog(dir),smoothstep(.085,.91,fade));
        lit=mix(lit,haze,fade);
        // Negative codes mark the original outer face of a glass pane.
        // The reverse face sees the sky, not the exterior night reflection.
        float emission=vLamp<0.?-vLamp-1.:vLamp;
        vec3 lamp = totalEmissiveRadiance + emission*diffuseColor.rgb;
        if(vLamp<0. && !gl_FrontFacing && interior>.035){
          float sky=.67*smoothstep(.13,.51,pigment.g)+.33*smoothstep(.3,.86,pigment.r);
          lit=mix(vec3(.427,.555,.591),vec3(.755,.828,.843),sky);
          lamp=vec3(0.);
        }
        vec3 radiance=saltLinear(max(lit,vec3(0.)));
        if(bounceGain>0. && fade<.89){
          vec4 field=texture2D(streetIrradiance,streetUV);
          float street=1.-smoothstep(3.,11.,abs(vHarbor.y-field.a*85.));
          vec3 road=field.rgb*.43*street+.037*vec3(.8,.77,.69)*(1.-upper);
          vec3 bounce=road;
          if(interior>.0)bounce=mix(road,indirectRoom(vHarbor,outward)*.81,interior);
          float skyLoss=min(.24,dot(field.rgb,vec3(.29,.39,.21)))*street*(1.-interior);
          float weight=bounceGain*(1.-smoothstep(.10,.89,fade))*(1.-.68*sun);
          float scatter=(1.-smoothstep(.1,.52,abs(vLamp)))*(1.-.59*smoothstep(.22,.70,max(radiance.r,radiance.g)));
          radiance+=weight*scatter*(bounce*diffuseColor.rgb-radiance*skyLoss);
        }
        outgoingLight = radiance + lamp * pow(max(0.,1.-fade),1.55);
        if (opacity<.999) {
          vec2 pixel = floor(gl_FragCoord.xy);
          float mask = fract(52.982 * fract(dot(pixel,vec2(.06711056,.00583715))));
          if (mask>=opacity) discard;
        }
        #include <opaque_fragment>
      `)
  }
  return material
}

/** Make the same palette work on vertex-painted GLBs, skinning, land and props.
 * Transparent glass, atmospheric meshes and other authored shaders opt out. */
export function paintScene(scene: T.Object3D,occupants:T.Vector3[]) {
  const cached = new Map<T.Material,T.Material>()
  scene.traverse(o => {
    if (!(o instanceof T.Mesh) || o.userData.keepMaterial) return
    const convert = (m: T.Material) => {
      if (m.userData.salt || m instanceof T.ShaderMaterial || m.transparent) return m
      const old = m as T.MeshStandardMaterial
      if (cached.has(m)) return cached.get(m)!
      const mat = finish(new T.MeshLambertMaterial({
        color:old.color ?? 0xffffff, vertexColors:!!o.geometry.getAttribute('color'),
        emissive: old.emissive ?? 0, emissiveIntensity:old.emissiveIntensity ?? 1,
      }), !!o.geometry.attributes.glow)
      mat.userData.salt=true
      mat.name=m.name
      cached.set(m,mat)
      return mat
    }
    o.material = Array.isArray(o.material) ? o.material.map(convert) : convert(o.material)
    for(const m of Array.isArray(o.material)?o.material:[o.material])if(m.userData.salt)m.userData.occupants=occupants
    if (!o.userData.noShadow) o.castShadow = o.receiveShadow = true
  })
}

export function setOpacity(mesh: T.Mesh, value:number) {
  // The colour pass clips the near wall. The depth pass always keeps
  // the full building, including the roof, in the sun's shadow map.
  value=value<.008?0:value
  if (Array.isArray(mesh.material)) for (const m of mesh.material) m.opacity=value
  else mesh.material.opacity=value
  for(const child of mesh.children)if(child instanceof T.Mesh)setOpacity(child,value)
}

const v = new T.Vector3(), n = new T.Vector3()
const cache = new Map<number,T.Color>()
function color(hex:number) {
  let c = cache.get(hex)
  if (!c) {
    c = new T.Color(hex)
    cache.set(hex,c)
  }
  return c
}
export function shade(hex:number, factor:number) {
  const c = (channel:number) => Math.min(255,Math.max(0,Math.round((channel & 255)*factor)))
  return c(hex>>16)*0x10000+c(hex>>8)*0x100+c(hex)
}
const block = new T.BoxGeometry()
const up = new T.Vector3(0,1,0)
const identity = new T.Matrix4()
const barrels = new Map<number,T.CylinderGeometry>()
const q = new T.Quaternion(), e = new T.Euler()
const local = new T.Matrix4(), product = new T.Matrix4(), normal = new T.Matrix3()

/** Geometry is batched per place / moving part. Flat normals and per-corner
 * pigments preserve the silhouette on the skyline without a cartoon outline. */
export class Batch {
  private positions:number[] = []
  private normals:number[] = []
  private colors:number[] = []
  private glow:number[] = []
  private index:number[] = []
  private matrix=identity
  private seed = 3417
  constructor(seed = 3417) { this.seed=seed }
  get cursor(){return this.positions.length}
  localFrame(){return this.matrix.clone()}
  // Bend the normals within one crown towards a common rounded shell.
  // Keep the winding of each double-sided leaf for back-face lighting.
  softenCrown(start:number,center:XYZ,strength:number) {
    const origin=new T.Vector3(...center).applyMatrix4(this.matrix)
    for(let i=start;i<this.positions.length;i+=3){
      v.fromArray(this.positions,i).sub(origin)
      v.y*=1.42
      v.normalize()
      n.fromArray(this.normals,i)
      if(n.dot(v)<0)v.negate()
      n.lerp(v,strength).normalize().toArray(this.normals,i)
    }
  }
  rng() { this.seed=(Math.imul(1664525,this.seed)+1013904223)>>>0; return this.seed/4294967296 }
  contact(radius:number,x=0,z=0) {
    const foot=v.set(x,0,z).applyMatrix4(this.matrix)
    footprint(foot.x,foot.y,foot.z,radius)
  }
  at(x:number,y:number,z:number,yaw:number,fn:()=>void) {
    const original=this.matrix
    this.matrix=new T.Matrix4().makeRotationY(yaw).setPosition(x,y,z).premultiply(original)
    try { fn() } finally { this.matrix=original }
  }
  private vertex(p:T.Vector3,dir:T.Vector3,hex:number,level:number,light:number) {
    const c=color(hex)
    this.positions.push(p.x,p.y,p.z)
    this.normals.push(dir.x,dir.y,dir.z)
    this.colors.push(c.r*level,c.g*level,c.b*level)
    this.glow.push(light)
  }
  face(points:XYZ[],hex:number|number[],glow=0) {
    if (points.length<3) return
    const i=this.glow.length
    const p=new T.Vector3(...points[0]), a=new T.Vector3(...points[1]).sub(p)
    n.set(...points[2]).sub(p).crossVectors(a,n).transformDirection(this.matrix)
    for (let j=0;j<points.length;j++) {
      const c=typeof hex==='number' ? hex : hex[j % hex.length]
      this.vertex(v.set(...points[j]).applyMatrix4(this.matrix),n,c,1,glow)
      if (j>=2) this.index.push(i,i+j-1,i+j)
    }
  }
  private stamp(geometry:T.BufferGeometry, transform:T.Matrix4, hex:number, glow:number) {
    const {position,normal:ns}=geometry.attributes
    product.multiplyMatrices(this.matrix,transform)
    normal.getNormalMatrix(product)
    const index=this.glow.length, tint=.964+.072*this.rng()
    for (let i=0;i<position.count;i++) {
      v.fromBufferAttribute(position,i).applyMatrix4(product)
      n.fromBufferAttribute(ns,i).applyNormalMatrix(normal)
      const value=glow>0 ? 1 : tint*(.987+.097*position.getY(i))
      this.vertex(v,n,hex,value,glow)
    }
    const sequence=geometry.index!
    for (let i=0;i<sequence.count;i++) this.index.push(index+sequence.getX(i))
  }
  box(x:number,y:number,z:number,w:number,h:number,d:number,hex:number,rx=0,ry=0,rz=0,glow=0) {
    local.makeRotationFromEuler(e.set(rx,ry,rz)).scale(v.set(w,h,d)).setPosition(x,y,z)
    this.stamp(block,local,hex,glow)
  }
  private span(a:XYZ,b:XYZ,r:number,geometry:T.BufferGeometry,hex:number,glow:number) {
    v.set(b[0]-a[0],b[1]-a[1],b[2]-a[2])
    const length=v.length()
    if (length<1e-6 || !r) return
    q.setFromUnitVectors(up,v.normalize())
    local.makeRotationFromQuaternion(q).scale(v.set(r,length,r))
      .setPosition((a[0]+b[0])/2,(a[1]+b[1])/2,(a[2]+b[2])/2)
    this.stamp(geometry,local,hex,glow)
  }
  tube(a:XYZ,b:XYZ,r:number,hex:number,rEnd=r,sides=8,glow=0) {
    if (r<=0) {
      if (rEnd>0) this.tube(b,a,rEnd,hex,0,sides,glow)
      return
    }
    const ratio=Math.max(0,rEnd/r), key=sides+Math.round(ratio*10000)*128
    let piece=barrels.get(key)
    if (!piece) {
      piece=new T.CylinderGeometry(ratio,1,1,sides)
      barrels.set(key,piece)
    }
    this.span(a,b,r,piece,hex,glow)
  }
  beam(a:XYZ,b:XYZ,width:number,hex:number,kind:'bar'|'pipe'|'taper'='bar') {
    if (kind==='bar') this.span(a,b,width,block,hex,0)
    else this.tube(a,b,width*.5,hex,width*(kind==='taper' ? .26 : .5))
  }
  mesh(name:string) {
    const geom=new T.BufferGeometry()
    geom.setIndex(this.index)
    geom.setAttribute('position',new T.Float32BufferAttribute(this.positions,3))
    // Flat unit normals fit exactly enough in signed normalized shorts.
    // Half colour storage preserves dark pigments and overbright repairs.
    const normals=new Int16Array(this.normals.length)
    const colors=new Uint16Array(this.colors.length)
    for(let i=0;i<normals.length;i++){
      normals[i]=Math.round(this.normals[i]*32767)
      colors[i]=T.DataUtils.toHalfFloat(this.colors[i])
    }
    geom.setAttribute('normal',new T.BufferAttribute(normals,3,true))
    geom.setAttribute('color',new T.Float16BufferAttribute(colors,3))
    geom.setAttribute('glow',new T.Float32BufferAttribute(this.glow,1))
    geom.computeBoundingSphere()
    return paintedMesh(name,geom)
  }
}

export function paintedMesh(name:string,geom:T.BufferGeometry) {
  const mat=finish(new T.MeshLambertMaterial({vertexColors:true}),true)
  mat.userData.salt=true
  const mesh=new T.Mesh(geom,mat)
  mesh.name=name
  mesh.castShadow=mesh.receiveShadow=true
  return mesh
}
