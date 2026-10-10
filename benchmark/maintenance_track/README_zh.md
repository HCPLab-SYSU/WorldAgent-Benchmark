# maintenance_track/ — 世界维护线文件说明

本目录是世界维护线的全部实现与内容：被测 Agent 通过 Runner 的 MCP 工具面，把连续的叙事 Input 维护为可读、可演化、可回放的显式世界状态，逐 Round 触发世界事务，由 DSH 语义判定加程序确定性结算评分。运行方式见 [benchmark/README_zh.md](../README_zh.md)。

```text
maintenance_track/
├── common.py            运行时共享原语
├── authoring/           作者侧工具（案例校验、GT 契约解析）
├── runtime/             运行时主干（Data、Engine、Runner、容器准备）
├── evaluation/          评测（DSH 语义判定 + 确定性结算）
├── world/               表现冻结与日志回放
├── batches/             批量入口与任务文件
├── Cases/               案例库（en/ 31 英文案 + zh/ 31 中文原版）
└── Player/              表现层资产库与渲染器源码
```

## 数据流

```text
Cases/en/<案> → case_validator 校验 → 批量引擎建 Run（复制 Data、冻结 Presentation）
  → Runner MCP 服务（七工具）↔ 被测 Agent 容器（paos / dsh）
  → Engine：唯一 Data 写入者，追加 Log、逐 Round 快照
  → Evaluator：DSH 逐 Round 语义判定 + 程序结算时序/因果/并发 → score.json
```

## 根文件

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `common.py` | 运行时共享的小原语（路径、哈希、原子写等）。刻意不含任何案例编译逻辑：作者案例文件是唯一权威，运行时代码只读、校验、执行 |

## authoring/ — 作者侧工具

评测链路只依赖 `case_validator`（批量引擎启动时对每个案例跑一遍）；其余是作者工具。

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `case_contract.py` | 逐 Round 读取评测契约：把 `GT/round_NNN.md` 的固定 Markdown 表格（事件链、探针、时序/并发关系、构造权限）机械转换成结构化契约，供 Evaluator 使用。split GT 目录是唯一人工 GT 源 |
| `case_validator.py` | 案例包的只读工程校验：目录结构、JSON 引用、holder 链、逐 Round 装配、三种难度的 Initial 完整性 |
| `case_reviewer.py` | validator 之外的作者侧半自动复核（跨 Round 一致性等设计文档检查项）。作者用，评测不用 |
| `yaml_subset.py` | 刻意收窄的 YAML 子集解析/写回，只服务于 DSH 预填工作表的生成与回读，不作为 GT 源 |

## runtime/ — 运行时主干

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `data.py` | 文件系统 Data 模型：Graph/Type/Item/Logic/Log 的读取、索引与结构校验 |
| `engine.py` | 机械执行器：Data 的唯一写入者。检查格式、引用、holder 和事务写冲突，写追加式操作 Log、逐 Round 快照，支持正向回放与快照哈希验证 |
| `runner_service.py` | 外部 Agent 与 Engine 之间的 MCP 边界：只暴露 `help`/`get_context`/`read_data`/`construct`/`commit_step`/`simulate_step`/`end_round` 七个工具，负责交互审计、预算和 Round 推进；不调模型、不维护模型上下文 |
| `runtime_config.py` | 无密钥的模型路由：读 `benchmark/common/config/api_request.json` 里各 harness 与 Evaluator 的 provider/model/限额；密钥只记环境变量名，值永不落盘 |
| `harness_runtime.py` | 为容器化被测 Agent 生成每 Run 文件（compose、workspace、runtime.json）。`--harness paos` 委托 `paos_runtime`；`--harness dsh` 走 dsh 分支（profile/patch 生成） |
| `paos_runtime.py` | PAOS 参考被测端的每 Run 准备：注入 Runner URL/token、生成 Docker Compose（只读根文件系统、cap_drop ALL）、产出 `Run/PAOS/` 工件 |

## evaluation/ — 评测

