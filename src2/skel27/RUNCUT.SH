#!/bin/sh
# RUNCUT.SH - run the seg-27 CUTOVER link window (RUN.SH discipline:
# restage via STAGECUT.SH, kill zombies, boot headless, poll SKEL27.LOG,
# kill, report FAIL/Fatal lines + outputs).
# ST5 SIDECAR TWO-PHASE WINDOW (readout 111, lane LaneLC54; the RUN43.SH
# fp/x/st5 discipline ported to skel27): the 51 manifest-driven loc5
# FIXUPP sidecars (src2/skel27/st5_sites.json) are injected HOST-SIDE
# into the eight staged ord-53 cell OBJs BETWEEN two dosbox boots of
# SKEL27.BAT:
#   boot 1 (phase 1): BCC + TASM only; S27CUT.BAT stops at the phase gate
#                     and logs S27-COMPILED (TASM never emits loc5 - 104
#                     sec 0 item 2).
#   host window:      python3 src2/tools/st5_sidecar.py --work
#                     $WORK/SKEL27/OBJ  (EXTDEF + loc5 FIXUPP sidecars,
#                     manifest st5_sites.json; rc != 0 aborts the run),
#                     then stage S27LINK.GO.
#   boot 2 (phase 2): staged S27LINK.GO makes S27CUT.BAT jump to :link
#                     (TLINK cells + S27-DONE).
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
REPO="$(cd "$SDIR/../.." && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
sh "$SDIR/STAGECUT.SH" > /tmp/s27cut-stage.log 2>&1 || { echo "STAGE FAILED"; exit 9; }
tail -3 /tmp/s27cut-stage.log
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/SKEL27.LOG" "$WORK/SKEL27/S27LINK.GO"

boot27() {  # boot27 <wait-marker>: boot dosbox-x, poll the LOG for the
            # marker (or dosbox exit), reap. Sets PLOG globals.
  MARK="$1"
  SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
    --conf "$SDIR/dosbox-x-s27.conf" > /tmp/dbx-s27cut.log 2>&1 &
  DB=$!
  TMO=1500; n=0
  while [ $n -lt $((TMO / 3)) ]; do
    if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
    if [ -f "$WORK/SKEL27.LOG" ] && grep -q "$MARK" "$WORK/SKEL27.LOG" 2>/dev/null
    then echo "$MARK ~$((n*3))s"; break; fi
    sleep 3; n=$((n+1))
  done
  sleep 3
  kill -9 $DB 2>/dev/null
  pkill -9 -f dosbox-x 2>/dev/null
  grep -E "FAIL|Fatal|Error|NO-STAGE" "$WORK/SKEL27.LOG" 2>/dev/null
}

echo "=== phase 1: BCC + TASM (S27-COMPILED) ==="
boot27 "S27-COMPILED"
if ! grep -q "S27-COMPILED" "$WORK/SKEL27.LOG" 2>/dev/null; then
  echo "FATAL: phase 1 never completed (no S27-COMPILED)"; exit 9
fi

echo "=== host window: st5_sidecar.py (51 loc5 sidecars) ==="
cd "$REPO" || exit 9
python3 src2/tools/st5_sidecar.py --work "$WORK/SKEL27/OBJ" || {
  echo "FATAL: ST5 sidecar injection failed (S-INJ class)"; exit 9; }
echo "=== host window: ext53fix.py (BCC pilot: corridor \$qnv EXTDEF renames + switch-table adj + push-si rot) ==="
python3 src2/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B025C.OBJ" "$WORK/SKEL27/OBJ/O53B025F.OBJ" --adj 0x112:0x25c --rot 0x9e:0xa6 --pub '@fn2$quli:@Op53_02f0$qnv' --pub '@fn3$qul:@Op53_0349$qnv' || {
  echo "FATAL: ext53fix failed (X-FIX class)"; exit 9; }
python3 src2/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B0CB2.OBJ" "$WORK/SKEL27/OBJ/O53B0CBF.OBJ" --pub '@Op53_0cb2$qv:@Op53_0cb2$qnv' --pubdef '@Op53_0d52$qnv:0xa0' --pubdef '@Op53_0eb8$qnv:0x206' --pubdef '@Op53_0d2e$qnv:0x7c' --pubdef '@Op53_0d3c$qnv:0x8a' --pubdef '@Op53_0e3c$qnv:0x18a' --pubdef '@Op53_0e68$qnv:0x1b6' --pubdef '@Op53_0e76$qnv:0x1c4' --pubdef '@Op53_0e84$qnv:0x1d2' --pubdef '@Op53_0e92$qnv:0x1e0' --clonefix 0x1:0xa1 --clonefix 0x1:0x207 --rawfixup 0xb3:2:0x54:1:none --rawfixup 0x21a:2:0x54:1:none || {
  echo "FATAL: ext53fix B2 failed (X-FIX class)"; exit 9; }
python3 src2/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B0000.OBJ" "$WORK/SKEL27/OBJ/O53B000F.OBJ" --rot 0x0:0x52:0xa --clonefix 0x49:0x11b --clonefix 0x49:0x1da --rawfixup 0x5b:2:0x54:1:none --rawfixup 0x12d:2:0x54:1:none --rawfixup 0x1ec:2:0x54:1:none --pubdef '@Op53_0000$qnv:0x0' --pubdef '@Op53_000e$qnv:0xe' --pubdef '@Op53_001c$qnv:0x1c' --pubdef '@Op53_002a$qnv:0x2a' --pubdef '@Op53_00de$qnv:0xde' --pubdef '@Op53_00f6$qnv:0xf6' --pubdef '@Op53_0104$qnv:0x104' --pubdef '@Op53_019d$qnv:0x19d' --pubdef '@Op53_01b5$qnv:0x1b5' --pubdef '@Op53_01c3$qnv:0x1c3' || {
  echo "FATAL: ext53fix B3 failed (X-FIX class)"; exit 9; }
: > "$WORK/SKEL27/S27LINK.GO"

echo "=== phase 2: TLINK (:link, S27-DONE) ==="
boot27 "S27-DONE"
rm -f "$WORK/SKEL27/S27LINK.GO"
grep -q "S27-DONE" "$WORK/SKEL27.LOG" 2>/dev/null \
  || echo "NO S27-DONE (phase 2 incomplete)"
grep "S27-COMPILED\|S27-DONE" "$WORK/SKEL27.LOG" 2>/dev/null
echo "--- outputs ---"
ls -la "$WORK/SKEL27/"*.DLL "$WORK/SKEL27/"*.MAP 2>/dev/null || echo "NO OUTPUTS"
echo "--- gate (copy out first) ---"
echo "  mkdir -p /tmp/s27out && cp $WORK/SKEL27/MAIN16.DLL $WORK/SKEL27/M16B.DLL \\"
echo "      $WORK/SKEL27/MAIN16.MAP $WORK/SKEL27/M16B.MAP /tmp/s27out/"
echo "  python3 src2/tools/ne_cmp.py iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/fixdiff.py --ord 53 iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/fixdiff.py --ord 8 iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/seg_test.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL"
echo "  python3 src2/tools/app_probe.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL --atlas src/sprite/actor_manager.cpp"
echo "  python3 src2/skel27/s27_extdefs.py $WORK/SKEL27/OBJ"
