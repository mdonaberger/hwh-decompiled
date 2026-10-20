# COLD RE-FREEZE RUNBOOK — goldendiff pins (bioclass HARD gate + the corpus four)

Written 2026-10-19 (wave 62) from: `recomp/target/w58-resid/FINDINGS.md` §5.1 (the hazard),
`recomp/target/w59-docket/DOCKET.md` §2 + §4 (the guard + the τ-band GO packet),
`recomp/tools/goldendiff/baseline.sh` (gate/freeze mechanics), and
`recomp/tools/goldendiff/src/main.rs` (cache keying). Every command below was checked against
those sources and against the live cache listing. Pins at writing: **bioclass 8.5206 @1689 ·
demo 3.4342 @181 · 005 5.0950 @281 · philned 4.8723 @506 · jjfood 7.8665 @435**.

## 0. When this runbook may run

Only under an owner ruling, one of:

- the **bioclass τ-band GO** (docket §4) — its protocol requires this re-freeze (`baseline.sh
  bioclass --freeze` restamp); or
- the **metric-chain fix** (docket §3, option i) — all five pins re-freeze in that cycle; or
- a **standalone cold re-freeze order** (docket §2, option B).

Outside those rulings do nothing. Interim law until then: `recomp/target/gd-cache` is
append-only and untouchable, and the bioclass gate passes only because the warm cache serves
freeze-era entries (that dependency is exactly what this runbook retires).

## 1. The hazard, precisely — what "cold" actually does

1. **Key law** (`main.rs` `cache_key` + `crop_cache_tag`): every disk luma entry is
   `{file_name}.{len}.{mtime_secs}{tag}.luma`, where `tag` is empty for the v1 chain (no
   `--crop-golden`) and `-cx0,y0,x1,y1` for a cropped (v2) run. Lookups are exact-filename;
   luma is computed **only on a read miss** and then written; an entry that is present is never
   recomputed or rewritten. The cache is therefore append-only and procedure-partitioned by
   construction.
