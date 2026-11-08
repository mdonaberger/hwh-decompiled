// law: THE SEQUENTIAL EXECUTOR (owner directive 2026-11-01: "An HHI file is
// actually a timing file, and each entry in it happens one at a time… EVERY
// action waits until the previous one completes — speech, character
// movement, animations, title cards, SFX and music. This is a design
// limitation in Hollywood High and MUST be replicated in the port") —
// grounded decomp-first in readout 000 (`.omc/org/20261101-1010/
// readouts/000-slow-sequential-law.md`: pump chain MAIN16 1158/1138/1198/
// 11a0/1110 + HH16 1020/10e0/1078; span queue drained one-per-tick by the
// class-3 ticker `1198:10e0 → fn42 1158:2ce3`; blocking primitive = the
// op-10 callback records waiting on sound-completion `qwaveAddCallback
// 10e0:2b6d`; the thing-VM Wait gate `thing+0x32` is NEVER opened by any
// code in either binary → a Wait record permanently stalls its queue).
//
// The executor replaces the v0 ORACLE-STAMPING (R1'-R6', readout 004:
// stamps = absolute LUT window starts/ends) with a CURSOR WALK over LINE
// UNITS (the HHI stream's paragraph units — an `op 7 [+ inline ops] + text`
// line; a blank-line-separated standalone op run is its own unit). The
// cursor only ever moves through PER-OP DURATIONS:
//
//   per-line parts (readout 000 §2 table — "what blocks, what fires async"):
//   • para speech  = the LUT window (`paras` — the absent-SVTTS doctrine:
//     the window IS the speech duration; the CHAIN ANCHOR is window.end —
//     ticket scope; every back-to-back demo para reproduces its golden
//     window exactly through it), completion = wrap_max(cursor, window.end)
//     — or speech_open + the play's own LUT floor for a para that missed
//     text-identity binding (the walk's order/floor fallback; zero-time
//     lines are a BUG — ticket scope 2). Under a loaded ERRATA sidecar
//     (ticket A3) a para whose surface identity misses the LUT binds the
//     sidecar's measured real duration FIRST (the errata band marker,
//     rebased onto the voice open like an injection — kind para(errata)),
//     and only a true miss floors.
//   • scene soundtrack (`is_soundtrack`) = plays its FULL LENGTH as its
//     line's blocking bed at the ENGINE rate law; the bed runs CONCURRENTLY
//     under a line-head title (golden f00002@0: "title draws at line
//     arrival; ambience concurrent under it") but gates the line's speech
//     to bed_end
//   • head-of-line one-shots (a run of op 5s directly before the text /
//     tail title / line end — the walk computes the adjacency) = CONCURRENT
//     channels; the gate = their MAX (golden title2: 3135 + max(1122 45,
//     1123 39) = 3180 EXACT; a sum would give 3219)
//   • mid/end-text one-shots = fire at their text position, ASYNC (zero
//     cost — P9/P10/P11 open +0 with mid-text sounds; Gary exits 4605 with
//     tail-856 still playing; trailing 857/1111 ride past the walk end)
//   • title = draws at its gate; hold 60 as the line completion when it is
//     the line tail (3180 + 60 = 3240 EXACT)
//   • stage op 18 = instant, fires at the PREVIOUS para's END (+0, 7/7
//     golden onsets) when it tails a para line, at the cursor when it
//     heads a line (op18-14#1 at 0)
//   • walk-in (op 15 + op 3) = the glide 45 with the line's speech at
//     arrival+60 (glide 45 + settle 15; golden 3615-3660 / speech 3675)
//   • exits (op 16) = instant at the para's completion; the NEXT line
//     arrives +45 (exit gap) and its para speech opens +60 (golden 4605 →
//     P19 arrival 4650 → speech 4710)
//   • an empty op-7 beat line (demo's Gary beat) = head sound gate + beat
//     settle 50 (the ONE fitted constant, [VERIFY]; readout 000 §3
//     residual 1) — resolver-miss NOTE stays (identity binding as today)
//   • state ops (2/4/19) = settle at arrival, arrival + 60 on a walk-in
//     line (the glide must complete before the pose re-select): P19's
//     mood-16 measured in (4635,4665] = its arrival 4650; P13's re-select
//     measured at the speech open ≈3674-3675 (the v0 R4' green value);
//     P14-P18 land at window.start exactly (readout 000 §2 row)
//   • op 1 ACTN = fires at the para's inline text position (speech_open +
//     min(words × 5, span) — the v0 R6' law shape kept, now over the
//     COMPUTED window)
//   • op 17 word replace / ops 8/12/14 = 0 (surface riders, verbatim
//     retention)
//
//   leads (readout 000 §1.5): +0 for a pre-parsed para after a para (14/19
//   demo paras — the engine chops the next line's spans during the current
//   speech); +45 exit gap then +60 lead after an exit; +50 beat settle; a
//   +15 OPENING_SPEECH_EPSILON on the play's FIRST speech-open (the
//   after-ambience epsilon: demo P1 = 297+15 = 312 vs frame 315; the
//   cross-play band is 0..15 — 005 −10, bioclass −5; readout 000 §3
//   residual 4 — [VERIFY]).
//
//   THE STRICT AUDIO QUEUE (owner interjection 2026-11-01, ticket 002 —
//   "ONE action at a time; NOTHING overlaps; the room intro music plays in
//   its ENTIRETY before the next dialogue line or the narrator speaks; SFX
//   never simultaneous with any other audio"): every sound — scene bed,
//   head one-shot, mid/end-text rider — enters the executor's SERIALIZED
//   audio queue ([`Timeline::audio_cues`]) at the first free tick (a MAX
//   over its op-5 stamp and every PRECEDING cue's end — never a parallel
//   start) and owns the output exclusively for its full class-law length.
//   The speech occupies the queue too: a bound para's occupancy runs from
//   its VOICE OPEN (the computed speech-open, itself gated by the bed and
//   the queue — the bed-intro law) to its span end; an INJECTED para's
//   window is REBASED onto that voice open (ticket 002 — the L2
//   window=(arrival, arrival+ticks) construct let the voice bleed
//   speech_open−arrival ticks past its blocking window whenever a bed or
//   lead preceded the para). TWO layers, deliberately: the VISUAL cursor
//   never waits on the queue (the golden line-pacing laws — G2.1's
//   head-gate MAX 3180, the beat settle — stay byte-identical; the frames
//   gate pins this), while the AUDIO SCHEDULE is strictly sequential; the
//   mixer (hwh-app/mix.rs) asserts the emitted schedule tick-disjoint and
//   ERRORS on any overlap — an overlap is a schedule bug surfaced, never
//   mixed around.
//
//   NAMED-CONSTANT DISPOSITION — RESTAGE_DRAIN_TICKS (ticket scope asked
//   for a "+15 restage drain after a same-scene restage op-18"): the
//   constant is defined and cited but NOT APPLIED, because its own corpus
//   has a counter-case: op18-14#3 at 2445 is the IDENTICAL 11→14 restage
//   transition shape (same prior scene 11, same target scene 14, same
//   tail-of-para position) and takes +0 (P10 opens 2445 exactly), while
//   op18-14#4 at 2865 shows the +15 (P12 opens 2880 — readout 000 named it
//   "indistinguishable from the measured band blank; [VERIFY]", durations
//   note 6 lists 2865-2880 as a true VM band blank). Any trigger that
//   fires on one and not the other would be a fit, not a law. The demo
//   table closes at P12 = 2865 (−15 = one capture grid step) WITHOUT it;
//   the CEO may rule otherwise (readout 001 carries the decision point).
//
//   THE SERIAL TIMING LAWS (scout-fseriallaws, wave 20261104):
//   • LAW #1 — the op-9 title overlay is bounded by its LINE: R3 hold 60
//     with inline text after, the line's own completion otherwise (bound
//     at close_line by the walk), persist sentinel ONLY where no later
//     content line exists (005's THE END). TITLE_PERSIST_TICKS is that
//     sentinel — never a general visible-window law.
//   • LAW #6 — the SEQUENTIAL EXECUTOR: a live op-1 action is a FINITE
//     stage job ending at fire + total_ticks; the next line's VOICE OPEN
//     queues behind it (`Timeline::set_line_action_block`, consumed in
//     text_crossed; the arming line's own voice is not blocked), and the
//     walk surfaces every live action's end so the END/RESTORE lands at
//     its true tick on the frame timeline.
//   • LAW #7 — MOVES TWEEN (MAIN16 `1178:0624`): every op-3 (the op-15
//     pair and the lone form) walks the stepper — N = trunc(dist/speed),
//     one integer step per tick, endpoint exact (`state::stepper_ticks`,
//     `Glide::position_at`); WALK_TICKS=45 (a fitted window constant) is
//     deleted, superseded by the step count.
//
// All arithmetic is integer ticks, wrap-aware in u16 (PLAN.md:285: 16-bit
// wraparound is behavior — `wrap_after`/`wrap_max` discipline kept from v0,
// R5). No wall clock anywhere. The v0 R1'-R6' rules are DELETED: the
// executor's stamps EMERGE from the cursor sums (the reconciliation table,
// hwh-logic/tests/reconciliation.rs, is the acceptance).
#![allow(dead_code)]

use hwh_assets::SoundClock;
use hwh_hhi::Command;
use std::collections::BTreeMap;

/// Tick rate: durations.json note "tick = 30 x seconds"; the same 30 fps
/// WM_TIMER law as `hwh_host::pump::TICKS_PER_SECOND` (aliased, not re-derived).
pub const TICKS_PER_SECOND: u32 = hwh_host::TICKS_PER_SECOND;

/// Title hold: the line completion of a line whose TAIL is an op 9
/// (durations.json: title window 106.0→108.0 s over black, "hold 60";
/// golden title2 3180 → op18-20 3240 EXACT). [VERIFY] — one anchor.
pub const TITLE_HOLD_TICKS: u16 = 60;

