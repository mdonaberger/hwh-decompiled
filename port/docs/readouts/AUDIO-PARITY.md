# Readout — AUDIO-PARITY (round 109)

## Summary

First audio-parity measurement of the port against the golden bioclass
session. **The headline finding is evidential, not acoustic: the golden
session's `audio.wav` is an ALL-ZERO extract — the original's speech bytes do
not exist anywhere in the repo** (verified byte-level; the inventory below
sweeps every candidate). The golden's speech-timing evidence survives in
`durations.json`'s caption windows (the PARITY-1 click-offset LUT), so TIMING
was measured end-to-end; the acoustic axes (personality timbre, engine
timbre) are evidence-blocked and documented as such. The lane still produced
a law-level FIX: the port never applied the VOX per-voice rate override
(the game pushed a per-character SVSetRate word at every speak — MAIN16 seg
1130's `+0x10 → SVSetRate`, the voice object filled from the VOX stream).
That word is now decoded (`hwh_tts::voice::VOX_RATE_PERCENT`, 26/26
bridge-gated against MAIN.RF), converted through the engine's own duration
law, and applied in the sv adapter — bioclass's mixdown durations move
×1.1–×1.8 per the cast's words. First full-play mixdown rendered (19 paras,
178 s), schedule↔mixdown alignment verified by envelope correlation at the
clean cues, and the timeline drift decomposed: the executor's inter-para
gaps reproduce the golden's within 1–13 ticks; the drift is the voice-open
anchor (+406) plus per-para duration deltas.

## Evidence

### 0. THE GOLDEN-AUDIO VERDICT (the premise check — every candidate swept)

