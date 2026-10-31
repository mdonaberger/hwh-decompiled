#!/bin/sh
# STAGEWIN6.SH - host-side staging for the CMPWIN6 window (2026-10-27:
# the ord-53 band-ladder PILOT, lane BccPilot).  Mirrors the STAGEWIN5
# discipline; touches ONLY work/CMPWIN6/** and work/CMPWIN6.BAT (never
# SKEL27 work trees, never the CMPWIN..CMPWIN5 trees, never the S27CUT
# link inputs).  1 TU (O53T25C.CPP, app tuple + -zCSEG53C, compile-only).
#   - staging integrity: staged copy md5 == repo source md5
#   - 8.3 audit, per-OBJ FAIL gate lives in the BAT
#   - 126-col audit for the RSP line
# Boot (CEO-owned, request in the readout): sh decomp/skel27/RUNCMPWIN6.SH
# Dry-gate after the boot: python3 decomp/skel27/o53_band_gate.py
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
SRC=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/skel27/O53T25C.CPP
SRCA=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/skel27/O53T25A.CPP
mkdir -p "$W/CMPWIN6/OBJ" "$W/CMPWIN6/SRC"
rm -rf "$W/CMPWIN6/SRC"/* "$W/CMPWIN6"/*.RSP 2>/dev/null || true
cp "$SRC" "$SRCA" "$W/CMPWIN6/SRC/"
cur=$(md5 -q "$SRC")
cura=$(md5 -q "$SRCA")
if [ "$(md5 -q "$W/CMPWIN6/SRC/O53T25C.CPP")" != "$cur" ]; then
  echo "STAGE INTEGRITY FAIL: O53T25C.CPP"; exit 9
fi
if [ "$(md5 -q "$W/CMPWIN6/SRC/O53T25A.CPP")" != "$cura" ]; then
  echo "STAGE INTEGRITY FAIL: O53T25A.CPP"; exit 9
fi
cp "$SDIR"/CMPW6T25.RSP "$SDIR"/CMPW6TO.RSP \
   "$SDIR"/CMPW6TA.RSP "$SDIR"/CMPW6TC.RSP "$W/CMPWIN6/"
awk '{ printf "%s\r\n", $0 }' "$SDIR/CMPWIN6.BAT" > "$W/CMPWIN6.BAT"
# 8.3 audit: every staged filename must be 8.3-safe
bad=0
for f in "$W/CMPWIN6/SRC"/* "$W/CMPWIN6"/*.RSP "$W/CMPWIN6.BAT"; do
  b=$(basename "$f"); stem=${b%.*}; ext=${b##*.}
  case "$b" in *.*) [ ${#stem} -le 8 ] && [ ${#ext} -le 3 ] || { echo "8.3 FAIL: $b"; bad=1; } ;; esac
done
# 126-col audit for the RSP
while IFS= read -r line; do
  [ ${#line} -le 126 ] || { echo "RSP 126-col FAIL"; bad=1; }
done < "$SDIR/CMPW6T25.RSP"
[ "$bad" -eq 0 ] || exit 9
echo "--- staged manifest (md5) ---"
printf "%s  O53T25C.CPP\n" "$cur"
printf "%s  O53T25A.CPP\n" "$cura"
printf "%s  CMPW6T25.RSP\n" "$(md5 -q "$W/CMPWIN6/CMPW6T25.RSP")"
printf "%s  CMPW6TO.RSP\n" "$(md5 -q "$W/CMPWIN6/CMPW6TO.RSP")"
printf "%s  CMPW6TA.RSP\n" "$(md5 -q "$W/CMPWIN6/CMPW6TA.RSP")"
printf "%s  CMPW6TC.RSP\n" "$(md5 -q "$W/CMPWIN6/CMPW6TC.RSP")"
printf "%s  CMPWIN6.BAT (CRLF)\n" "$(md5 -q "$W/CMPWIN6.BAT")"
echo "--- next: sh decomp/skel27/RUNCMPWIN6.SH (CEO-run boot); then ---"
echo "--- python3 decomp/skel27/o53_band_gate.py  (host-side dry gate) ---"
