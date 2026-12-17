#!/usr/bin/env bash
# Run the Musineer backend on this Mac and expose it publicly via localhost.run,
# for the Netlify frontend at https://musineer.netlify.app. Ctrl+C stops both.
set -euo pipefail
cd "$(dirname "$0")/.."

ALLOWED_ORIGINS="${ALLOWED_ORIGINS:-https://musineer.netlify.app}" \
  .venv/bin/uvicorn backend.main:app --host 127.0.0.1 --port 8000 &
UVICORN_PID=$!
trap 'kill $UVICORN_PID 2>/dev/null' EXIT

echo "Starting tunnel. When the https://....lhr.life URL appears, open:"
echo "  https://musineer.netlify.app/?api=<that URL>"
ssh -o StrictHostKeyChecking=accept-new -o ServerAliveInterval=30 \
  -R 80:127.0.0.1:8000 nokey@localhost.run
