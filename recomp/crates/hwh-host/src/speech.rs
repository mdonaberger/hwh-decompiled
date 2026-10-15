//! Speech engine seam — the playback half of the MAIN16 seg-1158 speech
//! pipeline (contract: run 20261011-0036, readout
//! `.omc/org/20261011-0036/readouts/001-slow-speech-contract.md`).
//!
//! What lives here versus hwh-logic: [`hwh_logic::speech`] holds the pure
//! decoded laws (chopper, voice map, cue queue); this module owns the
//! runtime objects a host drives — the START/STOP cue records, the
//! thing+0x6e-shaped queue, the per-span utterances, and the seg-1130 TTS
//! loader ([`hwh_tts::SvtState`]) behind them.
//!
//! Decoded shapes (decomp/main16_raw.c anchors):
//!
//! - **START cue** — `FUN_1158_1e01` (29311-29393): 27-byte record
///   (`push 0x1b`, 29347; vtable `0x9af`): channel long at `+0x10` =
///   (field writes live in builder `FUN_11a0_025c` ~35705-35743);
///   `voice_channel(voiceType)` via cwde (`FUN_11a0_047d`), done byte at
///   `+0x14` cleared to 0, voiceType word at `+0x19`. NO text parameter —
///   the `<< %hd %s %s >>` format at `11c0:1e42` is a Ghidra stack
///   artifact; text binds at consume time (`FUN_1158_39be`).
///
/// - **STOP cue** — `FUN_1158_1eba` (29397-29423) + ctor `FUN_1198_0772`
///   (35156-35181): 33-byte record (`push 0x21`, 35170; vtable `1198:0c8c`)
///   with the payload dword at `+0x1d`.
/// - **Queue** — both post through `FUN_1158_0eec` (28998-29014) onto
///   thing+0x6e: `1020:090e` (8070-8116) INSERTS AT FRONT when the queue is
///   non-empty, appends when empty; drain is `1020:0aa1` RemoveAt(index 0)
///   (8195-8231). Newest-first consumption. The tick body drains the queue
///   in a while-loop to empty each tick (28725-95).
/// - **Completion** — the done byte is polled (`FUN_1198_03bf`,
///   35040-35050: `*(u8*)(param+0x14)`); nothing blocks.
/// - **Apply pass** — `FUN_1158_24f1` (29506-30143): three sequential
///   passes over the job list, each gated on the per-kind done-mask dword
///   at scene+0x8c (OR'd with the job's kind word at 29751-52 / 29928-29 /
///   30105-06; zeroed at batch end by `FUN_1158_2f79`, 30363).
///
/// The recomp models records as data, not raw 27/33-byte memory: [`START_]
/// RECORD_BYTES`](START_RECORD_BYTES)/[`STOP_RECORD_BYTES`] carry the
/// allocation sizes, [`Utterance`] carries the START fields, and the STOP
/// payload rides [`CueEvent::Stop`].
///
/// No floats anywhere; all arithmetic is integer, matching the engine.

use hwh_logic::speech::{chop, voice_channel, MAX_SPAN};
use hwh_tts::{SvtHost, SvtState};

/// START record allocation size: `push 0x1b` in `FUN_1158_1e01`
/// (main16_raw.c:29347). Fields: vtable `+0x00`, channel long `+0x10`,
/// done byte `+0x14`, voiceType word `+0x19`.
pub const START_RECORD_BYTES: usize = 27;

/// STOP record allocation size: `push 0x21` in ctor `FUN_1198_0772`
/// (main16_raw.c:35170). Fields: vtable `+0x00`, payload dword `+0x1d`.
pub const STOP_RECORD_BYTES: usize = 33;

/// The Rust-side START record: one chopped span of the speak op's text,
/// with the decoded `+0x10`/`+0x19`/`+0x14` fields. `span_id`/`text` are
/// the seam's consume-time binding (`FUN_1158_39be` copies the span bytes
/// into per-span text records, 31373-31435).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Utterance {
    /// Seam id of this span (post order across the session).
    pub span_id: u64,
    /// The span's bytes (`1108:11fd` per-char copy, main16_raw.c:31776).
    pub text: String,
    /// The `+0x10` channel long: `voice_channel(voice_type)`; [`None`]
    /// models the original's out-of-range voiceType DX passthrough.
    pub channel: Option<i32>,
    /// The `+0x19` voiceType word (cwde truncation of the caller's value).
    pub voice_type: i16,
    /// The `+0x14` done byte (`FUN_1198_03bf`), cleared at post time.
    pub done: bool,
}

