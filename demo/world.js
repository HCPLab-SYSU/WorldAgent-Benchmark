const $ = (selector) => document.querySelector(selector);
const all = (selector) => [...document.querySelectorAll(selector)];
const header = $("header");
const hero = $(".hero");
const nav = all("nav a");
const motion = matchMedia("(prefers-reduced-motion: no-preference)");
const summary = $("#abstract");
const harbor = $("#harbor");
const viewer = document.createElement("dialog");
viewer.className = "lightbox";
document.body.append(viewer);
const parameters = new URLSearchParams(location.search);
let zh = parameters.get("lang") === "zh";
let scene = 0,
  step = 0,
  track = 1;
const local = (en, cn) => (zh ? cn : en);
const texts = all("[data-zh]").map((node) => [node, node.textContent]);
const title = document.title;

function menu(open) {
  header.classList.toggle("open", open);
  $("#toggle").setAttribute("aria-expanded", open);
}
$("#toggle").onclick = () => menu(!header.classList.contains("open"));
document.addEventListener("click", (event) => {
  if (!event.target.closest("#toggle")) menu(false);
});
document.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && header.classList.contains("open")) {
    menu(false);
    $("#toggle").focus();
  }
});
header.addEventListener("focusout", (e) => {
  if (!header.contains(e.relatedTarget)) menu(false);
});
function scrollUpdate() {
  header.classList.toggle("scrolled", scrollY > 30);
  header.style.setProperty("--progress", scrollY / Math.max(1, document.documentElement.scrollHeight - innerHeight));
  const atEnd = scrollY + innerHeight >= document.documentElement.scrollHeight - 3;
  const active = atEnd
    ? nav.at(-1)
    : nav.findLast((link) => {
        const start = link.hash === "#abstract" || link.hash === "#harbor";
        const threshold = start && innerWidth <= 850 ? stageThreshold() : innerHeight * .35;
        return $(link.hash).getBoundingClientRect().top < threshold;
      });
  nav.forEach((link) => {
    if (link === active) link.setAttribute("aria-current", "location");
    else link.removeAttribute("aria-current");
  });
}
function stageThreshold() {
  return innerWidth <= 850 ? Math.min(innerHeight * .78, 105 + $(".stage").offsetHeight) : innerHeight * .53;
}
addEventListener("scroll", scrollUpdate, { passive: true });
addEventListener("resize", scrollUpdate);
scrollUpdate();

