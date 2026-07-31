#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

if [ -f .env ]; then
  set -o allexport
  source .env
  set +o allexport
fi

if [ -z "${CLOUDFLARE_TUNNEL_TOKEN:-}" ]; then
  echo "CLOUDFLARE_TUNNEL_TOKEN is not set. Copy .env.example to .env and fill it in." >&2
  exit 1
fi

docker run \
  -d \
  --name captain-cloudflare-tunnel \
  --network captain-overlay-network \
  --restart unless-stopped \
  cloudflare/cloudflared:latest tunnel --no-autoupdate run \
  --token "${CLOUDFLARE_TUNNEL_TOKEN}"
