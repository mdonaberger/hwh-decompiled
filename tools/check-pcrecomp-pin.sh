#!/bin/sh
# Guard: fail loudly if the vendored pcrecomp clone is stale or missing the
# LP64 CRC fix. Run before any difftest16/ne_link invocation (or via make).
set -e
PC="${PCRECOMP_DIR:-$(cd "$(dirname "$0")/../.." && pwd)/pcrecomp}"
PIN="7c07a0b42059b6dc4313d9b4ebded6f7a72db8f3"  # upstream base

# The working state is the pin + ALL 7 patches at tools/pcrecomp-patches/
# (HEAD 7a5781b). A fresh clone follows the fix hint below; intermediate
# states are stale and refuse, so a partial `git am` cannot pass as OK.
head="$(git -C "$PC" rev-parse HEAD)"
PATCHED="7a5781b36be73ebc8c2d907c6b8bf5a049c9fc0b"
case "$head" in
    "$PATCHED") ;;
    "$PIN")
        echo "FATAL: pcrecomp is at the bare pin - the 7 local patches are missing" >&2
        echo "  fix: git -C $PC am tools/pcrecomp-patches/*.patch" >&2
        exit 1 ;;
    *)
        echo "FATAL: pcrecomp HEAD $head is neither the patched state ($PATCHED) nor the pin" >&2
        echo "  fix: git -C $PC checkout $PIN && git -C $PC am tools/pcrecomp-patches/*.patch" >&2
        exit 1 ;;
esac
if ! grep -q 'uint32_t crc = 0' "$PC/tools/lift/difftest16.py"; then
    echo "FATAL: pcrecomp clone lacks the LP64 CRC fix" >&2
    echo "  fix: git -C $PC am tools/pcrecomp-patches/0001-*.patch" >&2
    exit 1
fi
echo "pcrecomp pin OK ($head = pin + patches)"
