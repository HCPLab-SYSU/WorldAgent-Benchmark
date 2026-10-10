# deduction_track/ — 世界模型演绎线文件说明

本目录是世界模型演绎线的全部实现与内容：被测 Agent 拿到一份初始不透明的 worldview，要回答关于其隐藏状态的问题。两种协议：M1 纯推演（无反馈、逐段预测零干预演化）与 M2 闭环（边行动边提交区间预测、前瞻与反事实）。信息分 open / naming 两档。全部评分对照引擎自身的确定性结算（canon run 即 GT），不经任何 LLM 裁判。运行方式见 [benchmark/README_zh.md](../README_zh.md)。

```text
deduction_track/
├── core/            确定性内核（引擎、动作文法、预测评分），与案例无关
├── scoring/         读数与审计（M1/M2 评分、探针、反事实、审计哈希）
├── cases/           案例模块（母稿的机器转写）与母稿文档
├── agents/          容器内被测适配器与每局准备
├── drivers/         host 侧驱动器、worldview 给料与 MCP 服务
└── batches/         批量入口与任务文件
```

## 数据流

```text
batches/paos-run.sh → engine.sh：冻结 api_config 与 batch.json
  → agents/harness_prepare：生成 compose（project=deduction-<case>-<run-id>）、
    工作区与协议文本（环境变量 DEDUCTION_PROTOCOL 选 m1/m2）
  → m{1,2}_mcp_server（端口池 8020–8029）↔ 被测容器（deduction_agent.py）
  → M1：无反馈逐段（48 单位）预测 canon 演化；M2：逐步决策 + 区间/前瞻/反事实读数
  → core/engine 逐步确定性结算；scoring 对照引擎 GT 评分（无 LLM 裁判）
  → fold_N/orbit_open_m1_host/report.json → summary.json（按任务聚合均值/方差）
```

## core/ — 确定性内核

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `engine.py` | 与案例无关的 v3 内核：单位时钟与决策点结算循环、行程（按案例地形 BFS）、定时活动、跟随者、打断、操作日志、克隆、智能体行动结算 |
| `grammar.py` | 开放动作语言的有界组合文法（通用）：动词表面是案例数据，`case.VERBS` 给出模板与槽位 |
| `predict.py` | 预测评分（P3）：规范字段导出（标量→`world.*`，行动者/格子字段→`actors.*`/`cells.*`）、区间 diff、oracle、field/fired F1 |

## scoring/ — 读数与审计

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `m1.py` | M1 纯推演评测：无反馈逐段预测 canon（零干预）演化；GT 是引擎自己的 canon run，复用 predict.py 的 field/fired F1 |
| `m2.py` | M2 闭环评测：行动 + 三项强制推演读数（区间预测、48 单位前瞻、反事实），逐决策点计分 |
| `evaluate.py` | 评测管线：一次 run → 分层 report（B1 正确性、prediction 主指标、B2 维护线带 omission-cost）；不合成总分 |
| `audit.py` | 审计装配：见证与写入者检查是案例钩子；本模块管裁决、结局完备性、审计哈希绑定与方法标签纪律（proven / best-known / bounded / code-inspection / not-searched） |
| `probe.py` | 区分度探针：wait（canon）vs 随机合法智能体；动作合法性由引擎当场裁决 |
| `counterfactual.py` | 反事实与计划条件前瞻：唯一机械可答形式 = 在决策点 s 干预 + 智能体后续真实动作 |
| `whatif.py` | M2 提交前 what-if 预览：在克隆引擎上试跑候选命令到下一决策点 |

## cases/ — 案例模块与母稿

| 路径 | 功能 |
|---|---|
| `modules/<case>.py`（×6） | 案例模块 = 母稿的机器转写加行为实现：声明 VERBS、NPC/怪物选择器、见证与写入者检查钩子、`audit_hash_files()`（绑定模块自身与母稿） |
| `data/<id>/case_<id>.md` | 中文母稿，唯一 GT 来源，被审计哈希绑定，不可改动 |
| `data/<id>/case_<id>_en.md` | 母稿英译副本（仅供阅读；分歧时以中文为准） |

六案：maplebrook_eve（爆发前夕）、orbit_leak（氧气管路）、manor_night（雪夜命案）、siege_wall（围城）、spy_wire（地下线）、ashspring_chip（净水芯片）。

## agents/ — 容器内被测端

| 文件 | 功能 |
|---|---|
| `paos_agent.py` | 演绎线容器内适配器：按 `DEDUCTION_PROTOCOL` 选 m1/m2 行为，经 MCP 与 host 侧服务交互；由 Dockerfile 安装为 `/opt/worldagent/deduction_agent.py` |
| `harness_prepare.py` | 每 episode 的准备：生成 compose（只读根文件系统）、工作区与协议文本，产出 runtime 溯源 |

## drivers/ — host 侧驱动与 MCP 服务

| 文件 | 功能 |
|---|---|
| `worldview.py` | worldview 分发：`CASE` 环境变量选模块；open/naming 两档给料由此拼装 |
| `worldview_<case>.py`（×6） | 各案给料文本：背景、地图描述、规则散文、目标、动作表、naming 备注 |
| `m1_drive.py` / `m2_drive.py` | 本地驱动器（直跑内核）；m2 的智能体逐步写 `step_<i>.json` |
| `m1_mcp_server.py` / `m2_mcp_server.py` | 批量用 MCP 服务（每局专用端口），容器内智能体的唯一交互面 |
| `m2_api.py` | 用 OpenAI 兼容 chat API 直驱的 M2 runner（本地调试用） |

## batches/ — 批量入口

| 文件 | 功能 |
|---|---|
| `engine.sh` | 批量引擎（内嵌 Python）：任务×信息档×协议调度、并发（端口池）、调 prepare + MCP 服务 + 容器、确定性评分写 report.json、按任务聚合 summary.json；`--resume` 只补跑缺 report.json 的局。默认任务集 `task_full.json` |
| `paos-run.sh` | paos 被测批量入口：注入 `WORLDAGENT_BATCH_HARNESS=paos` 后调 engine.sh |
| `dsh-run.sh` | dsh 被测批量入口：同上 |
| `task_test.json` | 单案冒烟：orbit × open × m2 × 5 folds |
| `task_test_m1.json` | 单案冒烟：orbit × open × m1 × 5 folds |
| `task_open_m2.json` | 6 案 × open × m2 |
| `task_fill.json` | 补齐 2×2 全矩阵中除 open×m2 外的 18 任务 |
| `task_full.json` | 全矩阵：{open, naming} × {m1, m2} × 6 案 = 24 任务 |