2. **What is on disk for bioclass today** (verified by listing `recomp/target/gd-cache`):
   1,689 golden v2 entries `p*.jpg.<len>.<mtime>-c16,48,1296,964.luma` (exactly the pin's pair
   count) plus 2,085 untagged v1-era `p*.jpg.<len>.<mtime>.luma` entries. Among the v1 entries
   sit parse-fix-era bioclass entries whose content is the **v1 one-step chain, vertically
   flipped** (§5.1's "v1-era flipped entries").
3. **The pin-vs-truth gap**: the frozen bioclass perframe was struck 2026-10-17 with those warm
   v2 entries serving golden luma. A fresh v2 compute (current code + current sips) reproduces
   the frozen rows only to **Δ≈5e-4** — verified g396 +0.0005, g1196 −0.0004, g2084 ±0.0000,
   g1500 −0.0021. The w57/w58 gates passed only because the warm cache kept serving the
   freeze-era entries.
4. **Consequence**: any cache-miss cold path — fresh clone, disk-pressure purge (this project
   has hit 100% disk twice), or a new chain's new keys — computes fresh luma and shifts the
   perframe in the 4th decimal, so `cmp` against the warm-struck pin **fails** (`GATE-FAIL`)
   with a byte-innocent engine. Pairings can move too: the ±4-frame best-match window
   (`main.rs`) breaks ties by first minimum, so 5e-4 luma drift can flip tie pairs (col 2
   changes), not just MAE digits.
5. **Therefore**: the freeze step must **re-strike the pins from a cold golden compute** — both
   `golden/baselines/<play>.perframe.txt` AND `<play>.meta.json` rewritten from the fresh diff.
   Re-rendering alone proves nothing (the gate still CMPs bytes), and re-freezing warm
   (`--freeze` with stale entries served) retires nothing: the pin just re-strikes the same
   warm-dependent numbers.

## 2. Ground rules (NEVER)

1. Never delete, move aside, rename, "back up", or bulk-clear `recomp/target/gd-cache`. The
   only cache operation anywhere in this runbook is Path B's surgical eviction of exactly the
   asserted key set (§6.3), immediately followed by the recompute that rewrites those same
   keys. Moving the dir aside is forbidden twice over: it is unnecessary (the key law already
   partitions procedures — a new chain simply gets new filenames), and it strands the warm
   entries the other plays' pins still reproduce from until their own re-freeze.
2. Never `touch` or rewrite anything under `golden/`: `len` and `mtime` are part of the cache
   key, so touching a capture file silently orphans every cache entry for it.
3. Never run goldendiff over bioclass **without** `--crop-golden` (the v1 chain): the v1-key
   entries hold vertically flipped luma and a v1 run would serve them. All v1-era entries are
   inert for v2 runs (tag mismatch → different filename → never read) — leave them on disk
   forever.
4. Never freeze from a fallback-engine render: the sidecar gate
   (`grep -q "SVTTS speech engine up" <render>/render.log`) must pass or nothing freezes
   (wave-32 recurrence guard, wave-33 law).
5. Never point manual freeze renders at the census-cited dirs (`gd-render-bioclass`,
   `gd-w57b-jjfood`, `gd-w57c-*`, `gd-w58-*`) — their frames are cited attribution pixels
   (w58-resid §1.1). Freeze into fresh `gd-refreeze-<play>` dirs. (`baseline.sh`'s own use of
   `gd-render-bioclass` is its pinned procedure — leave it alone.)
6. Never re-freeze bioclass twice in one cycle (the pin moves at most once per freeze cycle —
   the interleaving rule). Corpus plays first, bioclass last.
7. Never `baseline.sh <corpus play> [--freeze]`: only bioclass has pinned flags in the script;
   every other play hits `unknown play` and exits 2. Corpus freezes are the manual §6.2 flow.
8. Nothing under `recomp/target/` is ever committed.

## 3. Pick the path

| | Path A — new chain keys | Path B — same chain, surgical eviction |
|---|---|---|
| Trigger | the metric-chain fix is in the cycle (docket §3 i): crop/resample chain changes ⇒ new `--crop-golden` ⇒ new tag ⇒ **all-new keys** | τ-band-only (engine-side hunks, chain unchanged) or standalone order |
| Cold mechanics | automatic: every golden entry under the new tag is a miss; the freeze computes fresh end-to-end. Old entries remain on disk, inert under their old keys | keys are unchanged, so a plain freeze re-serves stale entries and retires nothing; the only lever is absence — evict exactly the play's stale procedure-tagged golden keys, then freeze (the freeze's misses rewrite those exact keys with fresh values; the cache self-heals) |
| Cache ops | none | one eviction of exactly 1,689 asserted bioclass golden v2 keys (§6.3) |
| Rollback | complete: revert the code, `git checkout` the baselines — old keys/entries untouched, every gate green exactly as before | **caveat**: after eviction the historical warm-struck pin is no longer reproducible; file-level rollback alone leaves the gate red by design (see §8) |

If both the chain fix and the τ-band are in one cycle, use Path A and land both inside it —
that is the docket's "spend the pins-move budget once".

## 4. Prerequisites

```sh
export PATH="$HOME/.cargo/bin:$PATH"
cd recomp && cargo build --release -p hwh-app -p goldendiff && cd ..
# -p goldendiff matters: it is a separate workspace crate; -p hwh-app alone does not build it.
# baseline.sh and every diff below use recomp/target/release/goldendiff.
```