/// The title SURFACE's visible-window sentinel (LAW #1 — scout-fseriallaws):
/// PROVISIONAL at the op-9, and final ONLY for a title in the play's LAST
/// line unit — no next line ever arrives, so the overlay persists (demo
/// THE END, 25 golden frames). Every NON-final text-less title has the
/// sentinel REPLACED by its own line's completion at the walk's close_line
/// (the next line unit's arrival — demo T2: 3240, where the restage lands
/// on the same tick so both readings coincide). EXCEPTION (PARITY-2, the
/// PLAY-OPEN POSTER): a text-less op-9 in the play's OPENING line never
/// arms the sentinel at all — the original clears it when playback begins
/// (golden original-bioclass frames p00036-p00385 pre-click only, yellow
/// count 282→168 at frame 386), so its `until` is its own draw tick (the
/// dispatch op-9 arm; never visible in the walk window). bioclass T1 is
/// that case — its old "bed-gated completion 391" window was the unbound
/// line cadence (PARITY-1) and contradicted the golden pixels.
/// TITLE_HOLD_TICKS stays the line-COMPLETION pacing law.
pub const TITLE_PERSIST_TICKS: u16 = u16::MAX;

/// The walk-in lead: a para line that carries an op 15 walk-in opens its
/// speech at arrival + 60 (glide 45 + settle 15; golden P13 arrival 3614,
/// glide end 3659, speech 3674). Readout 000 §2/§3. The STATE-OP settle
/// takes the same lead on a walk line (module header).
pub const WALK_LEAD_TICKS: u16 = 60;

/// The exit gap: a line whose tail fired an op 16 exit hands the stage to
/// the next line + 45 after the para's completion (golden: Gary exits 4605,
/// P19 arrival 4650). Readout 000 §2/§3.
pub const EXIT_GAP_TICKS: u16 = 45;

/// The dead-air lead after an exit: the next para's speech opens at its
/// arrival + 60 (golden P19 speech 4710 = 4605 + 45 + 60). Readout 000
/// ("exits are instant at para end with the next arrival +45 and speech
/// +60"). NB: state ops do NOT take this lead (P19's mood measured in
/// (4635,4665] — the engine re-selects at the arrival during the gap).
pub const DEAD_AIR_LEAD_TICKS: u16 = 60;

/// The beat settle: an empty op-7 line (no text, no title, no bed — the
/// demo's Gary beat `<< 7 6 >><< 5 822 >>` before P13) completes at its
/// head-gate cursor + 50. The ONE fitted constant (readout 000 §3
/// residual 1: "indistinguishable from 45+grid"; ticket pins 50). [VERIFY]
/// — a second corpus instance needed.
pub const BEAT_SETTLE_TICKS: u16 = 50;

/// The opening speech epsilon: the play's FIRST speech-open lands at its
/// computed open + 15 (demo P1: ambience 297 + 15 = 312 vs golden frame
/// 315, Δ−3). The cross-play band is 0..15 (005 −10, bioclass −5 — readout
/// 000 §3 residual 4); +15 is the demo-pinned end. [VERIFY].
pub const OPENING_SPEECH_EPSILON: u16 = 15;

/// The op-1 play-action INLINE fire rate (readout 000 §3.3/§5, carried from
/// v0 R6'): the action fires at the para's inline text position —
/// speech_open + min(words × 5, span) ticks. Golden anchors (005, 2 fps):
/// John-Luke's body change f34→f36 ≈510-540 in window [390,585) (23 words ×
/// 5 = 505 — inside); Dr X's ≈4005 in [3930,4200). [VERIFY] the exact rate.
pub const ACTION_WORD_TICKS: u16 = 5;

/// The named-but-unapplied restage drain (module header disposition):
/// readout 000 §1.5/§3's one-instance +15 after a same-transition restage;
/// the corpus counter-case op18-14#3 (the identical transition, +0) makes
/// any trigger a fit. Kept as a NAMED constant with its citation, never
/// applied, never silent.
pub const RESTAGE_DRAIN_TICKS: u16 = 15;

/// The soundtrack class table (readout 000 §1.4 — measured per play):
/// scene soundtracks block their whole line at the ENGINE rate law. demo
/// 1538 ('Living Room; day') / 1544 ('Locker'); 005 1014 ('Tango',
/// sound_play @0 and @3930); bioclass 1026 ('Rock & Roll'); 1535..1552 =
/// the SCENES2.RF scene-named ambience bank ('Bathroom 5/15' …). An op 5
/// id outside this set is a ONE-SHOT (gate/async class) at the file rate
/// law. A future play with a new ambience id misclassifies as a one-shot —
/// logged, never silent (readout 001 carries the disposition).
pub fn is_soundtrack(id: i16) -> bool {
    (1535..=1552).contains(&id) || id == 1014 || id == 1026
}

/// A stamped playback event (the op 5/7/9/13/17 + opaque-op 8/12/14
/// emission surface; no audio, no caption rendering — P2/P3).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum TimelineEvent {
    /// op 5 — sound cue (event only; `<< 5 soundId >>`).
    SoundCue { tick: u16, sound_id: i16 },
    /// op 7 — speak: the following para belongs to `char_id`.
    Speak { tick: u16, char_id: i16 },
    /// op 9 — title card [VERIFY] (`<< 9 style \rTitle\0 alignment >>`).
    TitleCard {
        tick: u16,
        style: i16,
        /// Raw escaped token as authored (e.g. `\rFriends\sForever?\0`).
        text_raw: String,
        alignment: i16,
    },
    /// op 18 / op 8 — a restage happened (the new scene id / row).
    Restage { tick: u16, scene: i16 },
    /// An ACTN script's snd word at its queue offset
    /// (scout-iaction-sfx; the strict-queue placement happens in the
    /// walk, the same law as op-5).
    ActionSnd { tick: u16, sound_id: i16 },
    /// op 13 — action/beat (no state change is derivable from the corpus;
    /// recorded, never dropped).
    Beat { tick: u16, n: i16 },
    /// op 17 — word replacement [VERIFY] (`<< 17 surface\0 replacement\0 >>`).
    WordReplace {
        tick: u16,
        surface_raw: String,
        replacement_raw: String,
    },
    /// op 15 walk start (readout 002 §1/§2: `(slot, x, y, pose)` — the
    /// ABSOLUTE glide start + POSE entry; recorded, not positioning logic).
    WalkStart {
        tick: u16,
        slot: i16,
        x: i16,
        y: i16,
        pose: i16,
    },
    /// op 1 — play action (readout 000 §5: HHI_FORMAT.md's "set_pose" is a
    /// doc name; the arg is the 1-based index into the design's ACTN action
    /// list, ascending-id order [VERIFY — readout §7 #1]). The event
    /// records the raw args; dispatch resolves the first-cel pose (STATIC —
    /// readout §3.3: no frame cycling). `char_id` is the HHI charId (the
    /// slot; design = 10 + slot, cel_resolution law 2).
    ActionPlay { tick: u16, char_id: i16, action: i16 },
    /// Ops 8/12/14 and any other id outside the handled set: retained
    /// verbatim with their raw args — never silently dropped (ticket 007;
    /// op 8 evidence: example hhi/hippie.hhi shot+title form; census test
    /// pins the corpus counts).
    ///
    /// SEMANTICS NOW BINARY-PINNED (round 39, MAIN16 seg-8 parser arms +
    /// record readers, relocation-resolved): **op 12** = the per-slot
    /// TALK-STATE TOGGLE — reader `1090:1219`: `if field+0x48 == 2 → 1
    /// else → 2` (a flip per occurrence; the serializer writes the new
    /// state, hence args (slot, 1|2)); the records are 0x4a B, class
    /// vtable @seg19 fixup-zone 0x124f → `1090:0c06`; corpus behavior:
    /// rides the SPEECH boundaries of the speaking slot (state 1 right
    /// after `<< 7 slot >>`, state 2 at para close). The port needs no
    /// dispatch on it: the talking-pose cel arm (`pose+50 ⇔
    /// field37≠field35`, cel_resolution law, golden-validated) derives
    /// the same state from the para window — the two laws are redundant,
    /// corpus-consistent. **op 14** = a flag-state record in the action
    /// band (args (1, 0|1); 0x49 B, class @seg49 zone 0x1a2e →
    /// `1180:132a`, the segment AFTER the ActionSequence band); corpus:
    /// philned-only ×6. No consumer derived — retained verbatim.
    Opaque { tick: u16, op: u8, args: Vec<String> },
}

/// The event sink: the walk pushes every [`TimelineEvent`] here in stamp
/// order. (A future host routes this to audio/caption surfaces; P2/P3.)
pub type EventLog = Vec<TimelineEvent>;

/// One executed LINE UNIT's computed timeline (the walk's per-entry
/// evidence — "entries visibly pausing for their durations"). Pushed by
/// [`Timeline::close_line`].
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct LineRec {
    /// The line's arrival (the cursor when the line began).
    pub arrival: u16,
    /// The line's completion (the cursor when the NEXT line may begin).
    pub completion: u16,
    /// The computed speech-open tick of a text para, if any.
    pub speech_open: Option<u16>,
    /// The LUT window the para bound (start, end), if any. For an INJECTED
    /// para this is the REBASED window (arrival, arrival + real duration) —
    /// the marker pair it resolved from is in [`LineRec::marker`].
    pub window: Option<(u16, u16)>,
    /// The line's kind (diagnostics + the pacing gate). Para modes:
    /// "para" / "para(injected)" (real-speech duration) /
    /// "para(floored)" / "para(unbound)" — the doctrine print reads this.
    pub kind: &'static str,
    /// The injection evidence (ticket L2): the sentinel-band marker window
    /// whose table row replaced this para's LUT window. None = LUT replay.
    pub marker: Option<(u16, u16)>,
    /// The VOICE OPEN (ticket 002's strict queue): where the para's
    /// synthesized voice actually starts — the computed speech-open, gated
    /// by the bed AND the serialized audio queue. For an injected para
    /// this is also the rebased window's start. May exceed
    /// `speech_open` when a preceding cue's serialized end runs past the
    /// visual open; the visual open itself is never moved by it.
    pub voice_open: Option<u16>,
    /// The line's normalized para text (the walk's classification —
    /// `normalize_para_text` identity, the SAME law as the LUT/manifest
    /// keys). The audio surface matches manifest cues to lines by this.
    /// `None` for text-less lines (beats, stage/bed, titles).
    pub key: Option<String>,
}

