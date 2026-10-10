# deduction_track/ — world-model deduction track file guide

This directory holds the full implementation and content of the world-model deduction track: the agent under test receives an initially opaque worldview and must answer questions about its hidden state. Two protocols: M1 pure deduction (no feedback; predict the zero-intervention evolution segment by segment) and M2 closed loop (act while submitting interval predictions, lookahead and counterfactuals). Information comes in two regimes, open and naming. All scoring is settled deterministically against the engine itself (the canon run is the GT) — no LLM judge is involved. How to run it: [benchmark/README.md](../README.md).

```text
deduction_track/
├── core/            deterministic kernel (engine, action grammar, prediction scoring), case-independent
├── scoring/         readings and audit (M1/M2 scoring, probes, counterfactuals, audit hashing)
├── cases/           case modules (machine transcriptions of the master documents) and the documents themselves
├── agents/          in-container agent adapter and per-episode preparation
├── drivers/         host-side drivers, worldview materials and MCP services
└── batches/         batch entry points and task files
```

## Data flow

```text
batches/paos-run.sh → engine.sh: freezes api_config and batch.json
  → agents/harness_prepare: generates compose (project=deduction-<case>-<run-id>),
    the workspace and the protocol text (env DEDUCTION_PROTOCOL selects m1/m2)
  → m{1,2}_mcp_server (port pool 8020–8029) ↔ agent container (deduction_agent.py)
  → M1: feedback-free segment-by-segment (48-unit) prediction of the canon evolution;
    M2: per-step decisions + interval/lookahead/counterfactual readings
  → core/engine settles every step deterministically; scoring checks against the engine GT (no LLM judge)
  → fold_N/orbit_open_m1_host/report.json → summary.json (per-task mean/variance)
```

## core/ — deterministic kernel

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `engine.py` | The case-independent v3 kernel: unit clock and decision-point settlement loop, journeys (BFS over the case terrain), timed activities, followers, interruptions, operation logging, cloning, agent action settlement |
| `grammar.py` | A bounded compositional grammar for the open action language (generic): the verb surface is case data — `case.VERBS` provides templates and slots |
| `predict.py` | Prediction scoring (P3): canonical field export (scalars → `world.*`, actor/cell fields → `actors.*`/`cells.*`), interval diff, oracle, field/fired F1 |

## scoring/ — readings and audit

| File | Function |
|---|---|
| `__init__.py` | package marker |
| `m1.py` | M1 pure-deduction evaluation: feedback-free segment-by-segment prediction of the canon (zero-intervention) evolution; the GT is the engine's own canon run, reusing predict.py's field/fired F1 |
| `m2.py` | M2 closed-loop evaluation: acting plus three mandatory deduction readings (interval prediction, 48-unit lookahead, counterfactuals), scored per decision point |
| `evaluate.py` | The evaluation pipeline: one run → a layered report (B1 correctness, the prediction main metric, B2 maintenance lines with omission-cost); no total score |
| `audit.py` | Audit assembly: witness and writer checks are case hooks; this module owns the verdict, outcome totality, audit hash binding and method-label discipline (proven / best-known / bounded / code-inspection / not-searched) |
| `probe.py` | Discrimination probe: wait (canon) vs a random-legal agent; action legality is adjudicated by the engine on the spot |
| `counterfactual.py` | Counterfactuals and plan-conditioned lookahead: the only mechanically answerable form = intervention at decision point s plus the agent's actual subsequent actions |
| `whatif.py` | Pre-submit what-if preview for M2: test-runs a candidate command on a cloned engine up to the next decision point |

## cases/ — case modules and master documents

| Path | Function |
|---|---|
| `modules/<case>.py` (×6) | Case module = machine transcription of the master document plus its behavior: declares VERBS, NPC/monster selectors, witness and writer check hooks, and `audit_hash_files()` (binding the module itself and the master document) |
| `data/<id>/case_<id>.md` | Chinese master document, the sole GT source, bound by the audit hash; must not be modified |
| `data/<id>/case_<id>_en.md` | English translation of the master document (for reading only; the Chinese original governs on divergence) |

The six cases: maplebrook_eve (outbreak eve), orbit_leak (oxygen line rupture), manor_night (murder on a snowy night), siege_wall (six days under siege), spy_wire (the underground wire), ashspring_chip (the water-purification chip).

## agents/ — in-container side under test

| File | Function |
|---|---|
| `paos_agent.py` | The deduction-track in-container adapter: selects m1/m2 behavior via `DEDUCTION_PROTOCOL` and interacts with the host-side services over MCP; installed by the Dockerfile as `/opt/worldagent/deduction_agent.py` |
| `harness_prepare.py` | Per-episode preparation: generates compose (read-only root filesystem), the workspace and the protocol text, and produces runtime provenance |

## drivers/ — host-side drivers and MCP services

| File | Function |
|---|---|
| `worldview.py` | Worldview dispatch: the `CASE` environment variable selects the module; the open/naming material bundles are assembled here |
| `worldview_<case>.py` (×6) | Per-case material texts: background, map description, rules prose, goals, action table, naming notes |
| `m1_drive.py` / `m2_drive.py` | Local drivers (running the kernel directly); in m2 the agent writes `step_<i>.json` step by step |
| `m1_mcp_server.py` / `m2_mcp_server.py` | MCP services for batch runs (one dedicated port per episode), the sole interaction surface for the in-container agent |
| `m2_api.py` | An M2 runner driven directly by an OpenAI-compatible chat API (for local debugging) |

## batches/ — batch entry points

| File | Function |
|---|---|
| `engine.sh` | The batch engine (embedded Python): task × information-regime × protocol scheduling, concurrency (port pool), invoking prepare + MCP services + containers, deterministic scoring into report.json, per-task summary.json aggregation; `--resume` reruns only episodes missing report.json. Default task set `task_full.json` |
| `paos-run.sh` | paos batch entry: injects `WORLDAGENT_BATCH_HARNESS=paos` and calls engine.sh |
| `dsh-run.sh` | dsh batch entry: same as above |
| `task_test.json` | Single-case smoke: orbit × open × m2 × 5 folds |
| `task_test_m1.json` | Single-case smoke: orbit × open × m1 × 5 folds |
| `task_open_m2.json` | 6 cases × open × m2 |
| `task_fill.json` | The 18 tasks of the full 2×2 matrix other than open×m2 |
| `task_full.json` | Full matrix: {open, naming} × {m1, m2} × 6 cases = 24 tasks |
