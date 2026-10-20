//! The MAIN16 walk stepper — the walk-job interpolator (MAIN16 1178:0624)
//! and its op-list runner (1178:03c8).
//!
//! RECORD BINDING (wave-23 crux, byte-settled): the stride-8 op-list
//! program is NEVER fetched by the per-tick thing drain. The HH16 thing
//! VM (FUN_1020_1412, anim.rs) reads ONLY 13-byte records — the fetch
//! multiplies the thing+0x1c cursor by a hardcoded 0xd over the
//! thing+0x20 block (hh16_raw.c:7316-7330), and the count check is
//! thing+0x1e. The stride-8 reader 1070:1f1a (prog+0x20 base, word
//! count prog+0x1e, `shl bx,3`) exists ONLY on the MAIN16 side: the
//! 1178:03c8 runner loop (cursor = job+0x17, dispatch
//! cs:[bx+0x564] = {0420,0484,04ad,04b3,04d8}) TRANSCRIBES each stride-8
//! record into ENGINE-API calls — api+0x0c = HH16 1020:1b35 (op1 cel +
//! wait(-1)), api+0x24 = 1020:1cca (op3 wait), api+0x30 — which APPEND
//! 13-byte records into the target thing's stream. The 1050 binder
//! (1050:1a91-1bc1, called from the 1897 poster) does the same for the
//! five idle thing slots held on the actor at +0x4e/+0x5d/+0x6c/+0x7b/
//! +0x8a (SetCel transcription with pose bases [actor+0x9b]+0x13/+0xa,
//! api+0x24(·,−6) pacing); the arm/disarm gate is 1050:16da
//! ([actor+0xa4]==0 && queue && [queue+0x17]==0 → +0xa4=1). The program
//! object's +0x1e count / +0x20 records mirror the thing layout because
//! both are record blocks — the binding maps by TRANSCRIPTION through
//! the api builders, never by aliasing the 8-byte records into the
//! 13-byte fetch. The ported shape: the VM drains the transcribed
//! program (hwh-host::anim), the OpList here is the MAIN16-side runner
//! state (cursor + five-handler dispatch), consumed one record per
//! tick beside the VM (the corpus programs' pose bytes are the one
//! bounded-open item — the compiler 1070:10f6 outputs were never
//! dumped; the +250 walk-pose bias law is decoded and tested). The job's
//! +0x12 has-program flag is the selector BETWEEN those halves: the
//! 0624 transport reads it for the arm-time mult and footstep loop
//! (mult = +0x12 ? +0x19 : 1, 1178:072b-0741; the program iteration
//! runs only when set) and the 03c8 tag0 handler branches
//! SetCel-vs-1-tick-hold on it — the port runs both halves
//! unconditionally (VM transport + beside-tick runner) because the
//! corpus carries no program bytes, leaving +0x12's per-walk corpus
//! values unobserved.
//!
//! Cadence law (1178:0624, speed chop at 1000:0ce7): with dx = x1−x0,
//! dy = y1−y0, `dist = sqrt(dx²+dy²)` and `N = trunc(dist / speed)`.
//! The x87 path computes dist as a double, divides by the speed word and
//! chop-truncates into the 16-bit job field +0x2d — for every i16
//! magnitude the f64 `sqrt`/`div`/`trunc` sequence below is an exact
//! match (i16 inputs are exact in f64; both sqrt and div round-to-nearest
//! exactly like fsqrt/fdiv).
//!
//! Per-step law (1178:0770-07b4 idiom): `x_i = x0 + (x1−x0)·i / N` with
//! the product in 32 bits (16-bit imul) and a truncating division (x86
//! idiv truncates toward zero; Rust's `i32 /` is identical), stepped for
//! i = 1..=N INCLUSIVE (loop guard `cmp N, si; jge`), ONE step per
//! engine tick. Step N lands exactly on (x1, y1); the completion notify
//! api+0x2c(elem, −1, 0, 0xffff) fires at 07e7 after the Nth apply.
//!
//! Job fields (ctor 1178:025c, byte-verified: +0x13 prog far = 0, +0x17
//! op-list cursor = 0, +0x1b/+0x1d x0/y0 args, +0x23 dist = 0.0, +0x2b
//! speed = LITERAL 0x14 = 20 (1178:02e7, file 0x75ae7 `26 c7 47 2b 14
//! 00`), +0x2d N = 0; the wave-23 "+0x11/+0x12 ctor inits" and the
//! "10a8:025c" cite are not in the ctor bytes — those fields are set
//! elsewhere, unverified here). The corpus speed is the CORPUS-FIT 8
//! everywhere (see [`DEFAULT_THING_SPEED`]; no SetSpeed op exists in any
//! corpus play) — DIVERGENT from the engine ctor literal 20, see the
//! constant's doc for the full decode.
//!
//! Op-list runner (1178:03c8): records of stride 8 — dword @+0, tag u16
//! @+4, param i16 @+6 — dispatched one per tick through the five-handler
//! table {0420, 0484, 04ad, 04b3, 04d8}: tag 0 = SetCel
//! (api+0x0c(elem, param + (cel_selector ? 250 : 0)); 250 = the
//! walk-pose cel block), tag 1 = api+0x30, tag 2 = HALT, tag 3 = wait
//! (api+0x24 → prop3 = −param), tag 4 = stop-walk. Cursor = job+0x17;
//! cursor past the end frees the job with the completion notify
//! api+0x2c(elem, far 1058:1dab, cursor | −1).
//!
//! Walk-anchor law (closes the 2026-10-13 direction divergence, oracle:
//! golden/macos9/sessions/user-corpus-captures/jjfood/analysis/
//! walk_oracle_results.md). The op-15 record args are RELATIVE to the
//! actor's staged position: the walk TARGET = staged + (dx, dy) — the
//! arm side runs an anchor calculator (FUN_1148_27d6 decomp main16_raw.c
//! :25911 wires the calculator result into job+0x48; calculators
//! 1120:152a kind 0 / 1120:1472 kind≠0 = base − origin +
//! find(id)->+0x42/+0x3e over the pose-def array) and the outcome is
//! arithmetic-exact on all four corpus walk-ins: −47+395=348 (Lucille),
//! −67+395=328 (Chuck), −56+395=339 (Tiffanie), −262+395=133 (Charlotte,
//! philned); view y likewise (staged_y − dy = pin_y). The walk START is
//! NOT the staged spot: the run executor 10a8:0556 takes FROM = the
//! current pos for a visible thing (@057f-058b) but the offstage entry
//! anchor otherwise (@0591-05de) — op-15 parses side = (op==1) → 0, so
//! the getter is 1058:0500 which reads the group's default entry x
//! (+0x12) unconditionally (@0528; the +0x14 left/right selector variant
//! 1058:046c serves op-1 enter records). Measured/derived entry anchors
//! (W52 CORRECTION, target/w51-walk FINDINGS lever 3 + the §3 L10@1515
//! locks): Lucille 442 — she enters OFFSTAGE-RIGHT walking LEFT (the
//! 790−348 mirror law against her pin; the golden crosses right→left and
//! parks (348,17) by 1551, a ~45-tick ride that falsifies BOTH the old
//! −47 left-side anchor and its N=49 walk — the −47 was the old oracle's
//! mislabeled Event A; Billie is the corpus's left-entry walker, B7@0
//! arms from (−67,56)), Chuck 723, Tiffanie 734, Charlotte 528
//! (pin+395; philned bbox
//! ≈523-573) — the right-side quartet enters offstage-RIGHT walking
//! left; Chuck/Tiffanie/Charlotte satisfy entry = 790 − |staged_x|
//! (stage-designer mirror; [INFERENCE]), Lucille's is measured off her
//! pin. N is side-invariant only within the 395 trio: |Δ| = 395.03 for
//! Chuck/Tiffanie/Charlotte → N=49 at speed 8; Lucille's corrected
//! walk-in is |Δ| = 94.13 → N=11. The recorder text "enters from
//! offstage left/right" (11c0:1b48/1b63 via 10a8:0320) is replay TEXT
//! only — chosen by the side byte, never drives geometry.
//!
//! PLAY KEYING (w59-geom §4.1, 2026-10-19): the anchor tables and the
//! profile selection are keyed by an explicit [`PlayKey`] derived from
//! the parsed script's header tuple — 005's char 3 is Matt (ACTR
//! family 13), so the slot-keyed rows above are scoped away for
//! (Play005, 3): his walks start at the thing's LIVE position (executor
//! 10a8:0556 visible-thing path). The kit trace
//! golden/macos9/sessions/user-corpus-captures/005-lut/walk_trace.tsv is
//! the byte ground truth for that window.
//!
//! Pure model: no I/O, no pixels, no host types.

