# maintenance_track/ — world-maintenance track file guide

This directory holds the full implementation and content of the world-maintenance track: the agent under test maintains a continuous narrative Input into readable, evolvable, replayable explicit world state through the Runner's MCP tool interface, triggers world transactions round by round, and is scored by DSH semantic judgment plus deterministic program settlement. How to run it: [benchmark/README.md](../README.md).

```text
maintenance_track/
├── common.py            shared runtime primitives
├── authoring/           authoring-side tools (case validation, GT contract parsing)
├── runtime/             runtime trunk (Data, Engine, Runner, container preparation)
├── evaluation/          evaluation (DSH semantic judgment + deterministic settlement)
├── world/               presentation freezing and log replay
├── batches/             batch entry points and task files
├── Cases/               case library (en/ 31 English cases + zh/ 31 Chinese originals)
└── Player/              presentation asset library and renderer sources
```

## Data flow

```text
Cases/en/<case> → case_validator → batch engine creates the Run (copies Data, freezes Presentation)
  → Runner MCP service (seven tools) ↔ agent container under test (paos / dsh)
  → Engine: the sole Data writer, appends the Log, snapshots per Round
  → Evaluator: DSH per-Round semantic judgment + program settlement of temporal/causal/concurrency → score.json
```

## Root files

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `common.py` | Small shared runtime primitives (paths, hashing, atomic writes). Deliberately contains no case-compilation logic: the authored case files are the sole authority, and runtime code only reads, validates and executes |

## authoring/ — authoring-side tools

The evaluation path depends only on `case_validator` (the batch engine runs it on every case at start); the rest are authoring tools.

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `case_contract.py` | Reads per-Round evaluation contracts: mechanically converts the fixed Markdown tables in `GT/round_NNN.md` (event chains, probes, temporal/concurrency relations, construction permissions) into structured contracts for the Evaluator. The split GT directory is the sole manual GT source |
| `case_validator.py` | Read-only engineering validation of a case package: directory structure, JSON references, holder chains, per-Round assembly, Initial completeness for the three difficulties |
| `case_reviewer.py` | Authoring-side semi-automatic review beyond the validator (cross-Round consistency and other design-document checks). For authors, not used by evaluation |
| `yaml_subset.py` | A deliberately narrow YAML subset parser/writer, serving only the generation and read-back of the DSH pre-filled worksheet; not a GT source |

## runtime/ — runtime trunk

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `data.py` | The filesystem Data model: reading, indexing and structural validation of Graph/Type/Item/Logic/Log |
| `engine.py` | The mechanical executor: the sole Data writer. Checks formats, references, holders and transaction write conflicts; writes the append-only operation Log and per-Round snapshots; supports forward replay and snapshot-hash verification |
| `runner_service.py` | The MCP boundary between the external agent and the Engine: exposes exactly seven tools — `help`/`get_context`/`read_data`/`construct`/`commit_step`/`simulate_step`/`end_round` — handling interaction audit, budgets and Round advancement; calls no model and keeps no model context |
| `runtime_config.py` | Keyless model routing: reads provider/model/limits for each harness and the Evaluator from `benchmark/common/config/api_request.json`; keys are recorded as environment-variable names only, values never touch disk |
| `harness_runtime.py` | Generates per-Run files (compose, workspace, runtime.json) for containerized agents under test. `--harness paos` delegates to `paos_runtime`; `--harness dsh` takes the dsh branch (profile/patch generation) |
| `paos_runtime.py` | Per-Run preparation for the PAOS reference agent: injects the Runner URL/token, generates Docker Compose (read-only root filesystem, cap_drop ALL), produces the `Run/PAOS/` artifacts |

## evaluation/ — evaluation

