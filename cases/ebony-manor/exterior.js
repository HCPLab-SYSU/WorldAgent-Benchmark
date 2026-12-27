// Opt-in exterior of the native game. See model/manor/pack-estate.py.
// HarborThree comes from the same bundle as the homepage lock experiment.
export async function loadEstate(url,signal){
  const response=await fetch(url,{signal});
  if (!response.ok) throw Error("Estate unavailable");
  return new Response(response.body.pipeThrough(new DecompressionStream("gzip"))).arrayBuffer();
}
// A drafting pen follows architectural breaks, not the tessellation.
// Flat faces share index pairs across internal diagonals. Keep only the
// outline of each plane and omit small tiles, needles and metalwork.
function architecturalEdges(position,normal,paint,indices,minLength){
  const count=position.length/3;
  const edges=new Map();
  const marks=new Uint8Array(indices.length/3);
  for(let i=0;i<indices.length;i+=3){
    for(let k=0;k<3;k++){
      const a=indices[i+(k+1)%3],b=indices[i+(k+2)%3];
      const dx=position[a*3]-position[b*3];
      const dy=position[a*3+1]-position[b*3+1];
      const dz=position[a*3+2]-position[b*3+2];
      if(dx*dx+dy*dy+dz*dz<minLength*minLength)continue;
      const key=Math.min(a,b)*count+Math.max(a,b);
      if(edges.has(key))edges.delete(key);
      else edges.set(key,i+k);
    }
  }
  for(const edge of edges.values())marks[Math.floor(edge/3)]|=1<<(edge%3);
  // Only split vertices where a pen stroke is required.
  let size=count;
  for(const mask of marks)if(mask)size+=3;
  const xyz=new Float32Array(size*3),nrm=new Int8Array(size*3);
  const tint=new Uint8Array(size*4),pen=new Uint8Array(size*3).fill(1);
  xyz.set(position);nrm.set(normal);tint.set(paint);
  let dest=count;
  for(let face=0;face<marks.length;face++){
    const mask=marks[face];
    if(!mask)continue;
    for(let j=0;j<3;j++,dest++){
      const id=face*3+j,src=indices[id];
      for(let k=0;k<3;k++){
        xyz[dest*3+k]=position[src*3+k];
        nrm[dest*3+k]=normal[src*3+k];
        if(j!==k && (mask&(1<<k)))pen[dest*3+k]=0;
      }
      for(let k=0;k<4;k++)tint[dest*4+k]=paint[src*4+k];
      indices[id]=dest;
    }
  }
  return {xyz,nrm,tint,pen};
}
export function exterior(canvas,buffer,onLost){
  const T=window.HarborThree;
  const gl=canvas.getContext("webgl2",{alpha:true,antialias:true,powerPreference:"low-power"});
  if (!gl) throw Error("WebGL 2 unavailable");
  const scene=new T.Scene();
  const renderer=new T.WebGLRenderer({alpha:true,canvas,context:gl,antialias:true});
  const shadows=renderer.shadowMap;
  shadows.enabled=true;
  shadows.type=T.PCFSoftShadowMap;
  shadows.autoUpdate=false;
  shadows.needsUpdate=true;
  let closed=false;
  const lost=()=>{ if (!closed) onLost() };
  canvas.addEventListener("webglcontextlost",lost);
  const sun=new T.DirectionalLight(0xafd3ff,1.17);
  sun.position.set(-33,46,20);
  sun.target.position.set(2,0,11);
  sun.castShadow=true;
  Object.assign(sun.shadow.camera,{left:-46,right:46,top:42,bottom:-42,near:1,far:145});
  const map=matchMedia("(max-width:720px)").matches ? 1024 : 2048;
  sun.shadow.mapSize.set(map,map);
  sun.shadow.bias=-.00035;
  sun.shadow.normalBias=.035;
  scene.add(sun,sun.target,new T.HemisphereLight(0xadd9ff,0x30517c,.78));

  // One pass for both materials. A white Lambert surface receives the same
  // lights, normals and cast shadows, without the painted colors or lanterns.
  const cut={value:0},ink={value:false},penWidth={value:1};
  const root=canvas.closest("#manor");
  function clay(shader,architectural=false){
    shader.uniforms.estateCut=cut;
    shader.uniforms.estateInk=ink;
    shader.uniforms.penWidth=penWidth;
    shader.vertexShader=(architectural?'attribute vec3 pen;\n':'')+
      'varying vec3 vPen;varying float vHeight;varying float vRecess;\n'+shader.vertexShader
      .replace('#include <project_vertex>',[
        '#include <project_vertex>',
        architectural?'vPen=pen;':'vPen=vec3(1.);',
        architectural?'vRecess=paint.a>=32.&&paint.a<=37.&&paint.a!=36.?1.:0.;':'vRecess=0.;',
        '#ifdef USE_INSTANCING',
        'vHeight=(instanceMatrix*vec4(position,1.)).y;',
        'vRecess=abs(paint.a-36.)<.5?0.:1.;',
        '#else',
        'vHeight=(modelMatrix*vec4(position,1.)).y;',
        '#endif'
      ].join('\n'));
    shader.fragmentShader=
      'uniform float estateCut;uniform bool estateInk;uniform float penWidth;\n'+
      'varying vec3 vPen;varying float vHeight;varying float vRecess;\n'+shader.fragmentShader
      .replace('#include <color_fragment>',[
        '#include <color_fragment>',
        'bool isClay=gl_FragCoord.x<estateCut;',
        'if(isClay)diffuseColor.rgb=vec3(1.);'
      ].join('\n'))
      .replace('#include <colorspace_fragment>',`
        #include <colorspace_fragment>
        vec3 penDistance=vPen/max(fwidth(vPen),vec3(.00001));
        float edge=min(penDistance.x,min(penDistance.y,penDistance.z));
        float heightWidth=max(fwidth(vHeight),.025);
        if(isClay){
          vec3 face=inverseTransformDirection(normal,viewMatrix);
          float key=dot(outgoingLight,vec3(.2126,.7152,.0722));
          float rim=pow(1.-clamp(abs(normal.z),0.,1.),3.);
          float side=dot(face,normalize(vec3(-.6,.78,.18)));
          float contact=1.-smoothstep(.04,1.45,vHeight);
          float light=clamp(.21+smoothstep(.065,.39,key)*.61+side*.18,0.,1.);
          light*=1.-.18*contact-.64*vRecess;
          float stroke=1.-smoothstep(.035,.89*penWidth,edge);
          #ifdef USE_INSTANCING
            // Snow shelves keep their pale faces. Dark branch undersides
            // describe their contours without a mesh of overlapping needles.
            stroke=max(.69*vRecess,.52*(1.-smoothstep(.04,.69*penWidth,edge)));
          #endif
          if(vHeight<-.10){
            float rail=min(abs(vHeight+.25),abs(vHeight+1.7))/heightWidth;
            stroke=1.-smoothstep(.1,1.1*penWidth,rail);
          }
          if(estateInk){
            vec3 wash=mix(vec3(.07,.16,.25),vec3(.22,.41,.54),light);
            gl_FragColor.rgb=mix(wash,vec3(.99,.935,.80),stroke*.78+rim*.16);
          }else{
            vec3 wash=mix(vec3(.51,.65,.75),vec3(.99,.98,.93),sqrt(light));
            if(vHeight<.10)wash=mix(vec3(.62,.76,.85),vec3(.984,.975,.926),smoothstep(.17,.36,key));
            if(vHeight<-.10)wash=vec3(.82,.87,.90);
            gl_FragColor.rgb=mix(wash,vec3(.063,.198,.325),stroke*.84+rim*.15);
          }
        }`);
  }
  // The final byte of each color contains a game material ID, not opacity.
  const house=new T.MeshLambertMaterial({side:T.DoubleSide});
  house.onBeforeCompile=shader=>{
    clay(shader,true);
    shader.vertexShader='attribute vec4 paint;varying vec3 tint;varying vec3 lamp;varying vec3 point;\n'+shader.vertexShader.replace('#include <begin_vertex>',[
      '#include <begin_vertex>',
      'point=position;',
      'tint=pow(max(paint.rgb/255.0+.055,vec3(0.))/1.055,vec3(2.4));',
      'lamp=vec3(0.);',
      'int tag=int(paint.a+.5);',
      'if(tag==36)tint=vec3(.768,.888,1.);',
      'if(tag<=13)tint*=tag==13?.43:.36;',
      'if(tag>=32 && tag<=37 && tag!=36){',
      '  tint=vec3(.165,.055,.024);',
      '  float v=(tag==37?1.75:tag==35?.43:.90)*(.74+.26*sin(floor(dot(point,vec3(.3,.17,.2))+.5)*8.));',
      '  lamp=vec3(1.7,.61,.165)*v;',
      '}'
    ].join('\n'));
    shader.fragmentShader='varying vec3 tint;varying vec3 lamp;varying vec3 point;\n'+shader.fragmentShader.replace('#include <opaque_fragment>',[
      'if(!isClay){',
      'outgoingLight=outgoingLight*tint+lamp;',
      'float lowH=exp(-abs(point.y-1.5)*.9);',
      'outgoingLight+=vec3(.094,.036,.007)*(lowH+.85*exp(-abs(point.y-6.15)*1.5))*clamp((abs(point.x)+abs(point.z-13.5)-3.)*.2,0.,1.)*(.54+.46*cos(point.x*1.37+point.z*1.28));',
      'outgoingLight+=vec3(.18,.083,.014)*exp(-pow(length(vec2(point.x,point.y-15.8))*.46,2.))*step(point.z,4.3);',
      '}',
      '#include <opaque_fragment>'
    ].join('\n'));
  };
  const ground=house.clone();
  ground.onBeforeCompile=shader=>{
    house.onBeforeCompile(shader);
    shader.fragmentShader=shader.fragmentShader.replace('#include <opaque_fragment>',[
      'if(abs(point.x-2.5)>30.5 || abs(point.z-12.5)>30.5)discard;',
      'float glow=0.;',
      'for(int i=0;i<4;i++){',
      ' vec2 p=vec2(abs(point.x)-2.5,point.z-(14.+float(i)*5.));',
      ' glow+=exp(-.24*dot(p,p));',
      '}',
      'if(!isClay)outgoingLight+=glow*vec3(.6,.22,.044);',
      '#include <opaque_fragment>'
    ].join('\n'));
  };

  let offset=0;
  function take(Type,length){
    const array=new Type(buffer,offset,length);
    offset+=array.byteLength;
    return array;
  }
  const [version,count]=take(Uint32Array,2);
  if(version!==1)throw Error("Unknown mesh");
  const trees=take(Float32Array,count*4);
  for(let group=0;group<3;group++){
    const [n,m]=take(Uint32Array,2);
    const points=take(Int16Array,n*3),dirs=take(Int8Array,n*3),rgb=take(Uint8Array,n*4);
    offset=(offset+3)&~3;
    const delta=take(Int32Array,m);
    const g=new T.BufferGeometry();
    const pos=new Float32Array(3*n),norm=new Int8Array(3*n),color=new Uint8Array(4*n);
    for(let axis=0;axis<3;axis++){
      let v=0;
      for(let i=0;i<n;i++){
        const j=axis*n+i;
        v=(v+points[j])<<16>>16;
        pos[i*3+axis]=v/512;
        norm[i*3+axis]=dirs[j];
        color[i*4+axis]=rgb[j];
      }
    }
    for(let i=0;i<n;i++)color[i*4+3]=rgb[i+3*n];
    const index=new Uint32Array(m);
    for(let i=0,k=0;i<m;i++)index[i]=k+=delta[i];
    const {xyz,nrm,tint,pen}=architecturalEdges(pos,norm,color,index,[1.1,2,.39][group]);
    g.setAttribute("position",new T.BufferAttribute(xyz,3));
    g.setAttribute("normal",new T.BufferAttribute(nrm,3,true));
    g.setAttribute("paint",new T.BufferAttribute(tint,4));
    g.setAttribute("pen",new T.BufferAttribute(pen,3));
    g.setIndex(new T.BufferAttribute(index,1));
    let mesh;
    if(group===2){
      mesh=new T.InstancedMesh(g,house,count);
      const tree=new T.Object3D();
      for(let i=0;i<count;i++){
        const k=i*4;
        tree.position.set(trees[k],0,trees[k+1]);
        tree.rotation.y=trees[k+3];
        tree.scale.setScalar(trees[k+2]);
        tree.updateMatrix();
        mesh.setMatrixAt(i,tree.matrix);
      }
    }else mesh=new T.Mesh(g,group===1?ground:house);
    mesh.castShadow=mesh.receiveShadow=true;
    scene.add(mesh);
  }
  for(const [y,depth,col] of [[-.50,.82,0xa2b6da],[-1.17,.54,0x365775],[-1.51,.13,0xf4d480],[-1.76,.4,0x365775]]){
    const mesh=new T.Mesh(new T.BoxGeometry(61,depth,61),new T.MeshLambertMaterial({color:col}));
    mesh.material.onBeforeCompile=shader=>clay(shader);
    mesh.position.set(2.5,y,12.5);
    mesh.receiveShadow=true;
    scene.add(mesh);
  }
  const cam=new T.OrthographicCamera(-44,44,32,-32,.1,310);
  function draw(angle,elevation,fraction=0){
    if(closed)return;
    const width=Math.min(1350,Math.round(canvas.clientWidth*Math.min(devicePixelRatio,1.75)));
    if(width<2)return;
    const height=Math.round(width*canvas.clientHeight/canvas.clientWidth);
    if(canvas.width!==width||canvas.height!==height)renderer.setSize(width,height,false);
    ink.value=Boolean(root?.classList.contains("em-ink"));
    penWidth.value=Math.max(.85,width/canvas.clientWidth);
    // The orbit canvas extends past both edges of the slider's stage.
    if(fraction>0&&fraction<1){
      const stage=canvas.parentElement.getBoundingClientRect();
      const box=canvas.getBoundingClientRect();
      cut.value=(stage.left+stage.width*fraction-box.left)*width/box.width;
    }else cut.value=fraction>=1?width:0;
    const az=angle*Math.PI/180,el=elevation*Math.PI/180;
    const halfW=Math.max(44,(43.5*Math.sin(el)+5)*width/height);
    Object.assign(cam,{left:-halfW,right:halfW,top:halfW*height/width,bottom:-halfW*height/width});
    cam.updateProjectionMatrix();
    cam.position.set(2.5+130*Math.sin(az)*Math.cos(el),2.7+130*Math.sin(el),12.5+130*Math.cos(az)*Math.cos(el));
    cam.lookAt(2.5,2.7,12.5);
    renderer.render(scene,cam);
  }
  function dispose(){
    closed=true;
    canvas.removeEventListener("webglcontextlost",lost);
    scene.traverse(obj=>{
      obj.geometry?.dispose();
      obj.material?.dispose();
      if(obj.isInstancedMesh)obj.dispose();
    });
    sun.shadow.dispose();
    renderer.dispose();
    if(!gl.isContextLost())renderer.forceContextLoss();
  }
  return {draw,dispose};
}
