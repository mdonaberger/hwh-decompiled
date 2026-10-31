#!/bin/sh
# STAGE.SH — host-side staging for the Phase C skeleton VM window.
# Run this ONCE at window start (after director clearance), then boot with:
#   dosbox-x -conf decomp/skel/dosbox-x-skel.conf   (or the harness equivalent)
# D: == ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work  (verified mapping, phase3-viability-prep §7)
# Touches ONLY work/SKEL/** and work/SKEL.BAT — never D:\WBUILD.BAT,
# D:\OBJ, D:\RSP, D:\CRT.*, the LINKONLY marker, or any CRT state.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
mkdir -p "$W/SKEL/OBJ" "$W/SKEL/MAP" "$W/SKEL/DEF"
cp "$SDIR/SKELW.C"      "$W/SKEL/"
cp "$SDIR/SKELD.C"      "$W/SKEL/"
cp "$SDIR/SKELD2.C"     "$W/SKEL/"
cp "$SDIR/SKELSEG.ASM"  "$W/SKEL/"
cp "$SDIR/SKELSEGD.ASM" "$W/SKEL/"
cp "$SDIR"/RSP/*.RSP    "$W/SKEL/"
cp "$SDIR"/DEF/*.DEF    "$W/SKEL/DEF/"
mkdir -p "$W/SKEL/PROBE"
cp "$SDIR"/PROBE/*      "$W/SKEL/PROBE/"
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/SKEL.BAT" > "$W/SKEL.BAT"
echo staged:
ls -R "$W/SKEL" | head -40
echo "--- next turn: boot VM, then copy out and gate: ---"
echo "  cp $W/SKEL/{HH16.EXE,HH16B.EXE,UNLOCK.EXE,UNLKB.EXE,MAIN16.DLL,M16B.DLL,M16WEP.DLL,M16WB.DLL} /tmp/skelout/"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/HH16.EXE  /tmp/skelout/HH16.EXE"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/MAIN16.DLL /tmp/skelout/MAIN16.DLL"
echo "  python3 decomp/tools/ne_cmp.py iso_extract/UNLOCK.EXE /tmp/skelout/UNLOCK.EXE"
