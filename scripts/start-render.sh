#!/usr/bin/env bash
# Keep the runtime heap under the 512 MB free instance limit.
export NODE_OPTIONS="${NODE_OPTIONS:---max-old-space-size=400}"
# One Render web service, two processes: the built-in demo gateway (agents) and
# the Hermes3D app server (Next + same-origin gateway proxy).
set -euo pipefail
node server/demo-gateway-adapter.js &
GW_PID=$!
trap 'kill "$GW_PID" 2>/dev/null || true' EXIT INT TERM
sleep 1
exec node server/index.js
