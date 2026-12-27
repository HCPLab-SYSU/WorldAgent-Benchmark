import * as T from "three";
import { mergeGeometries } from "three/addons/utils/BufferGeometryUtils.js";
import { rug, silk } from "./textiles.js";
import { makeWindow } from "./window.js";

// The hall is a cutaway on a cabinetmaker's base, in metres. Front is +Z.
function paint(w, h, draw) {
  const page = document.createElement("canvas");
  page.width=w; page.height=h;
  draw(page.getContext("2d"), w, h);
  const tex=new T.CanvasTexture(page);
  tex.colorSpace=T.SRGBColorSpace;
  tex.anisotropy=4;
  return tex;
}
let seed=2397;
const random=()=> (seed = seed * 16807 % 2147483647) / 2147483647;
function parquet() {
  return paint(1536,1080,(g,w,h)=>{
    g.fillStyle="#3d2119"; g.fillRect(0,0,w,h);
    g.translate(w/2,h/2); g.rotate(Math.PI/4);
    function plank(x,y,dir) {
      g.save(); g.translate(x,y); g.rotate(dir);
      g.fillStyle="hsl("+(21+random()*7)+" 41% "+(32+random()*16)+"%)";
      g.fillRect(1,1,190.5,46.5);
      for(let j=0;j<58;j++){
        const u=random()*242-70, v=1+random()*45;
        g.fillStyle=random()<.5?"#39171026":"#ffda9822";
        g.fillRect(Math.max(1,u),v,Math.min(191,u+12+random()*85)-Math.max(1,u),random()*1.6);
      }
      g.fillStyle="#ffcb8155"; g.fillRect(1,1,189,1.4); g.restore();
    }
    for(let j=-6;j<=6;j++) for(let i=-25;i<=25;i++){
      const x=i*48, y=j*384-i*48;
      plank(x,y,0); plank(x+192,y+48,Math.PI/2);
    }
  });
}
// A miniature oil landscape above the telephone desk.
function landscape() {
  return paint(768,432,(g,w,h)=>{
    const sky=g.createLinearGradient(0,0,0,h);
    ["#485471","#e6ab7e","#fbe2af","#83a5ac","#34475c"].forEach((c,i)=>sky.addColorStop(i/4,c));
    g.fillStyle=sky; g.fillRect(0,0,w,h);
    g.fillStyle="#fff7cd";g.beginPath();g.arc(450,151,32,0,Math.PI*2);g.fill();
    for(let j=0;j<3;j++){
      g.fillStyle=["#8e7f83","#475c69","#253b43"][j];
      g.beginPath(); g.moveTo(0,255);
      for(let i=0;i<=w;i+=2){
        let edge=1-Math.sin(i*Math.PI/w);
        let y=183+j*40-edge*(105+55*Math.cos(i*.029+j)) + 14*Math.cos(i*.022+j*2) + random()*14;
        g.lineTo(i,y);
      }
      g.lineTo(w,258+j*10); g.lineTo(0,252+j*14); g.fill();
    }
    for(let i=0;i<950;i++){
      const x=random()*w, y=random()*144+288;
      g.fillStyle=Math.abs(x-460)<random()*65?"#ffd68bbd":"#b2bbbd55";g.fillRect(x,y,random()*30,1.4);
    }
    for(let i=0;i<39;i++){
      const x=(i%2?w:0)+(i%2?-1:1)*random()*234, height=(h*.15+random()*260)*(Math.abs(w/2-x)/(w/2));
      g.fillStyle=["#16262c","#132837","#203845"][i%3];
      for(let a=0;a<height;a+=3)g.fillRect(x-a*.18*random(),h-height+a,1+a*.33*random(),4);
    }
    for(let i=0;i<41000;i++){
      g.fillStyle=random()<.5?"#ffeecc11":"#32190019";g.fillRect(random()*w,random()*h,1+random()*5,random()*3);
    }
  });
}
function fade(color,opacity) {
  return paint(128,128,g=>{
    const grad=g.createRadialGradient(64,64,0,64,64,64);
    grad.addColorStop(0,color);grad.addColorStop(.39,color+opacity);grad.addColorStop(1,color+"00");
    g.fillStyle=grad;g.fillRect(0,0,128,128);
  });
}
export function glow(size) {
  const halo=new T.Sprite(new T.SpriteMaterial({map:fade("#ffc758","59"),
    blending:T.AdditiveBlending, depthWrite:false, transparent:true}));
  halo.scale.set(size,size,1);return halo;
}

