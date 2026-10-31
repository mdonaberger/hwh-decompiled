#!/bin/sh
# STAGE.SH - host-side staging for the seg-27 full-segment link window.
# Run ONCE at window start (after director clearance), then boot with:
#   sh decomp/skel27/RUN.SH    (or: dosbox-x -conf decomp/skel27/dosbox-x-s27.conf)
# D: == ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work  (verified mapping, phase3-viability-prep 7)
# Touches ONLY work/SKEL27/** and work/SKEL27.BAT - never D:\WBUILD.*,
# D:\OBJ, D:\RSP, D:\CRT.*, D:\SKEL*, D:\VIAB*, the LINKONLY marker, or any
# other window's state.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
VIAB=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/viab
mkdir -p "$W/SKEL27/OBJ" "$W/SKEL27/SRC" "$W/SKEL27/DEF"
# band sources: 18 drafts from decomp/app (MID12DA + MO1C36 ride along ONLY
# as text-include payloads; they are NOT compiled standalone) + the probe
# TU from decomp/viab + the stub TU
for f in MNE075A MTC0C6A MCI0CC2 MID12DA MEI1380 PSC1594 PSR1698 PSD1706 \
         MAA17C7 MA18B2 MCD1968 MTL1A18 MM1A68 POP1AE2 MO1C36 FS1C99 \
         MF1CE0 SC1D7B; do
  cp "$APP/$f.CPP" "$W/SKEL27/SRC/"
done
cp "$VIAB/ACTR10D0.CPP" "$W/SKEL27/SRC/"
cp "$SDIR/EXT27.CPP"    "$W/SKEL27/SRC/"
# scaffold: TASM segments, entry stub, DEF, RSPs, compile RSPs
cp "$SDIR"/SEG27A.ASM "$SDIR"/SEG27AO.ASM "$SDIR"/SEG27B.ASM "$W/SKEL27/"
cp "$SDIR"/EXT27A.ASM "$W/SKEL27/"
cp "$SDIR"/G27A.ASM "$SDIR"/G27B.ASM "$SDIR"/G27C.ASM "$SDIR"/G27D.ASM \
   "$SDIR"/G27E.ASM "$SDIR"/G27F.ASM "$SDIR"/DT27.ASM "$W/SKEL27/"
cp "$SDIR"/SKELD27.C "$W/SKEL27/"
cp "$SDIR"/S27APP.RSP "$SDIR"/S27EH.RSP "$SDIR"/S27STB.RSP "$W/SKEL27/"
cp "$SDIR"/S27-A.RSP "$SDIR"/S27-B.RSP "$W/SKEL27/"
cp "$SDIR"/S27.DEF "$W/SKEL27/DEF/"
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/S27.BAT" > "$W/SKEL27.BAT"
# staging md5 verify (one verify per boot; compare against this manifest)
echo "--- staged manifest (md5) ---"
( cd "$W/SKEL27" && find . -type f -name "*.CPP" -o -type f -name "*.ASM" \
  -o -type f -name "*.RSP" -o -type f -name "*.C" -o -type f -name "*.DEF" ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/SKEL27/$f")" "$f"
  done
printf "%s  SKEL27.BAT\n" "$(md5 -q "$W/SKEL27.BAT")"
echo "--- next: sh decomp/skel27/RUN.SH ; then copy out + gate ---"
