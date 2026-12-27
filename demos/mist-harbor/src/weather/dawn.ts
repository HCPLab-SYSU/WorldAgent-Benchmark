import {
  BufferGeometry, DoubleSide, Float32BufferAttribute, Group, Mesh,
  ShaderMaterial, type IUniform, type Material,
} from 'three'
import { hazeGLSL } from '../paint.ts'
import { washes, washUniforms, skyWash, study } from './gouache.ts'

/** The same palette is used for rays in the real camera and the reflected
 * camera. Compute hues before converting to the renderer's working space. */
const morning = /* glsl */ `
  ${hazeGLSL}
  ${washUniforms}
  vec3 daylight(vec3 d) {
    float up = max(0.,d.y);
    float facing = pow(max(0.,dot(saltSun,d)),9.);
    vec3 blue = mix(vec3(.298,.56,.662),vec3(.132,.328,.438),smoothstep(.123,.69,up));
    vec3 air = mix(saltFog(d),blue,1.-exp(-up*8.3));
    float gap = length(d-saltSun);
    air += vec3(.209,.146,.105)*facing;
    air += vec3(.236,.202,.152)*exp(-8.*gap);
    air += vec3(.32,.281,.212)*exp(-37.*gap);
    ${skyWash}
    return mix(saltFog(d),air,smoothstep(.0,.058,up));
  }
`

function plane(geometry: BufferGeometry, shader: ShaderMaterial, name: string, order: number) {
  const mesh = new Mesh(geometry,shader)
  mesh.name = name
  mesh.userData.keepMaterial = true
  mesh.frustumCulled = false
  mesh.renderOrder = order
  return mesh
}

function sky() {
  const geometry = new BufferGeometry()
  geometry.setAttribute('position',new Float32BufferAttribute([-1,-1,0, 3,-1,0, -1,3,0],3))
  return plane(geometry,new ShaderMaterial({
    uniforms:washes(),
    depthWrite:false,
    vertexShader: /* glsl */ `
      varying vec3 viewRay;
      void main() {
        // The depth row of the projection can be oblique on the mirror pass.
        vec2 film = (position.xy+projectionMatrix[2].xy)
                  / vec2(projectionMatrix[0][0],projectionMatrix[1][1]);
        viewRay = (vec4(film,-1.,0.)*viewMatrix).xyz;
        gl_Position = vec4(position.xy,1.,1.);
      }
    `,
    fragmentShader: /* glsl */ `
      varying vec3 viewRay;
      ${morning}
      void main() {
        vec3 d = normalize(viewRay);
        float gap = distance(d,saltSun);
        float sun = 1.-smoothstep(.022,.023+max(.0003,fwidth(gap)),gap);
        vec3 col = mix(daylight(d),vec3(1.,.997,.939),sun);
        // A pale morning moon sits behind the stratus. Its lithographic
        // markings live in the sky, so they move correctly in the mirror.
        vec3 pole=normalize(vec3(-.892,.265,.452));
        vec3 lateral=normalize(cross(pole,vec3(0.,1.,0.)));
        vec2 q=vec2(dot(d,lateral),dot(d,cross(lateral,pole)))/.026;
        float disc=length(q);
        float mask=(1.-smoothstep(.974,1.008,disc))*step(.99,dot(d,pole));
        float seams=.047*sin(17.*q.x+5.*q.y)+.032*cos(21.*q.y-7.*q.x);
        float sea=min(length((q-vec2(.22,.19))*vec2(.78,1.36))-.38,
                      length((q-vec2(.46,-.16))*vec2(1.1,.71))-.29);
        sea=min(sea,length(q-vec2(-.31,.43))-.157);
        sea=min(sea,length(q-vec2(-.08,-.37))-.113);
        float face=.41-.094*(1.-smoothstep(-.023,.036,sea+seams))-.12*smoothstep(.42,.92,-q.x);
        col=mix(col,vec3(.898,.925,.917),mask*face);
        gl_FragColor = vec4(saltLinear(col),1.);
        #include <colorspace_fragment>
      }
    `,
  }),'Cold morning over the reach',990)
}

