// The two diagrams share a 384 × 288 drawing grid and the same lock, viewed at
// different moments. All geometry stays inline so the page also works offline.
window.protocol = (() => {
  const blue = "#35678d", ink = "#223f59", white = "#fffcf5";
  const pale = "#e1ebef", shade = "#a6bfd3";
  const repeat = (n, draw) => Array.from({ length: n }, (_, i) => draw(i)).join("");
  const path = (d, fill = "none", stroke = ink, width = 1.4) =>
    `<path d="${d}" fill="${fill}" stroke="${stroke}" stroke-width="${width}"/>`;
  const oval = (x, y, rx, ry, fill, stroke = "none", width = 1) =>
    `<ellipse cx="${x}" cy="${y}" rx="${rx}" ry="${ry}" fill="${fill}" stroke="${stroke}" stroke-width="${width}"/>`;
  const move = (x, y, art) => `<g transform="translate(${x} ${y})">${art}</g>`;

  // x,y is the left corner of the top plane. The two horizontal axes
  // project at ±1/2 slope. The side faces meet at the nearest corner.
  const plane = (x, y, a, b) => `M${x} ${y}l${a} ${a/2} ${b} ${-b/2} ${-a} ${-a/2}Z`;
  function block(x, y, a, b, h, top = white, left = pale, right = shade) {
    return path(`M${x} ${y}l${a} ${a/2}v${h}l${-a} ${-a/2}Z`, left)
      + path(`M${x+a} ${y+a/2}l${b} ${-b/2}v${h}l${-b} ${b/2}Z`, right)
      + path(plane(x, y, a, b), top);
  }
  const shadow = (x, y, a, b) => path(plane(x, y, a, b), "url(#method-dots)", "none");

  function atlas() {
    const sheet = (y) => block(49, y, 125, 161, 3, white, pale, shade)
      + path(`M74 ${y+1}l28 14`, "none", blue, 3)
      + repeat(11, i => path(`M${140+3*i} ${y+43+i*1.5}l7 -3.5`, "none", ink, 1.7))
      + repeat(5, i => path(`M${204+i*14} ${y+40-i*7}l4 2`, "none", blue, 1));
    return shadow(47, 204, 127, 164) + sheet(196) + sheet(174) + sheet(152)
      + path(plane(65, 152, 108, 145), white)
      + path("M89 140l44 -22 14 7 -14 7 40 20 41 -20 31 15 -25 13 16 8 -39 20 -37 -19 -13 7Z", pale, ink, 1)
      + path("M157 106l12 6 -9 5 12 6 14 -7 22 11 -9 5 22 11 13 -6 10 5 21 -10 -55 -27 -23 11 -16 -8Z", pale, ink, 1)
      + path("M112 156l12 -6 20 10 -12 6Zm47 28 8 -4 9 4 -8 5Z", shade, ink, 1)
      + repeat(9, i => path(`M${75+i*11} ${157+i*5.5}l145 -72.5`, "none", "#849cab", .55))
      + repeat(14, i => path(`M${75+i*10} ${147-i*5}l108 54`, "none", "#849cab", .55))
      + repeat(4, i => move(i*5, -i*2.5,
          path("M84 150c23 10 15 16 34 22s48 -2 60 4 22 9 42 7M188 91c24 14 39 6 55 13s10 24 36 30", "none", ink, .8)))
      + oval(289, 133, 17, 8, white, ink, 1.4)
      + path("M274 134l27 -7 -13 12 -1 -5Z", blue, "none")
      + path("M154 110l21 11 -14 7 37 19 -8 4 46 22", "none", blue, 1.6)
      + oval(186, 149, 21, 10, "none", blue)
      + oval(186, 149, 9, 4.5, blue)
      + `<g class="method-pin">${path("M186 143C180 131 164 116 164 102a22 22 0 1 1 44 0C208 116 192 131 186 143Z", "#ba543b", ink, 1.8)}
          ${oval(186, 102, 8.5, 8.5, white)}</g>`;
  }

  function kernel() {
    const traces = path("M118 104h9l15 7h14m-17 -33 17 9v9m20 -14V71l10 -5m-39 52 15 -7m-12 -24h-12l-8 4m31 28v7l6 3", "none", blue, 1.6)
      + [[118,104],[139,78],[186,66],[147,118],[130,91],[167,129]].map(([x,y]) => oval(x,y,3.6,1.8,blue)).join("");
    return shadow(55, 205, 137, 137)
      + block(57, 191, 135, 135, 8)
      + repeat(13, i => path(`M${60+i*10} ${200.5+i*5}v-8l20 -10M${324-i*10} ${200.5+i*5}v-8l-20 -10`))
      + block(81, 178, 111, 111, 8)
      + block(97, 112, 95, 95, 66, white, blue, pale)
      + path("M126 147l-15 3 15 19m26 -18 -15 32m25 -18 16 19 -16 3", "none", white, 5)
      + repeat(4, i => path(`M${211+10*i} ${164+i}v${41-6*i}`, "none", i===2 ? ink : blue, 4))
      + repeat(8, i => path(`M253 ${141+7*i}l20 -10`))
      + block(90, 102, 102, 102, 6)
      + traces + `<g transform="rotate(180 192 102)">${traces}</g>`
      + block(148, 96, 44, 44, 8, blue, ink, ink)
      + `<g class="method-cores">${repeat(9, i => {
        const u = i % 3 - 1, v = Math.floor(i/3) - 1;
        return oval(192 + (u+v)*12, 96 + (u-v)*6, 4.3, 2.2, white);
      })}</g>`;
  }

  function harbor(start) {
    const winch = block(0, 0, 12, 21, 29)
      + block(-2, -2, 14, 23, 3, blue, ink, ink);
    const tower = block(248, 127, 25, 20, 40)
      + repeat(3, i => path(`M255 ${142+10*i}l6 3`, "none", ink, 3.5))
      + block(246, 123, 29, 24, 4)
      + block(251, 114, 20, 16, 10, white, blue, ink)
      + repeat(3, i => path(`M${254+6*i} ${116+3*i}v9`, "none", white))
      + block(246, 109, 29, 24, 3)
      + path("M272 107V70m0 2 23 11 -9 1 9 10 -23 -11Z", "#ba543b");
    const launch = path("M139 170l33 -15 53 27 13 18 -36 7 -55 -27Z", "#6385a2", "none")
      + path("M139 170l34 -17 50 25 12 22 -39 4 -51 -22Z", ink)
      + path("M139 170l57 28v6l-51 -22Z", blue, ink, 1)
      + path("M139 170l34 -17 50 25 12 22 -39 -4Z", white)
      + block(160, 160, 29, 18, 13)
      + repeat(3, i => path(`M${164+8*i} ${164+4*i}v6`, "none", ink, 3.7))
      + path("M192 175l12 -6v5l-12 6Z", ink)
      + block(155, 155, 33, 23, 3, blue, ink, ink)
      + path("M175 157v-16M187 162v-8");
    return shadow(45, 204, 163, 131)
      + block(45, 170, 163, 129, 20, shade, pale, pale)
      + path("M45 184l163 81.5 129 -64.5")
      + repeat(8, i => path(`M${52+i*20} ${178+i*10}v9m10 5v6`, "none", ink, .8))
      + repeat(43, i => path(`M${209+i*3} ${264-i*1.5}l5 -10`, "none", ink, .65))
      + path("M79 163l104 52M185 128l91 45M245 208l25 12", "none", white, 1.8)
      + repeat(13, i => path(`M${88+i*12} ${159+i*6}l5 2.5M${143+i*12} ${129+i*6}l5 2.5`, "none", blue, 1))
      + block(146, 108, 163, 28, 12)
      + repeat(7, i => path(`M${159+i*22} ${115+i*11}v11m5 -18 5 2.5`, "none", ink, 1))
      + block(214, 126, 28, 23, 21)
      + path("M217 132l22 11v11l-22 -11Z", ink)
      + block(208, 121, 36, 26, 4, blue, ink, ink)
      + tower
      + move(170, 101, winch)
      + block(103, 151, 6, 77, 20, white, pale, shade)
      + block(103, 151, 6, 77, 4, white, pale, white)
      + repeat(9, i => path(`M${112+i*9} ${154-i*4.5}v19`, "none", ink, .9))
      + move(start ? 0 : 32, start ? -8 : 8,
          `<g class="method-boat">${launch}</g>`)
      + block(45, 158, 163, 28, 12)
      + move(80, 146, winch)
      + repeat(7, i => path(`M${55+i*20} ${163+i*10}v12m2 -19 6 3`, "none", ink, .95))
      + repeat(4, i => move(112+i*30, 172+i*15, block(0, 0, 5, 5, 7, ink, ink, ink)))
      + repeat(5, i => path(`M${157+i*7} ${213+i*3.5}l11 -5.5`, "none", ink, 1))
      + path("M136 200l13 6.5m-9 -9 12 6", "none", blue, 1.5);
  }

  function inference() {
    const layer = block(64, 100, 128, 128, 3, white, pale, shade)
      + repeat(5, i => path(`M${85+i*24} ${105+i*12}l118 -59M${85+i*24} ${95-i*12}l118 59`, "none", shade, .8))
      + path("M179 48l13 -6 13 6m-26 103 13 6 13 -6", "none", blue, 1.6);
    const link = (d, nodes) => path(d, "none", white, 5)
      + `<path class="route-segment" d="${d}" fill="none" stroke="${blue}" stroke-width="2.8" pathLength="1"/>`
      + nodes.map(([x,y]) => oval(x, y, 8, 5.3, blue, white, 1.5) + oval(x,y,2.8,1.6,white)).join("");
    return shadow(63, 195, 129, 129)
      + move(0, 86, layer)
      + path("M196 215l17 9") + oval(214, 224, 5, 2.4, white, ink, 1.4)
      + oval(233, 198, 14, 7, "none", blue)
      + link("M153 193l45 22 35 -17", [[198,215],[233,198]])
      + move(0, 43, layer)
      + path("M127 137l26 13") + oval(126,137,5,2.4,white,ink,1.4)
      + link("M153 193v-43l41 -20 35 18", [[153,193],[153,150],[194,130]])
      + layer
      + path("M198 87l27 -14 17 8") + oval(242,81,5,2.4,white,ink,1.4)
      + oval(125, 86, 14, 7, "none", blue)
      + link("M125 86l37 18 33 -17 34 17v44", [[125,86],[162,104],[195,87],[229,104],[229,148]]);
  }

  function ledger() {
    return shadow(63, 192, 132, 128)
      + block(64, 184, 130, 126, 5)
      + block(64, 170, 130, 126, 10)
      + repeat(12, i => path(`M${71+i*9} ${179+i*4.5}v4`, "none", ink, 1))
      + repeat(3, i => oval(98+i*12, 171+i*6, 3, 1.6, i ? white : blue, ink, 1.2))
      + repeat(5, i => path(`M${159+i*6} ${203+i*3}l18 -9`, "none", ink, 1.15))
      + block(136, 133, 108, 35, 11, shade, blue, pale)
      + path(plane(149, 131, 99, 21), ink)
      + path("M177 35l84 42q17 8 17 24v12l-85 -43Z", shade)
      + `<g class="method-slip">${path("M166 130V46q0 -17 13 -10l84 42q-11 -3 -11 10v85Z", white)}
        ${path("M175 49l67 33", "none", blue, 4)}
        ${repeat(9, i => move(0, i*7.5,
          oval(171, 52, 1.3, 1.3, white, ink, .75) + oval(247, 90, 1.3, 1.3, white, ink, .75)))}
        ${repeat(7, i => move(0, i*11,
          path("M176 61l16 8m7 3.5 28 14", "none", i===3 ? blue : ink, 1.6)
          + path("M232 87l8 4v5l-8 -4Z", i===3 ? blue : white, blue, .7)))}</g>`;
  }

  const tracks = [
    [
      {
        draw: atlas,
        label: ["Story & map", "故事与地图"],
        title: ["Read the world.", "读懂这个世界。"],
        text: [
          "The model receives the story one round at a time, along with a map and public facts. Harder settings supply fewer ready-made rules.",
          "模型逐轮读到故事，同时获得地图和公开事实。难度越高，预置的规则越少。",
        ],
        example: [
          "The west gate stays closed. The boat clears the lock and the radio station logs its arrival.",
          "西闸保持关闭。船驶出船闸，电台记录到港消息。",
        ],
      },
      {
        draw: kernel,
        label: ["Model writes rules", "模型编写规则"],
        title: ["Write the rules.", "把叙事写成规则。"],
        text: [
          "The model defines the world data and writes executable rules. It schedules events and specifies the conditions each one requires.",
          "模型定义世界数据，编写可执行的规则，安排事件的执行时间，并指明每个事件需要满足的前提。",
        ],
        example: [
          "Require the west gate to stay shut. Schedule unmooring and navigation to begin together.",
          "西闸须保持关闭。解缆与通航须同时开始。",
        ],
      },
      {
        draw: () => harbor(false),
        label: ["Kernel executes", "内核执行"],
        title: ["Run the world.", "让世界运行起来。"],
        text: [
          "A fixed kernel checks only the preconditions the model supplies. The audit checks events, modules, timing, concurrency and causal chains across rounds.",
          "固定内核只检查模型写出的前提。审计程序核对事件是否执行、模块是否生效，以及跨轮次的时序、并发和因果链是否成立。",
        ],
        example: [
          "At 8.3 s the crew casts off and navigates. At 12.5 s the east gate closes and the radio logs the arrival.",
          "8.3 秒，船员解缆并通航。12.5 秒，东闸关闭，电台同时记录到港消息。",
        ],
      },
    ],
    [
      {
        draw: () => harbor(true),
        label: ["Rules & state", "规则与状态"],
        title: ["Start with known rules.", "从已知规则出发。"],
        text: [
          "The model gets the rules, entities and initial state up front. When an outside input arrives, the host applies only its direct change.",
          "模型先获得规则、实体和初始状态。收到外部输入时，宿主程序只执行输入直接指定的变化。",
        ],
        example: [
          "An early opening of the west gate floods the basin. At 8.3 s an outside input opens that gate during passage.",
          "提前开启西闸会淹没港池。8.3 秒，船仍在通航，外部干预打开了西闸。",
        ],
      },
      {
        draw: inference,
        label: ["Model infers states", "模型推演状态"],
        title: ["Trace every consequence.", "推演每一步后果。"],
        text: [
          "The model writes the complete timeline. It must follow periodic processes and work out how each intervention affects later events.",
          "模型写出完整的时间轨迹，既要跟进周期性过程，也要推演每次干预如何影响后续事件。",
        ],
        example: [
          "Flooding blocks the route. The boat cannot arrive, so the radio has no arrival to log. The hospital needs that log to prepare.",
          "港池被淹，航道受阻。船无法到港，电台也就没有到港记录。医院的接收准备依赖这条记录。",
        ],
      },
      {
        draw: ledger,
        label: ["Ledger records", "账本记录"],
        title: ["Keep every update.", "原样记录每次更新。"],
        text: [
          "The ledger records updates without checking preconditions, filling gaps or repairing state. Basic checks score events and relations individually. Complex queries require all linked evidence to agree.",
          "账本不检查前提、不补遗漏，也不修复状态。基础项逐个评估事件和关系，复杂问题则要求所有相关证据同时成立。",
        ],
        example: [
          "Without an arrival log, marking the hospital ready at 12.5 s would be an error. The ledger carries it into the next time window.",
          "没有到港记录，若在 12.5 秒把医院写成已就绪，账本会保留这一错误，带入下一个时间窗口。",
        ],
      },
    ],
  ];

  const section = document.getElementById("method");
  const lead = section.querySelector(".lead");
  lead.textContent = "In Reconstruction, the model turns a story into rules. In Deduction, it follows rules to work out what happens next. Both tasks cover the entire world, including events unfolding off screen.";
  lead.dataset.zh = "重建要求模型把故事写成规则，推演要求模型按照规则推断接下来会发生什么。两项任务都覆盖整个世界，包括画面外同时发生的事件。";
  const panel = section.querySelector(".protocol");
  panel.removeAttribute("aria-live");
  panel.innerHTML = `
    <svg class="symbols" aria-hidden="true"><defs>
      <pattern id="method-dots" width="3" height="3" patternUnits="userSpaceOnUse">
        <circle cx="1" cy="1" r=".8" stroke="none" fill="${blue}"/>
      </pattern>
    </defs></svg>
    <div class="method-flow" role="group">
      ${repeat(3, i => `<button type="button" aria-controls="method-detail">
        <svg viewBox="0 0 384 288" aria-hidden="true"></svg>
        <span class="method-caption"><span aria-hidden="true">0${i+1}</span><span></span></span>
      </button>`)}
      ${repeat(2, () => `<svg viewBox="0 0 96 16" aria-hidden="true">
        <path stroke-dasharray="3 5" d="M4 8h90"/><path d="M88 2l6 6 -6 6"/>
      </svg>`)}
    </div>
    <div class="method-detail">
      <div class="method-nav">
        ${repeat(2, () => `<button type="button" aria-controls="method-detail">
          <svg viewBox="0 0 24 24" aria-hidden="true"><use href="#arrow"/></svg>
        </button>`)}
      </div>
      <div id="method-detail" aria-live="polite" aria-atomic="true">
        <div><h3></h3><p></p></div>
        <div class="method-example">
          <span data-zh="雾港示例　 /　 图 2">Mist Harbor example &nbsp; / &nbsp; Fig. 2</span>
          <p></p>
        </div>
      </div>
    </div>`;
  const tabs = [...section.querySelectorAll(".switches button")];
  const flow = panel.querySelector(".method-flow");
  const buttons = [...flow.querySelectorAll("button")];
  const nav = panel.querySelectorAll(".method-nav button");
  const detail = panel.querySelector("#method-detail");
  let current = -1, index = 0;

  function selectStep(i) {
    const changed = index !== i;
    index = (i + buttons.length) % buttons.length;
    const step = tracks[current][index];
    buttons.forEach((b, n) => b.setAttribute("aria-pressed", n === index));
    detail.querySelector("h3").textContent = local(...step.title);
    detail.querySelector("p").textContent = local(...step.text);
    detail.querySelector(".method-example p").textContent = local(...step.example);
    if (changed && matchMedia("(prefers-reduced-motion: no-preference)").matches)
      detail.animate([{ opacity:.3, translate:"0 8px" }, { opacity:1, translate:"0 0" }],
        { duration:350, easing:"ease-out" });
  }

  // world.js calls this after language initialization and on language changes.
  function show(k) {
    if (!tracks[k]) return;
    if (current === -1) bindControls();
    const changed = current !== k;
    current = method = k;
    panel.dataset.method = k;
    tabs.forEach((b, n) => b.setAttribute("aria-pressed", k === n));
    flow.setAttribute("aria-label", local("Task steps", "任务步骤"));
    nav[0].setAttribute("aria-label", local("Previous step", "上一步"));
    nav[1].setAttribute("aria-label", local("Next step", "下一步"));
    buttons.forEach((b, n) => {
      const step = tracks[k][n];
      if (changed) b.querySelector("svg").innerHTML = step.draw();
      b.querySelector(".method-caption span:last-child").textContent = local(...step.label);
    });
    selectStep(changed ? 0 : index);
  }
  function bindGroup(group, activate) {
    group.forEach((button, n) => {
      button.addEventListener("click", () => activate(n));
      button.addEventListener("keydown", event => {
        if (event.ctrlKey || event.altKey || event.metaKey) return;
        const next = { ArrowLeft: n - 1, ArrowRight: n + 1, Home: 0, End: group.length - 1 }[event.key];
        if (next === undefined) return;
        event.preventDefault();
        const i = (next + group.length) % group.length;
        group[i].focus();
        activate(i);
      });
    });
  }
  function bindControls() {
    bindGroup(tabs, show);
    bindGroup(buttons, i => {
      selectStep(i);
      const bottom = detail.getBoundingClientRect().bottom;
      const room = flow.getBoundingClientRect().top - 78;
      if (bottom > innerHeight && room > 0) {
        scrollBy({ top:Math.min(room, bottom - innerHeight + 30), behavior:"auto" });
      }
    });
    nav.forEach((b, i) => b.addEventListener("click", () => selectStep(index + (i ? 1 : -1))));
    document.querySelectorAll("[data-task]").forEach(a =>
      a.addEventListener("click", () => show(Number(a.dataset.task))));
  }
  return show;
})();
