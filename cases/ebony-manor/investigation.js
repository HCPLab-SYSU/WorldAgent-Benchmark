(() => {
  const reel = [...document.querySelectorAll(".reel-choices button")];
  const scenes = document.querySelectorAll(".stills img");
  const stories = document.querySelectorAll(".prologue > div");
  const routes = [...document.querySelectorAll(".atlas-options button")];
  const captions = document.querySelectorAll(".atlas-plate p");
  const openMap = document.querySelector(".atlas-open");
  const plate = openMap.querySelector("img");
  const reader = document.querySelector(".map-reader");
  const frame = reader.querySelector(".reader-window");
  const full = frame.querySelector("img");
  const scale = reader.querySelector(".reader-scale");
  const reduced = matchMedia("(prefers-reduced-motion: reduce)");
  let route = 0;

  function choices(buttons, change) {
    buttons.forEach((button, index) => {
      button.addEventListener("click", () => {
        buttons.forEach(b => b.setAttribute("aria-pressed", b === button));
        change(index);
      });
      button.addEventListener("keydown", e => {
        if (!["ArrowLeft","ArrowRight","ArrowUp","ArrowDown"].includes(e.key)) return;
        e.preventDefault();
        const step = /Left|Up/.test(e.key) ? -1 : 1;
        const next = buttons[(index + step + buttons.length) % buttons.length];
        next.focus({preventScroll:true});
        next.click();
      });
    });
  }
  choices(reel, index => {
    scenes.forEach((scene, i) => {
      scene.classList.toggle("lit", i === index);
      stories[i].hidden = i !== index;
    });
  });

  const shortcuts = routes.map(button => {
    const control = document.createElement("button");
    control.type = "button";
    control.onclick = () => button.click();
    reader.querySelector(".reader-routes").append(control);
    return control;
  });

  function showMap(index) {
    shortcuts.forEach((control, i) => {
      control.textContent = routes[i].textContent;
      control.setAttribute("aria-pressed", i === index);
    });
    route = index;
    const button = routes[index];
    const lang = document.documentElement.lang.startsWith("zh") ? "zh" : "en";
    const label = document.getElementById("atlas-title").textContent + " · " + button.textContent;
    const file = "atlas-" + button.dataset.plate + "-" + lang + ".webp";
    captions.forEach((caption, i) => caption.hidden = index !== i);
    if (plate.getAttribute("src") !== file) plate.src = file;
    plate.alt = label;
    reader.querySelector("strong").textContent = full.alt = label;
    if (reader.open) {
      full.src = plate.src;
      if (frame.classList.contains("large")) zoom(true, .5, [.5, .28, .71, .5][route]);
    }
  }
  choices(routes, showMap);
  showMap(0);
  new MutationObserver(() => showMap(route)).observe(document.documentElement, {attributes:true, attributeFilter:["lang"]});
  plate.addEventListener("load", () => {
    if (!reduced.matches) plate.animate([{opacity:.65},{opacity:1}],{duration:280});
  });

  function zoom(on, x = .5, y = .5) {
    scale.setAttribute("aria-pressed", on);
    scale.firstElementChild.hidden = on;
    scale.lastElementChild.hidden = !on;
    frame.classList.toggle("large", on);
    frame.scrollLeft = x * full.clientWidth - frame.clientWidth / 2;
    frame.scrollTop = y * full.clientHeight - frame.clientHeight / 2;
  }
  openMap.addEventListener("click", () => {
    full.src = plate.src;
    reader.showModal();
    zoom(frame.clientWidth < 720, .5, [.5, .28, .71, .5][route]);
  });
  reader.querySelector(".reader-close").onclick = () => reader.close();
  scale.onclick = () => zoom(!frame.classList.contains("large"));
  full.addEventListener("click", e => {
    if (!frame.classList.contains("large")) zoom(true,e.offsetX/full.clientWidth,e.offsetY/full.clientHeight);
  });
  // Touch browsers scroll the native overflow area. A mouse can grab the enlarged plate.
  let drag;
  frame.addEventListener("pointerdown", e => {
    if (e.pointerType !== "mouse" || e.button !== 0 || !frame.classList.contains("large") || e.target !== full) return;
    frame.setPointerCapture(e.pointerId);
    frame.classList.add("dragging");
    drag = {left:frame.scrollLeft + e.clientX,top:frame.scrollTop + e.clientY};
  });
  frame.addEventListener("pointermove", e => {
    if (!drag) return;
    frame.scrollLeft = drag.left - e.clientX;
    frame.scrollTop = drag.top - e.clientY;
  });
  frame.addEventListener("lostpointercapture", () => {
    drag = null;
    frame.classList.remove("dragging");
  });
})();