/// One SERIALIZED audio-cue emission (ticket 002's strict queue): `tick`
/// is the cue's exclusive start — ≥ its op-5 stamp and ≥ every preceding
/// cue's end (a MAX over preceding ends, never a parallel start) — and
/// `ticks` its full class-law length (soundtrack = the engine rate, one-shot
/// = the file rate; the same [`SoundClock::ticks`] values the executor
/// paced with). The mixer renders exactly this schedule and errors on any
/// overlap it could carry.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AudioCue {
    pub tick: u16,
    pub sound_id: i16,
    pub ticks: u16,
}

/// The executor: the integer-tick cursor + the open line's blocking state.
#[derive(Debug, Clone)]
pub struct Timeline {
    tick: u16,
    /// SoundClock-backed per-op sound durations (`None` = no clock: sounds
    /// measure 0 ticks and log a note — tests' mini-plays).
    clock: Option<SoundClock>,
    /// The duration-injection table (ticket L2): RESOLVED marker window →
    /// REAL speech duration in ticks. When a bound window is a marker (the
    /// sentinel band — `paras::MARKER_BASE`), bind_para REBASES it onto the
    /// line's arrival: window = (arrival, arrival + ticks) — the para's
    /// blocking IS the real audio (the chain anchor law). Empty = the LUT
    /// is authoritative (zero-delta default).
    injections: BTreeMap<(u16, u16), u16>,
    /// The ERRATA overlay's rebase table (ticket A3): marker window →
    /// REAL speech duration in ticks, from `paras::RuntimeWindows::errata_map`
    /// (the sidecar rows whose surface identity misses both the LUT and the
    /// injections). Same rebase law as `injections`; the LineRec kind reads
    /// `para(errata)` so the provenance stays distinct. Empty = no sidecar.
    errata: BTreeMap<(u16, u16), u16>,
    /// The open line (None between lines).
    line: Option<LineState>,
    /// The play's first speech-open pending flag (OPENING_SPEECH_EPSILON).
    first_speech: bool,
    /// The previous line ended with a tail op-16 exit (the next line
    /// arrives +45 and its para speech opens +60).
    after_exit: bool,
    /// Resolver-miss style notes (unbound op-7s, unknown sound ids, the
    /// beat binding); drained by the walk. Never a silent fallback.
    notes: Vec<String>,
    /// Per-line records (the walk's evidence table).
    pub lines: Vec<LineRec>,
    /// The STRICT QUEUE's frontier (ticket 002): the first free audio tick
    /// — every cue's serialized start is the MAX of its op-5 stamp and
    /// this, and every cue (and every bound para's speech occupancy)
    /// advances it by its full length.
    audio_until: u16,
    /// REAL audio occupancy (owner ruling 2026-11-05, the 005 t≈00:18
    /// overlap): advanced ONLY by actual sound cues and INJECTED speech —
    /// never the LUT pacing windows (which carry no audio in replay).
    /// Actions queue behind this ([`Timeline::stamp_for_action`]): the
    /// golden law that nothing parallels applies to what SOUNDS.
    real_audio_until: u16,
    /// The serialized emission, in stamp order (the mixer's exact input —
    /// tick-disjoint by construction; the mixer re-asserts it).
    audio: Vec<AudioCue>,
    /// LAW #6's ACTN block for the OPEN line: the max live-action end
    /// (fire + total_ticks) over the actions armed BEFORE this line began
    /// — the walk snapshots it at begin_line and `text_crossed` holds the
    /// line's VOICE OPEN past it (the speech para is an indefinite job
    /// that queues behind the finite action job; the engine's per-op
    /// duration booking FUN_1160_047c main16_raw.c:32044 + the in-order
    /// pump drain FUN_1158_2daa +0x92). The VISUAL open/pacing never
    /// moves; an injected para's window rebases onto the blocked voice
    /// open (so its caption/mouth/audio shift with it — bioclass: the
    /// 2628 laugh holds Susan's reply from 2661 to 2700; Gus's `<<1 1 8>>`
    /// @4387 holds line 22 from 4422 to 4543).
    action_block: Option<u16>,
}

/// The open line's execution state.
#[derive(Debug, Clone, Default)]
struct LineState {
    /// The cursor when the line began.
    start: u16,
    /// The pending head-gate: the max over the line's head one-shot run
    /// (each sound registers start + len; the group closes at the first
    /// blocking part / line close). None = no pending gate.
    gate: Option<u16>,
    /// The soundtrack bed's pending completion (start + full length).
    bed_end: Option<u16>,
    /// The line's op-7 char, if it opened with one.
    speaker: Option<i16>,
    /// The LUT window the para bound (start, end) — the CHAIN ANCHOR is
    /// window.end. For an injected para: (arrival, arrival + real ticks).
    window: Option<(u16, u16)>,
    /// The para's window is an INJECTED real-speech duration (ticket L2) —
    /// the marker was rebased onto the arrival at bind time.
    injected: bool,
    /// The injected duration in ticks (ticket 002's rebase reads it at the
    /// voice open — the window anchors where the voice actually sounds).
    injected_ticks: Option<u16>,
    /// The marker window the injection resolved from (the LineRec's
    /// provenance evidence).
    marker: Option<(u16, u16)>,
    /// The marker came from the ERRATA overlay (ticket A3), not the
    /// injection table — the LineRec kind prints `para(errata)`.
    errata: bool,
    /// The floor duration for a para that missed text-identity binding
    /// (the walk resolves it from the play's own LUT — its shortest
    /// window; zero-time lines are a BUG after ticket 001).
    floor: Option<u16>,
    /// The computed speech-open tick (set at the first text crossing).
    speech_open: Option<u16>,
    /// The VOICE OPEN (ticket 002's strict queue): speech-open gated by
    /// the bed AND the serialized queue — where the voice actually starts.
    voice_open: Option<u16>,
    /// The line carries an op-15 walk-in (the +60 lead law).
    walk_line: bool,
    /// The line's normalized para text (the walk sets it at classification;
    /// `close_line` publishes it on the [`LineRec`]) — the audio surface
    /// matches manifest cues to lines by this identity.
    key: Option<String>,
    /// The line follows an exit (the +60 dead-air lead law).
    lead_exit: bool,
    /// A Text segment was crossed (the head-gate group closed).
    text_seen: bool,
    /// THE STAGE-DIRECTION LINE (ticket A1 — the owner's finding): the
    /// chunk-head free text (NO op-7 — HHI_FORMAT.md's op-7 law: speech is
    /// op-7-bound text) is a DIRECTION for the actors: it binds its LUT
    /// window for PACING (the demo narration [315,885) is golden-pinned
    /// through it, reconciliation.rs), draws as CAPTIONS (the demo caption
    /// LUT pages 315..885 — the display side), and is NEVER spoken: no
    /// speech-open, no voice, no injection, no mouth. The demo's narrator
    /// para ("Gary's parents just left…") is the corpus case; the port's
    /// former behavior (bind it as a para + inject a voice) was owner
    /// finding #1.
    direction: bool,
    /// A title was drawn on this line (a later text binds the narrator
    /// window; the title is not the line tail then).
    title_drawn: bool,
    /// The draw stamp of that title (the hold law anchors on it).
    title_stamp: Option<u16>,
    /// The title hold already applied (settle + close must not double-apply).
    hold_applied: bool,
    /// The line's tail fired an op 16 exit.
    exit_tail: bool,
}

impl Default for Timeline {
    fn default() -> Timeline {
        Timeline {
            tick: 0,
            clock: None,
            injections: BTreeMap::new(),
            errata: BTreeMap::new(),
            line: None,
            first_speech: true,
            after_exit: false,
            notes: Vec::new(),
            lines: Vec::new(),
            audio_until: 0,
            real_audio_until: 0,
            audio: Vec::new(),
            action_block: None,
        }
    }
}

/// Wrap-aware "is `candidate` at or after `base` in 16-bit tick space":
/// forward iff the wrapping distance is in the lower half (the engine's
/// tick arithmetic is 16-bit — PLAN.md:285).
fn wrap_after(candidate: u16, base: u16) -> bool {
    candidate != base && candidate.wrapping_sub(base) < 0x8000
}

/// Wrap-aware max: the later of two ticks in 16-bit space (R5).
fn wrap_max(a: u16, b: u16) -> u16 {
    if wrap_after(b, a) {
        b
    } else {
        a
    }
}

/// The op-1 INLINE fire law (readout 000 §3.3, [`ACTION_WORD_TICKS`]): the
/// action fires at the para's inline text position — speech_open +
/// min(words × 5, span) where `spoken_prefix` is the para text BEFORE the
/// op-1 and span = completion − speech_open. Wrap-aware maxed against the
/// cursor (R5). Pure so tests and the timeline share one arithmetic.
pub fn action_fire_tick(window: (u16, u16), spoken_prefix: &str, cursor: u16) -> u16 {
    let words = spoken_prefix.split_whitespace().count() as u32;
    let span = window.1.wrapping_sub(window.0) as u32;
    let ahead = (words * ACTION_WORD_TICKS as u32).min(span) as u16;
    wrap_max(cursor, window.0.wrapping_add(ahead))
}

impl Timeline {
    pub fn new() -> Timeline {
        Timeline::default()
    }

    /// The executor with the RF sound clock (real per-op sound durations —
    /// the production walk path).
    pub fn with_clock(clock: SoundClock) -> Timeline {
        Timeline {
            clock: Some(clock),
            ..Timeline::default()
        }
    }

    /// A cursor already at `tick` (wrap tests; integer state only).
    pub fn at(tick: u16) -> Timeline {
        Timeline {
            tick,
            ..Timeline::default()
        }
    }

    /// Current tick (integer counter view).
    pub fn tick(&self) -> u16 {
        self.tick
    }

    /// Force the cursor forward to `target` (the pump drives there; the
    /// walk never moves time backwards — R5).
    pub fn advance_to(&mut self, target: u16) {
        self.tick = wrap_max(self.tick, target);
    }

