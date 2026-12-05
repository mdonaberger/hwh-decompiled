#!/bin/bash
# Full arm64-native rebuild with the SP watch (bring-up tooling).
# Builds into a unique directory and swaps it in only when every compile
# and the link succeeded, so concurrent builds never clobber each other and
# a failed build never replaces the last good binary.
set -e
set -o pipefail
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
PC=../pcrecomp
FLAGS="-std=gnu17 -fgnu89-inline -O2 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -DRECOMP_WATCH_MEM"
INC="-Iwork/recomp/runtime -I$PC/runtime/win16 -I$PC/runtime/win16/host"
OUT="work/arm64build.$$"
rm -rf "$OUT" && mkdir -p "$OUT"

# compile_every PATTERN...: compile each matching file in parallel; fail if any fails
compile_every() {
    local pids=() f extra
    for f in "$@"; do
        extra=""
        # each stub stays a real call: the [stub] census reads its return address
        case "$f" in *missing_stubs.c) extra="-fno-optimize-sibling-calls" ;; esac
        clang -c $FLAGS $extra $INC "$f" -o "$OUT/$(basename "${f%.c}").o" &
        pids+=($!)
    done
    local p fail=0
    for p in "${pids[@]}"; do wait "$p" || fail=1; done
    if [ "$fail" != 0 ]; then echo "BUILD FAILED: compile errors (see above)" >&2; rm -rf "$OUT"; exit 1; fi
}

compile_every work/recomp/src/*.c
# recomp/hal/svtran_lift.c compiles with the translator's own headers below
HAL_SRC=""
for f in recomp/hal/*.c; do case "$f" in */svtran_lift.c) ;; *) HAL_SRC="$HAL_SRC $f" ;; esac; done
compile_every $HAL_SRC recomp/game.c recomp/app/main_arm64.c recomp/app/splash.c
# the SoftVoice translator, lifted beside the game (tools/svtran_lift.sh): the
# speech surface's SVTextToPhon is its export
[ -f work/svtran_lift/mem_image.bin ] || tools/svtran_lift.sh
. tools/svtran_objects.sh
svtran_compile "$OUT"
svtran_wait "$OUT"
# the AppKit shell, the tools and the Metal presenter: every .mm of the app,
# as build-macos.sh compiles them — the gate binary is the same program.
# (Until 2026-12-05 this compiled app_shell.mm alone, so the script stopped
# linking when the app gained its launcher, explorer, analyzer and video
# exporter, and the gates ran a binary of Dec 1.)
pids=()
for mm in recomp/app/*.mm; do
    clang -c -O0 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -fobjc-arc $INC -Irecomp/present "$mm" \
      -o "$OUT/$(basename "${mm%.mm}").o" &
    pids+=($!)
done
clang -c -O0 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -fobjc-arc $INC -Irecomp/present \
  recomp/present/metal_present.mm -o "$OUT/metal_present.o" &
pids+=($!)
for p in "${pids[@]}"; do
    wait "$p" || { echo "BUILD FAILED: ObjC++ compile errors (see above)" >&2; rm -rf "$OUT"; exit 1; }
done

if ! clang -o "$OUT/hwh16" "$OUT"/*.o \
     -framework Metal -framework AppKit -framework Foundation -framework QuartzCore \
     -framework CoreGraphics -framework CoreText -framework AudioToolbox -framework CoreAudio \
     -framework UniformTypeIdentifiers -framework AVFoundation -framework CoreMedia \
     -framework CoreVideo -framework Security -framework CoreServices -weak_framework MetalFX \
     -lc++ -lz -Wl,-stack_size,0x20000000 > /tmp/hwh_link.log 2>&1; then
    grep -v alignment /tmp/hwh_link.log || true
    echo "BUILD FAILED: link errors" >&2
    rm -rf "$OUT"
    exit 1
fi
grep -v alignment /tmp/hwh_link.log || true

rm -rf work/arm64build.prev
[ -d work/arm64build ] && mv work/arm64build work/arm64build.prev
mv "$OUT" work/arm64build
file work/arm64build/hwh16 | head -1