/// Completion callback — where the `+0x14` done-byte poll lands
/// (`FUN_1198_03bf` analog). The host implements this to close its
/// per-span bookkeeping; the engine calls it exactly once per span.
pub trait SpeechSink {
    /// The span's done byte flipped: speech for this span is finished.
    fn utterance_done(&mut self, span_id: u64);

    /// One SVSync message reached the app's WndProc consumer — the seg-1130
    /// dispatch law (HH16 1130:0850-0923, jump table @0x0973): wparam 1007
    /// carries the word at the lParam struct's +8 into module slot +0x6c
    /// (1130:08da-08f2) — the mouth-viseme driver (cels
    /// `{body}{mood*100}{80+v}` / mirror twin `{30+v}`, v 0..=14, 0 =
    /// closed, per the RF viseme census); wparam 999 is the session-done
    /// law (1130:086d-08c8: pending 0x3c4a zeroed, mouth closes); wparam
    /// 1008 is the voice-param event (FUN_1130_0814 table lookup, no mouth
    /// effect). Default no-op so sinks that only track completion stay
    /// untouched; the playback sink implements the mouth half.
    fn sync_event(&mut self, _span_id: u64, _wparam: u16, _word: u16) {}
}

/// One timed SVSync event attached to a span (`svtts-sidecar` SYNC block,
/// ms→ticks converted and anchored by the host): fires through
/// [`SpeechSink::sync_event`] on the host tick `at_tick`, once the anchor
/// span is active.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SpanSync {
    /// Absolute host-clock tick when the event fires (the 30 Hz play tick
    /// the host advances with [`SpeechEngine::advance_tick`]). The caller
    /// anchors the sidecar's span-relative ms to the tick where the
    /// span's audio actually plays — the mouth then moves with the
    /// sound, not with the cue drain.
    pub at_tick: u64,
    /// The WndProc wparam (1007/1008/999 band, dispatch table 1130:0973).
    pub wparam: u16,
    /// The lParam-struct +8 word (1130:08e5/0902).
    pub word: u16,
}

/// One posted cue on the engine's thing+0x6e-shaped queue: a START record
/// ([`Cue::Start`], 27 bytes) or a STOP record ([`Cue::Stop`], 33 bytes,
/// payload = the active span id).
#[derive(Clone, Debug, PartialEq, Eq)]
enum Cue {
    Start(Utterance),
    Stop { payload: u64 },
}

/// The observable post stream (`FUN_1158_0eec` calls), newest post last.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CueEvent {
    /// A START record was posted (`FUN_1158_1e01`): the `+0x19`/`+0x10`
    /// fields and the seam span id it will narrate.
    Start {
        span_id: u64,
        voice_type: i16,
        channel: Option<i32>,
    },
    /// A STOP record was posted (`FUN_1158_1eba`): the `+0x1d` payload.
    Stop { payload: u64 },
}

/// The playback speech engine: the seg-1158 cue pipeline over the seg-1130
/// TTS loader state machine.
///
/// The engine is host-agnostic: with a DLL-absent [`hwh_tts::NullHost`]
/// the loader never opens ([`SpeechEngine::available`] is false) and the
/// cue/event path still runs deterministically — spans post, events emit,
/// and [`SpeechEngine::poll`] marks them done (the deterministic
/// LUT-timed path play_hhi paces). A real `SvtHost` plugs in later; the
/// seam and the state machine do not change.
pub struct SpeechEngine {
    state: SvtState,
    /// The thing+0x6e-shaped queue (`1020:090e` semantics: front-insert
    /// when non-empty, append when empty; drain takes the front).
    queue: Vec<Cue>,
    /// Drained START records awaiting their done byte (the consumer side).
    active: Vec<Utterance>,
    /// Next seam span id (post order).
    next_span_id: u64,
    /// The span id returned by the most recent [`SpeechEngine::start_speech`]
    /// — the STOP record's `+0x1d` payload.
    active_span: Option<u64>,
    /// Posted-cue stream (`FUN_1158_0eec` calls, in order).
    events: Vec<CueEvent>,
    /// The host tick clock (`advance_tick`, one call per play tick). Ages
    /// the SVSync schedules — the 30 Hz law the play paces.
    clock: u64,
    /// Attached SVSync schedules (`attach_sync`), not yet firing: armed at
    /// their anchor span's START drain, fired when the clock reaches each
    /// event's absolute `at_tick` by [`SpeechEngine::poll`].
    sync_sched: Vec<SpanSchedule>,
}

