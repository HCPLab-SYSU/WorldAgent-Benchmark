(() => {
  const $=s=>document.querySelector(s);
  const all=s=>[...document.querySelectorAll(s)];
  const head=$('header'), links=all('header nav a');
  const entries=all('.lens-strip article'),controls=all('.lens-foot button');
  const slides=all('.lens-screen img'), pin=$('.lens-pin');
  let shown=-1;
  const moving=matchMedia('(prefers-reduced-motion:no-preference)');
  function mark(n){
    if(n===shown)return;
    entries.forEach((el,i)=>{
      el.classList.toggle('here',i===n);
      controls[i].setAttribute('aria-pressed',i===n);
      slides[i].classList.toggle('shown',i===n);
      slides[i].setAttribute('aria-hidden',i!==n);
    });
    shown=n;
  }
  function target(){
    if(innerWidth>800||innerHeight<536)return Math.max(head.offsetHeight+120,innerHeight*.53);
    const top=head.offsetHeight+pin.offsetHeight;
    return top+Math.min(147,(innerHeight-top)*.4);
  }
  let raf;
  function update(){
    raf=null;
    head.classList.toggle('fixed',scrollY>30);
    const active=links.findLast(a=>$(a.hash).getBoundingClientRect().top<=innerHeight*.38)||links[0];
    links.forEach(a=>a===active?a.setAttribute('aria-current','location'):a.removeAttribute('aria-current'));
    const line=target();
    mark(Math.max(0,entries.findLastIndex(a=>a.getBoundingClientRect().top<=line)));
  }
  const queue=()=>{raf??=requestAnimationFrame(update)};
  for(const event of ['scroll','resize','load'])window.addEventListener(event,queue,{passive:true});
  controls.forEach((button,i)=>{
    button.onclick=()=>{
      const box=entries[i].getBoundingClientRect();
      window.scrollBy({top:box.top-target()+Math.min(box.height*.46,innerWidth>800?350:104),behavior:moving.matches?'smooth':'instant'});
      mark(i);
    };
    entries[i].addEventListener('focusin',()=>mark(i));
  });
  update();
})();
