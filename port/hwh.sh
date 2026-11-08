#!/usr/bin/env bash
# Build (if needed) and launch a Hollywood High port binary.
#
#   ./hwh.sh                 # the editor GUI (default)
#   ./hwh.sh hwh-scene ...   # any other workspace binary
#   ./hwh.sh hwh-play demo.hhi --first-shot-check
#
# `cargo build` is incremental: if everything is fresh it returns in
# milliseconds, so the "skip the build" case is just a no-op build.
set -euo pipefail
cd "$(dirname "$0")"

BIN="hwh-editor-gui"
# First arg may be a binary name OR an editor flag (`./hwh.sh --nogui`).
case "${1:-}" in
    "") ;;
    -*) ;;
    *) BIN="$1"; shift ;;
esac

# List valid bin names so a typo fails fast with a hint.
if ! cargo metadata --no-deps --format-version 1 2>/dev/null \
     | python3 -c "
import json, sys
bins = sorted({t['name'] for p in json.load(sys.stdin)['packages']
               for t in p['targets'] if 'bin' in t['kind']})
sys.exit(0 if sys.argv[1] in bins else 1)
" "$BIN"; then
    echo "unknown binary '$BIN'. Valid:"
    cargo metadata --no-deps --format-version 1 2>/dev/null | python3 -c "
import json, sys
for b in sorted({t['name'] for p in json.load(sys.stdin)['packages']
                 for t in p['targets'] if 'bin' in t['kind']}):
    print(' ', b)
"
    exit 1
fi

cargo build --release --bin "$BIN" -q

# The asset root: HWH_ROOT wins; otherwise the binaries walk up from
# cwd for iso_extract/MAIN.RF, so launching from repo root works.
if [ -z "${HWH_ROOT:-}" ]; then
    d="$PWD"
    for _ in 1 2 3 4 5 6 7 8; do
        [ -d "$d/iso_extract" ] && export HWH_ROOT="$d" && break
        d="$(dirname "$d")"
    done
fi

exec "./target/release/$BIN" "$@"
