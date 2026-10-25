#!/bin/sh
# RUNCMPWIN5.SH - run the CMPWIN5 window (the FIXED RUNCMPWIN4.SH
# discipline: restage via STAGEWIN5.SH, kill zombies, boot headless,
# poll CMPWIN5.LOG for CMPWIN5-DONE, kill, report FAIL/Fatal + OBJ
# inventory). ONE boot for the whole window (14 TUs in 2 cells + the
# M3 TASM probe cell); serial boots only; never two DOSBoxes.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN5.SH" > /tmp/cmpwin5-stage.log 2>&1 || { echo "STAGE FAILED"; tail -20 /tmp/cmpwin5-stage.log; exit 9; }
tail -5 /tmp/cmpwin5-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN5.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin5.conf" > /tmp/dbx-cmpwin5.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN5.LOG" ] && grep -q "CMPWIN5-DONE" "$WORK/CMPWIN5.LOG" 2>/dev/null
  then echo "CMPWIN5-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN5-DONE|NO-STAGE" "$WORK/CMPWIN5.LOG" 2>/dev/null || echo "NO CMPWIN5.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/CMPWIN5/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
ls -la "$WORK/CMPWIN5/PROBE/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
