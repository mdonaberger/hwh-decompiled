#!/bin/sh
# STAGE.SH — host-side staging for the Phase E loader-shell VM window
# (LDSHELL.EXE: the MAIN16.DLL load gate's shell, phasee-instruments doc).
# Run at window start, then boot with any verified Win3.1 testbed launcher
# (the window that runs this also gates; see loadgate.sh --dll).
# D: == ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work (verified mapping, phase3-viability-prep §7).
# DOS 8.3 WALL (recovery-window law; boot-1 finding: the 9-char
# LOADSHELL spelling is invisible to the guest — IF NOT EXIST never saw
# the staged RSP): VM-pipeline names are LDSHELL.* under D:\LDSHELL.
# The repo keeps the canonical LOADSHELL.* names (host-side only).
# Touches ONLY work/LDSHELL/** and work/LOADER.BAT — never D:\SKEL\*,
# D:\S27\*, D:\WBUILD*, D:\OBJ, D:\RSP, D:\CRT.*, or any other state.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
rm -rf "$W/LDSHELL"
mkdir -p "$W/LDSHELL/OBJ" "$W/LDSHELL/MAP" "$W/LDSHELL/DEF"
cp "$SDIR/LOADSHELL.C"   "$W/LDSHELL/LDSHELL.C"
cp "$SDIR/LOADSHELL.RSP" "$W/LDSHELL/LDSHELL.RSP"
cp "$SDIR/DEF/LOADSHELL.DEF" "$W/LDSHELL/DEF/LDSHELL.DEF"
# COMMAND.COM GOTO-label safety: stage the batch CRLF (repo copy stays LF)
awk '{printf "%s\r\n", $0}' "$SDIR/LOADER.BAT" > "$W/LOADER.BAT"
echo staged:
ls -R "$W/LDSHELL"
echo "--- after the VM link (LDSHELL.EXE in $W/LDSHELL/), gate: ---"
echo "  ~/Developer/forge.mitch.science/hwh-decompiled/.vm/qemu/src/loadgate.sh LDSHELL.EXE --dll"
