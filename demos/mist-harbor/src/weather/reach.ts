import {
  BufferGeometry, Float32BufferAttribute, Group, Mesh, ShaderMaterial, UniformsLib,
  UniformsUtils, type IUniform,
} from 'three'
import { hazeGLSL } from '../paint.ts'
import { innerLevel } from '../atlas.ts'
import { halfJoint, sill, westSill, tideGLSL } from './current.ts'
import { fieldGLSL } from './tideMaps.ts'
import { washes, washUniforms, seaWash } from './gouache.ts'

// Allocate detail in metres around the waterway, with particularly fine
// rows at the mouth, the berths and the tide gauge. No cut edge at sea.
function line(stations:[number,number][]) {
  const result = [stations[0][0]]
  for (const [x,spacing] of stations.slice(1)) {
    const start = result[result.length-1]
    const count = Math.ceil((x-start)/spacing)
    for (let i=1; i<=count; ++i) result.push(start+(x-start)*i/count)
  }
  return result
}

function sheet() {
  const xs = line([[-4400,1],[-1160,330],[-484,28],[-430,4],[-98,1.85],[-62,1.07],
    [-24,.73],[westSill-halfJoint,.74],[westSill+halfJoint,.15],[2,.94],[22.7,.73],[sill-halfJoint,.69],[sill+halfJoint,.15],
    [52,.72],[88,.8],[156,1.5],[285,6],[562,33],[3200,330]])
  const zs = line([[-3400,1],[-540,330],[-131,23],[-39,1.89],[-7.82,.98],
    [7.82,.68],[18,.69],[40,.76],[96,1.43],[465,19],[3400,320]])
  // Keep the original contact grid on both sides of each tile. Offscreen
  // wave bands can be culled before displacement and the five wave sums.
  const tiles:BufferGeometry[]=[]
  function splits(line:number[],lo:number,hi:number) {
    const begin=line.indexOf(lo),end=line.indexOf(hi)
    const cuts=[0,begin]
    for(let i=begin+80;i<end-16;i+=80)cuts.push(i)
    cuts.push(end,line.length-1)
    return cuts.slice(1).map((stop,i)=>line.slice(cuts[i],stop+1))
  }
  const rows=splits(zs,-131,96)
  for (const x of splits(xs,-484,285)) for (const z of rows) {
    const verts=new Float32Array(x.length*z.length*3)
    const faces:number[]=[]
    for(let i=0;i<z.length;i++)for(let j=0;j<x.length;j++){
      const k=i*x.length+j
      verts[k*3]=x[j]
      verts[k*3+2]=z[i]
      const m=k-x.length
      if(i&&j)faces.push(m-1,k-1,m,m,k-1,k)
    }
    const g=new BufferGeometry()
    g.setAttribute('position',new Float32BufferAttribute(verts,3))
    g.setIndex(faces)
    g.computeBoundingSphere()
    g.boundingSphere!.radius+=2.4
    tiles.push(g)
  }
  return tiles
}

const vary = /* glsl */ `
  varying vec3 vWater;
  varying float vHead;
  varying vec4 vSea;
  varying vec4 vHarbor;
  varying vec4 vLock;
  uniform float level;
  uniform float seconds;
  ${tideGLSL}
`

const surface = /* glsl */ `
  #include <common>
  #include <shadowmap_pars_vertex>
  ${vary}
  uniform vec2 gates;
  uniform mat4 seaView;
  uniform mat4 harborView;
  uniform mat4 lockView;
  void main() {
    vec2 p = position.xz;
    vHead = head(p,level);
    vec2 offshore = max(abs(p+vec2(136.,9.))-vec2(294.,98.),vec2(0.));
    float wave = heightAt(p,seconds)*(1.-smoothstep(0.,135.,length(offshore)));
    vWater = vec3(p.x,vHead+wave,p.y);
    vSea = seaView * vec4(p.x,0.,p.y,1.);
    vHarbor = harborView * vec4(p.x,${innerLevel.toFixed(3)},p.y,1.);
    vLock = lockView * vec4(p.x,level,p.y,1.);
    vec4 worldPosition = vec4(vWater,1.);
    vec3 transformedNormal = mat3(viewMatrix)*vec3(0.,1.,0.);
    gl_Position = projectionMatrix*viewMatrix*worldPosition;
    #include <shadowmap_vertex>
  }
`

