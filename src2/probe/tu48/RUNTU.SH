#!/bin/sh
# RUNTU.SH - boot the TU48 one-boot probe window (RUN2B.SH discipline:
# restage, kill zombies, boot headless, poll TU48.LOG for TU48-DONE,
# kill, report FAIL/Fatal lines + outputs, dump the variant records).
# THE CEO OWNS BOOTS: this script is invoked by the CEO, never by an
# authoring lane.  It launches dosbox-x for the compile+link only - the
# adjudication is static-file analysis done host-side afterwards.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SDIR/../../.." && pwd)"
WORK="$ROOT/.vm/work"
sh "$SDIR/STAGETU.SH" > /tmp/tu48-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -2 /tmp/tu48-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/TU48.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-tu48.conf" > /tmp/dbx-tu48.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/TU48.LOG" ] && grep -q "TU48-DONE" "$WORK/TU48.LOG" 2>/dev/null
  then echo "TU48-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|TU48-DONE|NO-STAGE" "$WORK/TU48.LOG" 2>/dev/null || echo "NO TU48.LOG"
echo "--- outputs ---"
ls -la "$WORK/TU48/"*.DLL "$WORK/TU48/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- record dumps (host-side, static) ---"
python3 "$SDIR/adjudicate_tu48.py" --dump || echo "DUMP FAILED (no artifacts?)"
echo "--- adjudicate (host-side, static) ---"
echo "  python3 src2/probe/tu48/adjudicate_tu48.py --all"
echo "  exit 0 = CLOSE-FOUND (lever graduates to a full-TW9 A/B) | 1 = NO-LEVER (round-2 closes negative) | 2 = run INVALID (read the FAIL rows first)"