// Mist Harbor is a Reconstruction case. The diagram is a guided illustration of Fig. 1 and S2.
const events = [
  [
    "Both gates are closed",
    "The operator is aboard, but the lock water is still too high. Start the east and west pumps together to equalize the water level.",
    "Start both pumps",
    "两闸关闭",
    "操作员已经登船，闸室水位仍然偏高。东西两台水泵必须同时启动，让闸室与外湾水位齐平。",
    "同时启动水泵",
  ],
  [
    "The water is level",
    "The west gate is closed, the operator is aboard and the water levels match. The east gate can now open.",
    "Open east gate",
    "水位齐平",
    "西闸保持关闭，操作员在船上，水位已经齐平。现在可以打开东闸。",
    "开启东闸",
  ],
  [
    "The east gate opens",
    "Keep the west gate closed. The crew must cast off and start navigating the lock at the same time.",
    "Cast off & navigate",
    "东闸开启",
    "西闸必须保持关闭。船员需要同时解缆并开始驶过船闸。",
    "解缆并通航",
  ],
  [
    "The boat clears the lock",
    "The east gate closes as the medic heads along the shore. At the same time, the radio station must log the arrival so the hospital can prepare.",
    "Log arrival",
    "船已出闸",
    "东闸关闭，医护人员沿岸前行。与此同时，电台必须记录到港消息，医院才能做好接收准备。",
    "记录到港消息",
  ],
  [
    "The hospital is ready",
    "The radio log reaches the hospital. The team can now prepare to receive the medical kit on board.",
    "Play again",
    "医院已做好准备",
    "电台将到港消息传到医院，医护团队可以准备接收船上的药箱。",
    "重新体验",
  ],
  [
    "The basin floods",
    "Opening the west gate during passage floods the basin and blocks the route. The boat can no longer complete the crossing.",
    "Try again",
    "水漫港池",
    "通航期间提前打开西闸，导致港池被淹，航道受阻。船无法完成这次通行。",
    "再试一次",
  ],
  [
    "The hospital is unprepared",
    "The boat made it through, but the radio station missed the arrival. Without that signal the hospital never prepares for the delivery.",
    "Try again",
    "医院未能做好准备",
    "船已顺利过闸，但电台漏记了到港消息。医院没有收到信号，也就没有做好接收准备。",
    "再试一次",
  ],
];
// Quiet surf with a slow swell, synthesized on the device after opt-in.
let sound;
function harborSound() {
  const ac = new AudioContext();
  const buffer = ac.createBuffer(1, ac.sampleRate * 6, ac.sampleRate);
  const data = buffer.getChannelData(0);
  for (let i = 0; i < data.length; i++) data[i] = Math.random() * 2 - 1;
  const master = ac.createGain();
  master.gain.setValueAtTime(0, ac.currentTime);
  master.gain.linearRampToValueAtTime(0.28, ac.currentTime + 1.6);
  master.connect(ac.destination);
  for (const [hz, rate, level] of [
    [360, 0.13, 0.6],
    [1150, 0.182, 0.18],
    [2200, 0.092, 0.06],
  ]) {
    const source = ac.createBufferSource(),
      filter = ac.createBiquadFilter(),
      volume = ac.createGain();
    source.loop = true;
    source.buffer = buffer;
    filter.type = "lowpass";
    filter.frequency.value = hz;
    volume.gain.value = level;
    const swell = ac.createOscillator(),
      depth = ac.createGain();
    swell.frequency.value = rate;
    depth.gain.value = level * 0.8;
    swell.connect(depth).connect(volume.gain);
    swell.start();
    source.connect(filter).connect(volume).connect(master);
    source.start(0, Math.random() * 5);
  }
  return ac;
}
const audio = $("#audio");
function soundLabel() {
  audio.title =
    audio.getAttribute("aria-pressed") === "true"
      ? local("Mute harbor", "关闭环境音")
      : local("Listen to the harbor", "开启环境音");
}
audio.onmouseenter = soundLabel;
audio.onfocus = soundLabel;
audio.onclick = async () => {
  sound ??= harborSound();
  const on = audio.getAttribute("aria-pressed") !== "true";
  if (on) await sound.resume();
  else await sound.suspend();
  audio.setAttribute("aria-pressed", on);
  soundLabel();
};

const stage = $(".stage");
const angles = [
  ["Mist Harbor", "雾港全景"],
  ["The two gates", "双闸航道"],
  ["Headland hospital", "岬角医院"],
  ["Harbor radio", "港务电台"],
];
const observations = [
  [
    "Harbor radio",
    "The boat can clear the lock without the radio logging its arrival. In that branch, the hospital never prepares.",
    "港务电台",
    "船可以顺利过闸，但如果电台漏记到港消息，医院就不会做好准备。",
  ],
  [
    "Lock chamber",
    "The pumps start together. Once the water levels match, the east gate can open while the west gate stays shut.",
    "闸室",
    "两台水泵同时启动。水位齐平后，西闸保持关闭，东闸才能打开。",
  ],
  [
    "Headland hospital",
    "The hospital needs the arrival log to prepare for the medical kit. The state of a building outside the frame decides whether the handoff can happen.",
    "岬角医院",
    "医院需要到港记录才能准备接收药箱。交接能否完成，取决于镜头外一栋建筑的状态。",
  ],
];
let comparing = false, touring = false, comparisonView = 2,
  opened = -1,
  method = 0;
