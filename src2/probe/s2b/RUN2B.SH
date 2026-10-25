#!/bin/sh
# RUN2B.SH - boot the 004-s2bprobe link window (RUNPRB.SH discipline:
# restage, kill zombies, boot headless, poll S2BPROBE.LOG for S2B-DONE,
# kill, report FAIL/Fatal lines + outputs).
# THE CEO OWNS BOOTS: this script is invoked by the CEO, never by an
# authoring lane.  It launches dosbox-x for the compile+link only -
# the adjudication is static-file analysis done host-side afterwards.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGE2B.SH" > /tmp/s2b-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -2 /tmp/s2b-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/S2BPROBE.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-s2b.conf" > /tmp/dbx-s2b.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/S2BPROBE.LOG" ] && grep -q "S2B-DONE" "$WORK/S2BPROBE.LOG" 2>/dev/null
  then echo "S2B-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|S2B-DONE|NO-STAGE" "$WORK/S2BPROBE.LOG" 2>/dev/null || echo "NO S2BPROBE.LOG"
echo "--- outputs ---"
ls -la "$WORK/S2BPROBE/"*.DLL "$WORK/S2BPROBE/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- adjudicate (host-side, static) ---"
echo "  python3 src2/probe/s2b/adjudicate_s2b.py --all"
echo "  exit 0 = EMITTABLE | 1 = TU-ONLY (closes S2B) | 2 = run INVALID (E5 control broke)"
