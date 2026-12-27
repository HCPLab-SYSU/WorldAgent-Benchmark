import {BufferGeometry,DoubleSide,Float32BufferAttribute,Mesh,ShaderMaterial,type Scene} from 'three'
import type { XYZ } from '../atlas.ts'
import { hazeGLSL } from '../paint.ts'

// One draw for the whole settlement. Each wisp follows a bent centreline
// off an actual chimney pot. Its width turns into the crosswind as it rises.
export function hearths(scene:Scene,sources:XYZ[]) {
  const origins:number[]=[],samples:number[]=[],indices:number[]=[]
  for(const [x,y,z] of sources){
    const phase=x*.462+z*.925
    for(let i=0;i<=17;i++){
      const v=origins.length/3
      for(const side of [-1,1]){
        origins.push(x,y,z)
        samples.push(i/17,side,phase)
      }
      if(i)indices.push(v-2,v-1,v,v,v-1,v+1)
    }
  }
  const geometry=new BufferGeometry()
  geometry.setAttribute('position',new Float32BufferAttribute(origins,3))
  geometry.setAttribute('samplePoint',new Float32BufferAttribute(samples,3))
  geometry.setIndex(indices)
  const clock={value:0}
  const material=new ShaderMaterial({
    side:DoubleSide,forceSinglePass:true,transparent:true,depthWrite:false,uniforms:{clock},
    vertexShader:`
      attribute vec3 samplePoint;
      uniform float clock;
      varying vec3 flow;
      varying vec3 point;
      void main(){
        float t=samplePoint.x, seed=samplePoint.z;
        float wave=seed+clock*2.4-10.*t;
        vec3 path=vec3(6.4*t*t+sin(wave)*.63, 7.9+1.6*sin(seed),1.8*t+.68*cos(wave));
        vec3 axis=normalize(vec3(cameraPosition.z-position.z+.001,0.,position.x-cameraPosition.x));
        float radius=.085+t*(1.38+.27*sin(wave)+.21*cos(2.7*wave));
        point=position+path*t+axis*radius*samplePoint.y;
        flow=vec3(t,samplePoint.y,wave);
        gl_Position=projectionMatrix*viewMatrix*vec4(point,1.);
      }`,
    fragmentShader:`
      ${hazeGLSL}
      varying vec3 flow;
      varying vec3 point;
      void main(){
        float d=length(point-cameraPosition);
        float age=flow.x, edge=abs(flow.y+.14*sin(2.*flow.z+flow.y));
        float weight=(1.-smoothstep(.11,.98,age))*(1.-smoothstep(.31,1.,edge));
        weight*=.69+.22*sin(flow.z+flow.y)+.09*sin(flow.z*3.2);
        vec3 pigment=mix(vec3(.684,.687,.653),vec3(.824,.841,.813),age);
        gl_FragColor=vec4(saltLinear(pigment),.42*weight*(1.-smoothstep(105.,336.,d)));
        #include <colorspace_fragment>
      }`
  })
  const mesh=new Mesh(geometry,material)
  mesh.userData.keepMaterial=true
  mesh.name='Saltport hearth smoke'
  mesh.frustumCulled=false
  mesh.renderOrder=9
  scene.add(mesh)
  return (time:number)=>{clock.value=time}
}
