# benchmark/ — two evaluation tracks

English | [中文](./README_zh.md)

This directory is the benchmark itself, split into two independent tracks:

```text
benchmark/
├── common/                  shared by both tracks
│   ├── config/              api_request.json, environment.yml, requirements-runner.txt
│   └── deploy/              under-test container assets: paos/ (PhyAgentOS, both modes), dsh/ (shared)
├── maintenance_track/       world-maintenance track
│   ├── authoring/ runtime/ world/ evaluation/    trunk implementation, subpackages by function
│   ├── common.py            basics shared across subpackages
│   ├── Cases/               en/ 31 English format v3 cases + zh/ 31 Chinese originals (_zh)
│   ├── Player/Godot/        presentation asset library and renderer sources (hashed into each Run)
│   └── batches/             batch entries: engine.sh + paos-run.sh / dsh-run.sh + task files
└── deduction_track/         world-model deduction track
    ├── core/                              kernel: engine / grammar / predict (case-independent)
    ├── scoring/                           readings and audit: m1 m2 evaluate audit probe counterfactual whatif
    ├── cases/                             modules/<case>.py six case modules + data/<id/> master docs (Chinese, audit-bound) with English translations
    ├── agents/                            paos_agent.py + harness_prepare.py container adaptation and prepare
    ├── drivers/
    └── batches/               batch entries: engine.sh + paos-run.sh / dsh-run.sh + task files
```

The two tracks share only `common/` (config and container assets); neither
imports the other's code. Run artifacts always go to `run/` (see
[run/README.md](../run/README.md)).

Models and limits come from `benchmark/common/config/api_request.json` (one
self-contained section per harness); keys travel via environment variables
only. Use after `conda activate worldagent`; the first time requires
`python -m pip install -r benchmark/common/config/requirements-runner.txt`,
with Docker running.

PAOS optional reasoning effort: add `"reasoning_effort": "high"` inside the
`paos` section of `api_request.json` (a sibling of `model` and `limits`), then
start a **new batch**; both tracks pass it into the container. Omitting it or
JSON `null` keeps the old behavior and passes nothing explicit; the string
`"none"` is an explicit value. The effort is decided by the provider/model.
`--resume` reads the batch's frozen config and does not apply new repo-side
values. The per-prepare `--reasoning-effort` flag is not a batch-script flag.
A batch freezes the config at start; to change the effort, start a new batch.

**Checklist before a real run**: conda env (with runner deps) ✓ → Docker
running ✓ → `export API_KEY=...` (field name per `api_key_env` in
`api_request.json`) → run commands from the **repository root**.

## World-maintenance track (31 cases)

```bash
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_test.json   # single-case end-to-end smoke (Chen_003 easy)
benchmark/maintenance_track/batches/paos-run.sh --dry-run                       # default 27 quick tasks, dry-run validation
benchmark/maintenance_track/batches/paos-run.sh                                 # paos under test, 27 quick tasks
benchmark/maintenance_track/batches/dsh-run.sh                                  # dsh under test, 27 quick tasks
benchmark/maintenance_track/batches/paos-run.sh benchmark/maintenance_track/batches/task_full.json    # explicit task file (93-task full set)
benchmark/maintenance_track/batches/dsh-run.sh --resume run/maintenance/<batch>      # resume; completed Runs retry evaluation only
```

Task files: `task_test.json` (single case Chen_003 easy, end-to-end
connectivity test), `task_quickeval27.json` (default, 9 cases × 3
difficulties), `task_full.json` (31 cases × 3 difficulties). Edit case
selection as needed. The engine is `batches/engine.sh` (paos/dsh injected via
`WORLDAGENT_BATCH_HARNESS` by the wrapper scripts); `cases_root`,
`output_root` and `api_config` in a task file resolve relative to **the task
file's directory**. Each batch produces status.json / Logs / per-Run
directories with score.json.

Single-Run and debugging entries are in the repo-root
[README.md](../README.md):

```bash
python3 -B -m benchmark.maintenance_track.runtime.paos_runtime \
  benchmark/maintenance_track/Cases/en/Chen_003 run/model_trial extreme \
  --config benchmark/common/config/api_request.json \
  --image worldagent-paos:local --paos-version <version> --paos-commit <commit>
```

