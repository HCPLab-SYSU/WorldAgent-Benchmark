#!/usr/bin/env bash
# Mode-B dsh under-test batch entry: tasks x n folds concurrent + per-task mean/variance summary.
# Usage: ./dsh-run.sh [task.json] [flags...]   Default task_full.json
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
task="${1:-}"
if [[ -n "$task" && "$task" != -* ]]; then shift; else task="$here/task_full.json"; fi
export WORLDAGENT_BATCH_HARNESS=dsh
exec "$here/engine.sh" "$task" "$@"