const callout = $(".annotation");
const viewBox = $(".viewport");
const pins = all(".spot");
function placeNote() {
  if (opened < 0 || !callout.offsetWidth) return;
  const box = viewBox.getBoundingClientRect();
  const scale = box.width / viewBox.offsetWidth;
  const w = callout.offsetWidth, h = callout.offsetHeight;
  const bounds = pins.map(pin => pin.getBoundingClientRect());
  const selected = bounds[opened];
  const x = (selected.left + selected.width/2 - box.left)/scale;
  const y = (selected.top + selected.height/2 - box.top)/scale;
  const gap = selected.width/scale/2 + 14;
  const clamp = (n,a,b) => Math.max(a,Math.min(b,n));
  const minY = Math.max(4, ((viewer.open ? 4 : header.getBoundingClientRect().bottom+6) - box.top)/scale);
  const maxY = Math.min(viewBox.offsetHeight-4,(innerHeight-box.top-6)/scale)-h;
  const choices = [[x-gap-w,y-h/2],[x+gap,y-h/2],[x-w/2,y-gap-h],[x-w/2,y+gap]];
  let best = Infinity;
  choices.forEach(([a,b],i) => {
    const left = clamp(a,4,viewBox.offsetWidth-w-4);
    const top = clamp(b,Math.min(minY,maxY),Math.max(4,maxY));
    let penalty = Math.abs(left-a)+Math.abs(top-b)+i*3;
    bounds.forEach((r,j) => {
      if (r.right > box.left+(left-6)*scale && r.left < box.left+(left+w+6)*scale &&
          r.bottom > box.top+(top-6)*scale && r.top < box.top+(top+h+6)*scale)
        penalty += j === opened ? 5000 : 1000;
    });
    if (penalty >= best) return;
    best = penalty;
    callout.style.left = left+"px";
    callout.style.top = top+"px";
  });
}
new ResizeObserver(placeNote).observe(viewBox);
new ResizeObserver(placeNote).observe(callout);
const pinObserver = new MutationObserver(placeNote);
pins.forEach(pin=>pinObserver.observe(pin,{attributes:true,attributeFilter:["style"]}));
addEventListener("scroll",placeNote,{passive:true});
document.addEventListener("pointerdown",e=>{
  if (opened >= 0 && !e.target.closest(".spot,.annotation,.lang")) note(-1);
});
function note(n) {
  opened = n;
  const panel = $(".annotation");
  panel.hidden = n === -1;
  all(".spot").forEach((el, i) => {
    el.setAttribute("aria-label", observations[i][zh ? 2 : 0]);
    el.setAttribute("aria-expanded", i === n);
  });
  if (n < 0) return;

  panel.querySelector("strong").textContent = observations[n][zh ? 2 : 0];
  panel.querySelector("p").textContent = observations[n][zh ? 3 : 1];
  placeNote();
}
all(".spot").forEach((node, i) => (node.onclick = () => note(opened === i ? -1 : i)));
$("#dismiss").onclick = () => note(-1);
stage.querySelector("canvas").addEventListener("pointerdown", () => note(-1));
document.addEventListener("keydown", (ev) => {
  if (ev.key === "Escape") note(-1);
});
function shot() {
  const id = touring ? (step === 4 || step === 6 ? 2 : 1) : comparing ? comparisonView : scene;
  const outcome = touring && [4, 6].includes(step);
  stage.classList.toggle("missed", step === 6);
  $(".relay-label").textContent =
    step === 6 ? local("Arrival not logged", "到港消息漏记") : local("Hospital notified", "医院已收到消息");
  $(".relay-label").hidden = !outcome;
  $(".relay").toggleAttribute("hidden", !outcome);
  if (outcome && !stage.classList.contains("live")) $(".relay").toggleAttribute("hidden", true);

  $("#figure").textContent = touring ? local("Case", "案例") + " 003" : local("Fig.", "图") + " 0" + (id + 1);
  $("#viewName").textContent = angles[stage.classList.contains("still") ? 0 : id][zh ? 1 : 0];
  if (!touring && stage.classList.contains("still")) $("#figure").textContent = local("Fig. 01", "图 01");
  stage.classList.toggle("case-mode", touring);
  window.dispatchEvent(new CustomEvent("harbor-view", { detail: { view: id, step: touring ? step : -1 } }));
}
window.addEventListener("harbor-poster", shot);
function switchShot(delta) {
  if (comparing) comparisonView = (comparisonView + delta + angles.length) % angles.length;
  else scene = (scene + delta + angles.length) % angles.length;
  note(-1);
  shot();
}
$(".next").onclick = () => switchShot(1);
$(".prev").onclick = () => switchShot(-1);
const slice = $("#slice");
const divider = $(".divider");
let splitProgress = 0, splitFrame;
function paintSplit(progress) {
  splitProgress = progress;
  const percent = 100 - (100 - slice.valueAsNumber) * progress;
  stage.style.setProperty("--slice", percent + "%");
  divider.style.opacity = Math.min(1, progress * 2);
  divider.hidden = progress === 0;
  stage.classList.toggle("show-drawing", progress > 0);
  dispatchEvent(new CustomEvent("harbor-slice", { detail: percent / 100 }));
}
function compare(animate = false) {
  const percent = slice.valueAsNumber;
  slice.setAttribute("aria-valuetext", local(`${percent}% model, ${100-percent}% blueprint`, `实体 ${percent}%，蓝图 ${100-percent}%`));
  cancelAnimationFrame(splitFrame);
  const from = splitProgress, to = comparing ? 1 : 0;
  divider.inert = !comparing;
  if (!animate || !motion.matches || from === to) return paintSplit(to);
  const start = performance.now();
  const duration = 980 * Math.sqrt(Math.abs(to - from));
  function sweep(now) {
    const t = Math.max(0, Math.min(1, (now - start) / duration));
    paintSplit(from + (to - from) * t * t * (3 - 2 * t));
    if (t < 1) splitFrame = requestAnimationFrame(sweep);
  }
  splitFrame = requestAnimationFrame(sweep);
}
slice.oninput = () => compare();
const rule = $(".divider i");
function slideToPointer(event) {
  const rect = $(".divider").getBoundingClientRect();
  slice.value = 100 * (event.clientX - rect.left) / rect.width;
  compare();
}
rule.onpointerdown = event => {
  if (event.button !== 0) return;
  rule.setPointerCapture(event.pointerId);
  slideToPointer(event);
};
rule.onpointermove = event => {
  if (rule.hasPointerCapture(event.pointerId)) slideToPointer(event);
};
const expand = $("#expand");
const spacer = document.createElement("div");
const chartKey = $(".chart-key");
let returnFocus;
chartKey.onclick = () => openModel(chartKey);
function sizeLabel() {
  expand.setAttribute("aria-pressed", viewer.open);
  expand.title = viewer.open ? local("Close view", "关闭大图") : local("Enlarge view", "放大查看");
  expand.setAttribute("aria-label", expand.title);
  viewer.setAttribute("aria-label", local("Mist Harbor", "雾港"));
}
expand.onclick = () => viewer.open ? viewer.close() : openModel(expand);
function openModel(origin) {
  returnFocus = origin;
  if (origin === chartKey) {
    comparing = touring = false;
    stage.classList.remove("compare-mode");
    $(".slide-hint").hidden = true;
    note(-1);
    compare();
    shot();
  }
  spacer.style.height = stage.offsetHeight + "px";
  spacer.className = "stage-space";
  stage.before(spacer);
  viewer.append(stage);
  viewer.showModal();
  expand.focus({preventScroll:true});
  sizeLabel();
};
viewer.onclose = () => {
  spacer.replaceWith(stage);
  returnFocus.focus({preventScroll:true});
  sizeLabel();
  trackPosition();
};
function trackPosition() {
  if (viewer.open) return;
  const threshold = stageThreshold();
  const next = harbor.getBoundingClientRect().top < threshold;
  const abstractTop = summary.getBoundingClientRect().top;
  const split = !next && abstractTop < threshold;
  if (next !== touring || comparing !== split) {
    touring = next;
    comparing = split;
    stage.classList.toggle("compare-mode", comparing);
    $(".slide-hint").hidden = !comparing;
    note(-1);
    compare(true);
    shot();
  }
  if (motion.matches && abstractTop > -2 * innerHeight) {
    const progress = Math.min(1, Math.max(0, 1 - abstractTop / innerHeight));
    $(".tides").style.setProperty("--drift", progress);
    hero.style.setProperty("--leave", progress);
  }
}
addEventListener("scroll", trackPosition, { passive: true });
addEventListener("resize", trackPosition);
const waypoints = Array.from({length: 5}, (_, i) => {
  const button = document.createElement("button");
  button.onclick = () => renderStep(i);
  $("#waypoints").append(button);
  return button;
});
function renderStep(next) {
  step = next;
  const [label, info, action] = events[step].slice(zh ? 3 : 0);
  $("#step-title").textContent = label;
  $("#step-info").textContent = info;
  $("#proceed span").textContent = action;
  $("#diverge").hidden = ![2, 3].includes(step);
  $("#diverge").textContent =
    step === 2 ? local("Open west gate early", "提前打开西闸") : local("Skip the radio log", "跳过电台记录");
  $("#steps").textContent =
    step >= 5 ? local("Failure branch", "失败分支") : local("Step", "步骤") + " 0" + (step + 1) + " / 05";
  const position = step === 5 ? 3 : step === 6 ? 4 : step;
  waypoints.forEach((button, i) => {
    button.disabled = i >= position;
    button.title = step >= 5 && i === position ? label : events[i][zh ? 3 : 0];
    button.setAttribute("aria-label", button.title);
    if (i === position) button.setAttribute("aria-current", "step");
    else button.removeAttribute("aria-current");
  });
  $(".case").style.setProperty("--percent", (position+1) * 20 + "%");
  $(".case").classList.toggle("failure", step >= 5);
  if (motion.matches && touring) $(".step").animate(
    [{opacity:.3,transform:"translateY(8px)"},{opacity:1,transform:"none"}],
    {duration:350,easing:"ease-out"}
  );
  shot();
}
$("#proceed").onclick = () => renderStep(step < 4 ? step + 1 : 0);
$("#reset").onclick = () => renderStep(0);
$("#diverge").onclick = () => {
  renderStep(step === 2 ? 5 : 6);
  $("#proceed").focus({ preventScroll: true });
};
// An author selects all their institutions. An institution selects its authors.
let selectedCredit = null;
const affiliations = all(".people li, .schools li").map(item => {
  const button = document.createElement("button");
  const ids = item.querySelector("sup").textContent.split(",");
  const author = item.parentElement.classList.contains("people");
  button.setAttribute("aria-pressed", "false");
  button.append(...item.childNodes);
  item.append(button);
  button.onclick = () => {
    selectedCredit = selectedCredit === button ? null : button;
    for (const entry of affiliations) {
      const related = entry.author !== author && entry.ids.some(id => ids.includes(id));
      entry.button.setAttribute("aria-pressed", !!selectedCredit && (entry.button === button || related));
    }
  };
  return { button, ids, author };
});
function language(chinese) {
  zh = chinese;
  document.documentElement.lang = zh ? "zh-CN" : "en";
  document.title = local(title, "WorldAgent｜迈向可执行的事件驱动型交互世界");
  texts.forEach(([node, en]) => (node.textContent = local(en, node.dataset.zh)));
  affiliations.forEach(({button, ids, author}) => {
    const names = affiliations.filter(a => !a.author && ids.includes(a.ids[0]))
      .map(a => a.button.querySelector("span").textContent);
    button.title = author ? names.join(" · ") : local("Highlight authors at ", "高亮该单位的作者 · ") + names[0];
  });
  all(".lang button").forEach((b) => b.setAttribute("aria-pressed", b.lang === document.documentElement.lang));
  all("[data-demo]").forEach((a) => (a.search = zh ? "?lang=zh" : ""));
  for (const [selector, en, cn] of [
    ["#toggle", "Menu", "菜单"],
    ["#waypoints", "Revisit a step", "回看已完成的步骤"],
    ["#slice", "Compare model and blueprint", "对比实体与蓝图"],
    [".prev", "Previous view", "上个视角"],
    [".next", "Next view", "下个视角"],
    ["#plot", "Results (%)", "实验结果（%）"],
    ["#audio", "Harbor sound", "港湾环境音"],
    ["#dismiss", "Close", "关闭"],
    ["canvas", "Drag or use arrow keys to rotate the harbor", "拖动或用方向键旋转雾港"],
    [".switches", "Research tracks", "评测赛道"],
    [".stage", "Mist Harbor", "雾港"],
  ])
    $(selector).setAttribute("aria-label", local(en, cn));
  protocol(method);
  chart(track);
  renderStep(step);
  note(opened);
  soundLabel();
  sizeLabel();
  compare();
}
all(".lang button").forEach(
  (button, i) =>
    (button.onclick = () => {
      const section =
        touring && $("#harbor").getBoundingClientRect().bottom > innerHeight * 0.25
          ? $(".case")
          : $($("nav [aria-current]")?.hash || "#overview");
      const y = section.getBoundingClientRect().top;
      language(i === 1);
      scrollBy({ top: section.getBoundingClientRect().top - y, behavior: "instant" });
      const url = new URL(location.href);
      if (zh) url.searchParams.set("lang", "zh");
      else url.searchParams.delete("lang");
      if (location.protocol !== "file:") history.replaceState(null, "", url);
    }),
);
language(zh);
trackPosition();
window.addEventListener("load", trackPosition);
if (motion.matches && "IntersectionObserver" in window) {
  const reveal = new IntersectionObserver(entries => {
    for (const {target, isIntersecting} of entries) {
      if (!isIntersecting) continue;
      reveal.unobserve(target);
      target.animate([{opacity:0,translate:"0 26px"},{opacity:1,translate:"0 0"}],
        {duration:710,easing:"cubic-bezier(.16,.78,.24,1)"});
    }
  }, {rootMargin:"0px 0px -6%"});
  all(".summary > *, #harbor > *, #method .lead, .people, .schools").forEach(el => reveal.observe(el));
}

