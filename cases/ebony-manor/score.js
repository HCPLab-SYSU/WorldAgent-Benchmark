(() => {
  const desk = document.querySelector('#score');
  if (!desk) return;
  const ns = 'http://www.w3.org/2000/svg';
  const music = desk.querySelector('.sc-music');
  function draw(parent, name, attrs) {
    const item = document.createElementNS(ns, name);
    for (const [key, value] of Object.entries(attrs)) item.setAttribute(key, value);
    parent.append(item);
    return item;
  }
  // Original musical vignette. Staff positions count upward from the bottom line.
  const melody = [
    [0,2,4,7,6,5,4,2,3,1,3,5,7,6,5,2],
    [1,3,4,5,3,2,1,0,4,6,8,7,5,3,1,-1],
    [2,4,6,7,6,5,4,2,1,3,5,4,2,1,0,2]
  ];
  const bass = [[3,7,1,5,2,6,0,4],[4,1,3,6,2,5,4,1],[0,3,4,1,2,5,3,0]];
  function note(row,x,level,half) {
    const y=24-level*3;
    const dir=level>3?-1:1;
    const note = draw(row,'g',{transform:'translate('+x+' '+y+')'});
    draw(note,'ellipse',{rx:4.1,ry:2.7,transform:'rotate(-22)',fill:half?'none':'currentColor','stroke-width':half?1.7:.5});
    draw(note,'path',{d:'M'+(3.6*dir)+' 0v'+(-21*dir),'stroke-width':1});
  }
  melody.forEach((tune,i)=>{
    const group=draw(music,'g',{transform:'translate(40 '+(113+115*i)+')'});
    draw(group,'path',{d:'M0 0V79M-3 0Q-11 2-7 18T-10 40Q-3 44-7 62T-3 79','stroke-width':1.45});
    for(let r=0;r<2;r++) {
      const row=draw(group,'g',{transform:'translate(0 '+55*r+')'});
      draw(row,'use',{href:'#sc-staff'});
      draw(row,'use',{href:r?'#sc-bass':'#sc-clef',x:6,y:r?1:2});
      if(i===0){
        for(const y of [11,23])draw(row,'text',{x:29,y,fill:'currentColor',stroke:'none','font-family':'Georgia, serif','font-weight':'bold','font-size':14}).textContent='4';
      }
    }
    for(let j=1;j<4;j++) draw(group,'path',{d:'M'+(42+j*69.5)+' 0V79','stroke-width':.95});
    const lower=draw(group,'g',{transform:'translate(0 55)'});
    tune.forEach((n,j)=>note(group,52.2+17.375*j,n,false));
    bass[i].forEach((n,j)=>note(lower,52.2+34.75*j,n,true));
    draw(group,'path',{d:'M43 38q33 5 70 0q-29 8-70 0M187 43l57-3-57-3','stroke-width':.86});
    draw(group,'text',{x:21,y:46,fill:'currentColor',stroke:'none','font-family':'Georgia, serif','font-style':'italic','font-size':'14','font-weight':'bold'}).textContent=['p','mf','pp'][i];
  });
  const toggles=desk.querySelectorAll('.sc-toggle,.sc-turn');
  const captions=desk.querySelectorAll('#sc-caption p');
  const labels=desk.querySelectorAll('#sc-direction span');
  const links=desk.querySelector('.sc-open');
  let reverse=false;
  function turn() {
    reverse=!reverse;
    toggles.forEach(el=>el.setAttribute('aria-pressed',String(reverse)));
    captions.forEach((el,i)=>{el.hidden=i!==Number(reverse)});
    labels.forEach((el,i)=>{el.hidden=i!==Number(reverse)});
    links.hidden=!reverse;
  }
  toggles.forEach(el=>el.addEventListener('click',turn));
  links.addEventListener('click',event=>{
    const button=event.target.closest('[data-exhibit]');
    if(!button)return;
    const stage=document.querySelector('#manor');
    const clue=stage.querySelector('#em-sheet [data-view="'+button.dataset.exhibit+'"]');
    clue.click();
    stage.querySelector('#em-wide').focus({preventScroll:true});
    stage.querySelector('.em-figure').scrollIntoView({block:'center'});
  });
})();