/// The walk job's speed divisor — walk-job field +0x2b — is the CONSTRUCTOR
/// LITERAL 20, not thing data and not 8 (2026-10-14 wave-25 HH16Speed decode;
/// supersedes the wave-23 [INFERENCE-bounded] note, which is REFUTED).
///
/// The store (exhaustive width-aware capstone sweep of all 57 MAIN16.DLL
/// segments and all 43 HH16.EXE segments, destination window covering byte
/// +0x2b; capstone skipdata on): the ONLY walk-job +0x2b writer in either
/// binary is the walk-job base constructor 1178:025c — `mov word ptr
/// es:[bx+0x2b], 0x14` at 1178:02e7 (file 0x75ae7, bytes `26 c7 47 2b 14
/// 00`), beside +0x2d=0 (02f0), +0x23=0.0 (fldz/fstp 02db-02de), +0x1b=x0 /
/// +0x1d=y0 args (02cc-02d3), +0x17=0 (02c3), +0x13=0:0 (02b7), vtable tag
/// 0x9ca (02af), alloc 0x2f (027c). The same field is read once at
/// 1178:06ef (`26 8b 47 2b`; file 0x75eef) for N = trunc(dist / [+0x2b])
/// (fild 06f7, fdivp 06fb, trunc lcall 06fd, store +0x2d 0705).
///
/// The refuted chain: HH16.EXE CANNOT reach MAIN16's queue API — HH16's NE
/// import table names only COMMDLG/DDEML/GDI/KERNEL/MMSYSTEM/USER/WIN87EM
/// (no MAIN16), and MAIN16 exports exactly two ordinals (WEP seg1:0x00d1,
/// _SCRIPTMAIN seg2:0x1e00; entry table file 0x2d1: `02ff 03cd3f01 d100 03
/// cd3f02 001e 0000`). The trio 1050:1dfd/235e/249c has zero references in
/// either binary — no MAIN16 fixups, no HH16 imports, no immediate stores
/// of those offsets — dead code. The real channels are LoadLibrary/
/// GetProcAddress(_SCRIPTMAIN) (hh16_raw.c:25102) and the MAIN16→HH16 api
/// function table (MAIN16 `les bx,[0x4f0c]; lcall es:[bx+slot]`, e.g.
/// 10e0:197e-1982; built by HH16 FUN_1078_036d as {off,seg} word pairs —
/// pair(6,7)=1020:1b35 = documented api+0x0c, pair(0x12,0x13)=1020:1cca =
/// documented api+0x24). Neither channel writes walk-job+0x2b.
///
/// DIVERGENCE from the corpus (flagged, unresolved): the engine init is 20,
/// but the captured replays fit ONLY 8 — demo (237,54)→(115,50) → N=15 and
/// the jjfood walk-in Δ(395,5) → N=49 are exact only at divisor 8 (at 20
/// they give 6 and 19), and no store of 8 exists in either binary. The
/// corpus-fit value is kept below as the port constant (replay behavior is
/// golden-locked at 8); the engine-side 20 is the byte truth for the ctor.
/// The 2 fps golden captures cannot resolve N directly (a 6-tick walk at
/// 18.2 Hz spans less than one frame gap; walk_oracle_results.md events
/// show 3–5 mid-stride frames with VM pauses), so capture evidence cannot
/// arbitrate. Thing-side +0x2b is a DIFFERENT field with its own law:
/// SetSpeed store 1058:088b (script SetSpeed via 1040:1634→1138:1d50,
/// scene load 1040:1361, restore 1040:14cf) and the scene-conditional
/// block 1058:0db8-0dfb (global+0x117==100 → +0x2b=26/+0x2d=2 when
/// [+0x17]==0, else f(+0x2b)/g(+0x2d) transforms) — also never 8.
pub const DEFAULT_THING_SPEED: i16 = 8;

/// One walk job (1178:0624): the interpolation state plus the op-list
/// cursor. `i` counts drained steps; step() is the ONE-STEP-PER-TICK
/// driver entry.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct WalkJob {
    pub x0: i16,
    pub y0: i16,
    pub x1: i16,
    pub y1: i16,
    /// Job +0x2b — divisor of the cadence law.
    pub speed: i16,
    /// Job +0x2d — `trunc(dist / speed)`; 0 = completion without steps.
    pub n: i16,
    /// Steps drained so far (0..=n).
    pub i: i16,
    /// Set once the final step landed (or n == 0 was drained): the
    /// api+0x2c completion has fired.
    done: bool,
}

impl WalkJob {
    /// Ctor (1178:025c — prologue `b8 ff ff 45 55 8b ec` at 1178:025c,
    /// alloc 0x2f @027c; the wave-23 "10a8:025c" cite named the wrong
    /// segment): derive N from the endpoints and the speed. The engine
    /// ctor stores the speed literal 0x14=20 (1178:02e7); the port keeps
    /// the corpus-fit divisor (see [`DEFAULT_THING_SPEED`]).
    pub fn new(x0: i16, y0: i16, x1: i16, y1: i16, speed: i16) -> WalkJob {
        let n = WalkJob::steps_between(x0, y0, x1, y1, speed);
        WalkJob { x0, y0, x1, y1, speed, n, i: 0, done: false }
    }

    /// 1178:0624 N derivation: `trunc(sqrt(dx²+dy²) / speed)`. speed ≤ 0
    /// yields 0 (no engine-observed case; defensive against the div-by-0
    /// the x87 would raise). The f64→i16 cast saturates, mirroring the
    /// 16-bit job field.
    pub fn steps_between(x0: i16, y0: i16, x1: i16, y1: i16, speed: i16) -> i16 {
        if speed <= 0 {
            return 0;
        }
        let dx = i32::from(x1) - i32::from(x0);
        let dy = i32::from(y1) - i32::from(y0);
        let dist = ((dx * dx + dy * dy) as f64).sqrt();
        (dist / f64::from(speed)).trunc() as i16
    }

    /// Step i of the interpolation (1178:0770-07b4): `x0 + (x1−x0)·i / N`
    /// with the product widened to 32 bits and a truncating division
    /// (toward zero — x86 idiv semantics, NOT floor). i = 0 returns the
    /// start; i = N lands exactly on (x1, y1).
    pub fn position(&self, i: i16) -> (i16, i16) {
        let n = i32::from(self.n.max(1));
        let i = i32::from(i);
        let x = i32::from(self.x0) + (i32::from(self.x1) - i32::from(self.x0)) * i / n;
        let y = i32::from(self.y0) + (i32::from(self.y1) - i32::from(self.y0)) * i / n;
        (x as i16, y as i16)
    }

    /// ONE step per engine tick (1178:0624 loop, i = 1..=N inclusive).
    /// `None` once complete — including the n == 0 walk, which completes
    /// without moving (the loop body never runs; the notify fires).
    pub fn step(&mut self) -> Option<(i16, i16)> {
        if self.done {
            return None;
        }
        if self.n == 0 {
            self.done = true;
            return None;
        }
        self.i += 1;
        let p = self.position(self.i);
        if self.i >= self.n {
            self.done = true;
        }
        Some(p)
    }

    /// The api+0x2c completion state (07e7).
    pub fn done(&self) -> bool {
        self.done
    }

    /// The full step table i = 1..=N (the burst the engine compiles into
    /// the thing VM through api+0x1c ABSPOS appends).
    pub fn steps(&self) -> Vec<(i16, i16)> {
        (1..=self.n).map(|i| self.position(i)).collect()
    }
}

