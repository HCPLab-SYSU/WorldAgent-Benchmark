// Full-resolution plates, with the same control for mouse, touch and keyboard.
(() => {
  const nav=document.querySelector("header nav");
  const opener=document.createElement("button");
  opener.type="button";
  opener.className="case-menu";
  opener.innerHTML='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M3 8h18M3 15h18"/><path d="M5 5l14 14M19 5L5 19"/></svg>';
  nav.id="case-contents";
  opener.setAttribute("aria-controls",nav.id);
  opener.setAttribute("aria-expanded","false");
  nav.before(opener);
  const closeNav=()=>opener.setAttribute("aria-expanded","false");
  opener.onclick=()=>opener.setAttribute("aria-expanded",opener.getAttribute("aria-expanded")!=="true");
  document.addEventListener("click",e=>{if(!opener.contains(e.target))closeNav()});
  document.addEventListener("keydown",e=>{
    if(e.key==="Escape"&&opener.getAttribute("aria-expanded")==="true"){closeNav();opener.focus()}
  });
  document.addEventListener("focusin",e=>{if(!nav.contains(e.target)&&!opener.contains(e.target))closeNav()});
  matchMedia("(max-width:970px)").addEventListener("change",closeNav);
  const el=document.querySelector('.lens-screen,.prints');
  if(!el)return;
  const pages=[...el.querySelectorAll('img')];
  const dialog=document.createElement('dialog');
  dialog.className='proof';
  dialog.innerHTML='<div class="proof-top"><strong></strong><button type="button" autofocus>×</button></div><img alt=""><div class="proof-btm"><button type="button">←</button><span></span><button type="button">→</button></div>';
  document.body.append(dialog);
  const [close,prev,next]=dialog.querySelectorAll('button');
  const img=dialog.querySelector('img');
  let k=0;
  const zoom=document.createElement('button');
  zoom.className="enlarge";
  zoom.innerHTML='<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 9V3h6m6 0h6v6m0 6v6h-6m-6 0H3v-6"/></svg>';
  function localize(){
    const cn=document.documentElement.lang.startsWith('zh');
    opener.setAttribute("aria-label",cn?"本页目录":"Page contents");
    for(const [node,en,zh] of [[zoom,'View full screenshot','放大实机截图'],[close,'Close','关闭'],[prev,'Previous','上一张'],[next,'Next','下一张']]){
      node.setAttribute("aria-label",cn?zh:en);
      node.title=cn?zh:en;
    }
    dialog.setAttribute("aria-label",cn?'游戏实机画面':'In-game screenshots');
  }
  new MutationObserver(localize).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});
  localize();
  el.append(zoom);
  function go(index){
    k=(index+pages.length)%pages.length;
    img.src=pages[k].src;
    img.alt=pages[k].alt;
    dialog.querySelector('strong').textContent=pages[k].alt;
    dialog.querySelector('span').textContent='0'+(k+1)+'   /   0'+pages.length;
  }
  zoom.onclick=()=>{
    go(Math.max(0,pages.findIndex(i=>i.classList.contains('shown'))));
    dialog.showModal();
  };
  close.onclick=()=>dialog.close();
  prev.onclick=()=>go(k-1);
  next.onclick=()=>go(k+1);
  dialog.addEventListener('click',e=>{if(e.target===dialog)dialog.close()});
  dialog.addEventListener('keydown',e=>{
    if(e.key==='ArrowRight')go(k+1);
    if(e.key==='ArrowLeft')go(k-1);
  });
  let x;
  img.onpointerdown=e=>{x=e.clientX};
  img.onpointerup=e=>{if(Math.abs(e.clientX-x)>54)go(k+(x>e.clientX?1:-1))};
  if(matchMedia('(prefers-reduced-motion:no-preference)').matches){
    const reveal=new IntersectionObserver(entries=>{
      for(const {target,isIntersecting} of entries)if(isIntersecting){
        reveal.unobserve(target);
        target.animate([{translate:'0 24px',opacity:.3},{translate:'0 0',opacity:1}],{duration:810,easing:'cubic-bezier(.12,.7,.21,1)'});
      }
    },{rootMargin:'0px 0px -4%'});
    for(const block of document.querySelectorAll('.plate,.folio,.chapters a,#signal .note,#view-heading,#download>div,.section-title'))reveal.observe(block);
  }
})();