## World-model deduction track (6 cases)

```bash
benchmark/deduction_track/batches/paos-run.sh benchmark/deduction_track/batches/task_test.json   # single-case smoke (orbit open m2 × 5 folds)
# dsh-run.sh is the same entry (the protocol axis applies equally); session observation runs only accept paos (dsh sessions live on tmpfs)
benchmark/deduction_track/batches/paos-run.sh benchmark/deduction_track/batches/task_open_m2.json  # 6 cases × open × M2 × 5 folds = 30 episodes
benchmark/deduction_track/batches/paos-run.sh --dry-run                        # default task_full.json: 2×2×6 cases = 24 tasks dry-run
benchmark/deduction_track/batches/paos-run.sh                                  # full matrix 24 tasks × 5 folds = 120 episodes
benchmark/deduction_track/batches/paos-run.sh --folds 3 --concurrency 2        # flags override this run only
benchmark/deduction_track/batches/paos-run.sh --resume run/deduction/<batch>      # fill in: rerun only episodes missing report.json
```

`--resume`: task scope and config follow **the batch's frozen content** (new
batches carry `batch.json`; old batches are rebuilt by scanning the
directory); episodes missing `report.json` rerun and leftover directories are
renamed `*.stale-<stamp>` as evidence (`transcript.jsonl` is append-only and
cannot mix two episodes); when done, `summary.json` is recomputed over all
episodes and a `resume_<stamp>.json` audit is written; concurrency follows the
task file (`--concurrency` / `--port-start` can override); run `--dry-run`
first to preview the fill-in list.

Task files: `task_test.json` (single case orbit open m2, end-to-end smoke),
`task_open_m2.json` (6 cases × open × M2), `task_fill.json` (**fill-in only**:
the 2×2 matrix minus the already-run open×M2, i.e. naming×M2 +
open/naming×M1 = 18 tasks × 5 folds = 90 episodes), `task_full.json` (default,
**full 2×2 matrix**: {open, naming} × {M1, M2} × 6 cases). Same style as Mode
A: **all defaults live in the task file** (`output_root`, `api_config`,
`concurrency{max_active,port_start}`,
`episode{folds,max_steps,server_startup_timeout_seconds}`,
`tasks[{case,mode,protocol?}]` — protocol defaults to m2; m1 pure deduction /
m2 closed loop), CLI flags override for this run.

Each episode = prepare container files (`--protocol` decides the workspace
protocol text and paos's `DEDUCTION_PROTOCOL`) → start the m{1,2}_mcp_server
(dedicated port) → the container finishes → stop the service, scheduled
concurrently from a port pool (default 10 concurrent, ports 8020–8029; cap
10). The summary is **grouped by task** (case × information regime ×
protocol) computing mean/variance over n folds — m2 tasks use interval /
lookahead / cf field_f1 and coverage, m1 tasks use field_f1 / fired_f1 and
outcome id/time hit rates — plus an overall overview, written to
`<output_root>/batch_<stamp>/summary.json`.


## Quick reference

- **A batch freezes at start**: both engines copy the keyless config into the
  batch directory (`<batch>/api_config.json`) when the batch is created, and
  all later prepare/evaluation uses that frozen copy; changing the repo's
  `api_request.json` while running or resuming affects **new batches** only.
  Three things are not frozen: the API key **value** (each subprocess reads it
  live from the environment; a mid-run `export` affects later episodes), the
  Docker image **contents** (resolved by tag; rebuilding the same tag mid-run
  affects later episodes), and variables already `export`ed in your shell;
- Switching models: edit the matching section of
  `benchmark/common/config/api_request.json` (or use a prepare flag once);
  generated batches are unaffected;
- Provenance: the world-maintenance track at
  `run/maintenance/<batch>/<run>/PAOS|Harness/runtime.json`, the deduction track
  in the host-side `report.json` meta;
- Output roots: the world-maintenance track writes
  `run/maintenance/{quickeval,quickeval27,full}`, the deduction track writes
  `run/deduction/{test,full}` (batch prefix `batch_`).
