#!/bin/sh
# RUNCMPWIN7.SH - run the CMPWIN7 window (the RUNCMPWIN5/6 discipline:
# restage via STAGEWIN7.SH, kill zombies, boot headless, poll
# CMPWIN7.LOG for CMPWIN7-DONE, kill, report FAIL/Fatal + OBJ
# inventory).  ONE boot, six compile-only TUs.  CEO-OWNED: request via
# the lane readout; never run from a lane.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN7.SH" > /tmp/cmpwin7-stage.log 2>&1 || { echo "STAGE FAILED"; tail -20 /tmp/cmpwin7-stage.log; exit 9; }
tail -5 /tmp/cmpwin7-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN7.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin7.conf" > /tmp/dbx-cmpwin7.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN7.LOG" ] && grep -q "CMPWIN7-DONE" "$WORK/CMPWIN7.LOG" 2>/dev/null
  then echo "CMPWIN7-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN7-DONE|NO-STAGE" "$WORK/CMPWIN7.LOG" 2>/dev/null || echo "NO CMPWIN7.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/CMPWIN7/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
echo "--- next: python3 decomp/skel27/o53_ladder_gate.py ---"
