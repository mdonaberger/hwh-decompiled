#!/bin/bash
# tools/svtran_oracle.sh — run the REAL svtran.dll SVTextToPhon on stdin lines.
#
# Lifts svtran.dll on its own with the repo's NE lift — into
# work/svtran_oracle, never into work/recomp, whose lifted tree carries live
# probes — and links it with the app's CPU host (recomp/hal/cpu_platform.c)
# and KERNEL shims (recomp/hal/kernel16_mac.c), so the export runs on the same
# INITTASK / GlobalAlloc the game's lifted code does. The app's speech shim
# (recomp/hal/svtts_mac.c) is linked in too: SVTRAN_DIFFTEST=1 answers every
# line a second time through it.
#
#   tools/svtran_oracle.sh [LANGUAGE] [SIZE] < lines.txt
#
# One output line per input line: "<dx>:<ax>\t<buf>" — the export's answer
# and what it wrote. This is the measured reference for recomp/hal/svtts_mac.c's
# stand-in and for hwh-tts's text stages.
#
# kernel16_mac.c takes a few declarations from the game lift's generated
# runtime_api.h (svtran imports fewer KERNEL names); -include supplies them.
set -euo pipefail
cd "$(dirname "$0")/.."
PC=../pcrecomp
W=work/svtran_oracle
O=$W/build
BIN=$O/svtran_oracle

rebuild=0
for f in tools/svtran_oracle.c tools/svtran_oracle_kernels.h tools/svtran_oracle.sh \
         recomp/hal/kernel16_mac.c recomp/hal/cpu_platform.c recomp/hal/missing_stubs.c \
         recomp/hal/svtts_mac.c; do
    [ -f "$BIN" ] && [ "$f" -nt "$BIN" ] && rebuild=1
done
[ -f "$BIN" ] || rebuild=1
if [ ! -f "$W/mem_image.bin" ] || [ svtran.dll -nt "$W/mem_image.bin" ]; then
    rm -rf "$W"
    PCRECOMP_WIN16_IMPORTS=$PWD/analysis/win16_imports.json \
    python3 "$PC/tools/ne/ne_link.py" --work "$W" \
        --shims recomp/shims --shims "$PC/runtime/win16/host" svtran.dll
    rebuild=1
fi
if [ "$rebuild" = 1 ]; then
    mkdir -p "$O" && rm -f "$O"/*.o
    INC="-I$W/runtime -Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host -Irecomp/hal"
    FLAGS="-std=gnu17 -fgnu89-inline -O2 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM"
    # _win16_stubs.c is not linked: the host defines the three imports it
    # answers and already carries the rest of what it defines
    for f in "$W"/src/*.c recomp/hal/cpu_platform.c recomp/hal/svtts_mac.c tools/svtran_oracle.c; do
        [ "$(basename "$f")" = "_win16_stubs.c" ] && continue
        clang -c $FLAGS $INC "$f" -o "$O/$(basename "${f%.c}").o"
    done
    clang -c $FLAGS $INC -include tools/svtran_oracle_kernels.h recomp/hal/kernel16_mac.c \
        -o "$O/kernel16_mac.o"
    clang -c $FLAGS -fno-optimize-sibling-calls $INC recomp/hal/missing_stubs.c -o "$O/missing_stubs.o"
    clang -o "$BIN" "$O"/*.o -framework AudioToolbox -framework CoreAudio -framework CoreFoundation
fi

exec "$BIN" "$W/mem_image.bin" "${1:-1}" "${2:-0x2000}"
