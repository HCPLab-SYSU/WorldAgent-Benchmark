import * as T from "three";
import { GLTFLoader } from "three/addons/loaders/GLTFLoader.js";
import { hall, glow } from "./hall.js";
import { makeDesk } from "./desk.js";
import { makeCoat } from "./coat.js";

const views = {
  // pivot x,y,z, azimuth, elevation, horizontal and vertical fit
  hall:  [-.06,1.26,-.015, 25,21, 5.23,5.04],
  clock: [-.968,1.898,-.80, 6, 6, 1.65,1.61],
  phone: [.129,1.037,-.872, 16,22, 1.82,1.55],
  coat:  [1.22,1.22,-.742, 10,12, 2.12,2.22]
};
const clamp=(v,a,b)=>Math.min(b,Math.max(a,v));
const reduced=matchMedia("(prefers-reduced-motion: reduce)");
const rad=Math.PI/180;
// Keep the existing directional shadows, but light the unpainted model as
// plaster with a warm key and cool bounced light. No extra render targets.
function plaster(){
  const material=new T.MeshLambertMaterial({side:T.DoubleSide});
  material.onBeforeCompile=shader=>{
    shader.fragmentShader=shader.fragmentShader.replace("#include <opaque_fragment>",`
      vec3 n = inverseTransformDirection(normal, viewMatrix);
      vec3 pos = cameraPosition - (vec4(vViewPosition,0.0)*viewMatrix).xyz;
      float direct = dot(reflectedLight.directDiffuse, vec3(.28,.57,.15));
      float light = direct + .064 + n.y*.075 + abs(normal.z)*.069;

      // Soft contact along the skirting, corners and furniture footprints.
      vec2 walls = pos.xz + vec2(1.9,1.35);
      float corner = min(1.0-smoothstep(.04,.52,max(walls.x,walls.y)),
                         smoothstep(-.03,.08,pos.y));
      float floorMask = (1.0-smoothstep(.025,.10,abs(pos.y)))*max(n.y,0.0);
      float foot = min(length((pos.xz-vec2(-1.02,.43))*vec2(1.12,1.26)),
                       length((pos.xz-vec2(-.97,-.97))*vec2(1.7,2.2)));
      foot = min(foot,length((pos.xz-vec2(.36,-.92))*vec2(.84,1.8)));
      foot = min(foot,2.1*length(pos.xz-vec2(1.4,-.72)));
      float base = max(1.0-smoothstep(.32,1.0,foot),
                       1.0-smoothstep(.02,.40,min(walls.x,walls.y)));
      light -= .105*corner + floorMask*(.17 + .34*base);
      light -= .055*(1.0-smoothstep(.0,.14,abs(pos.y)))*(1.0-abs(n.y));
      vec3 slate = vec3(.037,.071,.121);
      vec3 chalk = vec3(.505,.557,.602);
      vec3 ivory = vec3(.984,.901,.754);
      vec3 shade = mix(slate,chalk,smoothstep(.005,.295,light));
      outgoingLight = mix(shade,ivory,smoothstep(.17,.695,light));
      // A hairline only on grazing silhouettes, independent of mesh topology.
      float edge = 1.0-smoothstep(.025,.22,abs(normal.z));
      outgoingLight = mix(outgoingLight,slate,.35*edge);
      #include <opaque_fragment>`);
  };
  return material;
}
export async function makeRoom(canvas,movePins,fail) {
  const context=canvas.getContext("webgl2",{alpha:true,antialias:true,powerPreference:"low-power"});
  if(!context)throw Error("3D context unavailable");
  const renderer=new T.WebGLRenderer({canvas,context,alpha:true,antialias:true});
  renderer.shadowMap.enabled=true;
  renderer.shadowMap.type=T.PCFSoftShadowMap;
  renderer.shadowMap.autoUpdate=false;
  renderer.shadowMap.needsUpdate=true;
  const scene=new T.Scene(),cam=new T.OrthographicCamera(-3,3,3,-3,.1,50);
  const loader=new GLTFLoader();
  const load=(name)=>loader.loadAsync(new URL("../cases/media/"+name+".glb",import.meta.url).href);
  const assets=Promise.all([load("clock"),load("armchair")]);
  hall(scene);
  const key=new T.DirectionalLight(0xffe5c0,2.03);
  key.position.set(1.5,5.7,3.4);
  key.castShadow=true;
  Object.assign(key.shadow.camera,{left:-3.4,right:3.4,top:3.25,bottom:-3.25,near:.2,far:13});
  key.shadow.mapSize.set(1536,1536);key.shadow.bias=-.00036;key.shadow.normalBias=.009;
  const sky=new T.HemisphereLight(0xfff3ef,0xe1bda1,1.28);
  const blue=new T.PointLight(0xafdfff,2.8,4.5,1.32);
  blue.position.set(-1.45,1.65,.13);
  const rim=new T.DirectionalLight(0xceddff,1.25);
  rim.position.set(-4,2.9,-3.6);
  scene.add(key,sky,blue,rim);
  const desk=makeDesk(T),stand=makeCoat(T);
  desk.group.position.set(.357,0,-.92);
  stand.group.position.set(1.405,0,-.72);
  const [{scene:clock},{scene:chair}]=await assets;
  clock.scale.setScalar(1.118);clock.position.set(-.971,0,-.971);
  chair.position.set(-1.025,.027,.43);chair.rotation.y=1.12;
  const hour=clock.getObjectByName("vintage_grandfather_clock_01_HourHand");
  const minute=clock.getObjectByName("vintage_grandfather_clock_01_MinuteHand");
  const glass=new T.MeshPhongMaterial({color:0xadc7e7,shininess:80,transparent:true,opacity:.105,depthWrite:false});
  for(const obj of [chair,clock,desk.group,stand.group]){
    obj.traverse(m=>{
      if(!m.isMesh)return;
      if(m.material.name.endsWith("_glass")) {m.material=glass;return;}
      m.castShadow=m.receiveShadow=true;
      if(obj===clock)m.material.metalness=.28;
    });
    scene.add(obj);
  }
  const shine=glow(.55),indicator=new T.PointLight(0xff9a1c,0,.64,1.8);
  shine.position.copy(desk.lamp.position);shine.position.z+=.062;
  indicator.position.copy(shine.position);indicator.position.y+=.034;
  desk.group.add(shine,indicator);
  const pins=[[-.97,2.159,-.72],[-.07,1.25,-.84],[1.413,1.60,-.515]].map(p=>new T.Vector3(...p));
  let aspect=1, pose=views.hall.slice(),view="hall",frame,drag;
  const root=canvas.closest("#manor"),stage=canvas.closest(".em-stage");
  let fraction=clamp(parseFloat(root?.style.getPropertyValue("--em-split"))/100||0,0,1);
  let sliceFrame,clay;
  function renderSlice(){
    if(!fraction || !stage) return renderer.render(scene,cam);
    // Map the control's stage coordinate into the smaller, centered scene canvas.
    const outer=stage.getBoundingClientRect(),inner=canvas.getBoundingClientRect();
    if(!inner.width)return;
    const cut=clamp((outer.left+outer.width*fraction-inner.left)/inner.width,0,1);
    if(!cut)return renderer.render(scene,cam);
    if(!clay){
      clay=plaster();
      // Only solid geometry and the directional lights belong in the maquette.
      // Keep the glass, halo sprites and flat contact-shadow cards out of it.
      scene.traverse(obj=>{
        if((obj.isMesh && !obj.material.transparent) || obj.isDirectionalLight || obj.isHemisphereLight)
          obj.layers.enable(1);
      });
    }
    const w=canvas.width/renderer.getPixelRatio(),h=canvas.height/renderer.getPixelRatio();
    const edge=Math.round(cut*canvas.width)/renderer.getPixelRatio();
    // Refresh the shared shadow map once, with no scissor. Subsequent draws only
    // shade the visible portion of each material pass, with identical projections.
    if(renderer.shadowMap.needsUpdate)renderer.render(scene,cam);
    else if(edge<w){
      renderer.setScissor(edge,0,w-edge,h);
      renderer.setScissorTest(true);
      renderer.render(scene,cam);
    }
    renderer.setScissor(0,0,edge,h);
    renderer.setScissorTest(true);
    const mask=cam.layers.mask;
    cam.layers.set(1);
    scene.overrideMaterial=clay;
    try {renderer.render(scene,cam)}
    finally {
      scene.overrideMaterial=null;
      cam.layers.mask=mask;
      renderer.setScissorTest(false);
    }
  }
  function slice(ev){
    const next=clamp(Number(ev.detail?.fraction)||0,0,1);
    if(fraction===next)return;
    fraction=next;
    if(!sliceFrame)sliceFrame=requestAnimationFrame(()=>{
      sliceFrame=0;
      if(canvas.clientWidth)renderSlice();
    });
  }
  root?.addEventListener("em-slice",slice);
  function draw(){
    const [x,y,z,a,e,w,h]=pose, ax=a*rad, el=e*rad;
    const width=Math.max(w,h*aspect);
    cam.left=-width/2;cam.right=width/2;cam.top=width/(2*aspect);cam.bottom=-cam.top;
    cam.position.set(x+9*Math.sin(ax)*Math.cos(el),y+9*Math.sin(el),z+9*Math.cos(ax)*Math.cos(el));
    cam.lookAt(x,y,z);cam.updateProjectionMatrix();cam.updateMatrixWorld();
    renderSlice();
    movePins(pins.map(v=>{ const p=v.clone().project(cam);return [(p.x+1)*50,(1-p.y)*50]; }));
  }
  function resize(){
    if(!canvas.clientWidth || !canvas.clientHeight)return;
    const w=canvas.clientWidth,h=canvas.clientHeight;
    aspect=w/h;
    renderer.setPixelRatio(Math.min(2,window.devicePixelRatio||1,1520/Math.max(w,h)));
    renderer.setSize(w,h,false);draw();
  }
  function time(hallMinute,lit,taken){
    hour.rotation.z=-.824-(hallMinute%720)*Math.PI/360;
    minute.rotation.z=-2.397-(hallMinute%60)*Math.PI/30;
    shine.visible=lit;
    desk.lamp.material.emissiveIntensity=lit?1.85:.035;
    indicator.intensity=lit?.145:0;
    if(stand.coat.visible===taken)renderer.shadowMap.needsUpdate=true;
    stand.coat.visible=!taken;
    draw();
  }
  function inspect(name,instant=false){
    view=name;
    const start=performance.now(),prev=pose.slice(),next=views[name];
    cancelAnimationFrame(frame);
    const tick=now=>{
      const t=instant||reduced.matches?1:clamp((now-start)/760,0,1);
      const f=t*t*(3-2*t);
      pose=prev.map((x,i)=>x+(next[i]-x)*f);
      draw();
      if(t<1)frame=requestAnimationFrame(tick);
    };
    tick(start);
  }
  function turn(a,e){
    cancelAnimationFrame(frame);
    // Finish the dolly if a drag interrupts a move between evidence views.
    pose=views[view].slice();
    pose[3]=clamp(a,view==="hall"?-6:-30,view==="hall"?61:46);
    pose[4]=clamp(e,3,view==="hall"?44:38);
    draw();
  }
  canvas.addEventListener("pointerdown",ev=>{
    if(!ev.isPrimary || ev.button!==0)return;
    canvas.setPointerCapture(ev.pointerId);
    drag={x:ev.clientX,y:ev.clientY,a:pose[3],e:pose[4],touch:ev.pointerType==="touch"};
  });
  canvas.addEventListener("pointermove",ev=>{
    if(!drag || !ev.isPrimary)return;
    const {x,y,a,e,touch}=drag;
    turn(a+(x-ev.clientX)*90/canvas.clientWidth,e+(touch?0:(ev.clientY-y)*.12));
  });
  canvas.addEventListener("lostpointercapture",()=>{drag=null});
  canvas.addEventListener("keydown",ev=>{
    if(!["ArrowLeft","ArrowRight","ArrowUp","ArrowDown","Home"].includes(ev.key))return;
    ev.preventDefault();
    if(ev.key==="Home")inspect(view);
    else turn(pose[3]+(ev.key==="ArrowLeft"?-6:ev.key==="ArrowRight"?6:0),
      pose[4]+(ev.key==="ArrowUp"?4:ev.key==="ArrowDown"?-4:0));
  });
  const observer=new ResizeObserver(resize);observer.observe(canvas);
  canvas.addEventListener("webglcontextlost",()=>{
    cancelAnimationFrame(frame);cancelAnimationFrame(sliceFrame);
    root?.removeEventListener("em-slice",slice);observer.disconnect();fail();
  });
  resize();
  return {inspect,time};
}
