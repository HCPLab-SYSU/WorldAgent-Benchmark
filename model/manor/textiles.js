// Both patterns use metre-scaled artwork. Tile boundaries fall on the centres
// of the damask motifs so the four corners form one complete palmette.
const tau = Math.PI * 2;
function cloth(T,w,h,tile=false) {
  const canvas=document.createElement("canvas");
  canvas.width=w;
  canvas.height=h;
  const c=canvas.getContext("2d",{alpha:false});
  c.lineJoin=c.lineCap="round";
  const paths=new Map();
  function path(d,fill,edge,weight=1){
    if(!paths.has(d)) paths.set(d,new Path2D(d));
    const shape=paths.get(d);
    if(fill){ c.fillStyle=fill; c.fill(shape); }
    if(edge){ c.strokeStyle=edge; c.lineWidth=weight; c.stroke(shape); }
  }
  function at(x,y,angle,s,draw,sy=s) {
    c.save();
    c.translate(x,y);
    if(angle) c.rotate(angle);
    c.scale(s,sy);
    draw();
    c.restore();
  }
  function dot(x,y,r,colour) {
    c.fillStyle=colour;
    c.beginPath();
    c.arc(x,y,r,0,tau);
    c.fill();
  }
  function solid(inset,colour){
    c.fillStyle=colour;
    c.fillRect(inset,inset,w-2*inset,h-2*inset);
  }
  function finish(name) {
    // Slubs along the weft, alternating yarn crossings, and slight changes
    // in the dye. A small repeating grain keeps the canvas readback-free.
    const threads=document.createElement("canvas");
    threads.width=tile?96:188;
    threads.height=tile?128:136;
    const ctx=threads.getContext("2d");
    const pixels=ctx.createImageData(threads.width,threads.height);
    let seed=62891;
    const rand=()=>((seed=Math.imul(1664525,seed)+1013904223>>>0)/4294967296)-.5;
    for(let y=0,i=0;y<threads.height;y++){
      const dye=rand()*12;
      for(let x=0;x<threads.width;x++,i+=4){
        const knot=((x>>1)+(y>>1))%2;
        const relief=(knot?x:y)%2===0?10:-10;
        const v=(relief+dye+rand()*29)*(tile?.42:1);
        pixels.data[i]=pixels.data[i+1]=pixels.data[i+2]=v>0?255:0;
        pixels.data[i+3]=Math.abs(v);
      }
    }
    ctx.putImageData(pixels,0,0);
    solid(0,c.createPattern(threads,"repeat"));
    const t=new T.CanvasTexture(canvas);
    t.name=name;
    t.colorSpace=T.SRGBColorSpace;
    t.anisotropy=8;
    if(tile) t.wrapS=t.wrapT=T.RepeatWrapping;
    return t;
  }
  return {c,at,path,dot,solid,finish};
}

