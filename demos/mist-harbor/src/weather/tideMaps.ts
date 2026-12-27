import { DataTexture, DataUtils, HalfFloatType, LinearFilter, LinearMipmapLinearFilter,
  RedFormat, RepeatWrapping, RGBAFormat, RGFormat } from 'three'
import { site } from '../site.ts'
import { sill, westSill } from './current.ts'

// Nonuniform local sections of the launch at the waterline. The ends narrow
// quickly. A simple ellipse would put foam through the transom and fenders.
const sections = [
  [-5.069,.624],[-4.964,.947],[-4.771,1.161],[-4.516,1.304],[-4.067,1.424],
  [-3.4,1.573],[-2.91,1.629],[-2.447,1.673],[-1.227,1.699],[-.25,1.703],
  [.918,1.692],[1.825,1.64],[2.615,1.504],[3.378,1.315],[3.951,1.069],
  [4.529,.58],[4.831,.238],[4.937,.051],
]

function waterline() {
  const values = new Uint16Array(192)
  let j = 1
  for (let i = 0; i<values.length; ++i) {
    const x = -5.069+10.006*(i+.5)/values.length
    while (x>sections[j][0]) j++
    const [a,u] = sections[j-1], [b,v] = sections[j]
    values[i] = DataUtils.toHalfFloat(u+(v-u)*(x-a)/(b-a))
  }
  const t = new DataTexture(values,values.length,1,RedFormat,HalfFloatType)
  t.magFilter = t.minFilter = LinearFilter
  t.needsUpdate = true
  return t
}

const nx = 1024, nz = 384, pitch = .625
const left = -466, north = -130
// All headlands and the outlying skerries, with a margin into open water.
const broad = { nx:320, nz:236, pitch:4.5, left:-1135, north:-552 }

/** The shore lookup evaluates small quays and rocks only in their immediate
 * vicinity. Continue their distance out into the shallows before encoding the
 * atlas. Two sweeps remove any sharp tile boundary in an aerial view. */
function soundings(shore:(x:number,z:number)=>number, w:number,h:number,step:number,x0:number,z0:number) {
  const d=new Float32Array(w*h)
  for (let z=0;z<h;z++) for (let x=0;x<w;x++) {
    d[z*w+x] = shore(x0+step*(x+.5),z0+step*(z+.5))
  }
  for (const sign of [1,-1]) {
    for (let k=0;k<d.length;k++) {
      const i = sign>0 ? k : d.length-1-k
      if (d[i]<=step) continue
      const j = i-w*sign
      const a = i%w
      const forward = sign>0 ? a>0 : a<w-1
      const back = sign>0 ? a<w-1 : a>0
      if (forward) d[i]=Math.min(d[i],step+Math.max(0,d[i-sign]))
      if (j<0 || j>=d.length) continue
      d[i]=Math.min(d[i],step+Math.max(0,d[j]))
      if (forward) d[i]=Math.min(d[i],Math.SQRT2*step+Math.max(0,d[j-sign]))
      if (back) d[i]=Math.min(d[i],Math.SQRT2*step+Math.max(0,d[j+sign]))
    }
  }
  return d
}