    /// Drain the notes (unbound op-7s, unknown sound ids) — the walk's
    /// honest gap report, the resolver-miss pattern (`CelResolver::misses`).
    /// Never a silent fallback.
    pub fn take_notes(&mut self) -> Vec<String> {
        std::mem::take(&mut self.notes)
    }

    /// The SERIALIZED audio schedule (ticket 002): every emitted cue —
    /// beds, head one-shots, async riders — in emission (stamp) order,
    /// tick-disjoint by the queue law. The mixer renders exactly this and
    /// re-asserts the disjointness (an overlap is a schedule bug).
    pub fn audio_cues(&self) -> &[AudioCue] {
        &self.audio
    }

    /// The queue frontier (the first free audio tick) — diagnostic.
    pub fn audio_until(&self) -> u16 {
        self.audio_until
    }

    /// Record one executor note (the walk's floored-para reports).
    pub fn add_note(&mut self, note: String) {
        self.notes.push(note);
    }

    /// Sound ticks for `id` under the class law (module header): soundtracks
    /// at the engine rate, one-shots at the file rate. Unknown id → None +
    /// a note (never a guessed length).
    fn sound_ticks(&mut self, id: i16) -> Option<u32> {
        match &self.clock {
            Some(clock) => {
                let law = is_soundtrack(id);
                match clock.ticks(id, law) {
                    Some(t) => Some(t),
                    None => {
                        self.notes.push(format!(
                            "sound {} not found in the RF sound clock (class: {})",
                            id,
                            if law { "soundtrack" } else { "one-shot" }
                        ));
                        None
                    }
                }
            }
            None => {
                self.notes.push(format!(
                    "sound {} has no clock (Timeline::new test path) — 0 ticks",
                    id
                ));
                None
            }
        }
    }

    /// Begin a line unit at the cursor. `para_line` = the line opens with
    /// an op 7 (the walk's split knows). The after-exit gap (+45) and the
    /// dead-air lead (+60) apply to PARA lines only: P19's arrival is
    /// 4605+45 (golden), while a tail op-16's ASYNC RIDER line (the demo's
    /// trailing 857/1111) arrives at the exit's own tick and rides past.
    pub fn begin_line(&mut self, para_line: bool) {
        let was_exit = self.after_exit;
        if para_line {
            // The gap/lead are PARA laws: structure lines (the raw `\r`
            // runs the splitter carves out, async rider lines) pass the
            // exit state through untouched until the next op-7 line.
            self.after_exit = false;
        }
        let lead = was_exit && para_line;
        if lead {
            self.tick = self.tick.wrapping_add(EXIT_GAP_TICKS);
        }
        self.line = Some(LineState {
            start: self.tick,
            lead_exit: lead,
            ..LineState::default()
        });
        // The ACTN block is the OPEN line's snapshot (the walk sets it right
        // after begin_line; reset here so a block never leaks across lines).
        self.action_block = None;
    }

    /// LAW #6's begin-line snapshot (the walk calls this right after
    /// [`Timeline::begin_line`]): the max live-action end (fire + total)
    /// armed before this line — `text_crossed` holds the line's voice open
    /// past it. `None` = no live action (or every live action already
    /// expired at the arrival).
    pub fn set_line_action_block(&mut self, block: Option<u16>) {
        self.action_block = block;
    }

    /// A Text segment was crossed: close the head-gate group and compute
    /// the bound para's speech-open (the lead law + the opening epsilon +
    /// the bed gate). The tick does NOT jump to the window end here — the
    /// CHAIN ANCHOR applies at the settle (tail blockers / close_line).
    pub fn text_crossed(&mut self) {
        let st = match self.line.as_mut() {
            Some(st) => st,
            None => return,
        };
        // THE STAGE DIRECTION (ticket A1): the direction's text closes the
        // head-gate group (the visual law — the bed/title prep completes)
        // but never computes a speech-open, voice-open or queue occupancy:
        // directions are silent instructions (see `LineState::direction`).
        // The pacing anchor (window.end) still applies at the settle.
        if st.direction {
            st.text_seen = true;
            let gate_closed = if let Some(gate) = st.gate.take() {
                self.tick = wrap_max(self.tick, gate);
                self.tick
            } else {
                self.tick
            };
            // THE ANNOUNCER BLOCK (owner ruling): an injected direction
            // anchors its REAL audio window at the gate-closed open —
            // the same law a spoken para's speech takes (head one-shots
            // + the opening epsilon; the strict-queue gate pinned the
            // collision when this anchored at the raw line start).
            if let Some(ticks) = st.injected_ticks {
                let mut open = wrap_max(st.start, gate_closed);
                if self.first_speech {
                    open = open.wrapping_add(OPENING_SPEECH_EPSILON);
                    self.first_speech = false;
                }
                st.speech_open = Some(open);
                // THE STRICT QUEUE (ticket 002, the same law a spoken
                // para takes): the announcer's voice owns the output from
                // the first free tick at/after the open — it queues
                // behind the opening one-shots (sound 1538's 297 ticks)
                // and the ACTN block; the rebase anchors there.
                let voice_open = wrap_max(open, self.audio_until);
                let voice_open = match self.action_block {
                    Some(blk) => wrap_max(voice_open, blk),
                    None => voice_open,
                };
                st.voice_open = Some(voice_open);
                st.window = Some((voice_open, voice_open.wrapping_add(ticks)));
                self.tick = wrap_max(self.tick, voice_open);
                self.audio_until = wrap_max(self.audio_until, voice_open.wrapping_add(ticks));
                self.real_audio_until = wrap_max(self.real_audio_until, voice_open.wrapping_add(ticks));
            }
            return;
        }
        if st.text_seen {
            return;
        }
        st.text_seen = true;
        let bound = st.window.is_some() || st.floor.is_some();
        if bound && st.speech_open.is_none() {
            // The lead: walk-in lines open at arrival + 60 (glide 45 +
            // settle 15); a para after an exit at arrival + 60; all others
            // (pre-parsed) at arrival + 0 (readout 000 §1.5). The base is
            // the ARRIVAL (the earlier ops — state-op settles — never push
            // the speech open past the line's own prep).
            let lead = if st.walk_line || st.lead_exit {
                DEAD_AIR_LEAD_TICKS
            } else {
                0
            };
            // The head gate closes here: the speech cannot open before the
            // head one-shots finish (concurrent channels, gate = max).
            let gate_closed = if let Some(gate) = st.gate.take() {
                self.tick = wrap_max(self.tick, gate);
                self.tick
            } else {
                self.tick
            };
            let mut open = wrap_max(st.start.wrapping_add(lead), gate_closed);
            // A soundtrack bed in the line gates the speech to its end
            // (concurrent under the title, blocking for the speech —
            // golden P1: 297 + ε = 312).
            if let Some(bed) = st.bed_end {
                open = wrap_max(open, bed);
            }
            // The play's first speech takes the opening epsilon ON TOP of
            // the computed open (readout 000 §3 residual 4 — module
            // header): the demo's bed lands 297, +15 = 312.
            if self.first_speech {
                open = open.wrapping_add(OPENING_SPEECH_EPSILON);
                self.first_speech = false;
            }
            st.speech_open = Some(open);
            self.tick = wrap_max(self.tick, open);
            // THE VOICE OPEN + OCCUPANCY (ticket 002's strict queue): the
            // speech enters the queue too — it owns the output from the
            // first free tick at/after its computed open (a preceding
            // rider's serialized end may run past the visual open; the
            // VISUAL open itself is never moved by the queue).
            // LAW #6: the ACTN block rides here as well — the speech job
            // queues behind the live action job (the walk's begin_line
            // snapshot); the voice (and, for an injected para, the whole
            // rebased window) waits fire+total out.
            let voice_open = wrap_max(open, self.audio_until);
            let voice_open = match self.action_block {
                Some(blk) => wrap_max(voice_open, blk),
                None => voice_open,
            };
            st.voice_open = Some(voice_open);
            // INJECTED REBASE (ticket 002): the window anchors at the VOICE
            // OPEN — the post-gate, post-bed, post-queue tick where the
            // voice actually sounds — never the bare arrival (the L2
            // construct bled speech_open−arrival ticks of voice past the
            // blocking window; the owner's bed-intro case falls out here:
            // demo P1 bed_end 297 ≤ open 312 = 297 + ε).
            if let Some(ticks) = st.injected_ticks {
                st.window = Some((voice_open, voice_open.wrapping_add(ticks)));
            }
            // The speech OCCUPIES the queue for its span: injected = the
            // real duration from the voice open; LUT/floored = the bound
            // window (or the floor span from the open). Later cues in the
            // stream serialize behind the speech — a mid-text or tail SFX
            // can never sound during it.
            let occ_end = st
                .window
                .map(|w| w.1)
                .unwrap_or_else(|| voice_open.wrapping_add(st.floor.unwrap_or(0)));
            self.audio_until = wrap_max(self.audio_until, occ_end);
            if st.injected_ticks.is_some() {
                self.real_audio_until = wrap_max(self.real_audio_until, occ_end);
            }
        } else {
            // An unbound line with text (the demo's beat rides its op-7;
            // the empty text still closes the gate group).
            st.speech_open = None;
            if let Some(gate) = st.gate.take() {
                self.tick = wrap_max(self.tick, gate);
            }
        }
    }