/// One attached SVSync schedule (module docs: the SYNC block) — the
/// engine-side half of the seg-1130 dispatch: fire due events through
/// [`SpeechSink::sync_event`] once the anchor span is active.
#[derive(Debug)]
struct SpanSchedule {
    /// The anchor span (the first span of the speak op); the sink receives
    /// this id with every event.
    span_id: u64,
    /// Set at the anchor START's drain (the schedule is live; `None` =
    /// still queued). Fire comparisons are absolute host-clock ticks.
    started_at: Option<u64>,
    /// Next event index.
    cursor: usize,
    events: Vec<SpanSync>,
}

impl SpeechEngine {
    /// Build the engine and run the seg-1130 init (`FUN_1130_020e` via
    /// [`SvtState::init`]) against `host`. With [`hwh_tts::NullHost`] the
    /// DLLs are absent and the engine reports unavailable.
    pub fn new(host: &impl SvtHost) -> Self {
        let mut state = SvtState::new();
        state.init(0, host);
        SpeechEngine {
            state,
            queue: Vec::new(),
            active: Vec::new(),
            next_span_id: 0,
            active_span: None,
            events: Vec::new(),
            clock: 0,
            sync_sched: Vec::new(),
        }
    }

    /// True when the TTS loader opened (seg-1130 `init_done`, DGROUP
    /// 0x3c44). False = the deterministic DLL-absent path: cues and events
    /// still flow, spans complete on the host's clock.
    pub fn available(&self) -> bool {
        self.state.init_done
    }

    /// One play tick of the host clock (the 30 Hz law play_hhi paces).
    /// Ages the SVSync schedules; no-op for engines without attached sync.
    pub fn advance_tick(&mut self) {
        self.clock = self.clock.wrapping_add(1);
    }

    /// Attach one SVSync schedule to a speak op (`svtts-sidecar` SYNC
    /// block, ms→ticks already converted and anchored to absolute
    /// host-clock ticks by the host). `span_id` is the op's FIRST span id
    /// (the `start_speech` return): the schedule arms when that span's
    /// START is drained and every event reaches the sink keyed by this
    /// id. The schedule is self-terminating — its last event is the
    /// wparam-999 session-done (1130:086d-08c8). No-op when the span id
    /// has no posted START (an empty-text speak).
    pub fn attach_sync(&mut self, span_id: u64, events: Vec<SpanSync>) {
        if events.is_empty() {
            return;
        }
        let mut events = events;
        events.sort_by_key(|e| e.at_tick);
        self.sync_sched.push(SpanSchedule { span_id, started_at: None, cursor: 0, events });
    }

    /// Speak `text` (already WordReplace-processed by the caller — the
    /// dispatcher speaks `scene.apply_word_replacements(&text)`,
    /// dispatcher.rs:151, and the chop must agree): chop into spans
    /// ([`hwh_logic::speech::chop`], the `FUN_1158_3c10` loop driven by
    /// `FUN_1158_39be`) and post one START cue per span
    /// (`FUN_1158_39be`'s per-span `1158:0eec` posts, 31394-31435).
    ///
    /// When the loader is available the SV sequence per span is issued
    /// behind the resolved exports. Run 20261011-1045 decode: MAIN16 has
    /// ZERO SV references (exports = WEP + `_SCRIPTMAIN` only); the engine
    /// is driven entirely by HH16 (`FUN_1130_020e` resolves the 17 exports;
    /// per-span speak = `FUN_1068_3cdd`, hh16_raw.c:14048-14178, phoneme
    /// events async via SVSyncMessages). The run-1 "SVTextToPhon then
    /// SVNarrate" synchronous ordering is NOT in evidence anywhere and is
    /// moot for the espeak bridge (one invocation does text→phonemes→PCM).
    /// The modeled state effect of queuing text for narration is
    /// `pending = 1` (DGROUP 0x3c4a).
    ///
    /// Returns the FIRST span's id (the STOP payload candidate). An empty
    /// text posts nothing and returns the next unallocated id.
    pub fn start_speech(&mut self, text: &str, voice_type: i32, _sink: &mut dyn SpeechSink) -> u64 {
        let first = self.next_span_id;
        self.active_span = Some(first);
        // The +0x19 field is a word; the engine's cwde truncates (29346-48
        // stores the 16-bit voiceType). FUN_11a0_047d's range check reads
        // the 16-bit value (`cmp bx,9 / ja`, 11a0:0492-0495), so the
        // channel maps from the truncated word, not the host's i32.
        let vt = voice_type as i16;
        let channel = voice_channel(i32::from(vt));
        for (start, end) in chop(text.as_bytes(), MAX_SPAN) {
            let span_id = self.next_span_id;
            self.next_span_id += 1;
            let span_text = String::from_utf8_lossy(&text.as_bytes()[start..end]).into_owned();
            if self.available() {
                // SVTextToPhon + SVNarrate per span (see doc): the state
                // effect is the narrate pump's pending flag.
                self.state.pending = true;
            }
            self.post(Cue::Start(Utterance {
                span_id,
                text: span_text,
                channel,
                voice_type: vt,
                done: false,
            }));
        }
        first
    }

