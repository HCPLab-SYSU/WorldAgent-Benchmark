import type {WebGLRenderer} from 'three'

const requested=new URLSearchParams(globalThis.location?.search).get('lighting')
export const lightMode={
  capable:false,
  get active(){return this.hdr.value?(this.bounce.value?'full':'hdr'):(this.bounce.value?'gi':'base')},
  hdr:{value:0},
  bounce:{value:0},
  set(mode:string){
    this.hdr.value=this.capable&&['hdr','full','strong'].includes(mode)?1:0
    this.bounce.value=mode==='strong'?1.5:['gi','full'].includes(mode)?1:0
  },
}
export function prepareLight(renderer:WebGLRenderer,samples:number){
  const gl=renderer.getContext() as WebGL2RenderingContext
  const supported=!!gl.getExtension('EXT_color_buffer_float')&&
    Array.from(gl.getInternalformatParameter(gl.RENDERBUFFER,gl.RGBA16F,gl.SAMPLES)).includes(samples)
  lightMode.capable=supported&&samples>0&&requested!=='base'&&requested!=='gi'
  lightMode.set(requested??'full')
  return lightMode.capable
}
