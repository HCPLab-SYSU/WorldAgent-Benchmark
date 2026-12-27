// The first deduction in demos/ebony-manor/runtime/manor/novel/ch01.py.
// Only the two events are observed. A lit bulb marks that the signal has
// occurred. The notes do not establish who placed a call or its duration.
(() => {
  const root = document.querySelector("#manor");
  const get = s => root.querySelector(s);
  const many = s => Array.from(root.querySelectorAll(s));
  const tr = (en, cn) => document.documentElement.lang.startsWith("zh") ? cn : en;
  const reduced = matchMedia("(prefers-reduced-motion: reduce)");
  const pad = n => String(n).padStart(2, "0");
  const stamp = n => pad(Math.floor(n/60))+":"+pad(n%60);
  const fast = 7, light = 17*60+2-fast, coat = 17*60+9-fast;
  const sections = ["#em-sheet", "#em-log", "#em-question", "#em-replay"].map(get);
  const canvas = get("#em-canvas"), photo = get(".em-photo"), slider = get("#em-slider");
  const pins = many(".em-pins button");
  const full=root.hasAttribute("data-fullcase");
  const firstScene=full?"hall":"estate";
  const media=new URL("media/",document.currentScript.src);
  let act=0, scene=firstScene, room, loading, stopped=false, error, timer;
  let moment=light, paused=false;
  const dial = get("#em-ticks");
  const numerals = ["XII","I","II","III","IV","V","VI","VII","VIII","IX","X","XI"];
  for (let i=0; i<120; i++) {
    const ns="http://www.w3.org/2000/svg", mark=document.createElementNS(ns,"path");
    mark.setAttribute("d","M0 -282v"+(i%10===0?15:i%2===0?9:4));
    mark.setAttribute("transform","rotate("+i*3+")");
    mark.setAttribute("stroke-width",i%10===0?1.8:1);
    dial.append(mark);
    if (i%10===0) {
      const numeral=document.createElementNS(ns,"text");
      numeral.setAttribute("transform","rotate("+i*3+") translate(0,-249)");
      numeral.textContent=numerals[i/10];
      dial.append(numeral);
    }
  }
  if (!reduced.matches) for (let i=0; i<54; i++){
    const flake = document.createElement("i");
    flake.style.cssText="left:"+(i*37.7%98)+"%;animation-duration:"+(5+i%7)+"s;animation-delay:-"+(i*1.23%11)+"s";
    get(".em-flakes").append(flake);
  }
  function setPins(points) {
    points.forEach(([x,y],i)=>{
      pins[i].style.setProperty("--x",x+"%");
      pins[i].style.setProperty("--y",y+"%");
    });
  }
  function fallback() {
    stopped=true;
    room=null;
    root.classList.remove("em-ready");
    canvas.tabIndex=-1;
    setPins([[40,27],[56.5,45],[79.6,45]]);
    updateView(true);
  }
  function prepare() {
    if (loading || stopped || navigator.connection?.saveData) return;
    loading = import("../assets/manor-view.js?v=clay")
      .then(m=>m.makeRoom(canvas,setPins,fallback))
      .then(model=>{
        if (stopped) return;
        room=model;
        canvas.tabIndex=0;
        root.classList.add("em-ready");
        updateView(true);
      }).catch(fallback);
  }
  // Load the 3D room only when a visitor starts investigating. A render
  // of the same scene supports phones without WebGL or with data saver on.
  function updateView(instant=false) {
    root.dataset.scene=scene;
    const outside=scene==="estate", wide=scene==="hall";
    const showRoom=!outside;
    const names={
      estate:tr("The snowbound estate","雪中的乌木庄园"),
      hall:tr("The entrance hall","一楼大厅"),
      phone:tr("Switchboard","接线台"),
      clock:tr("Hall clock","大厅座钟"),
      coat:tr("Coat stand","衣帽架")
    };
    get(".em-estate").hidden=showRoom;
    get(".em-interior").hidden=outside;
    // A still close-up cannot follow a moving clock. Keep the replay on
    // the correct frame until the live scene is ready.
    get(".em-pins").hidden=!wide || (!room && act===3);
    get("#em-wide").hidden=wide||outside;
    get("#em-plate").textContent="Fig. 0"+(Object.keys(names).indexOf(scene)+1);
    get("#em-location").textContent=names[scene];
    get("#em-toggle").hidden=outside;
    get("#em-toggle").dataset.view="estate";
    get("#em-toggle span").textContent=tr("View estate","庄园外景");
    get("#em-hint").hidden=outside||!room;
    canvas.setAttribute("aria-label",tr("Drag or use arrow keys to turn the hall. Home resets the view.","拖动或用方向键转动大厅，Home 键复位。"));
    photo.alt=names[scene];
    if (outside) return;
    const variant=wide?(moment<light?"dark":moment>=coat?"taken":"hall"):scene;
    if(!room)photo.src=new URL("hall-"+variant+".webp",media).href;
    else {
      room.time(moment+fast,moment>=light,moment>=coat);
      room.inspect(scene,instant);
    }
    prepare();
  }
  function lookAt(name) {
    const from=scene;
    scene=name;
    if (act!==3) moment=light;
    updateView(from==="estate");
    if (act===3) updateTime();
  }
  function updateTime() {
    get("#em-actual").textContent=stamp(moment);
    get("#em-reading").textContent=stamp(moment+fast);
    get("#em-play span").textContent=timer?tr("Pause","暂停"):paused?tr("Resume","继续"):tr("Replay","回放");
    get("#em-play").classList.toggle("em-playing",Boolean(timer));
    const label=moment<light?tr("Neither event yet.","两件事都还没有发生。"):
      moment<coat?tr("The light came on. The coat is still here.","灯已亮过，大衣还在。"):
      tr("The doctor has taken the coat.","医生已经取走大衣。");
    get("#em-event").textContent=label;
    slider.value=moment;
    slider.setAttribute("aria-valuetext",stamp(moment)+" · "+label);
    slider.style.setProperty("--fill",100*(moment-slider.min)/(slider.max-slider.min)+"%");
    if(room)room.time(moment+fast,moment>=light,moment>=coat);
    else if(scene==="hall") updateView();
  }
  function stop() {
    if (timer) paused=moment<+slider.max;
    clearInterval(timer);timer=null;
    if(act===3) updateTime();
  }
  function seek(n) {
    moment=n;
    if (moment>=+slider.max) paused=false;
    if (scene==="estate" || (!room && scene!=="hall")) {scene="hall";updateView();}
    updateTime();
  }
  function translate() {
    const titles=[
      [tr("Did the light come on","五点之前，"),tr("before five?","接线灯亮过吗？")],
      [tr("Can you trust","大厅的钟，"),tr("the hall clock?","走得准吗？")],
      [tr("What happened","回到五点整，"),tr("by five?","你能确定什么？")],
      [tr("Five minutes","灯亮时，"),tr("before five.","离五点还差五分。")]
    ];
    const narrative=[
      tr("The pianist pencilled two times on the back of her score. Both came from the hall clock, which her father forbade anyone to adjust.",
        "钢琴师在乐谱背面记下了两个时刻。两次她看的都是大厅里的钟，父亲从不许人拨动它。"),
      tr("The pianist and the nurse each checked the clock against the radio. The paper seal over the clock door was intact.",
        "电台两次报时，钢琴师和护士各记了一笔。钟门上的封条完好，中间没人动过指针。"),
      tr("The clock runs seven minutes fast. Subtract seven minutes from both times on the score. Be careful crossing the hour.",
        "大厅钟一直快七分钟。把乐谱上的两个时刻都往前推七分钟，再看看哪件事发生在五点以前。"),
      tr("The light came on at 16:55. The doctor took the coat at 17:02. The notes tell us when the light came on, but not who called.",
        "接线灯在 16:55 亮起，医生在 17:02 取走大衣。笔记能证明亮灯的时刻，无法证明电话是谁打的。")
    ];
    many("#manor-title span").forEach((span,i)=>span.textContent=titles[act][i]);
    get("#em-intro").textContent=narrative[act];
    if(full && act===0) get("#em-intro").textContent=tr(
      "The pianist wrote two times on her score. She read both from the hall clock. Inspect the clues and check her timing.",
      "钢琴师在乐谱背面记下两个时刻，看的都是大厅里的钟。查看现场，核对她记下的时间。");
    get("#em-number").textContent=tr(["The score","Clock log","Testimony","Reconstruction"][act],
      ["乐谱背面","校时簿","核对证词","现场回放"][act])+"  "+pad(act+1)+" / 04";
    many("#em-progress i").forEach((el,i)=>el.classList.toggle("em-ink",i<=act));
    get("#em-reset").disabled=act===0 && scene===firstScene;
    if(error) get("#em-feedback").textContent=tr(...error);
    if(act===3) updateTime();
  }
  function change(n) {
    stop();
    paused=false;
    act=n;
    root.dataset.act=n;
    sections.forEach((el,i)=>el.hidden=i!==n);
    error=null;
    get("#em-feedback").hidden=true;
    many(".em-wrong").forEach(el=>el.classList.remove("em-wrong"));
    moment=act===3?1020:light;
    lookAt([firstScene,"hall","clock","hall"][act]);
    translate();
    if (root.matches(":focus-within") || document.activeElement===document.body) {
      const first=sections[act].querySelector("button,input");
      first.focus({preventScroll:true});
    }
  }
  function retry(button) {
    many(".em-wrong").forEach(el=>el.classList.remove("em-wrong"));
    button.classList.add("em-wrong");
    error=act===1 ? [
      "Look at 16:30. The hall already shows 16:37. How far back should the minute hand go?",
      "广播报 16:30，大厅已经是 16:37。要回到电台时间，分针得往回走几格？"
    ] : [
      "Subtract seven minutes from 17:02 and 17:09. Which result falls before 17:00?",
      "从 17:02 和 17:09 分别减去七分钟。哪一笔会落到 17:00 之前？"
    ];
    get("#em-feedback").hidden=false;
    translate();
  }
  root.addEventListener("click",ev=>{
    const btn=ev.target.closest("button");
    if (!btn) return;
    const {view,adjust,guess,at}=btn.dataset;
    if(view) {
      stop();
      lookAt(view);
      get("#em-reset").disabled=act===0 && scene===firstScene;
      if(btn.closest("[hidden]"))(view==="hall"?pins[0]:view==="estate"?get("#em-door"):get("#em-wide")).focus({preventScroll:true});
    } else if(btn.id==="em-reset") change(0);
    else if(btn.id==="em-begin") change(1);
    else if(adjust!=null) +adjust===-fast?change(2):retry(btn);
    else if(guess!=null) +guess===1?change(3):retry(btn);
    else if(at) {stop();seek(+at);}
    else if(btn.id==="em-play"){
      if(timer) {stop();return;}
      const start=paused?moment:+slider.min;
      paused=false;
      timer=setInterval(()=>{
        seek(moment+1);
        if(moment>=+slider.max) stop();
      },650);
      if (scene!=="hall") lookAt("hall");
      seek(start);
    }
  });
  slider.addEventListener("input",()=>{const value=+slider.value;stop();seek(value)});
  document.addEventListener("visibilitychange",()=>{if(document.hidden)stop()});
  new MutationObserver(()=>{translate();updateView(true)}).observe(document.documentElement,{attributes:true,attributeFilter:["lang"]});
  new IntersectionObserver(([entry])=>{
    root.classList.toggle("em-in-view",entry.isIntersecting);
    if(!entry.isIntersecting)stop();
  }).observe(root);
  const transferKey="wa-clock-transfer";
  const jump=get(".em-case-link");
  if (jump) jump.addEventListener("click",()=>{
    try {sessionStorage.setItem(transferKey,JSON.stringify({act,scene,moment,when:Date.now()}))}catch{}
  });
  if (full) {
    try {
      const data=JSON.parse(sessionStorage.getItem(transferKey));
      sessionStorage.removeItem(transferKey);
      if(data && Date.now()-data.when<12000 && [0,1,2,3].includes(data.act)){
        act=data.act;
        root.dataset.act=act;
        sections.forEach((el,i)=>el.hidden=i!==act);
        if (["clock","phone","coat"].includes(data.scene)) scene=data.scene;
        if (Number.isInteger(data.moment) && data.moment>=1013 && data.moment<=1024) moment=data.moment;
      }
    } catch {}
  }
  translate();
  updateView(true);
})();
