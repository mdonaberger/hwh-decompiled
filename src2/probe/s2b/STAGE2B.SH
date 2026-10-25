#!/bin/sh
# STAGE2B.SH - host-side staging for the 004-s2bprobe harness
# (throwaway scaffolding; STAGEPRB.SH discipline).
# Touches ONLY work/S2BPROBE/** and work/S2BPROBE.BAT - never the
# skel27/skel43 wires, never the kit cells, never link A or link B.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
mkdir -p "$W/S2BPROBE/OBJ" "$W/S2BPROBE/DEF"
cp "$SDIR/S2BD.ASM" "$SDIR/S2BM.ASM" "$SDIR/S2BS.ASM" "$SDIR/S2BG.ASM" \
   "$SDIR/S2BH.ASM" "$SDIR/S2BP.ASM"                 "$W/S2BPROBE/"
cp "$SDIR/S2BLNK.RSP"                                "$W/S2BPROBE/"
cp "$SDIR/S2B.DEF"                                   "$W/S2BPROBE/DEF/"
# DEF CRLF law: TLINK (DOS) needs CRLF BETWEEN DEF statements - exit 9
# on any LF-terminated line (the DEF DRIFT gate).
DEF="$W/S2BPROBE/DEF/S2B.DEF"
if [ "$(tr -cd '\r' < "$DEF" | wc -c)" -ne "$(tr -cd '\n' < "$DEF" | wc -c)" ]; then
  echo "DEF CRLF FAIL: $DEF (LF terminators - TLINK needs CRLF between statements)"
  exit 9
fi
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/S2B.BAT" > "$W/S2BPROBE.BAT"
# staging md5 manifest (one verify per stage)
echo "--- s2bprobe staged manifest (md5) ---"
for f in S2BD.ASM S2BG.ASM S2BM.ASM S2BS.ASM S2BH.ASM S2BP.ASM \
         S2BLNK.RSP DEF/S2B.DEF; do
  printf "%s  %s\n" "$(md5 -q "$W/S2BPROBE/$f")" "$f"
done
printf "%s  S2BPROBE.BAT\n" "$(md5 -q "$W/S2BPROBE.BAT")"
echo "--- next: sh src2/probe/s2b/RUN2B.SH (CEO boots); then ---"
echo "--- python3 src2/probe/s2b/adjudicate_s2b.py --all ---"