function margins(shore: (x:number,z:number)=>number) {
  const packed = new Uint16Array(nx*nz*2)
  const open = DataUtils.toHalfFloat(16)
  const d = soundings(shore,nx,nz,pitch,left,north)
  for (let i=0; i<d.length; ++i) {
    packed[i*2] = DataUtils.toHalfFloat(d[i])
    packed[i*2+1] = open
  }
  // The fleet has fixed moorings. Stamp only the small neighbourhood of
  // each footprint. The rescue boat is excluded and evaluated every frame.
  for (const boat of site.boats) {
    if (boat.kind==='evac') continue
    const half = boat.length*.48, beam = boat.beam*.465
    const c=Math.cos(boat.yaw), s=Math.sin(boat.yaw)
    const cx=(boat.x-left)/pitch-.5, cz=(boat.z-north)/pitch-.5
    const r = (half+3.5)/pitch
    for (let row=Math.max(0,Math.floor(cz-r)); row<Math.min(nz,cz+r); row++) {
      for (let col=Math.max(0,Math.floor(cx-r)); col<Math.min(nx,cx+r); col++) {
        const x=(col-cx)*pitch, z=(row-cz)*pitch
        const along = x*c+z*s
        const side = Math.abs(-x*s+z*c)
        const taper = Math.max(0,(along/half-.44)/.56,(-.7-along/half)*.667)
        const d = Math.max(side-beam*(1-taper),Math.abs(along)-half)
        const i = 2*(row*nx+col)+1
        packed[i]=DataUtils.toHalfFloat(Math.min(DataUtils.fromHalfFloat(packed[i]),d))
      }
    }
  }
  const local = new DataTexture(packed,nx,nz,RGFormat,HalfFloatType)
  const {nx:w,nz:h,pitch:scale}=broad
  const field=Uint16Array.from(soundings(shore,w,h,scale,broad.left,broad.north),DataUtils.toHalfFloat)
  const chart=new DataTexture(field,w,h,RedFormat,HalfFloatType)
  for (const map of [chart,local]) {
    map.magFilter=map.minFilter=LinearFilter
    map.needsUpdate=true
  }
  return {local,chart}
}

export const fieldGLSL = /* glsl */ `
  uniform sampler2D depthField;
  uniform sampler2D chart;
  uniform sampler2D waterline;
  uniform sampler2D eddies;
  uniform vec2 gates;
  uniform float floodOpen;
  vec2 clearances(vec2 p) {
    vec2 uv = (p-vec2(${left}.,${north}.))/vec2(${nx*pitch}.,${nz*pitch}.);
    vec2 farUV = (p-vec2(${broad.left}.,${broad.north}.))/vec2(${broad.nx*broad.pitch}.,${broad.nz*broad.pitch}.);
    vec2 pair = texture2D(depthField,uv).rg;
    float limit = max(abs(uv.x-.5),abs(uv.y-.5));
    float d = mix(pair.r,texture2D(chart,farUV).r,smoothstep(.477,.5,limit));
    d = mix(d,185.,smoothstep(.47,.5,max(abs(farUV.x-.5),abs(farUV.y-.5))));
    // 闸板升离水面后，水色和倒影都应延续到下一段航道。
    // 先让泡沫离开闸板，再淡出贴岸的浅色，避免留下一道横穿航道的浅滩。
    if (abs(p.y)<7.84) {
      vec2 clearance = abs(p.x-vec2(${sill.toFixed(3)},${westSill.toFixed(3)}))-.14;
      clearance += 3.*smoothstep(.37,.65,gates);
      clearance = mix(min(clearance,vec2(d)),vec2(d),smoothstep(.48,.84,gates));
      d = min(clearance.x,clearance.y);
    }
    if (abs(p.x+26.)<6.) {
      float edge = abs(p.y+11.8)-.14+3.*smoothstep(.37,.65,floodOpen);
      d = mix(min(d,edge),d,smoothstep(.48,.84,floodOpen));
    }
    return vec2(d,pair.g);
  }
  float margin(vec2 p) { return clearances(p).x; }
  float gunwale(float x) {
    return texture2D(waterline,vec2((x+5.069)/10.006,.5)).r;
  }
`

export function tideMaps(shore:(x:number,z:number)=>number) {
  const {local,chart} = margins(shore)

  // A repeatable lattice of flow vectors. The shader samples these on the
  // metre scale and at two different bearings, with a soft cutoff at distance.
  const vectors = new Uint8Array(128*128*4)
  let state = 284277
  for (let i=0; i<vectors.length; i++) {
    state = (Math.imul(state,1664525)+1013904223)>>>0
    vectors[i]=state>>>24
  }
  const flow = new DataTexture(vectors,128,128,RGBAFormat)
  flow.wrapS=flow.wrapT=RepeatWrapping
  flow.magFilter=LinearFilter
  flow.minFilter=LinearMipmapLinearFilter
  flow.generateMipmaps=true
  flow.needsUpdate=true
  const hull = waterline()
  return {
    uniforms:{depthField:{value:local},chart:{value:chart},eddies:{value:flow},waterline:{value:hull}},
    dispose(){ local.dispose(); chart.dispose(); flow.dispose(); hull.dispose() },
  }
}
