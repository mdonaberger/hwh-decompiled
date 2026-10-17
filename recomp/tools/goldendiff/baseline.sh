#!/bin/sh
# baseline.sh — frozen goldendiff baseline procedure (ticket 030).
#
# Usage: tools/goldendiff/baseline.sh <play> [--freeze]
#   gate (default): render + diff + cmp vs the frozen baseline (exit 1 on diff)
#   --freeze: overwrite the frozen baseline + meta (re-freeze law only)
#
# Procedure (MUST NOT drift; changes require re-baselining + AMENDMENT in
# .taskloom/OBJECTIVE.md):
#   1. Render the recomp session with the PINNED flags below.
#   2. goldendiff at 250x125 luminance (sips resampler is part of the
#      procedure) with --start 396 (original playback start) and a
#      disk-backed luma cache under recomp/target/gd-cache (gitignored).
#   3. --freeze writes golden/baselines/<play>.perframe.txt + <play>.meta.json;
#      the default (gate) mode renders + diffs + CMPs against the frozen
#      baseline instead — byte-identical or exit 1.
#
# Baseline numbers live in golden/baselines/. CHAIN: 54.4996 (fitted-camera
# era) -> 54.2436 (font fix) -> 46.30 (slice 13c: camera REMOVED — decomp
# proves no scene-scale math exists; the fitted rect was a wrong-model
# artifact) -> 44.4337 (slice 24: overlay 1:1) -> 43.6823 (slice 26: 10px oracle
# font) -> 43.36 (slice 29d: count-grouped shot placement) -> 41.18 (slice 29e:
# actor anchor = top-left placement + depth scale) -> 40.74 (slice 31: name→ACTR
# cast mapping) -> 36.1746 (slice 32c: overlay draw pos = fg.anchor − bg.anchor
# [gworld-relative]; template-NCC + MAE grid measured; HWH_FG_OFF/FG_POS/ACTOR_DY
# probes closed the alternatives — see ticket 016 slice 32c) -> 36.7436
# (slice 33f: K registration + 13px×0.90 atlas under the anchor-CANCEL law)
# -> 34.9666 (slice 33g: VERBATIM-anchor law — engine FUN_10f0_3e52 adds
# cache[0x14]/[0x16] verbatim, net top-left = record + anchor + K, K=(59,29);
# beats the dscale-era 36.1746 with correct no-resize art; see ticket 016 33g).
# Render flags above = the current frozen procedure.
#
# AMENDMENT 2 (2026-10-10): golden side now content-cropped+resampled to
# recomp canvas geometry before the common 250×125 — removes the OS-chrome
# penalty (21.3% of v1 residual) and the 2.2%x/7.5%y aspect stretch that
# biased registration; v1 chain preserved below, v2 chain starts at the
# re-baseline number (--crop-golden 16,48,1296,964, game-window content
# rect of the 1308×978 golden capture).
set -e
cd "$(dirname "$0")/../../.."   # repo root

PLAY="${1:?usage: baseline.sh <play>}"
GOLDEN_CROP=""
case "$PLAY" in
  bioclass)
    SCRIPT="bioclass.hhi"
    FLAGS="--fps 30 --bg 600"
    LUT="golden/macos9/sessions/original-bioclass/durations.json"
    FONT="golden/macos9/sessions/original-bioclass/font/font.bin"
    GOLDEN="golden/macos9/sessions/original-bioclass/frames"
    START=396
    GOLDEN_CROP="16,48,1296,964"
    ;;
  *) echo "unknown play: $PLAY (no pinned flags yet)" >&2; exit 2 ;;
esac
OUT="golden/baselines"
CACHE="recomp/target/gd-cache"
RENDER="recomp/target/gd-render-$PLAY"
MODE=check
[ "${2:-}" = "--freeze" ] && MODE=freeze
mkdir -p "$OUT" "$CACHE"