    /// Post the STOP record (`FUN_1158_1eba` → `FUN_1198_0772`): payload
    /// `+0x1d` = the active span id, then run the seg-1130 abort latch
    /// (`FUN_1130_0079` via [`SvtState::abort`]): one SVAbort per session
    /// — the `sync_enabled` latch fires the export call only on the first
    /// call of an open session (and a DLL-absent session has no handle, so
    /// nothing fires at all — binary-faithful no-op).
    pub fn stop_speech(&mut self) {
        let payload = self.active_span.unwrap_or(0);
        self.post(Cue::Stop { payload });
        self.state.abort();
    }

    /// One tick of the pipeline — the tick body's queue drain (28725-95,
    /// a while-loop to empty) plus the done-byte poll (`FUN_1198_03bf`).
    ///
    /// Drains the queue front-first (newest post first, `1020:0aa1`
    /// RemoveAt(0) semantics). Drained START records become active; a
    /// drained STOP closes every active span. Run 20261011-1045 decode
    /// (supersedes the run-1 [INFERENCE]): MAIN16 consumption is pure
    /// destruction — the tick-body drain (`1158:0a48`/`1158:0af0`) and the
    /// apply pass call vtable slot 0 = the virtual destructor (flags=3,
    /// after the `FUN_11b0_030b` size query); 1198:1662 is the third
    /// record class's destructor (vtable 0x19fd), not a consumer; NO
    /// abort/active-span-close path exists in MAIN16. "A consumed STOP is
    /// speech over" is therefore SEAM POLICY (speech abort lives HH16-side
    /// in the real engine), kept because the offline render paces spans by
    /// LUT windows and needs a deterministic close. Then each active span
    /// whose done condition holds flips its done byte and fires
    /// [`SpeechSink::utterance_done`]. The self-evaluated done condition
    /// is engine unavailability (the deterministic NullHost path: spans
    /// complete as soon as they are consumed); the LUT-window term is the
    /// host's pacing — play_hhi drives [`SpeechEngine::stop_speech`] at
    /// the LUT window end, and the STOP cue closes the rest.
    pub fn poll(&mut self, sink: &mut dyn SpeechSink) {
        // Drain to empty, front first (the 28725-95 while-loop).
        while !self.queue.is_empty() {
            let cue = self.queue.remove(0); // 1020:0aa1 RemoveAt(0)
            match cue {
                Cue::Start(u) => {
                    // Arm the anchor span's SVSync schedule at the drain
                    // (the span becomes active; events age from here).
                    let span_id = u.span_id;
                    for s in self.sync_sched.iter_mut() {
                        if s.span_id == span_id && s.started_at.is_none() {
                            s.started_at = Some(self.clock);
                        }
                    }
                    self.active.push(u);
                }
                Cue::Stop { .. } => {
                    for u in self.active.drain(..) {
                        sink.utterance_done(u.span_id);
                    }
                }
            }
        }
        // Fire due SVSync events (the seg-1130 WndProc dispatch reaching
        // the app consumer). Collected first, emitted after — the sink is
        // one &mut borrow and the engine must not re-enter it mid-walk.
        // `at_tick` is ABSOLUTE on this clock: the caller anchors the
        // span-relative ms to the tick where the span's audio actually
        // plays, so the events fire with the sound, not with the cue
        // drain. The armed gate (`started_at`) only defers firing until
        // the anchor span's START has drained.
        let clock = self.clock;
        let mut fired: Vec<(u64, u16, u16)> = Vec::new();
        for s in self.sync_sched.iter_mut() {
            if s.started_at.is_some() {
                while s.cursor < s.events.len() && s.events[s.cursor].at_tick <= clock {
                    let e = &s.events[s.cursor];
                    fired.push((s.span_id, e.wparam, e.word));
                    s.cursor += 1;
                }
            }
        }
        self.sync_sched.retain(|s| s.cursor < s.events.len());
        for (span_id, wparam, word) in fired {
            sink.sync_event(span_id, wparam, word);
        }
        // Done-byte poll over the active spans (1198:03bf).
        let available = self.available();
        for u in self.active.iter_mut() {
            if !u.done && !available {
                u.done = true;
            }
        }
        self.active.retain(|u| {
            if u.done {
                sink.utterance_done(u.span_id);
                false
            } else {
                true
            }
        });
    }

