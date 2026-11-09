# Readout — PARITY-5b (the `--bg 600` decode + the jjfood board verdict, round 96)

## Summary

Decoded the pin's `--bg 600` render flag from `git show 3d326120` and
falsified the FINDINGS' "decisive lead" by direct experiment: I rebuilt the
pin-era recomp binary in a worktree at 3d326120, rendered jjfood with the
meta's exact render_flags, and measured its frames. The pin's own board is
the SAME dithered cel as the port's (board-rect MAE pin↔port 1.03 at the
actor-free tick-336 pair) — the golden's white board is absent in BOTH
chains, so the flag cannot explain it; the pin is inert for jjfood anyway
(its own events.jsonl shows `bg Im08 600 (override)` overwritten by
`opening scene_key 17: bg Im08 170` inside tick 0). The golden's board is
then proven to be a DIFFERENT AUTHORING of SCENES1 Im08 170 (a MAC-side
art variant carried by RFs absent from this repo): the same cel index
renders navy (port) vs near-white (golden) at identical positions while
the golden's board text ink and its actor eye-whites demand contradictory
palette values from the same slots. Verdict: the board is NOT
implementable from corpus bytes — adjudicated CARRIED (VIS-5 class), the
ruled-out set extended, the PARITY-5 ticket updated with the verdict. The
real 7.87-pin → HEAD residual is re-localized: the staged-actor band in
the holds 3876..5556 (actor-band MAE at 4161: port 60.94 vs pin 24.45) —
a recomp waves-20-27 pose/ring/restage staging-class thread, handed to
the PARITY-4 umbrella lane with the pin's traces. No port code changed.
Re-measured head4: 435 pairs @ 11.4043 (HOLD vs head3's 11.4558). Gates
green.

## Evidence

### 1. The `--bg 600` law (decoded from `git show 3d326120`)

- `recomp/crates/hwh-app/src/bin/play_hhi.rs:141-146`: parses `--bg <i16>`
  (default 0 = keep the theater-mosaic startup stage); `:321-324`: once at
  startup, before cast placement, `player.set_bg_id(bg_id)` + log
  `"bg Im08 {id} (override)"`.
- `recomp/crates/hwh-host/src/player.rs:1695-1721` `set_bg_id(id)`:
  `bg_id=Some(id)`, `stage_fill=None`, `bg = lib.im08(id)`,
  `spots = lib.spots(id)`, `fg_overlay = Im08 id+1` if present,
  `fg_scene_pos = fg.anchor − bg.anchor`. It draws like any stage backdrop
  (1:1 at the stage origin, actors over it, overlay after actors). It does
  NOT draw overlay panels beyond the family+1 cel.
- Im08 600 = **SCENES3.RF row 60** ("classroom", 489×243; enumerate: MAIN.RF
  has only 961/962; 170/171/172/173 live only in SCENES1). The flag is the
  DEMO pin's law — "the `--bg 600` pin owns demo ticks 0..314" (W54
  T0-HOIST comment, play_hhi.rs:236-252) — copied into jjfood's
  `render_flags` (`golden/baselines/jjfood.meta.json`).
