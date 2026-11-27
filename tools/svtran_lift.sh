#!/bin/bash
# tools/svtran_lift.sh — lift svtran.dll for the app to carry beside its own
# lift, and for tools/svtran_oracle.sh to run.
#
# The app's lift (work/recomp) cannot be regenerated without losing the probes
# its tree carries, so the translator is lifted on its own and rebased onto
# its own selectors (tools/svtran_rebase.py): work/svtran_lift holds its image,
# its sources (svt_segNNN_XXXX) and its runtime headers. The arm64 build
# compiles work/svtran_lift/src/*.c; nothing here is tracked.
set -euo pipefail
cd "$(dirname "$0")/.."
PC=../pcrecomp
W=work/svtran_lift
BASE=0x2000   # recomp/hal/svtran_lift.h carries the same number

rm -rf "$W"
PCRECOMP_WIN16_IMPORTS=$PWD/analysis/win16_imports.json \
python3 "$PC/tools/ne/ne_link.py" --work "$W" \
    --shims recomp/shims --shims "$PC/runtime/win16/host" svtran.dll
python3 tools/svtran_rebase.py --work "$W" --sel-base "$BASE"
