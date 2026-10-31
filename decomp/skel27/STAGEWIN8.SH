#!/bin/sh
# STAGEWIN8.SH - host-side staging for the CMPWIN8 window (2026-10-27:
# the ord-53 band-ladder TRANCHE 3, lanes T3a/T3b/T3c per readout 035
# §6).  Mirrors the STAGEWIN7 discipline; touches ONLY work/CMPWIN8/**
# and work/CMPWIN8.BAT (never the CMPWIN..CMPWIN7 trees, never the
# S27CUT link inputs).  STEM DISCOVERY: every decomp/skel27/CMPW8_<S>.RSP
# pairs with decomp/skel27/O53T33<S>.C (S = <cellIdx><letter>, 2 chars;
# 8.3-legal); the BAT is GENERATED here (CRLF) from the discovered set
# - lanes author sources + tuples ONLY, never this file.  Compile-only.
#   - staging integrity: staged copy md5 == repo source md5
#   - 8.3 audit; 126-col audit for every RSP; per-OBJ FAIL gates in BAT
# Boot (CEO-owned): sh decomp/skel27/RUNCMPWIN8.SH
# Dry-gate after the boot: python3 decomp/skel27/o53_ladder_gate.py
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
SRC=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/skel27
mkdir -p "$W/CMPWIN8/OBJ" "$W/CMPWIN8/SRC"
rm -rf "$W/CMPWIN8/SRC"/* "$W/CMPWIN8"/*.RSP 2>/dev/null || true
# stem discovery: CMPW8_<S>.RSP -> O53T33<S>.C
STEMS=""
for r in "$SRC"/CMPW8_*.RSP; do
  [ -e "$r" ] || continue
  b=$(basename "$r" .RSP); s=${b#CMPW8_}
  case "$s" in ??|0Z) ;; *) echo "STEM FORM FAIL: $b (suffix 2 chars; the seat is 0Z)"; exit 9;; esac
  stem_c="O53T33$s.C"; [ "$s" = "0Z" ] && stem_c="O53T25CZ.C"
  [ -f "$SRC/$stem_c" ] || { echo "STEM PAIR FAIL: no $stem_c for $b"; exit 9; }
  STEMS="$STEMS $s"
done
[ -n "$STEMS" ] || { echo "NO-T3-STEMS: zero CMPW8_*.RSP in the tree"; exit 9; }
echo "stems:${STEMS}"
for s in $STEMS; do
  stem_c="O53T33$s.C"; [ "$s" = "0Z" ] && stem_c="O53T25CZ.C"
  cp "$SRC/$stem_c" "$W/CMPWIN8/SRC/"
  cur=$(md5 -q "$SRC/$stem_c")
  if [ "$(md5 -q "$W/CMPWIN8/SRC/$stem_c")" != "$cur" ]; then
    echo "STAGE INTEGRITY FAIL: $stem_c"; exit 9
  fi
  cp "$SRC/CMPW8_$s.RSP" "$W/CMPWIN8/"
done
# BAT generation (CRLF, DOS-safe printf quoting per the CMPWIN7 body law)
BAT="$W/CMPWIN8.BAT"
first=$(echo $STEMS | awk '{print $1}')
{
  printf '@echo off\r\n'
  printf 'echo CMPWIN8-START > D:\\CMPWIN8.LOG\r\n'
  printf 'if not exist D:\\CMPWIN8\\CMPW8_%s.RSP echo NO-STAGE >> D:\\CMPWIN8.LOG\r\n' "$first"
  printf 'if not exist D:\\CMPWIN8\\CMPW8_%s.RSP goto done\r\n' "$first"
  printf 'if not exist D:\\CMPWIN8\\OBJ md D:\\CMPWIN8\\OBJ >nul\r\n'
  printf 'del D:\\CMPWIN8\\OBJ\\*.OBJ >nul\r\n'
  printf 'rem ==== CMPWIN8 (2026-10-27): the ord-53 band-ladder TRANCHE 3\r\n'
  printf 'rem ==== (035 sec.6, lanes T3a/T3b/T3c): cells 0000-13C0 code+data\r\n'
  printf 'rem ==== stems, generated from the discovered tuple set. ==== \r\n'
  for s in $STEMS; do
    obj_c="O53T33$s"; [ "$s" = "0Z" ] && obj_c="O53T25CZ"
    printf 'rem ---- CMPW8_%s.RSP: %s.C\r\n' "$s" "$obj_c"
    printf 'C:\\BORLAND\\BIN\\BCC.EXE @D:\\CMPWIN8\\CMPW8_%s.RSP >> D:\\CMPWIN8.LOG\r\n' "$s"
    printf 'if not exist D:\\CMPWIN8\\OBJ\\%s.OBJ echo FAIL CC-%s >> D:\\CMPWIN8.LOG\r\n' "$obj_c" "$obj_c"
  done
  printf 'echo CMPWIN8-DONE >> D:\\CMPWIN8.LOG\r\n'
  printf ':done\r\nexit\r\n'
} > "$BAT"
# 8.3 audit: every staged filename must be 8.3-safe
bad=0
for f in "$W/CMPWIN8/SRC"/* "$W/CMPWIN8"/*.RSP "$BAT"; do
  b=$(basename "$f"); stem=${b%.*}; ext=${b##*.}
  case "$b" in *.*) [ ${#stem} -le 8 ] && [ ${#ext} -le 3 ] || { echo "8.3 FAIL: $b"; bad=1; } ;; esac
done
# 126-col audit for every RSP
for s in $STEMS; do
  n=0
  while IFS= read -r line; do
    n=$((n+1))
    [ ${#line} -le 126 ] || { echo "RSP 126-col FAIL: CMPW8_$s.RSP line $n"; bad=1; }
  done < "$SRC/CMPW8_$s.RSP"
done
[ "$bad" -eq 0 ] || exit 9
echo "--- staged manifest (md5) ---"
for s in $STEMS; do
  obj_c="O53T33$s"; [ "$s" = "0Z" ] && obj_c="O53T25CZ"
  printf "%s  %s.C\n" "$(md5 -q "$SRC/${obj_c}.C")" "$obj_c"
  printf "%s  CMPW8_%s.RSP\n" "$(md5 -q "$W/CMPWIN8/CMPW8_$s.RSP")" "$s"
done
printf "%s  CMPWIN8.BAT (CRLF, generated)\n" "$(md5 -q "$BAT")"
echo "--- next: sh decomp/skel27/RUNCMPWIN8.SH (CEO-run boot); then ---"
echo "--- python3 decomp/skel27/o53_ladder_gate.py  (host-side dry gate) ---"
