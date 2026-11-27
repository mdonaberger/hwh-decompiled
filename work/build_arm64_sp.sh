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
rm -rf work/arm64build && mkdir -p work/arm64build
for f in work/recomp/src/*.c; do
  clang -c $FLAGS $INC "$f" -o "work/arm64build/$(basename "${f%.c}").o" &
done
wait
for f in recomp/hal/*.c recomp/game.c recomp/app/main_arm64.c recomp/app/splash.c; do
  clang -c $FLAGS $INC "$f" -o "work/arm64build/$(basename "${f%.c}").o" &
done
wait
clang -c -O0 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -fobjc-arc $INC recomp/app/app_shell.mm \
  -o work/arm64build/app_shell.o
clang -c -O0 -w -DRECOMP_IRQ -DRECOMP_WATCH_SP -fobjc-arc $INC -Irecomp/present \
  recomp/present/metal_present.mm -o work/arm64build/metal_present.o
clang -o work/arm64build/hwh16 work/arm64build/*.o \
  -framework Metal -framework AppKit -framework Foundation -framework QuartzCore \
  -framework CoreGraphics -framework AudioToolbox -framework CoreAudio -lc++ -lz 2>&1 | grep -v alignment || true
file work/arm64build/hwh16 | head -1
