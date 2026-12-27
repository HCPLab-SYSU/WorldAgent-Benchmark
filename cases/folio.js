// Two destinations on the same cover. Switching focus previews each season.
(() => {
  const front=document.querySelector('.hero');
  const cards=[...front.querySelectorAll('.destinations a')];
  const pen=[
    '<path d="M4 26h31l-4 6H9L4 26Zm4-1 2-7h6v-6h11l4 13M22 12V4m-5 4h10M14 22h10M5 35q4-2 8 0t8 0 8 0 7 0"/><path d="M28 8q4 0 6 4m-6-8q7 0 10 7"/>',
    '<path d="M22 20 9 33l-4-4 4-4 3 3m0-6 2 2M9 25l10-10M19 15a7 7 0 1 1 4 5M28 6q4-4 8 1t-4 8m-9 5a6 6 0 1 0 9-5"/><circle cx="27" cy="13" r="2.6"/><path d="m15 17 5 5"/>'
  ];
  cards.forEach((a,i)=>{
    a.insertAdjacentHTML('afterbegin','<svg class="etch" aria-hidden="true" viewBox="0 0 40 40">'+pen[i]+'</svg>');
    a.addEventListener('pointerenter',ev=>{if(ev.pointerType==='mouse')front.classList.toggle('frost',i===1)});
    a.addEventListener('pointerleave',()=>front.classList.remove('frost'));
    a.addEventListener('focus',()=>front.classList.toggle('frost',i===1));
    a.addEventListener('blur',()=>front.classList.remove('frost'));
    a.addEventListener('keydown',ev=>{
      if(ev.key==='ArrowLeft'||ev.key==='ArrowRight'){ev.preventDefault();cards[1-i].focus()}
    });
  });
  const motion=matchMedia('(prefers-reduced-motion:no-preference)');
  const cover=front.querySelector('.panorama');
  const surface=document.createElement('canvas');
  surface.className='sea-glints';surface.setAttribute('aria-hidden','true');
  cover.querySelector('.winter').after(surface);
  const ctx=surface.getContext('2d');
  if(!ctx)return;
  let id,inside=false,latest=0;
  const ripple=Array.from({length:96},(_,n)=>[.38+.62*(n*.618033%1),.655+.317*(n*.31923%1),1+n%5,n*1.39]);
  function size(){
    surface.width=Math.min(1680,front.clientWidth);
    surface.height=surface.width*front.clientHeight/front.clientWidth;
  }
  function draw(now){
    id=requestAnimationFrame(draw);
    if(now-latest<55)return;
    latest=now;
    const t=now/1000,w=surface.width,h=surface.height;
    ctx.clearRect(0,0,w,h);
    if(front.classList.contains('frost')){
      for(let i=1;i<=148;i++){
        const depth=(i*.618034)%1;
        const x=((i*.754878+t*.008+Math.sin(i+t*.38)*.006)%1)*w;
        const y=((i*.38125+t*(.03+.045*depth))%1)*h;
        ctx.fillStyle='rgba(235,247,255,'+(.2+.55*depth)+')';
        ctx.beginPath();ctx.arc(x,y,.5+depth*1.3,0,Math.PI*2);ctx.fill();
      }
      return;
    }
    for(const [x,y,len,q] of ripple){
      const sx=x*w+Math.sin(t*.7+q)*8,sy=y*h+Math.sin(t*1.4+q)*1.1;
      const phase=(Math.cos(q+t*(1+len*.12))*.5+.5)**4;
      if((x>.69&&y>.74)||phase<.05)continue;
      ctx.fillStyle='rgba(254,231,184,'+phase*.52+')';
      ctx.fillRect(sx-len*phase,sy,len*phase*2.3,.6+phase*.7);
    }
  }
  function sync(){
    cancelAnimationFrame(id);
    front.classList.toggle('above-fold',inside&&!document.hidden);
    if(inside&&motion.matches&&!document.hidden) id=requestAnimationFrame(draw);
    else ctx.clearRect(0,0,surface.width,surface.height);
  }
  new ResizeObserver(size).observe(front);
  new IntersectionObserver(([entry])=>{inside=entry.isIntersecting;sync()}).observe(front);
  document.addEventListener('visibilitychange',sync);
  motion.addEventListener('change',sync);
})();
