import raw from './port.json' with {type:'json'}
import type { XZ } from './atlas.ts'

export type Parcel = {
  kind:string; name:string; x:number; z:number; yaw:number; width:number; depth:number
  polygon:XZ[]; ridge:XZ[]; front:number; height:number; level:number
}
export const site = raw as unknown as {
  coast:XZ[]; islets:XZ[][]; islandBounds:[number,number,number,number]
  buildings:Parcel[]
  roads:{id:string;name:string;kind:string;width:number;points:XZ[]}[]
  quays:{kind:string;name:string;polygon:XZ[]}[]
  boats:{x:number;z:number;length:number;beam:number;yaw:number;kind:string}[]
  squares:{name:string;kind:string;polygon:XZ[];level:number}[]
  heights:{x:number;z:number;cols:number;rows:number;step:number;samples:number[]}
  fields:{polygon:XZ[];kind:string;yaw:number}[]
  gardens:XZ[][]; salterns:XZ[][]; trees:[number,number,number][]
  streams:XZ[][]; basins:[number,number,number][]
}
export function elevation(x:number,z:number) {
  const {x:left,z:top,cols,rows,step,samples}=site.heights
  const a=(x-left)/step, b=(z-top)/step, i=Math.floor(a), j=Math.floor(b)
  if(i<0||j<0||i>=cols-1||j>=rows-1)return 0
  const u=a-i,w=b-j,k=j*cols+i
  return ((samples[k]*(1-u)+samples[k+1]*u)*(1-w)+(samples[k+cols]*(1-u)+samples[k+cols+1]*u)*w)/10
}