// Pan the distant painting by a few pixels, leaving the text and orbit controls in place.
(() => {
  const sea = hero, painting = $(".panorama");
  const desktop = matchMedia("(hover:hover) and (pointer:fine) and (min-width:851px)");
  function still() {
    painting.style.removeProperty("--pan-x");
    painting.style.removeProperty("--pan-y");
  }
  sea.addEventListener("pointermove", event => {
    if (!desktop.matches || !motion.matches || event.pointerType !== "mouse" || event.buttons) return;
    painting.style.setProperty("--pan-x", (0.5-event.clientX/innerWidth)*18+"px");
    painting.style.setProperty("--pan-y", (0.5-event.clientY/innerHeight)*12+"px");
  }, {passive:true});
  sea.addEventListener("pointerleave", still);
  motion.addEventListener("change", still);
  desktop.addEventListener("change", still);
  window.addEventListener("blur", still);
})();
// Only show a reference line when the pointer is close to a published score.
(() => {
  const plot = $("#plot");
  const guide = document.createElement("div");
  guide.className = "score-guide";
  guide.setAttribute("aria-hidden","true");
  guide.hidden = true;
  plot.append(guide);
  let selected;
  function clear() {
    selected?.classList.remove("measured");
    selected = null;
    guide.hidden = true;
  }
  plot.addEventListener("pointermove", event => {
    if (event.pointerType !== "mouse" || event.buttons || innerWidth < 851) return clear();
    const row = event.target.closest("tbody tr:first-child");
    if (!row) return clear();
    const points = [...row.querySelectorAll(".result-line i")];
    const distance = points.map(point => {
      const r = point.getBoundingClientRect();
      return Math.abs(event.clientX - r.left - r.width/2);
    });
    const i = distance[0] < distance[1] ? 0 : 1;
    const point = points[i];
    if (!point || distance[i] > 14) return clear();
    if (selected === point) return;
    clear();
    selected = point;
    point.classList.add("measured");
    const table = row.closest("table");
    const base = plot.getBoundingClientRect();
    const dot = point.getBoundingClientRect();
    const top = table.tBodies[0].getBoundingClientRect().top;
    guide.style.left = (dot.left + dot.width/2 - base.left) + "px";
    guide.style.top = (top - base.top) + "px";
    guide.style.height = (table.getBoundingClientRect().bottom - top) + "px";
    guide.dataset.percent = row.cells[i+2].textContent;
    guide.hidden = false;
  });
  plot.addEventListener("pointerleave", clear);
  $("#results").addEventListener("click", clear);
  for (const type of ["scroll","resize","blur"]) window.addEventListener(type,clear,{passive:true});
})();