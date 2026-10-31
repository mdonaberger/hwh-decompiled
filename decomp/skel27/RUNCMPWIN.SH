#!/bin/sh
# RUNCMPWIN.SH - run the 76-TU compile window (RUNCUT.SH discipline:
# restage via STAGEWIN.SH, kill zombies, boot headless, poll CMPWIN.LOG
# for CMPWIN-DONE, kill, report FAIL/Fatal lines + OBJ inventory).
# VM OWNERSHIP: ConvergeLoop runs this (the only run_vm.sh lane today).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN.SH" > /tmp/cmpwin-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/cmpwin-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin.conf" > /tmp/dbx-cmpwin.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN.LOG" ] && grep -q "CMPWIN-DONE" "$WORK/CMPWIN.LOG" 2>/dev/null
  then echo "CMPWIN-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN-DONE|NO-STAGE" "$WORK/CMPWIN.LOG" 2>/dev/null || echo "NO CMPWIN.LOG"
echo "--- OBJ inventory (sizes for the score table) ---"
ls -la "$WORK/CMPWIN/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
echo "--- gate (copy out first) ---"
echo "  mkdir -p /tmp/cmpout && cp $WORK/CMPWIN/OBJ/*.OBJ /tmp/cmpout/"
echo "  python3 decomp/tools/omf_match.py --log /tmp/cmpwin-match.log /tmp/cmpout/<F>.OBJ ..."
