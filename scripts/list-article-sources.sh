#!/usr/bin/env bash
# List local article sources and the active dev edition for populate-newsletter.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

SRC="docs/assets/original_articles"
EDITION="$(grep '^docs_dir:' mkdocs.dev.yml | awk '{print $2}')"

echo "Active dev edition: ${EDITION}"
echo ""

if [[ ! -d "$SRC" ]]; then
  echo "No source folder: ${SRC}"
  exit 0
fi

echo "Source files (gitignored, local only):"
find "$SRC" -maxdepth 1 -type f \( -iname '*.docx' -o -iname '*.doc' \) -print 2>/dev/null | sort || true

echo ""
echo "Abstract sidecars (front-page overview source when present):"
find "$SRC" -maxdepth 1 -type f \( -iname '*.abstract.md' -o -iname '*.abstract.txt' -o -iname '*abstract*.md' -o -iname '*abstract*.txt' -o -iname 'abstract for*.docx' \) -print 2>/dev/null | sort || echo "  (none)"

echo ""
echo "Converted articles in ${EDITION}/assets/:"
find "${EDITION}/assets" -maxdepth 1 -type f -name '*.md' -print 2>/dev/null | sort || echo "  (none)"

echo ""
echo "Articles on front page:"
grep -E '^### [0-9]️⃣' "${EDITION}/index.md" 2>/dev/null || echo "  (could not read index.md)"