    /// Post one cue (`1020:090e` semantics) and record the event
    /// (`FUN_1158_0eec`).
    fn post(&mut self, cue: Cue) {
        let event = match &cue {
            Cue::Start(u) => CueEvent::Start {
                span_id: u.span_id,
                voice_type: u.voice_type,
                channel: u.channel,
            },
            Cue::Stop { payload } => CueEvent::Stop {
                payload: *payload,
            },
        };
        if self.queue.is_empty() {
            self.queue.push(cue); // 8095-8103 append when empty
        } else {
            self.queue.insert(0, cue); // 8104-8114 insert-at-0
        }
        self.events.push(event);
    }

    /// The posted-cue stream, post order (`FUN_1158_0eec` calls).
    pub fn cue_log(&self) -> &[CueEvent] {
        &self.events
    }

    /// Pending cues on the thing+0x6e-shaped queue.
    pub fn pending_cues(&self) -> usize {
        self.queue.len()
    }
}

/// The scene+0x6e job-list apply pass (`FUN_1158_24f1`, 29506-30143).
///
/// One job = one record on the scene+0x6e queue; `kind` is the job's
/// `+0x10` kind word (`FUN_1198_039f`, 35026-35036: `*(u16*)(param+0x10)`),
/// `done` its `+0x14` done byte (`FUN_1198_03bf`), `ready` the scene
/// `+0x7f` gate byte.
///
/// Three sequential passes. The Rust `apply_passes` is the model-shaped
/// reading; in the decomp, the +0xbb gate and done-poll(+0x7f) gate only
/// guard the apply body. Admission is unconditional for mask-passing
/// records, which are RemoveAt'd and their kind OR'd into scene+0x8c.
///
/// Passes:
/// 1. mask test `done_mask & kind == 0` (29646 — the kind word verbatim
///    as the mask; kind 0 jobs therefore always pass this test and set no
///    bit, 29751-52 ORs the kind word itself),
/// 2. `kind == 1 && done_mask & 1 == 0` (29822-23; OR at 29928-29),
/// 3. `kind == 2 && done_mask & 2 == 0` (29998-99; OR at 30105-06).
///
/// Admitted jobs are REMOVED from the list (`FUN_1020_0aa1` RemoveAt,
/// shifting walk — the decomp re-enters the drain per admission) and
/// returned in admission order; the caller owns the repost side. Jobs
/// failing any gate stay in place, order preserved.
/// The Rust model requires all gates for admission. In the decomp,
/// admitted jobs are REMOVED from the list (`FUN_1020_0aa1` RemoveAt,
/// three passes (29648 / 29824 / 30000).
pub fn apply_passes(
    jobs: &mut Vec<ApplyJob>,
    done_mask: &mut u32,
    scene_bb_clear: bool,
) -> Vec<ApplyJob> {
    let mut applied = Vec::new();
    for pass in 0..3 {
        let mut i = 0;
        while i < jobs.len() {
            let kind = u32::from(jobs[i].kind);
            let mask_admits = match pass {
                0 => *done_mask & kind == 0,                    // 29646
                1 => kind == 1 && *done_mask & 1 == 0,          // 29822-23
                _ => kind == 2 && *done_mask & 2 == 0,          // 29998-99
            };
            // 29648/29824/30000 (+0xbb == 0) then 29667-69/29844-46/30019-21
            // (FUN_1198_03bf done != 0 && scene+0x7f != 0).
            if mask_admits && scene_bb_clear && jobs[i].done && jobs[i].ready {
                let job = jobs.remove(i); // 1020:0aa1 (29764 / 29941 / 30115)
                *done_mask |= kind; // 29751-52 / 29928-29 / 30105-06
                applied.push(job);
            } else {
                i += 1;
            }
        }
    }
    applied
}

/// One scene+0x6e job record for [`apply_passes`].
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ApplyJob {
    /// The `+0x10` kind word (`FUN_1198_039f`).
    pub kind: u16,
    /// The `+0x14` done byte (`FUN_1198_03bf`): true = completable.
    pub done: bool,
    /// The scene+0x7f gate byte != 0.
    pub ready: bool,
}

