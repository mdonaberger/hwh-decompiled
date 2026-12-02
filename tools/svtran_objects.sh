# tools/svtran_objects.sh — compile the translator's lift (tools/svtran_lift.sh).
# Sourced by work/build_arm64_sp.sh and work/build_incr.sh once FLAGS, INC and OUT are set.
#
#   svtran_compile OUTDIR [SRC...]   no SRC: the whole lift and its HAL loader
#   svtran_wait OUTDIR               fail the build if one of them did not compile
#
# The lift's own runtime headers come first (its mem_layout.h, not the game's),
# its generated stub file is not linked (the HAL carries what it defines), and
# its objects take an svt_ prefix: its seg001 and _dispatch would otherwise
# overwrite the game's.
svtran_compile() {
    local out="$1"; shift
    local inc="-Iwork/svtran_lift/runtime $INC" f
    if [ $# -eq 0 ]; then
        for f in work/svtran_lift/src/*.c; do
            case "$f" in */_win16_stubs.c) ;; *) set -- "$@" "$f" ;; esac
        done
        set -- "$@" recomp/hal/svtran_lift.c
    fi
    SVTRAN_PIDS=()
    for f in "$@"; do
        "${CC:-clang}" -c $FLAGS $inc "$f" -o "$out/svt_$(basename "${f%.c}").o" &
        SVTRAN_PIDS+=($!)
    done
}

svtran_wait() {
    local p fail=0
    for p in "${SVTRAN_PIDS[@]}"; do wait "$p" || fail=1; done
    if [ "$fail" != 0 ]; then
        echo "BUILD FAILED: compile errors in the translator's lift (see above)" >&2
        rm -rf "$1"
        exit 1
    fi
}