| candidate | fact |
|---|---|
| `golden/macos9/sessions/original-bioclass/audio.wav` | **peak=0, rms=0.0 — all-zero**, 122.99 s (the ticket's premise fails here) |
| `golden/macos9/audio/demo_session.wav` | 44.1k stereo: UI beeps only (4.9–6.6 s, 9.4, 13.4, 20.9 — isolated ~0.3 s events, −180 dB digital zero elsewhere); no usable TTS speech |
| `golden/macos9/audio/demo_session2.wav`, `guest_direct.wav` | header-only / all-zero |
| `golden/macos9/sessions/recomp-{bioclass,demo-hhi,demo-hhi-lut}/audio.wav`, `user-corpus-captures/005-lut/audio.wav` | HAS audio, but these are the Oct-7/13 `play_hhi` PORT-SIDE renders (tickets/STATUS.md 297; pre-sv-engine era) — not original bytes |
| `golden/macos9/sessions/demo-vm-capture`, `user-recording-1108` | frames-only (meta.txt: "audio: NO AUDIO"; wavcapture produced 44-byte RIFFs — guest Sound Manager wedge, every boot after 2026-10-07) |
| the 2026-10-07 screen recording itself ("WITH game audio", the transcriber's source) | not in the repo (`find` for mov/mp4/m4a: promo videos only) |

`durations.json`'s note "audio.wav = the original's game audio" describes the
EXTRACT'S INTENT, not its content — the extract silently failed (zero PCM).
Second-play verdict (ticket step 5): **no golden audio exists for any other
session; none measured.** The transcript's caption windows (±caption-linger)
remain the only golden-pinned speech-timing evidence.

### 1. The first full-play mixdown (ticket command, at HEAD)

`hwh-play-audio bioclass.hhi --lut golden/macos9/sessions/original-bioclass/durations.json
--voice-engine sv --tts-dir <dir> --mixdown out.wav --schedule sched.tsv`:
walk 72 commands, 19 paras voiced (19/19 stream lines, cache + manifest
written), 11 sound cues, ticks 0..5336, mixdown 22050 Hz mono. Tool +
tables: `tools/audio_parity_measure.py` (numpy-only; envelopes, centroid,
band-energy profile, onset correlation), json dump in the run dir.

### 2. TABLE A — golden caption windows vs port paras (the 4 golden-covered paras; paras 5-19 are past the recording's end)

| para | vt | port open | golden ticks | golden dur | port dur | ratio | drift@open |
|---|---|---|---|---|---|---|---|
| 1 Narrator | 1 | 406 | 0.0..824.1 | 27.47 s | 25.74 s | 0.937 | +406 |
| 2 Gary | 21 | 1330 | 968.1..1060.2 | 3.07 s | 3.37 s | 1.097 | +362 |
| 3 Susan | 14 | 1481 | 1122.0..1514.1 | 13.07 s | 12.25 s | 0.937 | +359 |
| 4 Stella | 22 | 1866 | 1536.0..1780.2 | 8.14 s (TRUNCATED — seg 15 is `"end": null`, the recording ends mid-para) | 13.35 s | (1.64 vs the truncation — not like-for-like) | +330 |

Caption windows ≥ speech (the caption lingers past speech end; the
original's speech is async to captions), so ratios <1 are expected-healthy.
**THE DRIFT DECOMPOSITION** (the timing answer, ticket (a)): the executor's
INTER-para gaps reproduce the golden's — port gaps 151/49/16 ticks vs golden
144/62/22 (deltas +7/−13/−6); the per-para duration deltas are −51/+10/−24
ticks (paras 1-3; para 4 unbounded). The +406 initial shift is the
injection law's voice-open anchor: the title line consumes 0..391 and the
voice opens at the arrival+15, where the golden's narrator starts AT tick 0
(over the title — the LUT's run-binding window 0..824 vs the injected
window = arrival+duration; the deliberate ticket-A1 rebasing, not a bug).

### 3. TABLE B — para001 sentence structure (the engine's pause law)

8 synth sentences, intra-para pauses 0.18/0.18/0.18/0.30/0.18/0.18/0.36 s —
the sv engine inserts per-sentence pauses in the continuous para, the same
order the golden's caption gaps show (0.06/0.10/0.33/0.24/1.04/0.03 s; the
golden's 1.04 s gap after "…blood!" exceeds the engine's pause — a
[VERIFY]-tagged pacing nuance, possibly the original's operator pause).

### 4. TABLE C — the per-para voice law (bioclass cast vs the decoded mapping)

19 paras → vts {1,8,13,5,23,14,21,10,17,26,22,1,24} — ALL inside the VOX
1..=26 domain (no retained-row cases in this play). Rows selected:
Narrator/Anna→Female(1), Gus→Large Male(2 via vt 8 "husky male"), Susan→Child(3),
Stella→Large Male(2 via vt 22 "melodic 5"), Gary→Female(1 via vt 21
"melodic 4"), Sternwell→The Fly(8 via vt 24 "weird 2"), Ruth→Fast Fred(12),
Glenn→Robotoid(9), Baby→Munchkin(14). Every link is test-pinned binary
truth (Char field 5 = the voice byte, hwh-hhi parser; vt → VOX[vt−1] →
sv_PERS_* constant → PRESETS row — `vox_map_pins_both_shipped_casts`,
`vox_personality_rows_match_the_constant_names` 26/26). The QUIRKY-looking
castings (Gary=Female, Stella=Large Male, Sternwell=The Fly) ARE the
binary-truth map — the golden audio that would adjudicate the ear check
does not exist (§0). **ACOUSTIC PERSONALITY PARITY: UNMEASURABLE, law
verified structurally.**

### 5. THE FIX — the VOX rate override (ticket (c), law-level)

The decomp law: MAIN16 seg 1130 pushes the voice block's `+0x10 →
SVSetRate@8` at EVERY speak (voice object filled from the VOX stream; seg48
fn20), unchecked like its SVSetPersonality/SVSetPitch siblings — and the
port passed `rate: 0` always, so SVSetRate never fired. The VOX record's
rate word w1 is the only word whose semantics all 26 display names force
("fast talking" 65 = 0.65× duration, "husky male" 150 = 1.5×, "teen" 125;
duration-percent reading — the ONLY reading consistent across the cast; the
raw-SVSetRate-arg reading is REFUTED by "fast talking", the MIT-percent
reading by the husky names).

- `hwh_tts::voice::VOX_RATE_PERCENT: [u16; 26]` — the decoded w1 per vt,
  bridge-gated 26/26 against MAIN.RF (`vox_rate_percent_matches_the_vox_words`,
  hwh-editor/tests/voice_vox.rs — it caught two transcription slips during
  the round, exactly its job).
- `hwh_tts::voice::vox_rate_engine_units(vt)` — `15000 / w1` SVSetRate
  engine units (duration ∝ 150/rate, param.rs + the sv_synth rate-300
  probe); 100 % → 150 = the natural write; `None` out of domain.
- `SvVoiceEngine::speak` (1b): `rate == 0` → apply the VOX word after the
  personality selection (the reset-rule order); an explicit caller rate
  still wins; out-of-domain writes nothing.
- Tests: the conversion law (`vox_rate_words_convert_to_engine_units`),
  the bridge gate, and the adapter render test
  (`sv_adapter_applies_the_vox_rate_override` — vt 6 vs vt 9 on the SAME
  personality row render 1.25× pad-stripped duration apart; explicit rate
  300 beats the VOX word).
- Effect on the play (cache before→after, pad-stripped ratios exact):
  para001 23.37→25.74 s (×1.10), para013 3.72→5.41 s (×1.50), para016
  11.66→21.35 s (×1.83). Golden-window ratios move 0.851→0.937 (para1);
  para2/3 unchanged (their words are 100 %); para4 (Stella 150 %) grows
  past its truncated window — unverifiable, flagged [VERIFY] below.
- [VERIFY] (both tagged in code): the w1 duration-percent semantics is
  cast-name-corroborated, not byte-pinned (tables.rs: "the VOX-word→field
  order is range-corroborated, not byte-pinned"); the other VOX words
  (w3 pitch, w4 F0Range, w2 AVBias, w0 perturb, w5 vowel) are NOT applied —
  w3's scale is underdetermined by ranges (a wrong guess detunes every
  voice; worse than omission), w0/w4 have no MIT ParamId. A real-engine
  probe (wine + svtts/bin SVENG32/SVctl32 — the rig exists per
  20261104-2119 readout 004, wine-stable tarball since swept; CrossOver
  present but its first hello.exe probe hung >120 s) is the retiring
  evidence for both tags.

### 6. Timbre floor (ticket (d)) — what can and cannot be claimed

The acoustic floor vs the original is UNMEASURABLE at HEAD (§0). What IS
pinned: the reimplementation is byte-gated against the REAL engine's
winedbg captures (ring/events/PCM — the b6/b10 reference gates; the
stage-D decomposition, 20261104-2119 readout 004: pass-2 BYTE-EXACT,
pass-1's stage-B path-B ramp the known open), and the product rows render
with the owner-ruled `bias_fixed` (the 1998 vendor bias words bounding the
popping 1995 rows — a deliberate, documented deviation). Residual port-vs-
original timbre differences therefore decompose into: the path-B ramp,
`!`/number-stage shims (both cited in the adapter), and the bias_fixed
ruling — each already evidence-named in-repo. Per-utterance port acoustics
(rms/centroid/band profile for all 19 paras) are in the run's json for the
first future golden audio to compare against.

### 7. Alignment verification (ticket step 1, adapted to the silent golden)

Golden-side envelope cross-correlation per utterance is impossible (zero
PCM). Schedule↔mixdown consistency (the alignment the measurement needs)
verified at the clean cue: para001's voice opens at tick 406 = 13.533 s in
the mixdown — measured onset 13.45–13.53 s, correlation lock +35 ms (the
scan grid); later cues are masked by overlapping cues (the binary's own ±1
tick onset gate: 8 ok / 26 masked / **1 UNMATCHED** — the tick-4389 voice
cue embedded in the 11007 sfx ring's continuous energy). That UNMATCHED is
pre-existing at HEAD (present in the pre-fix render too), honest gate
behavior on masked onsets, NOT touched this round — a masked-onset gate law
(needs energy-delta or spectral-change detection, not run starts) is the
CEO's call; weakening the gate to pass bioclass would be suppression.

## Files changed

- `port/crates/hwh-tts/src/voice.rs` — VOX_RATE_PERCENT + vox_rate_engine_units + the conversion test.
- `port/crates/hwh-app/src/voice_engines.rs` — the adapter's VOX rate application (speak step 1b) + the render test.
- `port/crates/hwh-editor/tests/voice_vox.rs` — the 26/26 rate-word bridge gate.
- `tools/audio_parity_measure.py` — NEW: the measurement tool (tables A/B/C, onset correlation, golden-verdict census; numpy-only).
- Not committed (the orchestrator integrates). Mixdown artifacts in /tmp/audioparity (not repo state).

## Issues / risks

- **The ticket's premise is void**: "audio.wav — the original's actual
  speech output" is a silent extract. Any future "measured acoustic parity"
  claim against this file would be fabricated; the readout's timing tables
  are the honest ceiling of what the golden pins. Restoring the evidence
  needs the 2026-10-07 .mov (user-side) or a new VM capture WITH working
  guest audio (every boot since 10-07 wedged) or the wine engine probe.
- The VOX rate word semantics are [VERIFY] (cast-corroborated, not
  byte-pinned); Stella's 150 % exceeds her (truncated) golden window — the
  one place the law and the (weak) timing evidence point opposite ways.
  One-line revert point if a real-engine probe says otherwise: the
  conversion in `vox_rate_engine_units`.
- `hwh-play-audio` exits rc 1 on bioclass via the pre-existing onset-gate
  UNMATCHED (§7) — the mixdown itself is correct; the gate's masked-onset
  law is untouched by design this round.
- rustvoicetts's CAST doc comment ("Narrator vt 2 → Large Male … Dr X vt 18
  → Tipsy") is stale pre-round-41 prose contradicted by the pinned law
  (vt2→Female, vt18→Choir Boy) — doc-only, in another crate's GUI binary,
  flagged not touched (out of lane).

## Handoff

Gates at landing: `cargo test --workspace --release` (see PROGRESS totals),
`cargo clippy --workspace --all-targets --release` 0 warnings,
`hwh-play demo.hhi --first-shot-check` PASS. The next lane that can retire
a [VERIFY]: the wine engine probe (render the real SVENG32 with/without the
VOX words → the w1 semantics + the w3 pitch scale, one session). The next
lane that can unblock ACOUSTIC parity: any original-speech source (the
.mov, a working-audio VM boot, or the wine rig driving the actual play).

## Suggested decision

**accept** (AUDIO-PARITY lane): the measurement exists, the decomposition is
complete, the law-level diff (VOX rate) is fixed with three green gates of
tests, and the unmeasurable axes are documented with their exact blockers
rather than invented numbers.

## Round-114 ADDENDUM — the conversion law corrected (engine-proven)

§5's `vox_rate_engine_units = 15000/w1` is SUPERSEDED: the real-engine
probe (`tools/vox_probe.py`, readout **ENGINE-VOX-LAW**) proved w1 is the
duration percent (semantics confirmed) but the conversion is
**own-relative**: `engine_rate = own_rate × 100 / w1`, where own_rate is
the selected personality's PRESETS_WIN16 w2 (90..300 — Male 155, Fast
Fred 300, Choir Boy 90). The fixed 15000/w1 was exact only for
own-rate-150 rows and put Ruth (vt10 "fast talking" on Fast Fred) at
1.29× own — slower. §5's para effect numbers (1.10×/1.50×/1.83×) stand
only where the cast rows ride own-150 personalities; the w3 pitch word
is now ALSO applied (raw SVSetPitch units — the probe's absolute-linear
column retired the "underdetermined" deferral). §6's [VERIFY] tags on
w1/w3 are retired; the named residual is only WHERE MAIN16 computes the
w1 transform (fn20 fill vs push site — MAIN16 raw not in-tree).

## Round-117 ADDENDUM — the consumption-side residual SCOPED (sample-level)

The "0.74-0.77× RMS" of §"the restored diagnostics" was pad-diluted: the
port renders a fixed 12288-sample frame, the references are shorter.
Over the reference lengths the truth is sharper:

| word | first divergent sample (port vs ref) | verdict |
|---|---|---|
| cafe | — | **BYTE-EXACT** end-to-end (6863 samples) |
| banana | 578 (0 vs 8) | inside event 5 |
| hello | 1134 (696 vs 664) | inside event 5 |
| cabana | 1737 (−1080 vs −1040) | inside event 5 |
| fox | 1828 (−432 vs −440) | inside event 5 |

ALL divergences live in **event 5** — the first event after the lead-in
skip, the opening `0x1b` run — and cafe's event 5 is structurally
IDENTICAL (code/waves/mix/gains/noise/sel) with only row/col VALUES
differing. The renderer core is proven (cafe exact); the residual is a
VALUE-DEPENDENT law inside one event class — small, amplitude-scaled
deltas (+8/−40) pointing at the row-glide/interpolation or a coefficient
index range, not a gross path error. The four words + first-diff samples
are the regression anchors for that campaign.

## Round-118 ADDENDUM — the "residual" DISSOLVED: the port's renderer is SAMPLE-EXACT vs the live engine

The round-117 scoping above was measuring the ENGINE'S OWN NOISE. The
definitive instrument — the per-sample emitted-word trace at the output
stage bp 0x1c008c3 (`port/tools/dump_mix_trace.py`, one debugger stop
per sample, 7074 stops for banana) — proves:

- **Port render vs engine-live trace: 0/7074 samples differ** — the
  CTL renderer, fed the engine's own table, is byte-exact end-to-end.
- **Engine-live vs the frozen svref WAV: 5.7% differ, first diff 578** —
  the EXACT signature round 117 attributed to the port. ROUND 120
  CORRECTION: this is NOT the engine's per-render nondeterminism (the
  engine is deterministic ACROSS processes — two fresh-process renders
  differ 0/7227) but the engine's **cross-utterance state carryover**:
  utt1 vs utt2 in ONE session differ from sample 578 (3.4% of samples),
  and the frozen svref was rendered after ~99 prior utterances in one
  session. The port is per-utterance (the 2119 capture convention), so
  it equals a FRESH-process render byte-exactly (0/7227) and carries no
  such residue — a property to note, not a divergence to fix. cafe's
  "byte-exact vs svref" was the below-noise case.

**The consumption side is CLOSED**: emission (b10 event gates) + arena
(rounds 115-117, byte-exact) + render (the new
`consumption_render_is_sample_exact_vs_the_live_engine` gate, vendored
trace `mixtrace_p00_banana.txt`) are all pinned law. The L1/L2 split
question is answered: there IS no consumption-side residual; the
remaining port-vs-golden-audio deltas, when golden audio someday
exists, decompose into emission-side rows (already gated) plus the
engine's own run-to-run noise floor (~5.7% of samples).

## Round-120 ADDENDUM — the noise floor's TRUE cause: the engine carries state ACROSS utterances

Round 118 attributed the svref deltas to the engine's run-to-run
nondeterminism. Round 120 measured it properly (the fresh tool
`port/tools/utt_lengths.py`, host protocol, no debugger):

| comparison | result |
|---|---|
| two FRESH processes, utt1 vs utt1 | **0/7227 differ** — the engine is deterministic |
| ONE process, utt1 vs utt2 | first diff at sample 578, **3.4%** differ |
| one process, ten utterances | lengths constant (7227 ×10) — no drift |
| under CPU load | unchanged — not timing |
| port render vs FRESH-process engine render | **0/7227 — byte-exact** |

So the engine's .data state (the fn08 emitter's sticky class word
0x1c25175a and its neighbours) **persists into the next utterance**,
and the frozen svref references — rendered after ~99 prior utterances in
one session — carry residue a fresh process does not. The port is
per-utterance by the 2119 capture convention, so it equals a
fresh-process render exactly. Two consequences, both pinned:

1. **A new gate** (`consumption_matches_a_fresh_process_engine_render`,
   vendored `engine_pcm_fresh_p00_banana.pcm`) — the reproducible
   reference, alongside the round-118 debugger-trace gate. Both are
   byte-exact; the svref WAV is NOT the right reference for a
   per-utterance port.
2. **The residue law itself** is still undecoded
   ([VERIFY-vox-cross-utt]): what exactly carries, and how it evolves
   across utterances, is now a named, measured target — the engine's own
   cross-utterance behaviour, reproducible in one process.

## Round-121 ADDENDUM — the carry DECODED and the port now reproduces it

Round 120 named the cross-utterance carry; round 121 pinned what it is
and made the port faithful to it.

1. **THE CARRY LIVES IN THE CTL's COEFFICIENT RAMP ACCUMULATORS**: the
   engine's event TABLES are identical across utterances (0/117 records
   differ — the fn08 emission does not carry), while the RENDER differs
   (utt1 vs utt2: 406/7227 samples, first at 578; utt2 == utt3 — the
   state settles). The binary's per-utterance init (0x1c0063a3 →
   0x1c006319-0x1c0063ef) zeroes the y1/y2 pairs and the amplitude/
   pitch accumulators and LEAVES the coefficient accumulators stale; the
   binary keeps ONE CTL state for the whole session.
2. **THE PORT NOW CARRIES**: the renderer is engine-scoped and the
   per-utterance init fires at every speak, so the port's utterance 2
   equals the ENGINE's utterance 2 byte-exactly (0/7227) — verified by
   the `cross_utterance_carry_matches_the_engine` gate against the
   engine's own pair (`engine_pcm_utt{1,2}_p00_banana.pcm`). The port
   previously built a fresh renderer per speak and silently dropped the
   carry — a real fidelity gap, since the original game spoke every
   utterance in one process.
3. **THE CACHE LAW**: a stateful engine's repeated utterance is not the
   same audio, so the synthesis cache key folds the engine's
   carried-state fingerprint (the resonator/gain/amplitude ramp
   accumulators). Stateles engines keep the constant 0. The bioclass
   play writes 39 distinct entries for 19 paras and exits rc 0.
4. **THE DETERMINISM LAW, RESTATED**: a FRESH engine reproduces its
   first render; a second render on the SAME engine carries. The old
   test asserted statelessness — true of the port, false of the original.
