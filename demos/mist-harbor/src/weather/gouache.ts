import { CanvasTexture, RepeatWrapping, type IUniform } from 'three'

// The standalone edition opens in gouache. P compares the same live scene.
export const study = new URLSearchParams(globalThis.location?.search).get('study')!=='base'
export const gouache = {value:1}
let paper:CanvasTexture|undefined

// Bake a seamless sheet of overlapping flat-brush marks once. The three
// channels carry separate variations in value, hue and broken bristle tips.
function dryBrush(){
  const tile=document.createElement('canvas')
  const size=tile.width=tile.height=512
  const ctx=tile.getContext('2d')!
  let seed=173
  const rand=()=>((seed=Math.imul(seed,1664525)+1013904223)>>>0)/4294967296
  ctx.fillStyle='#808080'
  ctx.fillRect(0,0,size,size)
  for(const [count,length,width,alpha] of [[360,104,42,.87],[910,46,14,.66],[1120,21,5,.45]]){
    for(let k=0;k<count;k++){
      const x=rand()*size,y=rand()*size
      const a=(rand()-.5)*1.39+.27*Math.sin(y*.037)
      const w=length*(.4+rand()*.89),h=width*(.34+rand())
      const sweep=new Path2D()
      const edge=rand()*.28
      sweep.moveTo(-w*.42,-h*.5)
      sweep.lineTo(w*.29,-h*.47)
      for(let i=0;i<10;i++)sweep.lineTo(w*(.52-rand()*.21-i*edge*.065),h*(i*.1-.43))
      sweep.lineTo(-w*.29,h*.4)
      for(let i=0;i<8;i++)sweep.lineTo(w*(rand()*.16-.55),h*(.45-i*.13))
      sweep.closePath()
      const light=rand()
      ctx.fillStyle='rgb('+[light,rand(),rand()].map(n=>Math.floor(255*n)).join(',')+')'
      ctx.globalAlpha=alpha
      const r=w*.6+h*.6
      for(let u=x>size-r?-size:0;u<=(x<r?size:0);u+=size){
        for(let v=y>size-r?-size:0;v<=(y<r?size:0);v+=size){
          ctx.setTransform(Math.cos(a),Math.sin(a),-Math.sin(a),Math.cos(a),x+u,y+v)
          ctx.fill(sweep)
        }
      }
    }
  }
  const t=new CanvasTexture(tile)
  t.wrapS=t.wrapT=RepeatWrapping
  return t
}