三层评分模型：DSH 语义判定 → 工作表结构/一致性校验 → 确定性结算。

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `evaluator.py` | 评测主编排：逐 Round 生成 manifest 和预填工作表、调 DSH 语义判定、跑确定性结算，聚合 `completion_score` 与 `relation_score` 写出 score.json |
| `dsh_adapter.py` | DSH 子进程适配器：以隔离的 WorldAgent Judge profile 启动 DSH，cwd 限定为单次 Round 尝试的工作区，世界证据只含当前 Round 冻结快照 |
| `judge_tools.py` | 提供给 DSH 的只读 help/verify 工具（stdio 服务）：不调模型、不提交 Engine 操作、不改答案、不算分 |
| `workspace.py` | 单次 DSH 评测尝试的 Run 局部工作区：manifest 只暴露当前 Round 的冻结 Snapshot Data 和操作 Log 前缀 |
| `ledger.py` | 工作表确定性一致性检查：事件/触发指派、A→E Logic 使用与已接受 Log 对账；语义宏展开记录也在此 |
| `schema.py` | 预填 `worksheet.yaml` 的结构与引用校验：DSH 填完的表必须先过这层才进结算 |
| `settlement.py` | 确定性结算层：时序、因果、并发关系的程序结算，绝不调模型 |
| `prompts/evaluation_task.md` | DSH 语义判定的中文任务模板（中文案用） |
| `prompts/evaluation_task_en.md` | DSH 语义判定的英文任务模板（英文案用；按 `case.json.language` 选择） |
| `dsh_profile/` | DSH Judge 容器 profile 模板：`cordis.yml` + `cordis.patch.yml` + `package.json` + `pnpm-workspace.yaml` |

## world/ — 表现与回放

| 文件 | 功能 |
|---|---|
| `__init__.py` | 包标记 |
| `presentation.py` | Presentation 冻结与绑定：校验资产库引用、把素材与渲染器指纹冻结进 Run、对 manifest 和当前渲染器双重验证。表现层是非权威外观，不能改变 Data、回放事实或评分 |
| `log_player.py` | Engine 操作 Log 的只读回放与检查；批量引擎对每个 Run 调 `log_player verify` 做回放校验 |

## batches/ — 批量入口

| 文件 | 功能 |
|---|---|
| `engine.sh` | 批量引擎（内嵌 Python）：任务×难度调度、案例指纹冻结与防篡改检查、并发调 `paos_runtime`/`harness_runtime` 与 Evaluator、断点续跑（`--resume`，已完成的 Run 只重试评测）、按批汇总。默认任务集 `task_quickeval27.json` |
| `paos-run.sh` | paos 被测批量入口：注入 `WORLDAGENT_BATCH_HARNESS=paos` 后调 engine.sh，默认 27 快测任务 |
| `dsh-run.sh` | dsh 被测批量入口：注入 `WORLDAGENT_BATCH_HARNESS=dsh` 后调 engine.sh，同上 |
| `task_test.json` | 单案冒烟任务（Chen_003 easy，端到端连通性测试） |
| `task_quickeval27.json` | 默认任务集：9 案 × 3 难度 = 27 任务 |
| `task_full.json` | 全量任务集：31 案 × 3 难度 = 93 任务 |

## Cases/ — 案例库

| 目录 | 功能 |
|---|---|
| `en/` | 31 个英文 format v3 案例（Chen_003、Ark_001–007、Myth_001–005、Li_001–018），批量评测用这套 |
| `zh/` | 31 个中文原版（目录名带 `_zh` 后缀，case id 与之配对），冻结存档，评估链路不读 |

每个案例目录：`case.json`（元数据，`language` 字段选语言）+ `GT/`（唯一人工 GT：总览、graph、逐 Round 契约）+ `Input/`（叙事输入）+ `Initial/`（三难度各自的结构预置）+ `Round/`（逐 Round Data）+ `Presentation/`（外观配置）。

## Player/ — 表现层资产

| 目录 | 功能 |
|---|---|
| `Player/Godot/Library/Assets/` | 资产库（objects/terrain/icons 下的 JSON+SVG），案例 `asset_path` 的解析源 |
| `Player/Godot/assets/` | 贴图（PNG） |
| `Player/Godot/scripts/` | 渲染器脚本（.gd），与 shaders 一起被指纹进每个 Run |
| `Player/Godot/shaders/` | 渲染器着色器（.gdshader） |

这些不是 demo 附属品：`world/presentation.py` 在 Run 初始化时直接读取并冻结它们，缺失会导致建 Run 失败。
