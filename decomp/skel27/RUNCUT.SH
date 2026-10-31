#!/bin/sh
# RUNCUT.SH - run the seg-27 CUTOVER link window (RUN.SH discipline:
# restage via STAGECUT.SH, kill zombies, boot headless, poll SKEL27.LOG,
# kill, report FAIL/Fatal lines + outputs).
# ST5 SIDECAR TWO-PHASE WINDOW (readout 111, lane LaneLC54; the RUN43.SH
# fp/x/st5 discipline ported to skel27): the 51 manifest-driven loc5
# FIXUPP sidecars (decomp/skel27/st5_sites.json) are injected HOST-SIDE
# into the eight staged ord-53 cell OBJs BETWEEN two dosbox boots of
# SKEL27.BAT:
#   boot 1 (phase 1): BCC + TASM only; S27CUT.BAT stops at the phase gate
#                     and logs S27-COMPILED (TASM never emits loc5 - 104
#                     sec 0 item 2).
#   host window:      python3 decomp/tools/st5_sidecar.py --work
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
python3 decomp/tools/st5_sidecar.py --work "$WORK/SKEL27/OBJ" || {
  echo "FATAL: ST5 sidecar injection failed (S-INJ class)"; exit 9; }
echo "=== host window: ext53fix.py (BCC pilot: corridor \$qnv EXTDEF renames + switch-table adj + push-si rot) ==="
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B025C.OBJ" "$WORK/SKEL27/OBJ/O53B025F.OBJ" --adj 0x112:0x25c --rot 0x9e:0xa6 --pub '@fn2$quli:@Op53_02f0$qnv' --pub '@fn3$qul:@Op53_0349$qnv' || {
  echo "FATAL: ext53fix failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B0CB2.OBJ" "$WORK/SKEL27/OBJ/O53B0CBF.OBJ" --pub '@Op53_0cb2$qv:@Op53_0cb2$qnv' --pubdef '@Op53_0d52$qnv:0xa0' --pubdef '@Op53_0eb8$qnv:0x206' --pubdef '@Op53_0d2e$qnv:0x7c' --pubdef '@Op53_0d3c$qnv:0x8a' --pubdef '@Op53_0e3c$qnv:0x18a' --pubdef '@Op53_0e68$qnv:0x1b6' --pubdef '@Op53_0e76$qnv:0x1c4' --pubdef '@Op53_0e84$qnv:0x1d2' --pubdef '@Op53_0e92$qnv:0x1e0' --clonefix 0x1:0xa1 --clonefix 0x1:0x207 --rawfixup 0xb3:2:0x54:1:none --rawfixup 0x21a:2:0x54:1:none || {
  echo "FATAL: ext53fix B2 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B0000.OBJ" "$WORK/SKEL27/OBJ/O53B000F.OBJ" --rot 0x0:0x52:0xa --clonefix 0x49:0x11b --clonefix 0x49:0x1da --rawfixup 0x5b:2:0x54:1:none --rawfixup 0x12d:2:0x54:1:none --rawfixup 0x1ec:2:0x54:1:none --pubdef '@Op53_0000$qnv:0x0' --pubdef '@Op53_000e$qnv:0xe' --pubdef '@Op53_001c$qnv:0x1c' --pubdef '@Op53_002a$qnv:0x2a' --pubdef '@Op53_00de$qnv:0xde' --pubdef '@Op53_00f6$qnv:0xf6' --pubdef '@Op53_0104$qnv:0x104' --pubdef '@Op53_019d$qnv:0x19d' --pubdef '@Op53_01b5$qnv:0x1b5' --pubdef '@Op53_01c3$qnv:0x1c3' || {
  echo "FATAL: ext53fix B3 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B04D4.OBJ" "$WORK/SKEL27/OBJ/O53B04DF.OBJ" --prepend 9E04A304A804AD04B104BF04C404B504BA04C904 --clonefix 0x15:0x9f --clonefix 0x15:0xf8 --clonefix 0x15:0x12c --clonefix 0x15:0x144 --clonefix 0x15:0x1cf --pubdef '@Op53_0572$qnv:0x9e' --pubdef '@Op53_05cb$qnv:0xf7' --pubdef '@Op53_06a2$qnv:0x1ce' || {
  echo "FATAL: ext53fix B4 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B06FB.OBJ" "$WORK/SKEL27/OBJ/O53B06FF.OBJ" --segalign 1 --rot 0xa:0x305:0x129 --datum 0xfa:0x0 --clonefix 0x1:0x35 --clonefix 0x1:0x51 --clonefix 0x1:0x121 --clonefix 0x1:0x18e --clonefix 0x1:0x1c5 --extdef SCOPY@ --mfixup 0xfa:3:0x56:29:none --pub '@Op53_06fb$qv:@Op53_06fb$qnv' --pubdef '@Op53_081b$qnv:0x120' --pubdef '@Op53_0888$qnv:0x18d' --pubdef '@Op53_08d7$qnv:0x1dc' --pubdef '@Op53_08e7$qnv:0x1ec' --pubdef '@Op53_08f7$qnv:0x1fc' --pubdef '@Op53_0947$qnv:0x24c' --pubdef '@Op53_0957$qnv:0x25c' --pubdef '@Op53_09a7$qnv:0x2ac' --pubdef '@Op53_09b8$qnv:0x2bd' --pubdef '@Op53_09c6$qnv:0x2cb' --pubdef '@Op53_09d4$qnv:0x2d9' --pubdef '@Op53_09e2$qnv:0x2e7' || {
  echo "FATAL: ext53fix B5 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B0A00.OBJ" "$WORK/SKEL27/OBJ/O53B0A0F.OBJ" --clonefix 0x1:0xd3 --clonefix 0x1:0x192 --clonefix 0x1:0x215 --rawfixup 0x13:2:0x54:1:none --rawfixup 0xe5:2:0x54:1:none --rawfixup 0x1a4:2:0x54:1:none --pubdef '@Op53_0a96$qnv:0x96' --pubdef '@Op53_0aae$qnv:0xae' --pubdef '@Op53_0abc$qnv:0xbc' --pubdef '@Op53_0b55$qnv:0x155' --pubdef '@Op53_0b6d$qnv:0x16d' --pubdef '@Op53_0b7b$qnv:0x17b' || {
  echo "FATAL: ext53fix B6 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B10A5.OBJ" "$WORK/SKEL27/OBJ/O53B0A5F.OBJ" --segalign 1 --rot 0x0:0x70:0xa --clonefix 0x67:0x1fb --extdef '@Op34_1a28$qnvt1' --mfixup 0x8e:3:0x56:27:none --datum 0x8e:0x0 --rawfixup 0x79:2:0x50:1:0xa34 --rawfixup 0x20d:2:0x50:1:0xbc8 --pubdef '@Op53_10a5$qnv:0x0' --pubdef '@Op53_10b3$qnv:0xe' --pubdef '@Op53_10c1$qnv:0x1c' --pubdef '@Op53_10cf$qnv:0x2a' --pubdef '@Op53_10dd$qnv:0x38' --pubdef '@Op53_110b$qnv:0x66' --pubdef '@Op53_125d$qnv:0x1b8' --pubdef '@Op53_126b$qnv:0x1c6' --pubdef '@Op53_1279$qnv:0x1d4' --pubdef '@Op53_129f$qnv:0x1fa' || {
  echo "FATAL: ext53fix B7 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B13C0.OBJ" "$WORK/SKEL27/OBJ/O53B13CF.OBJ" --trim 4 --clonefix 0x1:0x38 --clonefix 0x1:0x8a --rawfixup 0x9c:2:0x54:1:none --datum 0x9c:0xa56 --mfixup 0x11b:3:0x56:49:none --mfixup 0x16a:2:0x56:14:none --mfixup 0x185:2:0x56:50:none --extdef 'SCOPY@' --extdef '@Op8_19d1$qnv' --pubdef '@Op53_13c0$qnv:0x0' --pubdef '@Op53_13f7$qnv:0x37' --pubdef '@Op53_140f$qnv:0x4f' --pubdef '@Op53_141d$qnv:0x5d' --pubdef '@Op53_142b$qnv:0x6b' --pubdef '@Op53_1654$qnv:0x294' --pubdef '@Op53_1676$qnv:0x2b6' --pubdef '@Op53_16de$qnv:0x31e' --pubdef '@Op53_16ea$qnv:0x32a' --pubdef '@Op53_16f8$qnv:0x338' --pubdef '@Op53_1706$qnv:0x346' --pubdef '@Op53_1714$qnv:0x354' --pubdef '_O53_16ea_rec:0x32a' --pubdef '_O53_1714_rec:0x354' || {
  echo "FATAL: ext53fix B8 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B1732.OBJ" "$WORK/SKEL27/OBJ/O53B732F.OBJ" --clonefix 0x1:0xd3 --clonefix 0x1:0x192 --clonefix 0x1:0x215 --datum 0x1:0x430 --datum 0xd3:0x430 --datum 0x192:0x430 --datum 0x215:0x430 --rawfixup 0x13:2:0x54:1:none --rawfixup 0xe5:2:0x54:1:none --rawfixup 0x1a4:2:0x54:1:none --pubdef '@Op53_17c8$qnv:0x96' --pubdef '@Op53_17e0$qnv:0xae' --pubdef '@Op53_17ee$qnv:0xbc' --pubdef '@Op53_1887$qnv:0x155' --pubdef '@Op53_189f$qnv:0x16d' --pubdef '@Op53_18ad$qnv:0x17b' || {
  echo "FATAL: ext53fix B9 failed (X-FIX class)"; exit 9; }
python3 decomp/skel27/ext53fix.py "$WORK/SKEL27/OBJ/O53B19B9.OBJ" "$WORK/SKEL27/OBJ/O53B9B9F.OBJ" --segalign 1 --rot 0x2f4:0x31e:0x26 --clonefix 0x1:0x76 --clonefix 0x1:0x199 --clonefix 0x1:0x1d4 --rawfixup 0x89:2:0x54:1:none --rawfixup 0x1e7:2:0x54:1:none --datum 0x1:0x430 --datum 0x76:0x430 --datum 0x199:0x430 --datum 0x1d4:0x430 --datum 0x89:0x1775 --datum 0x1e7:0x18d3 --pubdef '@Op53_19b9$qnv:0x0' --pubdef '@Op53_1a12$qnv:0x59' --pubdef '@Op53_1a20$qnv:0x67' --pubdef '@Op53_1a2e$qnv:0x75' --pubdef '@Op53_1b51$qnv:0x198' --pubdef '@Op53_1b66$qnv:0x1ad' --pubdef '@Op53_1b7e$qnv:0x1c5' --pubdef '@Op53_1b8c$qnv:0x1d3' --pubdef '@Op53_1cbb$qnv:0x302' || {
  echo "FATAL: ext53fix B10 failed (X-FIX class)"; exit 9; }
echo "=== host window: ext8fix.py (O8LEDGER16 ord-8 ledger: 430 rows, 12 O8 cells, iso per-cell order) ==="
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --manifest decomp/skel27/ext8_sites.json || {
  echo "FATAL: ext8fix failed (ord-8 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 44 || {
  echo "FATAL: ext8fix failed (ord-44 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 30 || {
  echo "FATAL: ext8fix failed (ord-30 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 42 || {
  echo "FATAL: ext8fix failed (ord-42 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 35 || {
  echo "FATAL: ext8fix failed (ord-35 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 14 || {
  echo "FATAL: ext8fix failed (ord-14 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 15 || {
  echo "FATAL: ext8fix failed (ord-15 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 4 || {
  echo "FATAL: ext8fix failed (ord-4 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 12 || {
  echo "FATAL: ext8fix failed (ord-12 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 40 || {
  echo "FATAL: ext8fix failed (ord-40 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 29 || {
  echo "FATAL: ext8fix failed (ord-29 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 50 || {
  echo "FATAL: ext8fix failed (ord-50 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 47 || {
  echo "FATAL: ext8fix failed (ord-47 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 37 || {
  echo "FATAL: ext8fix failed (ord-37 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 51 || {
  echo "FATAL: ext8fix failed (ord-51 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 17 || {
  echo "FATAL: ext8fix failed (ord-17 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 11 || {
  echo "FATAL: ext8fix failed (ord-11 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 7 || {
 echo "FATAL: ext8fix failed (ord-7 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 18 || {
 echo "FATAL: ext8fix failed (ord-18 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 13 || {
 echo "FATAL: ext8fix failed (ord-13 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 26 || {
 echo "FATAL: ext8fix failed (ord-26 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 27 || {
 echo "FATAL: ext8fix failed (ord-27 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 28 || {
 echo "FATAL: ext8fix failed (ord-28 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 19 || {
 echo "FATAL: ext8fix failed (ord-19 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 52 || {
 echo "FATAL: ext8fix failed (ord-52 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 55 || {
 echo "FATAL: ext8fix failed (ord-55 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 49 || {
 echo "FATAL: ext8fix failed (ord-49 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 46 || {
 echo "FATAL: ext8fix failed (ord-46 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 39 || {
 echo "FATAL: ext8fix failed (ord-39 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 38 || {
 echo "FATAL: ext8fix failed (ord-38 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 41 || {
 echo "FATAL: ext8fix failed (ord-41 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 16 || {
 echo "FATAL: ext8fix failed (ord-16 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 45 || {
 echo "FATAL: ext8fix failed (ord-45 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 33 || {
 echo "FATAL: ext8fix failed (ord-33 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 21 || {
 echo "FATAL: ext8fix failed (ord-21 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 34 || {
 echo "FATAL: ext8fix failed (ord-34 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 23 || {
 echo "FATAL: ext8fix failed (ord-23 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 9 || {
 echo "FATAL: ext8fix failed (ord-9 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 6 || {
 echo "FATAL: ext8fix failed (ord-6 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 24 || {
 echo "FATAL: ext8fix failed (ord-24 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 32 || {
 echo "FATAL: ext8fix failed (ord-32 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 2 || {
 echo "FATAL: ext8fix failed (ord-2 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 10 || {
 echo "FATAL: ext8fix failed (ord-10 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 20 || {
 echo "FATAL: ext8fix failed (ord-20 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 25 || {
 echo "FATAL: ext8fix failed (ord-25 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 48 || {
 echo "FATAL: ext8fix failed (ord-48 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 54 || {
 echo "FATAL: ext8fix failed (ord-54 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 22 || {
 echo "FATAL: ext8fix failed (ord-22 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 43 || {
 echo "FATAL: ext8fix failed (ord-43 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 5 || {
 echo "FATAL: ext8fix failed (ord-5 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 31 || {
 echo "FATAL: ext8fix failed (ord-31 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 56 || {
 echo "FATAL: ext8fix failed (ord-56 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 36 || {
 echo "FATAL: ext8fix failed (ord-36 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 3 || {
 echo "FATAL: ext8fix failed (ord-3 ledger)"; exit 9; }
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 1 || {
 echo "FATAL: ext8fix failed (ord-1 ledger)"; exit 9; }
# ord-53 window DISABLED (boot-30 negative atom: the 25 seats render at
# iso-absent sites, c-only 52->77, t-only 146 unchanged; the wall = the
# O53-carrier seat-absorption class = surgery lane, not a ledger atom)
# ord-53 window RESTORED (S53 surgery landed at source: S1 RSP name ->
# O53B13CF.OBJ; S2 = DG_ANCHORS[53] 0x38CC; S3 = ledger_29 disp +4 x2;
# set ORD53_DISABLE=1 to skip)
if [ -z "${ORD53_DISABLE:-}" ]; then
python3 decomp/skel27/ext8fix.py --work "$WORK/SKEL27/OBJ" --ord 53 || {
 echo "FATAL: ext8fix failed (ord-53 ledger)"; exit 9; }
fi
CANON57="${CANON57:-/tmp/m16base/MAIN16-ext8.dll}"
[ -f "$CANON57" ] || CANON57="$WORK/SKEL27/MAIN16.DLL"
python3 decomp/skel27/order57_stamp.py --gen-manifest --cand "$CANON57" || {
  echo "FATAL: order57_stamp gen-manifest failed"; exit 9; }
python3 decomp/skel27/order57_stamp.py --cand "$CANON57" --outdir "$WORK/SKEL27/OBJ"
rc=$?; [ $rc -le 2 ] || { echo "FATAL: order57_stamp rc $rc"; exit 9; }
echo "order57_stamp rc=$rc (0 = 135/135 surgery tie expected, readout 020)"
echo "=== host window: fc9fix.py (ParksFinal /f cutover - the nine _TEXT far-call iso splices) ==="
python3 decomp/skel27/fc9fix.py "$WORK/SKEL27/OBJ" || {
 echo "FATAL: fc9fix failed (/f cutover)"; exit 9; }
echo "=== host window: fip48fix.py (ParksFinal - the 13 iso-side WIN87EM fd46 import clones) ==="
python3 decomp/skel27/fip48fix.py "$WORK/SKEL27/OBJ" || {
 echo "FATAL: fip48fix failed"; exit 9; }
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
echo "  python3 decomp/tools/ne_cmp.py iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 decomp/tools/fixdiff.py --ord 53 iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 decomp/tools/fixdiff.py --ord 8 iso_extract/MAIN16.DLL /tmp/s27out/MAIN16.DLL"
echo "  python3 decomp/tools/seg_test.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL"
echo "  python3 decomp/tools/app_probe.py --target iso_extract/MAIN16.DLL --seg 27 \\"
echo "      --candidate /tmp/s27out/MAIN16.DLL --atlas src/sprite/actor_manager.cpp"
echo "  python3 decomp/skel27/s27_extdefs.py $WORK/SKEL27/OBJ"
echo ""
echo "=== phase 3: DLL-plane close (DllClose lane, 2026-10-31, /tmp/dchandoff) ==="
# The boot product lands at the boot-35 canon law (55/57 images, NE
# tables equal, t-only 0/57) with five proven residue classes: seg-1
# trailing 00 pad (+1 B), O48TW9N fn9 codegen (+18 B) + its 14
# seat-absorption table twins, the ord-8 seat-0x0a74 duplicate-public
# form, the vendor row-ORDER law plane (56/57 tables), and the iso
# sector-map slack (+8 sectors at 6 gap points). dll_close.py closes
# every window in-memory, gates md5==iso + ne_cmp 57/57 + tail
# 976/976 at EQUAL tail_start + all 57 fixup tables byte-equal, then
# swaps in-place (tmp+rename; the raw product is never touched on a
# gate failure). Idempotent (already-closed short-circuit); rc != 0
# aborts (XCLOSE class).
grep -q "S27-DONE" "$WORK/SKEL27.LOG" 2>/dev/null || {
  echo "FATAL: phase 2 incomplete - close window skipped"; exit 9; }
python3 decomp/skel27/dll_close.py --work "$WORK/SKEL27" || {
  echo "FATAL: DLL-plane close failed (XCLOSE class)"; exit 9; }
md5 -q "$WORK/SKEL27/MAIN16.DLL"
