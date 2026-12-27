(() => {
  const tabs=[...document.querySelectorAll(".leaves button")];
  const prints=[...document.querySelectorAll(".prints img")];
  const captions=document.querySelector("#plate-num");
  const labels=[...document.querySelectorAll(".plate-label span")];
  let current=0;
  function show(n){
    current=n;
    tabs.forEach((tab,i)=>{
      const chosen=n===i;
      tab.setAttribute("aria-expanded",chosen);
      document.getElementById(tab.getAttribute("aria-controls")).hidden=!chosen;
      prints[i].classList.toggle("shown",chosen);
      prints[i].setAttribute("aria-hidden",!chosen);
      labels[i].hidden=!chosen;
    });
    captions.textContent="0"+(n+1)+" / 03";
  }
  document.querySelector(".plate-prev").addEventListener("click",()=>show((current+tabs.length-1)%tabs.length));
  document.querySelector(".plate-next").addEventListener("click",()=>show((current+1)%tabs.length));
  tabs.forEach((tab,i)=>{
    tab.addEventListener("click",()=>show(i));
    tab.addEventListener("keydown",ev=>{
      if(!["ArrowDown","ArrowUp","ArrowLeft","ArrowRight"].includes(ev.key))return;
      ev.preventDefault();
      const n=(i+(/Up|Left/.test(ev.key)?-1:1)+tabs.length)%tabs.length;
      show(n);
      tabs[n].focus({preventScroll:true});
    });
  });
  show(0);
  const links=[...document.querySelectorAll("header nav a")];
  const header=document.querySelector("header");
  function position(){
    const active=links.findLast(a=>document.querySelector(a.hash).getBoundingClientRect().top<innerHeight*.42)||links[0];
    const anchor=innerHeight+scrollY>=document.documentElement.scrollHeight-3?links.at(-1):active;
    links.forEach(a=>a===anchor?a.setAttribute("aria-current","location"):a.removeAttribute("aria-current"));
    header.classList.toggle("fixed",scrollY>15);
  }
  position();
  window.addEventListener("scroll",position,{passive:true});
  window.addEventListener("resize",position);
})();
