import { DataTexture, LinearFilter, RGFormat } from 'three'
import { site } from '../site.ts'
import { ground } from '../terrain/height.ts'

// Red stores the loss of skylight near a wall, green the height of the
// threshold. One sample ties the plinth, adjoining paving and verge together
// even when the sun or the shadow frustum is on the other side of the hill.
let atlas: DataTexture | undefined
const scale=3, width=896*scale, height=512*scale
export function streetShade() {
  if (atlas) return atlas
  const pixels=new Uint8Array(width*height*2)
  for (const p of site.buildings.slice(15)) {
    const x=p.x+800, z=p.z+224, c=Math.cos(p.yaw), s=Math.sin(p.yaw)
    const r=Math.hypot(p.width,p.depth)*.5+4
    const datum=Math.min(255,Math.max(0,Math.round(ground(p.x,p.z)*3)))
    for(let j=Math.max(0,Math.floor((z-r)*scale));j<Math.min(height,(z+r)*scale);j++){
      for(let i=Math.max(0,Math.floor((x-r)*scale));i<Math.min(width,(x+r)*scale);i++){
        const u=(i+.5)/scale-x,v=(j+.5)/scale-z
        const a=Math.max(0,Math.abs(c*u+s*v)-p.width*.5+.1)
        const b=Math.max(0,Math.abs(c*v-s*u)-p.depth*.5+.1)
        const d=Math.sqrt(a*a+b*b)
        const weight=Math.round(255*Math.max(0,1-d/4)**3)
        const k=2*(j*width+i)
        if(weight>pixels[k]) {
          pixels[k]=weight
          pixels[k+1]=datum
        }
      }
    }
  }
  atlas=new DataTexture(pixels,width,height,RGFormat)
  atlas.minFilter=atlas.magFilter=LinearFilter
  atlas.needsUpdate=true
  return atlas
}

/** Short soft contacts for static props only. Bake into the same ground
 * field after applying the street's local axes, never onto the camera. */
export function footprint(x:number,y:number,z:number,radius:number) {
  const map=streetShade()
  const pixels=map.image.data as Uint8Array
  const u=(800+x)*scale-.5, v=(224+z)*scale-.5, r=radius*scale
  for(let j=Math.max(0,Math.floor(v-r));j<=Math.min(height-1,v+r);j++){
    for(let i=Math.max(0,Math.floor(u-r));i<=Math.min(width-1,u+r);i++){
      const d=((i-u)**2+(j-v)**2)/(r*r)
      if(d>=1)continue
      const weight=Math.round(237*(1-d)**2)
      const k=2*(j*width+i)
      if(weight>pixels[k]){
        pixels[k]=weight
        pixels[k+1]=Math.round(Math.max(0,Math.min(255,y*3)))
      }
    }
  }
  map.needsUpdate=true
}