Suite must be green before and after: `cargo +stable test --workspace` (rustup stable only —
homebrew rust is dyld-broken); 0 failures (1806/0 at this runbook's writing).

The svtts-sidecar binary must be present or every render fails the engine gate (§2.4) — fix
the environment first, never freeze around it.

## 5. Pre-flight — confirm the warm regime, then reproduce §5.1 harmlessly

```sh
# (a) the gate as-is MUST be green (warm regime, pre-cycle sanity):
tools/goldendiff/baseline.sh bioclass          # expect: GATE-BYTE-IDENTICAL

# (b) cold compute into a SCRATCH cache (outside the repo; the shared cache is untouched).
#     This reuses the port frames the gate run just wrote:
(cd recomp && ./target/release/goldendiff \
  "../target/gd-render-bioclass/frames" \
  "../golden/macos9/sessions/original-bioclass/frames" \
  --start 396 --cache /tmp/gd-cold-verify \
  --crop-golden 16,48,1296,964 \
  --out "../target/gd-cold-verify.perframe.txt")

cmp recomp/target/gd-cold-verify.perframe.txt golden/baselines/bioclass.perframe.txt
# EXPECT: differs (byte cmp FAILS) — this is §5.1 reproduced with zero mutation.

paste <(awk 'NR>2{print $3}' recomp/target/gd-cold-verify.perframe.txt) \
      <(awk 'NR>2{print $3}' golden/baselines/bioclass.perframe.txt) \
| awk '{d=$1-$2; if(d<0)d=-d; if(d>m)m=d; s+=d; n++} END{printf "n=%d mean|d|=%.4f max|d|=%.4f\n", n, s/n, m}'
# EXPECT: mean|d| in the 5e-4 class, max ≈ 2e-3 (the g1500 τ-band row). Rows are "g r mae"
# from line 3 (plain-mode writer: header is "pairs N" + "mean X.XXXX").
```

If the pre-flight instead comes back byte-identical (mean|d| = 0), the warm entries already
match a fresh compute — the hazard self-resolved; run Path A only if the chain is changing and
skip Path B entirely.

## 6. The re-freeze — five plays (corpus four first, bioclass last, once)

### 6.1 Per-play parameters (verbatim from the frozen metas + baseline.sh)

All plays: font `golden/macos9/sessions/original-bioclass/font/font.bin`; corpus golden crop
`--crop-golden 316,84,957,539` (AMENDMENT-2 stage rect); bioclass crop `16,48,1296,964` is
pinned inside `baseline.sh`.

| play | script | extra render flags | manifest (diff) | pin (mean @pairs) |
|---|---|---|---|---|
| 005 | `example hhi/005.hhi` | `--fps 30 --lut golden/macos9/sessions/user-corpus-captures/005-lut/durations.json --capture-start-frame 0 --render-clamp-tick 20000` | `golden/macos9/sessions/user-corpus-captures/005-lut/vm_manifest.tsv` | 5.0950 @281 |
| demo | `demo.hhi` | `--fps 30 --bg 600 --lut golden/macos9/sessions/demo-original/durations.json --capture-start-frame 0 --render-clamp-tick 8490` | `golden/macos9/sessions/demo-vm-capture/vm_manifest.tsv` | 3.4342 @181 |
| jjfood | `example hhi/jjfood.hhi` | `--fps 30 --bg 600 --lut golden/macos9/sessions/user-corpus-captures/jjfood/jjfood-pages.json --capture-start-frame 0 --render-clamp-tick 6501 --idle-tail` | `golden/macos9/sessions/user-corpus-captures/jjfood/vm_manifest.tsv` | 7.8665 @435 |
| philned | `example hhi/philned.hhi` | `--fps 30 --bg 600 --lut golden/macos9/sessions/user-corpus-captures/philned/philned-pages.json --capture-start-frame 0 --render-clamp-tick 9182 --idle-tail` | `golden/macos9/sessions/user-corpus-captures/philned/vm_manifest.tsv` | 4.8723 @506 |
| bioclass | via `baseline.sh` only | pinned in the script (`--fps 30 --bg 600`, `--start 396`, two-dir mode, no manifest) | — | 8.5206 @1689 |

The manifest paths are where the `vm_manifest.tsv` files actually live — note demo's LUT
(`demo-original/`) and manifest (`demo-vm-capture/`) are in different session dirs; that is not
a typo.

### 6.2 Corpus plays — the manual w57/w58 precedent (render → engine gate → diff → review → cmp-freeze → meta restamp)

Worked example: **005**. Repeat for demo, jjfood, philned with §6.1's substitutions (fresh
`gd-refreeze-<play>` dir each).

