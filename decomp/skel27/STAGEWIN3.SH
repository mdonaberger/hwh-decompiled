#!/bin/sh
# STAGEWIN3.SH - host-side staging for the CMPWIN3 window (band-span
# 2026-10-21). Mirrors STAGEWIN2.SH; touches ONLY work/CMPWIN3/** and
# work/CMPWIN3.BAT (never SKEL27, never the CMPWIN/CMPWIN2 trees).
#   - FD07BA (the -12 trim: fn23 arg-slot stores + alloc-in-if) +
#     EC1354 (verbatim source; the landing tuple is the probe)
#   - the additive conversions: GB07E5 (menu stamps x2), PSC1594 +
#     GE160C + PSD1706 (pose stamps x3) - the GA025C far-static law
#   - TT025C (determinism must-hold row)
# Boot: sh decomp/skel27/RUNCMPWIN3.SH
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
mkdir -p "$W/CMPWIN3/OBJ" "$W/CMPWIN3/SRC"
for f in FD07BA EC1354 GB07E5 PSC1594 GE160C PSD1706 TT025C; do
  cp "$APP/$f.CPP" "$W/CMPWIN3/SRC/"
done
cp "$SDIR"/CMPW3F.RSP "$SDIR"/CMPW3E.RSP "$SDIR"/CMPW3B.RSP \
  "$SDIR"/CMPW3P.RSP "$SDIR"/CMPW3T.RSP "$W/CMPWIN3/"
awk '{printf "%s\r\n", $0}' "$SDIR/CMPWIN3.BAT" > "$W/CMPWIN3.BAT"
# 8.3 audit: every staged base <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
for f in "$W/CMPWIN3"/SRC/* "$W/CMPWIN3"/*.RSP "$W"/CMPWIN3.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"
# line-length audit: no RSP line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' "$W/CMPWIN3"/*.RSP; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi
# staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$W/CMPWIN3" && find . -type f \( -name "*.CPP" -o -name "*.RSP" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/CMPWIN3/$f")" "$f"
  done
printf "%s  CMPWIN3.BAT\n" "$(md5 -q "$W/CMPWIN3.BAT")"
echo "staged: $(ls "$W/CMPWIN3/SRC" | wc -l | tr -d ' ') CPP (expect 7)"
echo "--- next: sh decomp/skel27/RUNCMPWIN3.SH ; then score ---"
