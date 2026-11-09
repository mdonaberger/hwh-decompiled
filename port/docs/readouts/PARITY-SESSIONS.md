# Readout — PARITY-SESSIONS (golden-tree session inventory + first VM-session parity tables, round 89)

## Summary

Inventoried every golden-tree session beyond the four measured plays
(`theater-idle-capture`, `user-corpus-captures`, `user-recording-1108`,
`demo-original`, `bioclass-vm-capture`, plus the aux sessions), measured all
five measurable chains at HEAD (24a6f0aa) with the port's own goldendiff on
the wave-9 VM crop, and wrote `golden/baselines/<session>.perframe.head.{txt,json}`
for each. One enabler landed in the measuring tool: `scan_port_frames` now
also accepts `--video` frames (`fTTTTT.png`, tick-only) — the 2 fps VM
manifests (15-tick stride) cannot asof-pair against shot-boundary snapshots.
New tables (full-res 640×455 luma MAE — a DIFFERENT scale from the frozen
250×125 play chains; not comparable to those numbers):

| session | play | pairs | mean | median | worst finding |
|---|---|---|---|---|---|
| theater-idle | demo.hhi | 34 | **3.2684** | 3.4295 | max row 4.21 — near-floor |
| bioclass-vm | bioclass.hhi | 392 | **7.8935** | 8.2288 | flat 6-11, no outlier run |
| 005-vm | 005.hhi | 353 | **15.7600** | 8.3348 | ONE bad run: ticks 2781..3921, 77 rows mean 46.54 |
| jjfood-vm | jjfood.hhi | 435 | **11.4030** | 11.7514 | elevated holds 3876..5556 (~15) |
| philned-vm | philned.hhi | 506 | **8.5570** | 7.9926 | tail holds 6515..7565 (~10-11); pre-play capture transients |

Divergences → tickets **PARITY-4** (005 gray-interlude, High), **PARITY-5**
(jjfood corpus cel scale class, Normal), **PARITY-6** (corpus VM static floor
decomposition, Low).

## Method

1. Tool: `port/tools/goldendiff` (in-tree) + the video-frame scan addition
   (parse_frame_name; unit-tested). Renders: `hwh-play <play> --video DIR
   --video-end <max manifest tick> --lut <session durations LUT>` — the walk
   drains requested ticks past the last command, so every manifest tick has a
   frame. Diffs: `--crop-golden 316,84,957,539 --pairing asof --cache
   port/target/gd-cache-vm --out …/check.perframe.txt`.
2. Manifests: philned/jjfood/005 already carry in-tree `vm_manifest.tsv`
   (epoch-anchored at their click epochs = tick 0; 005's lives in `005-lut/`
   and points `../005/frames/`). bioclass-vm + theater-idle had none —
   `tools/session_vm_manifests.py` (new) builds them from their own
   `timestamps.tsv` + `play_click*.tsv` (tick = (epoch − click) × 30), writes
   them into the session dirs per the in-tree convention, and reports skipped
   pre-click rows (bioclass-vm 8) and out-of-window rows (theater-idle 28
   idle/post rows — the port has no play-render counterpart for theater
   idle).
3. Window-rect landmark probe (title stripes ≈60, port row ≈104):
   bioclass-vm + theater-idle **crop_applies=True** (61..119/104); the corpus
   sessions read (40..104/119) — different title-bar chrome on that boot, but
   their chains are gate-validated by the wave-15 RESID chain gates (0.0000
   row deltas vs the frozen perframes), so the wave-9 content crop holds.
4. Census: `tools/session_span_census.py` (new) — VM self-MAE quartiles,
   static runs, bad runs (>1.5× median), top-12 rows. Registration probes
   (±36 px best-shift) at every session's worst row: **(dy=0, dx=0)
   everywhere** — every residual is content realization, not placement.

## Session inventory (what each can and cannot measure)

