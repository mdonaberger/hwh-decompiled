#!/usr/bin/env bash
# update-progress-page.sh — re-inline the documentation snapshots embedded in
# recomp/progress.html:
#   * PROGRESS.md  → the ledger / verification state / session addenda
#   * ../HANDOFF.md → the roadmap (what's closed, open, never-touch) — the
#                    dashboard's frontier section parses it live
#
# The page always re-fetches both files when served over HTTP; this script
# only keeps the double-click/file:// fallback snapshots fresh.
#
# Usage:
#   ./update-progress-page.sh               # refresh the embedded snapshots
#   ./update-progress-page.sh --serve 8000  # ...and serve the repo root
set -euo pipefail

cd "$(dirname "$0")"   # recomp/
MD=PROGRESS.md
MD2=../HANDOFF.md
HTML=progress.html

[ -f "$MD" ]  || { echo "error: $MD not found next to this script" >&2; exit 1; }
[ -f "$MD2" ] || { echo "error: $MD2 not found at the repo root" >&2; exit 1; }
[ -f "$HTML" ] || { echo "error: $HTML not found next to this script" >&2; exit 1; }

# The snapshots live inside <script type="text/markdown"> blocks: reject any
# ledger content that could terminate or escape them.
for f in "$MD" "$MD2"; do
  if LC_ALL=C grep -qi '</script' "$f" || grep -q '<!--' "$f"; then
    echo "error: $f contains </script or <!-- — refusing to inline" >&2
    exit 1
  fi
done

python3 - "$MD" "$MD2" "$HTML" <<'EOF'
import re, sys, subprocess
md1, md2, html_path = sys.argv[1], sys.argv[2], sys.argv[3]
snapshot = open(md1, encoding='utf-8').read()
handoff  = open(md2, encoding='utf-8').read()
html = open(html_path, encoding='utf-8').read()

def embed(html, tag_id, text):
    pattern = re.compile(r'(<script type="text/markdown" id="%s">).*?(</script>)' % tag_id, re.S)
    if len(pattern.findall(html)) != 1:
        sys.exit('error: snapshot <script id=%s> not found exactly once in %s' % (tag_id, html_path))
    return pattern.sub(lambda m: m.group(1) + '\n' + text + '\n' + m.group(2), html, count=1)

html = embed(html, 'snapshot', snapshot)
html = embed(html, 'handoff', handoff)
try:
    head = subprocess.run(['git','rev-parse','--short','HEAD'], capture_output=True, text=True).stdout.strip()
except Exception:
    head = 'uncommitted'
html = re.sub(r'(<span id="snap-meta">)[^<]*(</span>)',
              lambda m: m.group(1) + 'snapshot of %s + HANDOFF.md @ %s' % (md1, head) + m.group(2),
              html, count=1)
open(html_path, 'w', encoding='utf-8').write(html)
print('snapshots refreshed: %d B PROGRESS.md + %d B HANDOFF.md -> %s (%d B total)'
      % (len(snapshot), len(handoff), html_path, len(html)))
EOF

if [ "${1:-}" = "--serve" ]; then
  PORT="${2:-8000}"
  echo "serving repo root: http://127.0.0.1:${PORT}/recomp/progress.html  (Ctrl-C to stop)"
  python3 -m http.server "$PORT" --bind 127.0.0.1 --directory ..
fi