export function silk(T) {
  const {at,path,dot,solid,finish}=cloth(T,384,512,true);
  const ground="#206466",shade="#134f53",leaf="#46786c",glint="#8d946e",edge="#65866e";
  solid(0,ground);
  // A quarter of the ogee. The neighbouring repeat supplies the other half.
  function quarter(){
    path("M0 -256 C43 -140 149 -116 192 0",null,shade,7);
    path("M0 -256 C43 -140 149 -116 192 0",null,edge,1.6);
    for(let i=1;i<14;i++){
      const v=i/14, u=1-v;
      const x=129*v*u*u+447*u*v*v+192*v*v*v;
      const y=-256*u*u*u-420*u*u*v-348*u*v*v;
      dot(x,y,i%2?1.45:2.5,glint);
    }
  }
  function half(){
    // Acanthus scroll with a hollow eye and lobed return.
    path("M2 81 C21 24 53 88 94 52 C128 21 117 -26 89 -25 C65 -24 65 3 83 1 C67 23 45 -12 67 -35 C89 -60 131 -36 135 1 Q145 -6 145 -21 Q163 8 137 29 Q151 28 158 20 Q155 46 119 51 Q126 56 140 54 Q122 74 87 67 Q94 75 108 78 Q91 88 64 74 Q68 83 79 90 C44 89 26 53 2 81 Z",leaf,shade,3);
    path("M8 70 C26 42 65 84 102 49 C150 4 100 -61 79 -26",null,edge,3);
    path("M113 34 Q131 27 142 9 M93 56 Q114 62 127 59 M61 63 Q80 78 92 78",null,glint,1.4);
    path("M15 47 C50 11 112 48 94 -8 Q129 31 78 44 Q46 48 15 47 Z",edge,shade,2);
    path("M11 41 Q28 15 61 23 Q36 24 11 41 Z",glint);
    dot(93,-10,7,shade);
    dot(93,-10,4,glint);
    // Rising sprays below the lattice.
    path("M6 20 C75 -12 24 -70 86 -69 Q80 -52 67 -47 Q99 -57 107 -43 Q112 -79 67 -87 Q79 -89 85 -100 Q55 -116 41 -80 Q44 -92 39 -111 C8 -78 56 -21 6 20 Z",leaf,shade,3);
    path("M10 14 C54 -16 21 -102 88 -70 M40 -57 Q59 -89 70 -94",null,edge,2);
    path("M112 -66 Q127 -47 121 -35 Q148 -28 149 -9 Q159 -37 112 -66 Z",edge,shade,2);
    // Open fan at the bottom of the motif.
    path("M0 179 C23 155 11 119 67 99 C68 112 56 123 49 127 Q64 122 75 108 C81 137 37 154 28 155 Q36 156 47 152 Q32 174 0 179 Z",leaf,shade,3);
    path("M7 171 Q22 156 34 135 Q46 116 58 111",null,edge,2);
    path("M5 110 Q39 92 16 75 Q48 86 52 99 Q30 102 5 124 Z",edge,shade,2);
    path("M2 -46 C27 -93 12 -138 37 -136 C46 -134 37 -104 28 -91 Q41 -111 57 -111 Q57 -151 8 -160 Z",leaf,shade,3);
    path("M12 -140 Q32 -159 45 -130",null,glint,1.8);
    path("M0 0 Q35 -36 20 -76 Q0 -51 0 -34 Z",edge,shade,2);
  }
  function motif(){
    for(const s of [-1,1]){
      at(0,0,0,s,quarter,1);
      at(0,0,0,s,quarter,-1);
      at(0,0,0,s,half,1);
    }
    path("M0 -213 C-8 -179 -39 -171 0 -124 C39 -171 8 -179 0 -213 Z",edge,shade,3);
    path("M0 -190 Q-16 -163 0 -142 Q16 -163 0 -190 Z",ground);
    path("M0 -178 V-131 M0 -89 V-17",null,glint,1.8);
    path("M0 -13 C-22 10 -14 23 0 35 C14 23 22 10 0 -13 Z",leaf,shade,2);
    path("M0 -2 L7 11 L0 24 L-7 11 Z",glint);
    for(const y of [46,58,70,83,97])dot(0,y,y===70?5:2.5,glint);
    path("M0 112 Q-23 132 0 160 Q23 132 0 112 Z",edge,shade,2);
    path("M0 183 Q-16 193 0 219 Q16 193 0 183 Z",leaf,shade,2);
    dot(0,196,3,glint);
    for(const y of [-256,256]){
      dot(0,y,10,shade);
      dot(0,y,6,edge);
      dot(0,y,3,glint);
    }
  }
  for(const [x,y] of [[0,0],[384,0],[0,512],[384,512],[192,256]])
    at(x,y,0,1,motif);
  return finish("Peacock silk • acanthus damask");
}

