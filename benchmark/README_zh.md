# benchmark/ — 两条评测线

[English](./README.md) | 中文

本目录就是基准本体，分成两条互相独立的线：

```text
benchmark/
├── common/                  两条线共享
│   ├── config/              api_request.json、environment.yml、requirements-runner.txt
│   └── deploy/              被测容器资产：paos/（PhyAgentOS，两条模式共用）、dsh/（共享）
├── maintenance_track/       世界维护线
│   ├── authoring/ runtime/ world/ evaluation/    主干实现，按功能分子包
│   ├── common.py            跨子包共享的基础件
│   ├── Cases/               en/ 31 个英文 format v3 案例 + zh/ 31 个中文原版（_zh）
│   ├── Player/Godot/        表现层素材库与渲染器源码（指纹哈希进每个 Run）
│   └── batches/             批量入口：engine.sh + paos-run.sh / dsh-run.sh + 任务文件
└── deduction_track/         世界模型演绎线
    ├── core/                              内核：engine / grammar / predict（与案例无关）
    ├── scoring/                           读数与审计：m1 m2 evaluate audit probe counterfactual whatif
    ├── cases/                             modules/<case>.py 六个案例模块 + data/<id>/ 母稿（中文，审计绑定）与英译副本
    ├── agents/                            paos_agent.py + harness_prepare.py 容器适配与准备
    ├── drivers/
    └── batches/               批量入口：engine.sh + paos-run.sh / dsh-run.sh + 任务文件
```

两条线只共享 `common/`（配置与容器资产），代码上互不引用。运行产物一律写到
`run/`（见 [run/README.md](../run/README.md)）。

模型与限额来自 `benchmark/common/config/api_request.json`（每个 harness 一个自
包含小节）；密钥只经环境变量传递。`conda activate worldagent` 后使用；首次
需要 `python -m pip install -r
benchmark/common/config/requirements-runner.txt`，并保持 Docker 运行。

PAOS 可选推理力度：在 `api_request.json` 的 `paos` 小节内（与 `model`、
`limits` 平级）加 `"reasoning_effort": "high"`，然后**新开一个批量**；两条线
都会把它传进容器。省略该键或写 JSON `null` 保持旧行为、不显式传参；字符串
`"none"` 是显式取值。力度最终由 provider/模型决定。`--resume` 读取批量冻结
的配置，不应用仓库侧的新值。prepare 单次的 `--reasoning-effort` 不是批量脚
本旗标。批量启动时冻结配置；要换推理力度，新开一个批量。

**正式跑之前的检查单**：conda 环境（含 runner 依赖）✓ → Docker 运行中 ✓ →
`export API_KEY=...`（字段名见 `api_request.json` 的 `api_key_env`）→
从**仓库根目录**执行命令。

## 世界维护线（31 案）

目录内逐文件功能说明见 [maintenance_track/README_zh.md](maintenance_track/README_zh.md)。

```bash
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_test.json   # 单案端到端冒烟（Chen_003 easy）
benchmark/maintenance_track/batches/paos-run.sh --dry-run                       # 默认 27 个快测任务，dry-run 校验
benchmark/maintenance_track/batches/paos-run.sh                                 # paos 被测，27 个快测任务
benchmark/maintenance_track/batches/dsh-run.sh                                  # dsh 被测，27 个快测任务
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_full.json    # 显式任务文件（93 任务全量）
benchmark/maintenance_track/batches/dsh-run.sh --resume run/maintenance/<batch>      # 断点续跑；已完成的 Run 只重试评测
```

任务文件：`task_test.json`（单案 Chen_003 easy，端到端连通性测试）、
`task_quickeval27.json`（默认，9 案 × 3 难度）、`task_full.json`（31 案 × 3
难度）。按需编辑案例选择。引擎是 `batches/engine.sh`（paos/dsh 由包装脚本经
`WORLDAGENT_BATCH_HARNESS` 注入）；任务文件里的 `cases_root`、`output_root`
和 `api_config` 相对**任务文件所在目录**解析。每个批量产出 status.json /
Logs / 逐 Run 目录（内含 score.json）。

单 Run 与调试入口见仓库根
[README.md](../README.md)：

