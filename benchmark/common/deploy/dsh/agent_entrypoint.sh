#!/bin/sh
# WorldAgent tested-agent container entrypoint (dsh harness).
#
# Contract (benchmark/common/deploy/README.md): connect to the Runner MCP endpoint
# with the per-Run bearer token and drive the Run until get_context reports
# status complete. Everything the agent may write lives under
# /agent-workspace; the mounted profile at /etc/worldagent-dsh stays
# read-only, and no secret is ever written to disk.
set -eu

: "${WORLDAGENT_RUNNER_TOKEN:?set WORLDAGENT_RUNNER_TOKEN}"

PROFILE_SOURCE=/etc/worldagent-dsh
PROFILE_NAME=worldagent-agent
WORKSPACE=/agent-workspace
export DSH_HOME="$WORKSPACE/.dsh"
export HOME=/tmp/dsh-home

mkdir -p "$HOME" "$DSH_HOME/profiles"
cp -r "$PROFILE_SOURCE" "$DSH_HOME/profiles/$PROFILE_NAME"

# The model API key arrives under the variable named by benchmark/common/config/api_request.json
# (agent.api_key_env); dsh reads it via the patch's apiKeyEnv binding.
# Runner URL is baked into the generated profile patch at prepare time.

# DSH's Cordis HMR service requires Node's internal-module access (see
# benchmark/maintenance_track/evaluation/dsh_adapter._executable_command), so boot via node directly
# instead of the bare global shim.
DSH_BIN=/usr/local/lib/node_modules/@deepseek-ai/dsh/lib/bin.js

cd "$WORKSPACE"
exec node --expose-internals "$DSH_BIN" \
    --profile "$PROFILE_NAME" \
    --patch "$PROFILE_SOURCE/model.patch.yml" \
    "$(cat TASK.txt)"