// A succession of deliberately uneven facets. Each cloud has a broken
// underside, a narrow lit rim and occasional pieces blowing off its edge.
function clouds(time: IUniform<number>) {
  const vertices: number[] = [], weights: number[] = []
  let seed = 1711
  const roll = () => (seed = (Math.imul(seed,22695477)+1)>>>0)/4294967296
  type Corner = [a:number, height:number]
  function tri(a: Corner,b: Corner,c: Corner,tone: number,alpha: number,drift:number) {
    for (const [az,alt] of [a,b,c]) {
      vertices.push(Math.cos(az),alt,Math.sin(az))
      weights.push(tone,alpha,drift)
    }
  }
  function fragment(az:number,alt:number,span:number,rise:number,alpha:number,drift:number,silver:boolean) {
    const lean = (roll()-.54)*rise*.74
    const stations = 4+Math.floor(roll()*4)
    const tone = .59+.29*roll()
    let roof: Corner = [az-span*.5,alt-lean*.5], lip = roof, toe = roof
    for (let i=1;i<=stations;i++) {
      const t = i===stations ? 1 : (i+roll()*.44-.22)/stations
      const x = az+(t-.5)*span, y = alt+lean*(t-.5)
      const h = Math.sin(t*Math.PI)*rise
      const a: Corner = [x+(roll()-.47)*h*.51,y+h*(.46+.51*roll())]
      const b: Corner = [x,y-h*(.04+.39*roll())]
      const c: Corner = [x+(.7-roll())*h*.68,y-h*(.52+.25*roll())]
      const bright = silver ? 1 : tone
      if (i>1) {
        tri(roof,lip,a,bright,alpha,drift)
        tri(lip,toe,b,.22,alpha*.83,drift)
      }
      if (i<stations) {
        tri(a,lip,b,bright,alpha,drift)
        tri(b,toe,c,.22,alpha*.83,drift)
      }
      roof=a; lip=b; toe=c
    }
  }

  // Each bank is continuous from the grey underside to the sunlit rim.
  // Smooth lobes overlap, with small notches left by the crosswind.
  function bank(az:number,alt:number,w:number,h:number,drift:number){
    const side=Math.sin(az*12.4)>.1?1:2
    const shoulders=Array.from({length:4},(_,i)=>[
      .12+.234*i+.084*roll(),.118+.115*roll(),(.46+.37*roll())*(i===side?1.43:i===1||i===2?.73:.53)
    ])
    const count=28+Math.ceil(w*35), tilt=(roll()-.56)*.36
    let previous:Corner[]=[]
    for(let i=0;i<=count;i++){
      const t=i/count, edge=Math.max(0,Math.sin(Math.PI*t))**.56
      const x=az+(t-.5)*w, y=alt+tilt*(t-.5)*h
      let crown=.11
      for(const [at,r,high] of shoulders){
        const u=(t-at)/r
        crown=Math.max(crown,high*Math.sqrt(Math.max(0,1-u*u)))
      }
      const rough=.027*Math.sin(43*t+az*27)+.09*(roll()-.5)
      const top=(crown+.12+rough)*Math.pow(edge,.54)
      const base=(-.27+.077*Math.sin(12*t+az)+rough*.62)*Math.pow(edge,.59)
      const row:Corner[]=[
        [x,y+h*base],
        [x,y+h*(base+.10*edge)],
        [x,y+h*(base+.18*edge+.18*top+.06*edge*Math.sin(t*29))],
        [x,y+h*(.57*top+.079*edge*Math.sin(31*t+az))],
        [x,y+h*(top-.12*edge)],
        [x,y+h*top],
      ]
      if(i){
        const colours=[.21,.34,.65,.87,1]
        for(let j=0;j<5;j++){
          const tone=colours[j]+.019*Math.sin(t*8+az*23)
          const alpha=(j===0?.55:j===4?.96:.85)*(.87+.13*edge)
          tri(previous[j],row[j],previous[j+1],tone,alpha,drift)
          tri(row[j],row[j+1],previous[j+1],tone,alpha,drift)
        }
      }
      previous=row
    }
  }
  // Bearings wrap around, so the sea is also composed when looking back
  // towards the clinic or out between the reefs. Leave clear sky by the sun.
  const banks = [
    [.19,.22,.23,.034],[.71,.39,.41,.059],[.89,.13,.10,.011],
    [1.11,.20,.28,.036],[1.77,.35,.24,.055],[1.96,.15,.25,.026],
    [2.15,.37,.37,.035],[2.38,.246,.24,.036],[2.81,.134,.10,.011],[3.06,.165,.21,.015],
    [2.246,.208,.204,.023],[2.308,.177,.074,.011],[2.398,.204,.093,.009],[2.968,.265,.193,.024],
    [2.905,.296,.259,.041],[3.03,.119,.213,.019],[3.46,.218,.19,.038],[.455,.156,.15,.012],
    [3.25,.27,.26,.033],[3.72,.26,.38,.036],[4.09,.17,.11,.014],
    [4.38,.23,.19,.032],[4.56,.31,.36,.058],[4.87,.13,.27,.015],
    [5.35,.23,.17,.025],[5.74,.17,.31,.022],[5.98,.37,.34,.068],
    [2.64,.212,.28,.018],[2.71,.189,.19,.015],[2.845,.255,.144,.018],
    [2.053,.167,.183,.016],[.79,.21,.148,.018],[.92,.224,.172,.027],
    [.385,.243,.129,.027],[.445,.269,.08,.012],[.68,.327,.135,.024],
    [1.485,.224,.219,.036],[1.582,.194,.097,.017],[1.68,.162,.156,.011],
    [2.055,.318,.228,.019],[2.269,.244,.116,.021],[2.48,.159,.072,.008],
    [2.947,.205,.184,.034],[3.486,.297,.242,.024],[3.628,.143,.309,.022],
    [4.26,.184,.127,.015],[5.153,.326,.091,.016],[5.605,.232,.186,.028],
  ]
  for (const [az,alt,w,h] of banks) {
    const drift = .00039+.00059*roll()
    fragment(az-.24*w,alt-.24*h,.92*w,.56*h,.48,drift,false)
    if(h>.016)bank(az+.043*w,alt,w*1.16,h*(1.08+.44*Math.sin(az*17.4)),drift)
    else fragment(az,alt,w,h,.79,drift,true)
    fragment(az+.14*w,alt-.48*h,.58*w,.155*h,.65,drift,true)
    if(roll()>.36)fragment(az+w*.67,alt+.08*h,.2*w,.16*h,.72,drift,true)
  }
  for (let j=0;j<76;j++) {
    const near = j<53
    fragment(roll()*6.283,near ? .027+roll()*.076 : .46+roll()*.69,
      .04+roll()*.18,near ? .002+roll()*.008 : .046+roll()*.05,
      near ? .24+.24*roll() : .5,.00064,false)
  }
  const geometry = new BufferGeometry()
  geometry.setAttribute('position',new Float32BufferAttribute(vertices,3))
  geometry.setAttribute('pigment',new Float32BufferAttribute(weights,3))
  return plane(geometry,new ShaderMaterial({
    uniforms:{seconds:time,...washes()},depthWrite:false,side:DoubleSide,
    vertexShader: /* glsl */ `
      uniform float seconds;
      attribute vec3 pigment;
      varying vec3 dir;
      varying vec2 tint;
      void main() {
        float a = seconds*pigment.z;
        dir = position;
        dir.xz = mat2(cos(a),sin(a),-sin(a),cos(a))*dir.xz;
        tint = pigment.xy;
        vec4 proj = projectionMatrix*vec4(mat3(viewMatrix)*dir,1.);
        gl_Position = proj.xyww;
      }
    `,
    fragmentShader: /* glsl */ `
      ${morning}
      varying vec3 dir;
      varying vec2 tint;
      void main() {
        vec3 d = normalize(dir);
        float facing = pow(max(0.,dot(saltSun,d)),7.);
        vec3 shade = mix(vec3(.408,.537,.64),vec3(.694,.69,.69),facing);
        vec3 edge = mix(vec3(.971,.938,.851),vec3(1.,.99,.928),facing);
        float lightness=tint.x;
        ${study?`
          // Pigment stays with the wind and changes with azimuth, never screen UV.
          vec2 fibre=vec2(dot(d.xz,vec2(.53,.84))*3.1, d.y*8.);
          vec3 dry=texture2D(brushSheet,fibre).rgb-.5;
          lightness+=gouache*(dry.r*.115+dry.b*.066);
        `:''}
        vec3 col = mix(daylight(d),mix(shade,edge,clamp(lightness,0.,1.)),tint.y*smoothstep(.015,.175,d.y));
        gl_FragColor = vec4(saltLinear(col),1.);
        #include <colorspace_fragment>
      }
    `,
  }),'Stratus and patches of sunlight',991)
}

