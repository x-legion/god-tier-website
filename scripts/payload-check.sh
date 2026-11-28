#!/usr/bin/env bash
# Payload audit — enforces the lean-by-default standing rule.
# Use after any build, before claiming performance.
# Usage: bash scripts/payload-check.sh [root-dir]
set -euo pipefail

ROOT="${1:-.}"
echo "== payload audit: $ROOT =="
echo "--- total size ---"
du -sh "$ROOT" | tail -1
echo "--- markup + styles + scripts bytes ---"
find "$ROOT" -type f \( -name '*.html' -o -name '*.css' -o -name '*.js' \) -print0 | xargs -0 cat | wc -c
echo "--- third-party (cross-origin) assets ---"
grep -rhoE "https?://[^ \"']+" "$ROOT" 2>/dev/null | sort | uniq -c | sort -rn | head -20 || true
echo "--- font families referenced ---"
grep -rhoE 'url\(.*\.(woff2?|ttf|otf)\)' "$ROOT" 2>/dev/null | sed -E 's#^.*\.##;s#[:)]##g' | sort | uniq -c || true
echo "--- local asset files (last 15) ---"
find "$ROOT" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.svg' -o -iname '*.ico' -o -iname '*.webp' \) -print0 | xargs -0 ls -la --time-style=long-iso 2>/dev/null | tail -15
