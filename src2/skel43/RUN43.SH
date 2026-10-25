#!/bin/sh
# RUN43.SH - run the skel43 GATE LINK boot window (RUNCUT.SH discipline:
# restage via STAGE43.SH, kill zombies, boot headless-audio, poll
# SKEL43.LOG for S43-DONE, kill, report FAIL/Fatal lines + outputs).
# BOOT POLICY: the CEO owns every boot (standing rule) - the CEO runs
# this script; the gate battery + predictions live in RUNBOOK43.md.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGE43.SH" > /tmp/s43-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/s43-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/SKEL43.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-s43.conf" > /tmp/dbx-s43.log 2>&1 &
DB=$!
TMO=900; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/SKEL43.LOG" ] && grep -q "S43-DONE" "$WORK/SKEL43.LOG" 2>/dev/null
  then echo "S43-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|S43-DONE|NO-STAGE" "$WORK/SKEL43.LOG" 2>/dev/null || echo "NO SKEL43.LOG"
echo "--- outputs ---"
ls -la "$WORK/SKEL43/"*.EXE "$WORK/SKEL43/"*.MAP "$WORK/SKEL43/S43DONE.FLG" 2>/dev/null || echo "NO OUTPUTS"
echo "--- gate (copy out first) ---"
echo "  mkdir -p /tmp/s43out && cp $WORK/SKEL43/HH16.EXE $WORK/SKEL43/DGUNL.EXE \\"
echo "      $WORK/SKEL43/HH16.MAP $WORK/SKEL43/DGUNL.MAP /tmp/s43out/"
echo "  python3 src2/skel43/validate43.py"
echo "  python3 src2/tools/ne_cmp.py iso_extract/HH16.EXE /tmp/s43out/HH16.EXE"
echo "  python3 src2/tools/ne_cmp.py iso_extract/UNLOCK.EXE /tmp/s43out/DGUNL.EXE"
echo "  python3 src2/tools/dgroup_fixups.py exe /tmp/s43out/HH16.EXE"
echo "  python3 src2/tools/dgroup_fixups.py exe /tmp/s43out/DGUNL.EXE"
echo "  python3 src2/tools/dgroup_fixups.py targets --iso iso_extract"
echo "  --- RC resource tail (Gate E, ticket 003-task-rcmerge) ---"
echo "  python3 src2/rc/rc_emit.py build hh16 $WORK/SKEL43/HH16.EXE src2/rc/out/HH16.EXE"
echo "  python3 src2/rc/rc_emit.py build unlock $WORK/SKEL43/DGUNL.EXE src2/rc/out/DGUNL.EXE"
echo "  python3 src2/skel43/validate43.py rcgate"
echo "  (window gate + MAP row checks: src2/skel43/RUNBOOK43.md G5/G4)"