/// One op-list record (1178:03c8 stride-8 entry, tag/param halves).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct OpRecord {
    pub tag: u16,
    pub param: i16,
}

/// The host-visible effect of one runner tick.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum OpEffect {
    /// tag 0 — SetCel: api+0x0c(elem, param + (cel_selector ? 250 : 0));
    /// 0xfa = the walk-pose cel block selected by job+0x11.
    SetCel(i16),
    /// tag 1 — api+0x30(elem, param).
    Api30(i16),
    /// tag 2 — HALT: the runner stops and never resumes.
    Halt,
    /// tag 3 — wait: api+0x24(elem, −param) → prop3 = −param; a pacing
    /// record that consumes its dispatch tick.
    Wait(i16),
    /// tag 4 — stop-walk: cancels the interpolation; the list keeps
    /// consuming until HALT or end.
    StopWalk,
}

/// The walk job's op-list program (1178:03c8): one record per tick, the
/// five-handler dispatch, HALT/end completion.
#[derive(Clone, Debug)]
pub struct OpList {
    records: Vec<OpRecord>,
    cursor: usize,
    /// Job +0x11 — biases tag-0 SetCel params by the 250 walk-pose block.
    cel_selector: bool,
    halted: bool,
}

impl OpList {
    pub fn new(records: Vec<OpRecord>, cel_selector: bool) -> OpList {
        OpList { records, cursor: 0, cel_selector, halted: false }
    }

    /// Job +0x17 — the record cursor.
    pub fn cursor(&self) -> usize {
        self.cursor
    }

    pub fn halted(&self) -> bool {
        self.halted
    }

    /// The runner completed: HALT ran, or the cursor passed the count
    /// (1178:050f-0519) — the api+0x2c completion notify fires on this
    /// transition.
    pub fn is_done(&self) -> bool {
        self.halted || self.cursor >= self.records.len()
    }

    /// ONE record per engine tick (1178:03c8). `None` once a HALT ran or
    /// the cursor passed the end — the host fires the completion notify
    /// api+0x2c(elem, far 1058:1dab, cursor | −1) on that transition.
    /// A tag outside the five-handler table stops the run (the dispatch
    /// has no sixth handler; the engine's table walk falls through).
    pub fn tick(&mut self) -> Option<OpEffect> {
        if self.halted || self.cursor >= self.records.len() {
            return None;
        }
        let rec = self.records[self.cursor];
        self.cursor += 1;
        Some(match rec.tag {
            0 => OpEffect::SetCel(rec.param + if self.cel_selector { 250 } else { 0 }),
            1 => OpEffect::Api30(rec.param),
            2 => {
                self.halted = true;
                OpEffect::Halt
            }
            3 => OpEffect::Wait(rec.param),
            4 => OpEffect::StopWalk,
            _ => {
                self.halted = true;
                OpEffect::Halt
            }
        })
    }
}

/// The slot-hold of the walk-art bank pacer (v2-spec §2.2, §5 risk 2):
/// one bank id holds 30-45+ ticks (celcensus3 §4 sampling note — the
/// 15-tick golden cadence bounds slot holds ≥15 with ~2-4 slots per
/// walk; v1's one-record-per-tick rotation drew ~10× too many slot
/// changes and is CUT). 45 sits inside the measured 30-45+ band.
pub const WALK_SLOT_HOLD: u64 = 45;

/// One measured walk window (v2-spec §1 census tables + chargecensus
/// §4): the release tick of the half-rate translation plus the window's
/// walk-family bank. Pure per-play DATA — keyed (body, dispatch tick),
/// never a code path (spec change item 4).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct WalkMove {
    /// The cast body the window is measured on (the §1 lookup key after
    /// the driver's char_id → body resolution).
    pub body: u32,
    /// The port's decoded dispatch tick (the walk_trace arm/collapse
    /// tick — the same ticks chargecensus §1 tables).
    pub dispatch: u64,
    /// The measured golden start/release of the translation (chargecensus
    /// §4). release > dispatch = the DEFERRED class: the walk pins at the
    /// START rec from dispatch+1 (phase 1: the bank pacer runs in place,
    /// position pinned) and the translation releases at this tick (phase
    /// 2, half rate). release ≤ dispatch = dispatch-anchored: the
    /// translation runs from dispatch+1 pre-advanced by
    /// floor((dispatch−release)/2) steps (the golden walk is already
    /// running at dispatch — risk 3's start skew carried as data, not
    /// chased with a law).
    pub release: u64,
    /// The window's §1 walk-family bank, census draw order. An EMPTY bank
    /// (Billie's frame-poor windows; JJ@675's pre-dispatch walk) draws
    /// nothing — the family law renders the window. 104-only locks never
    /// gate a bank (celcensus3 §1 negative control); the +104 member
    /// appears only where the census measured it inside the window.
    pub bank: &'static [i16],
}

/// Per-play walk scheduling data (v2-spec §1-§2 data layer). The default
/// is the FROZEN engine: no table, τ=0 — the dispatch charge law and the
/// 1-step-per-tick spread, byte-frozen for every play but jjfood and
/// philned (bioclass/demo/005 CMP gates; the charge-law split test pins
/// the split).
#[derive(Clone, Copy, Default, Debug, PartialEq, Eq)]
pub struct WalkProfile {
    /// The walk thing's timescale +0x36. MEASURED-RATE STAND-IN (wave-33
    /// op-0b author census): the engine authors +0x36 only via op-0b —
    /// payload 10 at the walk-art arm (1178:0832), payload 0 at the
    /// instant arm (1178:0933), ctor default 6 — and never 2. τ=2 here
    /// = the measured golden 4.07px/t half-rate (one 8.15px step per 2
    /// ticks, duration ≈ 2N) realized through the VM's existing τ wait
    /// law; the payload-10 arm's exact pacing composition is the open
    /// decode (`WALK_OPEN_36` family). τ=0 = the frozen 1-step-per-tick
    /// drain.
    pub timescale: i32,
    /// The per-move measured windows; empty = the frozen charge law.
    pub moves: &'static [WalkMove],
}

impl WalkProfile {
    /// The frozen default (explicit form of [`Default`]).
    pub fn frozen() -> WalkProfile {
        WalkProfile::default()
    }

    /// True when no per-play walk data is carried (the byte-frozen
    /// dispatch behavior).
    pub fn is_frozen(&self) -> bool {
        self.moves.is_empty() && self.timescale == 0
    }