    /// The stamp a command applies at, updating the executor's blocking
    /// state. `gates` = the op sits in the line's HEAD ONE-SHOT GROUP (a
    /// run of op 5s directly before the line's first text / tail title /
    /// line end — the walk computes the adjacency; readout 000 §1.4 law).
    pub fn stamp_for(&mut self, cmd: &Command, gates: bool) -> u16 {
        match cmd.op {
            5 => {
                let id = cmd
                    .args
                    .first()
                    .and_then(|a| a.parse::<i16>().ok())
                    .unwrap_or(0);
                let len = self.sound_ticks(id).unwrap_or(0) as u16;
                // THE STRICT QUEUE (ticket 002): the cue enters the
                // serialized audio schedule at the first free tick — the
                // MAX of its stamp and every preceding cue's end — and owns
                // the output exclusively for its full length. Parallel
                // starts (the demo's 1122+1123@3135, 005's 3×960@2775, the
                // riders 857+1111@4830) become back-to-back runs here; the
                // visual cursor never waits on the queue (G2.1 pins the
                // golden pacing).
                let start = wrap_max(self.tick, self.audio_until);
                self.audio_until = start.wrapping_add(len);
                self.real_audio_until = wrap_max(self.real_audio_until, start.wrapping_add(len));
                self.audio.push(AudioCue { tick: start, sound_id: id, ticks: len });
                let st = match self.line.as_mut() {
                    Some(st) => st,
                    None => return self.tick,
                };
                if is_soundtrack(id) {
                    // SCENE SOUNDTRACK: the bed runs its full length as the
                    // line's blocking part — concurrent with the line's
                    // title (draws over it) and speech (gated to its end).
                    // The gate reads the SERIALIZED end (the bed blocks its
                    // whole audio; corpus beds are never queue-pushed, so
                    // this is the golden bed_end verbatim there).
                    let end = start.wrapping_add(len);
                    st.bed_end = Some(match st.bed_end {
                        Some(b) => wrap_max(b, end),
                        None => end,
                    });
                } else if gates && !st.text_seen {
                    // HEAD ONE-SHOT: the LINE-PACING gate keeps the golden
                    // construct — max over the run's visual ends (title2:
                    // 3135 + max(45, 39) = 3180; G2.1) — while the AUDIO
                    // serialization happened above.
                    let end = self.tick.wrapping_add(len);
                    st.gate = Some(match st.gate {
                        Some(g) => wrap_max(g, end),
                        None => end,
                    });
                }
                // Else: mid/end-text async — zero VISUAL cost (readout 000
                // §1.4); the AUDIO entered the queue above (ticket 002: a
                // rider is never simultaneous with the speech it rides).
                self.tick
            }
            7 => {
                let id = cmd
                    .args
                    .first()
                    .and_then(|a| a.parse::<i16>().ok())
                    .unwrap_or(0);
                if let Some(st) = self.line.as_mut() {
                    st.speaker = Some(id);
                }
                self.tick
            }
            9 => {
                // TITLE: draws at its gate (the cursor after the head gate
                // group closes — golden title2 = 3135 + max(45,39) = 3180).
                let mut st = match self.line.take() {
                    Some(st) => st,
                    None => return self.tick,
                };
                if let Some(gate) = st.gate.take() {
                    self.tick = wrap_max(self.tick, gate);
                }
                st.title_drawn = true;
                st.title_stamp = Some(self.tick);
                self.line = Some(st);
                self.tick
            }
            15 => {
                if let Some(st) = self.line.as_mut() {
                    st.walk_line = true;
                }
                self.tick
            }
            16 => {
                // EXIT: instant at the line's completion (the walk settles
                // the para before applying tail blockers); marks the
                // after-exit gap for the next line.
                if let Some(st) = self.line.as_mut() {
                    st.exit_tail = true;
                }
                self.tick
            }
            // State ops settle with the line's prep (module header): the
            // arrival — + the walk lead on a walk-in line. Zero-cost.
            2 | 4 | 19 => {
                let settle = match self.line.as_ref() {
                    Some(st) if st.speaker.is_some() || st.window.is_some() => {
                        st.start
                            .wrapping_add(if st.walk_line { WALK_LEAD_TICKS } else { 0 })
                    }
                    _ => self.tick,
                };
                self.tick = wrap_max(self.tick, settle);
                self.tick
            }
            // Riders / opaque / op 1: zero-cost at the cursor (readout 000
            // §2: 13/17/8/12/14/1).
            _ => self.tick,
        }
    }

    /// The op-1 play-action stamp (the inline fire law): the open line's
    /// computed window (speech_open, completion) + the text spoken BEFORE
    /// the op-1 → speech_open + min(words × 5, span), wrap-aware maxed
    /// against the cursor (R5). Requires the line's speech to have opened
    /// (the op-1 sits at the para tail in the corpus).
    pub fn stamp_for_action(&mut self, spoken_prefix: Option<&str>) -> u16 {
        let st = match self.line.as_ref() {
            Some(st) => st.clone(),
            None => return self.tick,
        };
        // THE GOLDEN LAW (owner ruling 2026-11-05, the 005 t≈00:18
        // overlap): NOTHING parallels — an action fires only after the
        // REAL audio queue drains (actual sound cues + injected speech;
        // the engine books every job through the one queue; music beds
        // and the title overlay are the only concurrent surfaces). LUT
        // pacing windows carry no audio and never hold an action (the
        // corpus inline-fire pins stand). The inline word-position law
        // still sets the VISUAL position, wrapped past the real end.
        let queued = wrap_max(self.tick, self.real_audio_until);
        if let (Some(open), Some(text)) = (st.speech_open, spoken_prefix) {
            let end = st.window.map(|w| w.1).unwrap_or_else(|| {
                open.wrapping_add(st.floor.unwrap_or(0))
            });
            let stamp = wrap_max(action_fire_tick((open, end), text, queued), queued);
            self.tick = stamp;
            return stamp;
        }
        self.tick = queued;
        queued
    }

    /// Bind a para's LUT window onto the open line (the walk resolved it
    /// through the runtime LUT / the baked table — the executor stays
    /// LUT-agnostic). `floor` = the fallback duration for a para that
    /// missed text identity (the play's own LUT minimum — module header).
    ///
    /// INJECTION (ticket L2, rebased by ticket 002): when the resolved
    /// window is a marker from [`Timeline::set_duration_injections`]'s
    /// table, it is REPLACED — provisionally (arrival, arrival + real
    /// ticks) at bind time, then REBASED onto the VOICE OPEN at the text
    /// crossing (see [`Timeline::text_crossed`]): the para's blocking IS
    /// the real audio from where it actually sounds (the LUT window it
    /// replaced is kept as the LineRec's marker evidence). Without the
    /// table this is the verbatim LUT bind (zero-delta).
    ///
    /// ERRATA (ticket A3): the same rebase law when the resolved window is
    /// an [`Timeline::set_duration_errata`] marker — the walk binds the
    /// sidecar's measured real duration, the LineRec kind reads
    /// `para(errata)`. The errata map is consulted first; the bands are
    /// disjoint so a pair can never resolve through both.
    pub fn bind_para(&mut self, window: Option<(u16, u16)>, floor: Option<u16>) {
        if let Some(st) = self.line.as_mut() {
            let mut window = window;
            if let Some(w) = window {
                if let Some(&ticks) = self.errata.get(&w) {
                    // THE ERRATA OVERLAY (ticket A3): same rebase law as the
                    // injections — the para's blocking IS its real audio —
                    // with its own LineRec kind (para(errata)).
                    window = Some((st.start, st.start.wrapping_add(ticks)));
                    st.injected_ticks = Some(ticks);
                    st.marker = Some(w);
                    st.errata = true;
                } else if let Some(&ticks) = self.injections.get(&w) {
                    window = Some((st.start, st.start.wrapping_add(ticks)));
                    st.injected = true;
                    st.injected_ticks = Some(ticks);
                    st.marker = Some(w);
                }
            }
            st.window = window;
            if window.is_none() {
                st.floor = floor;
            }
        }
    }

    /// Install the duration-injection table (ticket L2): marker window →
    /// REAL speech duration in ticks, built by
    /// `paras::RuntimeWindows::with_injections` +
    /// [`paras::RuntimeWindows::injection_map`] from the synthesized-WAV
    /// cache (`hwh-play-audio --tts-dir`). Calling it with an empty map (or
    /// never calling it) keeps the LUT authoritative — the zero-delta
    /// default.
    pub fn set_duration_injections(&mut self, inj: BTreeMap<(u16, u16), u16>) {
        self.injections = inj;
    }

    /// Install the ERRATA overlay's rebase table (ticket A3):
    /// `paras::RuntimeWindows::errata_map` from the opt-in sidecar. Empty
    /// (or never called) = no errata — the LUT/injection laws stand.
    pub fn set_duration_errata(&mut self, errata: BTreeMap<(u16, u16), u16>) {
        self.errata = errata;
    }

    /// Bind a STAGE-DIRECTION line's pacing window (ticket A1): the
    /// chunk-head free text (no op-7) binds its LUT window for PACING and
    /// CAPTIONS — and, under real-speech injection, the ANNOUNCER BLOCKS
    /// (owner ruling 2026-11-05): a direction with a synthesized WAV in
    /// the injection table rebases onto the line's start exactly like a
    /// spoken para, so the executor waits out the narrator's audio. No
    /// floor, no speech-open lead, no queue occupancy (the
    /// `LineState::direction` law).
    pub fn bind_direction(&mut self, window: Option<(u16, u16)>) {
        if let Some(st) = self.line.as_mut() {
            st.direction = true;
            // THE ANNOUNCER BLOCKS (owner ruling 2026-11-05, the demo
            // misalignment): a direction whose LUT window carries a real
            // synthesized duration rebases EXACTLY like a spoken para —
            // window = (line start, start + ticks) — so the executor
            // waits out the narrator's audio before the next line (the
            // engine books every speak; the old pacing-only law let the
            // schedule drift past the announcer's 15 s opening).
            if let Some(w) = window {
                if let Some(&ticks) = self.injections.get(&w) {
                    st.injected = true;
                    st.injected_ticks = Some(ticks);
                    st.marker = Some(w);
                    // the window itself anchors at the Text crossing —
                    // the head gate + opening epsilon + the strict queue
                    // close there (the tick-0 collision pinned it)
                }
            }
            // no injection (or no cache): the LUT window verbatim — the
            // pacing-only law (the zero-delta default).
            st.window = window;
        }
    }

    /// Place an ACTN script's snd through the strict queue — the same
    /// law as op-5 ([`Timeline::stamp_for`]'s arm): the cue enters at
    /// the first free tick at/after its schedule stamp and owns the
    /// output for its length (scout-iaction-sfx; the runner's
    /// thing-record posts ride the one queue).
    pub fn emit_action_snd(&mut self, stamp: u16, sound_id: i16) {
        let len = self.sound_ticks(sound_id).unwrap_or(0) as u16;
        let start = wrap_max(stamp, self.audio_until);
        self.audio_until = start.wrapping_add(len);
        self.real_audio_until = wrap_max(self.real_audio_until, start.wrapping_add(len));
        self.audio.push(AudioCue { tick: start, sound_id, ticks: len });
    }

