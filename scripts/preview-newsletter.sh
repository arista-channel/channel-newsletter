#!/usr/bin/env bash
# Preview the newsletter edition set in mkdocs.dev.yml (docs_dir).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -d .venv ]]; then
  echo "Creating virtual environment..."
  uv venv .venv
  uv pip install -r requirements.txt
fi

PORT="${1:-8001}"
EDITION="$(grep '^docs_dir:' mkdocs.dev.yml | awk '{print $2}')"

echo ""
echo "Starting preview for ${EDITION}..."
echo "  Front page: http://127.0.0.1:${PORT}/"
echo "  Online team preview (after deploy): https://arista-channel.github.io/channel-newsletter/dev/"
echo "  Deploy online: bash scripts/deploy-preview.sh  (or push to content/* branch)"
echo "  Stop with Ctrl+C"
echo ""

exec .venv/bin/mkdocs serve -f mkdocs.dev.yml -a "127.0.0.1:${PORT}"