    /// The measured window for a dispatch: keyed (body, dispatch tick).
    /// `None` = no window (the frozen charge law for a frozen profile;
    /// a tabled-profile untabled dispatch spreads dispatch-anchored at
    /// τ=2 — spec §3: within a tabled play the collapse branch is gone
    /// entirely, so every traced dispatch MUST be tabled — philned's
    /// [`WalkProfile::philned`] keepers do exactly that).
    pub fn move_for(&self, body: u32, dispatch: u64) -> Option<&'static WalkMove> {
        self.moves
            .iter()
            .find(|m| m.body == body && m.dispatch == dispatch)
    }

    /// jjfood — the measured table (chargecensus §4 release ticks +
    /// celcensus3 §1 banks; v2-spec §1/§2.3, carried verbatim as
    /// implementation targets until the op-list decode sources them —
    /// `WALK_OPEN_36`). Release values are the §2.3 measured
    /// start/release ticks; banks are the §1 per-window census ids in
    /// draw order. Billie (body 7) is frame-poor (spec §3): no bank —
    /// her windows schedule the position only.
    pub fn jjfood() -> WalkProfile {
        WalkProfile {
            timescale: 2,
            moves: &[
                // B7 @0: edge-park through the title beat, first motion
                // 126 (census §1 row 1: golden ~126-148 → ~180-201).
                WalkMove { body: 7, dispatch: 0, release: 126, bank: &[] },
                // J8 @675: golden walk 631→675 (arrival = speech_start
                // 675, §4 delta −44); at dispatch the walk is 44/46
                // done — skip 22 of N=23, one step lands at 676.
                WalkMove { body: 8, dispatch: 675, release: 631, bank: &[] },
                // L10 @1515: start ≈ speech_stop 1515 (the dispatch
                // boundary, delta ≈0); 1551 lock = 10130. W52: with the
                // corrected 442 entry the walk is RIGHT→LEFT, N=11,
                // arrival ≈1537 — the golden's ~45-tick ride parking by
                // 1551 (the census's falsifier against the −47 N=49
                // shape; target/w51-walk FINDINGS lever 3).
                WalkMove { body: 10, dispatch: 1515, release: 1515, bank: &[10130] },
                // L10 @2280: exit walk_to, ≈0 skew; 2286 → 10330,
                // 2301 → 10304.
                WalkMove { body: 10, dispatch: 2280, release: 2281, bank: &[10330, 10304] },
                // C6 @2685: start = speech_start 2625 +1 (delta −59);
                // 2691 lock .976 = 6537.
                WalkMove { body: 6, dispatch: 2685, release: 2626, bank: &[6537] },
                // C6 @3675: +1; 3681 → 6304; arrival ~3750 = 2N.
                WalkMove { body: 6, dispatch: 3675, release: 3676, bank: &[6304] },
                // T3 @3810: −26; 3831/3846 → 3500.
                WalkMove { body: 3, dispatch: 3810, release: 3784, bank: &[3500] },
                // T3 @4590: deferred +26 (the twirl-glasses 7-op pose
                // queued @4590); start-rec frames 3135/3144/3154
                // (weak locks — spec risk 4: keep the ids, don't
                // over-weight).
                WalkMove { body: 3, dispatch: 4590, release: 4616, bank: &[3135, 3144, 3154] },
                // J8 @4590: THE deferred window — cels in place at
                // (192,41) from 4591 (8519 through ~4641+, 8104
                // 4656-4686), release ~4690, arrival ~4707.
                WalkMove { body: 8, dispatch: 4590, release: 4690, bank: &[8519, 8104] },
                // B7 @4590: holds (124,71) through ~4725, walks to her
                // speech_start 4740 boundary (arrival ≈4746).
                WalkMove { body: 7, dispatch: 4590, release: 4726, bank: &[] },
            ],
        }
    }
    /// philned — the W52 walk-defer land (target/w51-walk FINDINGS
    /// lever 1, the §3 philned rows + the w50-gate trace's nine
    /// collapses). τ=2 (the same measured golden 4.07px/t half-rate as
    /// jjfood: the c4@4635 ride covers 246 px in 60 ticks). Two DEFERRED
    /// windows carry the census's defers:
    ///   * c4@4635 — the golden holds the 4190/4182 head at the start
    ///     rec (72,88) and releases the (72,88)→(318,108) ride at 4670
    ///     (first ride lock t4670, arrival 4730 = the census pin; 2N=60),
    ///     where the frozen charge law teleports at the 4635 dispatch;
    ///     the phase-1 bank draws the census's in-window head art 4182
    ///     (the 0.996 lock at t4640). The pre-dispatch head rows
    ///     (4595–4625) sit at/below the play floor — not carryable by a
    ///     dispatch-keyed row.
    ///   * c1@4665 — the golden HOLDS Ned at (213,65) through the whole
    ///     probe window (the 1154 locks t4640–4730, the −20 px first
    ///     stride at t4745) while the port's op-3 (68,64) collapse is
    ///     +145 px off; the row gates the teleport (release 4740: the
    ///     hold pins him at the start rec through 4730, then the
    ///     (213,65)→(68,64) translation runs golden-side past the probe
    ///     horizon — the census's "release beyond the horizon" bracket
    ///     (4730, 4745] midpoint). Bank [1154] = the measured hold art.
    /// The other six collapses are KEEPERS: the census verdicts call
    /// their parks golden-exact (c4@4815/c5@5835/c5@6255 match,
    /// c1@6165/c4@6345/c1@6450 position-exact wrong-cel — the park-ART
    /// defect rides the talkcel lane, not the walk table), so each row's
    /// release pins the FROZEN collapse arithmetic exactly: release +
    /// 2N ≤ dispatch (the [`walk_instant`-equivalent] identity at the
    /// data layer; N from [`WalkJob::steps_between`] at speed 8):
    /// 4815: 4791+24=4815 ✓ · 5835: 5737+98=5835 ✓ (the op-15+op-3
    /// same-tick pair, both collapse; the golden release bracket
    /// [5735,5743] midpoint) · 6165: 6153+12=6165 ✓ · 6255: 6247+8=6255 ✓
    /// · 6345: 6341+4=6345 ✓ · 6450: 6440+10=6450 ✓. An untabled philned
    /// walk would spread (the tabled-profile rule) — every trace
    /// dispatch is tabled, so the frozen behavior survives verbatim.
    pub fn philned() -> WalkProfile {
        WalkProfile {
            timescale: 2,
            moves: &[
                // c4@4635: the deferred class — release 4670, arrival
                // 4730 (census §3: the ride tl 189→434 t4670–4730).
                WalkMove { body: 4, dispatch: 4635, release: 4670, bank: &[4182] },
                // c1@4665: THE HOLD — the port's +145 px teleport gated;
                // release 4740 (the −20 px stride lands the 4745 frame).
                WalkMove { body: 1, dispatch: 4665, release: 4740, bank: &[1154] },
                // c4@4815: collapse keeper (golden walk 4791–4815, parks
                // (220,76); match(family) from the 4820 frame).
                WalkMove { body: 4, dispatch: 4815, release: 4791, bank: &[] },
                // c5@5835: collapse keeper — the op-15 walk-in + the
                // same-tick op-3 pin both collapse (the golden rides
                // 5743→5840; the port parks at the dispatch, the
                // census's match(family-stand) from 5840).
                WalkMove { body: 5, dispatch: 5835, release: 5737, bank: &[] },
                // c1@6165: collapse keeper (parks (18,52); the golden
                // ride 6140–6170, release bracket ≤6153 at the collapse
                // edge).
                WalkMove { body: 1, dispatch: 6165, release: 6153, bank: &[] },
                // c5@6255: collapse keeper (parks (139,87); match from
                // the 6260 frame).
                WalkMove { body: 5, dispatch: 6255, release: 6247, bank: &[] },
                // c4@6345: collapse keeper (parks (241,81); the wrong-cel
                // residual is the park-art lever, talkcel lane).
                WalkMove { body: 4, dispatch: 6345, release: 6341, bank: &[] },
                // c1@6450: collapse keeper (parks (−17,74); the golden
                // 1237 flick at 6455 is the arrival stride).
                WalkMove { body: 1, dispatch: 6450, release: 6440, bank: &[] },
            ],
        }
    }

    /// The play-keyed profile TABLE (w59-geom §4.1's structural keying —
    /// an explicit [`PlayKey`] in the table lookup, never a filename
    /// substring at a call site; replaces the play_hhi `contains`
    /// blocks). Every play the table doesn't name keeps
    /// [`WalkProfile::frozen`] — byte-identical to the pre-keying
    /// default (the non-005 pins' identity proof,
    /// target/w60-blast/expected.md §3 guards + §6).
    pub fn for_play(play: PlayKey) -> WalkProfile {
        match play {
            PlayKey::Jjfood => WalkProfile::jjfood(),
            PlayKey::Philned => WalkProfile::philned(),
            PlayKey::Play005 => WalkProfile::play005(),
            PlayKey::Other => WalkProfile::frozen(),
            // The remaining corpus plays carry no walk data (bioclass/
            // demo walk paras collapse inside the charge anyway; hippie/
            // Brndead are outside the census). Explicit arms keep the
            // table exhaustive and each play's law greppable.
            PlayKey::Bioclass | PlayKey::Demo | PlayKey::Hippie | PlayKey::Brndead => {
                WalkProfile::frozen()
            }
        }
    }

    /// 005 — "The Adventures of 005" (the W59-GEOM RETRY entry,
    /// `recomp/target/w59-geom/FINDINGS.md` §4.1). The window the entry
    /// carries is (char 3 = Matt, ACTR body 13, dispatch 3360): start
    /// (−72,69) → (257,68), N=41 at the corpus 8px/step, arrival tick
    /// 3401 — the kit reference rows `collapse 3360 3 13 30 animate` +
    /// `collapse 3360 3 10 30 move_to` + `arm 3360 3 -72 69 257 68 41
    /// walk_to` + 41 steps (golden/macos9/sessions/user-corpus-captures/
    /// 005-lut/walk_trace.tsv; target/w60-blast/expected.md §1).
    ///
    /// The profile body stays FROZEN (τ=0, no [`WalkMove`]s), and that
    /// is the gate-proven shape, not a stub:
    /// 1. The kit window drains ONE STEP PER TICK (3361..3401
    ///    consecutive) — τ=2 pacing would land steps on 3361, 3363, …
    ///    and break the probe's step law
    ///    (recomp/tools/geom_probe.py `exp_t = 3361 + idx`).
    /// 2. The @3360 staged collapses (n=13 animate, n=10 move_to against
    ///    charge 30) fire through the FROZEN charge branch of the
    ///    dispatch-instant decision, which a non-frozen profile disables
    ///    (`is_frozen()` gate) — a tabled (3,3360) window would arm the
    ///    animate instead and add char-3 arm rows the probe forbids.
    /// 3. The w34 FIX-SPEC's "τ=2 profile + release data" tokens are
    ///    RETIRED for 005 on arithmetic: a tabled window with release R
    ///    must satisfy R + 2·13 ≤ 3360 (collapse the animate → R ≤ 3334)
    ///    while the arm's pre-advance skip = (3360 − R)/2 must be 0 to
    ///    keep the first step at x=−64 (→ R ≥ 3359) — an empty set. The
    ///    same single `release` field feeds both laws, so no tabled
    ///    encoding reproduces the kit bytes (w59-geom §1 flags the
    ///    FIX-SPEC definition as reconstructed — the file was purged;
    ///    the kit trace is the sole ground truth).
    ///
    /// NO BANK PIN (recipe §4.1): the walk cels ARE the Matt/Gus
    /// wrong-art class (the golden body never byte-locks a Win cel —
    /// the w35 hold-back's attribution, PROGRESS.md:1216-1224), and the
    /// bank ids lived in the purged FIX-SPEC — art-entangled, not
    /// landable. The bank gap stays open on the CloudMounter Mac-session
    /// reference (w59-geom §5.1).
    pub fn play005() -> WalkProfile {
        WalkProfile::frozen()
    }
}

