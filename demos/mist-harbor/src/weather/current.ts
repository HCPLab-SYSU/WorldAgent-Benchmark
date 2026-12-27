import { innerLevel, mounts } from '../atlas.ts'

// The solid plate is off-centre inside the gate frame. Both rows must stay
// inside the steel so a high pool never exposes a vertical face of water.
export const sill = mounts.east_gate[0] - .20
export const westSill = mounts.west_gate[0] - .20
export const halfJoint = .04

const ease = (a: number, b: number, x: number) => {
  const f = Math.max(0,Math.min(1,(x-a)/(b-a)))
  return f*f*(3-2*f)
}

// The rectangle closes through solid ground, including the headrace north
// of the flood gate. Only the two submerged sill joints cut navigable water.
const basin={left:-447,north:-120,south:94,inlet:24,turn:-23,capeX:-45,capeZ:45}
export function lockLift(x:number,z:number,level:number,_opening:number,legacy=false) {
  const inside=x>basin.left && z>basin.north && z<basin.south && (x<basin.capeX||z<basin.capeZ)
  if(inside && z<basin.turn && x<basin.inlet)return innerLevel
  // Older imported projections have a side sluice but no west leaf.
  // Keep their original continuous approach, so the hull never drops a metre.
  const west=legacy && Math.abs(z)<8.1 ? ease(-18,1,x) : ease(westSill-halfJoint,westSill+halfJoint,x)
  const east=ease(sill-halfJoint,sill+halfJoint,x)
  return (inside?innerLevel*(1-west):0)+(Math.abs(z)<8.1?level*west*(1-east):0)
}

// Wave numbers in radians/metre. Deep-water dispersion keeps the longer
// oscillations moving faster than the short crests inside the walls.
const bands = [
  [.451,.123,.103,.005,1.23],
  [.227,-.744,.052,.007,3.08],
  [1.19,-.29,.026,.013,-.38],
  [-.31,1.97,.017,.012,1.56],
  [2.64,1.26,.009,.007,4.15],
].map(([kx,kz,ocean,lee,phase]) =>
  ({ kx,kz,ocean,lee,phase,omega: Math.sqrt(9.81*Math.hypot(kx,kz)) }))

function exposure(x: number,z: number) {
  const pontoon = 1 - ease(12,29,z) * (1-ease(76,96,x))
  const harbor = .35 * ease(71,151,-x) * (1-ease(25,89,Math.abs(z)))
  return harbor + ease(31,84,x) * (.22+.78*pontoon)
}

/** Shared by the launch, buoys and surface. The caller adds lockLift where
 * appropriate. All positions use display metres and time is the replay clock. */
export function swellAt(x: number, z: number, time: number) {
  const f = exposure(x,z)
  let h = 0
  for (const b of bands) {
    h += (b.lee+(b.ocean-b.lee)*f) * Math.sin(b.kx*x+b.kz*z+b.phase-time*b.omega)
  }
  return h
}

export const tideGLSL = /* glsl */ `
  uniform float legacyLock;
  float openSea(vec2 p) {
    float pontoon = 1. - smoothstep(12.,29.,p.y)*(1.-smoothstep(76.,96.,p.x));
    float harbor = .35*smoothstep(71.,151.,-p.x)*(1.-smoothstep(25.,89.,abs(p.y)));
    return harbor + smoothstep(31.,84.,p.x)*(.22+.78*pontoon);
  }
  float head(vec2 p, float level) {
    bool insideBasin = p.x>${basin.left}. && p.y>${basin.north}. && p.y<${basin.south}.
                    && (p.x<${basin.capeX}. || p.y<${basin.capeZ}.);
    if(insideBasin && p.y<${basin.turn}. && p.x<${basin.inlet}.)return ${innerLevel.toFixed(3)};
    float west = smoothstep(${(westSill-halfJoint).toFixed(3)},${(westSill+halfJoint).toFixed(3)},p.x);
    if(legacyLock>.5 && abs(p.y)<8.1)west=smoothstep(-18.,1.,p.x);
    float east = smoothstep(${(sill-halfJoint).toFixed(3)},${(sill+halfJoint).toFixed(3)},p.x);
    return (insideBasin ? ${innerLevel.toFixed(3)}*(1.-west) : 0.) + (abs(p.y)<8.1 ? level*west*(1.-east) : 0.);
  }
  float heightAt(vec2 p, float t) {
    float sea = openSea(p);
    float y = 0.;
    ${bands.map(b => `y += mix(${b.lee},${b.ocean},sea) * sin(dot(vec2(${b.kx},${b.kz}),p) + (${b.phase}) - t*${b.omega.toFixed(8)});`).join('\n    ')}
    return y;
  }
`
