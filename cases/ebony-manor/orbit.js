// Keep the illustrated scene until an explicit drag or button press.
(() => {
  const root=document.querySelector("#manor");
  if(!root || !window.DecompressionStream || !window.WebGL2RenderingContext)return;
  const local=document.currentScript.src;
  const stage=root.querySelector(".em-stage");
  const estate=stage.querySelector(".em-estate");
  const caption=root.querySelector(".em-figure figcaption");
  const tr=(en,cn)=>document.documentElement.lang.startsWith("zh")?cn:en;
  const button=document.createElement("button");
  button.id="em-orbit";
  button.type="button";
  button.innerHTML='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M18 8c3 1 5 2 5 4 0 3-5 5-11 5S1 15 1 12c0-2 2-3 5-4M9 14l3 3-3 3"/><circle cx="12" cy="9" r="5"/></svg><span></span>';
  const door=document.createElement("button");
  door.type="button";
  door.id="em-orbit-enter";
  door.dataset.view="hall";
  const status=document.createElement("span");
  status.id="em-orbit-status";
  status.setAttribute("role","status");
  caption.append(door,button,status);
  let scene,canvas,drag,pending,disabled=false,failed=false,visible=true,raf=0;
  let azimuth=-30,elevation=26,library,notice,lastProgress,fraction=0;
  const clamp=(x,min,max)=>Math.max(min,Math.min(x,max));
  function sync(){
    const outside=root.dataset.scene==="estate";
    button.hidden=!outside||disabled;
    door.hidden=!scene||!outside;
    door.textContent=tr("Enter the hall","进入大厅");
    button.lastChild.textContent=scene?tr("Reset view","恢复视角"):pending?tr("Loading…","加载中…"):tr("Orbit in 3D","旋转庄园");
    button.setAttribute("aria-expanded",String(Boolean(scene)));
    button.title=pending?tr("Cancel loading","取消加载"):scene?tr("Return to the fixed view","返回固定视角"):tr("Drag to rotate the estate","拖动旋转庄园");
    status.textContent=failed&&outside?tr("3D unavailable. You can still enter the hall.","暂不支持三维旋转，仍可进入大厅。"):"";
    if(canvas)canvas.setAttribute("aria-label",tr("Drag or use arrow keys to rotate. Escape resets the view.","拖动或用方向键旋转。按 Esc 恢复视角。"));
  }
  function finish(error=false){
    cancelAnimationFrame(raf);
    raf=0;
    pending?.abort();
    pending=null;
    scene?.dispose();
    scene=null;
    canvas?.remove();
    canvas=null;
    drag=null;
    root.classList.remove("em-orbit-live","em-orbit-pending");
    if(error){
      disabled=failed=true;
      root.classList.remove("em-orbit-available");
      clearTimeout(notice);
      notice=setTimeout(()=>{failed=false;sync()},4200);
    }
    sync();
  }
  function external(){
    if(window.HarborThree)return;
    if(!library)library=new Promise((resolve,reject)=>{
      const script=document.createElement("script");
      script.src=new URL("../../assets/stage.js",local);
      script.onload=resolve;
      script.onerror=reject;
      document.head.append(script);
    });
    return library;
  }
  function redraw(){
    if(!scene||raf||!visible||document.hidden)return;
    raf=requestAnimationFrame(()=>{
      raf=0;
      if(scene&&visible&&!document.hidden)scene.draw(azimuth,elevation,fraction);
    });
  }
  root.addEventListener("em-slice",event=>{
    const next=event.detail?.fraction;
    if(!Number.isFinite(next)||next===fraction)return;
    fraction=clamp(next,0,1);
    redraw();
  });
  // Follow the scroll delta from the user's current pose. Keep the baseline
  // up to date while passive, loading or dragging, without opening the model.
  root.addEventListener("em-scrub",event=>{
    const progress=event.detail?.progress;
    if(!Number.isFinite(progress))return;
    const delta=progress-(lastProgress??progress);
    lastProgress=progress;
    if(!delta||!scene||drag?.active||!root.classList.contains("em-orbit-live"))return;
    azimuth+=delta*50;
    elevation=clamp(elevation+delta*4,17,48);
    redraw();
  });
  async function activate(focus){
    if(scene||pending||disabled||root.dataset.scene!=="estate")return;
    const task=new AbortController();
    pending=task;
    root.classList.add("em-orbit-pending");
    sync();
    try{
      const api=await import(new URL("exterior.js",local));
      if(task.signal.aborted)return;
      const [buf]=await Promise.all([api.loadEstate(new URL("snowbound.mesh",local),task.signal),external()]);
      if(task.signal.aborted)return;
      canvas=document.createElement("canvas");
      canvas.id="em-orbit-canvas";
      canvas.tabIndex=0;
      stage.append(canvas);
      const split=parseFloat(root.style.getPropertyValue("--em-split"));
      if(Number.isFinite(split))fraction=clamp(split/100,0,1);
      scene=api.exterior(canvas,buf,()=>finish(true));
      canvas.addEventListener("keydown",event=>{
        const steps={ArrowRight:[9,0],ArrowLeft:[-9,0],ArrowUp:[0,4],ArrowDown:[0,-4]};
        if(!(event.key in steps))return;
        event.preventDefault();
        event.stopPropagation();
        const [x,y]=steps[event.key];
        azimuth+=x;
        elevation=clamp(elevation+y,17,48);
        redraw();
      });
      pending=null;
      root.classList.replace("em-orbit-pending","em-orbit-live");
      sync();
      if(focus&&document.activeElement===button)canvas.focus({preventScroll:true});
      redraw();
    }catch{
      if(!task.signal.aborted)finish(true);
    }
  }
  button.addEventListener("click",()=>{
    if(scene||pending)finish();
    else {azimuth=-42;elevation=31;activate(true)}
  });
  root.addEventListener("click",ev=>{
    if(ev.target.closest("#em-reset")&&(scene||pending))finish();
  });
  stage.addEventListener("dragstart",ev=>{if(estate.contains(ev.target))ev.preventDefault()});
  stage.addEventListener("pointerdown",ev=>{
    if(disabled||!ev.isPrimary||ev.button!==0||ev.target.closest("button,a")||root.dataset.scene!=="estate")return;
    if(ev.target!==canvas&&!estate.contains(ev.target))return;
    drag={id:ev.pointerId,x:ev.clientX,y:ev.clientY,angle:scene||pending?azimuth:-30,pitch:scene||pending?elevation:26};
  });
  stage.addEventListener("pointermove",ev=>{
    if(!drag||ev.pointerId!==drag.id||!ev.buttons)return;
    const dx=ev.clientX-drag.x,dy=ev.clientY-drag.y;
    if(!drag.active){
      if(Math.abs(dx)+Math.abs(dy)<7)return;
      if(ev.pointerType==="touch"&&Math.abs(dx)<Math.abs(dy))return;
      stage.setPointerCapture(drag.id);
      drag.active=true;
      lastProgress=undefined;
    }
    azimuth=drag.angle-dx*175/stage.clientWidth;
    elevation=clamp(drag.pitch+dy*64/stage.clientHeight,17,48);
    if(!scene&&!pending)activate(false);
    redraw();
  });
  for(const name of ["pointerup","pointercancel","lostpointercapture"])stage.addEventListener(name,ev=>{
    if(drag&&drag.id===ev.pointerId&&ev.target===stage)drag=null;
  });
  document.addEventListener("keydown",event=>{
    if(event.key==="Escape"&&(scene||pending)){
      event.preventDefault();
      const focus=document.activeElement===canvas||document.activeElement===door;
      finish();
      if(focus)button.focus({preventScroll:true});
    }
  });
  new MutationObserver(()=>{
    if(root.dataset.scene!=="estate"&&(scene||pending))finish();
    else sync();
  }).observe(root,{attributes:true,attributeFilter:["data-scene"]});
  new MutationObserver(sync).observe(document.documentElement,{attributes:true,attributeFilter:["lang"]});
  new IntersectionObserver(([entry])=>{
    visible=entry.isIntersecting;
    if(visible)redraw();
  }).observe(stage);
  new ResizeObserver(redraw).observe(stage);
  document.addEventListener("visibilitychange",redraw);
  window.addEventListener("pagehide",()=>finish());
  root.classList.add("em-orbit-available");
  sync();
})();
