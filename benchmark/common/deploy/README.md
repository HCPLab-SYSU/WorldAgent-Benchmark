# Agent-under-test containers and the neutral contract

Each agent harness under `benchmark/common/deploy/` gets one directory holding
a Dockerfile, the container entrypoint and profile templates; this README keeps
the **neutral contract** shared by all harnesses.
`benchmark.maintenance_track.runtime.harness_runtime` parameterizes them at prepare time into
credential-free run files for one Run. The world semantics on the tested side
(tool surface, instruction text, Runner protocol) are harness-independent and
come entirely from the Runner MCP service and the generated `AGENTS.md`.

## Layout

```
benchmark/common/deploy/
├── README.md             # this contract
├── dsh/                  # Dockerfile + agent_entrypoint.sh + profile/
└── paos/                 # one PAOS image for both tracks: shared trunk (paos_adapter_core.py)
                         # + Mode-A adapter (benchmark_agent.py, default entrypoint)
                         # + deduction adapter (installed as deduction_agent.py, selected by the
                         #   Mode-B compose entrypoint override)
```

Both satisfy the same contract.

## Container contract (any harness must satisfy this)

**Required:**

1. Interact with the world only through the Runner's streamable-HTTP MCP
   endpoint, carrying the per-Run Bearer token (injected via the
   `WORLDAGENT_RUNNER_TOKEN` environment variable, never written to disk);
2. Start from `mcp_worldagent_help` and drive the Run via `get_context` until
   `status: complete`;
3. Read the workspace `AGENTS.md` (same text as the PAOS reference container)
   as the instruction surface;
4. Model API keys enter the container through the environment variable named
   by `agent.api_key_env` in `benchmark/common/config/api_request.json`; no generated file
   (profile, patch, compose, runtime.json) may contain a key value;
5. Containers run with a `read_only` root filesystem, `cap_drop: ALL` and
   `no-new-privileges`; the only writable volume is `/agent-workspace`, and
   `/tmp` is a noexec tmpfs.

**Forbidden:**

1. Mounting `benchmark/maintenance_track/Cases/en/`, `GT/`, Run Data, evaluation
   artifacts or the Docker socket;
2. Bypassing the Runner to read or write Run files or to reach the Evaluator;
3. Writing the Runner token or model keys into any persisted file;
4. Relying on host user directories (`~/.dsh`, `~/.paos` and other personal
   configs never enter the execution chain).

**Bookkeeping:** each harness should keep its own token usage/session records
inside the workspace (dsh: session records under `Workspace/.dsh`; PAOS:
`Workspace/usage.json`) for post-run audit; usage never scores.

## Adding a harness

1. Create `benchmark/common/deploy/<name>/` with a Dockerfile, an entrypoint
   and the templates it needs;
2. Add the matching prepare branch in
   `benchmark/maintenance_track/runtime/harness_runtime.py` (reusing `_ensure_run`,
   `_effective_limits` and the compose/runtime.json generation patterns);
3. Self-check against the contract above item by item, then verify with one
   full Run.
