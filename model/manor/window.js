// An English fanlight over a double sash, measured from the finished floor.
// +Z points into the hall. The window lights itself but adds no scene lights.
export function makeWindow(T) {
  const group = new T.Group();
  group.name = 'Winter garden — west window';
  const {PI, sin, cos, pow, exp, abs, sqrt} = Math;
  const TAU = 2*PI, R = .767, spring = 1.85, bottom = .8;
  const V = (...v) => new T.Vector3(...v);
  const solid = (color,roughness=.52,metalness=0,emissive=0) =>
    new T.MeshStandardMaterial({color,roughness,metalness,emissive,side:T.DoubleSide});
  const timber=solid(0x773c24,.43), ebony=solid(0x311913,.49);
  const brass=solid(0xdba459,.32,.58,0x251704), bronze=solid(0x975828,.39,.41);
  const lead=solid(0x323033,.42,.2,0x11192a), rim=solid(0x9ea9b2,.42,.29,0x4e75a1);
  const braid=solid(0xf3bb61,.52,.22,0x41250a), piping=solid(0xb87435,.59,.16,0x251202);
  const silk=solid(0xffffff,.78);
  silk.vertexColors=true;
  silk.emissive.setHex(0x160208);

  // A single seeded painting made in window coordinates, with receding layers
  // of trees, banks of snow and bright flakes just outside the glass.
  function blueHour() {
    const canvas=document.createElement('canvas');
    const w=canvas.width=1024, h=canvas.height=Math.round(w*(spring+R-bottom)/(2*R));
    const c=canvas.getContext('2d');
    let seed=31276;
    const rand=()=> (seed=seed*16807%2147483647)/2147483647;
    const disk=(x,y,r,color)=>{
      c.fillStyle=color;
      c.beginPath(); c.arc(x,y,r,0,TAU); c.fill();
    };
    const grad=c.createLinearGradient(0,0,0,h);
    for(const [at,col] of [[0,'#335797'],[.21,'#79b4f2'],[.4,'#badfff'],
      [.49,'#dfdaef'],[.54,'#ffdcc6'],[.59,'#c9e0ff'],[1,'#739fd7']])grad.addColorStop(at,col);
    c.fillStyle=grad; c.fillRect(0,0,w,h);
    const mx=w*.657, my=h*.163;
    const halo=c.createRadialGradient(mx,my,24,mx,my,232);
    halo.addColorStop(0,'#ffffffb5'); halo.addColorStop(.3,'#c4f2ff5f'); halo.addColorStop(1,'#b1f1ff00');
    disk(mx,my,232,halo);
    disk(mx,my,31,'#f9ffff');
    for(let i=0;i<165;i++) {
      c.fillStyle='rgba(254,237,255,'+(.02+.09*rand())+')';
      const x=rand()*w, y=(.24+.28*rand())*h+23*sin(x/221);
      c.beginPath(); c.ellipse(x,y,30+156*rand(),1+6*rand(),-.042,0,TAU); c.fill();
    }
    // Jagged, snow-laden boughs with a second brush pass for the top edge.
    function pine(x,y,size,shade,snow,detail) {
      c.save(); c.translate(x,y); c.scale(size,size);
      c.rotate(.057*(rand()-.5));
      c.fillStyle=shade;
      c.fillRect(-.009,-.955,.018,.964);
      const levels=detail?23:12;
      for(let j=0;j<levels;j++) {
        const t=(j+.3)/levels;
        for(const s of [-1,1]) {
          const base=-1+t*.82+rand()*.023;
          const length=(.007+.181*pow(t,.9))*(.54+.58*rand());
          const drop=.022+length*(.4+.32*rand());
          const trace=(f)=> base+drop*(1-pow(1-f,1.62))+.003*sin(23*f+j);
          c.beginPath(); c.moveTo(0,base);
          for(let k=1;k<=6;k++)c.lineTo(s*length*k/6,trace(k/6));
          for(let k=6;k>=0;k--) {
            const f=k/6;
            c.lineTo(s*length*f,trace(f)+.045*(1-.85*f));
            c.lineTo(s*length*(f+.04),trace(f)+.066*(1-.76*f)+.019*rand());
          }
          c.closePath(); c.fillStyle=shade; c.fill();
          if(rand()<.16)continue;
          c.beginPath(); c.moveTo(0,base);
          for(let k=1;k<=6;k++) {
            const f=k/6;
            c.lineTo(s*length*f,trace(f)-.008*(1-f)-rand()*.008);
          }
          for(let k=6;k>=0;k--) {
            const f=k/6;
            c.lineTo(s*length*f,trace(f)+(.004+.018*rand())*(1-f*.73));
          }
          c.fillStyle=snow; c.fill();
        }
      }
      c.restore();
    }
    const bank=(level,phase,color)=>{
      const top=x=>level*h+18*sin(phase+x/175)+9*sin(2*phase+x/66);
      c.beginPath(); c.moveTo(0,h);
      for(let x=0;x<=w;x+=4)c.lineTo(x,top(x));
      c.lineTo(w,h); c.closePath(); c.fillStyle=color; c.fill();
      return top;
    };
    for(const [level,n,shade,ice,size] of [
      [.592,125,'#97afd6','#ccdafa',102],[.663,88,'#708eb9','#b6d9fa',188],
      [.73,43,'#426595','#95bde4',298]]) {
      const ridge=bank(level,n,shade);
      for(let i=0;i<n;i++){
        const x=rand()*w;
        pine(x,ridge(x)+14,size*(.56+.64*rand())*(.69+.63*abs(x/w-.51)),shade,ice,false);
      }
    }
    bank(.712,3,'#b7dafc');
    bank(.734,7,'#dbf2ff');
    bank(.802,4,'#c4e7ff');
    bank(.903,6,'#a5cef9');
    const glade=c.createLinearGradient(0,.72*h,0,h);
    glade.addColorStop(0,'#7395b990'); glade.addColorStop(1,'#7299d3cc');
    c.fillStyle=glade; c.beginPath(); c.moveTo(449,.72*h);
    c.bezierCurveTo(764,.767*h,230,.834*h,352,h);
    c.lineTo(674,h); c.bezierCurveTo(378,.841*h,842,.761*h,477,.72*h); c.fill();
    for(const [x,y,size] of [[308,.75,372],[748,.806,426],[210,.81,588],
      [66,.875,832],[845,.898,628],[982,.976,905],[127,.963,481]]) {
      c.fillStyle='#568acc70'; c.beginPath();
      c.ellipse(x+19,y*h,123,11,-.063,0,TAU); c.fill();
      pine(x,y*h,size,'#214775','#9ed0f6',true);
    }
    for(let i=0;i<1650;i++){
      const x=rand()*w,y=rand()*h,r=.45+pow(rand(),6)*3.45;
      c.globalAlpha=.31+.68*rand();
      if(r>2.9)disk(x,y,2*r,'#f4ffff36');
      disk(x,y,r,'#f9ffff');
    }
    c.globalAlpha=1;
    const texture=new T.CanvasTexture(canvas);
    texture.colorSpace=T.SRGBColorSpace;
    texture.anisotropy=4;
    return texture;
  }
  const outline=new T.Shape();
  outline.moveTo(-R,bottom); outline.lineTo(R,bottom); outline.lineTo(R,spring);
  outline.absarc(0,spring,R,0,PI,false); outline.closePath();
  const pane=new T.ShapeGeometry(outline,48);
  const {position,uv}=pane.attributes;
  for(let i=0;i<position.count;i++)
    uv.setXY(i,.5+position.getX(i)/(2*R),(position.getY(i)-bottom)/(spring+R-bottom));
  const sky=new T.Mesh(pane,new T.MeshBasicMaterial({map:blueHour(),toneMapped:false}));
  sky.name='Blue hour beyond the glass';
  sky.position.z=.012;
  group.add(sky);

  // Retain index buffers when batching the carved trim and fabric by finish.
  const bins=new Map();
  function add(material,geometry,x=0,y=0,z=0,rz=0) {
    if(rz)geometry.rotateZ(rz);
    geometry.translate(x,y,z);
    if(!bins.has(material))bins.set(material,[]);
    bins.get(material).push(geometry);
  }
  const slab=(m,x,y,z,w,h,d,rz=0)=>add(m,new T.BoxGeometry(w,h,d),x,y,z,rz);
  const knob=(m,x,y,z,a,b=a,d=a)=>add(m,new T.SphereGeometry(1,14,9).scale(a,b,d),x,y,z);
  const tube=(m,r,path,n=24)=>add(m,new T.TubeGeometry(new T.CatmullRomCurve3(path),n,r,6));
  const lathe=(m,x,y,z,profile,rz=0)=>add(m,
    new T.LatheGeometry(profile.map(p=>new T.Vector2(...p)),20),x,y,z,rz);
  function surface(material,n,m,point,tint) {
    const xyz=[],indices=[],colors=[];
    for(let j=0;j<=m;j++)for(let i=0;i<=n;i++){
      const p=point(i/n,j/m);
      xyz.push(p.x,p.y,p.z);
      if(tint)colors.push(...tint(i/n,j/m));
      if(i<n && j<m) {
        const a=j*(n+1)+i;
        indices.push(a,a+1,a+n+1,a+1,a+n+2,a+n+1);
      }
    }
    const g=new T.BufferGeometry();
    g.setAttribute('position',new T.Float32BufferAttribute(xyz,3));
    if(tint)g.setAttribute('color',new T.Float32BufferAttribute(colors,3));
    g.setIndex(indices); g.computeVertexNormals();
    add(material,g);
  }
  // One moulding profile runs continuously around both jambs and the arch.
  function arch(m,r,width,z,depth,legs=false) {
    const a=new T.Shape();
    a.absarc(0,spring,r+width,0,PI,false);
    a.lineTo(-r,spring); a.absarc(0,spring,r,PI,0,true); a.closePath();
    add(m,new T.ExtrudeGeometry(a,{depth,curveSegments:44,bevelEnabled:false}),0,0,z);
    if(legs)for(const s of [-1,1])
      slab(m,s*(r+width/2),(spring+bottom)/2,z+depth/2,width,spring-bottom,depth);
  }
  arch(ebony,.757,.136,.003,.076,true);
  arch(rim,.749,.015,.017,.018,true);
  arch(lead,.751,.023,.033,.022,true);
  arch(timber,.775,.092,.069,.047,true);
  arch(brass,.775,.008,.112,.01,true);
  arch(bronze,.808,.026,.111,.012,true);
  arch(timber,.847,.028,.072,.062,true);
  arch(brass,.874,.006,.077,.036,true);
  arch(ebony,.883,.022,.015,.071,true);
  for(const s of [-1,1]) {
    for(const offset of [.79,.824,.854])
      slab(ebony,s*offset,1.326,.118,.005,1.05,.009);
    for(const [y,w,h,d,m] of [[.841,.174,.064,.144,timber],[.88,.161,.014,.15,brass],
      [1.805,.157,.041,.129,timber],[1.829,.173,.009,.148,brass],[1.85,.187,.033,.163,timber]])
      slab(m,s*.827,y,d/2,w,h,d);
    knob(brass,s*.827,1.775,.131,.024,.024,.009);
  }
  // Raised sill with a narrow line of reflected blue light.
  for(const [m,y,w,h,d] of [[ebony,.705,1.696,.066,.135],[timber,.745,1.746,.032,.156],
    [brass,.762,1.78,.009,.165],[timber,.783,1.835,.035,.177],[rim,.803,1.724,.005,.152]])
    slab(m,0,y,d/2,w,h,d);
  for(const x of [-R/2,0,R/2]) {
    slab(lead,x,1.324,.045,x===0?.046:.019,1.048,.053);
    slab(x===0?timber:bronze,x,1.324,.073,x===0?.027:.009,1.048,.011);
  }
  for(const y of [1.15,1.5,spring]){
    slab(lead,0,y,.042,1.532,y===spring?.063:.022,.048);
    slab(y===spring?timber:bronze,0,y,.076,1.532,y===spring?.046:.011,.02);
    if(y===spring)slab(brass,0,y-.013,.09,1.531,.005,.009);
  }
  // Radiating glazing bars, scalloped tracery and a gilt shell at the hub.
  for(let i=1;i<10;i++){
    const angle=PI*i/10;
    slab(lead,.428*cos(angle),spring+.428*sin(angle),.039,.65,.016,.032,angle);
    slab(bronze,.428*cos(angle),spring+.428*sin(angle),.059,.65,.006,.009,angle);
  }
  arch(lead,.116,.022,.028,.042);
  arch(brass,.117,.008,.071,.009);
  for(let i=0;i<10;i++) {
    const path=[];
    for(let k=0;k<=14;k++) {
      const a=(i+k/14)*PI/10, r=.598+.12*pow(sin(k*PI/14),.8);
      path.push(V(r*cos(a),spring+r*sin(a),.047));
    }
    tube(bronze,.006,path,16);
    const a=(i+.5)*PI/10;
    const petal=new T.SphereGeometry(1,10,7).scale(.049,.007,.007);
    add(brass,petal,.064*cos(a),spring+.064*sin(a),.086,a);
  }
  knob(brass,0,spring,.092,.041,.041,.017);
  for(const y of [1.15,1.5]) {
    slab(brass,0,y,.093,.045,.051,.013);
    knob(bronze,0,y,.112,.019,.019,.019);
    knob(brass,.026,y+.006,.126,.043,.009,.011);
  }

  // The pole, rings and two gathered velvet drops sit clear of the sill.
  add(ebony,new T.CylinderGeometry(.018,.018,2.18,22),0,2.748,.235,PI/2);
  for(const s of [-1,1]){
    lathe(brass,s*1.063,2.748,.235,[[.022,0],[.028,.012],[.023,.028],[.016,.033],
      [.022,.046],[.034,.065],[.031,.079],[.015,.095],[.011,.109],[0,.119]],-s*PI/2);
    tube(bronze,.013,[V(s*1.032,2.715,.007),V(s*1.032,2.709,.213),V(s*1.032,2.75,.234)],10);
    const tie=1.153;
    function folds(u,t) {
      const y=.041+t*2.676;
      const k=(y-tie)/(y>tie?2.717-tie:tie-.041);
      const rise=Math.max(k,0),fall=Math.max(-k,0);
      const open=pow(rise,1.72),flare=pow(fall,1.31);
      const inside=.903-.512*open-.256*flare;
      const outside=1.087+.054*open+.05*flare;
      const wave=TAU*(6.2*u+.08*sin(9*u+3*k)+.09*sin(4*k+u*4)+.12*fall*sin(u*12));
      const fold=sin(wave)+.22*sin(wave*2-.45)+.08*sin(wave*3);
      const pinch=exp(-41*k*k);
      const depth=.046-.025*pinch+.01*flare;
      return {wave,fold,k,p:V(s*(inside+(outside-inside)*u),
        y+.014*cos(wave+.9)*pow(fall,11)-.015*pow(rise,19)*cos(wave),
        .234+.034*sin(t*PI)+depth*fold+.016*sin(u*PI*3)*sin(k*3))};
    }
    function velvet(u,t) {
      const {fold,k}=folds(u,t);
      const light=.54+.34*fold+.11*sin(9*u-3*k)+.07*cos(22*u+4*t);
      const edge=exp(-u*14);
      return [.445*light+.052,.014*light+.005+.016*edge,.044*light+.012+.047*edge];
    }
    surface(silk,78,57,(u,t)=>folds(u,t).p,velvet);
    for(let i=0;i<7;i++) {
      const p=folds(i/6,1).p;
      add(brass,new T.TorusGeometry(.032,.0045,7,18).rotateY(PI/2),p.x,2.748,.235);
      tube(piping,.005,[V(p.x,2.72,.235),V(p.x,2.703,(p.z+.235)/2),V(p.x,2.688,p.z)],6);
    }
    for(const [u,r,m] of [[0,.0055,braid],[.033,.0026,piping],[.06,.0033,braid]]){
      tube(m,r,Array.from({length:58},(_,i)=>folds(u,i/57).p.add(V(0,0,.003))),64);
    }
    for(const t of [.003,.016])tube(t===.003?braid:piping,.004,
      Array.from({length:79},(_,i)=>folds(i/78,t).p),90);
    // Three gold cords around the waist, falling into a pair of silk tassels.
    for(const dy of [-.013,0,.013]){
      tube(dy?braid:piping,.0085,[V(s*1.145,tie+.108+dy,.025),V(s*1.105,tie+.07+dy,.279),
        V(s*1.038,tie+.016+dy,.315),V(s*.929,tie-.021+dy,.303),
        V(s*.88,tie-.034+dy,.262),V(s*.925,tie-.04+dy,.205)],26);
    }
    for(const [x,y,z] of [[.832,.925,.313],[.887,.868,.356]]){
      tube(braid,.007,[V(s*.906,1.138,.297),V(s*(x+.012),1.084,z+.025),V(s*x,y+.042,z)],14);
      lathe(brass,s*x,y,z,[[.006,.059],[.019,.048],[.021,.028],[.013,.015],
        [.029,.004],[.028,-.013],[.013,-.024],[0,-.024]]);
      lathe(piping,s*x,y,z,[[.019,-.011],[.02,-.06],[.029,-.112],[.037,-.145],[0,-.145]]);
      for(let i=0;i<15;i++){
        const a=i*TAU/15;
        const at=(r,v,b)=>V(s*x+r*sin(a+b),y-v,z+r*cos(a+b));
        tube(i%2?braid:brass,.0029,[at(.02,.012,0),at(.022,.063,.11),
          at(.028,.101,.165),at(.039,.147+.007*sin(3*a),.2)],7);
      }
    }
  }
  for(const [mat,parts] of bins) {
    const positions=[],normals=[],colors=[],indices=[];
    for(const g of parts) {
      const start=positions.length/3;
      const {position,normal,color}=g.attributes;
      positions.push(...position.array); normals.push(...normal.array);
      if(color)colors.push(...color.array);
      if(g.index)for(const i of g.index.array)indices.push(i+start);
      else for(let i=0;i<position.count;i++)indices.push(start+i);
    }
    const g=new T.BufferGeometry();
    g.setAttribute('position',new T.Float32BufferAttribute(positions,3));
    g.setAttribute('normal',new T.Float32BufferAttribute(normals,3));
    if(colors.length)g.setAttribute('color',new T.Float32BufferAttribute(colors,3));
    g.setIndex(indices);
    const mesh=new T.Mesh(g,mat);
    mesh.castShadow=true; mesh.receiveShadow=true;
    group.add(mesh);
  }
  return group;
}
