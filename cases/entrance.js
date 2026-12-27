// A turn of the dial leads the reader from the snow to the first question.
(() => {
  const root=document.querySelector('#manor');
  const $=s=>root.querySelector(s);
  const motion=matchMedia('(prefers-reduced-motion: no-preference)');
  const ease='cubic-bezier(.16,.72,.19,1)';
  const home=!root.hasAttribute('data-fullcase');
  function animate(el,frames,duration,delay=0,easing=ease) {
    if(!motion.matches||!el||!el.animate)return;
    return el.animate(frames,{duration,delay,easing,fill:'backwards'});
  }
  function rise(el, delay) {
    animate(el,[{opacity:0,translate:'0 20px'},{opacity:1,translate:'0 0'}],790,delay);
  }
  function open() {
    if(!motion.matches)return;
    for(const [i,node] of [...root.querySelectorAll('.em-header > *, .em-index, .em-entry, #em-begin, .em-links')].entries())
      rise(node, i*82);
    animate($('.em-stage'),[
      {scale:'.79',opacity:0,translate:'0 26px'},
      {scale:'1.012',opacity:1,translate:'0 -3px',offset:.74},
      {scale:'1',opacity:1,translate:'0 0'}
    ],1450,15,'cubic-bezier(.2,.54,.28,.99)');
    animate($('.em-dial'),[{rotate:'-38deg'},{rotate:'0deg'}],1980);
    rise($('#em-door'),700);
    rise($('.em-figure figcaption'),650);
    if(!home) pins();
  }
  function pins(){
    [...root.querySelectorAll('.em-pins button span')].forEach((node,i)=>{
      animate(node,[{opacity:0,transform:'translateY(17px)'},{opacity:1,transform:'translateY(0)'}],500,330+i*90);
    });
  }
  let outside = true;
  new IntersectionObserver(([entry])=>{
    if(!entry.isIntersecting){outside=true;return}
    if(outside && entry.intersectionRatio>=.12){
      outside=false;
      if(+root.dataset.act===0 && (home?root.dataset.scene==='estate':root.dataset.scene==='hall'))open();
    }
  },{threshold:[0,.12]}).observe(root);

  let scene=root.dataset.scene,act=root.dataset.act;
  new MutationObserver(()=>{
    const before=scene,previous=act;
    scene=root.dataset.scene;act=root.dataset.act;
    if(!motion.matches) return;
    if(previous!==act) {
      rise($('#manor-title'),0);
      rise($('#em-intro'),55);
      rise($('.em-notes > div:not([hidden])'),90);
    }
    if(scene===before)return;
    if(before==='estate'){
      // Keep the real exterior visible through the start of the doorway dissolve.
      const layer=document.createElement('div');
      layer.className='em-estate em-through';
      layer.setAttribute('aria-hidden','true');
      layer.append($('.em-estate > img').cloneNode());
      $('.em-stage').append(layer);
      const travel=animate(layer,[{scale:'1',opacity:1},{scale:'1.07',opacity:.95,offset:.32},{scale:'1.43',opacity:0}],630,0,'cubic-bezier(.48,0,.38,1)');
      if(travel)travel.finished.then(()=>layer.remove(),()=>layer.remove());
      else layer.remove();
      animate($('.em-interior'),[{scale:'.65',opacity:0},{scale:'1',opacity:1}],780,235);
    }else if(scene==='estate'){
      animate($('.em-estate'),[{scale:'1.24',opacity:0},{scale:'1',opacity:1}],820);
    }else if(!root.classList.contains('em-ready')){
      animate($('.em-photo'),[{opacity:.25,scale:'1.08'},{opacity:1,scale:'1'}],500);
    }
    if(scene==='hall')pins();
    rise($('#em-location'),55);
  }).observe(root,{attributes:true,attributeFilter:['data-act','data-scene']});
})();