| session | frames | timing sidecar | play | verdict |
|---|---|---|---|---|
| theater-idle-capture | 62 JPG @2fps 1280×768 | timestamps.tsv + play_click.tsv | demo.hhi (fresh editor→Theater→play) | MEASURED (play rows f21..f54 = ticks 15..603). Idle/post-play rows unmeasurable — theater idle is app chrome, not a play render; band-evidence strip verdict already banked (Im08 961/962 static). Byte-stable capture (self-MAE 0/0/0). |
| user-corpus-captures/005 | 361 JPG @2fps | 005-lut manifest (epoch grid) | 005.hhi | MEASURED — one catastrophic divergence (PARITY-4); otherwise healthy (~7.1 excl. run). |
| user-corpus-captures/005-lut | — (port-side render + manifest + LUT + walk_trace) | — | — | NOT golden: recomp-era render session; its manifest is the 005 measurement grid. |
| user-corpus-captures/jjfood | 444 JPG @2fps | vm_manifest.tsv + cluster_table + pages LUT | jjfood.hhi (unlocked v100 writer) | MEASURED — PARITY-5. |
| user-corpus-captures/philned | 515 loose JPG @2fps | vm_manifest.tsv (no per-frame ts file; 0.5 s stride documented in durations.json) | philned.hhi (unlocked v100 writer) | MEASURED — floor class (PARITY-6); pre-play rows are capture transients. |
| user-corpus-captures/v100-unlock-gate | w31/w32/w33 dialogs | — | — | NOT measurable: the ORIGINAL's v100 gate dialogs (the port plays everything by design — the recorded faithfulness divergence). Documents the unlock seam only. |
| user-recording-1108 | 1652 + playback30 1141 JPG | durations.json (captions, no per-frame epochs) | UNKNOWN — a live EDITOR session, ad-hoc "Untitled" skit, custom characters (Melody / Mabel Pabel — not in any HH data bank) | NOT measurable for parity: no .hhi exists for the skit; value already banked = caption-duration law (round 36 gate test) + live editor-chrome reference. |
| demo-original | NO frames (durations.json only) | durations.json | demo.hhi | NOT measurable by itself: it is the LUT-seed/analysis session; the demo golden frames live in demo-vm-capture (the frozen demo chain's side). |
| bioclass-vm-capture | 400 JPG @2fps | timestamps.tsv + play_click3.tsv | bioclass.hhi | MEASURED — first parity table for this session; NO AUDIO (guest produced zero samples) so TTS timing unverifiable here. |
| demo-vm-capture | 188 JPG @2fps + frames_map.tsv | vm_manifest.tsv | demo.hhi | Already the demo chain's golden side (frozen demo baseline + floor decomposition); head re-measure belongs to the ReMeasure lane's play sweep, not this ticket. |
| original-bioclass | 2085 (30 fps 1308×978) + audio.wav + analysis | — | bioclass.hhi | The measured-play chain (round 76/81/84); not this ticket's scope. |
| recomp-* / render/ | port-side renders + probes | — | — | Not golden. |
| golden/baselines/svwin.meta.json | — | — | — | The Windows SVTTS audio reference (B5), not a screen session. |

## Findings → tickets

- **PARITY-4 (High) — 005 gray-interlude divergence.** Golden ticks
  2781..3921: gray empty-stage hold with the slacker standing (frame luma
  56.3); the port instead plays the baby/high-chair scene (luma 14.3; stage
  MAE 108.7; caption diff 0.0; registration (0,0)). 77 rows @ mean 46.54
  dominate 005-vm's 15.76 mean (elsewhere ≈ 7.13). The run edges are the
  wave-14 fire-lag probe's op fires 2745/3930 — the probe's open question,
  now with pixel evidence.
- **PARITY-5 (Normal) — jjfood corpus cel class.** Static holds
  3876..5556 at ~15 (rest of session ~5.5-12.4). Frame pair tick 4161: same
  scene + caption, port art larger/higher (menu board cut by the stage
  frame, dither band over rows ~20..64); best-shift (0,0), counter row-peak
  agrees (262/260) → per-cel scale/anchor law, not a global shift.
- **PARITY-6 (Low) — corpus VM static floor.** philned tail + bioclass-vm
  holds sit at 9-11; theater-idle proves this chain's achievable floor is
  ~3-4. Decompose (RESID format) at HEAD before code changes; the philned
  pre-play rows (34.05/34.03, self-MAE 36.74) are the documented capture
  transient class, excluded from any floor claim.

## Issues / risks

- The head tables are full-res (the port tool's chain); the frozen
  `golden/baselines/*.perframe.txt` are the 250×125 chain — the two scales
  must never be compared directly. Each new meta carries `scale_note`.
- Sibling lanes were writing `<play>.perframe.head.*` (bioclass/demo/005
  play-named tables) concurrently; this lane's session-named files
  (`<session>-vm`, `theater-idle`) do not collide.
- `user-recording-1108` is a live editor session of an UNSAVED skit — if the
  owner ever wants its parity, the skit's HHI must first exist.
- philned's frozen render flags referenced `philned-pages.json`, which no
  longer exists in-tree; this round used the session's `durations.json`
  (recorded in the meta).

## Handoff

PARITY-4/5/6 carry the fix directions and acceptance probes. The measurement
recipe is fully reproducible: `tools/session_vm_manifests.py` (manifests),
`hwh-play --video` (renders), `port/tools/goldendiff --pairing asof` (diffs),
`tools/session_span_census.py` (spans); every command recorded in the
per-session metas. Re-run the same chain after any fix; re-freeze law applies
across all five head tables.

## Gates at landing

`cargo test --workspace --release`, `cargo clippy --workspace --all-targets
--release`, `hwh-play demo.hhi --first-shot-check` — run once at round end;
totals in PROGRESS round 89.

## Suggested decision

**accept**: five measurable sessions measured with reproducible chains and
banked baselines; one High-parity behavioral divergence (005) ticketed with
pixel evidence; the v100/unlock and unsaved-skit sessions correctly
classified as unmeasurable rather than force-measured.
