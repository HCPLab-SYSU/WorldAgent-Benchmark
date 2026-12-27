import type { XYZ } from '../atlas.ts'
import { inTown } from '../district.ts'
import { site } from '../site.ts'

// Surveyed pockets outside building lines, steps, the working aprons
// and vegetable beds. Keep the market arcade and belfry axis open.
export const shadeTrees: [x: number, z: number, height: number, paved?: boolean][] = [
  [-451,-13,8.7], [-251.5,118.2,7.6,true], [-340,85,7.2], [-282,168,7.9],
  [-249.25,89.25,7.1], [-216,85.75,6.7], [-304,83,8.4], [-196,103.25,7.4],
  // The corners of the rear lanes frame the shopfronts, with a gap
  // through the centre of the market for the stairs up to the clock.
  [-186.5,98,5.6],[-217,118,6.2],[-175.5,117.5,7.5],[-225.5,102.5,5.2],
  [-280,94.5,7.3],[-292,100,5.1],[-268,125,6.4],[-250,167,7.9],
  [-174.5,131.75,6.3],[-155.5,98,6.2],
  // Old pears at the ends of the long plots in West Slope.
  [-640,162,6.4],[-675.5,143.75,6.8],[-685,152,5.9],
  [-713.5,120.5,6.8],[-625.75,141.5,6.7],[-663,178,7.8],
]
export const skyline: XYZ[] = [
  [-272,170,16], [-254,177,12], [-334,125,13], [-308,140,15],
  [-218,133,14], [-222,147,10.5], [-176,159,16], [-158,133,14],
  [-112,83,12.5], [-106,115,15], [-388,89,11.5], [-252,139,13.8],
]

// The natural woodland and the street plantings share this exclusion test.
const reserved = [...site.trees,...shadeTrees,...skyline]
export function byStreetTree(x:number,z:number) {
  return reserved.some(([a,b])=>(a-x)**2+(b-z)**2<14.44)
}

// Deep end lots sometimes hold a broad-canopied fruit tree.
export const fruitTrees:XYZ[]=[]
for(const [i,p] of site.buildings.entries()) {
  if(i%3===0 || p.x>-75 || p.z<35 || !['house','shop','inn','farm'].includes(p.kind))continue
  const u=Math.cos(p.yaw),v=Math.sin(p.yaw)
  for(const s of [1,-1]){
    const offset=(p.width*.5+2.65)*s, t=(p.depth*.5+2.2)*(p.front<0?.69:-.69)
    const x=p.x+offset*u-t*v,z=p.z+offset*v+t*u
    if(x>-257&&x<-222&&z>108&&z<147)continue
    if(inTown(x,z,1.96) || byStreetTree(x,z))continue
    const tree:XYZ=[x,z,4.4+2.57*(i%11)/10]
    fruitTrees.push(tree)
    reserved.push(tree)
    break
  }
}
