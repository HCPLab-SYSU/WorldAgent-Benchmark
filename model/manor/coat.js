// Hall stand and removable garments. Metres, Y up, front along +Z.
export function makeCoat(T) {
  const group = new T.Group(), coat = new T.Group();
  group.name = 'Bentwood hall stand';
  coat.name = 'Doctor’s travelling clothes';
  group.add(coat);
  const {sin, cos, PI, pow, exp} = Math, tau = 2*PI;
  const V = (...v) => new T.Vector3(...v);
  const finish = (color, roughness, metalness = 0) =>
    new T.MeshStandardMaterial({color, roughness, metalness, side:T.DoubleSide});
  const walnut = finish(0x6d321c,.39), brass = finish(0xce934a,.36,.53);
  const wool = finish(0x233a54,.94), satin = finish(0x36516b,.73);
  const piping = finish(0x587084,.8), lining = finish(0x101e2c,.85);
  const felt = finish(0x4a372f,.9), ribbon = finish(0x241921,.61);
  function mount(parent,geometry,material) {
    const mesh = new T.Mesh(geometry,material);
    mesh.castShadow = mesh.receiveShadow = true;
    parent.add(mesh);
    return mesh;
  }
  function ball(parent,pos,r,mat) {
    const item=mount(parent,new T.SphereGeometry(r,16,10),mat);
    item.position.copy(pos);
    return item;
  }
  function turn(profile,mat) {
    return mount(group,new T.LatheGeometry(profile.map(p=>new T.Vector2(...p)),32),mat);
  }
  function cord(parent,points,radius,material,closed=false) {
    return mount(parent,new T.TubeGeometry(new T.CatmullRomCurve3(points,closed),
      Math.max(18,points.length*2),radius,8,closed),material);
  }
  function cloth(parent,mat,width,height,point,closed=true) {
    const positions=[],indices=[], stride=closed?width:width+1;
    for(let j=0;j<=height;j++) {
      for(let i=0;i<stride;i++) {
        const p=point(i/width,j/height);
        positions.push(p.x,p.y,p.z);
        if(i<width && j<height) {
          const a=j*stride+i, b=j*stride+(i+1)%stride;
          indices.push(a,b,a+stride,b,b+stride,a+stride);
        }
      }
    }
    const g=new T.BufferGeometry();
    g.setAttribute('position',new T.Float32BufferAttribute(positions,3));
    g.setIndex(indices);
    g.computeVertexNormals();
    return mount(parent,g,mat);
  }
  // The shaft steps down through turned beads into the four bowed legs.
  turn([[0,.054],[.026,.054],[.043,.085],[.038,.11],[.033,.125],[.034,.183],
    [.044,.195],[.043,.208],[.03,.22],[.029,.26],[.036,.284],[.036,.292],
    [.03,.299],[.024,.39],[.018,1.265],[.024,1.34],[.024,1.39],
    [.034,1.41],[.024,1.443],[.021,1.6],[.025,1.651],[.018,1.672],
    [.027,1.697],[.019,1.72],[0,1.723]],walnut);
  for(const [y,r] of [[.083,.044],[.196,.046],[.286,.038],[1.35,.026],[1.402,.035],[1.646,.027]]) {
    turn([[r*.86,y-.004],[r,y],[r,y+.012],[r*.85,y+.016]],brass);
  }
  for(let i=0;i<4;i++) {
    const a=(i+.5)*tau/4;
    const at=(r,y)=>V(sin(a)*r,y,cos(a)*r);
    cord(group,[at(.02,.201),at(.077,.153),at(.181,.127),at(.235,.088),at(.258,.025)],.019,walnut);
    ball(group,at(.258,.016),.022,brass).scale.y=.727;
  }
  for(let i=0;i<6;i++) {
    const a=i*tau/6;
    const at=(r,y)=>V(sin(a)*r,y,cos(a)*r);
    const tip=at(.213,1.696);
    cord(group,[at(.114,1.387),at(.115,1.345),at(.086,1.319),at(.036,1.35),
      at(.025,1.455),at(.054,1.625),at(.113,1.739),at(.184,1.751),at(.222,1.724),tip],.0125,walnut);
    ball(group,tip,.019,brass);
    ball(group,at(.114,1.387),.0138,brass);
  }
  turn([[.012,1.69],[.034,1.714],[.03,1.726],[.014,1.739],[.01,1.79],
    [.029,1.807],[.029,1.823],[.021,1.838],[0,1.85]],brass);
  const hangerZ=.193;
  cord(coat,[V(0,1.595,.222),V(0,1.639,.214),V(0,1.68,.161),
    V(0,1.658,.132),V(0,1.625,.137)],.0048,brass);
  cord(coat,[V(-.193,1.486,hangerZ),V(0,1.599,hangerZ),V(.193,1.486,hangerZ)],.014,walnut);
  // Shape control points are measured from hem to collar. Interpolate the
  // perimeter, with a shallow twist and progressively deeper skirt pleats.
  const pattern=[
    [.38,.245,.102],[.54,.235,.096],[.78,.198,.085],[.94,.166,.077],
    [1.04,.158,.078],[1.17,.175,.086],[1.32,.195,.093],[1.432,.21,.083],
    [1.484,.204,.073],[1.513,.177,.067],[1.57,.073,.047],[1.59,.067,.045]
  ];
  function shape(y){
    const i=pattern.findIndex(p=>p[0]>=y),b=pattern[i]||pattern.at(-1);
    if(i<=0)return b;
    const a=pattern[i-1], t=(y-a[0])/(b[0]-a[0]);
    return [y,a[1]+t*(b[1]-a[1]),a[2]+t*(b[2]-a[2])];
  }
  function drape(a,y,extra=0){
    const [,w,d]=shape(y), skirt=pow(Math.max(0,1.03-y)/.65,1.5);
    const wave=a+.045*sin(4*y)+.08*skirt;
    const folds=(.004+.018*skirt)*(.72*cos(9*wave)+.31*sin(14*wave)+.24*cos(5*wave));
    const z=hangerZ-.026*skirt+.009*sin(5*y);
    return V((w+folds+extra)*sin(a)+.015*skirt,
      y+skirt*(.012*sin(a*3)+.006*cos(7*a)),
      z+(d+folds+extra)*cos(a));
  }
  const chest=(x,y,extra=.004)=>drape(Math.asin(x/shape(y)[1]),y,extra);
  cloth(coat,wool,68,66,(u,v)=>drape(tau*u,.38+1.21*v));
  const samples=(n,map)=>Array.from({length:n},(_,i)=>map(i/n));
  cord(coat,samples(64,u=>drape(u*tau,.388,.001)),.002,lining,true);
  cord(coat,samples(40,v=>drape(.36-.1*v,.38+.92*v,.003)),.002,lining);
  // Folded panels have a rolled centre, rather than sitting flush like a decal.
  function panel(rows,mat,arch){
    cloth(coat,mat,9,(rows.length-1)*6,(u,v)=>{
      const n=v*(rows.length-1),i=Math.min(Math.floor(n),rows.length-2);
      const [y,a,b,h]=rows[i].map((x,j)=>x+(rows[i+1][j]-x)*(n-i));
      return chest(a+(b-a)*u,y,h+arch*sin(PI*u));
    },false);
  }
  panel([[1.23,-.003,.003,.008],[1.48,-.072,.072,.007],[1.588,-.062,.062,.005]],lining,.002);
  for (const s of [-1,1]) {
    panel([[1.19,-.008*s,.003*s,.01],[1.37,.038*s,.113*s,.018],
      [1.448,.053*s,.151*s,.02],[1.466,.061*s,.102*s,.022],
      [1.49,.067*s,.132*s,.02],[1.558,.053*s,.078*s,.011],
      [1.584,.052*s,.06*s,.008]],satin,.012);
    panel([[.81,.081*s,.096*s,.007],[.836,.073*s,.113*s,.009],
      [.904,.123*s,.151*s,.008],[.925,.145*s,.15*s,.005]],satin,.004);
    for(const y of [.907,1.003,1.100,1.197]){
      const p=chest(s*(.049+.037*(y-.95)),y,.008);
      const button=ball(coat,p,.0115,brass);
      button.scale.z=.47;
      button.rotation.y=s*.29;
    }
    // Elbow and wrist folds follow the hanging sleeve, not the body's vertical.
    const sleeve=(u,t,extra=0)=>{
      const a=u*tau, r=.046+.02*t-.005*sin(2.8*PI*t)
        +.004*sin(5*a+t*3)+.005*sin(45*t+2*sin(a))*exp(-70*(t-.42)**2);
      const crown=Math.sqrt(Math.max(0,1-pow(t,11)));
      return V(s*(.208+.036*sin(PI*t)-.029*t)+cos(a)*r*crown,
        .805+.703*t+.008*sin(a)*cos(3*t),
        hangerZ+.078*pow(1-t,2)-.009*sin(t*tau)+sin(a)*(r+extra)*crown);
    };
    cloth(coat,wool,24,38,(u,t)=>sleeve(1-u,t));
    for(const t of [.012,.095])cord(coat,samples(28,u=>sleeve(u,t,.001)),.0024,satin,true);
    const button=sleeve(.25,.055,.003);
    ball(coat,button,.008,brass).scale.z=.45;
    cord(coat,samples(26,u=>chest(s*(.003+.047*u),1.21+.218*u,.024)),.00145,piping);
  }
  // A soft felt hat rests on a side hook; the central finial remains visible.
  const hat=new T.Group();
  coat.add(hat);
  hat.position.set(-.175,1.691,.075);
  hat.rotation.set(.18,-.15,.42);
  cloth(hat,felt,52,7,(u,v)=>{
    const a=tau*u;
    return V(sin(a)*(.074+.069*v),(.018*sin(a)**2-.007*cos(a))*v*v,cos(a)*(.095+.063*v));
  });
  const crown=(a,t,offset=0)=>{
    const r=Math.min(1,Math.sqrt(Math.max(0,1-pow(t,10))))+.02*sin(PI*t);
    return V(sin(a)*(.092*r+offset)* (1-.095*t*Math.max(0,cos(a))),
      .124*t-.023*pow(t,17)*(.45+.55*cos(a)**2),cos(a)*(.112*r+offset));
  };
  cloth(hat,felt,48,27,(u,t)=>crown(tau*u,t));
  cloth(hat,ribbon,48,4,(u,t)=>crown(tau*u,.066+.257*t,.0016));
  return {group,coat};
}
