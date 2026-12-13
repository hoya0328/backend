#!/usr/bin/env bash
# Render build: install deps and fetch the AI service next to the backend (one free instance runs both).
set -euo pipefail
cd "$(dirname "$0")/.."
AI_COMMIT=${AI_COMMIT:-5c2b2afd95a39949d71aaf55fd85fc51edf7885e}
rm -rf vendor-ai
git init -q vendor-ai
git -C vendor-ai fetch -q --depth 1 https://github.com/twin-caravan/ai.git "$AI_COMMIT"
git -C vendor-ai checkout -q FETCH_HEAD
python -m pip install -r requirements.txt -r vendor-ai/requirements.txt
