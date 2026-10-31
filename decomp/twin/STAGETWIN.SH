#!/bin/sh
# STAGETWIN.SH - host-side staging for the ord-43 FIRST TWIN LINK
# (dgroup-s1-boot 2026-10-21; executor DgroupLink). Touches ONLY
# work/TWIN/** and work/DGDGATE.BAT. Run ONCE, then the VM owner boots:
#   sh decomp/build/run_vm.sh TWIN/DGDONE.FLG 600
# (or chain `D:\TWIN\DGDGATE.BAT` into the window's own batch).
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
TWIN=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/twin
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
mkdir -p "$W/TWIN/OBJ" "$W/TWIN/SRC" "$W/TWIN/DEF"
# the staged TU kit (DgroupS1, parse-clean 4/4) + the WinMain fix
for f in DGDDE.CPP DGDDS.CPP DGDDT.CPP DGREC.CPP; do
  cp "$TWIN/$f" "$W/TWIN/SRC/"
done
cp "$SDIR/DGMAIN.C" "$W/TWIN/SRC/"
# the RTL 8.0 C0W (BCRTL8 drop: Copyright 1995 + the CodeGuard _DATA block
# the target renders at [0x0076,0x01BA)) + its COMMON16 includes, isolated
# from the band's RTL 6.5 flow (TASM.CFG pins C:\BCRTL\RTLINC\COMMON16)
cp "$SDIR/C0WG.ASM" "$W/TWIN/SRC/"
mkdir -p "$W/TWIN/INC"
cp /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BCRTL8/RTLINC/COMMON16/* "$W/TWIN/INC/"
# RSPs: compile cell + 4 link cells (2 full-DEF + 2 P19S-fallback)
cp "$SDIR"/DGCMP.RSP "$SDIR"/DGH16.RSP "$SDIR"/DGUNL.RSP \
  "$SDIR"/DGH16B.RSP "$SDIR"/DGUNLB.RSP "$W/TWIN/"
# DEFs: the twin tree's staged full DEFs + the P19S-verbatim fallback
cp /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/HH16.DEF   "$W/TWIN/DEF/"
cp /Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/UNLOCK.DEF "$W/TWIN/DEF/"
printf 'DATA PRELOAD MOVEABLE MULTIPLE\r\nSTACKSIZE 8192\r\n' > "$W/TWIN/DEF/DGSIMPLE.DEF"
# COMMAND.COM CRLF law: batch staged CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/DGDGATE.BAT" > "$W/DGDGATE.BAT"
# 8.3 audit: every staged base must be <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
for f in "$W/TWIN"/SRC/* "$W/TWIN"/*.RSP "$W/TWIN"/DEF/* "$W"/DGDGATE.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"
# line-length audit: no RSP line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' "$W/TWIN"/*.RSP; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi
# staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$W/TWIN" && find . -type f \( -name "*.CPP" -o -name "*.C" -o -name "*.RSP" -o -name "*.DEF" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/TWIN/$f")" "$f"
  done
printf "%s  DGDGATE.BAT\n" "$(md5 -q "$W/DGDGATE.BAT")"
echo "--- next: sh decomp/build/run_vm.sh TWIN/DGDONE.FLG 600 ; then ---"
echo "---   python3 decomp/tools/dgroup_fixups.py exe ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/TWIN/DGH16.EXE ---"
echo "---   python3 decomp/tools/dgroup_fixups.py exe ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/TWIN/DGUNL.EXE ---"
