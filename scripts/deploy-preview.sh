#!/usr/bin/env bash
# Deploy mkdocs.preview.yml to GitHub Pages (/dev/) for team review.
# Requires push access and mike configured (.mike.yml → gh-pages).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ ! -d .venv ]]; then
  echo "Creating virtual environment..."
  uv venv .venv
  uv pip install -r requirements.txt
fi

export PATH="${ROOT}/.venv/bin:${PATH}"

VERSION="$(grep '^docs_dir:' mkdocs.preview.yml | awk '{print $2}' | xargs basename)"

echo ""
echo "Building preview for content/${VERSION}..."
mkdocs build -f mkdocs.preview.yml

echo ""
echo "Deploying to GitHub Pages (aliases: dev, ${VERSION})..."
echo "  This does NOT change the production /latest/ site."
echo ""

mike deploy --push --config-file mkdocs.preview.yml --update-aliases "${VERSION}" dev

echo ""
echo "Team preview is live at:"
echo "  https://arista-channel.github.io/channel-newsletter/dev/"
echo "  https://arista-channel.github.io/channel-newsletter/${VERSION}/"
echo ""
