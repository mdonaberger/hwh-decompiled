#!/bin/sh
# RUNCMPWIN2.SH - run the CMPWIN2 window (RUNCMPWIN.SH discipline:
# restage via STAGEWIN2.SH, kill zombies, boot headless, poll
# CMPWIN2.LOG for CMPWIN2-DONE, kill, report FAIL/Fatal + OBJ sizes).
# VM OWNERSHIP: RTL8Adopt (the exclusive VM owner this session).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN2.SH" > /tmp/cmpwin2-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/cmpwin2-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN2.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin2.conf" > /tmp/dbx-cmpwin2.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN2.LOG" ] && grep -q "CMPWIN2-DONE" "$WORK/CMPWIN2.LOG" 2>/dev/null
  then echo "CMPWIN2-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN2-DONE|NO-STAGE" "$WORK/CMPWIN2.LOG" 2>/dev/null || echo "NO CMPWIN2.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/CMPWIN2/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
