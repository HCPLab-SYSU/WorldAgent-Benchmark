// A walnut telephone desk. All dimensions are in metres, with +Z towards the reader.
export function makeDesk(T) {
  const group = new T.Group();
  group.name = "Ebony Manor — hall telephone desk";
  const pi = Math.PI;
  const mat = (color, roughness = .55, metalness = 0) =>
    new T.MeshStandardMaterial({color, roughness, metalness});
  const gold = mat(0xe0ad61,.32,.45), bronze = mat(0x996435,.4,.42);
  const black = mat(0x211b1b,.32,.11), dark = mat(0x28150f), mahogany = mat(0x683726,.42);
  const green = mat(0x24453f,.62), oxblood = mat(0x7c3027), paper = mat(0xead4a5);
  const ivory = mat(0xffedc6), cord = mat(0x171115), ink = mat(0x233345,.23);
  const wood = mat(0xffffff,.43);
  let seed = 417;
  const rand = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
  function paint(w,h,fn) {
    const canvas = document.createElement("canvas");
    canvas.width=w; canvas.height=h;
    fn(canvas.getContext("2d"),w,h);
    const t = new T.CanvasTexture(canvas);
    t.colorSpace=T.SRGBColorSpace;
    t.anisotropy=4;
    return t;
  }
  wood.map=paint(512,256,(c,w,h)=>{
    c.fillStyle="#74422b"; c.fillRect(0,0,w,h);
    for(let i=0;i<550;i++){
      const y=rand()*h, offset=rand()*.1;
      c.strokeStyle=rand()>.46 ? "rgba(41,7,3,.23)" : "rgba(221,150,77,.18)";
      c.beginPath();
      for(let x=0;x<=w;x+=8){
        const a=x/86+y*.053+offset;
        c.lineTo(x,y+2*Math.sin(a)*Math.sin(y*.1)+Math.cos(a*2));
      }
      c.stroke();
    }
  });
  // Bake each static part in desk space and batch all pieces sharing a finish.
  const batches = new Map();
  function part(m,g,x=0,y=0,z=0,rx=0,ry=0,rz=0) {
    if(g.index) g=g.toNonIndexed();
    g.applyMatrix4(new T.Matrix4().makeRotationFromEuler(new T.Euler(rx,ry,rz)));
    g.translate(x,y,z);
    if (!batches.has(m)) batches.set(m,[]);
    batches.get(m).push(g);
  }
  const box=(m,x,y,z,w,h,d,ry=0)=>part(m,new T.BoxGeometry(w,h,d),x,y,z,0,ry);
  const cyl=(m,x,y,z,r,h,s=r,rx=0,rz=0)=>part(m,new T.CylinderGeometry(r,s,h,24),x,y,z,rx,0,rz);
  const ring=(m,x,y,z,r,t,rx=0)=>part(m,new T.TorusGeometry(r,t,8,32),x,y,z,rx);
  const orb=(m,x,y,z,w,h=w,d=w)=>part(m,new T.SphereGeometry(1,18,12).scale(w,h,d),x,y,z);
  const turn=(m,x,y,z,profile)=>part(m,new T.LatheGeometry(profile.map(([r,v])=>new T.Vector2(r,v)),24),x,y,z);
  function wire(m,r,points) {
    const curve=new T.CatmullRomCurve3(points.map(p=>new T.Vector3(...p)));
    part(m,new T.TubeGeometry(curve,Math.max(20,points.length*3),r,7,false));
  }

  // Ridge mouldings, turned legs with brass shoes, and three fielded drawers.
  for (const sx of [-1,1]) for(const sz of [-1,1]){
    const x=.574*sx,z=.193*sz;
    turn(mahogany,x,0,z,[[.024,.01],[.036,.034],[.038,.052],[.027,.071],
      [.026,.092],[.036,.114],[.033,.139],[.019,.173],[.026,.355],[.036,.416],
      [.026,.439],[.027,.456],[.04,.478],[.042,.508],[.029,.532],[.043,.547],[.045,.59]]);
    cyl(bronze,x,.018,z,.034,.036,.024);
    for(const [y,r] of [[.074,.032],[.132,.038],[.419,.039],[.458,.031],[.551,.047]])
      cyl(gold,x,y,z,r,.009);
    box(dark,x,.584,z,.091,.073,.091);
    box(gold,x,.57,z,.093,.006,.093);
  }
  box(mahogany,0,.663,0,1.22,.149,.462);
  for(const [m,y,w,h,d] of [[dark,.586,1.24,.018,.475],[bronze,.598,1.23,.005,.468],
    [dark,.738,1.26,.02,.49],[mahogany,.752,1.30,.019,.518],[gold,.762,1.307,.004,.521],
    [wood,.772,1.32,.016,.54]]) box(m,0,y,0,w,h,d);
  for (const x of [-.433,0,.433]){
    const w=x===0?.51:.319;
    box(dark,x,.668,.233,w,.119,.012);
    box(wood,x,.668,.24,w-.011,.11,.012);
    box(bronze,x,.668,.247,w-.039,.083,.004);
    box(mahogany,x,.668,.25,w-.046,.076,.005);
    box(wood,x,.668,.253,w-.058,.065,.004);
    for (const dx of (x===0 ? [-.143,.143] : [0])){
      cyl(bronze,x+dx,.671,.257,.022,.005,.021,pi/2);
      orb(gold,x+dx,.671,.264,.012,.012,.01);
      ring(gold,x+dx,.649,.267,.022,.0037);
    }
  }
  for(const x of [-.593,.593,-.265,.265]) box(gold,x,.666,.243,.006,.106,.006);
  box(bronze,0,.781,0,1.226,.003,.455);
  box(green,0,.783,0,1.216,.003,.445);
  for(const z of [-.203,.203]) box(gold,0,.785,z,1.175,.001,.002);
  for(const x of [-.587,.587]) box(gold,x,.785,0,.002,.001,.406);

  // Oak switchboard, Bakelite receiver, paired brass sockets, and annunciator.
  const x=-.424;
  for(const [m,y,w,h,d] of [[black,.802,.392,.033,.296],[wood,.826,.382,.02,.288],
    [mahogany,.93,.354,.196,.217],[bronze,1.028,.375,.01,.235],
    [wood,1.04,.387,.016,.248]]) box(m,x,y,-.027,w,h,d);
  box(gold,x,.932,.084,.321,.157,.008);
  box(dark,x,.932,.09,.311,.147,.007);
  for(let i=-2;i<=2;i++){
    const u=x+i*.056;
    box(paper,u,.979,.095,.036,.017,.003);
    box(bronze,u,.979,.097,.018,.003,.002);
    for(const y of [.937,.889]){
      cyl(gold,u,y,.101,.017,.014,.017,pi/2);
      cyl(black,u,y,.109,.011,.01,.011,pi/2);
    }
  }
  for(const [u,y] of [[x-.056,.937],[x+.112,.889]]){
    cyl(bronze,u,y,.124,.009,.03,.009,pi/2);
    cyl(black,u,y,.144,.012,.023,.012,pi/2);
  }
  wire(cord,.005,[[x-.056,.937,.15],[x-.054,.885,.21],[x+.006,.811,.24],
                    [x+.081,.822,.224],[x+.112,.889,.154]]);
  cyl(gold,x-.185,.964,-.015,.015,.089,.015,0,pi/2);
  turn(black,x-.217,.859,-.015,[[.045,0],[.045,.021],[.027,.034],[.014,.067],[.015,.131],[.027,.143],[.026,.162],[.006,.167]]);
  cyl(gold,x-.217,.874,-.015,.046,.007);
  wire(cord,.005,[[x-.217,1.025,-.015],[x-.216,1.075,-.071],[x-.169,1.08,-.103],[x-.12,1.049,-.1]]);
  cyl(black,x,1.055,.025,.068,.018,.075);
  cyl(gold,x,1.069,.025,.058,.012,.066);
  ring(bronze,x,1.079,.025,.052,.004,pi/2);
  const lens=mat(0xffad3b,.22,.05);
  lens.emissive.setHex(0xff8b13);
  lens.emissiveIntensity=.035;
  const lamp=new T.Mesh(new T.SphereGeometry(.054,32,20),lens);
  lamp.position.set(x,1.122,.025);
  lamp.name="Switchboard signal";
  group.add(lamp);
  for(const d of [-1,1]){
    cyl(gold,x+d*.058,1.112,.025,.003,.079);
    wire(gold,.0025,[[x+d*.058,1.149,.025],[x+d*.04,1.172,.025],[x,1.181,.025]]);
  }
  orb(bronze,x,1.182,.025,.012,.008,.012);

  // Ruled, slightly arched pages. The book shows the two actual check readings.
  box(oxblood,.056,.792,.055,.431,.012,.302);
  box(paper,.056,.803,.055,.42,.012,.297);
  for(const sign of [-1,1]){
    const leaf=mat(0xffffff,.85);
    leaf.map=paint(384,540,(c,w,h)=>{
      c.fillStyle="#f3e3bd"; c.fillRect(0,0,w,h);
      c.strokeStyle="#b67d4e";c.strokeRect(16,16,w-32,h-32);
      c.textAlign="center";c.fillStyle="#573422";c.font="24px Georgia";
      c.fillText(sign<0?"RADIO":"GRAND HALL",192,72);
      c.font="italic 42px Georgia";
      const readings=sign<0?["16:30","17:30"]:["16:37","17:37"];
      for(let i=0;i<6;i++){
        c.fillStyle="#c1aa82";c.fillRect(38,169+i*59,308,2);
        if(i<2){c.fillStyle="#3b3940";c.fillText(readings[i],190,158+i*59);}
      }
      c.fillStyle="#ac7a4e";c.fillRect(40,90,304,3);
    });
    const page=new T.PlaneGeometry(.208,.294,16,1);
    const v=page.attributes.position;
    for(let i=0;i<v.count;i++){
      const q=v.getX(i)/.208+.5;
      v.setZ(i,.012*Math.sin(q*pi));
    }
    page.computeVertexNormals();
    part(leaf,page,.056+sign*.104,.81,.055,-pi/2);
  }
  box(oxblood,.056,.81,.163,.01,.003,.131);
  // Leather-bound volumes with gilded spine bands.
  for(const [level,binding] of [oxblood,green,mahogany].entries()){
    const y=.789+level*.047,u=.441+(level===1?.017:0),z=-.097+level*.009;
    box(paper,u,y+.022,z,.256,.039,.171);
    for(const dy of [0,.043])box(binding,u,y+dy,z,.269,.005,.182);
    box(binding,u,y+.022,z+.088,.268,.045,.009);
    for(const dx of [-.114,-.103,.103,.114])box(gold,u+dx,y+.022,z+.094,.004,.044,.002);
    box(bronze,u,y+.023,z+.094,.091,.017,.002);
  }
  const u=.467,z=.127;
  turn(ink,u,.786,z,[[.043,0],[.045,.015],[.039,.052],[.02,.068],[.02,.084]]);
  cyl(gold,u,.872,z,.026,.008);
  cyl(black,u,.877,z,.016,.003);
  wire(paper,.002,[[u,.874,z],[u+.033,.979,z],[u+.075,1.08,z-.016],[u+.15,1.192,z-.04]]);
  for(let i=0;i<30;i++){
    const s=i/30, w=.029*Math.sin(pi*Math.pow(s,.72));
    for(const side of [-1,1]){
      const m=side<0?paper:ivory;
      const rootX=u+.025+.044*s+.08*s*s;
      const rootY=.96+.231*s;
      const startZ=z-.04*s;
      const dx=side*w+.012,dy=.021-side*w*.45;
      wire(m,.004,[[rootX,rootY,startZ],[rootX+dx*.5,rootY+dy*.62,startZ],[rootX+dx,rootY+dy,startZ-.005]]);
    }
  }
  for(const [finish,parts] of batches) {
    const meshData=new T.BufferGeometry();
    for(const key of ["position","normal","uv"]){
      const count=parts.reduce((n,p)=>n+p.attributes[key].array.length,0);
      const joined=new Float32Array(count);
      let start=0;
      for(const g of parts){
        joined.set(g.attributes[key].array,start);
        start+=g.attributes[key].array.length;
      }
      meshData.setAttribute(key,new T.BufferAttribute(joined,key==="uv"?2:3));
    }
    const mesh=new T.Mesh(meshData,finish);
    mesh.castShadow=mesh.receiveShadow=true;
    group.add(mesh);
  }
  return {group,lamp};
}