/** Layered wisps follow the width of the bay rather than the camera. They
 * thin out near a close subject, and become transparent high above the sea. */
function vapor(time: IUniform<number>) {
  const vertices: number[] = [], coords: number[] = [], faces: number[] = []
  function wisp(x:number,z:number,length:number,h:number,angle:number,phase:number) {
    for (let i=0;i<=14;i++) {
      const k = vertices.length/3
      const t = i/14
      const l = (t-.5)*length, d = h*.56*Math.sin(5*t+phase)
      for (const v of [0,1]) {
        vertices.push(x+l*Math.cos(angle)-d*Math.sin(angle),h*v,z+l*Math.sin(angle)+d*Math.cos(angle))
        coords.push(t,v,phase)
      }
      if (i!==0) faces.push(k-2,k-1,k,k,k-1,k+1)
    }
  }
  for (let i=0;i<42;i++) {
    const a = i*2.4, r = 165+55*Math.sin(7.14*i)
    wisp(46+r*Math.cos(a),r*Math.sin(a),75+29*Math.sin(i),5+2*Math.cos(5*i),a+1.51,i)
  }
  wisp(92,-32,57,4.4,.46,4)
  wisp(58,-7,30,2.4,1.72,12)
  wisp(88,35,45,3.5,-.85,2)
  wisp(-26,-43,35,2.8,.19,6)
  wisp(-183,34,44,1.89,-.41,11)
  wisp(-361,-20,98,3.72,1.56,10)
  wisp(-268,-34,106,4.18,-.27,3)
  wisp(-289,41,76,2.5,.16,13)
  const geometry = new BufferGeometry()
  geometry.setAttribute('position',new Float32BufferAttribute(vertices,3))
  geometry.setAttribute('sail',new Float32BufferAttribute(coords,3))
  geometry.setIndex(faces)
  return plane(geometry,new ShaderMaterial({
    depthWrite:false,transparent:true,side:DoubleSide,forceSinglePass:true,
    uniforms:{seconds:time},
    vertexShader: /* glsl */ `
      attribute vec3 sail;
      varying vec3 vSurface;
      varying vec2 vSheet;
      uniform float seconds;
      void main() {
        vec3 p = position;
        p.xz += vec2(2.4,.87)*sin(seconds*.126+sail.z);
        p.y *= .84+.16*cos(22.*sail.x+sail.z+seconds*.26);
        vSurface=p;
        vSheet=sail.xy;
        gl_Position=projectionMatrix*viewMatrix*vec4(p,1.);
      }
    `,
    fragmentShader: /* glsl */ `
      ${hazeGLSL}
      varying vec3 vSurface;
      varying vec2 vSheet;
      void main() {
        float d = distance(cameraPosition,vSurface);
        vec3 dir = normalize(vSurface-cameraPosition);
        float f = smoothstep(13.,42.,d)*(1.-smoothstep(.23,.65,abs(dir.y)));
        f *= smoothstep(0.,.21,vSheet.y)*(1.-smoothstep(.21,1.,vSheet.y));
        f *= 1.-smoothstep(.06,.5,abs(vSheet.x-.5));
        gl_FragColor = vec4(saltLinear(saltFog(dir)*1.075),.106*f*(1.-smoothstep(28.,65.,abs(cameraPosition.y))));
        #include <colorspace_fragment>
      }
    `,
  }),'Veils over the bay',12)
}

export function dawn(time: IUniform<number>) {
  const group = new Group()
  group.name = 'Overcast and breaking light'
  group.add(sky(),clouds(time),vapor(time))
  return group
}

export function release(group: Group) {
  group.traverse(part => {
    if (!(part instanceof Mesh)) return
    part.geometry.dispose()
    const materials: Material[] = Array.isArray(part.material) ? part.material : [part.material]
    materials.forEach(m => m.dispose())
  })
  group.removeFromParent()
}
