(() => {
  const plate = document.getElementById("chart");
  if (!plate) return;
  const find = selector => plate.querySelector(selector);
  const ns = "http://www.w3.org/2000/svg";
  // Seeded engraving details keep the same plate at every zoom and in both languages.
  let seed = 709;
  const random = () => (seed = seed*16807%2147483647)/2147483647;
  const town=find("#ac-town"), contours=find("#ac-contours");
  const stamp=(shape,x,y,size,angle=0)=>{
    const icon=document.createElementNS(ns,"use");
    icon.setAttribute("href","#ac-"+shape);
    icon.setAttribute("transform","translate("+x+" "+y+") rotate("+angle+") scale("+size+")");
    town.append(icon);
  };
  for (const [x,y,w,h] of [[64,37,153,63],[431,20,167,90],[580,96,108,72],[390,627,194,80],[89,658,133,83]]) {
    for (let level=1;level<=12;level++) {
      const ring=document.createElementNS(ns,"path");
      let d="";
      for(let j=0;j<80;j++){
        const a=Math.PI*j/40;
        const r=(level/12)*(1+.081*Math.cos(a*7)+.115*Math.sin(a*4)+random()*.045);
        d+=(j?"L":"M")+(x+w*r*Math.cos(a)).toFixed(1)+" "+(y+h*r*Math.sin(a)).toFixed(1);
      }
      ring.setAttribute("d",d+"Z");
      ring.setAttribute("opacity",level%4?".38":".68");
      contours.append(ring);
    }
  }
  const trees=[];
  for(const [x,y,w,h,count] of [[39,50,260,62,120],[425,53,151,69,62],[605,125,62,62,65],
    [371,598,159,53,112],[55,615,140,49,66],[571,465,39,44,19],[77,421,30,49,17],[326,196,52,31,25]]) {
    for(let i=0;i<count;i++){
      const theta=random()*2*Math.PI, r=Math.sqrt(random());
      trees.push([x+Math.sin(theta)*r*w,y+Math.cos(theta)*r*h,.45+random()*.68]);
    }
  }
  trees.sort((a,b)=>a[1]-b[1]).forEach(([x,y,s])=>stamp("fir",x,y,s));
  for(const [x,y,num,dx,dy,s] of [[23,139,5,32,1,.67],[110,168,5,36,4,.69],[240,151,5,31,1,.55],
    [35,458,2,34,14,.62],[26,549,3,27,-4,.5],[124,557,4,32,-5,.58],[197,491,4,31,-11,.5],
    [203,584,4,31,3,.54],[241,436,3,30,-12,.59],[255,556,3,32,3,.57],[370,567,4,27,-7,.53],
    [504,441,3,27,5,.47],[501,489,3,31,-6,.5]]) {
    for(let i=0;i<num;i++)stamp("house",x+i*dx,y+i*dy,s+random()*.11,random()*9-4.5);
  }
  const path=find("#ac-route");
  const vessel=find("#ac-vessel");
  const wake=find("#ac-sailed");
  const length=path.getTotalLength();
  const buttons=[...plate.querySelectorAll(".chart-stops button")];
  const pages=buttons.map(el=>find("#"+el.getAttribute("aria-controls")));
  const stopPoints=[160,475,696,788].map((x,i)=>{
    let lo=0, hi=length;
    if(i===0)return lo;
    if(i===3)return hi;
    for(let j=0;j<14;j++){
      const middle=(lo+hi)/2;
      if(path.getPointAtLength(middle).x<x)lo=middle;
      else hi=middle;
    }
    return (lo+hi)/2;
  });
  let selected=0,position=0,frame;
  const reduced=matchMedia("(prefers-reduced-motion: reduce)");
  function sail(distance){
    cancelAnimationFrame(frame);
    const from=position, start=performance.now();
    const duration=reduced.matches||from===distance ? 0 : 350+Math.abs(distance-from)*.85;
    const move=now=>{
      const t=duration?Math.min(1,(now-start)/duration):1;
      position=from+(distance-from)*t*t*(3-2*t);
      const point=path.getPointAtLength(position);
      vessel.setAttribute("transform","translate("+point.x+" "+point.y+")");
      wake.setAttribute("stroke-dasharray",position+" "+length);
      if(t<1)frame=requestAnimationFrame(move);
    };
    move(start);
  }
  function select(index){
    selected=(index+buttons.length)%buttons.length;
    plate.dataset.stop=selected+1;
    buttons.forEach((el,i)=>{
      el.setAttribute("aria-pressed",String(i===selected));
      pages[i].hidden=i!==selected;
    });
    find(".chart-count b").textContent=buttons[selected].textContent+" / 04";
    sail(stopPoints[selected]);
  }
  function labels(){
    const zh=document.documentElement.lang.startsWith("zh");
    buttons.forEach((el,i)=>{
      el.setAttribute("aria-label",el.textContent+" · "+pages[i].querySelector("h3").textContent);
      el.title=pages[i].querySelector("h3").textContent;
    });
    find(".ac-prev").setAttribute("aria-label",zh?"上一站":"Previous stop");
    find(".ac-next").setAttribute("aria-label",zh?"下一站":"Next stop");
  }
  buttons.forEach((button,i)=>{
    button.addEventListener("click",()=>select(i));
    button.addEventListener("keydown",e=>{
      const next={ArrowLeft:i-1,ArrowRight:i+1,Home:0,End:buttons.length-1}[e.key];
      if(next===undefined)return;
      e.preventDefault();
      select(next);
      buttons[selected].focus({preventScroll:true});
    });
  });
  find(".ac-prev").addEventListener("click",()=>select(selected-1));
  find(".ac-next").addEventListener("click",()=>select(selected+1));
  new MutationObserver(labels).observe(document.documentElement,{attributes:true,attributeFilter:["lang"]});
  labels();select(0);
})();
