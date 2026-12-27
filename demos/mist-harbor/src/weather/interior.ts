import { cells, mounts, plans, type XYZ } from '../atlas.ts'

// Building-local dimensions in display metres. The same positions drive
// the pendant meshes and their light, independently of camera cutaways.
export const pendants={
  pump:[[-8,3.62,.92],[0,3.54,.92],[8,3.62,.92]],
  clinic:[[.32,3.13,-1.52],[-4.83,3.02,-2.9],[-4.83,3.02,3.36],[5.18,2.89,2.45]],
  ticket:[[-2.919,2.92,.318],[2.031,2.92,.318]],
} satisfies Record<string,XYZ[]>
export const deskLight:XYZ=[.72,1.61,.05]

type Plan=readonly [number,number,number,number,number]
const vector=(p:readonly number[])=>'vec3('+p.slice(0,3).map(v=>v.toFixed(4)).join(',')+')'
const extents=(p:Plan)=>'vec2('+(p[3]/2).toFixed(4)+','+(p[4]/2).toFixed(4)+')'
const {pumpHall,clinic,radio,shelter}=plans
const radioBulb:XYZ=[mounts.radio[0]-radio[0]-deskLight[0],deskLight[1],mounts.radio[2]-radio[2]-deskLight[2]]
const inspection:XYZ=[mounts.hospital_cabinet[0]-clinic[0],mounts.hospital_cabinet[1]-clinic[1]+.739,mounts.hospital_cabinet[2]-clinic[2]-.211]
const eastLimit=(clinic[0]+clinic[3]/2).toFixed(3)

