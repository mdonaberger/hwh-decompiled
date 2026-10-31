#!/bin/sh
# RUNCMPWIN3.SH - run the CMPWIN3 window (RUNCMPWIN.SH discipline:
# restage via STAGEWIN3.SH, kill zombies, boot headless, poll
# CMPWIN3.LOG for CMPWIN3-DONE, kill, report FAIL/Fatal + OBJ sizes).
# VM OWNERSHIP: RTL8Adopt (the exclusive VM owner this session).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGEWIN3.SH" > /tmp/cmpwin3-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/cmpwin3-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/CMPWIN3.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-cmpwin3.conf" > /tmp/dbx-cmpwin3.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/CMPWIN3.LOG" ] && grep -q "CMPWIN3-DONE" "$WORK/CMPWIN3.LOG" 2>/dev/null
  then echo "CMPWIN3-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|CMPWIN3-DONE|NO-STAGE" "$WORK/CMPWIN3.LOG" 2>/dev/null || echo "NO CMPWIN3.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/CMPWIN3/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
