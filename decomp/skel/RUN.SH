#!/bin/sh
# RUN.SH — iterate the skeleton window (run_vm.sh discipline, SKEL.LOG-content poll).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
# restage stageable inputs (idempotent; never touches CRT state)
sh "$SDIR/STAGE.SH" > /dev/null
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1)); [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }; sleep 0.2; done
sleep 5
rm -f "$WORK/SKEL.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-skel.conf" > /tmp/dbx-skel.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/SKEL.LOG" ] && grep -q "SKEL-DONE" "$WORK/SKEL.LOG" 2>/dev/null; then echo "SKEL-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|SKEL-DONE|NO-STAGE" "$WORK/SKEL.LOG" 2>/dev/null || echo "NO SKEL.LOG"
echo "--- outputs ---"
ls -la "$WORK/SKEL/"*.EXE "$WORK/SKEL/"*.DLL 2>/dev/null || echo "NO OUTPUTS"