```sh
P=005   # demo | jjfood | philned

# 1. render (flags from the meta; run from repo root)
mkdir -p "recomp/target/gd-refreeze-$P"
(cd recomp && cargo run --release -p hwh-app --bin play_hhi -- \
  "../example hhi/$P.hhi" "../target/gd-refreeze-$P" \
  --fps 30 --bg 600 \
  --lut "../golden/macos9/sessions/user-corpus-captures/$P/$P-pages.json" \
  --capture-start-frame 0 --render-clamp-tick 6501 --idle-tail \
  --font "../golden/macos9/sessions/original-bioclass/font/font.bin") \
  > "recomp/target/gd-refreeze-$P/render.log" 2>&1
# (005/demo: drop --bg 600 / --idle-tail, use §6.1's exact flag string and script path)

# 2. ENGINE GATE — no freeze on a fallback render
grep -q "SVTTS speech engine up" "recomp/target/gd-refreeze-$P/render.log" \
  || { echo "ENGINE-GATE-FAIL"; exit 1; }

# 3. diff through the SHARED cache (manifest mode; corpus crop)
(cd recomp && ./target/release/goldendiff \
  --vm-manifest "../golden/macos9/sessions/user-corpus-captures/$P/vm_manifest.tsv" \
  "../target/gd-refreeze-$P/frames" \
  --cache "../target/gd-cache" \
  --crop-golden 316,84,957,539 \
  --out "../target/gd-refreeze-$P/check.perframe.txt")

# 4. review every moved row against the landed change's prediction
diff golden/baselines/$P.perframe.txt "recomp/target/gd-refreeze-$P/check.perframe.txt"
```

Review rules:

- **Path A (new chain)**: no row is byte-guaranteed — the golden luma itself moved. Every
  unpredicted row must sit within the cold bound (|Δmae| ≲ 0.0021) or be a disclosed ±4 tie
  flip; predicted rows move by the landed change's measured amount.
- **Path B (same chain)**: unpredicted rows must be byte-identical; only the landing's predicted
  rows move.
- **Re-freeze law**: new `mean` ≤ old mean (improve or hold). Header is `pairs N` / `mean
  X.XXXX` / `skipped S (...)`; manifest rows are `tick frame_name mae` from line 4.

Freeze + restamp (only after the review passes):

```sh
cp "recomp/target/gd-refreeze-$P/check.perframe.txt" "golden/baselines/$P.perframe.txt"
# meta: hand-edit golden/baselines/$P.meta.json, updating ONLY:
#   date (UTC), commit (git rev-parse --short HEAD), mean_mae (4dp, = the diff's mean line),
#   pairs, play_hhi_sha256_16 (shasum -a 256 recomp/target/release/play_hhi | cut -c1-16),
#   render_flags (only if flags changed), plus a "note"/"why" naming the landing.
# PRESERVE existing keys: demo's floor_decomposition, philned's "lut", jjfood's diff_start.
```

### 6.3 bioclass — `baseline.sh bioclass --freeze` (the only legal `--freeze` caller)

**Path A**: skip to the freeze command; the new chain's tag makes every golden entry a miss.

**Path B** (chain unchanged) — evict exactly the stale bioclass golden v2 keys first:

```sh
cd recomp/target/gd-cache
PAT='^p[0-9]+\.jpg\.[0-9]+\.[0-9]+-c16,48,1296,964\.luma$'
ls | grep -E "$PAT" | wc -l             # MUST print exactly 1689 (= the pin's pairs). If not: STOP.
ls | grep -E "$PAT" | while IFS= read -r k; do rm -- "$k"; done
cd - >/dev/null
```

The pattern is provably exclusive: port-side render entries are untagged, v1-era bioclass
entries are untagged (§2.3 — and they stay on disk), and corpus entries carry
`-c316,84,957,539`. Only bioclass's golden v2 chain matches. The freeze below immediately
rewrites all 1,689 keys with fresh values (miss → compute → write), so the cache ends warm
with true-chain content — nothing else is touched.

Then, from repo root:

```sh
tools/goldendiff/baseline.sh bioclass --freeze
# The script does the whole restamp itself: pinned render (--fps 30 --bg 600, font, LUT),
# engine gate, goldendiff --start 396 --cache recomp/target/gd-cache
#   --crop-golden 16,48,1296,964, cp of the perframe, and the meta.json write
# (commit/render_flags/resampler/pairs/mean_mae/engine/play_hhi_sha256_16).
# Acceptance to read off its output: pairs 1689, mean ≈ 8.477 (the τ-band landing's
# 8.5206 − 0.0406..0.0443), every pair < 20.

tools/goldendiff/baseline.sh bioclass   # immediately: expect GATE-BYTE-IDENTICAL
```

### 6.4 Cold-verify — the step that actually retires the hazard

