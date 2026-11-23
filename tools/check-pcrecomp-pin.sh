#!/bin/sh
# Guard: fail loudly if the vendored pcrecomp clone is stale or missing the
# LP64 CRC fix. Run before any difftest16/ne_link invocation (or via make).
set -e
PC="${PCRECOMP_DIR:-$(cd "$(dirname "$0")/../.." && pwd)/pcrecomp}"
PIN="7c07a0b42059b6dc4313d9b4ebded6f7a72db8f3"  # upstream base

# The pin is upstream 7c07a0b + 5 patches (LP64 CRC, LAR/VERR helpers,
# CS-read rejection, HWH purge table, UNLIFTED seed class, LoadLibrary stem dedup) carried at
# tools/pcrecomp-patches/. Both the base and the patched state are
# acceptable; anything else is stale.
head="$(git -C "$PC" rev-parse HEAD)"
case "$head" in
    "$PIN")
        if ! grep -q 'uint32_t crc = 0' "$PC/tools/lift/difftest16.py"; then
            echo "FATAL: clone at pin but lacks the LP64 CRC fix" >&2
            echo "  fix: git -C $PC am tools/pcrecomp-patches/0001-*.patch" >&2
            exit 1
        fi ;;
    06d7117*|b0d1121*|c147c32*|da3f718*|2bf7172*|2d294ed*|7a5781b*|0f52883*)
        ;; # pin + patches: the working state
    *)
        echo "FATAL: pcrecomp HEAD $head is neither the pin nor pin+patches" >&2
        exit 1 ;;
esac
if ! grep -q 'uint32_t crc = 0' "$PC/tools/lift/difftest16.py"; then
    echo "FATAL: pcrecomp clone lacks the LP64 CRC fix" >&2
    echo "  fix: git -C $PC am tools/pcrecomp-patches/0001-*.patch" >&2
    exit 1
fi
echo "pcrecomp pin OK ($head = pin + patches)"
