#!/usr/bin/env bash
# Render build step: install deps and produce a production build with Turbopack
# (webpack OOMs on small instances).
set -euo pipefail
npm ci --no-audit --no-fund
if [ -n "${RENDER_EXTERNAL_HOSTNAME:-}" ]; then
  export NEXT_PUBLIC_GATEWAY_URL="wss://${RENDER_EXTERNAL_HOSTNAME}/api/gateway/ws"
  echo "gateway url baked: ${NEXT_PUBLIC_GATEWAY_URL}"
else
  echo "no RENDER_EXTERNAL_HOSTNAME - client will use the same-origin proxy fallback"
fi
export NEXT_TELEMETRY_DISABLED=1
npx next build --turbopack