// These compact lighting fields affect any surface passing through a
// room, including skinned characters, the traveller and moving cargo.
// No per-lamp shadow maps or extra scene passes.
export const roomGLSL=/* glsl */ `
uniform vec3 occupants[OCCUPANT_COUNT];

float enclosed(vec3 p,vec2 extent,float height) {
  vec2 edge=extent-abs(p.xz);
  return smoothstep(.005,.234,min(edge.x,edge.y))
    *smoothstep(-.14,-.012,p.y)*(1.-smoothstep(height-.12,height+.1,p.y));
}

// A metal reflector with a diffuse bounce above its rim.
float pool(vec3 delta,vec3 n,float radius) {
  float d2=dot(delta,delta);
  vec3 l=delta*inversesqrt(max(.001,d2));
  float diffuse=.22+.78*max(0.,dot(n,l));
  float cone=smoothstep(-.16,.76,l.y);
  return diffuse*(.15+.85*cone)/(1.+d2/(radius*radius));
}
float softBox(vec2 p,vec2 halfSize,float edge) {
  vec2 border=abs(p)-halfSize;
  return 1.-smoothstep(-edge,edge,max(border.x,border.y));
}
// The coordinate on the glass is the intercept of a light ray. Feather
// the sash shadow with distance from the pane to avoid a hard grid.
float sash(vec2 pane,vec2 halfSize,float reach) {
  float edge=.035+.041*reach;
  float gate=softBox(pane,halfSize,edge);
  vec2 rail=abs(pane-vec2(0.,.38*halfSize.y));
  return gate*(.43+.57*smoothstep(.012,.05+edge,min(rail.x,rail.y)));
}

vec3 cabinLight(vec3 world,vec3 n,vec3 dye,vec3 outside,out float interior) {
  interior=0.;
  if(world.y<1.03 || world.y>${(cells.side_shelter[1]+3.1).toFixed(2)} || world.x< -65.6 || world.x>${eastLimit} ||
     world.z< -18.1 || world.z>46.1 || (world.x> -13. && world.x<54.))return outside;
  vec3 p;
  float warm=0.,sky=0.,beam=0.,contact=0.,corner=0.;
  vec3 incoming;
  vec2 sunSlope=vec2(-1.,-.3)/.488;
  vec3 ambient=vec3(.487,.54,.61)+vec3(.185,.183,.166)*n.y;
  if(world.z<0.){
    p=world-${vector(pumpHall)};
    interior=enclosed(p,${extents(pumpHall)},4.862);
    if(interior<=0.)return outside;
    // Each of the three pump bays has its own enamel work light.
    // A partition spans [anchor, anchor + .245]. Put the lighting
    // boundary inside solid brick, never on a rasterized wall face.
    float bay=clamp(floor((p.x+3.878)/8.),-1.,1.);
    float u=p.x-8.*bay;
    vec3 lamp=bay<0.?${vector(pendants.pump[0])}:(bay>0.?${vector(pendants.pump[2])}:${vector(pendants.pump[1])});
    warm=1.18*pool(lamp-p,n,2.52);
    incoming=vec3(-1.2-u,2.58-p.y,4.36-p.z);
    float z=4.3-p.z;
    sunSlope=vec2(.38,1.)/.52;
    float axis=bay>0.?.51:2.01;
    float a=u-.38*z;
    float sill=bay>0.?2.223:2.276;
    float span=bay>0.?.859:1.289;
    float h=p.y+.52*z-sill;
    beam=sash(vec2(a-axis,h),vec2(1.04,span),z)
        +sash(vec2(a+(bay>0.?2.31:1.92),h),vec2(bay>0.?.81:1.04,span),z);
    sky=.48+.31*(1.-smoothstep(.2,4.7,z));
    corner=min(3.9-abs(u-.12),4.06-abs(p.z));
    vec2 pad=bay==0.?vec2(1.49,.89):vec2(2.12,1.61);
    contact=softBox(vec2(u,p.z+(bay==0.?-.07:.78)),pad,.47);
  }else if(world.x>48.){
    p=world-${vector(clinic)};
    interior=enclosed(p,vec2(p.x<0.?8.7:5.9,6.8),3.943);
    if(p.x>5.6)interior=max(interior,enclosed(p-vec3(6.1,0.,2.3),vec2(1.2,4.5),3.24));
    if(interior<=0.)return outside;
    ambient+=vec3(.052,.059,.061);
    if(p.x< -2.578){
      warm=1.02*(pool(${vector(pendants.clinic[1])}-p,n,2.4)
                +pool(${vector(pendants.clinic[2])}-p,n,2.4));
      float x=8.7+p.x;
      float u=p.z-.301*x;
      float windowZ=clamp(floor((u+.015)/2.145)+.5,-2.5,2.5)*2.145;
      beam=sash(vec2(u-windowZ,p.y+.488*x-1.9),vec2(.577,.94),x);
      incoming=vec3(-x,2.17-p.y,-.301*x);
      sky=.84;
      corner=min(min(x-.24,-2.7-p.x),6.55-abs(p.z));
      contact=softBox(vec2(p.x+6.88,p.z),vec2(1.02,6.22),.47);
    }else if(p.x>3.542){
      incoming=vec3(6.12-p.x,2.1-p.y,-p.z);
      warm=1.38*pool(${vector(pendants.clinic[3])}-p,n,2.5);
      sky=.61;
      corner=min(6.8-abs(p.z),min(5.9+1.4*smoothstep(-2.5,-1.9,p.z)-p.x,p.x-3.54));
      contact=softBox(p.xz-vec2(5.35,6.),vec2(1.8,.56),.48);
    }else{
      vec3 work=${vector(inspection)}-p;
      vec3 bulb=${vector(pendants.clinic[0])}-p;
      warm=.93*pool(bulb,n,2.34);
      // The over-shelf strip is hooded. Light reaches the worktop and
      // the receipt seal but falls away before the partition behind it.
      vec3 strip=work;
      strip.x-=clamp(strip.x,-.45,.45);
      strip.z-=.28;
      warm+=.66*pool(strip,n,.91)*smoothstep(-.15,.26,work.z+.22);
      float z=p.z+6.8;
      incoming=vec3(-p.x,2.42-p.y,-z);
      sky=.72+.28*(1.-smoothstep(.3,5.,z));
      float u=p.x-1.24*z;
      sunSlope=vec2(-1.24,-1.)/1.626;
      beam=softBox(vec2(u,p.y+1.626*z-1.38),vec2(1.14,1.38),.096+.07*z);
      corner=min(min(3.42-p.x,p.x+2.7),min(6.52+p.z,abs(2.107-p.z)));
      contact=softBox(work.xz+vec2(0.,.211),vec2(2.03,.54),.38);
    }
  }else if(world.x< -57.){
    p=world-${vector(radio)};
    interior=enclosed(p,${extents(radio)},3.625);
    if(interior<=0.)return outside;
    vec3 lamp=${vector(radioBulb)}-p;
    warm=1.38*pool(lamp,n,1.21);
    float x=p.x+3.7;
    float u=p.z-x*.30;
    float v=p.y+x*.488-1.596;
    beam=sash(vec2(u+.437,v),vec2(.53,.711),x)
       +sash(vec2(u+2.312,v),vec2(.53,.711),x)
       +sash(vec2(u-2.353,v),vec2(.506,.71),x);
    incoming=vec3(-x,2.1-p.y,-.437-p.z);
    sky=.76;
    contact=softBox(p.xz-vec2(-.22,.06),vec2(1.23,.68),.39);
    corner=min(3.46-abs(p.x),3.96-abs(p.z));
  }else if(world.x< -38.){
    p=world-${vector(shelter)};
    interior=enclosed(p,${extents(shelter)},3.24+.19*(p.z+3.));
    interior*=smoothstep(.0,1.32,p.z+3.33)*smoothstep(.0,1.65,4.6-p.x);
    if(interior<=0.)return outside;
    incoming=vec3(.94,2.75-p.y,-3.55-p.z);
    sky=.93;
    warm=.91*(pool(${vector(pendants.ticket[0])}-p,n,1.9)+pool(${vector(pendants.ticket[1])}-p,n,1.9));
    corner=min(4.36+p.x,3.1-p.z);
    contact=softBox(p.xz-vec2(1.42,2.57),vec2(1.86,.38),.28);
  }else{
    p=world-${vector(cells.side_shelter)};
    interior=enclosed(p,vec2(2.4,1.95),2.92)*smoothstep(.1,1.68,p.z+1.95);
    if(interior<=0.)return outside;
    incoming=vec3(-1.,2.-p.y,-2.-p.z);
    sky=1.08;
    corner=1.76-p.z;
  }
  float bounceMask=1.;
  if(p.y<.11 && n.y>.7) {
    for(int i=0;i<OCCUPANT_COUNT;i++){
      vec3 q=occupants[i]-world;
      if(abs(q.y)>.32)continue;
      float footprint=dot(q.xz,q.xz)+3.*q.y*q.y;
      contact=max(contact,.64*(1.-smoothstep(.01,.193,footprint)));
      // Taper the window shadow along the same ray as the projected sash.
      // Stop it at the head and soften it with distance from the feet.
      float along=clamp(dot(q.xz,sunSlope)/dot(sunSlope,sunSlope),0.,1.58);
      vec2 separation=q.xz-along*sunSlope;
      float penumbra=.12+.14*along;
      float shadow=1.-smoothstep(.006,penumbra,dot(separation,separation));
      beam*=1.-.89*shadow;
      bounceMask=min(bounceMask,1.-.14*shadow);
    }
  }
  float windowFace=max(0.,dot(n,incoming)*inversesqrt(max(.001,dot(incoming,incoming))));
  vec3 reflected=ambient+sky*(.22+.78*windowFace)*vec3(.343,.41,.465);
  reflected*=.76+.24*smoothstep(-.09,1.33,corner);
  reflected+=vec3(.972,.719,.452)*warm;
  reflected+=vec3(.585,.543,.399)*beam*smoothstep(.08,.47,windowFace);
  vec3 indoor=(dye*reflected+vec3(.014,.021,.03))*bounceMask;
  indoor*=1.-.49*contact*(1.-smoothstep(.025,.22,p.y));
  return mix(outside,indoor,interior);
}
`
