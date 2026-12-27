import type { XYZ } from '../atlas.ts'
import { elevation, site } from '../site.ts'

// Aperiodic value noise. Adjacent layers turn against one another, so
// the same fault cannot repeat across both the cliff and its grass cap.
function seed(i:number,j:number) {
  let w=Math.imul(i,0x9e3779b1) ^ Math.imul(j,0x85ebca6b)
  w=Math.imul(w^(w>>>16),0x7feb352d)
  w=Math.imul(w^(w>>>15),0x846ca68b)
  return ((w^(w>>>16))>>>0)/2147483648-1
}
function cell(x:number,z:number) {
  const i=Math.floor(x),j=Math.floor(z),u=x-i,v=z-j
  const a=u*u*(3-2*u), b=v*v*(3-2*v)
  return (1-b)*((1-a)*seed(i,j)+a*seed(i+1,j))+b*((1-a)*seed(i,j+1)+a*seed(i+1,j+1))
}
export function fracture(x:number,z:number) {
  const u=x*.147-z*.074, v=x*.074+z*.147
  return .98*cell(u,v)+.47*cell(x*.32+v,z*.33-u)+.21*cell(x*.83-z*.42,z*.83+x*.42)
}

/** Missing samples beyond the coast are sea, not a chain of zero-height
 * summits. Renormalise the surviving weights along the exposed cliff rim. */
export function naturalHeight(x: number,z: number) {
  const {x:left, z:top, cols, rows, step, samples} = site.heights
  const a=(x-left)/step, b=(z-top)/step, i=Math.floor(a), j=Math.floor(b)
  if (i<0 || j<0 || i>=cols-1 || j>=rows-1) return 0
  const u=a-i,v=b-j,k=j*cols+i
  const mask = (samples[k] ? (1-u)*(1-v) : 0) + (samples[k+1] ? u*(1-v) : 0)
    + (samples[k+cols] ? (1-u)*v : 0) + (samples[k+cols+1] ? u*v : 0)
  let high=elevation(x,z)
  if (mask > .012 && mask < .9999) high /= mask
  const rough=Math.min(.97,Math.max(0,(high-8)*.027))
  return Math.max(.85, high + fracture(.61*x,.64*z)*rough)
}

export function normalOf(field:(x:number,z:number)=>number,x:number,z:number): XYZ {
  const dx=field(x-.25,z)-field(x+.25,z)
  const dz=field(x,z-.25)-field(x,z+.25)
  const len=Math.hypot(dx,.5,dz)
  return [dx/len,.5/len,dz/len]
}

export function naturalNormal(x:number,z:number) { return normalOf(naturalHeight,x,z) }
