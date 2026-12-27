// Coordinates follow the 2400 x 1424 orthographic render of the estate.
(() => {
  const estate = document.querySelector('#manor .em-estate');
  if (!estate || estate.querySelector('.em-winter')) return;
  const manor = estate.closest('#manor');
  const canvas = document.createElement('canvas');
  const ctx = canvas.getContext('2d');
  if (!ctx) return;
  canvas.setAttribute('aria-hidden', 'true');
  canvas.className = 'em-winter';
  estate.insertBefore(canvas, estate.querySelector('#em-door'));
  estate.classList.add('em-weather');
  const reduced = matchMedia('(prefers-reduced-motion: reduce)');
  const {sin, cos, PI, min, max, abs} = Math;
  const clamp = n => min(1, max(0, n));
  const soft = n => clamp(n) ** 2 * (3 - 2 * clamp(n));
  const wrap = (x, period) => x - Math.floor(x / period) * period;
  let seed = 7439;
  const random = () => (seed = seed * 16807 % 2147483647) / 2147483647;
  // Reuse soft-edged light and vapour textures instead of blurring each particle.
  function disc(stops) {
    const tile = document.createElement('canvas');
    tile.width = tile.height = 96;
    const c = tile.getContext('2d'), grad = c.createRadialGradient(48,48,0,48,48,48);
    stops.forEach(([offset,color]) => grad.addColorStop(offset,color));
    c.fillStyle = grad;
    c.fillRect(0,0,96,96);
    return tile;
  }
  const gold = disc([[0,'#fffbc2'],[.18,'#ffdc76b4'],[.46,'#ffae5066'],[1,'#ff863000']]);
  const cloud = disc([[0,'#f7ffff'],[.4,'#e8f2f9cf'],[.76,'#cfdfef66'],[1,'#adc1d400']]);
  const shade = disc([[0,'#7391afde'],[.54,'#587a9e86'],[1,'#486b9100']]);
  const fluff = disc([[0,'#fff'],[.41,'#fffffffc'],[.68,'#f3fcffb8'],[1,'#def4ff00']]);
  function stamp(tex,x,y,w,h,a) {
    ctx.globalAlpha = clamp(a);
    ctx.drawImage(tex,x-w/2,y-h/2,w,h);
  }
  // The two main rooms, lamp posts, tower lantern, and pools on the snow.
  const lamps = [[1102,748],[1232,716],[1177,815],[1291,787],[1405,873],[1291,901]];
  const windows = [[470,592],[561,677],[633,699],[722,713],[785,699],[852,685],
    [915,673],[1007,652],[1114,627],[1221,601],[1607,832],[1759,841],[1891,809],[2028,775],[2178,690]];
  function light(t) {
    lamps.forEach(([x,y],i) => {
      const f = .83 + .08*sin(t*4+i) + .07*cos(9*t+3*i) + .05*sin(19*t+i);
      stamp(gold,x,y,114*f,115*f,f);
      stamp(gold,x,y+65,177,87,.5*f);
    });
    const beacon = .5 + .5*sin(t*1.63);
    stamp(gold,994,223,300,180,.3 + .45*beacon);
    stamp(gold,973+40*beacon,219,90,86,.78);
    windows.forEach(([x,y],i) => {
      const sweep = max(0, cos(i*.65-t*1.55))**4;
      stamp(gold,x,y,115,151,.1+.36*sweep);
    });
    // A passer-by crosses four individual arched windows, disappearing behind mullions.
    const s = wrap(t+1.6, 14);
    if (s>5) return;
    const x = 680 + s*55;
    for (const [cx,cy] of windows.slice(3,7)) {
      if (abs(x-cx)>40) continue;
      ctx.save();
      ctx.beginPath();
      ctx.rect(cx-19,cy-22,38,45);
      ctx.clip();
      ctx.globalAlpha = .68;
      ctx.fillStyle = '#342931';
      const y = cy - 6 + 2*sin(10*t);
      ctx.beginPath();
      ctx.arc(x,y,8.6,0,2*PI);
      ctx.fill();
      ctx.beginPath();
      ctx.ellipse(x-3,y+26,15,21,-.13,0,2*PI);
      ctx.fill();
      ctx.restore();
    }
  }
  // Each puff inherits wind at emission. It expands, curls and disperses as it rises.
  const stacks = [[553,353,1],[1180,234,.94],[1732,467,1.1],[848,727,.77]];
  function smoke(t,wind) {
    stacks.forEach(([cx,cy,k],i) => {
      for(let j=0;j<31;j++) {
        const a = wrap(t*(.21+i*.012) + j/31 + i*.27,1);
        const roll = t*2.8 - a*13 + i;
        const x = cx + k*a*(72+wind*29 + 101*a + sin(roll)*36 + cos(24*a+4*t)*11);
        const y = cy - k*(a*377 - 84*a*a + 13*a*cos(roll));
        const size = 27 + a*k*(148+26*sin(roll));
        const alpha = .34*(1-a)**1.24;
        stamp(shade,x+size*.1,y+size*.06,size*1.1,size,alpha*.82);
        stamp(cloud,x-size*.06,y-size*.09,size*.92,size,alpha);
      }
    });
  }
  // Rooks glide over the belfry. Each alternates several wing beats and a glide.
  function rooks(t) {
    ctx.fillStyle = '#263b4e';
    const lead = wrap((t+1.7)*242, 4560);
    for (const [i,offset] of [0,88,208,360].entries()) {
      const x = lead-offset;
      if(x<0 || x>2400) continue;
      const y = 27 + 65*sin(.003*x+1) + 73*cos(.0018*x+.2) + 41*i + 6*sin(t*2+i);
      const flap = .28 + .87*sin(14*t+i*2)*soft(.89+sin(1.8*t-i*.45));
      const r = 30-i*2.2;
      ctx.globalAlpha = .87*soft(x/246)*soft((2400-x)/288);
      ctx.beginPath();
      ctx.moveTo(x-r,y-r*flap*.73);
      ctx.quadraticCurveTo(x-r*.48,y-r*(.2+.7*flap),x,y);
      ctx.quadraticCurveTo(x+r*.47,y-r*(.38+.7*flap),x+r,y-r*flap);
      ctx.quadraticCurveTo(x+r*.38,y-r*(.26+.35*flap),x,y+7);
      ctx.quadraticCurveTo(x-r*.55,y-r*(.02+.36*flap),x-r,y-r*flap*.73);
      ctx.fill();
    }
  }
  const snow = Array.from({length:420},(_,i) => {
    const d = i<245 ? .18 : i<380 ? .5 : 1;
    return {d, x:random()*2700, y:random()*1660, p:random()*2*PI,
      v:(109+145*d)*(.76+.6*random()), r:(6+21*d*d)*(.8+.45*random())};
  });
  let cursorX=-500,cursorY=-500,breath=0;
  estate.addEventListener('pointermove',e => {
    const box=estate.getBoundingClientRect();
    cursorX=(e.clientX-box.left)*2400/box.width;
    cursorY=(e.clientY-box.top)*1424/box.height;
    breath=1;
  },{passive:true});
  function storm(t,wind) {
    for (const {x,y,v,d,r,p} of snow) {
      const phase = p + t*1.62;
      let u = wrap(x+v*(.32*t+.35*wind)+d*67*sin(phase),2700)-150;
      let h = wrap(y+v*t+10*cos(phase),1660)-236;
      if (u<0 || h< -200 || h>1380 || u>2400) continue;
      const dx=u-cursorX,dy=h-cursorY;
      const swirl=soft(1-(dx*dx+dy*dy)/118000)*breath;
      u += (dx*.82-dy*.56)*swirl;
      h += (dx*.56+dy*.82)*swirl;
      const edge = soft(min(u,2400-u,h+200,1380-h)/245);
      const a = edge * (.68+.28*sin(phase*1.43));
      if(d===1) {
        stamp(shade,u+3,h+2,r*1.36,r*1.4,.36*a);
        stamp(cloud,u,h,r,r*1.14,.88*a);
      } else {
        stamp(fluff,u,h,r,r*1.19,a);
      }
    }
  }
  let frame = 0, last = 0, time = 0, visible = false;
  function paint() {
    const t = reduced.matches ? 7.6 : time;
    const wind = .5*sin(.84*t)+.33*sin(1.52*t)+.2*sin(1.98*t);
    ctx.setTransform(canvas.width/2400,0,0,canvas.height/1680,0,canvas.height*256/1680);
    ctx.clearRect(0,-256,2400,1680);
    light(t);
    smoke(t,wind);
    rooks(t);
    storm(t,wind);
  }
  function tick(now) {
    frame = requestAnimationFrame(tick);
    if(now-last<32) return;
    const dt = min(.08,(now-last)*.001);
    time+=dt;
    breath *= Math.exp(-2.55*dt);
    last=now;
    paint();
  }
  function sync(){
    cancelAnimationFrame(frame);
    if (!visible || document.hidden || estate.hidden || manor.classList.contains('em-orbit-live') || !estate.clientWidth) return;
    const w = min(1600,Math.round(estate.clientWidth*min(2,devicePixelRatio||1)));
    canvas.width=w;
    canvas.height=Math.round(w*.7);
    paint();
    last=performance.now();
    if (!reduced.matches) frame=requestAnimationFrame(tick);
  }
  new IntersectionObserver(([entry])=>{visible=entry.isIntersecting;sync()}).observe(estate);
  new ResizeObserver(sync).observe(estate);
  let orbit = false;
  new MutationObserver(() => {
    const live = manor.classList.contains('em-orbit-live');
    if (live !== orbit) { orbit=live;sync(); }
  }).observe(manor,{attributes:true,attributeFilter:['class']});
  document.addEventListener('visibilitychange',sync);
  reduced.addEventListener('change',sync);
})();
