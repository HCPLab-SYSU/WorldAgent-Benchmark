<div align="center">

# WorldAgent-Benchmark

**Can an agent keep a world running?**

A benchmark that measures how well an agent maintains and reasons about a persistent, structured world.

<p align="center">
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=en"><img alt="WorldAgent website" src="https://img.shields.io/badge/WorldAgent-Website-214C74"></a>
  <a href="https://arxiv.org/abs/2609.32692v2"><img alt="WorldAgent paper" src="https://img.shields.io/badge/arXiv-2609.32692-B31B1B"></a>
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=en"><img alt="Mist Harbor in 3D" src="https://img.shields.io/badge/Mist_Harbor-Web_3D-137B7C"></a>
  <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/"><img alt="Investigate Ebony Manor in your browser" src="https://img.shields.io/badge/Ebony_Manor-Web_puzzle-88542F"></a>
  <a href="https://www.python.org/"><img alt="Python 3.11+" src="https://img.shields.io/badge/Python-3.11%2B-blue"></a>
  <a href="https://www.docker.com/"><img alt="Docker" src="https://img.shields.io/badge/Docker-required-2496ED"></a>
</p>

English | [中文](./README_zh.md)

</div>

## 🎬 Interactive demos

Follow a rescue through two lock gates, or check a witness’s account against the hall clock. Both demos open in English and let you switch to Chinese. No model key is required.

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/mist-harbor/?lang=en"><img width="100%" src="cases/media/harbor-5.webp" alt="The rescue boat at the outer gate"></a>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/mist-harbor/?lang=en">Mist Harbor</a></strong>　<code>Ark_003</code></p>
      <p>The boat has cleared the lock. Did the hospital get the message? Follow the crossing from the deck, the radio station or the shore.</p>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=en">Watch in 3D</a></strong> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=en&amp;mode=walk">Walk</a> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/demos/mist-harbor/?lang=en&amp;mode=read">Read</a> · <a href="./demos/mist-harbor/">Source</a></p>
    </td>
    <td width="50%" valign="top">
      <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/"><img width="100%" src="cases/media/approach.jpg" alt="Ebony Manor from the snowy courtyard"></a>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/">Ebony Manor</a></strong>　<code>manor_night</code></p>
      <p>Did the switchboard light come on before five? Compare the pianist’s notes with two radio time signals, then replay the events in the miniature hall.</p>
      <p><strong><a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/">Investigate online</a></strong> · <a href="https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/#download">Windows x64</a> · <a href="./demos/ebony-manor/">Source</a></p>
    </td>
  </tr>
</table>

## 🌍 Overview

The agent never touches the world data directly: it interacts through a small MCP tool interface, every write is validated by an engine, and finished runs are scored against ground truth shipped with each case.

- **World maintenance** — 31 cases: keep a novel-style scenario alive as queryable, evolvable, replayable world data over multiple rounds.
- **World-model deduction** — 6 cases: probe an initially opaque world and answer questions about its hidden state.

<p align="center">
  <img src="assets/overview.png" alt="WorldAgent-Benchmark: Track A (world maintenance) and Track B (world-model deduction)" width="95%">
</p>

> This repository contains 31 World Maintenance cases and 6 World-Model Deduction cases. The research site describes a separate manuscript protocol with 42 Reconstruction and 6 Deduction cases. The demos illustrate existing cases and do not change the scores below.

---

## 📑 Contents