/// The explicit corpus play key (w59-geom §4.1 step 1: the walk lane's
/// per-play data is keyed by an STRUCTURAL play identity in the table
/// lookup — never a filename substring match at a call site). Derived
/// from the parsed script's header tuple — fields 0/1/2 of the
/// `Header:` line (hwh-hhi::model::Header: version, total_length,
/// chunk_length) — which separates every corpus play on content alone:
/// bioclass `Header: 110 566 240 …`, demo `110 3047 237`, 005
/// `110 3080 237`, jjfood `100 3873 205`, hippie `100 2492 205`,
/// Brndead `100 3264 205`, philned `100 493 208` (the seven .hhi
/// headers verbatim). Anything else (a future capture, a re-export)
/// keys [`PlayKey::Other`] = the frozen default everywhere.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum PlayKey {
    Bioclass,
    Demo,
    /// "The Adventures of 005" — the w59-geom retry play. Its char 3 is
    /// MATT ("Double O 5", ACTR family 13 per the w34 cast decode,
    /// PROGRESS.md:1097-1099) — the cross-play slot bleed defect's
    /// victim (the slot-3 rows below are another play's Tiffanie).
    Play005,
    Jjfood,
    Hippie,
    Brndead,
    Philned,
    Other,
}

impl PlayKey {
    /// The structural derivation: the parsed header's first three
    /// fields (see the type doc for the per-play cites).
    pub fn from_header(version: i32, total_length: i32, chunk_length: i32) -> PlayKey {
        match (version, total_length, chunk_length) {
            (110, 566, 240) => PlayKey::Bioclass,
            (110, 3047, 237) => PlayKey::Demo,
            (110, 3080, 237) => PlayKey::Play005,
            (100, 3873, 205) => PlayKey::Jjfood,
            (100, 2492, 205) => PlayKey::Hippie,
            (100, 3264, 205) => PlayKey::Brndead,
            (100, 493, 208) => PlayKey::Philned,
            _ => PlayKey::Other,
        }
    }
}

/// Per-actor offstage entry anchor x — the VM group's default entry field
/// (+0x12; getter 1058:0500 reads it unconditionally for op-15 walks,
/// side=0), keyed (play, char). Corpus-frozen values (see the
/// module-header anchor law): unlisted slots yield `None` and the caller
/// keeps the staged position (engine behavior when the group field is
/// unset, cf. the 1058:046c @0481-0499 gate structure that returns early
/// without an entry point).
pub fn corpus_entry_x(play: PlayKey, char_id: i32) -> Option<i16> {
    // THE W60 WORSEN BRANCH (the recipe's step 4, now measured twice): the
    // engine-correct 005 override — (Play005, 3) => None, Matt walks from
    // his live script pin (−72,69) — is DELIBERATELY NOT SHIPPED at
    // runtime. The w60 A/B (target/w60-geomtrace; geom_probe INVALID +
    // mean 5.0950 → 5.0972): the arrival row 3411 heals to the exact
    // predicted floor (−1.5512, 3.8795 → 2.3283 = BlastTable's floor) but
    // the three mid-walk rows worsen +2.19 combined (3366/3381/3396) —
    // the w35 right-place-wrong-art signature: moving the Matt/Gus
    // WRONG-ART walk cels into view at the RIGHT positions costs more
    // than parking them offstage at the slot anchor. Measured twice (w35
    // +0.0159 with the τ=2 profile; w60 +0.0022 frozen) — the lane's
    // remaining mass is the ART half and the CloudMounter mount is the
    // only path (ruling packet: target/w60-blast/RULING.md). The PlayKey
    // structure + the kit-proven trace law stay landed; only the runtime
    // override is held. The slot table below is VERBATIM = the frozen
    // behavior for every play, byte-today by measurement.
    let _ = play;
    match char_id {
        10 => Some(442), // Lucille (jjfood): W52-corrected, offstage-RIGHT
        6 => Some(723),  // Chuck: pin 328 + 395; enters offstage-RIGHT
        3 => Some(734),  // Tiffanie: pin 339 + 395; enters offstage-RIGHT
        5 => Some(528),  // Charlotte (philned): pin 133 + 395; bbox ≈523-573
        _ => None,
    }
}

/// Per-actor staged rest spot (the VM thing +0x28 at the walk arm — the
/// anchor calculators' `base`): the corpus cast's offstage rest points,
/// keyed (play, char). Lucille's is measured (cast default, oracle
/// walk-in #1); the rest are the law's exact inverse, pin − (395, dy)
/// with the player view y −= dy. Unlisted slots yield `None` and the
/// caller keeps the actor's current position (the cast table is
/// per-actor VM data with no recovered loader; PROGRESS addendum
/// 2026-10-13). The 005 Matt row is HELD with corpus_entry_x's (the w60
/// worsen branch — that comment); the slot table verbatim is the frozen
/// behavior for every play.
pub fn corpus_staged_pos(play: PlayKey, char_id: i32) -> Option<(i16, i16)> {
    let _ = play;
    match char_id {
        10 => Some((-47, 22)),    // Lucille: measured cast default
        6 => Some((-67, 21)),     // Chuck: pin (328,16) − Δ(395,−5)
        3 => Some((-56, 34)),     // Tiffanie: pin (339,29) − Δ(395,−5)
        5 => Some((-262, 98)),    // Charlotte (philned): pin (133,48) − (395,−50)
        _ => None,
    }
}
#[cfg(test)]
mod tests {
    use super::*;