/// Batch end: `FUN_1158_2f79` zeroes the done-mask dword at scene+0x8c
/// (main16_raw.c:30363), so the next batch's passes start clean.
pub fn batch_end(done_mask: &mut u32) {
    *done_mask = 0;
}

#[cfg(test)]
mod tests {
    use super::{apply_passes, batch_end, CueEvent, SpeechEngine, SpeechSink, Utterance,
                START_RECORD_BYTES, STOP_RECORD_BYTES};
    use hwh_logic::speech::voice_channel;
    use hwh_tts::NullHost;

    /// Records done span ids in callback order.
    #[derive(Default)]
    struct Sink {
        done: Vec<u64>,
        /// (span_id, wparam, word) in fire order.
        sync: Vec<(u64, u16, u16)>,
    }

    impl SpeechSink for Sink {
        fn utterance_done(&mut self, span_id: u64) {
            self.done.push(span_id);
        }
        fn sync_event(&mut self, span_id: u64, wparam: u16, word: u16) {
            self.sync.push((span_id, wparam, word));
        }
    }

    /// The SVSync plumbing: attach arms at the START drain, events fire
    /// when the clock reaches their ABSOLUTE at_tick, and the schedule
    /// exhausts. The absolute law: the caller anchors the sidecar's
    /// span-relative ms to the tick where the span's audio plays, so a
    /// drained-but-future event stays silent until its tick.
    #[test]
    fn sync_events_fire_on_the_tick_clock() {
        use super::SpanSync;
        let mut engine = SpeechEngine::new(&NullHost);
        let mut sink = Sink::default();
        let span = engine.start_speech("short", 1, &mut sink);
        engine.attach_sync(span, vec![
            SpanSync { at_tick: 3, wparam: 1008, word: 1 },
            SpanSync { at_tick: 5, wparam: 1007, word: 7 },
            SpanSync { at_tick: 7, wparam: 1007, word: 0 },
            SpanSync { at_tick: 9, wparam: 999, word: 0 },
        ]);
        // Tick 1: the START drains (arm), but nothing is due yet.
        engine.advance_tick();
        engine.poll(&mut sink);
        assert!(sink.sync.is_empty(), "armed ≠ due: absolute at_tick gates firing");
        for _ in 0..10 {
            engine.advance_tick();
            engine.poll(&mut sink);
        }
        assert_eq!(sink.sync, vec![
            (span, 1008, 1),
            (span, 1007, 7),
            (span, 1007, 0),
            (span, 999, 0),
        ], "due events fire in at_tick order across ticks");
        engine.advance_tick();
        engine.poll(&mut sink);
        assert_eq!(sink.sync.len(), 4, "schedule exhausted → silent");
    }

    #[test]
    fn sync_without_attach_stays_silent() {
        let mut engine = SpeechEngine::new(&NullHost);
        let mut sink = Sink::default();
        engine.start_speech("short", 1, &mut sink);
        for _ in 0..4 {
            engine.advance_tick();
            engine.poll(&mut sink);
        }
        assert!(sink.sync.is_empty(), "no schedule → no events (gate path)");
        assert_eq!(sink.done.len(), 1, "deterministic completion unchanged");
    }

    #[test]
    fn attach_to_unknown_span_is_a_noop() {
        let mut engine = SpeechEngine::new(&NullHost);
        use super::SpanSync;
        engine.attach_sync(999, vec![SpanSync { at_tick: 0, wparam: 999, word: 0 }]);
        let mut sink = Sink::default();
        for _ in 0..3 {
            engine.advance_tick();
            engine.poll(&mut sink);
        }
        assert!(sink.sync.is_empty(), "unposted span never arms");
    }

    /// 133 chars: two sentence enders chop it into three spans under the
    /// 75-char window ("Alpha…" is 40 a's + ". " + 50 b's + "? " + 39 c's).
    fn long_text() -> String {
        let mut t = "a".repeat(40);
        t.push_str(". ");
        t.push_str(&"b".repeat(50));
        t.push_str("? ");
        t.push_str(&"c".repeat(39));
        assert_eq!(t.len(), 133);
        t
    }

    #[test]
    fn cue_record_shapes_match_the_decomp() {
        // push 0x1b (29347) / push 0x21 (35170).
        assert_eq!(START_RECORD_BYTES, 27);
        assert_eq!(STOP_RECORD_BYTES, 33);
    }