export function rug(T) {
  const w=1880,h=1088;
  const {c,at,path,dot,solid,finish}=cloth(T,w,h);
  const navy="#162943",blue="#26486a",ivory="#f1d6a2",gold="#d9a351";
  const wine="#711d32",red="#ab3139",salmon="#d9654b",ink="#321829",sage="#55948a";
  const radial=(n,draw,phase=0)=>{
    for(let i=0;i<n;i++)at(0,0,tau*(i+phase)/n,1,()=>draw(i));
  };
  function flower(colour,centre,petals=8) {
    radial(petals,()=>{
      path("M0 -3 C-12 -11 -6 -18 0 -22 C6 -18 12 -11 0 -3 Z",colour,ink,1.2);
      path("M0 -7 L0 -16",null,centre,1.9);
    });
    dot(0,0,8,ink);
    dot(0,0,6,centre);
    dot(0,0,2.6,wine);
  }
  function leaf(colour){
    path("M0 0 C-18 -12 -9 -26 4 -35 Q0 -29 7 -22 Q10 -16 5 -11 Q11 -13 12 -17 Q14 -6 0 0 Z",colour,ink,1.3);
    path("M0 -3 Q-5 -15 3 -28",null,ivory,1.4);
  }
  function tulip(colour,base){
    path("M0 0 Q-18 -4 -22 -22 Q-20 -29 -28 -38 Q-15 -36 -10 -28 Q-11 -41 0 -52 Q11 -41 10 -28 Q15 -36 28 -38 Q20 -29 22 -22 Q18 -4 0 0 Z",colour,ink,2.6);
    path("M0 -5 Q-11 -11 -16 -26 Q-6 -21 0 -12 Q6 -21 16 -26 Q11 -11 0 -5 Z",base);
    path("M0 -16 Q-9 -29 0 -43 Q9 -29 0 -16 Z",base,ink,1.4);
    dot(0,-28,3.4,ivory);
    path("M-14 -3 Q0 7 14 -3 Q6 10 0 9 Q-6 10 -14 -3 Z",sage,ink,1.8);
  }
  // Triple guard stripes enclose a continuous floral meander.
  for(const [inset,colour] of [[0,ink],[5,wine],[10,gold],[14,ink],[17,red],[32,ivory],
    [36,wine],[39,navy],[105,ink],[108,gold],[113,wine],[128,ivory],[132,navy],
    [137,gold],[141,red]])solid(inset,colour);
  function edge(length){
    for(const inset of [24,120]){
      const n=Math.round((length-2*inset)/19);
      const step=(length-2*inset)/n;
      for(let i=0;i<n;i++){
        at(inset+i*step,inset,0,1,()=>{
          path("M-9 0 L0 -6 L9 0 L0 6 Z",i%2?ivory:gold,ink,1);
          dot(0,0,2.4,i%2?red:navy);
        });
      }
    }
    const count=length===w?20:11;
    const step=(length-144)/count;
    for(let i=0;i<count;i++) {
      at(72+i*step,72,0,step/88,()=>{
        path("M0 0 C23 -39 65 39 88 0",null,gold,3);
        path("M0 0 C23 39 65 -39 88 0",null,sage,3);
        at(29,-9,-.88,.66,()=>leaf(sage));
        at(59,9,Math.PI-.88,.66,()=>leaf(gold));
        at(44,0,0,.46,()=>flower(ivory,salmon,6));
        at(0,0,0,i===0?1.37:1.08,()=>flower(i%2?ivory:salmon,gold));
      },1);
    }
  }
  at(0,0,0,1,()=>edge(w));
  at(w,0,tau/4,1,()=>edge(h));
  at(w,h,tau/2,1,()=>edge(w));
  at(0,h,-tau/4,1,()=>edge(h));

  function field(){
    // A staggered split-leaf repeat is visible through the larger scrolls.
    c.save();
    c.beginPath();
    c.rect(-799,-403,1598,806);
    c.clip();
    for(let row=-6;row<=6;row++){
      for(let column=-8;column<=8;column++){
        const x=(column+(row%2)*.5)*102,y=row*68;
        if(Math.hypot(x,y)<246)continue;
        at(x,y,0,1,()=>{
          path("M0 -29 Q8 -7 40 0 Q8 7 0 29 Q-8 7 -40 0 Q-8 -7 0 -29 Z",null,"#8d2532",2.6);
          path("M0 -19 C-14 -6 -6 2 -21 0 Q-12 10 0 6 Q12 10 21 0 C6 2 14 -6 0 -19 Z","#8b2434");
          dot(0,0,3.8,salmon);
          dot(0,13,2.5,gold);
        });
      }
    }
    c.restore();
  }
  function spandrel(){
    const ribbon="M0 0 H318 Q291 12 275 33 Q246 20 224 48 Q202 95 169 94 Q173 137 125 139 Q120 179 73 183 Q38 187 44 227 Q14 234 0 279 Z";
    path(ribbon,navy,ink,12);
    path(ribbon,navy,gold,7);
    path(ribbon,navy,ivory,2);
    path("M13 214 Q27 174 67 167 Q111 160 111 122 Q148 114 149 77 Q193 85 208 45 Q216 24 251 14",null,blue,9);
    path("M14 219 Q17 114 61 83 C95 61 127 85 160 46 Q178 23 223 17",null,gold,4);
    path("M20 168 Q77 148 68 98 Q62 35 139 23",null,sage,4);
    at(73,76,.12,1.68,()=>flower(salmon,ivory));
    at(135,73,1.06,1.02,()=>flower(ivory,red,7));
    at(58,138,0,1.07,()=>flower(gold,red,7));
    at(34,37,-.74,.82,()=>tulip(gold,red));
    at(109,30,1.21,.92,()=>leaf(sage));
    at(98,96,2.45,.88,()=>leaf(sage));
    at(31,105,-.25,.83,()=>leaf(ivory));
    at(188,36,1.05,.73,()=>tulip(salmon,blue));
    at(27,177,3.36,.62,()=>tulip(salmon,blue));
  }
  function spray(){
    const stem="M205 143 C353 139 282 359 469 323 C619 294 527 147 448 197 C387 237 487 292 499 225 M367 314 Q431 342 509 359 Q610 381 665 285 Q704 214 778 223";
    path(stem,null,wine,9);
    path(stem,null,gold,3);
    path("M560 313 C552 187 627 68 738 115 Q783 132 738 166 Q715 179 694 160 M188 360 C208 264 319 275 349 302",null,navy,4);
    path("M17 344 Q88 399 191 359 T360 346 M634 153 Q700 126 682 41",null,gold,3);
    const leaves=[[322,231,1.25],[380,315,.32],[405,345,3.78],[495,312,.08],
      [591,336,.23],[651,304,-.65],[702,242,-.4],[537,219,1.4],[454,196,-.17],
      [465,250,3.4],[614,172,1.64],[699,101,1.15],[714,161,3.7],[203,352,1.58],
      [74,369,.14],[126,375,-.51],[267,298,-1.48],[291,333,1.9]];
    for(const [x,y,a] of leaves)at(x,y,a,1.16,()=>leaf((x%2)?gold:sage));
    for(const [x,y,s] of [[326,269,1.08],[448,200,.94],[500,223,.8],[544,283,1.15],
      [542,360,.76],[649,306,.94],[727,165,.86],[619,146,.83],[101,372,.61],
      [190,358,.86],[274,336,.71],[757,222,.72],[679,64,.79]]){
      at(x,y,0,s,()=>flower(x%2?ivory:blue,x%2?red:gold));
    }
    for(const [x,y,a] of [[345,250,.5],[466,321,3.49],[612,191,2.04],[739,115,1.16],[246,308,-.9]])
      at(x,y,a,.96,()=>tulip(ivory,navy));
    at(799,403,Math.PI,1,spandrel);
  }
  function pendant(){
    path("M233 0 Q325 -23 362 -85 Q409 -54 430 -57 Q449 -14 531 0 Q449 14 430 57 Q409 54 362 85 Q325 23 233 0 Z",navy,ink,12);
    path("M233 0 Q325 -23 362 -85 Q409 -54 430 -57 Q449 -14 531 0 Q449 14 430 57 Q409 54 362 85 Q325 23 233 0 Z",null,gold,5);
    at(369,0,0,2.14,()=>flower(ivory,salmon,10));
    for(const s of [-1,1])at(417,10*s,2.2,.9,()=>leaf(sage),s*.9);
    at(448,0,tau/4,.83,()=>tulip(salmon,ivory));
    path("M511 0 H799 M541 0 Q548 -62 612 -36 Q677 -9 716 0 Q677 9 612 36 Q548 62 541 0 Z",null,gold,3);
    at(568,0,0,1.71,()=>flower(navy,ivory));
    at(636,0,tau/4,1.1,()=>tulip(gold,wine));
    at(752,0,0,1.16,()=>flower(ivory,blue));
  }
  function centre(){
    // Twelve scalloped petals around a pair of concentric star rosettes.
    function lobes(n,r,a,fill,line,weight) {
      c.beginPath();
      for(let i=0;i<=n*20;i++){
        const angle=tau*i/(n*20);
        const radius=r+a*Math.pow(.5+.5*Math.cos(n*angle),.64);
        c.lineTo(Math.sin(angle)*radius,-Math.cos(angle)*radius);
      }
      c.closePath();
      c.fillStyle=fill;
      c.fill();
      c.lineWidth=weight;
      c.strokeStyle=line;
      c.stroke();
    }
    lobes(12,243,42,wine,ink,12);
    lobes(12,242,42,navy,ivory,7);
    lobes(12,230,42,blue,gold,3);
    lobes(12,219,42,navy,ink,4);
    radial(12,i=>{
      at(0,-200,0,1.04,()=>tulip(i%2?gold:ivory,red));
      for(const s of [-1,1])at(17*s,-201,.98*s,.97,()=>leaf(i%2?sage:salmon));
      path("M-40 -191 Q-19 -206 0 -187 Q19 -206 40 -191",null,gold,2.5);
    });
    radial(12,()=>at(0,-200,0,.85,()=>flower(salmon,gold,6)),.5);
    dot(0,0,183,ink);
    dot(0,0,179,gold);
    dot(0,0,174,wine);
    radial(48,()=>dot(0,-165,4.2,ivory));
    lobes(8,111,43,ivory,gold,4);
    lobes(8,102,41,red,ink,3);
    radial(8,()=>at(0,-91,0,.85,()=>tulip(navy,ivory)));
    radial(8,()=>at(0,-130,0,.88,()=>flower(sage,ivory)),.5);
    dot(0,0,84,ink);
    dot(0,0,79,gold);
    dot(0,0,74,navy);
    at(0,0,0,3.08,()=>flower(ivory,salmon,10));
    at(0,0,0,1.12,()=>flower(red,gold));
  }
  at(w/2,h/2,0,1,()=>{
    field();
    for(const sx of [-1,1]){
      for(const sy of [-1,1])at(0,0,0,sx,spray,sy);
      at(0,0,0,sx,pendant,1);
      at(0,326*sx,0,1.24,()=>flower(navy,ivory));
    }
    centre();
  });
  return finish("Hall carpet • crimson and indigo");
}
