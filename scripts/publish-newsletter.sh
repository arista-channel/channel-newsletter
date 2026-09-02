#!/usr/bin/env bash
# Publish the edition in mkdocs.yml to GitHub Pages as /latest/ (keeps prior versions archived).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -d .venv ]]; then
  echo "Creating virtual environment..."
  uv venv .venv
  uv pip install -r requirements.txt
fi

export PATH="${ROOT}/.venv/bin:${PATH}"

EDITION="$(grep '^docs_dir:' mkdocs.yml | awk '{print $2}' | xargs basename)"

echo ""
echo "Archiving original article sources (local only)..."
mkdir -p .local-archive
if [[ -d docs/assets/original_articles ]] && [[ -n "$(ls -A docs/assets/original_articles 2>/dev/null)" ]]; then
  zip -r ".local-archive/${EDITION}-original-articles.zip" docs/assets/original_articles/ -x "*.DS_Store"
  find docs/assets/original_articles -mindepth 1 -delete
  echo "  Saved: .local-archive/${EDITION}-original-articles.zip"
else
  echo "  (no files in docs/assets/original_articles — skipping zip)"
fi

echo ""
echo "Building production site for content/${EDITION}..."
mkdocs build -f mkdocs.yml

echo ""
echo "Deploying to GitHub Pages (aliases: latest, ${EDITION})..."
echo "  Prior editions (2026.1, 2026.2, …) remain on gh-pages."
echo ""

mike deploy --push --config-file mkdocs.yml --update-aliases "${EDITION}" latest
mike set-default --push latest

echo ""
echo "Production newsletter is live at:"
echo "  https://arista-channel.github.io/channel-newsletter/latest/"
echo "  https://arista-channel.github.io/channel-newsletter/${EDITION}/"
echo ""
