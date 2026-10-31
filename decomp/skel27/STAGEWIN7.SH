#!/bin/sh
# STAGEWIN7.SH - host-side staging for the CMPWIN7 window (2026-10-27:
# the ord-53 band-ladder TRANCHE 1+2, lane BccLadder).  Mirrors the
# STAGEWIN6 discipline; touches ONLY work/CMPWIN7/** and
# work/CMPWIN7.BAT (never the CMPWIN..CMPWIN6 trees, never the S27CUT
# link inputs).  ELEVEN TUs (O53T32Z/A/B/C/D/E + the T2 six
# O53T32F/I/G/J/H/K .C), compile-only.
#   - staging integrity: staged copy md5 == repo source md5
#   - 8.3 audit, per-OBJ FAIL gates live in the BAT
#   - 126-col audit for every RSP
# Boot (CEO-owned, request in readout 014): sh decomp/skel27/RUNCMPWIN7.SH
# Dry-gate after the boot: python3 decomp/skel27/o53_ladder_gate.py
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
SRC=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/skel27
STEMS="Z A B C D E F I G J H K"
mkdir -p "$W/CMPWIN7/OBJ" "$W/CMPWIN7/SRC"
rm -rf "$W/CMPWIN7/SRC"/* "$W/CMPWIN7"/*.RSP 2>/dev/null || true
for s in $STEMS; do
  cp "$SRC/O53T32$s.C" "$W/CMPWIN7/SRC/"
  cur=$(md5 -q "$SRC/O53T32$s.C")
  if [ "$(md5 -q "$W/CMPWIN7/SRC/O53T32$s.C")" != "$cur" ]; then
    echo "STAGE INTEGRITY FAIL: O53T32$s.C"; exit 9
  fi
done
for s in $STEMS; do
  cp "$SRC/CMPW7T3$s.RSP" "$W/CMPWIN7/"
done
awk '{ printf "%s\r\n", $0 }' "$SDIR/CMPWIN7.BAT" > "$W/CMPWIN7.BAT"
# 8.3 audit: every staged filename must be 8.3-safe
bad=0
for f in "$W/CMPWIN7/SRC"/* "$W/CMPWIN7"/*.RSP "$W/CMPWIN7.BAT"; do
  b=$(basename "$f"); stem=${b%.*}; ext=${b##*.}
  case "$b" in *.*) [ ${#stem} -le 8 ] && [ ${#ext} -le 3 ] || { echo "8.3 FAIL: $b"; bad=1; } ;; esac
done
# 126-col audit for every RSP
for s in $STEMS; do
  while IFS= read -r line; do
    [ ${#line} -le 126 ] || { echo "RSP 126-col FAIL: CMPW7T3$s.RSP"; bad=1; }
  done < "$SRC/CMPW7T3$s.RSP"
done
[ "$bad" -eq 0 ] || exit 9
echo "--- staged manifest (md5) ---"
for s in $STEMS; do
  printf "%s  O53T32%s.C\n" "$(md5 -q "$SRC/O53T32$s.C")" "$s"
  printf "%s  CMPW7T3%s.RSP\n" "$(md5 -q "$W/CMPWIN7/CMPW7T3$s.RSP")" "$s"
done
printf "%s  CMPWIN7.BAT (CRLF)\n" "$(md5 -q "$W/CMPWIN7.BAT")"
echo "--- next: sh decomp/skel27/RUNCMPWIN7.SH (CEO-run boot); then ---"
echo "--- python3 decomp/skel27/o53_ladder_gate.py  (host-side dry gate) ---"
