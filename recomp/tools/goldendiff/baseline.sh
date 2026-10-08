#!/bin/sh
# baseline.sh — frozen goldendiff baseline procedure (ticket 030).
#
# Usage: tools/goldendiff/baseline.sh <play>     (bioclass is the only play
#                                                 with a golden capture)
#
# Procedure (MUST NOT drift; changes require re-baselining + AMENDMENT in
# .taskloom/OBJECTIVE.md):
#   1. Render the recomp session with the PINNED flags below.
#   2. goldendiff at 250x125 luminance (sips resampler is part of the
#      procedure) with --start 396 (original playback start) and a
#      disk-backed luma cache under recomp/target/gd-cache (gitignored).
#   3. Write golden/baselines/<play>.perframe.txt + <play>.meta.json.
#
# Baseline numbers live in golden/baselines/. CHAIN: 54.4996 (fitted-camera
# era) -> 54.2436 (font fix) -> 46.30 (slice 13c: camera REMOVED — decomp
# proves no scene-scale math exists; the fitted rect was a wrong-model
# artifact) -> 44.4337 (slice 24: overlay 1:1) -> 43.6823 (slice 26: 10px oracle font).
# Render flags above = the current frozen procedure.
set -e
cd "$(dirname "$0")/../../.."   # repo root

PLAY="${1:?usage: baseline.sh <play>}"
case "$PLAY" in
  bioclass)
    SCRIPT="bioclass.hhi"
    FLAGS="--fps 30 --bg 600"
    LUT="golden/macos9/sessions/original-bioclass/durations.json"
    FONT="golden/macos9/sessions/original-bioclass/font/font.bin"
    GOLDEN="golden/macos9/sessions/original-bioclass/frames"
    START=396
    ;;
  *) echo "unknown play: $PLAY (no pinned flags yet)" >&2; exit 2 ;;
esac

OUT="golden/baselines"
CACHE="recomp/target/gd-cache"
RENDER="recomp/target/gd-render-$PLAY"
mkdir -p "$OUT" "$CACHE"

echo "== render ($SCRIPT $FLAGS) =="
(cd recomp && cargo run --release -p hwh-app --bin play_hhi -- \
  "../$SCRIPT" "../$RENDER" $FLAGS \
  --font "../$FONT" --lut "../$LUT") | tail -1

echo "== diff (start=$START) =="
(cd recomp && ./target/release/goldendiff \
  "../$RENDER/frames" "../$GOLDEN" --start "$START" --cache "../$CACHE" \
  --out "../$OUT/$PLAY.perframe.txt")

COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo uncommitted)
MEAN=$(sed -n 's/^pairs \([0-9]*\)$/pairs \1/p; s/^mean \([0-9.]*\)$/mean \1/p' \
  "$OUT/$PLAY.perframe.txt" | tr '\n' ' ')
RENDER_FLAGS="$FLAGS --font $FONT --lut $LUT" python3 - "$OUT/$PLAY.meta.json" "$PLAY" "$COMMIT" "$MEAN" "$START" <<'PYEOF'
import json, os, sys, datetime
path, play, commit, mean, start = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4].split(), sys.argv[5]
pairs = int(mean[1]) if len(mean) > 1 else None
mae = float(mean[3]) if len(mean) > 3 else None
json.dump({
    "play": play,
    "date": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
    "commit": commit,
    "render_flags": os.environ["RENDER_FLAGS"],
    "diff_start": int(start),
    "resampler": "sips --resampleHeightWidth 125 250 (frozen; u8 luma cache)",
    "pairs": pairs,
    "mean_mae": mae,
}, open(path, "w"), indent=2)
print(f"baseline written: {path} (pairs={pairs}, mean={mae})")
PYEOF