    /// Demo walk pair (WALK_CADENCE_0624.md cross-check): (237,54) →
    /// (115,50) at the thing-speed init 8 → dx=−122, dy=−4,
    /// dist=√14900≈122.0655 → N=15; the full per-step table with 16-bit
    /// C-trunc math. The SetSpeed writer law (1058:088b) doubles the
    /// divisor: the same pair at speed 16 → N=7.
    #[test]
    fn demo_pair_n15_full_table() {
        assert_eq!(WalkJob::steps_between(237, 54, 115, 50, DEFAULT_THING_SPEED), 15);
        assert_eq!(
            WalkJob::steps_between(237, 54, 115, 50, 16),
            7,
            "SetSpeed 16 halves the cadence (the doc's speed=16 row)"
        );
        let job = WalkJob::new(237, 54, 115, 50, 8);
        assert_eq!(job.n, 15);
        let expected = [
            (229, 54),
            (221, 54),
            (213, 54),
            (205, 53),
            (197, 53),
            (189, 53),
            (181, 53),
            (172, 52),
            (164, 52),
            (156, 52),
            (148, 52),
            (140, 51),
            (132, 51),
            (124, 51),
            (115, 50),
        ];
        assert_eq!(job.steps(), expected, "step table 1..=15, C-trunc");
        // Endpoint exactness: step N lands ON the target.
        assert_eq!(expected[14], (115, 50));
    }

    /// The 395-px walk-in pacing shape, staged on the Lucille anchor
    /// arithmetic (the walk TARGET law: staged (−47,22) + (395,−5) =
    /// the (348,17) pin): dist=√156050≈395.0316 → N=49 at speed 8; one
    /// step per tick to completion; step 49 lands on (348,17). (The W52
    /// correction moved her walk's START to the offstage-RIGHT entry
    /// 442 — the pacing shape here is the entry-independent N=49 law
    /// the Chuck/Tiffanie/Charlotte walk-ins still ride.)
    #[test]
    fn jjfood_walk_in_n49_steps_to_completion() {
        let mut job = WalkJob::new(-47, 22, 348, 17, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(24), (146, 20), "mid-walk C-trunc spot");
        let mut landed = Vec::new();
        while let Some(p) = job.step() {
            landed.push(p);
        }
        assert_eq!(landed.len(), 49, "i = 1..=N inclusive");
        assert_eq!(landed[0], (-39, 22), "first step: −47 + 395/49");
        assert_eq!(*landed.last().unwrap(), (348, 17), "endpoint exact");
        assert!(job.done());
        assert_eq!(job.step(), None, "post-completion steps are None");
    }

    /// The truncation is toward zero (x86 idiv), not floor: a 1px move
    /// over N steps holds the start coordinate until the final step from
    /// BOTH directions.
    #[test]
    fn truncation_is_toward_zero_not_floor() {
        let down = WalkJob::new(10, 10, 10, 11, 8); // dist 1 < speed → N=0
        assert_eq!(down.n, 0);
        // Force a sub-speed-per-step drift: 3px over 15 steps at speed 8
        // → dist 3 → N=0 too, so build the case directly through
        // position(): dy=1 with n=3 rounds 1/3 → 0 (toward zero).
        let mut job = WalkJob::new(0, 0, 0, 1, 1);
        job.n = 3; // what the law would derive at dist≈3, speed 1
        assert_eq!(job.position(1), (0, 0), "1/3 truncates to 0");
        assert_eq!(job.position(2), (0, 0), "2/3 truncates to 0");
        assert_eq!(job.position(3), (0, 1), "3/3 exact");
        let mut job = WalkJob::new(0, 1, 0, 0, 1);
        job.n = 3;
        assert_eq!(job.position(1), (0, 1), "−1/3 truncates to 0 (not −1)");
        assert_eq!(job.position(2), (0, 1), "−2/3 truncates to 0 (not −1)");
        assert_eq!(job.position(3), (0, 0), "−3/3 exact");
    }

    #[test]
    fn zero_length_and_bad_speed_complete_without_steps() {
        let mut still = WalkJob::new(5, 6, 5, 6, 8);
        assert_eq!(still.n, 0);
        assert_eq!(still.step(), None, "n == 0: completion, no movement");
        assert!(still.done());
        let mut bad = WalkJob::new(0, 0, 300, 40, 0);
        assert_eq!(bad.n, 0, "speed ≤ 0 is defensive: no steps");
        assert_eq!(bad.step(), None);
    }

    /// N derivation cross-checks: bioclass 88px move Δ(−88,4) →
    /// dist √7760 ≈ 88.09 → N=11 (WALK_CADENCE_0624.md); jjfood
    /// walk-OUT (348,17)→(−45,35) → dist √(393²+18²) ≈ 393.4 → N=49.
    #[test]
    fn cadence_matches_corpus_walks() {
        assert_eq!(WalkJob::steps_between(139, 32, 51, 36, 8), 11);
        assert_eq!(WalkJob::steps_between(348, 17, -45, 35, 8), 49);
    }

    #[test]
    fn op_list_runs_one_record_per_tick_with_cel_bias() {
        let mut list = OpList::new(
            vec![
                OpRecord { tag: 0, param: 1 },
                OpRecord { tag: 3, param: 30 },
                OpRecord { tag: 4, param: 0 },
                OpRecord { tag: 0, param: 2 },
                OpRecord { tag: 1, param: 7 },
            ],
            true,
        );
        assert_eq!(list.cursor(), 0);
        assert_eq!(list.tick(), Some(OpEffect::SetCel(251)), "1 + 250 block bias");
        assert_eq!(list.cursor(), 1);
        assert_eq!(list.tick(), Some(OpEffect::Wait(30)), "prop3 pacing record");
        assert_eq!(list.tick(), Some(OpEffect::StopWalk));
        assert_eq!(list.tick(), Some(OpEffect::SetCel(252)), "2 + 250");
        assert_eq!(list.tick(), Some(OpEffect::Api30(7)));
        assert_eq!(list.tick(), None, "cursor past end: completion");
        assert_eq!(list.tick(), None);
    }

    #[test]
    fn op_list_unbiased_cel_and_halt() {
        let mut list = OpList::new(
            vec![
                OpRecord { tag: 0, param: 4 },
                OpRecord { tag: 2, param: 0 },
                OpRecord { tag: 1, param: 9 },
            ],
            false,
        );
        assert_eq!(list.tick(), Some(OpEffect::SetCel(4)), "no selector: no bias");
        assert_eq!(list.tick(), Some(OpEffect::Halt));
        assert!(list.halted());
        assert_eq!(list.tick(), None, "HALT stops the run for good");
    }

