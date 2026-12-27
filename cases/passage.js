// The scroll passage never cancels wheel or touch input. The divider takes
// precedence over automatic movement as soon as the visitor handles it.
(() => {
  const root=document.getElementById('manor'), track=root.closest('.em-passage');
  const stage=root.querySelector('.em-stage'), estate=root.querySelector('.em-estate');
  const caption=root.querySelector('figcaption'), compare=root.querySelector('.em-compare');
  const blade=document.createElement('div');
  blade.className='em-blade';
  blade.innerHTML='<b></b><b></b><input type="range" min="0" max="100" step="1" value="42" id="em-slice"><span class="em-cross" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="m8 8-4 4 4 4m8-8 4 4-4 4"/></svg></span>';
  stage.append(blade);
  const input=blade.querySelector('input'),tags=blade.querySelectorAll('b');
  const hint=document.createElement('span');
  hint.className='em-instruction';
  hint.innerHTML='<svg viewBox="0 0 24 24"><path d="M2 12h20M6 8l-4 4 4 4M18 8l4 4-4 4"/></svg><span></span>';
  compare.before(hint);
  const motion=matchMedia('(prefers-reduced-motion:no-preference)');
  const desktop=matchMedia('(min-width:851px) and (min-height:660px)');
  const clamp=v=>Math.min(1,Math.max(0,v));
  const ease=v=>v*v*(3-2*v);
  const cn=()=>document.documentElement.lang.startsWith('zh');
  let dragged=false,showHall=false,frame=0,stop=0,fraction=-1,captured,prev=-1,scene=null,step=null;
  function valueText(){
    const num=Math.round(fraction*100);
    input.setAttribute('aria-valuetext',cn()?'建筑图 '+num+'%，实景 '+(100-num)+'%':num+'% study, '+(100-num)+'% in color');
  }
  function translate(){
    tags[0].textContent=cn()?'建筑图':'Study';
    tags[1].textContent=cn()?'实景':'In color';
    hint.lastChild.textContent=cn()?'拖动对比':'Slide to compare';
    input.setAttribute('aria-label',cn()?'拖动对比建筑图和实景':'Compare the architectural study with the finished scene');
    valueText();
  }
  function paint(n,force=false) {
    n=Math.round(clamp(n)*1000)/1000;
    if(!force && n===fraction)return;
    fraction=n;
    const normalized=n===0||n===1?n:clamp(.5+(n-.498)*stage.clientWidth/(estate.offsetWidth||stage.clientWidth||1));
    root.style.setProperty('--em-cut',(normalized*100)+'%');
    root.style.setProperty('--em-split',(n*100)+'%');
    input.value=Math.round(n*100);
    valueText();
    root.dispatchEvent(new CustomEvent('em-slice',{detail:{fraction:n}}));
  }
  function update(force=false) {
    frame=0;
    const bounds=track.getBoundingClientRect();
    const pinned=desktop.matches&&motion.matches;
    const travel=track.offsetHeight-root.offsetHeight;
    const distance=stop-bounds.top;
    const progress=clamp(distance/Math.max(1,travel));
    const timeline=pinned?progress:0;
    if(timeline!==prev){
      root.dataset.note=timeline<.08?'':timeline<.53?'1':'2';
      root.dispatchEvent(new CustomEvent('em-scrub',{detail:{progress:timeline}}));
      prev=timeline;
    }
    if(scene!=='estate'||dragged)return;
    // Approach from the clay side. The case rests with its divider off-centre.
    // Continue down the page to uncover the house, or scroll back to take it apart.
    const approach=clamp((bounds.top-stop)/(.75*innerHeight));
    const cut=pinned ? .465+.515*ease(approach)-.465*ease(progress) : .465;
    paint(cut,force);
  }
  function queue(){if(!frame)frame=requestAnimationFrame(()=>update())}
  function resize(){
    stop=Math.min(64,innerHeight-root.offsetHeight);
    track.style.setProperty('--em-stop',stop+'px');
    track.classList.add('is-journey');
    if(dragged||scene!=='estate')paint(fraction,true);
    update(true);
  }
  function refresh(){
    const changed=scene!==root.dataset.scene||step!==root.dataset.act;
    scene=root.dataset.scene;step=root.dataset.act;
    if(changed)showHall=false;
    const isHall=scene==='hall'&&root.classList.contains('em-ready')&&step==='0';
    blade.hidden=scene!=='estate'&&!(isHall&&showHall);
    hint.hidden=scene!=='estate'||root.classList.contains('em-orbit-live');
    compare.hidden=!isHall;
    compare.setAttribute('aria-pressed',String(showHall));
    if(scene!=='estate')paint(showHall?.5:0);
    else if(changed){dragged=false;update(true)}
  }
  compare.onclick=()=>{
    showHall=!showHall;
    refresh();
    if(showHall)input.focus({preventScroll:true});
  };
  function move(event){
    const rect=stage.getBoundingClientRect();
    paint((event.clientX-rect.left)/rect.width);
  }
  input.addEventListener('pointerdown',event=>{
    if(!event.isPrimary||event.button!==0)return;
    event.preventDefault();
    dragged=true;
    captured=event.pointerId;
    input.setPointerCapture(captured);
    input.focus({preventScroll:true});
    blade.classList.add('em-drag');
    move(event);
  });
  input.addEventListener('pointermove',e=>{
    if(e.pointerId===captured){e.preventDefault();move(e)}
  });
  input.addEventListener('lostpointercapture',()=>{captured=undefined;blade.classList.remove('em-drag')});
  input.addEventListener('input',()=>{dragged=true;paint(input.valueAsNumber/100)});
  input.addEventListener('dblclick',()=>{dragged=false;scene==='estate'?update(true):paint(.5)});
  root.querySelector('#em-reset').addEventListener('click',()=>{dragged=false;showHall=false;refresh();update(true)});
  new MutationObserver(refresh).observe(root,{attributes:true,attributeFilter:['data-scene','data-act','class']});
  new MutationObserver(translate).observe(document.documentElement,{attributes:true,attributeFilter:['lang']});
  new ResizeObserver(resize).observe(root);
  new ResizeObserver(resize).observe(stage);
  window.addEventListener('scroll',queue,{passive:true});
  window.addEventListener('resize',resize);
  window.addEventListener('load',resize);
  motion.addEventListener('change',resize);
  refresh();translate();resize();
})();
