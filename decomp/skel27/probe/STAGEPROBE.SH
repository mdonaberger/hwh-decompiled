#!/bin/sh
# STAGEPROBE.SH - host-side staging for the 002-s1-fpprobe probe link
# (throwaway scaffolding; mirrors STAGECUT.SH discipline).
# Touches ONLY work/PROBE/** and work/PROBE.BAT - never the SKEL27
# wires, never the seg-1 cells.  Run once before RUNPROBE.SH.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
mkdir -p "$W/PROBE/SRC" "$W/PROBE/OBJ" "$W/PROBE/DEF"
cp "$SDIR/PROBEFP.C"    "$W/PROBE/SRC/"
cp "$SDIR/PROBESTB.ASM" "$W/PROBE/"
cp "$SDIR/PROBE.RSP"    "$SDIR/PROBELNK.RSP" "$W/PROBE/"
cp "$SDIR/PROBE.DEF"    "$W/PROBE/DEF/"
# DEF CRLF law (RUNBOOK43 sec.0): TLINK (DOS) needs CRLF BETWEEN DEF
# statements - exit 9 on any LF-terminated line (the DEF DRIFT gate).
DEF="$W/PROBE/DEF/PROBE.DEF"
if [ "$(tr -cd '\r' < "$DEF" | wc -c)" -ne "$(tr -cd '\n' < "$DEF" | wc -c)" ]; then
  echo "DEF CRLF FAIL: $DEF (LF terminators - TLINK needs CRLF between statements)"
  exit 9
fi
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/PROBE.BAT" > "$W/PROBE.BAT"
# staging md5 manifest (one verify per stage)
echo "--- probe staged manifest (md5) ---"
for f in SRC/PROBEFP.C PROBESTB.ASM PROBE.RSP PROBELNK.RSP DEF/PROBE.DEF; do
  printf "%s  %s\n" "$(md5 -q "$W/PROBE/$f")" "$f"
done
printf "%s  PROBE.BAT\n" "$(md5 -q "$W/PROBE.BAT")"
echo "--- next: sh decomp/skel27/probe/RUNPROBE.SH (CEO boots) ; then ---"
echo "--- python3 decomp/skel27/probe/measure_fp_fixups.py $W/PROBE/PROBE.DLL ---"