    /// The op-15 walk-anchor law, keyed (play, char) since w59-geom §4.1:
    /// target = staged + (dx, dy) (player view: y −= dy), start = the
    /// per-actor entry anchor (`corpus_entry_x`), N = trunc(|Δ|/8) = 49
    /// for the 395 trio. Direction flips with the entry side: the
    /// W52-corrected quartet (Lucille 442 per the w51-walk census) all
    /// walk LEFT from offstage-RIGHT.
    #[test]
    fn op15_entry_anchor_law_walk_ins() {
        // Walk-in #1, Lucille (slot 10, jjfood): staged (−47,22), pin
        // (348,17). W52: the golden enters offstage-RIGHT at 442 walking
        // LEFT — the census parks her (348,17) by 1551 after a ~45-tick
        // ride, falsifying the old −47/N=49 shape (target/w51-walk
        // FINDINGS lever 3).
        assert_eq!(corpus_entry_x(PlayKey::Jjfood, 10), Some(442));
        let mut job = WalkJob::new(442, 22, -47 + 395, 22 - 5, 8);
        assert_eq!(job.n, 11, "|Δ|=√(94²+5²)≈94.13 → N=11 at speed 8");
        assert_eq!(job.step(), Some((434, 22)), "LEFTWARD first step");
        assert_eq!(job.step(), Some((425, 22)), "Δx·2=−188/11 truncs to −17");
        assert_eq!(job.position(11), (348, 17), "lands on the pin");
        // Walk-in #2, Chuck (slot 6): staged (−67,21), pin (328,16).
        assert_eq!(corpus_entry_x(PlayKey::Jjfood, 6), Some(723));
        let mut job = WalkJob::new(723, 21, -67 + 395, 21 - 5, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.step(), Some((715, 21)), "LEFTWARD first step");
        assert_eq!(job.step(), Some((707, 21)), "Δy·2=−10/49 still 0");
        assert_eq!(job.position(24), (530, 19), "mid-walk C-trunc");
        while job.step().is_some() {}
        assert_eq!(job.step(), None);
        // Walk-in #3, Tiffanie (slot 3): staged (−56,34), pin (339,29).
        assert_eq!(corpus_entry_x(PlayKey::Jjfood, 3), Some(734));
        let job = WalkJob::new(734, 34, -56 + 395, 34 - 5, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(1), (726, 34));
        assert_eq!(job.position(49), (339, 29), "lands on the pin");
        // Charlotte (philned, slot 5): staged (−262,98), pin (133,48),
        // dy=50 → dist=√(395²+50²)≈398.3 → N=49.
        assert_eq!(corpus_entry_x(PlayKey::Philned, 5), Some(528));
        let job = WalkJob::new(528, 98, -262 + 395, 98 - 50, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.position(49), (133, 48));
        // Unlisted slots keep the actor's current position.
        assert_eq!(corpus_entry_x(PlayKey::Jjfood, 1), None);
        assert_eq!(corpus_entry_x(PlayKey::Jjfood, 8), None);
        // Staged rest spots (the anchor calculators' base): measured
        // Lucille; pin − Δ for the derived trio.
        assert_eq!(corpus_staged_pos(PlayKey::Jjfood, 10), Some((-47, 22)));
        assert_eq!(corpus_staged_pos(PlayKey::Jjfood, 6), Some((-67, 21)));
        assert_eq!(corpus_staged_pos(PlayKey::Jjfood, 3), Some((-56, 34)));
        assert_eq!(corpus_staged_pos(PlayKey::Philned, 5), Some((-262, 98)));
        assert_eq!(corpus_staged_pos(PlayKey::Jjfood, 1), None);
    }

    /// THE 005 PLAY-KEYED TABLE (w59-geom §4.1 + §4.5): the (Play005, 3)
    /// override was A/B'd in w60 and HELD (the worsen branch — the
    /// right-place-wrong-art signature measured twice; see
    /// corpus_entry_x's comment): the slot table applies to EVERY play
    /// verbatim (Tiffanie's 734 included), which is the frozen behavior
    /// byte-today. The kit-proven trace law (the (3,3360) window, N=41)
    /// stays asserted in the profile test below.
    #[test]
    fn play_keyed_anchor_table_is_verbatim_for_every_play() {
        // 005's unlisted slots are unaffected by the play key.
        assert_eq!(corpus_entry_x(PlayKey::Play005, 1), None);
        assert_eq!(corpus_staged_pos(PlayKey::Play005, 1), None);
        // Every play — 005 INCLUDED (the w60 worsen branch) — keeps the
        // slot table verbatim.
        for play in [
            PlayKey::Bioclass,
            PlayKey::Demo,
            PlayKey::Play005,
            PlayKey::Jjfood,
            PlayKey::Hippie,
            PlayKey::Brndead,
            PlayKey::Philned,
            PlayKey::Other,
        ] {
            assert_eq!(
                corpus_entry_x(play, 3),
                Some(734),
                "{play:?}: slot 3 keeps the corpus anchor"
            );
            assert_eq!(
                corpus_staged_pos(play, 3),
                Some((-56, 34)),
                "{play:?}: slot 3 keeps the corpus staged spot"
            );
            assert_eq!(corpus_entry_x(play, 10), Some(442));
            assert_eq!(corpus_entry_x(play, 6), Some(723));
            assert_eq!(corpus_entry_x(play, 5), Some(528));
            assert_eq!(corpus_staged_pos(play, 10), Some((-47, 22)));
            assert_eq!(corpus_staged_pos(play, 6), Some((-67, 21)));
            assert_eq!(corpus_staged_pos(play, 5), Some((-262, 98)));
        }
    }


    /// The PlayKey derivation: the seven corpus headers (the `Header:`
    /// lines' fields 0/1/2, cited in the PlayKey doc) separate every
    /// play on content alone; anything else lands on Other.
    #[test]
    fn play_key_from_header_separates_the_corpus() {
        assert_eq!(PlayKey::from_header(110, 566, 240), PlayKey::Bioclass);
        assert_eq!(PlayKey::from_header(110, 3047, 237), PlayKey::Demo);
        assert_eq!(PlayKey::from_header(110, 3080, 237), PlayKey::Play005);
        assert_eq!(PlayKey::from_header(100, 3873, 205), PlayKey::Jjfood);
        assert_eq!(PlayKey::from_header(100, 2492, 205), PlayKey::Hippie);
        assert_eq!(PlayKey::from_header(100, 3264, 205), PlayKey::Brndead);
        assert_eq!(PlayKey::from_header(100, 493, 208), PlayKey::Philned);
        assert_eq!(PlayKey::from_header(110, 3080, 999), PlayKey::Other);
        assert_eq!(PlayKey::from_header(100, 1, 1), PlayKey::Other);
    }

    /// THE 005 KIT WINDOW (w59-geom §2 + §4.2's trace gate, as unit law):
    /// the profile entry stays FROZEN (the gate-proven shape — see the
    /// [`WalkProfile::play005`] doc for the τ=2/release retirement
    /// arithmetic), and the frozen charge law reproduces the kit's three
    /// @3360 rows: `collapse 3360 3 13 30 animate`, `collapse 3360 3 10
    /// 30 move_to`, `arm 3360 3 -72 69 257 68 41 walk_to`
    /// (golden/macos9/sessions/user-corpus-captures/005-lut/
    /// walk_trace.tsv). Matt's live position at the dispatch is (−58,84)
    /// (the 2775 shot placement — gd-w58-005 events.jsonl `place slot 3
    /// at scene (−58,84)`), the op-15 delta is (−90,54) and the op-3
    /// pins are (−72,69) then (257,68) (gd-w58-005 events.jsonl @3360).
    #[test]
    fn play005_profile_is_frozen_with_kit_window_law() {
        let p5 = WalkProfile::for_play(PlayKey::Play005);
        assert!(p5.is_frozen(), "the 005 entry carries the frozen engine");
        assert_eq!(p5.timescale, 0, "kit pacing: one step per tick");
        assert!(p5.moves.is_empty(), "no tabled window (see play005 doc)");
        // Same profile for the profileless plays.
        assert!(WalkProfile::for_play(PlayKey::Other).is_frozen());
        assert!(WalkProfile::for_play(PlayKey::Bioclass).is_frozen());
        // The named tables keep their rows.
        assert!(!WalkProfile::for_play(PlayKey::Jjfood).is_frozen());
        assert!(!WalkProfile::for_play(PlayKey::Philned).is_frozen());

        let n = |from: (i16, i16), to: (i16, i16)| {
            WalkJob::steps_between(from.0, from.1, to.0, to.1, DEFAULT_THING_SPEED)
        };
        // op-15 animate: live (−58,84) + (−90,−54) → (−148,30):
        // dist=√(90²+54²)≈104.96 → n=13 ≤ charge 30 → the kit's
        // `collapse 3360 3 13 30 animate`.
        assert_eq!(n((-58, 84), (-148, 30)), 13, "animate collapse n");
        // op-3 #1: (−148,30) → (−72,69): dist=√(76²+39²)≈85.42 → n=10
        // ≤ 30 → the kit's `collapse 3360 3 10 30 move_to`.
        assert_eq!(n((-148, 30), (-72, 69)), 10, "move_to #1 collapse n");
        // op-3 #2: (−72,69) → (257,68): dist=√(329²+1²)≈329.00 → n=41
        // > 30 → SPREADS — the kit's `arm … 41 walk_to`.
        assert_eq!(n((-72, 69), (257, 68)), 41, "walk_to arm N");
    }