A three-layer scoring model: DSH semantic judgment → worksheet structure/consistency validation → deterministic settlement.

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `evaluator.py` | The evaluation orchestrator: per Round, generates the manifest and pre-filled worksheet, calls the DSH semantic judgment, runs deterministic settlement, aggregates `completion_score` and `relation_score` into score.json |
| `dsh_adapter.py` | DSH subprocess adapter: launches DSH with the isolated WorldAgent Judge profile, cwd confined to a single Round-attempt workspace, with world evidence limited to that Round's frozen snapshot |
| `judge_tools.py` | Read-only help/verify tools provided to DSH (a stdio service): calls no model, submits no Engine operations, alters no answers, computes no scores |
| `workspace.py` | A Run-local workspace for one DSH evaluation attempt: the manifest exposes only that Round's frozen Snapshot Data and the operation-Log prefix |
| `ledger.py` | Deterministic worksheet consistency checks: event/trigger assignment, A→E Logic usage reconciled against the accepted Log; semantic macro-expansion records also live here |
| `schema.py` | Structural and reference validation of the pre-filled `worksheet.yaml`: the DSH-filled sheet must pass this layer before settlement |
| `settlement.py` | The deterministic settlement layer: program settlement of temporal, causal and concurrency relations; never calls a model |
| `prompts/evaluation_task.md` | Chinese task template for DSH semantic judgment (used for Chinese cases) |
| `prompts/evaluation_task_en.md` | English task template (used for English cases; selected by `case.json.language`) |
| `dsh_profile/` | DSH judge container profile templates: `cordis.yml` + `cordis.patch.yml` + `package.json` + `pnpm-workspace.yaml` |

## world/ — presentation and replay

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `presentation.py` | Presentation freezing and binding: validates asset-library references, freezes asset and renderer fingerprints into each Run, and double-verifies against the manifest and the current renderer. The presentation layer is non-authoritative appearance; it cannot change Data, replay facts or scores |
| `log_player.py` | Read-only replay and inspection of the Engine operation Log; the batch engine calls `log_player verify` on every Run |

## batches/ — batch entry points

| File | Function |
|---|---|
| `engine.sh` | The batch engine (embedded Python): task × difficulty scheduling, case-fingerprint freezing and tamper checks, concurrent invocation of `paos_runtime`/`harness_runtime` and the Evaluator, resume (`--resume`; completed Runs retry evaluation only), per-batch summary. Default task set `task_quickeval27.json` |
| `paos-run.sh` | paos batch entry: injects `WORLDAGENT_BATCH_HARNESS=paos` and calls engine.sh; 27 quick tasks by default |
| `dsh-run.sh` | dsh batch entry: injects `WORLDAGENT_BATCH_HARNESS=dsh` and calls engine.sh; same as above |
| `task_test.json` | Single-case smoke task (Chen_003 easy, end-to-end connectivity test) |
| `task_quickeval27.json` | Default task set: 9 cases × 3 difficulties = 27 tasks |
| `task_full.json` | Full task set: 31 cases × 3 difficulties = 93 tasks |

## Cases/ — case library

| Directory | Function |
|---|---|
| `en/` | 31 English format-v3 cases (Chen_003, Ark_001–007, Myth_001–005, Li_001–018); batch evaluation uses these |
| `zh/` | 31 Chinese originals (directory names carry the `_zh` suffix, paired case ids), frozen archive; the evaluation path does not read them |

Each case directory: `case.json` (metadata; the `language` field selects the language) + `GT/` (the sole manual GT: overview, graphs, per-Round contracts) + `Input/` (narrative inputs) + `Initial/` (per-difficulty structural presets) + `Round/` (per-Round Data) + `Presentation/` (appearance config).

## Player/ — presentation assets

| Directory | Function |
|---|---|
| `Player/Godot/Library/Assets/` | Asset library (JSON+SVG under objects/terrain/icons), the resolution source for case `asset_path` entries |
| `Player/Godot/assets/` | Textures (PNG) |
| `Player/Godot/scripts/` | Renderer scripts (.gd), fingerprinted into every Run together with the shaders |
| `Player/Godot/shaders/` | Renderer shaders (.gdshader) |

These are not demo decorations: `world/presentation.py` reads and freezes them at Run initialization; if they are missing, Run creation fails.