export function washes():Record<string,IUniform>{
  if(!study)return {}
  paper??=dryBrush()
  return {gouache,brushSheet:{value:paper}}
}
export const washUniforms=study?'uniform float gouache; uniform sampler2D brushSheet;':''
export const strokePosition=study?'varying vec3 brushPoint; uniform bool groundWash;':''
export const prime=study?`
  #ifdef USE_INSTANCING
    brushPoint=vHarbor;
  #else
    // Rest coordinates follow skin deformation and the motion of the boat.
    brushPoint=position;
  #endif
`:''
export const layColour=study?`
  // Two oblique projections keep the marks attached to vertical masonry
  // and paving without placing a UV seam along a turn in the street.
  vec3 point=brushPoint;
  #ifdef PAINT_COSTUME
    point*=3.;
  #endif
  float flatness=smoothstep(.32,.85,abs(outward.y));
  vec2 course=mix(vec2(point.x+.89*point.z,point.y*1.25+.07*point.z),
                  vec2(point.x-.2*point.z,point.z+.14*point.x),flatness);
  vec3 slab=texture2D(brushSheet,course*.101).rgb-.5;
  vec2 crossgrain=vec2(.74*point.x-.67*point.z,point.y+.44*point.x+.55*point.z);
  vec3 drag=texture2D(brushSheet,crossgrain*.377+.024*slab.gb).rgb-.5;
  float marks=slab.r+.62*drag.r;
  float tint=slab.g+.63*drag.g;
  float closeup=1.-smoothstep(14.,106.,distanceToEye);
  float paperWhite=smoothstep(.35,.84,pigment.r);
  float sunPatch=smoothstep(.12,.34,sun+.15*marks);
  vec3 pool=mix(vec3(.115,.206,.279),vec3(.48,.585,.694),upper);
  vec3 underpaint=mix(vec3(.085,.138,.211),pool,.67);
  vec3 mass=mix(lit,lit*vec3(.81,.94,1.055)+underpaint*.21,.94*(1.-sunPatch));
  mass+=vec3(.111,.088,.042)*sunPatch*(.27+.73*paperWhite);
  mass+=paperWhite*(1.-sunPatch)*vec3(.10,.075,.037);
  // Retain chroma in the midtones, especially ochre and oxide roofs.
  float value=dot(mass,vec3(.26,.62,.12));
  mass=mix(vec3(value),mass,1.18);
  if(groundWash){
    // Patches of gorse and sea grasses follow the ground, not the decking.
    float growth=flatness*smoothstep(.03,.12,pigment.g-pigment.b);
    float heath=smoothstep(-.3,.25,tint+.36*marks);
    vec3 meadow=mix(vec3(.62,.92,1.01),vec3(.87,.94,.84),heath);
    mass=mix(mass,mass*meadow+vec3(.007,.023,.046),growth*.82);
  }
  #ifdef PAINT_COSTUME
    // Keep the travel coat out of the lamp bloom on sunlit approaches.
    mass=mix(mass,lit*vec3(.81,.87,.97),smoothstep(.48,.84,lit.r)*.88);
  #endif
  #ifdef PAINT_CANOPY
    // Let the entire windbreak read as one cool mass with broken, lit tips.
    float canopy=smoothstep(-.025,.05,pigment.g-pigment.r+.015);
    vec3 foliage=mix(vec3(.062,.165,.19),vec3(.265,.37,.213),
      smoothstep(.105,.34,value+.1*marks));
    foliage+=vec3(.32,.249,.072)*smoothstep(.31,.42,value+.19*tint+.24*marks);
    mass=mix(mass,foliage,canopy*.78);
  #endif
  float tooth=.123*marks+.026*drag.b;
  vec3 fleck=vec3(.058,.005,-.056)*tint+vec3(tooth);
  float load=.34+.26*sunPatch+.33*smoothstep(-.16,.33,slab.b);
  load+=.14*(1.-flatness)*occlusion;
  mass+=fleck*closeup*load*(.17+.83*smoothstep(.115,.46,value));
  float rim=smoothstep(.32,.47,slab.b+.46*drag.b);
  mass+=vec3(.066,.058,.034)*rim*closeup*smoothstep(.12,.32,value);
  lit=mix(lit,mass,gouache);
`:''
export const seaWash=study?`
  vec3 swatch=texture2D(brushSheet,(p-flow*.35)*vec2(.051,.076)+.046*bend).rgb;
  float chopMark=smoothstep(.54,.61,swatch.r+.21*(chops.g-.5));
  vec3 lagoon=color*vec3(.80,1.13,1.17)+vec3(-.01,.038,.044);
  lagoon+=vec3(.045,.071,.066)*(chopMark-.36)*(.28+.72*shade);
  lagoon+=vec3(.39,.37,.26)*smoothstep(.77,.87,swatch.g)*glints*shade;
  color=mix(color,lagoon,gouache*(1.-above)*(1.-smoothstep(48.,180.,depth)));
`:''
export const skyWash=study?`
  vec2 plane=d.xz/max(.12,d.y+.12);
  vec3 scud=texture2D(brushSheet,.49*plane).rgb-.5;
  vec3 tintSky=mix(vec3(.97,.931,.799),vec3(.283,.633,.734),smoothstep(.0,.29,up+.042*scud.g));
  tintSky=mix(tintSky,vec3(.159,.375,.573),smoothstep(.28,.85,up));
  tintSky+=.056*scud.r+.22*facing;
  air=mix(air,tintSky,.77*gouache);
`:''
