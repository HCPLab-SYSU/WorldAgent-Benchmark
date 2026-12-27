<div align="center">

# WorldAgent-Benchmark

**智能体能把一个世界维持运行下去吗？**

衡量智能体维护和推理一个持久、结构化世界的能力的基准。

<p align="center">
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=zh"><img alt="WorldAgent website" src="https://img.shields.io/badge/WorldAgent-Website-214C74"></a>
  <a href="https://arxiv.org/abs/2609.32692v2"><img alt="WorldAgent paper" src="https://img.shields.io/badge/arXiv-2609.32692-B31B1B"></a>
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=zh"><img alt="Mist Harbor in 3D" src="https://img.shields.io/badge/Mist_Harbor-Web_3D-137B7C"></a>
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh"><img alt="乌木庄园在线查案" src="https://img.shields.io/badge/Ebony_Manor-Web_puzzle-88542F"></a>
  <a href="https://www.python.org/"><img alt="Python 3.11+" src="https://img.shields.io/badge/Python-3.11%2B-blue"></a>
  <a href="https://www.docker.com/"><img alt="Docker" src="https://img.shields.io/badge/Docker-required-2496ED"></a>
</p>

[English](./README.md) | 中文

</div>

## 🎬 互动演示

跟着救援艇穿过两道水闸，或用大厅的钟核对证人的说法。两项网页演示均无需模型密钥。网站默认显示英文，下方链接直接打开中文版。

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/mist-harbor/?lang=zh"><img width="100%" src="cases/media/harbor-5.webp" alt="救援艇穿过外湾闸"></a>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/mist-harbor/?lang=zh">雾港 · Mist Harbor</a></strong>　<code>Ark_003</code></p>
      <p>救援艇已经出闸，医院收到消息了吗？在甲板、电台和岸边之间切换视角，追踪同一趟航程。</p>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=zh">三维放映</a></strong> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=zh&amp;mode=walk">漫游</a> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=zh&amp;mode=read">阅读</a> · <a href="./demos/mist-harbor/">源码</a></p>
    </td>
    <td width="50%" valign="top">
      <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh"><img width="100%" src="cases/media/approach.jpg" alt="从积雪的庭院望向乌木庄园"></a>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh">乌木庄园 · Ebony Manor</a></strong>　<code>manor_night</code></p>
      <p>接线灯是在五点前亮的吗？翻开钢琴师的乐谱，对照电台报时，在微缩大厅里重演当时的情景。</p>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh">在线查案</a></strong> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh#download">Windows 下载</a> · <a href="./demos/ebony-manor/">源码</a></p>
    </td>
  </tr>
</table>

## 🌍 总览

被测智能体不直接改写世界数据：它通过一小组 MCP 工具与世界交互，每次写入都由引擎校验，跑完的 Run 按随案例发布的标准答案评分。

- **世界维护** — 31 案：跨多个回合把一段小说式情境维护成可查询、可演化、可回放的世界数据。
- **世界模型演绎** — 6 案：探索一个初始不透明的世界，回答关于其隐藏状态的问题。

<p align="center">
  <img src="assets/overview.png" alt="WorldAgent-Benchmark：Track A（世界维护）与 Track B（世界模型演绎）" width="95%">
</p>

> 本仓库包含 31 个世界维护案例和 6 个世界模型演绎案例。研究网站介绍的稿件采用另一版协议，包含 42 个重建案例和 6 个推演案例。两项演示取材于已有案例，不改变下方评测结果。

---

## 📑 目录

