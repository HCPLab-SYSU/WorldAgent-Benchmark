// world.js calls chart after choosing the page language.
const chart = (() => {
  // Table 2, manuscript order. Each track lists both scores, the published
  // average, fresh tokens (millions per case) and tool calls per case.
  const dsh = [
    ["GLM-5.3-Flash", "max", [30.61, 21.76, 26.19, 2.53, 797.2], [84.62, 5.45, 45.04, 0.42, 90.3], 35.61],
    ["Claude-Haiku-5.5", "high", [17.16, 11.10, 14.13, 26.65, 592.8], [91.56, 23.53, 57.55, 5.04, 62.3], 35.84],
    ["GLM-5.3", "max", [30.41, 24.49, 27.45, 2.81, 774.5], [92.17, 23.53, 57.85, 0.36, 87.8], 42.65],
    ["DeepSeek-Flash", "max", [26.70, 20.91, 23.81, 17.29, 2644.3], [93.94, 24.07, 59.01, 1.83, 203.3], 41.41],
    ["Hy4", "high", [11.58, 14.08, 12.83, 4.94, 1052.8], [87.97, 41.46, 64.72, 1.17, 166.8], 38.77],
    ["Kimi-k3.1-pro", "max", [35.38, 26.25, 30.82, 2.04, 768.7], [97.22, 40.00, 68.61, 0.35, 57.7], 49.71],
    ["GPT-6.1-sol", "high", [33.29, 24.89, 29.09, 2.16, 665.5], [98.80, 48.78, 73.79, 0.23, 65.0], 51.44],
    ["Claude-Opus-5.5", "high", [39.32, 30.63, 34.98, 7.60, 444.8], [95.88, 28.89, 62.39, 0.61, 40.5], 48.68],
  ];
  const external = ["Claude-Opus-5.5", "high", [44.51, 37.31, 40.91], [92.87, 46.51, 69.69], 55.30];
  // Codex follow-up, reported separately under the revised evaluator.
  const codex = ["GPT-6.3-Astra", "high", [39.36, 30.06, 34.71, 0.75, 222.2], [99.13, 76.74, 87.93, 0.08, 24.8], 61.32];
  const query = new URLSearchParams(location.search);
  const section = document.querySelector("#results");
  const plot = section.querySelector("#plot");
  const modes = section.querySelector(".modes");
  const tabs = [...modes.querySelectorAll("button")];
  const summary = section.querySelector(".result-lead");
  const eyebrow = section.querySelector(".eyebrow");
  const notes = section.querySelector(".notes");
  const percent = (n) => n.toFixed(2) + "%";
  const motion = matchMedia("(prefers-reduced-motion: no-preference)");
  let column = -1, direction = 0;

  eyebrow.append(modes);
  modes.setAttribute("role", "group");
  section.querySelector(".plot-controls").remove();
  eyebrow.querySelector("span").outerHTML = "<h2></h2>";
  notes.className = "result-notes";
  plot.setAttribute("role", "group");
  const columns = '<colgroup><col><col><col><col><col></colgroup>';
  const sort = '<button type="button"><span></span><svg aria-hidden="true" viewBox="0 0 12 16"><path d="M2 6l4-4 4 4"/><path d="M2 10l4 4 4-4"/></svg></button>';
  plot.innerHTML = `
    <table>
      <caption><span></span><small></small></caption>${columns}
      <thead><tr>
        <th scope="col">${sort}</th>
        <th aria-hidden="true"><div class="result-axis"><i>0</i><i>25</i><i>50</i><i>75</i><i>100%</i></div></th>
        <th scope="col">${sort}</th><th scope="col">${sort}</th><th aria-hidden="true"></th>
      </tr></thead>
    </table>
    <table><caption><span></span><small></small></caption>${columns}</table>
    <table id="astra"><caption><span></span><small></small></caption>${columns}</table>`;
  const [main, other, recent] = plot.querySelectorAll("table");
  const sorters = [...main.querySelectorAll("button")];

  const groups = [...dsh, external, codex].map((data, index) => {
    const [name, effort] = data;
    const table = data === external ? other : data === codex ? recent : main;
    const body = table.createTBody();
    const id = "result-detail-" + index;
    body.innerHTML = `<tr>
        <th scope="row"><button type="button" aria-controls="${id}" aria-expanded="false">
          ${name}${name === "Hy4" ? "<sup>*</sup>" : ""} <small>${effort}</small>
        </button></th>
        <td aria-hidden="true"><div class="result-line"><i></i><i></i></div></td>
        <td></td><td></td><td aria-hidden="true"><i class="result-plus"></i></td>
      </tr>
      <tr id="${id}" hidden><td colspan="5"><dl></dl></td></tr>`;
    const [row, detail] = body.rows;
    const button = body.querySelector("button");
    button.onclick = () => {
      detail.hidden = !detail.hidden;
      button.setAttribute("aria-expanded", !detail.hidden);
      body.classList.toggle("expanded", !detail.hidden);
    };
    button.onkeydown = (event) => {
      if (event.key === "Escape" && !detail.hidden) button.click();
    };
    const anchor = table.id;
    if (anchor && (location.hash === "#" + anchor || query.get("details") === anchor)) button.click();
    return { data, body, row, button, list: detail.querySelector("dl") };
  });

  function orderRows() {
    const rows = groups.slice(0, dsh.length);
    const previous = new Map();
    if (motion.matches) {
      for (const { body } of rows) {
        previous.set(body, body.getBoundingClientRect().top);
        body.getAnimations().forEach((animation) => animation.cancel());
      }
    }
    if (direction) {
      rows.sort(({ data: a }, { data: b }) => direction * (column === 0
        ? a[0].localeCompare(b[0], "en")
        : a[track + 2][column - 1] - b[track + 2][column - 1]));
    }
    rows.forEach(({ body }, i) => {
      if (main.tBodies[i] !== body) main.insertBefore(body, main.tBodies[i]);
    });
    previous.forEach((top, body) => {
      const delta = top - body.getBoundingClientRect().top;
      if (delta) body.animate([{ transform: `translateY(${delta}px)` }, { transform: "none" }],
        { duration: 370, easing: "cubic-bezier(.22,.75,.21,1)" });
    });
  }

  function sortLabels(fields) {
    const labels = [local("Model", "模型"), ...fields];
    sorters.forEach((button, i) => {
      const active = i === column && direction;
      const first = i ? -1 : 1;
      const next = active === first ? -first : active ? 0 : first;
      const action = next === 0 ? local("Restore paper order", "恢复论文顺序")
        : next > 0 ? local("Sort ascending", "升序排列") : local("Sort descending", "降序排列");
      button.title = action;
      button.setAttribute("aria-label", labels[i] + " · " + action);
      button.querySelector("span").textContent = labels[i];
      if (active) button.parentElement.setAttribute("aria-sort", active > 0 ? "ascending" : "descending");
      else button.parentElement.removeAttribute("aria-sort");
      button.onclick = () => {
        column = i;
        direction = next;
        orderRows();
        sortLabels(fields);
      };
    });
  }

  function render(mode) {
    const changed = mode !== track;
    track = mode;
    const fields = mode ? local(["Basic", "Complex"], ["基础项", "复杂问题"])
      : local(["Completion", "Relation"], ["完成率", "关系得分"]);
    const title = local("Benchmark results", "实验结果");
    eyebrow.querySelector("h2").textContent = title;
    modes.setAttribute("aria-label", local("Evaluation track", "评测赛道"));
    tabs.forEach((tab, i) => tab.setAttribute("aria-pressed", i === mode));
    // Reference one complete row per track. The follow-up uses a different
    // evaluator, so the headline describes a single run without ranking harnesses.
    const featured = mode ? codex : external;
    const [first, second] = featured[mode + 2];
    const gap = Math.abs(first - second).toFixed(1);
    const figure = (i) => `<div><strong>${featured[mode + 2][i].toFixed(2)}<sup>%</sup></strong>
        <span>${mode && !i ? local("Basic checks", "基础检查") : fields[i]}</span></div>`;
    const finding = mode ? local(
      `With the revised evaluator, ${featured[0]} on Codex scored ${gap} percentage points lower on the complex queries it reached than on basic checks.`,
      `按修订后的评分标准，${featured[0]}（Codex）在基础检查和已触发的复杂问题上相差 ${gap} 个百分点。`)
      : local(
        `With ${featured[0]} on Claude Code, 9 of 18 runs were valid. The completion rate and relation score differ by ${gap} percentage points.`,
        `${featured[0]} 在 Claude Code 上的 18 次运行中有 9 次有效。完成率与关系得分相差 ${gap} 个百分点。`);
    summary.innerHTML = `${figure(0)}<svg aria-hidden="true" viewBox="0 0 66 50">
        <path d="M1 25h62M39 2l23 23-23 23"/></svg>${figure(1)}<p>${finding}</p>`;
    main.querySelector("caption span").textContent = local("DSH · 8 models", "DSH · 8 个模型");
    main.querySelector("caption small").textContent = local("Table 2 / 6 cases", "表 2 / 6 个案例");
    other.querySelector("caption span").textContent = local("Claude Code · External harness", "Claude Code · 外部框架");
    other.querySelector("caption small").textContent = mode ? local("Table 2 / 12 episodes", "表 2 / 12 局")
      : local("Table 2 / 9 of 18 valid", "表 2 / 18 次中 9 次有效");
    recent.querySelector("caption span").textContent = local("Codex · External harness", "Codex · 外部框架");
    recent.querySelector("caption small").textContent = mode ? local("Revised scoring / 12 episodes", "修订评分 / 12 局")
      : local("Recon v2 / 18 runs", "重建 v2 / 18 次运行");
    sortLabels(fields);
    const labels = [local("Track average", "赛道均分"), local("Overall average", "四项均分"),
      local("Fresh tokens / case", "每案例新内容 token"), local("Tool calls / case", "每案例工具调用次数")];
    const missing = local("Not archived", "未归档");
    groups.forEach(({ data, body, row, list, button }) => {
      body.classList.toggle("cited-model", data === featured);
      const [a, b, average, tokens, tools] = data[mode + 2];
      row.style.setProperty("--a", a + "%");
      row.style.setProperty("--b", b + "%");
      [a, b].forEach((n, i) => {
        const cell = row.cells[2 + i];
        cell.textContent = percent(n);
        cell.setAttribute("aria-label", fields[i] + " " + percent(n));
      });
      button.setAttribute("aria-label", [data[0], data[1], data === codex ? "Codex" : data === external ? "Claude Code" : "DSH",
        local("Details", "详情")].join(" · "));
      const values = [percent(average), percent(data[4]), tokens == null ? missing : tokens.toFixed(2) + "M",
        tools == null ? missing : tools.toFixed(1)];
      list.innerHTML = labels.map((label, i) => `<div><dt>${label}</dt><dd>${values[i]}</dd></div>`).join("");
    });
    if (changed && direction && column) orderRows();
    notes.firstElementChild.textContent = mode ? local(
      "Deduction pools basic checks and reached complex queries across six cases under normal and interference conditions.",
      "推演汇总六个案例在常规与干预两种条件下的基础检查和已触发的复杂问题。")
      : local("Reconstruction pools three tiers per case, then weights the six challenge cases equally.",
        "重建在每个案例内合并三个难度的计数，再对六个挑战案例等权平均。");
    notes.lastElementChild.textContent = local("* Twelve Hy4 Reconstruction timeouts count as zero. Only Codex was rescored offline with revised Deduction checks and Reconstruction v2. The paper scores are unchanged.",
      "* Hy4 的 12 个重建超时单元按零分计。仅 Codex 使用修订后的推演检查和重建 v2 离线重评，论文成绩保持不变。");
  }

  tabs.forEach((tab, i) => {
    tab.onclick = () => { if (i !== track) render(i); };
    tab.onkeydown = (event) => {
      if (!["ArrowRight", "ArrowLeft", "Home", "End"].includes(event.key)) return;
      event.preventDefault();
      const next = event.key === "Home" ? 0 : event.key === "End" ? 1 : 1 - i;
      tabs[next].focus();
      tabs[next].click();
    };
  });
  return render;
})();