const pigment = /* glsl */ `
  ${washUniforms}
  #include <common>
  #include <packing>
  #include <bsdfs>
  #include <lights_pars_begin>
  #include <shadowmap_pars_fragment>
  #include <shadowmask_pars_fragment>
  ${vary}
  ${fieldGLSL}
  ${hazeGLSL}
  uniform vec4 vessel;
  uniform float power;
  uniform sampler2D seaMap;
  uniform sampler2D harborMap;
  uniform sampler2D lockMap;
  uniform float reflectSea;
  uniform float reflectHarbor;
  uniform float reflectLock;

  vec3 paint(sampler2D image, vec4 samplePoint, vec2 drift, vec3 air) {
    vec2 uv = .5+.5*samplePoint.xy/max(samplePoint.w,.0001)+drift;
    float limit = max(abs(uv.x-.5),abs(uv.y-.5));
    vec3 pigment = sRGBTransferOETF(texture2D(image,uv)).rgb;
    return mix(pigment,air,smoothstep(.48,.50,limit));
  }

  void main() {
    vec2 p = vWater.xz;
    float depth = length(vWater-cameraPosition);
    vec3 view = (vWater-cameraPosition)/max(.01,depth);
    vec3 haze = saltFog(view);
    vec2 obstacle = clearances(p);
    float bank = obstacle.x;
    float dip = max(0.,-view.y);
    float skyward = 1.-smoothstep(.022,.268,dip);
    float above = (.69*smoothstep(25.,81.,cameraPosition.y) + .31*smoothstep(151.,333.,cameraPosition.y))
                * smoothstep(.035,.39,-view.y);
    above=max(above,smoothstep(180.,333.,cameraPosition.y)*smoothstep(.41,.70,viewMatrix[1][2]));
    float shade = mix(getShadowMask()*(.46+.54*cloudLight(vWater)),1.,above);

    // Broad strokes break up a reflected shape; narrow cuts illuminate
    // only a few crests. Keep all wavelengths fixed in marine coordinates.
    vec2 flow = vec2(.29,.14)*seconds;
    vec4 tide = texture2D(eddies,(p*.079-flow*.17)/128.);
    vec2 bend = (tide.gb-.5)*.87;
    vec4 swell = texture2D(eddies,(mat2(.31,.24,-.087,.27)*p + bend - flow*.48)/128.);
    vec4 chops = texture2D(eddies,(mat2(1.51,.47,-.32,2.58)*p + 1.76*bend
                                + vec2(.41,-.52)*seconds)/128.);
    vec2 curl = bend + .47*(swell.br-.5) + .072*(chops.ga-.5);
    vec4 a = texture2D(eddies,(p*vec2(1.08,.194)+curl-flow*.94)/128.);
    vec4 b = texture2D(eddies,(p*vec2(.193,1.134)+curl-flow*.58)/128.);
    vec4 blades = mix(a,b,smoothstep(.28,.81,abs(view.z)));
    // 一像素跨过多道波纹时，保留大块明暗，淡出细碎亮线。俯视近水与
    // 贴水远眺的透视缩短不同，因此按实际像素覆盖范围过滤。
    vec2 span = fwidth(p);
    float footprint = max(span.x,span.y);
    float detail = 1.-smoothstep(.09,.67,footprint);
    float broad = 1.-smoothstep(.42,2.6,footprint);
    float crest = blades.r*.87 + .13*blades.g + .31*(swell.g-.5) + .064*(chops.g-.5);
    float edge = clamp(.65*fwidth(crest),.004,.15);
    float cut = mix(.5,smoothstep(.482-edge,.495+edge,crest),broad);
    float light = smoothstep(.77-edge,.783+edge,crest+.15*(chops.r-.5))*detail;

    // Place a narrow dark contact line at the actual stem and transom. Keep
    // the reflected colour attached to the hull even on the outside of a turn.
    vec2 axis = vessel.zw;
    vec2 local = mat2(axis.x,-axis.y,axis.y,axis.x)*(p-vessel.xy);
    float side = abs(local.y)-gunwale(local.x);
    float keel = max(side,max(local.x-4.937,-5.069-local.x));
    float hull = min(keel,obstacle.y);
    float contact = min(hull,bank);
    // The small sideways offsets keep posts and sailcloth legible. Each
    // cut changes the vertical reflection enough to split a roofline.
    float size = (.14+.86*smoothstep(0.,2.7,contact))
               * (1.-.81*smoothstep(8.,88.,depth));
    vec2 wobble = .61*(blades.ba-.5)+.29*(swell.rb-.5)+.066*(chops.ba-.5)*detail;
    vec2 broken = size * (wobble*vec2(.044,.107) + vec2(.011,-.029)*(cut-.5));
    vec3 mirror = haze;
    if (abs(vHead-${innerLevel.toFixed(3)})<.01) {
      if (reflectHarbor>.5) mirror = paint(harborMap,vHarbor,broken,haze);
    } else if (vHead>.01) {
      if (reflectLock>.5) mirror = paint(lockMap,vLock,broken,haze);
    } else if (reflectSea>.5) {
      mirror = paint(seaMap,vSea,broken,haze);
    }

    // Pigment rather than a dielectric highlight. The darkest water runs
    // below the camera. Bright openings between rooflines survive only on
    // selected wave faces. Occluding a window also occludes its reflection.
    float sunPath = max(0.,dot(normalize(saltSun.xz),view.xz/max(.001,length(view.xz))));
    float facing = pow(sunPath,9.);
    // Paint the light in depth bands as in the still studies. Use direction
    // instead of screen y so a tilted or free camera never rotates the sea.
    vec3 body = mix(vec3(.137,.175,.19),vec3(.213,.316,.333),skyward);
    float grazing = (1.-smoothstep(.0,.116,dip)) * (1.-above);
    body = mix(body,mix(vec3(.408,.53,.555),vec3(.489,.581,.587),facing),grazing);
    // 风带中亮面连成长笔触，背风面保持较深的灰蓝。低频起伏与
    // 倒影共用潮纹，遮阴和靠墙处收窄亮面。
    float wind = smoothstep(.26,.74,tide.a+.33*(swell.r-.5));
    float facet = smoothstep(.29,.69,crest+.15*(swell.r-.5));
    float fetch = smoothstep(.12,3.7,contact)*(.53+.47*shade);
    body += vec3(.051,.073,.082)*(wind-.5);
    body += vec3(.036,.059,.063)*(facet-.5)*broad*(.34+.66*fetch);
    body += vec3(.046,.084,.088)*wind*cut*fetch;
    // From the cliffs or an aerial view more of the bottom shows through.
    // Distance from the wet bank approximates a shallow shelf, with softer
    // pools between shelves. This display field never changes navigation.
    if (cameraPosition.y>25.) {
      float shoal = max(bank,0.);
      vec4 kelp = texture2D(eddies,p/2680.);
      vec4 rip = texture2D(eddies,p/5200.+(kelp.xy-.5)*.016);
      float relief = (kelp.a-.5)*.019 + (rip.r-.5)*.049;
      float channel = exp(-.035*shoal*(.75+.57*kelp.b));
      vec3 blueGreen = mix(vec3(.029,.141,.202),vec3(.102,.294,.331),channel);
      blueGreen += vec3(.065,.084,.071)*(1.-smoothstep(0.,10.2,max(shoal+relief*99.,0.)));
      body = mix(body,blueGreen + relief*vec3(.51,.92,.91),above);
    }
    body *= .85+.15*shade;
    float shadow = 1.-smoothstep(.27,.55,mirror.g);
    float still = 1.-smoothstep(3.,19.,contact);
    float pigment = smoothstep(.066,.24,max(mirror.r,mirror.b)-mirror.g);
    float reflectivity = .073+.116*skyward+.145*still+.263*shadow+.254*pigment;
    reflectivity *= (.74+.26*cut)*(1.-above);
    vec3 tint = mirror*mix(vec3(.675,.72,.713),vec3(.864,.921,.935),shadow);
    vec3 color = mix(body,tint,reflectivity);
    // Silver breaks follow the same cloud gaps and occluders as the shore.
    float silk = pow(sunPath,73.)*smoothstep(.41,.77,mirror.g)*(1.-above)*shade;
    float pathDepth = 1.-smoothstep(.072,.26,abs(dip-normalize(saltSun).y));
    float glints = smoothstep(.53-edge,.66+edge,chops.b+.44*(blades.a-.5))*detail;
    color += vec3(.78,.776,.68)*silk*pathDepth*(.74*light*glints+.103*cut);
    float silver = smoothstep(.748-edge,.763+edge,crest+.14*(chops.a-.5));
    float glimmer = smoothstep(.60,.83,swell.a+.18*(blades.a-.5));
    color += vec3(.113,.134,.125)*light*(.23+.77*shade)*(1.-above);
    color += vec3(.34,.329,.258)*silver*glints*glimmer*shade*(1.-above)*(.27+.73*skyward);
    // A desaturated jade shelf underneath the slim chalk line. Leave a
    // darker core where an overhanging hull or rock cuts off the light.
    float shelf = (1.-smoothstep(.26,6.+6.4*tide.x,bank))*(1.-above);
    vec3 shallows = mix(vec3(.168,.312,.314),vec3(.318,.532,.492),.69*tide.a+.31*facing);
    color += (shallows-color)*shelf*(.17+.44*shade)*(1.-.67*shadow);
    color *= .60+.4*smoothstep(-.08,.76,bank);
    color *= .43+.57*smoothstep(.0,1.08,hull);
    ${seaWash}

    // 沿倒影保留屋顶、船灯和木舷的暖色。水粉罩染之后才落这层颜色，
    // 让反射的形状随浪切开，且不在被遮挡的水域添光。
    float amber = smoothstep(.046,.25,mirror.r-mirror.b)*smoothstep(.22,.68,mirror.r);
    color = mix(color,mirror*vec3(.91,.84,.73),
      amber*(.17+.25*cut)*(.48+.52*still)*broad*(1.-above));

    // Broken bands of foam underneath the rock lips, small eddies beside
    // the stationary launch, and a sheet peeling away from its moving bow.
    float rim = bank + .16*(chops.b-.5) + .43*(swell.g-.5)+.32*(blades.b-.5);
    float cuff = smoothstep(.47,.63,chops.a+.35*(swell.a-.5));
    float bleed = clamp(.5*fwidth(bank),.02,.36);
    float shore = (1.-smoothstep(.05,.22+bleed,rim)) * smoothstep(-.23,-.06,bank)
                * (.16+.84*smoothstep(.36,.72,swell.a));
    shore += (1.-smoothstep(.02,.082+bleed,abs(rim-.37-.42*swell.a))) * cut*.44;
    // Timber fingers in the enclosed harbour stand above the water. Let
    // quiet patches of the tide line disappear between their support piles.
    float sheltered = (1.-smoothstep(196.,227.,abs(p.x+238.)))
                    * (1.-smoothstep(71.,90.,abs(p.y)));
    float gaps = smoothstep(.29,.72,swell.b+.31*(chops.g-.5));
    shore *= (.62+.38*smoothstep(.25,.7,blades.g))*mix(1.,.05+.56*gaps,sheltered);
    float skin = hull + .56*(chops.r-.5)+.16*(blades.b-.5);
    float lace = (1.-smoothstep(.094,.15,abs(skin-.115)))*cuff;
    float split = abs(skin - .12 - .205*max(0.,3.65-local.x));
    float bow = (1.-smoothstep(.16,.29,split))*smoothstep(-4.9,.3,local.x)
              * (1.-smoothstep(4.5,5.16,local.x))*power;
    float wave = .304+.14*sin(dot(p,vec2(1.8,2.7))-seconds*2.18)+.29*(blades.a-.5);
    float edgeFoam = (1.-smoothstep(.028,.118,abs(hull-wave)))*smoothstep(.38,.7,chops.g+.24*(swell.b-.5));
    float foam = max(.68*shore*broad,max(.53*edgeFoam,max(lace*(.45+.25*power*step(keel,hull)),bow*(.09+.63*cut)))*detail);
    vec3 cream = mix(vec3(.509,.584,.586),vec3(.809,.805,.742),.68*shade+.29*facing);
    color = mix(color,cream,clamp(foam,0.,1.));
    float fog = saltAir(depth,vWater);
    float distanceFade = mix(.53,1.,smoothstep(.59,.98,fog));
    color = mix(color,haze,fog*mix(distanceFade,.28,above));
    gl_FragColor = vec4(saltLinear(max(color,vec3(0.))),1.);
    #include <colorspace_fragment>
  }
`

export function reach(uniforms: Record<string,IUniform>) {
  const material = new ShaderMaterial({
    lights:true,
    uniforms:{...UniformsUtils.clone(UniformsLib.lights),...uniforms,...washes()},
    vertexShader:surface,fragmentShader:pigment,
  })
  const water=new Group()
  water.name='East cut and open sea'
  for(const tile of sheet()){
    const mesh=new Mesh(tile,material)
    mesh.userData.keepMaterial=true
    mesh.receiveShadow=true
    mesh.renderOrder=87
    water.add(mesh)
  }
  return water
}
