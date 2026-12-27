import { BufferGeometry, Camera, DepthTexture, Float32BufferAttribute, Mesh, Scene, ShaderMaterial,
  SRGBColorSpace, LinearSRGBColorSpace, HalfFloatType, UnsignedByteType, Vector2, WebGLRenderTarget, type PerspectiveCamera, type WebGLRenderer } from 'three'
import {prepareLight,lightMode} from './lightMode.ts'

// Resolve the whole image once. Small shadow accents belong behind the
// foreground shape. Depth rejects distant silhouettes and the horizon.
const finish=/* glsl */ `
  uniform sampler2D colourMap, depthMap;
  uniform vec2 pixel, clipPlanes;
  uniform bool economical;
  uniform float hdr;
  varying vec2 uvFilm;

  float distanceAt(vec2 uv){
    float z=texture2D(depthMap,uv).r;
    return clipPlanes.x*clipPlanes.y/mix(clipPlanes.y,clipPlanes.x,z);
  }
  float occluder(float dz,float radius){
    return smoothstep(.012,.19,dz/radius)*(1.-smoothstep(.44,1.6,abs(dz)/radius));
  }
  float fold(vec2 stepPx,float centre,float radius){
    float a=centre-distanceAt(uvFilm+stepPx), b=centre-distanceAt(uvFilm-stepPx);
    return max(0.,occluder(a,radius)+occluder(b,radius)-.58*min(1.,abs(a-b)/radius));
  }
  vec3 halo(vec2 delta){
    vec3 c=texture2D(colourMap,uvFilm+delta).rgb;
    c=min(c,vec3(1.+.52*hdr));
    return c*smoothstep(.57,.95,c.r)*smoothstep(.15,.62,c.g)*(1.-smoothstep(.37,.83,c.b));
  }
  void main(){
    vec3 p=texture2D(colourMap,uvFilm).rgb;
    float d=distanceAt(uvFilm);
    // Recover fine timber and rigging contrast from the resolved samples.
    // Bound the correction on high contrast silhouettes to avoid fringes.
    if(d<430.){
      vec3 mean=.25*(texture2D(colourMap,uvFilm+pixel).rgb+texture2D(colourMap,uvFilm-pixel).rgb+
        texture2D(colourMap,uvFilm+pixel*vec2(1.,-1.)).rgb+texture2D(colourMap,uvFilm+pixel*vec2(-1.,1.)).rgb);
      vec3 bound=.034*(p+.063);
      p+=clamp((p-mean)*.15,-bound,bound);
    }
    // Compress highlights only after the lighting contributions have been
    // added in linear space. Keep the low and middle paint values intact.
    vec3 high=max(p-.54,vec3(0.));
    vec3 mapped=p-high+high/(1.+3.*high);
    p=mix(min(p,vec3(1.)),mapped,hdr);
    vec3 col=sRGBTransferOETF(vec4(p,1.)).rgb;
    float scale=clamp(4.35/d,.18,1.3)*pixel.x/pixel.y;
    vec2 w=pixel*clamp(2.9*scale,1.15,5.);
    float r=clamp(.056*d,.08,2.);
    if(d<105.){
      float edge=fold(vec2(w.x,0.),d,r)+fold(vec2(0.,w.y),d,r);
      if(!economical)edge+=fold(w*2.21,d,r*1.8)+fold(vec2(w.x,-w.y)*2.21,d,r*1.8);
      col*=1.-min(.26,.108*edge)*(1.-smoothstep(18.,104.,d));
    }
    // Art-directed rolloff. The deepest values lean to ink blue and
    // sunlit limewash stays pale. Only lamps bloom beyond their shape.
    float y=dot(col,vec3(.25,.63,.12));
    float shadow=1.-smoothstep(.05,.49,y);
    col=(col-.39)*1.104+.395;
    col+=shadow*vec3(.027,.036,.054);
    col+=smoothstep(.46,.89,y)*vec3(.016,.008,-.012);
    vec2 stepPx=pixel*clamp(106./max(d,1.),3.,16.);
    vec3 light=vec3(0.);
    if(!economical && d<400.){
      for(int i=0;i<8;i++){
        float a=float(i)*2.4;
        light+=halo(stepPx*vec2(cos(a),sin(a))*(.17+.126*float(i)));
      }
    }
    col+=light*vec3(.037,.031,.019)*(1.-smoothstep(.58,.96,y));
    vec2 frame=uvFilm-.5;
    col*=1.-.157*dot(frame,frame);
    // Stationary paper tooth. A frozen frame remains bit-stable.
    float dust=fract(52.982*fract(dot(floor(gl_FragCoord.xy),vec2(.06711056,.00583715))));
    gl_FragColor=vec4(clamp(col+(dust-.5)*.012,0.,1.),1.);
  }
`
export function printPass(renderer:WebGLRenderer) {
  const count=Math.min(4,renderer.capabilities.maxSamples)
  const linear=prepareLight(renderer,count)
  const target=new WebGLRenderTarget(2,2,{samples:count,type:linear?HalfFloatType:UnsignedByteType,
    colorSpace:linear?LinearSRGBColorSpace:SRGBColorSpace,
    depthTexture:new DepthTexture(2,2),generateMipmaps:false})
  const pixel=new Vector2(),clip=new Vector2(),size=new Vector2()
  const material=new ShaderMaterial({
    uniforms:{colourMap:{value:target.texture},depthMap:{value:target.depthTexture},pixel:{value:pixel},clipPlanes:{value:clip},economical:{value:false},hdr:lightMode.hdr},
    vertexShader:'varying vec2 uvFilm;void main(){uvFilm=position.xy*.5+.5;gl_Position=vec4(position.xy,0.,1.);}',
    fragmentShader:finish,depthTest:false,depthWrite:false
  })
  const triangle=new BufferGeometry()
  triangle.setAttribute('position',new Float32BufferAttribute([-1,-1,0,3,-1,0,-1,3,0],3))
  const plane=new Mesh(triangle,material)
  plane.frustumCulled=false
  const screen=new Scene(),lens=new Camera()
  screen.add(plane)
  return (scene:Scene,view:PerspectiveCamera,economical:boolean)=>{
    renderer.getDrawingBufferSize(size)
    material.uniforms.economical.value=economical
    const samples=economical?0:Math.min(4,renderer.capabilities.maxSamples)
    if(samples!==target.samples){target.dispose();target.samples=samples}
    target.setSize(size.x,size.y)
    pixel.set(1/size.x,1/size.y)
    clip.set(view.near,view.far)
    renderer.setRenderTarget(target)
    renderer.render(scene,view)
    renderer.setRenderTarget(null)
    renderer.render(screen,lens)
  }
}
