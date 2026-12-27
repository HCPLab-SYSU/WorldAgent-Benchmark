(() => {
  const authors = document.querySelector("#authors");
  const paper = authors.querySelector(".preprint");
  // An engraving of the beacon on the cover. The decorative SVG has no
  // interactive regions and never overlays the author/affiliation buttons.
  authors.querySelector(".wrap").insertAdjacentHTML("afterbegin", `
    <svg class="beacon-plate" aria-hidden="true" viewBox="0 0 400 300">
      <defs>
        <radialGradient id="publication-light">
          <stop stop-color="#fffce3" stop-opacity=".88"/>
          <stop offset=".3" stop-color="#fdd383" stop-opacity=".35"/>
          <stop offset="1" stop-color="#fdd383" stop-opacity="0"/>
        </radialGradient>
        <linearGradient id="publication-beam">
          <stop stop-color="#fff3c8" stop-opacity="0"/>
          <stop offset="1" stop-color="#fff0c5" stop-opacity=".7"/>
        </linearGradient>
        <pattern id="publication-hatch" width="4" height="4" patternUnits="userSpaceOnUse">
          <path d="M-1 1L1 -1M0 4L4 0M3 5L5 3" stroke="currentColor" opacity=".62"/>
        </pattern>
      </defs>
      <g opacity=".42" stroke-width=".8">
        <circle cx="239" cy="122" r="103"/><circle cx="239" cy="122" r="99" stroke-width="4" stroke-dasharray=".7 5.52"/>
        <circle cx="239" cy="122" r="79" stroke-dasharray="2 5"/>
        <path d="M239 3V237M118 122H365M156 39 322 205M157 204 323 38" stroke-dasharray="1 5"/>
      </g>
      <path fill="url(#publication-beam)" stroke="none" d="M239 86 4 31V97Z"/>
      <circle class="beacon-glow" cx="239" cy="86" r="55" fill="url(#publication-light)" stroke="none"/>
      <g stroke-width="1.45" fill="#102942">
        <path d="M210 218 225 105H253L268 218Z"/>
        <path d="M230 217 235 106H252L267 217Z" fill="url(#publication-hatch)" stroke="none"/>
        <path d="M219 144 256 117 259 140 216 170Z" fill="currentColor" stroke="none"/>
        <path d="M225 106 219 99H259L253 106ZM216 98H262V94H216Z"/>
        <path d="M218 94V87H224M260 94V87H254M226 94V78H252V94"/>
        <path d="M219 77 239 62 259 77ZM239 62V51" fill="url(#publication-hatch)"/>
        <circle cx="239" cy="51" r="2" fill="currentColor"/>
        <path d="M232 78V94M246 78V94M235 176V164Q239 157 243 164V176Z"/>
        <circle cx="239" cy="86" r="5" fill="#fff8d9" stroke="none"/>
        <path d="M122 231 153 224 176 207 193 209 207 196 226 202 245 194 273 209 289 207 316 222 363 231Z"/>
        <path d="M155 224 176 207 193 209 169 224ZM191 224 207 196 226 202 216 220ZM245 194 273 209 289 207 316 222 261 222Z" fill="url(#publication-hatch)" stroke="none"/>
      </g>
      <g stroke-width="1.2">
        <path d="M120 89q8 -2 13 3 4 -8 15 -9M88 108q5 -1 10 3 4 -6 9 -6M292 107q6 -5 11 -3 2 -7 10 -11"/>
        <path d="M47 231H385M96 237H210M218 237H255M271 237H348M173 244H233M249 244H298M200 251H279M225 258H262M217 266H240M244 266H255M231 274H249M235 282H240"/>
        <path opacity=".6" d="M111 248H149M318 245H342M76 255H96M282 258H306M164 263H212M137 269H157M270 275H291"/>
      </g>
    </svg>`);

  const citation = document.createElement("div");
  citation.className = "paper-tools";
  citation.innerHTML = `
    <button type="button" aria-expanded="false" aria-controls="publication-bibtex">
      <svg aria-hidden="true"><use href="#doc"/></svg><span lang="en">Cite this paper</span><span lang="zh-CN">引用论文</span>
    </button>
    <a href="https://github.com/HCPLab-SYSU/WorldAgent-Benchmark">
      <svg aria-hidden="true"><use href="#github"/></svg><span lang="en">Public code</span><span lang="zh-CN">公开代码</span>
    </a>
    <div id="publication-bibtex" hidden>
      <button type="button" aria-live="polite"></button>
      <pre tabindex="0" aria-label="BibTeX"></pre>
    </div>`;
  paper.after(citation);
  const toggle = citation.querySelector("button");
  const panel = citation.querySelector("#publication-bibtex");
  const code = panel.querySelector("pre");
  const copy = panel.querySelector("button");
  const authorsList = [...authors.querySelectorAll(".people button")].map(button => button.firstChild.textContent.trim());
  code.textContent = `@misc{chen2026worldagent,
  title         = {WorldAgent: Toward Executable and Event-Driven Interactive Worlds},
  author        = {${authorsList.join(" and ")}},
  year          = {2026},
  eprint        = {2609.32692},
  archivePrefix = {arXiv},
  primaryClass  = {cs.AI},
  url           = {${paper.href}}
}`;
  const labels = (en, zh) => {
    copy.innerHTML = `<span lang="en">${en}</span><span lang="zh-CN">${zh}</span>`;
  };
  const reset = () => labels("Copy BibTeX", "复制 BibTeX");
  reset();
  toggle.onclick = () => {
    panel.hidden = !panel.hidden;
    toggle.setAttribute("aria-expanded", String(!panel.hidden));
    reset();
    if (!panel.hidden) panel.scrollIntoView({block:"nearest"});
  };
  citation.addEventListener("keydown", event => {
    if (event.key === "Escape" && !panel.hidden) {
      toggle.click();
      toggle.focus();
    }
  });
  copy.onclick = async () => {
    try {
      await navigator.clipboard.writeText(code.textContent);
      labels("Copied", "已复制");
    } catch {
      const range = document.createRange();
      range.selectNodeContents(code);
      const selection = window.getSelection();
      selection.removeAllRanges();
      selection.addRange(range);
      labels("Selected · copy manually", "已选中，请手动复制");
    }
  };
})();