export function hall(scene) {
  const bronze=0xb78548, brass=0xf2c276, walnut=0x713b28, trim=0x995637, dark=0x41241c, black=0x261d1b;
  const pieces=[];
  function mesh(geo,mat,x,y,z) {
    const m=new T.Mesh(geo,mat);
    m.position.set(x,y,z);scene.add(m);m.receiveShadow=true;return m;
  }
  // All solid joinery and carved mouldings share one draw call.
  function part(geo,c,x,y,z,rot=0){
    const col=new T.Color(c), a=new Float32Array(geo.attributes.position.count*3);
    for(let i=0;i<a.length;i+=3)col.toArray(a,i);
    geo.setAttribute("color",new T.BufferAttribute(a,3));
    geo.rotateZ(rot); geo.translate(x,y,z);pieces.push(geo);
  }
  const box=(x,y,z,w,h,d,c,rot=0)=>part(new T.BoxGeometry(w,h,d),c,x,y,z,rot);
  const ball=(x,y,z,r,c)=>part(new T.SphereGeometry(r,12,8),c,x,y,z);
  const column=(x,y,z,r,R,h,c)=>part(new T.CylinderGeometry(r,R,h,16),c,x,y,z);
  const panel=(tex,x,y,z,w,h,a=0,b=false)=>{
    const Mat=b ? T.MeshBasicMaterial:T.MeshLambertMaterial;
    const m=mesh(new T.PlaneGeometry(w,h),new Mat({map:tex}),x,y,z);
    m.rotation.y=a;return m;
  };
  for(const [y,h,s,col] of [[-.282,.07,.12,black],[-.24,.027,.17,walnut],[-.215,.023,.15,brass],
    [-.145,.13,.11,dark],[-.097,.012,.119,bronze],[-.07,.052,.19,walnut],[-.046,.015,.194,brass],[-.021,.037,.224,trim]])
    box(-.04,y,-.04,3.88+s,h,2.78+s,col);
  for(const x of [-1.72,1.65])for(const z of [-1.16,1.12]){
    column(x,-.343,z,.111,.081,.091,bronze);column(x,-.394,z,.079,.103,.037,dark);
    column(x,-.416,z,.104,.103,.016,brass);
  }
  panel(parquet(),0,0,0,3.8,2.7).rotation.x=-Math.PI/2;
  for (const [d,w,c] of [[0,.06,dark],[.053,.026,brass],[.081,.024,dark],[.106,.012,brass]]){
    box(0,.002,1.33-d,3.8-2*d,.008,w,c);
    box(1.88-d,.002,0,w,.008,2.7-2*d,c);
  }
  // Enclosed left and rear walls. u is distance along a wall, v its height.
  const paper=silk(T); paper.wrapS=paper.wrapT=T.RepeatWrapping;
  for(const end of [false,true]){
    const span=end?2.7:3.8;
    const timber=(u,v,z,w,h,d,c)=>end?
      box(-1.9+z,v,-u,d,h,w,c):box(u,v,-1.35+z,w,h,d,c);
    timber(0,1.47,-.064,span+.16,2.94,.126,dark);
    const tex=paper.clone();
    tex.repeat.set(span/.48,2.13/.64);tex.needsUpdate=true;
    panel(tex,end?-1.899:0,1.86,end?0:-1.349,span,2.13,end?Math.PI/2:0);
    timber(0,.45,.008,span,.90,.02,walnut);
    const n=end?5:7, cell=span/n;
    for(let j=0;j<n;j++){
      const x=(j+.5)*cell-span/2;
      timber(x,.47,.025,cell-.05,.61,.025,dark);
      timber(x,.47,.046,cell-.089,.568,.028,trim);
      timber(x,.47,.064,cell-.113,.541,.012,walnut);
      timber(x,.47,.073,cell-.164,.487,.017,dark);
      timber(x,.47,.083,cell-.189,.461,.025,walnut);
    }
    for(const [v,h,d,col] of [[.079,.158,.13,dark],[.15,.021,.148,trim],[.198,.05,.1,walnut],
      [.78,.046,.102,trim],[.814,.017,.11,brass],[.853,.063,.083,dark],[.9,.046,.135,trim],[.933,.017,.133,bronze],
      [2.772,.032,.052,brass],[2.811,.059,.09,walnut],[2.85,.019,.109,brass],[2.885,.05,.145,trim],
      [2.942,.076,.187,dark],[2.98,.024,.213,bronze],[3.025,.074,.248,walnut]])
      timber(0,v,(d-.124)/2,span+.23,h,d+.124,col);
    for(const u of [-span/2+.028,span/2-.028]){
      timber(u,1.505,.006,.192,3.02,.264,dark);
      timber(u,1.495,.135,.168,2.66,.043,trim);
      for(let j=-2;j<=2;j++)timber(u+j*.03,1.49,.16,.017,2.55,.012,walnut);
      for(const [y,h,w,c] of [[.134,.27,.24,walnut],[.28,.045,.251,bronze],[.32,.038,.23,trim],[2.67,.044,.21,bronze],
        [2.74,.108,.246,walnut],[2.809,.032,.272,brass],[2.897,.12,.305,trim],[3.011,.115,.333,dark]]){
        timber(u,y,.048,w,h,w,c);
      }
    }
  }
  const window=makeWindow(T);window.position.x=-1.898;window.rotation.y=Math.PI/2;scene.add(window);
  const rugWidth=2.35, rugDepth=1.36;
  const carpet=panel(rug(T),.26,.02,.375,rugWidth,rugDepth);carpet.rotation.x=-Math.PI/2;
  box(.26,.01,.375,rugWidth,.018,rugDepth,0x4b2924);
  for(const side of [-1,1])for(let j=0;j<95;j++)
    box(.26+side*1.196,.011,.375-.65+j*.01385,.039+random()*.027,.008,.01,0xe5c89c);
  const shadow=fade("#1d0802","ab");
  for(const [x,z,w,d,alpha] of [[-1,-.93,1.35,1.04,.94],[-1.14,.41,1.68,1.47,.95],
    [.32,-.89,2.24,1,.89],[1.42,-.69,1.02,1,.92],[-1.9,0,1.3,5,.82],[0,-1.32,6,1.35,.92]]){
    const item=mesh(new T.PlaneGeometry(w,d),new T.MeshBasicMaterial({map:shadow,opacity:alpha,
      transparent:true,depthWrite:false}),x,.024,z);item.rotation.x=-Math.PI/2;
  }
  // Frame, two brass sconces and their pools of light.
  const cx=.385,cy=2.035;
  box(cx,cy,-1.314,1.338,.83,.07,dark);
  for(const [border,width,c,z] of [[0,.04,bronze,-1.278],[.038,.034,brass,-1.259],
    [.071,.054,dark,-1.264],[.11,.02,bronze,-1.248],[.142,.05,brass,-1.251]]){
    for(const k of [-1,1]){
      box(cx,cy+k*(.404-border/2),z,1.32-border,width,.045,c);
      box(cx+k*(.644-border/2),cy,z,width,.793-border,.045,c);
    }
  }
  panel(landscape(),cx,cy,-1.235,1.154,.635,0,true);
  for(const x of [-.42,1.197]){
    const z=-1.094;
    column(x,1.885,-1.31,.061,.065,.30,bronze);
    box(x,1.807,-1.219,.034,.046,.245,bronze);
    ball(x,1.802,z,.05,brass);column(x,1.883,z,.021,.032,.16,bronze);
    column(x,1.959,z,.086,.032,.08,brass);
    const bulb=mesh(new T.SphereGeometry(.084,18,12),new T.MeshBasicMaterial({color:0xfff4c0}),x,2.075,z);
    bulb.scale.y=1.38;
    column(x,2.184,z,.04,.065,.035,bronze);ball(x,2.224,z,.027,brass);
    const light=new T.PointLight(0xffb355,.57,1.16,1.5);light.position.set(x,2.068,z+.07);scene.add(light);
    const aura=glow(.66);aura.position.set(x,2.071,z+.103);aura.material.opacity=.46;scene.add(aura);
  }
  const joinery=mesh(mergeGeometries(pieces),new T.MeshLambertMaterial({vertexColors:true}),0,0,0);
  joinery.castShadow=true;
  for(const part of pieces)part.dispose();
}
