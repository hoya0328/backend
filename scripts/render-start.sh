#!/usr/bin/env bash
# Render start: AI stays private on localhost; only the backend listens on Render's $PORT.
set -euo pipefail
backend=$(cd "$(dirname "$0")/.." && pwd)
ai=${CARAVAN_AI_DIR:-"$backend/vendor-ai"}
python=${CARAVAN_PYTHON:-python}
export AI_BASE_URL=http://127.0.0.1:8001
export AI_INTERNAL_KEY=${AI_INTERNAL_KEY:?set AI_INTERNAL_KEY}
(cd "$ai" && exec "$python" -m uvicorn main:app --host 127.0.0.1 --port 8001) &
for _ in {1..30}; do
    curl -fs --max-time 1 http://127.0.0.1:8001/health >/dev/null && break
    sleep 1
done
cd "$backend"
exec "$python" -m uvicorn main:app --host 0.0.0.0 --port "${PORT:-8080}"
