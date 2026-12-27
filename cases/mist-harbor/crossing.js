// The chapter cards supply both language variants and each exact replay URL.
(() => {
  const mast = document.querySelector(".mast");
  const strip = mast.querySelector("#crossing");
  // Stop the atmospheric layers while the reader is elsewhere on the page.
  new IntersectionObserver(([entry]) => {
    mast.classList.toggle("away", !entry.isIntersecting);
  }).observe(mast);
  const stops = [...strip.querySelectorAll("button")];
  const chapters = [...document.querySelectorAll("#chapters .chapters a")];
  const intro = mast.querySelector("p[data-zh]");
  const blurb = mast.querySelector("#scene-lead");
  const watch = mast.querySelector(".primary");
  const defaultLabel = watch.querySelector("span");
  const selectedLabel = document.createElement("span");
  const initial = watch.href;
  let current = -1;
  watch.append(selectedLabel);
  const frames = chapters.map(chapter => {
    const img = chapter.querySelector("img").cloneNode();
    mast.querySelector(".frames").append(img);
    return img;
  });
  function display() {
    const zh = document.documentElement.lang.startsWith("zh");
    const card = chapters[current];
    const url = new URL(card ? card.href : initial);
    url.searchParams.set("lang", zh ? "zh" : "en");
    watch.href = url.href;
    intro.hidden = defaultLabel.hidden = !!card;
    selectedLabel.hidden = blurb.hidden = !card;
    if (card) {
      blurb.textContent = card.querySelector("p").textContent;
      selectedLabel.textContent = zh ? "从第 " + (current+1) + " 章放映" : "Play chapter " + (current+1);
    }
    const index = Math.max(0, current);
    strip.style.setProperty("--port", index);
    strip.querySelector("#scene-name").textContent = chapters[index].querySelector("h3").textContent;
    stops.forEach((stop, i) => {
      stop.setAttribute("aria-pressed", String(i===index));
      const label = chapters[i].querySelector("h3").textContent;
      stop.setAttribute("aria-label", stop.textContent+" · "+label);
      stop.title = label;
      frames[i].classList.toggle("selected", current===i);
    });
  }
  stops.forEach((stop, i) => {
    stop.addEventListener("click", () => {
      current = i;
      display();
    });
    stop.addEventListener("keydown", ev => {
      const n = stops.length;
      const next = {ArrowLeft:(i+n-1)%n, ArrowRight:(i+1)%n, Home:0, End:n-1, Escape:-1}[ev.key];
      if (next===undefined) return;
      ev.preventDefault();
      current = next;
      display();
      stops[Math.max(0,next)].focus({preventScroll:true});
    });
  });
  new MutationObserver(display).observe(document.documentElement,{attributes:true,attributeFilter:["lang"]});
  display();
  strip.hidden = false;
})();
