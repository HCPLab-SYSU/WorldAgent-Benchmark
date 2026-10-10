#!/usr/bin/env bash
# Mode-B paos under-test batch entry: tasks x n folds concurrent + per-task mean/variance summary.
# Usage: ./paos-run.sh [task.json] [flags...]   Default task_full.json
# Image worldagent-paos:local is built by benchmark/common/deploy/paos/Dockerfile (the deduction track selects deduction_agent.py via the compose entrypoint override).
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
task="${1:-}"
if [[ -n "$task" && "$task" != -* ]]; then shift; else task="$here/task_full.json"; fi
export WORLDAGENT_BATCH_HARNESS=paos
exec "$here/engine.sh" "$task" "$@"