    /// Whether the open line is a stage direction (the walk's arm/caption
    /// decisions).
    pub fn line_is_direction(&self) -> bool {
        self.line.as_ref().is_some_and(|st| st.direction)
    }

    /// Record the open line's normalized para text (the walk's
    /// classification; `close_line` publishes it on the [`LineRec`]). The
    /// audio surface matches manifest cues to lines by this identity.
    pub fn set_line_key(&mut self, key: String) {
        if let Some(st) = self.line.as_mut() {
            st.key = Some(key);
        }
    }

    /// Settle the open para's speech completion (the CHAIN ANCHOR:
    /// window.end — or speech_open + floor for a floored para) and close
    /// the head-gate group. Called by the walk before a tail blocker (op
    /// 16/18 after text) and at close_line.
    pub fn settle_speech(&mut self) {
        let st = match self.line.as_mut() {
            Some(st) => st,
            None => return,
        };
        if let Some(gate) = st.gate.take() {
            self.tick = wrap_max(self.tick, gate);
        }
        if st.text_seen {
            if let Some((_, end)) = st.window {
                self.tick = wrap_max(self.tick, end);
            } else if let (Some(open), Some(floor)) = (st.speech_open, st.floor) {
                self.tick = wrap_max(self.tick, open.wrapping_add(floor));
            }
        }
        // A settled TAIL TITLE has already drawn: the hold 60 completes the
        // line before the blocker applies (golden: the school shot lands at
        // title2 3180 + 60 = 3240, not at the draw).
        if st.title_drawn && !st.text_seen && !st.hold_applied {
            if let Some(draw) = st.title_stamp {
                self.tick = wrap_max(self.tick, draw.wrapping_add(TITLE_HOLD_TICKS));
                st.hold_applied = true;
            }
        }
    }

    /// Close the line unit: settle any open speech, apply the bed/hold
    /// completions, the beat settle for an empty para line, and record the
    /// [`LineRec`]. Arms the after-exit gap when the tail exited (structure
    /// lines pass the flag through — see [`begin_line`]).
    pub fn close_line(&mut self, para_line: bool) {
        // Settle FIRST (the CHAIN ANCHOR + the pending head gate) while the
        // line state is still on self.
        self.settle_speech();
        let mut st = match self.line.take() {
            Some(st) => st,
            None => return,
        };
        // Soundtrack bed completion (its whole line).
        if let Some(bed) = st.bed_end {
            self.tick = wrap_max(self.tick, bed);
        }
        let has_text = st.text_seen;
        let is_beat = st.speaker.is_some() && !has_text && st.bed_end.is_none() && !st.title_drawn;
        if st.title_drawn && !has_text && !st.hold_applied {
            // The title is the line tail: the hold 60 completes the line
            // (golden title2 3180 + 60 = 3240).
            let hold = self.tick.wrapping_add(TITLE_HOLD_TICKS);
            self.tick = wrap_max(self.tick, hold);
            st.hold_applied = true;
        }
        if is_beat {
            // THE BEAT LINE: empty op-7 (no text, no title, no bed) — head
            // gate + settle 50 (module header; readout 000 §3 residual 1).
            self.tick = self.tick.wrapping_add(BEAT_SETTLE_TICKS);
        }
        let kind = if st.direction && has_text {
            // THE STAGE DIRECTION (ticket A1): silent instructions — the
            // kind says so in every walk log / evidence dump.
            "direction"
        } else if is_beat {
            "beat"
        } else if st.title_drawn && !has_text {
            "title"
        } else if st.bed_end.is_some() && !has_text {
            "stage/bed"
        } else if has_text {
            if st.errata {
                "para(errata)"
            } else if st.injected {
                "para(injected)"
            } else if st.window.is_some() {
                "para"
            } else if st.floor.is_some() {
                "para(floored)"
            } else {
                "para(unbound)"
            }
        } else if st.exit_tail {
            "exit"
        } else {
            "stage"
        };
        self.lines.push(LineRec {
            arrival: st.start,
            completion: self.tick,
            speech_open: st.speech_open,
            window: st.window,
            kind,
            marker: st.marker,
            voice_open: st.voice_open,
            key: st.key,
        });
        if st.exit_tail {
            self.after_exit = true;
        } else if para_line {
            self.after_exit = false;
        }
    }

    /// The open line's computed window for the walk's bindings
    /// (speech_open, completion-or-window-end).
    pub fn open_window(&self) -> Option<(u16, u16)> {
        let st = self.line.as_ref()?;
        let open = st.speech_open?;
        let end = st.window.map(|w| w.1).unwrap_or_else(|| open.wrapping_add(st.floor.unwrap_or(0)));
        Some((open, end))
    }

    /// Whether an op-7 opened the current line (the walk's beat/para
    /// classification).
    pub fn line_speaker(&self) -> Option<i16> {
        self.line.as_ref().and_then(|st| st.speaker)
    }

    /// The line's LUT window, if bound (the walk's mouth arm law).
    pub fn line_window(&self) -> Option<(u16, u16)> {
        self.line.as_ref().and_then(|st| st.window)
    }

    /// The line's injection marker, if it resolved to one (ticket A1: the
    /// walk reads it BEFORE close_line arms the injected para's final
    /// mouth window + caption pages).
    pub fn line_marker(&self) -> Option<(u16, u16)> {
        self.line.as_ref().and_then(|st| st.marker)
    }