- **Inert for jjfood**: the v100 opener cluster dispatches at tick 0 and
  `opening_scene(17)` (player.rs:2988-3005) re-sets the backdrop with NO
  guard ("the cut re-sets the same backdrop under a --bg pin … there is no
  guard here"). The rebuilt pin's own event stream:
  `/tmp/pin-jjfood/events.jsonl` line 1 = `{"tick":0,"event":"bg","msg":"bg
  Im08 600 (override)"}`, line 13 = `{"tick":0,"event":"opening","msg":
  "opening scene_key 17: bg Im08 170"}` — same tick 0; and the op-8 title
  card covers the stage through ~812 (round-87 span 1: pin→HEAD +0.01
  FLAT). The port has no `--bg` flag at HEAD; the internalized equivalents
  are the opener `row×10` / op-18 `feature+24` stage-set laws
  (`port/crates/hwh-host/src/placement.rs`, verified conforming round 93).

### 2. The pin chain rendered the SAME dithered board (experiment)

- Rebuilt the pin binary: `git worktree add /tmp/recomp-pin 3d326120`;
  `cargo build -p hwh-app --release --bin play_hhi` (clean); rendered
  jjfood with the meta's exact flags (`--fps 30 --bg 600 --lut
  jjfood-pages.json --capture-start-frame 0 --render-clamp-tick 6501
  --idle-tail --font golden/macos9/sessions/original-bioclass/font/
  font.bin`) → 6501 frames, rc 0 (`/tmp/pin-jjfood/`).
- Board rect = window (193..447) × (21..110) (FINDINGS). Actor-free tick
  336 pair (pin frame `000337.png` — the pin names frames 1-based
  `%06d.png` — vs port `f00336.png`): pin↔port board MAE **1.03**; vs
  golden pin **51.49** / port **51.95** — the white board is in NEITHER
  chain. Whole-frame at 336: pin 22.72 vs port 18.78 (the port is BETTER
  there: the old chain's counter is worse, §4).
- Conclusion: the FINDINGS' "the `--bg 600` render flag is the UNEXPLAINED
  delta" is falsified — measured, not argued.

### 3. The golden board = a different authoring of SCENES1 Im08 170

Byte probe through the port's own `hwh_assets::im08` decoder (index map
dumped to `/tmp/cel170_idx.raw`):

- The board rect census: idx 60 (11.84% — the dither specks AND the port's
  text ink), pastels 59/33/14/38/36/39 (≈54%), realized by the port as
  cream/navy/pale-cyan/tan/pink — the confetti dither both chains render.
- **Same index, two realizations in the same golden frame**: the checkerboard
  extends 1 px past the white panel's left edge (cel col 122 → window col
  192, rows 21..46; 14 samples). Port renders (0,15,61) navy; golden
  renders (236..250, 246..255, 211..250) — near-white at EVERY sample.
- **The text ink class diverges while eye-whites stay white**: the golden's
  dark board-text pixels sit at cel positions whose Win ink = the
  80-family (80: 1116 px, then 116/199/123/98/0), i.e. the port realizes
  those SAME art positions as tan/cream/off-white (245,245,245 = the
  eye-whites law slot 80) — while the golden's ACTORS keep white eyes
  (corpus-matched) at the same slot. One palette cannot render slot 60 or
  slot 80 two ways in one frame; therefore the golden's board pixels are
  not the Win corpus cel's pixels. The menu strings exist nowhere as data
  (FINDINGS' grep set re-confirmed) so no engine arm can paint them; SCNE
  17 carries no rect fields (`port/crates/hwh-assets/src/scene.rs` —
  words only + the two name blocks + a geometry triple).
- Mechanism candidates (both outside this repo, verdict identical): a
  re-baked Mac Im08 170 (white fill, faint speckle, dark-ink text — the
  Mac CD's RFs), or a Mac-engine per-scene palette patch (Mac binary).
  Neither is decodable from `iso_extract/` or any golden side artifact
  (no .RF anywhere under `golden/`).
- **Verdict: CARRIED** (VIS-5 class — session/machine-side rendition
  state). The port draws the corpus cel faithfully; "board realization
  faithful" is unsatisfiable from ground truth and must not be faked.

### 4. Where the pin's 7.87 actually came from (the handoff thread)

- Pin↔port whole-frame diff at tick 4161: 135,771 differing px, block map
  concentrated in rows 65..260 (the staged-actor band; blocks 24-82 MAE;
  caption band ≈ 0.0; chrome ≈ 0.0).
- Actor band (rows 60..180 × cols 64..576) at 4161: pin-vs-golden **24.45**,
  port-vs-golden **60.94**. The pin's per-row advantage concentrates
  exactly in this ticket's spans: 3876..4041 +6.46, 4071..4566 +6.38,
  4596..4671 +5.67, 4971..5556 +6.05 (head4 14.87/14.97/14.17/14.26 vs pin
  8.41/8.59/8.50/8.21).
- Pin traces in the band (`/tmp/pin-jjfood/slot_trace.tsv`,
  `walk_trace.tsv`): tick 3810 walk arm char 3 (animate + pin-retarget,
  steps across the counter, x 622→339), tick 3915 move job slot 0x22
  record 18 payload 2, tick 4110 **pose job slot 0x18 record 19 payload
  0**, tick 4185 move slot 0x22 record 20 payload 1. Visually (tick 4161
  strips): golden and pin stage Chuck partially BEHIND the pig (head +
  sunglasses peeking above the pig's head) while the port stages him fully
  visible in front; the pin's pig shows an eyes-white pose variant the
  port does not. This is the RE-MEASURE's "waves 20-27 the port never
  carried" staging class (shot-variant/close-up/pose/ring commits) — NOT
  cast identity (round 93: v100 tuples a no-op here), NOT placement
  (round 94), NOT the board (§2-3).
- Counter band: the port BEATS the pin (port 14.60 vs pin 29.23 vs golden
  at 336) — the old chain drew the family+1 overlay at the reverted
  W46-PAL anchor-as-position law; the port's current law is better.
  Nothing to recover.

### 5. Re-measure (head4)

`port/target/release/hwh-play "example hhi/jjfood.hhi" --video
port/target/gd-p5b-jjfood --video-end 6501 --lut
golden/macos9/sessions/user-corpus-captures/jjfood/jjfood-pages.json
--quiet` (the HEAD chain; the meta's fps/bg/font/capture-start/clamp and
the old --idle-tail/--render-clamp-tick are internalized or replaced by
--video-end), then `port/target/release/goldendiff --manifest
golden/macos9/sessions/user-corpus-captures/jjfood/vm_manifest.tsv
--frames port/target/gd-p5b-jjfood --crop-golden 316,84,957,539 --pairing
asof --cache port/target/gd-cache-corpus --out
golden/baselines/jjfood.perframe.head4.txt`:

```text
pairs 435
mean 11.4043
skipped 0
```

HOLD vs head3 (11.4558; row 0 byte-identical 12.4476). Median 11.7469.
Span table (head4 vs pin): 3876..4041 14.87/8.41 · 4071..4566 14.97/8.59 ·
4596..4671 14.17/8.50 · 4971..5556 14.26/8.21 · rest 10.42/7.66. The
holds sit ~+2.5 over the session rest — the board's ~+2 is in BOTH chains
everywhere; the holds' excess is the §4 staging delta and does not move
without that decode.

## Files changed

- `golden/baselines/jjfood.perframe.head4.txt` — the round-96 HEAD table (NEW;
  `golden/` is gitignored wholesale (`.gitignore:523`) — integrator:
  `git add -f golden/baselines/jjfood.perframe.head4.{txt,json}`, the
  tracked-baseline convention)
- `golden/baselines/jjfood.perframe.head4.json` — the measurement record (NEW)
- `port/docs/tickets/PARITY-5-jjfood-corpus-cel-class.md` — VERDICT section
  appended (premise falsified; acceptance re-scoped; instruments cited)
- No port code changed (the lane's outcome is a verdict + a handoff, per
  "implement only what the bytes support" — no corpus byte supports a
  board change).

## Issues / risks

- The PARITY-5 ticket's acceptance criteria are VOID as written: criterion
  1 asks for the golden's art bounds, but those are the Mac variant's —
  the port already reproduces the Win corpus cel exactly (1.03 MAE
  pin↔port). Integrator: treat PARITY-5 as CLOSED-with-verdict, not
  open-with-scale-bug.
- The holds band (3876..5556, 113 rows) is now evidence-backed as the
  staged-actor staging class (recomp waves 20-27 pose/ring/restage). That
  decode is PARITY-4-umbrella-sized; it is NOT a board law. Suggested
  next-lane first step: diff the port's `--walk-log`/pose dispatch at
  ticks 3915/4110/4185 against the pin traces above, then the Chuck
  z-order (entrance restage ring) at walk_end.
- Instruments: `/tmp/recomp-pin` (worktree, removed), `/tmp/pin-jjfood/`
  (pin render + slot/walk traces + events.jsonl — ephemeral; the cited
  numbers are transcribed here and in the ticket), `/tmp/cel170_idx.raw`
  (SCENES1 Im08 170 index map), `port/target/gd-p5b-jjfood` (HEAD render,
  gitignored). The probe example used for the index dump was removed from
  `port/crates/hwh-assets/examples/` (throwaway convention).

## Handoff to CEO (PLANNER)

PARITY-5's question ("which corpus cel law renders the golden's board?")
is answered: none — the golden board is not in the corpus. The open
parity thread on jjfood is the staged-actor band in the holds
(§4: port 60.94 vs pin 24.45 actor-band MAE at 4161; pin traces at
3915/4110/4185; expected recovery ≈ the pin's −6 MAE on 113 rows ≈
−1.55 on the session mean if fully recovered). That is a
recomp-waves-20-27 staging decode (pose-kind resolver 1110:16c8 arms,
ring/restage at walk_end, shot-variant digits), best folded into the
PARITY-4 umbrella lane that already recovered cast identity and the
stage-fill law. The board itself should be re-classified
VM-CAPTURE/session-state (VIS-5 precedent) and never re-chased from the
Win corpus.

## Suggested decision

**accept** — the lead is falsified by experiment (not argument), the
board is adjudicated with a byte-level impossibility proof, the residual
is re-localized with traces and spans, head4 is frozen, gates green. No
code change was warranted by the bytes; the staging thread is ticketed
material for the PARITY-4 umbrella lane.
