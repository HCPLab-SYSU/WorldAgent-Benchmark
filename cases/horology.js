/* Decorative dial. The case owns all times, including the two stops on the score. */
(() => {
  const root = document.getElementById("manor");
  const dial = root?.querySelector(".em-dial");
  if (!dial || dial.classList.contains("em-watch")) return;

  const svg = document.createElementNS("http://www.w3.org/2000/svg", "g");
  svg.setAttribute("class","em-works");
  const marks = Array.from({length:12}, (_,i) =>
    '<path transform="rotate('+i*30+')" d="M0 -'+(i%3 ? 295 : 300)+' L'+(i%3 ? 2.4 : 4.5)+' -289 0 -283 -'+(i%3 ? 2.4 : 4.5)+' -289Z"/>'
  ).join("");
  svg.innerHTML = `
    <defs>
      <linearGradient id="em-steel" x1="0" x2="1" y1="0" y2="0">
        <stop stop-color="var(--em-bronze)" />
        <stop offset=".48" stop-color="var(--em-bronze)" />
        <stop offset=".5" stop-color="var(--em-champagne)" />
        <stop offset="1" stop-color="var(--em-bronze)" />
      </linearGradient>
      <linearGradient id="em-flight">
        <stop stop-color="var(--em-garnet)" stop-opacity="0"/>
        <stop offset="1" stop-color="var(--em-garnet)"/>
      </linearGradient>
      <radialGradient id="em-gleam">
        <stop stop-color="#fffde9"/>
        <stop offset=".25" stop-color="#ffd482" stop-opacity=".85"/>
        <stop offset="1" stop-color="#f2ad51" stop-opacity="0"/>
      </radialGradient>
    </defs>
    <g class="em-facets" fill="url(#em-steel)" stroke="var(--em-bronze)" stroke-width=".6">${marks}</g>
    <g class="em-train">
      <circle r="237" fill="none" stroke="var(--em-bronze)" pathLength="720" stroke-dasharray="15 3 2 3 2 3 2 3 24 3"/>
      <path fill="var(--em-bronze)" stroke="none" d="M0 -243l4 6-4 6-4-6z M0 243l4-6-4-6-4 6z"/>
    </g>
    <g class="em-hh" fill="url(#em-steel)" stroke="var(--em-bronze)" stroke-width=".85">
      <path d="M-1.4 -28L-1.4 -196 -6 -212 0 -240 6 -212 1.4 -196 1.4 -28Z"/>
      <path d="M0 -222l2.5 10-2.5 7-2.5-7Z" stroke="none" fill="var(--em-paper)"/>
    </g>
    <g class="em-mm">
      <path d="M-1 -35L-1 -215 -4 -226 0 -279 4 -226 1 -215 1 -35Z" fill="url(#em-steel)" stroke="var(--em-bronze)" stroke-width=".9"/>
      <path d="M0 -288l5 -8-5 -11-5 11Z" stroke="var(--em-bronze)" stroke-width="1" fill="url(#em-steel)"/>
      <path d="M0 -292l2 -4-2 -5-2 5Z" fill="var(--em-paper)" stroke="none"/>
    </g>
    <g class="em-shift" fill="none" stroke="var(--em-garnet)">
      <path d="M0 -296A296 296 0 0 1 198.06 -219.97" stroke-width="1.5"/>
      <path d="M0 -290l-4 -7 4 -7 4 7Z" fill="var(--em-garnet)"/>
      <path d="M0 -291V-266" stroke-width="1.7"/>
    </g>
    <g class="em-escapement">
      <path d="M-186.28 -230.04A296 296 0 0 1 0 -296" stroke="url(#em-flight)" stroke-width="1.65" fill="none"/>
      <path d="M0 -301V-28" stroke="var(--em-garnet)" stroke-width="1.2"/>
      <path d="M0 -236l-2.8 8 2.8 12 2.8 -12Z" fill="var(--em-garnet)" stroke="none"/>
      <g transform="translate(0 -296)">
        <circle r="15" fill="url(#em-gleam)" stroke="none"/>
        <circle r="4.6" fill="var(--em-paper)" stroke="var(--em-garnet)" stroke-width="1.2"/>
        <circle r="2.7" fill="var(--em-garnet)" stroke="none"/>
      </g>
    </g>`;
  dial.append(svg);
  dial.classList.add("em-watch");

  const slider = root.querySelector("#em-slider");
  const reading = root.querySelector("#em-reading");
  const notes = [...root.querySelectorAll(".em-entry time")];
  const minutes = node => {
    const [h,m] = node.textContent.split(":").map(Number);
    return h*60 + m;
  };
  let preview = null, passageMinutes = 0;
  root.addEventListener("em-scrub",e=>{
    const p=Math.max(0,Math.min(1,(e.detail.progress-.15)/.75));
    passageMinutes=p*p*(3-2*p)*7;
    setTime();
  });
  function setTime() {
    const solved = root.dataset.act === "3";
    const event = preview || root.dataset.scene;
    const displayed = solved ? minutes(reading) : minutes(notes[Number(event==="coat")]) + (event==="estate" ? passageMinutes : 0);
    if (!Number.isFinite(displayed)) return;
    // Use one angular origin on either side of 17:00 so scrubbing won't spin a full turn.
    const origin = 17*60;
    dial.style.setProperty("--em-minute", (displayed-origin)*6+"deg");
    dial.style.setProperty("--em-hour", (displayed-12*60)*.5+"deg");
    if (solved) dial.style.setProperty("--em-true", (Number(slider.value)-origin)*6+"deg");
  }
  for (const pin of root.querySelectorAll(".em-entry, .em-pins button")) {
    const enter = () => {preview = pin.dataset.view; setTime()};
    const leave = () => {preview = null; setTime()};
    pin.addEventListener("pointerenter", enter);
    pin.addEventListener("pointerleave", leave);
    pin.addEventListener("focus", enter);
    pin.addEventListener("blur", leave);
  }
  new MutationObserver(() => {preview = null; setTime()}).observe(root,
    {attributes:true, attributeFilter:["data-act","data-scene"]});
  new MutationObserver(setTime).observe(slider,{attributes:true,attributeFilter:["aria-valuetext"]});
  setTime();

  // CSS runs the movement only while the dial can be seen.
  let intersecting = false;
  function wind() {
    const running = intersecting && !document.hidden;
    dial.classList.toggle("em-running",running);
    if (running) dial.classList.add("em-wound");
  }
  new IntersectionObserver(([entry])=>{
    intersecting = entry.isIntersecting;
    wind();
  },{threshold:0}).observe(dial);
  document.addEventListener("visibilitychange",wind);
})();