    /// The line's DISPLAY window: the bound window, or for a FLOORED para
    /// the (speech_open, speech_open + floor) span the walk computed
    /// (ticket A1's caption-page arming law).
    pub fn line_display_window(&self) -> Option<(u16, u16)> {
        let st = self.line.as_ref()?;
        st.window.or_else(|| {
            st.speech_open
                .map(|open| (open, open.wrapping_add(st.floor.unwrap_or(0))))
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::paras;

    fn cmd(op: u8, args: &[i32]) -> Command {
        Command {
            op,
            args: args.iter().map(|v| v.to_string()).collect(),
            raw: Vec::new(),
        }
    }

    /// The REAL RF sound clock (the measured table lives in the corpus).
    fn clock() -> hwh_assets::SoundClock {
        hwh_assets::SoundClock::open(&std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../../iso_extract"))
    }

    /// A timeline whose play-open epsilon is already consumed (a throwaway
    /// para) whose cursor lands exactly on `tick` — for tests that exercise
    /// NON-first paras. (Priming runs [tick−15, tick−10); the ε lifts the
    /// open to tick−15+15 = tick and the anchor holds the cursor there.)
    fn primed_at(tick: u16) -> Timeline {
        let start = tick.wrapping_sub(15);
        let mut t = Timeline::at(start);
        t.begin_line(true);
        t.bind_para(Some((start, start.wrapping_add(5))), None);
        t.stamp_for(&cmd(7, &[9]), false);
        t.text_crossed();
        t.close_line(true);
        debug_assert_eq!(t.tick(), tick);
        t
    }

    #[test]
    fn constants_carry_the_readout_000_values() {
        assert_eq!(TITLE_HOLD_TICKS, 60);
        assert_eq!(WALK_LEAD_TICKS, 60);
        assert_eq!(EXIT_GAP_TICKS, 45);
        assert_eq!(DEAD_AIR_LEAD_TICKS, 60);
        assert_eq!(BEAT_SETTLE_TICKS, 50);
        assert_eq!(OPENING_SPEECH_EPSILON, 15);
        assert_eq!(ACTION_WORD_TICKS, 5);
        assert_eq!(RESTAGE_DRAIN_TICKS, 15);
    }

    #[test]
    fn soundtrack_class_table_is_the_measured_set() {
        for id in (1535..=1552).chain([1014, 1026]) {
            assert!(is_soundtrack(id), "{} is a soundtrack", id);
        }
        for id in [804, 848, 821, 1141, 916, 822, 857, 1122, 1123, 856, 1111, 960, 515, 509] {
            assert!(!is_soundtrack(id), "{} is a one-shot", id);
        }
    }

    #[test]
    fn wrap_discipline_survives_the_u16_boundary() {
        // R5: the cursor only ever moves forward in wrap space.
        let mut t = Timeline::at(65530);

        t.begin_line(true);
        assert_eq!(t.stamp_for(&cmd(7, &[6]), false), 65530);
        t.bind_para(Some((20, 90)), None); // across the wrap
        t.text_crossed();
        t.close_line(true);
        assert_eq!(t.tick(), 90, "the para completes at its window end across the wrap");
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.completion, 90);
        assert_eq!(rec.kind, "para");
    }

    #[test]
    fn unbound_beat_line_takes_head_gate_plus_settle() {
        // The demo's Gary beat: `<< 7 6 >><< 5 822 >>` — 21-tick gate + 50
        // settle (readout 000 §3 school chain), resolver-miss note logged.
        let mut t = Timeline::with_clock(clock());
        t.begin_line(true);
        t.bind_para(None, None);
        assert_eq!(t.stamp_for(&cmd(7, &[6]), false), 0);
        // 822 directly precedes the line end → head gate group
        assert_eq!(t.stamp_for(&cmd(5, &[822]), true), 0);
        t.close_line(true);
        assert_eq!(t.tick(), 21 + 50, "gate 21 + settle 50 (822 = 21 at the file law)");
        assert_eq!(t.lines.last().unwrap().kind, "beat");
    }

    #[test]
    fn para_window_anchor_binds_through_the_real_seam() {
        // The P5 window binds by text identity; the completion anchors at
        // window.end (the chain anchor — module header).
        let mut t = primed_at(1335);
        t.begin_line(true);
        let w = paras::para_window("Could you hold on for a minute  Gary, I have another call.\r\r")
            .map(|p| (p.start, p.end));
        assert_eq!(w, Some((1335, 1470)));
        t.bind_para(w, None);
        t.stamp_for(&cmd(7, &[2]), false);
        t.text_crossed();
        t.close_line(true);
        assert_eq!(t.tick(), 1470, "the line completes at the window end");
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.speech_open, Some(1335), "pre-parsed +0 at arrival");
        assert_eq!(rec.kind, "para");
    }

    #[test]
    fn floored_para_takes_its_floor() {
        let mut t = primed_at(0);
        t.begin_line(true);
        t.bind_para(None, Some(30));
        t.stamp_for(&cmd(7, &[3]), false);
        t.text_crossed();
        t.close_line(true);
        assert_eq!(t.lines.last().unwrap().kind, "para(floored)");
        assert_eq!(t.lines.last().unwrap().speech_open, Some(0));
        assert_eq!(t.tick(), 30, "speech_open + floor (never zero-time)");
    }

    #[test]
    fn errata_marker_rebases_and_prints_its_own_kind() {
        // Ticket A3: the errata overlay binds the sidecar's measured
        // duration — rebased onto the voice open like an injection, with
        // the para(errata) LineRec kind (the provenance print).
        let mut t = primed_at(1701);
        t.set_duration_errata(
            [((crate::paras::ERRATA_BASE, crate::paras::ERRATA_BASE + 49), 49)]
                .into_iter()
                .collect(),
        );
        t.begin_line(true);
        t.bind_para(Some((crate::paras::ERRATA_BASE, crate::paras::ERRATA_BASE + 49)), None);
        t.stamp_for(&cmd(7, &[6]), false);
        t.text_crossed();
        t.close_line(true);
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.kind, "para(errata)", "the errata kind is the provenance print");
        assert_eq!(rec.marker, Some((crate::paras::ERRATA_BASE, crate::paras::ERRATA_BASE + 49)));
        assert_eq!(rec.window, Some((1701, 1750)), "rebased onto the arrival/voice open");
        assert_eq!(rec.speech_open, Some(1701));
        assert_eq!(t.tick(), 1750, "the para blocks its REAL 49-tick audio");
    }

    #[test]
    fn exit_gap_and_dead_air_lead_apply() {
        let mut t = primed_at(1095);
        // A para ending at 1200, then a tail exit, then the next para.
        t.begin_line(true);
        t.bind_para(Some((1095, 1200)), None);
        t.stamp_for(&cmd(7, &[2]), false);
        t.text_crossed();
        t.settle_speech();
        assert_eq!(t.tick(), 1200, "tail blocker settles the para at its end");
        assert_eq!(t.stamp_for(&cmd(16, &[6, 0]), false), 1200);
        t.close_line(true);
        assert!(t.after_exit, "the tail exit arms the gap");
        // Next line: arrival +45; speech +60; state ops at the arrival.
        t.begin_line(true);
        assert_eq!(t.tick(), 1245, "exit gap 45");
        t.bind_para(Some((1290, 1335)), None);
        assert_eq!(t.stamp_for(&cmd(2, &[3, 16]), false), 1245, "state op at arrival");
        assert_eq!(t.stamp_for(&cmd(7, &[3]), false), 1245);
        t.text_crossed();
        let win = t.open_window().unwrap();
        assert_eq!(win, (1245 + 60, 1335), "dead-air lead 60, window.end anchor");
    }

    #[test]
    fn head_gate_pair_closes_at_max_not_sum() {
        // The title2 law: 3135 + max(45, 39) = 3180 (a sum would give 3219).
        let mut t = Timeline::with_clock(clock());
        t.tick = 3135;
        t.begin_line(true);
        t.stamp_for(&cmd(5, &[1122]), true);
        t.stamp_for(&cmd(5, &[1123]), true);
        assert_eq!(t.tick(), 3135, "the gate is pending, not applied");
        t.stamp_for(&cmd(9, &[2, 0, 0]), true); // the tail title closes it
        assert_eq!(t.tick(), 3180, "gate = max(45, 39)");
        t.close_line(true);
        assert_eq!(t.tick(), 3240, "title hold 60 completes the line");
    }

    #[test]
    fn bed_gates_speech_but_not_the_title_draw() {
        // The L0 law: stage + bed 297 + title + narrator text — the title
        // draws at arrival 0 (concurrent under the bed), the speech opens
        // at bed_end + epsilon (readout 000 §3 rows 1-3).
        let mut t = Timeline::with_clock(clock());
        t.begin_line(true);
        t.stamp_for(&cmd(5, &[1538]), false); // the bed registers (no gate flag)
        t.bind_para(Some((315, 885)), None);
        t.stamp_for(&cmd(9, &[4, 0, 0]), false); // the title draws at 0
        assert_eq!(t.tick(), 0, "the title draws at arrival; the bed is concurrent");
        t.text_crossed();
        let st_open = t.open_window().unwrap().0;
        assert_eq!(st_open, 297 + 15, "bed end + opening epsilon");
        assert_eq!(t.tick(), 312);
        t.close_line(true);
        assert_eq!(t.tick(), 885, "the para completes at its window end (the anchor)");
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.kind, "para");
    }

    #[test]
    fn state_ops_settle_with_the_walk_lead_on_a_walk_line() {
        let mut t = primed_at(3614);

        t.begin_line(true);
        t.bind_para(Some((3675, 3765)), None);
        assert_eq!(t.stamp_for(&cmd(15, &[3, 237, 54, 0]), false), 3614);
        assert_eq!(t.stamp_for(&cmd(19, &[3, 2]), false), 3614 + 60,
            "walk-line state ops settle at arrival + 60");
        t.text_crossed();
        assert_eq!(t.open_window().unwrap().0, 3674, "speech at arrival + 60");
    }

    #[test]
    fn op1_fires_at_the_computed_inline_position() {
        let mut t = primed_at(390);
        t.begin_line(true);
        t.bind_para(Some((390, 585)), None);
        t.stamp_for(&cmd(7, &[6]), false);
        t.text_crossed();
        let stamp = t.stamp_for_action(Some(
            "one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty twenty three",
        ));
        // The LUT pacing window carries no audio — the inline fire stands
        // (the REAL-audio queue law is the injected-path gate).
        assert_eq!(stamp, 390 + 110, "22 words × 5 (inside the span)");
        assert_eq!(t.tick(), 500);
    }

    #[test]
    fn paras_normalize_their_keys() {
        // The binding seam is text identity — the demo windows' keys are
        // normalized fixpoints (kept from v0; paras module).
        for w in paras::all_windows() {
            let k = paras::normalize_para_text(w.key);
            assert_eq!(k, w.key);
        }
    }

    // ---- the duration injection (ticket L2) ------------------------------