With the new pins in place, prove they reproduce from a **cold** golden compute (both paths;
Path A: substitute the new chain's crop tag in the pattern):

```sh
cd recomp/target/gd-cache
ls | grep -E '^p[0-9]+\.jpg\.[0-9]+\.[0-9]+-c16,48,1296,964\.luma$' \
  | while IFS= read -r k; do rm -- "$k"; done
cd - >/dev/null
tools/goldendiff/baseline.sh bioclass   # MUST print GATE-BYTE-IDENTICAL
```

Under the OLD pin this exact sequence was `GATE-FAIL` (§5.1: warm-struck pin vs fresh compute,
Δ≈5e-4). Under the re-struck pin it must be byte-identical: the frozen bytes now equal what a
cache-miss recompute produces, and the hidden warm-cache dependency is gone.

## 7. Final acceptance sweep

1. **Five gates on the final binary.** bioclass: `tools/goldendiff/baseline.sh bioclass` →
   `GATE-BYTE-IDENTICAL` (plus §6.4's cold pass). Corpus four: fresh render dirs
   (`gd-gate-<play>`), the §6.2 render+diff commands, then
   `cmp recomp/target/gd-gate-<play>/check.perframe.txt golden/baselines/<play>.perframe.txt`
   → silence (byte-identical, exit 0) for each.
2. **Re-freeze law held**: every play's new mean ≤ its old pin (bioclass's expected
   −0.0406..−0.0443 comes from the τ-band landing, not from the cold strike; the cold strike
   itself contributes only the ≤≈0.002 golden-side drift).
3. **Suite**: `cargo +stable test --workspace`, 0 failures.
4. **Records**: PROGRESS.md addendum — new pins, path taken (A/B), the §6.4 cold-verify
   result, the four corpus metas' new BIN_SHAs, and (Path B) the one-line disclosure that the
   historical bioclass pin was warm-struck and is superseded by the cold-struck value.
   Owner commits `golden/baselines/` with the cycle.

## 8. Rollback

The baselines are tracked files; the cache and render dirs are not:

```sh
git checkout -- golden/baselines/bioclass.perframe.txt golden/baselines/bioclass.meta.json
git checkout -- golden/baselines/{005,demo,jjfood,philned}.{perframe.txt,meta.json}   # as needed
```

- **Path A**: rollback is complete. Revert the chain/engine changes and check out the
  baselines — the old cache keys/entries were never touched, so every gate returns green
  exactly as before the cycle.
- **Path B**: file rollback alone is NOT enough, and must not be pretended to be. After the
  eviction the historical bioclass pin (8.5206, struck 2026-10-17) no longer reproduces: it
  was byte-struck from the evicted warm entries, and the gate against it now fails by design
  (that failure is §5.1, not a regression). Recovery is to finish a cold re-strike with the
  reverted engine: re-run §6.3 — the pin returns to the pre-change cold value, which differs
  from the historical number only by the golden-side drift (≤≈0.002, 4th decimal). This
  asymmetry is why Path B is legal only inside a cycle where the bioclass pin is expected to
  move anyway.

## 9. Provenance

- Hazard + Δ measurements: `recomp/target/w58-resid/FINDINGS.md` §5.1 (fresh v2 computes at
  g396/g1196/g2084/g1500: +0.0005/−0.0004/±0.0000/−0.0021; v1 flipped-entry finding).
- Guard + τ-band GO packet + "only legal caller" restamp rule:
  `recomp/target/w59-docket/DOCKET.md` §2 and §4.
- Gate/freeze mechanics, engine gate, meta writer: `recomp/tools/goldendiff/baseline.sh`.
- Cache key law, tag partitioning, compute-on-miss, ±4 tie window, both `--out` writers:
  `recomp/tools/goldendiff/src/main.rs` (`cache_key`, `crop_cache_tag`, `cached_luma`,
  `main`, `vm_manifest_main`; test `cache_tag_partitions_v1_from_v2`).
- Per-play render flags, manifests, pins: `golden/baselines/*.meta.json` (w57/w58 freezes) and
  the corpus `vm_manifest.tsv` locations as listed on disk.
- Cache class counts (1,689 v2-tagged / 2,085 v1-era bioclass-pattern entries): live listing
  of `recomp/target/gd-cache`, 2026-10-19.