```bash
python3 -B -m benchmark.maintenance_track.runtime.paos_runtime \
  benchmark/maintenance_track/Cases/en/Chen_003 run/model_trial extreme \
  --config benchmark/common/config/api_request.json \
  --image worldagent-paos:local --paos-version <version> --paos-commit <commit>
```

## 世界模型演绎线（6 案）

```bash
benchmark/deduction_track/batches/paos-run.sh benchmark/deduction_track/batches/task_test.json   # 单案冒烟（orbit open m2 × 5 折）
# dsh-run.sh 入口相同（协议轴同样适用）；session 观察跑只接受 paos（dsh 会话在 tmpfs 上）
benchmark/deduction_track/batches/paos-run.sh benchmark/deduction_track/batches/task_open_m2.json  # 6 案 × open × M2 × 5 折 = 30 局
benchmark/deduction_track/batches/paos-run.sh --dry-run                        # 默认 task_full.json：2×2×6 案 = 24 任务 dry-run
benchmark/deduction_track/batches/paos-run.sh                                  # 全矩阵 24 任务 × 5 折 = 120 局
benchmark/deduction_track/batches/paos-run.sh --folds 3 --concurrency 2        # 旗标仅覆盖本次运行
benchmark/deduction_track/batches/paos-run.sh --resume run/deduction/<batch>      # 补跑：只重跑缺 report.json 的局
```

`--resume`：任务范围与配置跟随**批量冻结的内容**（新批量带 `batch.json`；旧
批量按目录扫描重建）；缺 `report.json` 的局重跑，遗留目录改名为
`*.stale-<stamp>` 留证（`transcript.jsonl` 只追加，不能混两局）；完成后对全
部局重算 `summary.json` 并写 `resume_<stamp>.json` 审计；并发跟随任务文件
（`--concurrency` / `--port-start` 可覆盖）；先跑 `--dry-run` 预览补跑清单。

任务文件：`task_test.json`（单案 orbit open m2，端到端冒烟）、
`task_open_m2.json`（6 案 × open × M2）、`task_fill.json`（**只补跑**：2×2
矩阵去掉已跑的 open×M2，即 naming×M2 + open/naming×M1 = 18 任务 × 5 折 =
90 局）、`task_full.json`（默认，**全 2×2 矩阵**：{open, naming} × {M1,
M2} × 6 案）。与世界维护线同风格：**一切默认值都在任务文件里**
（`output_root`、`api_config`、`concurrency{max_active,port_start}`、
`episode{folds,max_steps,server_startup_timeout_seconds}`、
`tasks[{case,mode,protocol?}]`——protocol 默认 m2；m1 纯演绎 / m2 闭环），
CLI 旗标仅对本次运行生效。

每一局 = 准备容器文件（`--protocol` 决定工作区协议文本与 paos 的
`DEDUCTION_PROTOCOL`）→ 启动 m{1,2}_mcp_server（专用端口）→ 容器跑完 → 停服
务，从端口池并发调度（默认 10 并发，端口 8020–8029；上限 10）。汇总**按任
务分组**（案例 × 信息模式 × 协议）对 n 折计算均值/方差——m2 任务用
interval / lookahead / cf 的 field_f1 与 coverage，m1 任务用 field_f1 /
fired_f1 与结局 id/时刻命中率——另加总览，写到
`<output_root>/batch_<stamp>/summary.json`。


## 速查

- **批量一经启动即冻结**：两个引擎在批量创建时把无密钥配置复制进批量目录
  （`<batch>/api_config.json`），之后的 prepare/评测都用这份冻结副本；运行或
  续跑期间改仓库的 `api_request.json` 只影响**新批量**。三样东西不冻结：API
  密钥**值**（每个子进程从环境现读；跑批中途 `export` 会影响后续局）、
  Docker 镜像**内容**（按 tag 解析；跑批中途重建同名 tag 会影响后续局）、以
  及你 shell 里已经 `export` 的变量；
- 切换模型：编辑 `benchmark/common/config/api_request.json` 的对应小节（或
  用 prepare 旗标单次覆盖）；已生成的批量不受影响；
- 溯源：世界维护线在
  `run/maintenance/<batch>/<run>/PAOS|Harness/runtime.json`，演绎线在宿主侧
  `report.json` 的 meta；
- 输出根：世界维护线写 `run/maintenance/{quickeval,quickeval27,full}`，世界模型
  演绎线写 `run/deduction/{test,full}`（批量前缀 `batch_`）。