    #[test]
    fn injected_para_blocks_by_its_real_duration_from_the_arrival() {
        // P5's LUT window (1335,1470) arrives at 1335; the injected real
        // duration 250 REPLACES the length: window = (arrival, arrival +
        // 250) = (1335, 1585) — the chain anchor follows the real audio.
        let marker = (paras::MARKER_BASE, paras::MARKER_BASE + 250);
        let mut t = primed_at(1335);
        t.set_duration_injections([(marker, 250u16)].into_iter().collect());
        t.begin_line(true);
        t.bind_para(Some(marker), None);
        t.stamp_for(&cmd(7, &[2]), false);
        t.text_crossed();
        t.close_line(true);
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.kind, "para(injected)", "the doctrine mode line");
        assert_eq!(rec.marker, Some(marker), "the replaced LUT pair is the evidence");
        assert_eq!(rec.window, Some((1335, 1585)), "arrival + REAL duration");
        assert_eq!(rec.speech_open, Some(1335), "pre-parsed +0 at arrival");
        assert_eq!(t.tick(), 1585, "blocking = the real audio");
    }

    #[test]
    fn injected_windows_chain_sequentially_by_real_sums() {
        // Three back-to-back paras with real durations 90/200/45: each
        // window anchors at its VOICE OPEN (ticket 002 — the post-gate,
        // post-queue open, never the bare arrival) and the cursor walks
        // voice-open→voice-open+d (NOT the LUT ends). The play's FIRST
        // speech carries the +15 opening epsilon (readout 000 §3 residual
        // 4): line 0's voice opens 1000+15, so the chain is 1015-based.
        let band = paras::MARKER_BASE;
        let m = |i: u16, d: u16| ((band + i, band + i + d), d);
        let mut t = Timeline::at(1000);
        t.set_duration_injections([m(0, 90), m(1, 200), m(2, 45)].into_iter().collect());
        for (w, d) in [(band, 90u16), (band + 1, 200), (band + 2, 45)] {
            t.begin_line(true);
            t.bind_para(Some((w, w + d)), None);
            t.stamp_for(&cmd(7, &[2]), false);
            t.text_crossed();
            t.close_line(true);
        }
        let got: Vec<(u16, u16)> = t
            .lines
            .iter()
            .map(|l| (l.arrival, l.completion))
            .collect();
        assert_eq!(
            got,
            [(1000, 1105), (1105, 1305), (1305, 1350)],
            "sequential sums over the REAL durations from each voice open"
        );
        assert!(t.lines.iter().all(|l| l.kind == "para(injected)"));
        // THE STRICT QUEUE: the three voice occupancies are tick-disjoint
        // and abut exactly (ONE cue at a time, nothing overlaps).
        assert_eq!(
            t.lines.iter().map(|l| l.voice_open).collect::<Vec<_>>(),
            [Some(1015), Some(1105), Some(1305)],
            "each voice opens where the previous speech ends"
        );
        assert_eq!(t.audio_until(), 1350, "the queue frontier tracks the speech");
    }

    #[test]
    fn lut_default_stays_verbatim_without_injection() {
        // The zero-delta gate at the unit level: the same bind with NO
        // table keeps the LUT pair and the "para" kind.
        let mut t = primed_at(1335);
        t.begin_line(true);
        t.bind_para(Some((1335, 1470)), None);
        t.stamp_for(&cmd(7, &[2]), false);
        t.text_crossed();
        t.close_line(true);
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.kind, "para");
        assert_eq!(rec.window, Some((1335, 1470)));
        assert_eq!(rec.marker, None);
        assert_eq!(t.tick(), 1470);
    }

    // ---- THE STRICT AUDIO QUEUE (ticket 002) ----------------------------

    #[test]
    fn strict_queue_serializes_parallel_head_shots() {
        // The title2 shape (the BEFORE overlap: 1122+1123 both stamped
        // 3135, 39 ticks of overlap): the AUDIO queue back-to-backs them
        // (1122 [3135,3180), 1123 [3180,3219)) while the VISUAL pacing
        // keeps the golden construct — the gate closes at max(45,39) =
        // 3180, the title draws there, the hold completes at 3240 (G2.1).
        let mut t = Timeline::with_clock(clock());
        t.tick = 3135;
        t.begin_line(true);
        t.stamp_for(&cmd(5, &[1122]), true);
        t.stamp_for(&cmd(5, &[1123]), true);
        t.stamp_for(&cmd(9, &[2, 0, 0]), true);
        t.close_line(true);
        assert_eq!(
            t.audio_cues(),
            &[
                AudioCue { tick: 3135, sound_id: 1122, ticks: 45 },
                AudioCue { tick: 3180, sound_id: 1123, ticks: 39 },
            ],
            "ONE cue at a time: the parallel starts become a back-to-back run"
        );
        assert_eq!(t.tick(), 3240, "the visual hold is untouched by the queue");
        for w in t.audio_cues().windows(2) {
            assert!(w[1].tick >= w[0].tick + w[0].ticks, "tick-disjoint: {w:?}");
        }
    }

    #[test]
    fn strict_queue_beds_introduce_the_narrator_entirely() {
        // THE OWNER'S CASE (demo L0 voiced): the room bed 1538 plays its
        // ENTIRETY (engine-law 297 ticks) before the narrator's voice —
        // bed_end 297 ≤ voice_open 312 = 297 + ε (readout 000 residual 4)
        // — and the INJECTED window rebases onto that voice open (never
        // the arrival): the narrator blocks his full real length FROM
        // WHERE HE SOUNDS, and the next line arrives after he finishes.
        let marker = (paras::MARKER_BASE, paras::MARKER_BASE + 503);
        let mut t = Timeline::with_clock(clock());
        t.set_duration_injections([(marker, 503u16)].into_iter().collect());
        t.begin_line(true);
        t.stamp_for(&cmd(5, &[1538]), false); // the bed enters the queue
        t.bind_para(Some(marker), None);
        t.stamp_for(&cmd(9, &[4, 0, 0]), false);
        t.text_crossed();
        t.close_line(true);
        assert_eq!(t.audio_cues()[0], AudioCue { tick: 0, sound_id: 1538, ticks: 297 });
        let rec = t.lines.last().unwrap();
        assert_eq!(rec.kind, "para(injected)");
        assert_eq!(rec.speech_open, Some(312), "bed_end + the opening epsilon");
        assert_eq!(rec.voice_open, Some(312), "the queue is free at 312 (bed ends 297)");
        assert_eq!(rec.window, Some((312, 815)), "voice open + the REAL 503 ticks");
        assert_eq!(t.tick(), 815, "the narrator blocks his full injected length");
        assert_eq!(t.audio_until(), 815, "the speech occupied the queue [312, 815)");
        // The bed-before-narrator proof line (printed in the readout too):
        let bed_end = t.audio_cues()[0].tick + t.audio_cues()[0].ticks;
        assert!(bed_end <= rec.voice_open.unwrap(), "bed_end {bed_end} ≤ voice_open");
        assert_eq!(bed_end + OPENING_SPEECH_EPSILON, rec.speech_open.unwrap(),
            "ideally bed_end + lead == speech_open (the ε as the lead)");
    }

    #[test]
    fn strict_queue_riders_never_sound_during_speech() {
        // A mid-text one-shot (the P9/P10/P11 shape: stamped INSIDE the
        // para's window at zero visual cost) serializes BEHIND the speech
        // occupancy — never simultaneous with it (owner law).
        // primed_at(2445) but WITH the real clock (the rider needs its
        // class-law length): a throwaway para consumes the opening ε and
        // parks the cursor at 2445.
        let mut t = Timeline::with_clock(clock());
        t.tick = 2430;
        t.begin_line(true);
        t.bind_para(Some((2430, 2435)), None);
        t.stamp_for(&cmd(7, &[9]), false);
        t.text_crossed();
        t.close_line(true);
        debug_assert_eq!(t.tick(), 2445);
        t.begin_line(true);
        t.bind_para(Some((2445, 2715)), None);
        t.stamp_for(&cmd(7, &[9]), false);
        t.text_crossed(); // speech open 2445, occupancy to 2715
        let stamp = t.stamp_for(&cmd(5, &[821]), false); // mid-text rider
        assert_eq!(stamp, 2445, "zero VISUAL cost (the golden law)");
        assert_eq!(
            t.audio_cues()[0],
            AudioCue { tick: 2715, sound_id: 821, ticks: clock().ticks(821, false).unwrap() as u16 },
            "the AUDIO waits for the speech to finish"
        );
    }

    /// THE ZERO-OVERLAP GATE on the real corpus: the demo (LUT) and 005
    /// (LUT) walks emit tick-disjoint audio schedules — every cue starts
    /// at/after every preceding cue's end (the executor's own serialization
    /// is the source; the mixer re-asserts it).
    #[test]
    fn demo_and_005_schedules_are_tick_disjoint() {
        let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
        let clock = hwh_assets::SoundClock::open(&root.join("iso_extract"));
        for (path, lut) in [
            ("demo.hhi", None),
            (
                "example hhi/005.hhi",
                Some("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
            ),
        ] {
            let bytes = std::fs::read(root.join(path))
                .unwrap_or_else(|e| panic!("read {path}: {e}"));
            let play = hwh_hhi::Play::parse(&bytes).expect("parse");
            let assets = hwh_assets::Assets::open(&root).expect("assets");
            let para_lut = lut.map(|p| {
                crate::paras::RuntimeWindows::from_durations_json(
                    &std::fs::read_to_string(root.join(p)).expect("lut"),
                    p,
                )
                .expect("parse lut")
            });
            let mut host =
                hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
            let mut cels = crate::CelResolver::new(&assets);
            let mut timeline = Timeline::with_clock(clock.clone());
            let mut events = EventLog::new();
            crate::dispatch::walk_play_opt(
                &play, &mut cels, &mut host, &mut timeline, &mut events,
                &[], &mut |_, _| {}, para_lut,
            )
            .expect("walk");
            let cues = timeline.audio_cues();
            assert!(!cues.is_empty(), "{path} emits cues");
            for w in cues.windows(2) {
                assert!(
                    w[1].tick >= w[0].tick + w[0].ticks,
                    "{path}: overlap {}@{}(+{}) × {}@{}",
                    w[0].sound_id, w[0].tick, w[0].ticks, w[1].sound_id, w[1].tick
                );
            }
        }
    }


    /// THE ZERO-DELTA GATE (ticket L2 acceptance): the demo walk's full
    /// line-unit table must equal the golden walklog EXACTLY when no
    /// injection table is installed — arrival/completion/speech_open/
    /// window/kind for all 30 lines. The golden is the sequential
    /// executor's own `--walk-log` evidence, committed in-repo at
    /// `tests/fixtures/walklog-demo.tsv` (the original copy lived in the
    /// ephemeral org-evidence tree `.omc/org/20261101-1010/evidence/002/`,
    /// deleted; regenerated byte-identically at port 53ec7a67 — the demo
    /// line table was verified unchanged across the page-join fix).
    /// Regenerate: `cargo run --release -p hwh-logic --bin hwh-play --
    /// demo.hhi --walk-log crates/hwh-logic/tests/fixtures/walklog-demo.tsv`.
    #[test]
    fn demo_walklog_matches_the_golden_tsv_without_injection() {
        let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
        let tsv_path = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
            .join("tests/fixtures/walklog-demo.tsv");
        let tsv = std::fs::read_to_string(&tsv_path).unwrap_or_else(|e| {
            panic!("read golden walklog {}: {}", tsv_path.display(), e)
        });
        // (from, to, speech_open, window, kind)
        #[allow(clippy::type_complexity)]
        let golden: Vec<(u16, u16, Option<u16>, Option<(u16, u16)>, &str)> = tsv
            .lines()
            .filter(|l| !l.starts_with('#') && !l.trim().is_empty())
            .map(|l| {
                let f: Vec<&str> = l.split('\t').collect();
                assert_eq!(f.len(), 7, "walklog row shape: {l}");
                let speech = |s: &str| s.parse::<u16>().ok();
                let window = |s: &str| {
                    s.split_once("..").map(|(a, b)| {
                        (a.parse::<u16>().unwrap(), b.parse::<u16>().unwrap())
                    })
                };
                (
                    f[1].parse().unwrap(),
                    f[2].parse().unwrap(),
                    speech(f[4]),
                    window(f[5]),
                    f[6],
                )
            })
            .collect();

        let bytes = std::fs::read(root.join("demo.hhi")).expect("read demo.hhi");
        let play = hwh_hhi::Play::parse(&bytes).expect("parse demo.hhi");
        let assets = hwh_assets::Assets::open(&root).expect("open assets");
        let clock = hwh_assets::SoundClock::open(&root.join("iso_extract"));
        let mut host = hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(
            assets.realized(),
        ));
        let mut cels = crate::CelResolver::new(&assets);
        let mut timeline = Timeline::with_clock(clock);
        let mut events = EventLog::new();
        let stats = crate::dispatch::walk_play(
            &play,
            &mut cels,
            &mut host,
            &mut timeline,
            &mut events,
            &[],
            &mut |_, _| {},
        )
        .expect("walk demo.hhi");

        assert_eq!(
            stats.lines.len(),
            golden.len(),
            "the demo walks {} line units",
            golden.len()
        );
        for (i, (l, (from, to, speech, window, kind))) in
            stats.lines.iter().zip(&golden).enumerate()
        {
            assert_eq!(l.arrival, *from, "line {i} arrival");
            assert_eq!(l.completion, *to, "line {i} completion");
            assert_eq!(l.speech_open, *speech, "line {i} speech_open");
            assert_eq!(l.window, *window, "line {i} window");
            assert_eq!(l.kind, *kind, "line {i} kind");
            assert_eq!(l.marker, None, "line {i}: LUT default carries no marker");
        }
    }
}
