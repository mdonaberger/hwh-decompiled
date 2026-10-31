#!/bin/sh
# RUNPROBE.SH - boot the 002-s1-fpprobe probe link window (RUNCUT.SH
# discipline: restage, kill zombies, boot headless, poll PROBE.LOG for
# PROBE-DONE, kill, report FAIL/Fatal lines + outputs).
# THE CEO OWNS BOOTS: this script is invoked by the CEO, never by an
# authoring lane.  It launches dosbox-x for the compile+link only -
# the measurement is static-file analysis done host-side afterwards.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEPROBE.SH" > /tmp/probe-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -2 /tmp/probe-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/PROBE.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-probe.conf" > /tmp/dbx-probe.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/PROBE.LOG" ] && grep -q "PROBE-DONE" "$WORK/PROBE.LOG" 2>/dev/null
  then echo "PROBE-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|PROBE-DONE|NO-STAGE" "$WORK/PROBE.LOG" 2>/dev/null || echo "NO PROBE.LOG"
echo "--- outputs ---"
ls -la "$WORK/PROBE/"*.DLL "$WORK/PROBE/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- measure (host-side, static) ---"
echo "  python3 decomp/skel27/probe/measure_fp_fixups.py $WORK/PROBE/PROBE.DLL"