    /// THE 005 N=41 GEOMETRY CASE (w59-geom §2: "41 × 8px", arrival
    /// (257,68) at tick 3401): the walk_to job from the script pin —
    /// step i is x = −72+8·i for i ≤ 40 (329 = 41·8+1: each stride
    /// truncates to a clean 8px), and step 41 lands EXACTLY on (257,68)
    /// at y=68. These are the 41 step rows the trace gate byte-checks
    /// (recomp/tools/geom_probe.py step law).
    #[test]
    fn play005_matt_walk_to_n41_steps() {
        let mut job = WalkJob::new(-72, 69, 257, 68, 8);
        assert_eq!(job.n, 41, "√(329²+1²)/8 = 41.13 → N=41 at speed 8");
        assert_eq!(job.step(), Some((-64, 69)), "first step: −72+329/41 → −64");
        for i in 2..=40 {
            let x = -72 + 8 * i;
            assert_eq!(job.step(), Some((x, 69)), "step {i}: clean 8px stride");
        }
        assert_eq!(job.step(), Some((257, 68)), "arrival row: exact pin, y drops");
        assert!(job.done());
        assert_eq!(job.step(), None);
    }

    /// The W52 philned table (target/w51-walk FINDINGS lever 1): two
    /// DEFERRED windows carry the census's defers; the six keepers pin
    /// the frozen collapse arithmetic at the data layer — release +
    /// 2N ≤ dispatch (the walk_instant tabled-window identity, N =
    /// [`WalkJob::steps_between`] at the corpus speed 8), edge-exact on
    /// every traced n, so the keeper parks stay byte-identical.
    #[test]
    fn walk_profile_philned_defers_and_keepers() {
        let ph = WalkProfile::philned();
        assert!(!ph.is_frozen());
        assert_eq!(ph.timescale, 2, "τ_walk = 2: the same measured half-rate");
        assert_eq!(ph.moves.len(), 8, "all nine trace collapses (5835 pairs on one key)");
        // Every w50-gate philned collapse, keyed (body, dispatch).
        for (body, dispatch) in [
            (4u32, 4635u64),
            (1, 4665),
            (4, 4815),
            (5, 5835),
            (1, 6165),
            (5, 6255),
            (4, 6345),
            (1, 6450),
        ] {
            assert!(
                ph.move_for(body, dispatch).is_some(),
                "window ({body}, {dispatch}) tabled"
            );
        }
        // The deferred class (release > dispatch).
        let c4 = ph.move_for(4, 4635).unwrap();
        assert_eq!(c4.release, 4670, "first ride lock t4670; 4670+2·30=4730 arrival");
        assert_eq!(c4.bank, &[4182], "the in-window head art (the 0.996 lock at 4640)");
        let c1 = ph.move_for(1, 4665).unwrap();
        assert_eq!(c1.release, 4740, "THE HOLD: (213,65) through 4730, −20px by 4745");
        assert_eq!(c1.bank, &[1154], "the measured hold art");
        // The keepers: release + 2N ≤ dispatch with the traced N — the
        // frozen collapse survives verbatim (n values are the w50-gate
        // trace's, reproduced here from the endpoints).
        let n = |from: (i16, i16), to: (i16, i16)| {
            WalkJob::steps_between(from.0, from.1, to.0, to.1, DEFAULT_THING_SPEED)
        };
        let keepers = [
            ((318, 108), (220, 76), 4u32, 4815u64, 12i16),
            ((133, 48), (139, 87), 5, 6255, 4),
            ((220, 76), (241, 81), 4, 6345, 2),
            ((18, 52), (-17, 74), 1, 6450, 5),
            ((68, 64), (18, 52), 1, 6165, 6),
        ];
        for (from, to, body, dispatch, traced_n) in keepers {
            let m = ph.move_for(body, dispatch).unwrap();
            assert_eq!(n(from, to), traced_n, "traced n for ({body}, {dispatch})");
            assert!(
                m.release.saturating_add(2 * traced_n.max(0) as u64) <= dispatch,
                "keeper ({body}, {dispatch}) still collapses"
            );
        }
        // The 5835 pair: the op-15's N=49 is the binding edge.
        let m5 = ph.move_for(5, 5835).unwrap();
        assert_eq!(n((528, 98), (133, 48)), 49, "the entry-anchored walk-in N");
        assert!(m5.release + 2 * 49 <= 5835, "the op-15 collapse survives at N=49");
    }

    /// Walk-out B stays a from-current-pos walk (op-3 MoveTo, the
    /// 10a8:0556 visible branch @057f-058b): Lucille (348,17) → (−45,35),
    /// N=49, leftward — the driver's op-3 path needs no entry anchor.
    #[test]
    fn op3_walk_out_keeps_from_current_pos() {
        let mut job = WalkJob::new(348, 17, -45, 35, 8);
        assert_eq!(job.n, 49);
        assert_eq!(job.step(), Some((340, 17)), "leftward, y step <1");
    }

    /// The v2 data layer (v2-spec §1): the frozen default carries no
    /// table and τ=0; jjfood carries τ=2 and all ten measured windows,
    /// keyed (body, dispatch tick).
    #[test]
    fn walk_profile_frozen_default_and_jjfood_table() {
        let frozen = WalkProfile::frozen();
        assert!(frozen.is_frozen());
        assert_eq!(frozen.timescale, 0);
        assert!(frozen.moves.is_empty());
        assert_eq!(frozen.move_for(8, 4590), None, "frozen: no windows");

        let jj = WalkProfile::jjfood();
        assert!(!jj.is_frozen());
        assert_eq!(jj.timescale, 2, "τ_walk = 2: the golden 4.07px/t half-rate");
        assert_eq!(jj.moves.len(), 10, "all ten golden moves tabled");
        // Every dispatch tick of the chargecensus §1 table, keyed by body.
        for (body, dispatch) in [
            (7u32, 0u64),
            (8, 675),
            (10, 1515),
            (10, 2280),
            (6, 2685),
            (6, 3675),
            (3, 3810),
            (3, 4590),
            (8, 4590),
            (7, 4590),
        ] {
            assert!(
                jj.move_for(body, dispatch).is_some(),
                "window ({body}, {dispatch}) tabled"
            );
        }
        assert_eq!(jj.move_for(8, 676), None, "non-dispatch ticks are untabled");
        assert_eq!(jj.move_for(9, 4590), None, "unmeasured bodies are untabled");
    }

    /// The §1 measured banks ride the table verbatim (celcensus3 census
    /// ids): JJ's 4590 window is window-EXCLUSIVE {8519, 8104}; the
    /// frame-poor Billie windows carry NO bank (the family law renders);
    /// Chuck's ids split per window (entrance 6537 vs walk-to 6304);
    /// Tiffanie's 4590 start-rec frames keep the weak-lock ids (spec
    /// risk 4).
    #[test]
    fn walk_profile_banks_are_the_measured_census_ids() {
        let jj = WalkProfile::jjfood();
        let m = |body: u32, dispatch: u64| jj.move_for(body, dispatch).unwrap();
        assert_eq!(m(8, 4590).bank, &[8519, 8104]);
        assert_eq!(m(8, 4590).release, 4690, "the ~4690 release pin");
        assert_eq!(m(7, 4590).bank, &[], "Billie frame-poor: no bank");
        assert_eq!(m(7, 4590).release, 4726);
        assert_eq!(m(7, 0).bank, &[]);
        assert_eq!(m(8, 675).bank, &[], "JJ@675 walks pre-dispatch: no bank");
        assert_eq!(m(6, 2685).bank, &[6537]);
        assert_eq!(m(6, 3675).bank, &[6304]);
        assert_eq!(m(10, 1515).bank, &[10130]);
        assert_eq!(m(10, 2280).bank, &[10330, 10304]);
        assert_eq!(m(3, 3810).bank, &[3500]);
        assert_eq!(m(3, 4590).bank, &[3135, 3144, 3154]);
        assert_eq!(m(3, 4590).release, 4616);
        // No synthesized {+510, +104, +526} triple anywhere (the v1
        // regression is dead as data too — celcensus3 §1 negative).
        for mv in jj.moves {
            for cel in mv.bank {
                assert_ne!(cel % 1000, 510);
                assert_ne!(cel % 1000, 526);
            }
        }
    }
}
