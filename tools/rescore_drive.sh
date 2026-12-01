#!/bin/bash
# work/rescore_drive.sh — the stock click route, unlocked, speaking, captured
# per presented tick: the drive the re-score tables were measured with.
#
#   work/rescore_drive.sh [PLAY.HHI] [OUTDIR] [SECONDS]
#
# work/golden_drive.sh's speaking configuration (the launcher's four research
# flags, the audio device off: the silent clock is deterministic and the
# utterances are the same), the play named for the lobby's title list, and
# the two clicks a user makes — the title, then Play — from the boot.
set -uo pipefail
cd "$(cd "$(dirname "$0")/.." && pwd)"
PLAY="${1:-PHILNED.HHI}"
OUT="${2:-/tmp/hh-rescore}"
SECONDS_="${3:-215}"
BIN="work/arm64build/hwh16"
[ -x "$BIN" ] || { echo "no $BIN" >&2; exit 1; }
rm -rf "$OUT" && mkdir -p "$OUT"
# No RECOMP_KICK_PUMP here: the stock click route arms the pump itself, and
# the one-shot kick, fired mid-play from the host's pump, is what stands behind
# the intermittent "Runtime Error: Stack Overflow" (2 of 5 unpaced runs with
# it, 0 of 2 without; the pump it forces re-enters the RTL's message loop).
export RECOMP_TICK_FIX=1 RECOMP_BAND_COMPOSITE=1 RECOMP_SEND_CREATE=1
export RECOMP_SKIP_LOGO=1 RECOMP_PLAY_REQUEST="$PLAY" RECOMP_CAPTURE="$OUT"
export RECOMP_AUDIO=0 RECOMP_EXIT_AFTER_MS=$((SECONDS_ * 1000))   # the seam is set below: RECOMP_CAPTURE_AT_SCRIPT_CLICK=2, the Play click — the event the masters' tick 0 marks (neither the cut detector, which fires late on a play that opens on a dark stage, nor the title stamp, which comes ~9 s before the click)
export HWH_TTS_SESSION=port/target/release/sv-session RECOMP_LOG_TTS=1
export RECOMP_INPUT_FROM_BOOT=1
export RECOMP_INPUT_SCRIPT="19.5:click,576,126;25.5:click,131,445"
# The masters' clock (the owner's acceptance test, 2026-12-01): the Play click
# is the seam on both sides, and each narration's sync notes are posted on the
# master's caption timeline (recomp/pacing/<play>.caption_schedule.tsv, made by
# tools/caption_schedule.py). RECOMP_PACING=0 runs the engine's own pacing.
STEM=$(printf '%s' "$PLAY" | sed 's/\.[Hh][Hh][Ii]$//' | tr 'A-Z' 'a-z')
if [ "${RECOMP_PACING:-1}" != 0 ] && [ -f "recomp/pacing/$STEM.caption_schedule.tsv" ]; then
export RECOMP_CAPTURE_AT_SCRIPT_CLICK=2 RECOMP_PACING_ANCHOR=2
export HWH_PACING_LUT="recomp/pacing/$STEM.caption_schedule.tsv"
else
export RECOMP_CAPTURE_AT_SCRIPT_CLICK=2
fi
"$BIN" > "$OUT/run.log" 2>&1
echo "exit=$? frames=$(ls "$OUT/frames" 2>/dev/null | wc -l | tr -d ' ')"
grep -o '\[capture\] play opened at t0=[0-9]* ms' "$OUT/run.log" | tail -1
grep -o 'sv-session: served [0-9]* request(s)' "$OUT/run.log" | tail -1