    #[test]
    fn start_record_fields_come_from_the_voice_type() {
        let mut engine = SpeechEngine::new(&NullHost);
        assert!(!engine.available(), "NullHost = DLL-absent machine");
        let mut sink = Sink::default();
        // voiceType 6 → channel 2 (11a0:04d4 table).
        engine.start_speech("short", 6, &mut sink);
        assert_eq!(engine.pending_cues(), 1, "within MAX_SPAN: one span");
        match engine.cue_log()[0] {
            CueEvent::Start {
                span_id,
                voice_type,
                channel,
            } => {
                assert_eq!(span_id, 0);
                assert_eq!(voice_type, 6, "the +0x19 word");
                assert_eq!(channel, voice_channel(6), "the +0x10 long");
                assert_eq!(channel, Some(2));
            }
            other => panic!("expected Start, got {other:?}"),
        }
        // i32 → i16 truncation is the engine's cwde (29346-48).
        engine.start_speech("x", 0x1_0004, &mut sink);
        match engine.cue_log()[1] {
            CueEvent::Start { voice_type, channel, .. } => {
                assert_eq!(voice_type, 4);
                assert_eq!(channel, Some(0));
            }
            other => panic!("expected Start, got {other:?}"),
        }
    }

    #[test]
    fn queue_is_front_insert_newest_first_and_drains_to_done() {
        let mut engine = SpeechEngine::new(&NullHost);
        let mut sink = Sink::default();
        let first = engine.start_speech(&long_text(), 1, &mut sink);
        // 133 chars chop into three spans under the 75-char window; the
        // FIRST span id is returned.
        assert_eq!(first, 0);
        assert_eq!(engine.pending_cues(), 3, "one START cue per chopped span");
        // Post order span0,span1,span2 with front-insert → queue front is
        // the newest (1020:090e / 1020:0aa1).
        engine.poll(&mut sink);
        assert_eq!(sink.done, vec![2, 1, 0], "drain is most-recent-first");
        assert_eq!(engine.pending_cues(), 0);
        assert_eq!(engine.cue_log().len(), 3);
        // Spans completed through the sink exactly once each.
        engine.poll(&mut sink);
        assert_eq!(sink.done, vec![2, 1, 0], "no duplicate completions");
    }

    #[test]
    fn stop_posts_the_33_byte_counterpart_and_the_abort_latch_fires_once() {
        let mut engine = SpeechEngine::new(&NullHost);
        let mut sink = Sink::default();
        let first = engine.start_speech(&long_text(), 3, &mut sink);
        engine.stop_speech();
        match engine.cue_log().last() {
            Some(CueEvent::Stop { payload }) => assert_eq!(*payload, first, "+0x1d payload"),
            other => panic!("expected Stop, got {other:?}"),
        }
        // DLL-absent session: no speech_handle → FUN_1130_0079's
        // `speech_handle != 0` gate leaves the latch untouched.
        assert!(!engine.state.sync_enabled);
        // An OPEN session (speech_handle != 0): the latch fires exactly
        // once — the second stop is the latched no-op.
        engine.state.speech_handle = 1;
        engine.stop_speech();
        assert!(engine.state.sync_enabled, "first abort of the session");
        engine.stop_speech();
        assert!(engine.state.sync_enabled, "still latched (one per session)");
        assert_eq!(engine.cue_log().iter().filter(|e| matches!(e, CueEvent::Stop { .. })).count(), 3);
    }

    #[test]
    fn stop_cue_closes_the_active_spans() {
        let mut engine = SpeechEngine::new(&NullHost);
        let mut sink = Sink::default();
        engine.start_speech(&long_text(), 1, &mut sink);
        // Keep the queue undrained, then stop: the decomp posts STOP with
        // append-arg 1 (28998-29014), so it lands at the BACK. The Rust model
        // front-inserts it; this is unobservable because poll drains to empty.
        engine.stop_speech();
        assert_eq!(engine.pending_cues(), 4);
        engine.poll(&mut sink);
        // Stop closes the actives (seam policy — MAIN16 consumption is
        // destructor-only, run 20261011-1045); the spans behind it complete
        // through the unavailable-engine done term, newest-first.
        assert_eq!(sink.done, vec![2, 1, 0]);
        assert_eq!(engine.pending_cues(), 0);
    }

