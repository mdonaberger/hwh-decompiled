#!/bin/sh
# RUNPRB.SH - boot the 004-record-probe link window (RUNPROBE.SH
# discipline: restage, kill zombies, boot headless, poll RECPRB.LOG for
# RECPRB-DONE, kill, report FAIL/Fatal lines + outputs).
# THE CEO OWNS BOOTS: this script is invoked by the CEO, never by an
# authoring lane.  It launches dosbox-x for the compile+link only -
# the measurement is static-file analysis done host-side afterwards.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEPRB.SH" > /tmp/recprb-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -2 /tmp/recprb-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/RECPRB.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-recprb.conf" > /tmp/dbx-recprb.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/RECPRB.LOG" ] && grep -q "RECPRB-DONE" "$WORK/RECPRB.LOG" 2>/dev/null
  then echo "RECPRB-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|RECPRB-DONE|NO-STAGE" "$WORK/RECPRB.LOG" 2>/dev/null || echo "NO RECPRB.LOG"
echo "--- outputs ---"
ls -la "$WORK/RECPRB/"*.DLL "$WORK/RECPRB/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- measure (host-side, static) ---"
echo "  python3 decomp/tools/recprobe/measure_recforms.py --all"
