#!/bin/sh
# STAGEWIN2.SH - host-side staging for the CMPWIN2 window (rtl8-adopt
# 2026-10-21). Mirrors STAGEWIN.SH; touches ONLY work/CMPWIN2/** and
# work/CMPWIN2.BAT (never SKEL27, never the session-4 CMPWIN tree).
#   - the five re-rendered modules (decomp/app, parse-clean per
#     varargs-fix 2026-10-21 sec.2)
#   - GA0048 + TT025C + MC3A0 (the -Vs re-price + the must-hold rows)
#   - the six probe variants (decomp/skel27/probe, parse-clean)
# Boot: sh decomp/skel27/RUNCMPWIN2.SH
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
mkdir -p "$W/CMPWIN2/OBJ" "$W/CMPWIN2/SRC"
# the five re-renders + the price/must-hold rows
for f in FD07BA EB0B10 EC1354 ED1814 EG1CA2 GA0048 TT025C MC3A0; do
  cp "$APP/$f.CPP" "$W/CMPWIN2/SRC/"
done
# the six probe variants (V1/V3 off EB0B10, V2 off EG1CA2, E2 off
# EC1354, V5 off FD07BA/ED1814)
for f in "$SDIR"/probe/*.CPP; do
  cp "$f" "$W/CMPWIN2/SRC/"
done
# RSPs + batch (CRLF for COMMAND.COM; repo copies stay LF)
cp "$SDIR"/CMPW2E.RSP "$SDIR"/CMPW2T.RSP "$SDIR"/CMPW2W.RSP "$SDIR"/CMPW2G.RSP \
  "$SDIR"/CMPW2V1.RSP "$SDIR"/CMPW2V2.RSP "$SDIR"/CMPW2V3.RSP \
  "$SDIR"/CMPW2E2.RSP "$SDIR"/CMPW2V5.RSP "$SDIR"/CMPW2V5B.RSP "$W/CMPWIN2/"
awk '{printf "%s\r\n", $0}' "$SDIR/CMPWIN2.BAT" > "$W/CMPWIN2.BAT"
# 8.3 audit: every staged base <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
for f in "$W/CMPWIN2"/SRC/* "$W/CMPWIN2"/*.RSP "$W"/CMPWIN2.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"
# line-length audit: no RSP line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' "$W/CMPWIN2"/*.RSP; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi
# staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$W/CMPWIN2" && find . -type f \( -name "*.CPP" -o -name "*.RSP" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/CMPWIN2/$f")" "$f"
  done
printf "%s  CMPWIN2.BAT\n" "$(md5 -q "$W/CMPWIN2.BAT")"
echo "staged: $(ls "$W/CMPWIN2/SRC" | wc -l | tr -d ' ') CPP (expect 14)"
echo "--- next: sh decomp/skel27/RUNCMPWIN2.SH ; then score ---"
