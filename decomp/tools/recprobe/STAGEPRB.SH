#!/bin/sh
# STAGEPRB.SH - host-side staging for the 004-record-probe harness
# (throwaway scaffolding; STAGEPROBE.SH discipline).
# Touches ONLY work/RECPRB/** and work/RECPRB.BAT - never the SKEL27
# wires, never the kit cells, never link A or link B.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
mkdir -p "$W/RECPRB/SRC" "$W/RECPRB/OBJ" "$W/RECPRB/DEF"
cp "$SDIR/RECPRBC.C"    "$W/RECPRB/SRC/"
cp "$SDIR/RECPRBA.ASM" "$SDIR/RECPRBB.ASM" "$SDIR/RECPRBD.ASM" \
   "$SDIR/RECPRBP.ASM"  "$W/RECPRB/"
cp "$SDIR/RECPRB.RSP"  "$SDIR/RECLNK.RSP" "$SDIR/RECLNK2.RSP" "$W/RECPRB/"
cp "$SDIR/RECPRB.DEF"  "$W/RECPRB/DEF/"
# DEF CRLF law: TLINK (DOS) needs CRLF BETWEEN DEF statements - exit 9
# on any LF-terminated line (the DEF DRIFT gate).
DEF="$W/RECPRB/DEF/RECPRB.DEF"
if [ "$(tr -cd '\r' < "$DEF" | wc -c)" -ne "$(tr -cd '\n' < "$DEF" | wc -c)" ]; then
  echo "DEF CRLF FAIL: $DEF (LF terminators - TLINK needs CRLF between statements)"
  exit 9
fi
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/RECPRB.BAT" > "$W/RECPRB.BAT"
# staging md5 manifest (one verify per stage)
echo "--- recprb staged manifest (md5) ---"
for f in SRC/RECPRBC.C RECPRBA.ASM RECPRBB.ASM RECPRBD.ASM RECPRBP.ASM \
         RECPRB.RSP RECLNK.RSP RECLNK2.RSP DEF/RECPRB.DEF; do
  printf "%s  %s\n" "$(md5 -q "$W/RECPRB/$f")" "$f"
done
printf "%s  RECPRB.BAT\n" "$(md5 -q "$W/RECPRB.BAT")"
echo "--- next: sh decomp/tools/recprobe/RUNPRB.SH (CEO boots); then ---"
echo "--- python3 decomp/tools/recprobe/measure_recforms.py --all ---"