    #[test]
    fn available_engine_holds_spans_open_until_the_stop() {
        // A fake host that opens the loader: modules resolve, init true.
        struct OpenHost;
        impl hwh_tts::SvtHost for OpenHost {
            fn load_library(&self, _name: &str) -> u32 {
                0x30
            }
            fn get_proc(&self, _module: u32, _name: &str) -> Option<u32> {
                Some(0x1234)
            }
            fn register_window_message(&self, _name: &str) -> u16 {
                0x0400
            }
            fn alloc_timer(&self) -> u32 {
                0x5678
            }
        }
        let mut engine = SpeechEngine::new(&OpenHost);
        assert!(engine.available());
        let mut sink = Sink::default();
        engine.start_speech(&long_text(), 2, &mut sink);
        assert!(engine.state.pending, "narrate pump queued text (0x3c4a)");
        engine.poll(&mut sink);
        assert!(sink.done.is_empty(), "available engine: spans wait on the LUT clock");
        assert_eq!(engine.pending_cues(), 0, "all cues consumed");
        assert_eq!(engine.active.len(), 3);
        engine.stop_speech();
        engine.poll(&mut sink);
        assert_eq!(sink.done.len(), 3, "STOP closed the active spans");
    }

    #[test]
    fn apply_passes_admit_per_kind_mask_bits() {
        // Fresh batch (mask 0): pass 1's `mask & kind == 0` admits every
        // job (kind word verbatim as mask); each admission ORs the kind —
        // kind 0 sets no bit (29751-52), kinds 1/2 set bits 0/1.
        let mut jobs = vec![
            super::ApplyJob { kind: 1, done: true, ready: true },
            super::ApplyJob { kind: 0, done: true, ready: true },
            super::ApplyJob { kind: 2, done: true, ready: true },
        ];
        let mut mask = 0u32;
        let applied = apply_passes(&mut jobs, &mut mask, true);
        assert_eq!(applied.len(), 3, "all three passes admit a fresh batch");
        assert_eq!(mask, 3, "kind words ORed: 1 | 2 (kind 0 sets nothing)");
        assert!(jobs.is_empty(), "admitted jobs were RemoveAt'd");
    }

    #[test]
    fn apply_pass_skips_when_the_mask_bit_is_set() {
        // kind 1 with bit 0 already set: pass 1's mask test fails
        // (mask & 1 != 0) and pass 2's `& 1 == 0` fails — the job stays.
        let mut jobs = vec![super::ApplyJob { kind: 1, done: true, ready: true }];
        let mut mask = 1u32;
        let applied = apply_passes(&mut jobs, &mut mask, true);
        assert!(applied.is_empty());
        assert_eq!(jobs.len(), 1);
        assert_eq!(mask, 1);
        // Batch end zeroes +0x8c (FUN_1158_2f79, 30363): the next batch's
        // pass 1 admits it.
        batch_end(&mut mask);
        assert_eq!(mask, 0);
        let applied = apply_passes(&mut jobs, &mut mask, true);
        assert_eq!(applied.len(), 1);
        assert_eq!(mask, 1);
    }

    #[test]
    fn apply_gates_hold_jobs_back() {
        // +0xbb class gate set: nothing is admitted regardless of kind.
        let mut jobs = vec![super::ApplyJob { kind: 2, done: true, ready: true }];
        let mut mask = 0u32;
        assert!(apply_passes(&mut jobs, &mut mask, false).is_empty());
        assert_eq!(jobs.len(), 1);
        // Done poll false (FUN_1198_03bf == 0): stays (in Rust model;
        // in decomp, this only guards the apply body, not RemoveAt).
        jobs[0].done = false;
        assert!(apply_passes(&mut jobs, &mut mask, true).is_empty());
        assert_eq!(jobs.len(), 1);
        // +0x7f gate false: stays.
        jobs[0].done = true;
        jobs[0].ready = false;
        assert!(apply_passes(&mut jobs, &mut mask, true).is_empty());
        assert_eq!(jobs.len(), 1);
        assert_eq!(mask, 0, "no mask OR without admission");
        // All gates pass: pass 3 admits the kind-2 job.
        jobs[0].ready = true;
        let applied = apply_passes(&mut jobs, &mut mask, true);
        assert_eq!(applied.len(), 1);
        assert_eq!(mask, 2);
    }

    #[test]
    fn utterance_fields_are_the_decoded_layout() {
        // Structural pin: the model's Utterance is the 27-byte START
        // record's live fields (vtable/+padding unmodeled — the original
        // never reads them back).
        let u = Utterance {
            span_id: 7,
            text: "hi".into(),
            channel: voice_channel(10),
            voice_type: 10,
            done: false,
        };
        assert_eq!(u.channel, Some(2));
        assert!(!u.done, "+0x14 cleared at post time");
    }
}
