#!/bin/bash
# tools/svtran_oracle.sh — run the REAL svtran.dll SVTextToPhon on stdin lines.
#
# Runs svtran.dll exactly as the arm64 app does: tools/svtran_lift.sh lifts it
# on its own and rebases it (work/svtran_lift — never work/recomp, whose lifted
# tree carries live probes), and this links that tree with the app's CPU host,
# KERNEL shims and loader (recomp/hal/cpu_platform.c, kernel16_mac.c,
# missing_stubs.c, svtran_lift.c). SVTRAN_DIFFTEST=1 answers every line a
# second time through the app's speech surface (recomp/hal/svtts_mac.c).
#
#   tools/svtran_oracle.sh [LANGUAGE] [SIZE] < lines.txt
#
# One output line per input line: "<dx>:<ax>\t<buf>" — the export's answer
# and what it wrote. This is the measured reference for hwh-tts: the sidecar
# reads this buffer.
#
# kernel16_mac.c takes one declaration from the game lift's generated
# runtime_api.h (svtran imports fewer KERNEL names); -include supplies it.
set -euo pipefail
cd "$(dirname "$0")/.."
PC=../pcrecomp
W=work/svtran_lift
O=$W/build
BIN=$O/svtran_oracle

rebuild=0
for f in tools/svtran_oracle.c tools/svtran_oracle_kernels.h tools/svtran_oracle.sh \
         recomp/hal/kernel16_mac.c recomp/hal/cpu_platform.c recomp/hal/missing_stubs.c \
         recomp/hal/svtts_mac.c recomp/hal/svtran_lift.c recomp/hal/svtran_lift.h; do
    [ -f "$BIN" ] && [ "$f" -nt "$BIN" ] && rebuild=1
done
[ -f "$BIN" ] || rebuild=1
if [ ! -f "$W/mem_image.bin" ] || [ svtran.dll -nt "$W/mem_image.bin" ] \
   || [ tools/svtran_rebase.py -nt "$W/mem_image.bin" ]; then
    tools/svtran_lift.sh
    rebuild=1
fi
if [ "$rebuild" = 1 ]; then
    mkdir -p "$O" && rm -f "$O"/*.o
    INC="-I$W/runtime -Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host -Irecomp/hal"
    FLAGS="-std=gnu17 -fgnu89-inline -O2 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM"
    # _win16_stubs.c is not linked: the HAL carries everything it defines
    for f in "$W"/src/*.c recomp/hal/cpu_platform.c recomp/hal/svtran_lift.c \
             recomp/hal/svtts_mac.c tools/svtran_oracle.c; do
        case "$(basename "$f")" in _win16_stubs.c) continue ;; esac
        clang -c $FLAGS $INC "$f" -o "$O/$(basename "${f%.c}").o"
    done
    clang -c $FLAGS $INC -include tools/svtran_oracle_kernels.h recomp/hal/kernel16_mac.c \
        -o "$O/kernel16_mac.o"
    clang -c $FLAGS -fno-optimize-sibling-calls $INC recomp/hal/missing_stubs.c -o "$O/missing_stubs.o"
    clang -o "$BIN" "$O"/*.o -framework AudioToolbox -framework CoreAudio -framework CoreFoundation
fi

exec "$BIN" "$W/mem_image.bin" "${1:-1}" "${2:-0x2000}"