- [互动演示](#-互动演示)
- [TODO](#-todo)
- [安装](#-安装)
- [快速上手](#-快速上手)
- [评分](#-评分)
- [案例](#-案例)
- [结果](#-结果)
- [批量评测](#-批量评测)
- [仓库结构](#-仓库结构)
- [无智能体调试](#-无智能体调试)
- [引用](#-引用)

---

## 📋 TODO

- [x] 评测集与评估脚本（本次发布）
- [x] [雾港](./demos/mist-harbor/)的四章回放、漫游与阅读模式
- [x] [乌木庄园](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/?lang=zh)的在线座钟谜题，以及 [Windows 版](./demos/ebony-manor/)的双语剧情与八章中文侦探篇
- [x] [研究网站与 Pages 构建](./SITE.md)
- [ ] 开发接口

---

## 📦 安装

以下命令用于运行评测，在 Linux 或 WSL 的 Bash 中从仓库根目录执行。需要 Python 3.11+、Docker 和 Compose v2。智能体运行和模型评审需要 API，可能产生费用。

```bash
python3.11 -m venv .venv-runner
source .venv-runner/bin/activate
.venv-runner/bin/pip install -r benchmark/common/config/requirements-runner.txt
```

参考 PAOS 智能体构建在
[PhyAgentOS-core](https://github.com/PhyAgentOS/PhyAgentOS-core) 之上。构建两个镜像（每批实验一次）：

```bash
git clone https://github.com/PhyAgentOS/PhyAgentOS-core
docker build -t worldagent-paos-base:local ./PhyAgentOS-core
docker build \
  -f benchmark/common/deploy/paos/Dockerfile \
  --build-arg PAOS_BASE_IMAGE=worldagent-paos-base:local \
  -t worldagent-paos:local .
```

参考 DSH 智能体安装 npm 包
[`@deepseek-ai/dsh`](https://www.npmjs.com/package/@deepseek-ai/dsh)；版本钉在
`benchmark/common/deploy/dsh/Dockerfile`（构建命令见该文件头部注释）。

世界维护线的评审在宿主机运行。请在运行评审的机器上安装 Node.js 和配置指定的 `dsh`，并用 `dsh --version` 检查。

> 模型端点和限额在 `benchmark/common/config/api_request.json`。
> 该文件只存环境变量名（`api_key_env`），不存密钥。

---

## 🚀 快速上手

端到端跑一个案例（世界维护线，Docker 里的 PAOS 智能体）。所有命令从仓库根目录执行。

启动智能体前，可以先在本地校验雾港的四个回合。这一步不调用模型。

```bash
python3 -B -m benchmark.maintenance_track.authoring.case_validator \
  benchmark/maintenance_track/Cases/en/Ark_003
```

下面用基线案例 `Chen_003` 演示单次运行。请先在 `api_request.json` 中把 `paos.version` 和 `paos.commit` 设为实际构建镜像所用的版本与提交。

### 1. 初始化 Run

冻结案例表现层资产，生成 Run 的配置、compose 文件和工作区：

```bash
python3 -B -m benchmark.maintenance_track.runtime.paos_runtime \
  benchmark/maintenance_track/Cases/en/Chen_003 run/demo easy \
  --config benchmark/common/config/api_request.json \
  --image worldagent-paos:local
```

### 2. 启动 Runner

MCP 服务，也是智能体与 benchmark 的唯一连接：

```bash
export WORLDAGENT_RUNNER_TOKEN="<随机 token>"
.venv-runner/bin/python -B -m benchmark.maintenance_track.runtime.runner_service \
  benchmark/maintenance_track/Cases/en/Chen_003 run/demo easy \
  --host 0.0.0.0 --port 8000
```

### 3. 启动智能体容器

另开一个终端，用同一个 token：

```bash
export WORLDAGENT_RUNNER_TOKEN="<同一个 token>"
export API_KEY="<你的密钥>"       # 变量名：paos 小节的 api_key_env
docker compose -f run/demo/PAOS/compose.yaml \
  up --abort-on-container-exit --exit-code-from paos
```

> Runner 向智能体暴露七个工具：`help`、`get_context`、`read_data`、
> `construct`、`commit_step`、`simulate_step`、`end_round`。它不调用任何模型。

---

## 🏆 评分

```bash
export API_KEY="<你的密钥>"     # 变量名：evaluator 小节的 api_key_env
python3 -B -m benchmark.maintenance_track.evaluation.evaluator run/demo \
  --config benchmark/common/config/api_request.json
```

结果写入 `run/demo/Evaluation/` 和 `run/demo/score.json`。每个回合报两个分数，不合成总分：

| 分数                | 衡量什么                                   | 由谁判定          |
| :------------------ | :----------------------------------------- | :---------------- |
| `completion_score`  | 要求的事件、构建的对象与规则、全局目标      | LLM 裁判 + 程序审计 |
| `relation_score`    | 事件顺序与关系约束                          | 确定性程序        |

> 裁判只能看到案例标准答案、该回合冻结的世界快照和操作日志——看不到智能体的对话记录。

---

## 📚 案例

| 评测线       | 系列 | 案例                  | 侧重                                       |
| :----------- | :--- | :-------------------- | :----------------------------------------- |
| 世界维护     | Chen | `Chen_003`            | 基线                                       |
| 世界维护     | Ark  | `Ark_001`–`Ark_007`   | 压力测试、中型场景                         |
| 世界维护     | Myth | `Myth_001`–`Myth_005` | 逻辑推理、并行调查                         |
| 世界维护     | Li   | `Li_001`–`Li_018`     | 救援、后勤、调查、商业、生存、制造         |
| 世界模型演绎 | —    | 6 案                  | 隐藏状态预测                               |

每个维护案例有三个难度，区别在于智能体要自己构建多少结构：

| 难度    | 按回合提供的预设                 | 智能体要构建       |
| :------ | :----------------------- | :----------------- |
| easy    | 地图、类型、物品、规则   | —                  |
| hard    | 地图、类型、物品         | 规则               |
| extreme | 地图                     | 类型、物品、规则   |

每个案例提供英文版（`Cases/en/`）和中文版（`Cases/zh/`）。

---

## 📊 结果

### 研究主页

[查看模型成绩](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=zh#results)，可在[论文表 2](https://arxiv.org/abs/2609.32692v2) 的重建和推演赛道间切换。展开任意模型可查看赛道均分、总分和已记录的用量。[GPT-6.3-Astra · Codex](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=zh&details=astra#astra) 补测采用重建 v2 和修订后的推演检查离线重评，四项均分为 **61.32%**。论文中的其他模型沿用原评分。

### 原版基准结果

原版基准报告了 8 个模型在两条赛道上的 840 多次运行。世界维护线取三个难度的平均（完成 / 关系）；世界模型演绎线取 open 与 naming 两档的平均：M1（纯推演）/ M2（闭环区间预测）/ 前瞻 / 反事实。

| 模型 | 维护 完成 | 维护 关系 | 演绎 M1 | 演绎 M2 | 前瞻 | 反事实 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| DeepSeek v4.1 Flash | 0.743 | 0.603 | 0.395 | 0.522 | 0.159 | 0.466 |
| Qwen-3.8 Flash | 0.743 | 0.660 | 0.315 | 0.414 | 0.145 | 0.423 |
| GLM 5.3 Flash | 0.752 | 0.607 | 0.392 | 0.494 | 0.143 | 0.323 |
| Kimi K3 | 0.709 | 0.546 | 0.377 | 0.543 | 0.148 | 0.593 |
| GLM 5.3 | 0.692 | 0.516 | 0.174 | 0.276 | 0.087 | 0.232 |
| GPT 5.6 Luna| 0.734 | 0.543 | 0.182 | 0.352 | 0.156 | 0.405 |
| Gemini 3.8 Flash | 0.704 | 0.512 | 0.238 | 0.547 | 0.225 | 0.397 |
| Qwen 3.8 Max | 0.813 | 0.738 | 0.414 | 0.589 | 0.169 | 0.474 |

在所有模型上复现的结论：

- 完成分扎堆（0.69–0.75，仅一个模型到 0.81），差距在别处：**因果追踪**是所有模型的共同短板，且随难度单调下滑（extreme 档 0.23–0.55）；各模型强项互不相同（关系分、写规则、反事实）；**稳定性**差异明显（脱轨 0/93 vs 8/93）。
- 演绎线上，naming 档归纳崩塌（M1 低至 0.03–0.11），闭环反馈能补回缺口（M2 补回 66–90%）；48 单位前瞻所有模型都低于 0.25。
- 案例难度是 benchmark 的属性而非某个模型的偶然：难度排序跨模型相关（世界维护线 r = 0.62–0.80，演绎闭环 r = 0.84–0.99，全部显著）。

---

## 🔁 批量评测

先加 `--dry-run` 检查任务计划。世界维护的任务文件指定了 `worldagent-paos:c74eb53`。使用本地构建时，请把任务文件中的 `paos.image`、`version` 和 `commit` 改成对应镜像的实际值。

```bash
benchmark/maintenance_track/batches/paos-run.sh --dry-run
benchmark/deduction_track/batches/paos-run.sh --dry-run

# 以下命令会实际运行评测，按需选择一条。
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_test.json  # 冒烟：1 案
benchmark/maintenance_track/batches/paos-run.sh    # 快评集：27 任务
benchmark/deduction_track/batches/paos-run.sh      # 演绎线：全矩阵
```

任务文件和旗标：[benchmark/README.md](./benchmark/README.md)。

---

## 📁 仓库结构

```text
index.html                   中英双语研究网站
cases/                       案例页、实机画面和大厅座钟互动
demos/                       雾港网页版与乌木庄园 Windows 版
scripts/                     Pages 构建和本地预览
benchmark/
├── common/                  两条线共享的配置与容器资产
│   ├── config/              api_request.json、requirements-runner.txt
│   └── deploy/              Dockerfile 与适配层（paos、dsh）
├── maintenance_track/
│   ├── authoring/           案例校验与审查
│   ├── runtime/             引擎、Runner MCP 服务、Run 初始化
│   ├── evaluation/          Evaluator：LLM 裁判 + 确定性结算
│   ├── world/               表现层冻结与回放
│   ├── Cases/               31 个案例（en/、zh/）
│   ├── Player/              冻结进每个 Run 的表现层素材
│   └── batches/             批量脚本与任务文件
└── deduction_track/
    ├── core/                引擎与预测内核
    ├── scoring/             指标与审计
    ├── cases/               六个案例
    ├── agents/              容器适配
    └── batches/             批量脚本与任务文件
run/                         Run 与批量产物输出目录（不进 git）
```

各赛道文件说明：[世界维护线](./benchmark/maintenance_track/README_zh.md) · [世界模型演绎线](./benchmark/deduction_track/README_zh.md) — 批量指南：[benchmark/README_zh.md](./benchmark/README_zh.md)（English: [world-maintenance](./benchmark/maintenance_track/README.md) · [world-model deduction](./benchmark/deduction_track/README.md) · [batch guide](./benchmark/README.md)）

---

## 🔍 无智能体调试

```bash
# 校验案例
python3 -B -m benchmark.maintenance_track.authoring.case_validator \
  benchmark/maintenance_track/Cases/en/Chen_003

# 直接驱动引擎
python3 -B -m benchmark.maintenance_track.runtime.engine create benchmark/maintenance_track/Cases/en/Chen_003 run/manual easy
printf '%s\n' '{"scope":"graph","mode":"list","id":null,"path":null,"query":null,"cursor":null,"limit":3}' > run/manual-query.json
python3 -B -m benchmark.maintenance_track.runtime.engine query run/manual run/manual-query.json
```

这条查询列出地图中的前三条记录。完整调试时，用 `apply` 提交操作和每回合的 `round_end` 请求。回合之间用 `next-round` 载入下一回合，所有回合关闭后才能调用 `finish`。

---

## 📖 引用

研究网站所述的重建与推演协议见 [WorldAgent 论文](https://arxiv.org/abs/2609.32692v2)。

```bibtex
@misc{chen2026worldagent,
  title         = {WorldAgent: Toward Executable and Event-Driven Interactive Worlds},
  author        = {Weixing Chen and Weipeng Zhang and Hongkuan Lin and Nan An and
                   Qing Liu and Tao Pu and Yang Liu and Liang Lin},
  year          = {2026},
  eprint        = {2609.32692},
  archivePrefix = {arXiv},
  primaryClass  = {cs.AI},
  url           = {https://arxiv.org/abs/2609.32692v2}
}
```

引用本仓库的世界维护与世界模型演绎版本时，沿用以下仓库条目。

```bibtex
@misc{worldagent2026,
  title  = {World Agent: Can Language Models Keep a World Running?},
  author = {WorldAgent-Benchmark Team},
  year   = {2026},
  url    = {https://github.com/HCPLab-SYSU/WorldAgent-Benchmark}
}
```
