#!/usr/bin/env bash
# Prepares the published Blazor output for GitHub Pages.
#   usage: build/prepare-pages.sh <published wwwroot folder>
set -euo pipefail
OUT="$1"
PAGES_DIR="$(dirname "$0")/../RyanWhiteOrg.Client/Pages"

# GitHub Pages runs Jekyll by default, which hides folders starting with "_" (like _framework).
touch "$OUT/.nojekyll"

# Unknown URLs fall back to the app, which then shows the right page.
cp "$OUT/index.html" "$OUT/404.html"

# Give every @page route its own copy (e.g. CudaPAD.html) so deep links load with HTTP 200.
# GitHub Pages paths are case-sensitive, so add lower-case and Capitalised spellings too.
grep -rhoP '@page\s+"/\K[^"]+' "$PAGES_DIR" | sort -u | while read -r route; do
  for name in "$route" "${route,,}" "${route^}"; do
    [ -e "$OUT/$name.html" ] || cp "$OUT/index.html" "$OUT/$name.html"
  done
done
ls "$OUT"/*.html
