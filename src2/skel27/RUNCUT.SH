#!/bin/sh
# RUNCUT.SH - run the seg-27 CUTOVER link window (RUN.SH discipline:
# restage via STAGECUT.SH, kill zombies, boot headless, poll
# SKEL27.LOG for S27-DONE, kill, report FAIL/Fatal lines + outputs).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGECUT.SH" > /tmp/s27cut-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/s27cut-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/SKEL27.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-s27.conf" > /tmp/dbx-s27cut.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/SKEL27.LOG" ] && grep -q "S27-DONE" "$WORK/SKEL27.LOG" 2>/dev/null
  then echo "S27-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|S27-DONE|NO-STAGE" "$WORK/SKEL27.LOG" 2>/dev/null || echo "NO SKEL27.LOG"
echo "--- outputs ---"
ls -la "$WORK/SKEL27/"*.DLL "$WORK/SKEL27/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- gate (copy out first) ---"
echo "  mkdir -p /tmp/s27out && cp $WORK/SKEL27/MAIN16.DLL $WORK/SKEL27/M16B.DLL \\"
echo "      $WORK/SKEL27/MAIN16.MAP $WORK/SKEL27/M16B.MAP /tmp/s27out/"
echo "  python3 src2/tools/ne_cmp.py iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/seg_test.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/app_probe.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL --atlas src/sprite/actor_manager.cpp"
echo "  python3 src2/skel27/s27_extdefs.py $WORK/SKEL27/OBJ"