echo "== render ($SCRIPT $FLAGS) =="
(cd recomp && cargo run --release -p hwh-app --bin play_hhi -- \
  "../$SCRIPT" "../$RENDER" $FLAGS \
  --font "../$FONT" --lut "../$LUT") > "$RENDER/render.log" 2>&1
tail -1 "$RENDER/render.log"
# ENGINE GATE (2026-10-17, wave-33): a baseline may only be struck from a
# sidecar-engine render. A mouth-blind fallback (espeak-ng/Null: the
# svtts-sidecar binary absent) silently changes viseme frames — the wave-32
# freeze carried an uncommitted-binary render and this assert is the
# recurrence guard. Also proves the binary actually rebuilt from this tree.
grep -q "SVTTS speech engine up" "$RENDER/render.log" \
  || { echo "ENGINE-GATE-FAIL: sidecar engine did not come up (see $RENDER/render.log)"; exit 1; }

echo "== diff (start=$START, golden crop: ${GOLDEN_CROP:-none}) =="
CROP_ARGS=""
if [ -n "$GOLDEN_CROP" ]; then
  CROP_ARGS="--crop-golden $GOLDEN_CROP"
fi
(cd recomp && ./target/release/goldendiff \
  "../$RENDER/frames" "../$GOLDEN" --start "$START" --cache "../$CACHE" \
  $CROP_ARGS \
  --out "../$RENDER/check.perframe.txt")

# Gate check (default): the fresh perframe must be byte-identical to the
# frozen baseline. --freeze re-baselines (re-freeze law: all plays improve
# or hold; documented in PROGRESS.md).
if [ "$MODE" = check ]; then
  if cmp -s "$RENDER/check.perframe.txt" "$OUT/$PLAY.perframe.txt"; then
    echo "GATE-BYTE-IDENTICAL: $PLAY perframe matches the frozen baseline"
    exit 0
  fi
  echo "GATE-FAIL: $PLAY perframe differs from $OUT/$PLAY.perframe.txt" >&2
  echo "  (re-baseline only per the re-freeze law; pass --freeze)" >&2
  exit 1
fi
cp "$RENDER/check.perframe.txt" "$OUT/$PLAY.perframe.txt"

COMMIT=$(git rev-parse --short HEAD 2>/dev/null || echo uncommitted)
MEAN=$(sed -n 's/^pairs \([0-9]*\)$/pairs \1/p; s/^mean \([0-9.]*\)$/mean \1/p' \
  "$OUT/$PLAY.perframe.txt" | tr '\n' ' ')
BIN_SHA=$(shasum -a 256 recomp/target/release/play_hhi | cut -c1-16)
RENDER_FLAGS="$FLAGS --font $FONT --lut $LUT" GOLDEN_CROP="$GOLDEN_CROP" BIN_SHA="$BIN_SHA" python3 - "$OUT/$PLAY.meta.json" "$PLAY" "$COMMIT" "$MEAN" "$START" <<'PYEOF'
import json, os, sys, datetime
path, play, commit, mean, start = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4].split(), sys.argv[5]
pairs = int(mean[1]) if len(mean) > 1 else None
mae = float(mean[3]) if len(mean) > 3 else None
resampler = "sips --resampleHeightWidth 125 250 (frozen; u8 luma cache)"
if os.environ.get("GOLDEN_CROP"):
    resampler = ("sips bmp crop " + os.environ["GOLDEN_CROP"]
                 + " -> --resampleHeightWidth 455 640 -> " + resampler)
json.dump({
    "play": play,
    "date": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
    "commit": commit,
    "render_flags": os.environ["RENDER_FLAGS"],
    "diff_start": int(start),
    "resampler": resampler,
    "pairs": pairs,
    "mean_mae": mae,
    "engine": "svtts-sidecar",
    "play_hhi_sha256_16": os.environ.get("BIN_SHA"),
}, open(path, "w"), indent=2)
print(f"baseline written: {path} (pairs={pairs}, mean={mae})")
PYEOF
