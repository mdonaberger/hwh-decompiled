#!/usr/bin/env bash
# update-progress-page.sh — re-inline recomp/PROGRESS.md into the embedded
# fallback snapshot inside recomp/progress.html.
#
# The page always re-fetches PROGRESS.md live when served over HTTP; this
# script only keeps the double-click/file:// fallback snapshot fresh.
# (The PROGRESS.md header percentage itself stays owned by the gate-turn
# recount rule — the page cross-checks it against the table on every load.)
#
# Usage:
#   ./update-progress-page.sh               # refresh the embedded snapshot
#   ./update-progress-page.sh --serve 8000  # ...and serve the repo root
set -euo pipefail

cd "$(dirname "$0")"   # recomp/
MD=PROGRESS.md
HTML=progress.html

[ -f "$MD" ]   || { echo "error: $MD not found next to this script" >&2; exit 1; }
[ -f "$HTML" ] || { echo "error: $HTML not found next to this script" >&2; exit 1; }

# The snapshot lives inside a <script type="text/markdown"> block: reject any
# ledger content that could terminate or escape it.
if LC_ALL=C grep -qi '</script' "$MD" || grep -q '<!--' "$MD"; then
  echo "error: $MD contains </script or <!-- — refusing to inline" >&2
  exit 1
fi

python3 - "$MD" "$HTML" <<'EOF'
import re, sys
md_path, html_path = sys.argv[1], sys.argv[2]
md_text = open(md_path, encoding='utf-8').read()
html = open(html_path, encoding='utf-8').read()
pattern = re.compile(r'(<script type="text/markdown" id="snapshot">).*?(</script>)', re.S)
if len(pattern.findall(html)) != 1:
    sys.exit('error: snapshot <script> tag not found exactly once in ' + html_path)
html = pattern.sub(lambda m: m.group(1) + '\n' + md_text + '\n' + m.group(2), html, count=1)
open(html_path, 'w', encoding='utf-8').write(html)
print(f'snapshot refreshed: {len(md_text)} bytes of {md_path} -> {html_path} ({len(html)} bytes total)')
EOF

if [ "${1:-}" = "--serve" ]; then
  PORT="${2:-8000}"
  echo "serving repo root: http://127.0.0.1:${PORT}/recomp/progress.html  (Ctrl-C to stop)"
  python3 -m http.server "$PORT" --bind 127.0.0.1 --directory ..
fi