- [Interactive demos](#-interactive-demos)
- [TODO](#-todo)
- [Install](#-install)
- [Quick start](#-quick-start)
- [Scoring](#-scoring)
- [Cases](#-cases)
- [Results](#-results)
- [Batch evaluation](#-batch-evaluation)
- [Repository layout](#-repository-layout)
- [Debugging without an agent](#-debugging-without-an-agent)
- [Citation](#-citation)

---

## 📋 TODO

- [x] Benchmark cases and evaluation scripts (this release)
- [x] [Mist Harbor](./demos/mist-harbor/) with a four-chapter replay, walking mode and reader
- [x] [Ebony Manor](https://hcplab-sysu.github.io/WorldAgent-Benchmark/cases/ebony-manor/) with a browser puzzle and a [Windows game](./demos/ebony-manor/) featuring a bilingual story and an eight-chapter detective campaign in Chinese
- [x] [Research site and Pages build](./SITE.md)
- [ ] Development interfaces

---

## 📦 Install

The commands below run the benchmark from the repository root in Bash on Linux or WSL. Use Python 3.11+ and Docker with Compose v2. Agent runs and model-based judging require API access and may incur charges.

```bash
python3.11 -m venv .venv-runner
source .venv-runner/bin/activate
.venv-runner/bin/pip install -r benchmark/common/config/requirements-runner.txt
```

The reference PAOS agent is built on top of
[PhyAgentOS-core](https://github.com/PhyAgentOS/PhyAgentOS-core). Build both
images (once per experiment batch):

```bash
git clone https://github.com/PhyAgentOS/PhyAgentOS-core
docker build -t worldagent-paos-base:local ./PhyAgentOS-core
docker build \
  -f benchmark/common/deploy/paos/Dockerfile \
  --build-arg PAOS_BASE_IMAGE=worldagent-paos-base:local \
  -t worldagent-paos:local .
```

The reference DSH agent installs the
[`@deepseek-ai/dsh`](https://www.npmjs.com/package/@deepseek-ai/dsh) npm
package; the version is pinned in `benchmark/common/deploy/dsh/Dockerfile`
(build command in that file's header).

For World Maintenance scoring, also install Node.js and the configured `dsh` executable on the host running the evaluator. Check `dsh --version` there.

> Model endpoints and limits live in `benchmark/common/config/api_request.json`.
> The file stores environment variable names only (`api_key_env`), never keys.

---

## 🚀 Quick start

Run one case end to end (world-maintenance track, PAOS agent in Docker). All commands run from the repository root.

Validate the Mist Harbor case locally before starting an agent. This checks the four rounds without contacting a model.

```bash
python3 -B -m benchmark.maintenance_track.authoring.case_validator \
  benchmark/maintenance_track/Cases/en/Ark_003
```

For the single run below, set `paos.version` and `paos.commit` in `api_request.json` to match the image you built. The example uses the baseline case `Chen_003`.

### 1. Initialize a run

Freezes the case's presentation assets and generates the run's config, compose file and workspace:

```bash
python3 -B -m benchmark.maintenance_track.runtime.paos_runtime \
  benchmark/maintenance_track/Cases/en/Chen_003 run/demo easy \
  --config benchmark/common/config/api_request.json \
  --image worldagent-paos:local
```

### 2. Start the runner

The MCP service — the agent's only connection to the benchmark:

```bash
export WORLDAGENT_RUNNER_TOKEN="<random token>"
.venv-runner/bin/python -B -m benchmark.maintenance_track.runtime.runner_service \
  benchmark/maintenance_track/Cases/en/Chen_003 run/demo easy \
  --host 0.0.0.0 --port 8000
```

### 3. Start the agent container

Second terminal, same token:

```bash
export WORLDAGENT_RUNNER_TOKEN="<same token>"
export API_KEY="<your key>"       # name: api_key_env of the paos section
docker compose -f run/demo/PAOS/compose.yaml \
  up --abort-on-container-exit --exit-code-from paos
```

> The runner exposes seven tools to the agent: `help`, `get_context`, `read_data`,
> `construct`, `commit_step`, `simulate_step`, `end_round`. It never calls a model.

---

## 🏆 Scoring

```bash
export API_KEY="<your key>"     # name: api_key_env of the evaluator section
python3 -B -m benchmark.maintenance_track.evaluation.evaluator run/demo \
  --config benchmark/common/config/api_request.json
```

Results are written to `run/demo/Evaluation/` and `run/demo/score.json`. Two scores are reported per round and never blended into a total:

| Score                 | Measures                                                    | Decided by                |
| :-------------------- | :---------------------------------------------------------- | :------------------------ |
| `completion_score`    | required events, constructed objects and rules, global goals | LLM judge + program audit |
| `relation_score`      | event order and relation constraints                         | deterministic program     |

> The judge sees only the case ground truth, the round's frozen world snapshot and
> the operation log — never the agent's transcripts.

---

## 📚 Cases

| Track                 | Family | Cases                | Focus                                                          |
| :-------------------- | :----- | :------------------- | :------------------------------------------------------------- |
| world maintenance     | Chen   | `Chen_003`           | baseline                                                        |
| world maintenance     | Ark    | `Ark_001`–`Ark_007`  | stress test, medium scenarios                                   |
| world maintenance     | Myth   | `Myth_001`–`Myth_005`| logical reasoning, concurrent investigation                     |
| world maintenance     | Li     | `Li_001`–`Li_018`    | rescue, logistics, investigation, business, survival, manufacturing |
| world-model deduction | —      | 6 cases              | hidden-state prediction                                         |

Every maintenance case runs at three difficulties, which differ in how much structure the agent must build itself:

| Difficulty | Presets by round           | The agent must build |
| :--------- | :----------------------- | :------------------- |
| easy       | map, types, items, rules | —                    |
| hard       | map, types, items        | rules                |
| extreme    | map                      | types, items, rules  |

Each case ships in English (`Cases/en/`) and Chinese (`Cases/zh/`).

---

## 📊 Results

### Research site

[Compare the models](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=en#results) on the two tracks in [Table 2](https://arxiv.org/abs/2609.32692v2). Select any model to see the track average, overall average and available usage metrics. The [GPT-6.3-Astra · Codex](https://hcplab-sysu.github.io/WorldAgent-Benchmark/?lang=en&details=astra#astra) follow-up scored **61.32%** after offline rescoring with Reconstruction v2 and revised Deduction checks. The paper results retain their original scoring.

### Original benchmark release

The original benchmark release reports 840+ runs across both tracks for eight models. World-maintenance numbers average the three difficulties (completion / relation). World-model deduction numbers average the open and naming regimes: M1 (pure deduction) / M2 (closed-loop interval prediction) / lookahead / counterfactual.

| Model | Maintenance completion | Maintenance relation | Deduction M1 | Deduction M2 | Lookahead | Counterfactual |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| DeepSeek v4.1 Flash | 0.743 | 0.603 | 0.395 | 0.522 | 0.159 | 0.466 |
| Qwen-3.8 Flash | 0.743 | 0.660 | 0.315 | 0.414 | 0.145 | 0.423 |
| GLM 5.3 Flash | 0.752 | 0.607 | 0.392 | 0.494 | 0.143 | 0.323 |
| Kimi K3 | 0.709 | 0.546 | 0.377 | 0.543 | 0.148 | 0.593 |
| GLM 5.3 | 0.692 | 0.516 | 0.174 | 0.276 | 0.087 | 0.232 |
| GPT 5.6 Luna| 0.734 | 0.543 | 0.182 | 0.352 | 0.156 | 0.405 |
| Gemini 3.8 Flash | 0.704 | 0.512 | 0.238 | 0.547 | 0.225 | 0.397 |
| Qwen 3.8 Max | 0.813 | 0.738 | 0.414 | 0.589 | 0.169 | 0.474 |

Findings that reproduce across all models:

- Completion scores cluster (0.69–0.75, one model reaches 0.81), the separation shows up elsewhere: **causal-relation tracking** is the weakest component for every model and degrades monotonically with difficulty (extreme tier 0.23–0.55); each model has its own strengths (relation score, rule construction, counterfactuals); and **stability** differs (derailment 0/93 vs 8/93 runs).
- In the deduction track, naming-regime induction collapses (M1 as low as 0.03–0.11) while closed-loop feedback compensates (M2 recovers 66–90% of the gap); 48-unit lookahead stays below 0.25 for every model.
- Case difficulty is a property of the benchmark, not of a model: difficulty rankings correlate across models (world-maintenance r = 0.62–0.80, deduction closed loop r = 0.84–0.99, all significant).

---

## 🔁 Batch evaluation

Preview the plan with `--dry-run`. The maintenance task files specify `worldagent-paos:c74eb53`. Before using a local build, match the task file’s `paos.image`, `version` and `commit` to that build.

```bash
benchmark/maintenance_track/batches/paos-run.sh --dry-run
benchmark/deduction_track/batches/paos-run.sh --dry-run

# The following commands run real evaluations. Choose one.
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_test.json  # smoke: 1 case
benchmark/maintenance_track/batches/paos-run.sh    # quick set: 27 tasks
benchmark/deduction_track/batches/paos-run.sh      # deduction track: full matrix
```

Task files and flags: [benchmark/README.md](./benchmark/README.md).

---

## 📁 Repository layout

```text
index.html                   bilingual research site
cases/                       public case pages, stills and the interactive hall clock
demos/                       Mist Harbor (web) and Ebony Manor (Windows)
scripts/                     Pages build and local preview
benchmark/
├── common/                  config + container assets shared by both tracks
│   ├── config/              api_request.json, requirements-runner.txt
│   └── deploy/              Dockerfiles and adapters (paos, dsh)
├── maintenance_track/
│   ├── authoring/           case validator and reviewer
│   ├── runtime/             engine, runner MCP service, run init
│   ├── evaluation/          evaluator: LLM judge + settlement
│   ├── world/               presentation freeze and replay
│   ├── Cases/               the 31 cases (en/, zh/)
│   ├── Player/              presentation assets frozen into each Run
│   └── batches/             batch scripts and task files
└── deduction_track/
    ├── core/                engine and prediction kernel
    ├── scoring/             metrics and audit
    ├── cases/               the six cases
    ├── agents/              container adaptation
    └── batches/             batch scripts and task files
run/                         output for runs and batches (not tracked)
```

Per-track file guides: [world-maintenance](./benchmark/maintenance_track/README.md) · [world-model deduction](./benchmark/deduction_track/README.md) — batch guide: [benchmark/README.md](./benchmark/README.md) (中文：[世界维护线](./benchmark/maintenance_track/README_zh.md) · [世界模型演绎线](./benchmark/deduction_track/README_zh.md) · [批量指南](./benchmark/README_zh.md))

---

## 🔍 Debugging without an agent

```bash
# validate a case
python3 -B -m benchmark.maintenance_track.authoring.case_validator \
  benchmark/maintenance_track/Cases/en/Chen_003

# drive the engine directly
python3 -B -m benchmark.maintenance_track.runtime.engine create benchmark/maintenance_track/Cases/en/Chen_003 run/manual easy
printf '%s\n' '{"scope":"graph","mode":"list","id":null,"path":null,"query":null,"cursor":null,"limit":3}' > run/manual-query.json
python3 -B -m benchmark.maintenance_track.runtime.engine query run/manual run/manual-query.json
```

The query lists the first three map records. In a full run, use `apply` for operations including `round_end`. Use `next-round` between rounds, then call `finish` once all rounds have closed.

---

## 📖 Citation

For the Reconstruction and Deduction protocols presented on the website, cite the [WorldAgent paper](https://arxiv.org/abs/2609.32692v2).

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

For the World Maintenance and World-Model Deduction software in this repository, use the original repository entry below.

```bibtex
@misc{worldagent2026,
  title  = {World Agent: Can Language Models Keep a World Running?},
  author = {WorldAgent-Benchmark Team},
  year   = {2026},
  url    = {https://github.com/HCPLab-SYSU/WorldAgent-Benchmark}
}
```
