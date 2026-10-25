#!/bin/sh
# STAGETU.SH - host-side staging for the TU48 one-boot probe
# (ticket 002-tu48-probe; STAGE2B.SH discipline).
# Touches ONLY .vm/work/TU48/** + .vm/work/TU48.BAT - never the
# skel27/skel43 wires, never the kit cells, never link A or link B.
# Sources are the READ-ONLY src2/tu/ prototype files (TUScope's
# TU48P.C + TU48{P,Z,O,G}.RSP are copied verbatim, never modified).
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$SDIR/../../.." && pwd)"
W="$ROOT/.vm/work"
mkdir -p "$W/TU48/SRC" "$W/TU48/OBJ" "$W/TU48/DEF"
cp "$ROOT/src2/tu/TU48P.C"                                    "$W/TU48/SRC/"
cp "$ROOT/src2/tu/TU48P.RSP" "$ROOT/src2/tu/TU48Z.RSP" \
   "$ROOT/src2/tu/TU48O.RSP" "$ROOT/src2/tu/TU48G.RSP" \
   "$ROOT/src2/tu/TU48LNK.RSP"                                "$W/TU48/"
# DEF CRLF law: TLINK (DOS) needs CRLF BETWEEN DEF statements - exit 9
# on any LF-terminated line (the DEF DRIFT gate).  Convert, then gate.
awk '{printf "%s\r\n", $0}' "$ROOT/src2/tu/TU48.DEF" > "$W/TU48/DEF/TU48.DEF"
DEF="$W/TU48/DEF/TU48.DEF"
if [ "$(tr -cd '\r' < "$DEF" | wc -c)" -ne "$(tr -cd '\n' < "$DEF" | wc -c)" ]; then
  echo "DEF CRLF FAIL: $DEF (LF terminators - TLINK needs CRLF between statements)"
  exit 9
fi
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$ROOT/src2/tu/TU48.BAT" > "$W/TU48.BAT"
# staging md5 manifest (one verify per stage)
echo "--- tu48 staged manifest (md5) ---"
for f in SRC/TU48P.C TU48P.RSP TU48Z.RSP TU48O.RSP TU48G.RSP \
         TU48LNK.RSP DEF/TU48.DEF; do
  printf "%s  %s\n" "$(md5 -q "$W/TU48/$f")" "$f"
done
printf "%s  TU48.BAT\n" "$(md5 -q "$W/TU48.BAT")"
echo "--- next: sh src2/probe/tu48/RUNTU.SH (CEO boots); then ---"
echo "--- python3 src2/probe/tu48/adjudicate_tu48.py --all ---"
