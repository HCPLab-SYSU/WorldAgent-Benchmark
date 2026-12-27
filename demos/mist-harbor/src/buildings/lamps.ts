import type { XYZ } from '../atlas.ts'
import type { Batch } from '../paint.ts'
import { deskLight } from '../weather/interior.ts'

const enamel=0x365458, rim=0x213238, bronze=0xa67e44
export function pendant(b:Batch,[x,y,z]:XYZ,top:number) {
  b.at(x,y,z,0,()=>{
    const h=top-y
    b.tube([0,.31,0],[0,h,0],.018,rim,.018,6)
    b.tube([0,h-.073,0],[0,h,0],.085,bronze,.143,10)
    b.tube([0,.173,0],[0,.36,0],.075,bronze,.061,9)
    b.tube([0,.07,0],[0,.239,0],.304,enamel,.112,12)
    b.tube([0,.045,0],[0,.081,0],.32,rim,.309,12)
    b.tube([0,.035,0],[0,.044,0],.278,0xffdda1,.283,12,.52)
    b.tube([0,-.102,0],[0,.038,0],.063,0xffe9b4,.129,9,1.17)
    b.tube([0,-.12,0],[0,-.09,0],.039,bronze,.072,9)
  })
}

// A green enamel desk shade, with the brass stem behind the log book.
export function deskLamp(b:Batch) {
  const [x,y,z]=deskLight
  const a=x+.381, c=z-.084
  b.tube([a,.823,c],[a,.866,c],.122,rim,.111,12)
  b.tube([a,.865,c],[a,.897,c],.098,bronze,.053,10)
  b.tube([a,.89,c],[a,1.454,c],.018,bronze,.022,8)
  b.tube([a,1.451,c],[a-.147,y+.061,z],.024,bronze,.018,8)
  b.tube([a-.147,y+.061,z],[x,y+.093,z],.021,bronze,.018,8)
  b.tube([x,y+.059,z],[x,y+.144,z],.048,rim,.031,8)
  b.tube([x,y-.015,z],[x,y+.096,z],.193,enamel,.068,12)
  b.tube([x,y-.033,z],[x,y-.016,z],.204,bronze,.193,12)
  b.tube([x,y-.042,z],[x,y-.033,z],.18,0xffd48a,.184,12,.84)
  b.tube([x,y-.092,z],[x,y-.042,z],.039,0xffebbf,.077,10,1.2)
}
