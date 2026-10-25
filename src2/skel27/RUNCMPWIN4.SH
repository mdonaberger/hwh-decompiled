#!/bin/sh
# RUNCMPWIN4.SH - run the CMPWIN4 window (the FIXED RUNCMPWIN3.SH
# discipline: restage via STAGEWIN4.SH, kill zombies, boot headless,
# poll CMPWIN4.LOG for CMPWIN4-DONE, kill, report FAIL/Fatal + OBJ
# sizes). ONE boot for the whole window; serial boots only; never two
# DOSBoxes. VM OWNERSHIP: LaneDBoot (per the 004 continuation contract).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN4.SH" > /tmp/cmpwin4-stage.log 2>&1 || { echo "STAGE FAILED"; tail -20 /tmp/cmpwin4-stage.log; exit 9; }
tail -5 /tmp/cmpwin4-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN4.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin4.conf" > /tmp/dbx-cmpwin4.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN4.LOG" ] && grep -q "CMPWIN4-DONE" "$WORK/CMPWIN4.LOG" 2>/dev/null
  then echo "CMPWIN4-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN4-DONE|NO-STAGE" "$WORK/CMPWIN4.LOG" 2>/dev/null || echo "NO CMPWIN4.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/CMPWIN4/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
ls -la "$WORK/CMPWIN4/PROBE-VF/"*.OBJ "$WORK/CMPWIN4/PROBE-NV/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
