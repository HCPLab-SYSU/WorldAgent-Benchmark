#!/usr/bin/env bash
# Mode-A paos batch entry: 27 quick tasks by default; a task file can be passed explicitly
# Usage: ./paos-run.sh [task.json] [--dry-run|--resume ...]
# Model and limits come from the paos section of benchmark/common/config/api_request.json at the repo root.
set -euo pipefail
here="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
task="${1:-}"
if [[ -n "$task" && "$task" != -* ]]; then shift; else task="$here/task_quickeval27.json"; fi
export WORLDAGENT_BATCH_HARNESS=paos
exec "$here/engine.sh" "$task" "$@"
