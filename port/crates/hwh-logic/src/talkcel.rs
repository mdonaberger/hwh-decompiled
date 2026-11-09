//! THE TALKCEL LANE (W43 talk-cel + W50 delivery-fam + SPEC B fam arms +
//! W47 fox-eye) — migrated law-for-law from the VM-verified recomp at
//! `git show 3d326120` (`recomp/crates/hwh-host/src/talkcel.rs`,
//! `talkcel/{facing_data,delivery_data}.rs`, and the two consumers in
//! `hwh-host/src/player.rs`: [`select_actor_art`] :524-703 (the family
//! chain's delivery > record-fam tiers + the W43 twin) and the mouth-strip
//! draw :2272-2282 (the band-B fam override) + :2326-2360 (the fox-eye)).
//!
//! ## The W43 facing record (the census facing-data carry)
//!
//! Law (w42-talkcel SPEC §1, census-cited): while an actor SPEAKS, the
//! golden draws the same stand-art grammar as idle — `Im08{body}{fam}
//! {2|4}` or its `+50` mirrored twin — with the twin selected by the
//! FACING RECORD state (the K probe of w41-api §3.2, the same probe that
//! picks the mouth decade 30↔80; body twin == mouth mirror flag on
//! 355/355 joint-lock rows), never by `speaking` itself. The record is
//! the census bar-row `mirror` series per play/body (ncc >= 0.90 AND
//! match24 >= 0.95 — the G1 gate, the same join as the mouth streams;
//! recomp `facing_data.rs`, GENERATED — do not hand-edit without the
//! census). The record holds between events (piecewise-constant, the
//! class-cache convention); the PRE-FIRST-EVENT state is false (walk-in
//! facing = the authored base side, facing/REPORT.md — a stream MAY open
//! on a True event, philned Phil @1055).
//!
//! The recomp stages the record per actor at play open (`stage_all`)
//! and advances it tick-by-tick (`advance`, play_hhi.rs:3078 "after the
//! step INTO the tick and before the render that shows it"). Port
//! adaptation (evidence-cited, the MOUTH-DRAIN prefix-idempotence
//! argument): the port's snapshot surface reads the SAME piecewise-
//! constant series per draw — [`TalkCelProfile::facing_record_at`] is
//! the last event at or before the tick, default false — so every
//! rendered tick reads exactly the state the recomp's pump would hold
//! there, and restage persistence is structural (the series keys on
//! (play, body, tick), not on actor identity).
//!
//! ## The SPEC B fam arms (the op-4 k+1 TALK-FAM override)
//!
//! While the record fam arm is armed, the BODY-art fam timeline = the
//! op-4 `k+1` mood record ([`crate::state::ActorState::mouth_fam`])
//! re-read per draw — the static slot/db commits are the SILENT-park
//! fallback only; the golden fam timeline moves through the speech
//! spans (w41-lawfit §4). Arms are per play/body
//! ([`TalkCelProfile::fam_arms`]): `talking_from` gates the SPEAKING
//! leg, `silent_from` the SILENT leg, both through capture end;
//! `u64::MAX` = never. The FRAME law is untouched (the fired commit's
//! frame pin — the recomp `a.op_frame.unwrap_or(2)`, which pairs into
//! the port's [`crate::state::ActorState::talk_commit`] — else the
//! frozen 2/52). jjfood: the landed talking-gated shape (0, MAX) per
//! body, no silent arm. philned body 1 (0, 5535): speaking full-window
//! (the pre-census fam GO, w49-specb verdict.3) with the silent arm at
//! the record's 2→12 flip (the W53 span census — 16 improving rows
//! 5600–5825). philned body 4 (5145, 5145): BOTH legs at the record's
//! 3→43 flip (the span census GO — golden 4302 silent AND speaking
//! rows alike; the w49-specb mid-play NO-GO was the twin, CONDITION A
//! (4890,false)). philned body 5 (5835, 5835): the finale span (the
//! arm is inert there — the fox carries no op-4).
//!
//! ## The W50 delivery fam-band (band-B + the W53 lead + the W55 pin)
//!
//! The delivery fam-band timeline ([`DeliveryFamStream`], recomp
//! `delivery_data.rs` — hand-carried with the documented cite): a
//! piecewise-constant `(fam, frame)` band over the delivery window,
//! consumed read-side/stateless by BOTH band sites — the body art (a
//! family tier between the record fam and the slot commits, NOT
//! talking-gated: the golden flips pre-speech — that is the whole
//! defect) and the mouth-strip draw (the fam override, so the 4488
//! `face 3 2` op write is never fought). Coverage ENDS at the release
//! row ([`TalkCelProfile::delivery_fam_at`], verbatim): the terminal
//! row is the RELEASE — its tick ends the window and its payload
//! restates the frozen path's pixels (the byte-safety proof, w50-bandb
//! SPEC §2 — the band's 3101 ≡ 3102 identity; the strip must fall back
//! so the tail keeps its feed). `None` before the window, at/after the
//! release, and for every uncovered body/play.
//!
//! ## SCOPING (the hard byte gates)
//!
//! Every law path keys on per-body record data wired only for the
//! census plays ([`profile_for`], the WalkProfile/mouth filename
//! convention). Plays without a profile (demo/005/bioclass/theater-idle)
//! never see a record, an arm, or a delivery band — the landed laws run
//! verbatim, byte-identical. The recomp's DEMO profile (the W48
//! presence-art `cel_states` timeline + the `actn_gate` speech gate)
//! and the W53 exit rides are separate lanes the port does not carry —
//! named for the lane that owns them, structurally inert here.

/// One generated record event: `(tick, mirrored)` — state changes only;
/// the record holds between events (piecewise-constant, the class-cache
/// convention). Sorted by tick per body (the recomp `facing_data.rs`
/// GENERATED shape).
pub type FacingEvT = (u64, bool);

/// One census body's facing record: the sorted state-change slice.
#[derive(Debug)]
pub struct FacingStream {
    pub body: u32,
    pub evs: &'static [FacingEvT],
}

/// One band-B delivery fam-band event: `(tick, fam, frame)`. The record
/// holds between events; the TERMINAL row is the release (its tick ends
/// the window — see [`TalkCelProfile::delivery_fam_at`]).
pub type DeliveryFamEvT = (u64, u32, u32);

/// The band-B delivery fam-band timeline (w50-bandb SPEC §2, Fix A
/// option A: the dedicated static table; plus the W53 philned lead and
/// the W55 JJ fam-pin timeline, which ride the same shape).
#[derive(Debug)]
pub struct DeliveryFamStream {
    pub body: u32,
    pub evs: &'static [DeliveryFamEvT],
}

/// One body's record-fam arm windows (SPEC B Lane 2; W53 span extension).
/// `talking_from` gates the SPEAKING record-fam consumption, `silent_from`
/// the SILENT consumption — both through capture end. `u64::MAX` = never.
#[derive(Debug)]
pub struct FamArm {
    pub body: u32,
    pub talking_from: u64,
    pub silent_from: u64,
}

/// Per-play talk-cel law (the recomp [`TalkCelProfile`] minus its demo
/// `cel_states`/`actn_gate` fields — the demo-pres lane the port does
/// not carry; the census profiles carry both empty there anyway).
#[derive(Debug)]
pub struct TalkCelProfile {
    /// The W43 census facing records (the twin probe's data).
    pub streams: &'static [FacingStream],
    /// The per-body record-fam arm windows (see [`FamArm`]).
    pub fam_arms: &'static [FamArm],
    /// The W50 delivery fam-band timelines (every play but the census
    /// rosters empty).
    pub delivery: &'static [DeliveryFamStream],
}

/// jjfood — the w40 census facing records (bodies 3/6/7/8/10), the W50
/// band-B delivery fam-band timeline (body 3's delivery window) and the
/// W55 JJ fam-pin timeline (body 8, target/w54-jjfam).
pub static JJFOOD_PROFILE: TalkCelProfile = TalkCelProfile {
    streams: JJFOOD_FACING,
    fam_arms: &[
        FamArm { body: 3, talking_from: 0, silent_from: u64::MAX },
        FamArm { body: 6, talking_from: 0, silent_from: u64::MAX },
        FamArm { body: 7, talking_from: 0, silent_from: u64::MAX },
        FamArm { body: 8, talking_from: 0, silent_from: u64::MAX },
        FamArm { body: 10, talking_from: 0, silent_from: u64::MAX },
    ],
    delivery: JJFOOD_DELIVERY,
};

/// philned — the w40 census facing records (bodies 1/4) plus the
/// w45-foxmouth body-5 extension (the fox: M from his first census row
/// t5840, the U flip at t6515). SPEC B (w50-foxspecb): the record fam
/// arms here — `talking` rows play-wide (the w46 finale census: golden
/// base == record fam on every speaking row it measured) and silent rows
/// per the censused spans. The golden's 8-row 5030–5145 lead rides the
/// delivery tier ([`PHILNED_DELIVERY`], CONDITION B), not the record arm.
pub static PHILNED_PROFILE: TalkCelProfile = TalkCelProfile {
    streams: PHILNED_FACING,
    fam_arms: &[
        // Ned: the speaking arm is pre-census fam-verified full-window
        // (w49-specb verdict.3); the silent arm re-keys to the record's
        // 2→12 flip @5535 (w52-span: 16 improving rows 5600–5825, 0
        // worsening; golden 12M — the tail twin is M, never U).
        FamArm { body: 1, talking_from: 0, silent_from: 5535 },
        // Phil: the span census GO (w52-span FINDINGS §3) — golden 4302
        // through the uncensused middle; the arm consumes the record's
        // 3→43 from 5145. Mid-play rows before 5145 keep the frozen
        // path (the park variants are the w52 park-art lane, mass-free).
        FamArm { body: 4, talking_from: 5145, silent_from: 5145 },
        // Fox: the finale span (the arm is inert — no op-4).
        FamArm { body: 5, talking_from: 5835, silent_from: 5835 },
    ],
    delivery: PHILNED_DELIVERY,
};

/// THE W43 CENSUS FACING RECORDS, jjfood (the recomp `facing_data::
/// JJFOOD`, GENERATED — the G1-gated bar-row `mirror` series; do not
/// hand-edit without the census).
static JJFOOD_FACING: &[FacingStream] = &[
    // 22 bar rows.
    FacingStream { body: 3, evs: &[(3876, false)] },
    // 49 bar rows.
    FacingStream { body: 6, evs: &[(2736, false)] },
    // 246 bar rows.
    FacingStream { body: 7, evs: &[(336, false)] },
    // 117 bar rows.
    FacingStream {
        body: 8,
        evs: &[
            (681, false),
            (1566, true),
            (2211, false),
            (3036, true),
            (3876, false),
            (4071, true),
            (4971, false),
        ],
    },
    // 230 bar rows.
    FacingStream {
        body: 10,
        evs: &[(1566, false), (2406, true)],
    },
];

/// THE W43 CENSUS FACING RECORDS, philned (the recomp `facing_data::
/// PHILNED` + the SPEC-B finale rows (b1 6165 / b4 6345) + the W53 span
/// rows (b4 4890 / b1 5160+5315); body 5 appended by the w45-foxmouth
/// census. GENERATED — do not hand-edit without the census.)
static PHILNED_FACING: &[FacingStream] = &[
    // 202 bar rows.
    FacingStream {
        body: 1,
        evs: &[
            (155, false),
            (1055, true),
            (1940, false),
            (2960, true),
            // W53 span census (target/w52-span FINDINGS §0a/§4): golden U
            // through his line-29 head (5165–5300, 1101) while the record
            // mir says M (T @5160) — the (5160,false)-class.
            (5160, false),
            // The flip-back bounds the U window to the golden-U rows:
            // 5315–5465 is the match-class variant cycle (port 1154 ==
            // golden 1154; no U/M evidence) and 5480+ is golden-M (13M
            // tail → the 12M tail).
            (5315, true),
            // census f421 t6170 12U:1202@0.738 (his line-32 speech start;
            // U through capture end — w46 §2.2).
            (6165, false),
        ],
    },
    // 52 bar rows.
    FacingStream {
        body: 4,
        evs: &[
            (1055, true),
            // W53 span census: golden U through his line-28 speech
            // (4895–5145 41U/4101) AND his line-30 speech (5595–5730) —
            // the record mir says M on both; CONDITION A (the twin must
            // move to U first — plan-A drew 4352 against golden 4302).
            // Golden stays U, silent and speaking alike, to the landed
            // (6345,false) row — no flip-back in between.
            (4890, false),
            // census f433 t6350 44U:4401@0.580 (line-34 speech; U holds
            // through line 36 — w46 §2.2/§4).
            (6345, false),
        ],
    },
    // 116 bar rows (the w45-foxmouth census).
    FacingStream {
        body: 5,
        evs: &[
            // census f399 M 5188@0.994.
            (5840, true),
            // census f444 U 5135@0.981.
            (6515, false),
        ],
    },
];

/// THE W50 BAND-B DELIVERY FAM-BAND TIMELINES, jjfood (the recomp
/// `delivery_data::JJFOOD` — hand-carried with the documented cite;
/// DO NOT hand-edit without re-reading the spec §2/§6). Source:
/// target/w47-bandb/cels.json (the census body-3 band locks: golden
/// 3304 @ (435,61) through the delivery window) + the W55 JJ fam-pin
/// timeline (body 8, target/w54-jjfam FINDINGS §4 + spec_rows.json).
/// Coverage ends at each stream's terminal row so the tails run the
/// frozen path byte-exact (the terminal-row cites below).
static JJFOOD_DELIVERY: &[DeliveryFamStream] = &[
    DeliveryFamStream {
        body: 3,
        evs: &[
            // The delivery band 3304: holds to the release row. First
            // census frame showing the state (no manifest tick inside the
            // (4326,4341] flip interval — nothing left uncollected).
            (4341, 3, 4),
            // The release = her walk tick (`pose 3 8` @4590, `walk_cel
            // 3135` @4591). Coverage ends here for BOTH consumers; the
            // payload restates the frozen-path pixels.
            (4590, 1, 1),
        ],
    },
    // The W55 JJ fam-pin timeline: the golden fam timeline
    // 3→2→4→3→4→1→4→3 on its own op beats, decoupled from the port's
    // op-fire timing exactly the way band-B did. `frame` = the golden's
    // base frame; the +50 twin stays the facing law's. Coverage
    // [966,4590): the matched spans ride byte-today restaters
    // ((1515,3,2), (3816,3,2)); the terminal row ends coverage at the
    // walk boundary so the walk, the sfx pocket and band A run the
    // frozen path byte-exact (the terminal row's cite).
    DeliveryFamStream {
        body: 8,
        evs: &[
            // The golden's fam3 LEAD (966, one beat ahead of the port's
            // @1020 record write; byte-today from 1020). First census
            // frame showing the state (no manifest tick inside (951,966]).
            (966, 3, 2),
            // In-speech fam2 (8202): the port holds the record's fam3 to
            // 1305.
            (1176, 2, 2),
            // In-speech fam4 (8402): the port holds fam2 to 1515.
            (1431, 4, 2),
            // The long fam3 hold: restates the record/pose fam3
            // byte-today and repairs the 1521–1551 8354 op_frame-pin
            // skew (golden 8352).
            (1515, 3, 2),
            // Speech 2625–2685 + the fam4 TAIL HOLD past the @2685 face-0
            // stop (golden 8402 through 2721; the frozen path diverges
            // 2691–2721).
            (2625, 4, 2),
            // THE face-0 reset block (8152 mirrored ×69): the port's
            // pose_family latch pins fam3 here — the whole
            // parked/listener defect.
            (2736, 1, 2),
            // In-speech fam4, mirrored (8452; speech 3765–3810).
            (3771, 4, 2),
            // The post-speech fam3 hold: restates the frozen record/pose
            // pixels.
            (3816, 3, 2),
            // The second face-0 block (8152 mirrored); coverage ENDS at
            // the 4590 walk boundary — see the terminal row.
            (4071, 1, 2),
            // TERMINAL at the walk boundary (tick 4590, never returned):
            // coverage ends here so the WHOLE walk tail runs the frozen
            // path byte-exact. The recomp A/B proved a later terminal
            // unshieldable: the piecewise-constant law carries [4071,·)
            // payloads across the walk span, the walk pin cel clears at
            // 4691 (walk_cel_clear 8 @4691) so the family law + the strip
            // consumer consult the tier through [4691,4746), and the
            // @4705 arrival restage flips the frozen slot fam mid-span —
            // one (fam,frame) payload cannot restate BOTH consumers
            // byte-today there (the base wants fam3, the strip rides the
            // record's fam1; A/B: 2 worsened strip rows +0.2792 and ~150
            // moving frames). Ending at 4590 keeps the walk, the sfx
            // pocket and band A byte-frozen exactly per the spec's
            // frozen-zone invariant; the pocket's 5 class ticks
            // (8104→8304, 4746–4806) stay uncollected until a
            // gap-expressing delivery law lands (an engine move — another
            // lane's).
            (4590, 1, 2),
        ],
    },
];

/// THE W53 SPAN DELIVERY LEAD + THE TAIL FAM-PIN, philned (the recomp
/// `delivery_data::PHILNED`, CONDITION B, extended by TALKCEL-2 with the
/// w52-span/w46 finale tail rows): body 4 — the golden LEADS the record. 4302
/// (43U) shows from t5030 (mid-line-28; pinned (5000,5030] — the
/// manifest row 5015 is still golden 41-variant) while the record fam is
/// 1 until the @5145 flip: the first 8 manifest rows (5030–5135) are not
/// record-expressible. The delivery tier feeds (3,2) directly; the
/// terminal row restates what the fam arm draws from 5145 (fam 3, the
/// frozen 2/52 frame) so the tail is byte-continuous. Phil speaks the
/// whole window (line 28, 4890–5145); the twin law keys off the facing
/// record (4890,false) → U — golden 4302U.
static PHILNED_DELIVERY: &[DeliveryFamStream] = &[DeliveryFamStream {
    body: 4,
    evs: &[
        // The golden's 4302 lead (census 5030: 43U 0.584 vs port 41M;
        // recblock still 41).
        (5030, 3, 2),
        // The record flip tick restates the fam arm's pixels (the arm
        // draws the same (3,2) from 5145 — byte-continuous, the W53
        // cite below).
        (5145, 3, 2),
        // THE TAIL FAM-PIN (the w52-span/w46 finale censuses; TALKCEL-2):
        // the golden's fam-4 phone span arms at the (6345,false) facing
        // row — census f433 t6350 44U:4401@0.580 (line-34 speech) — and
        // rides mouth_fam=4 in BOTH engines to the golden's own art
        // change (~6480; the croc-box change-point census: 34.3 @6480,
        // 29.4 @6495). The A/B (gd-t2 vs head8): the pin rows 6350-6425
        // improve −2.04 onto the (4,1) pixels; 6450-6475 ride byte-today
        // (the delivery art equals the frozen draw there).
        (6345, 4, 1),
        // TERMINAL at the golden's art change: past 6480 the golden's
        // tail draw is a COMMIT COMPOSITE (the base art + the face/mouth
        // overlay pieces — the golden croc-box stays static 6810..7580
        // while both plain-art pins regress: (4,1) +0.97 across
        // 6675..6920/7415..7580, (5,1) worse still, gd-t2/gd-t3 vs
        // head8), which the delivery tier's plain (family, frame) draw
        // cannot restate — the same unshieldable-composite finding as
        // the jjfood body-8 terminal cite, so coverage ENDS here and the
        // tail keeps its frozen commit-tier feed byte-today.
        (6480, 4, 1),
    ],
}];

/// Play-keyed profile selection (the recomp `talkcel::profile_for`, the
/// WalkProfile/mouth filename convention). `None` = the frozen talk-cel
/// paths, byte-exact for every non-census play (the demo/005/bioclass
/// hard byte gates). The recomp's demo profile (the W48 presence-art
/// timeline + the ACTN speech gate) is the demo-pres lane the port does
/// not carry — demo stays profile-less here.
pub fn profile_for(file_name: &str) -> Option<&'static TalkCelProfile> {
    let name = file_name.to_lowercase();
    if name.contains("jjfood") {
        Some(&JJFOOD_PROFILE)
    } else if name.contains("philned") {
        Some(&PHILNED_PROFILE)
    } else {
        None
    }
}

impl TalkCelProfile {
    /// The record for `body`, if this play carries one.
    pub fn stream(&self, body: u32) -> Option<&'static FacingStream> {
        self.streams.iter().find(|s| s.body == body)
    }

    /// The record-fam arm windows for `body`, if this play carries one.
    pub fn fam_arm(&self, body: u32) -> Option<&'static FamArm> {
        self.fam_arms.iter().find(|a| a.body == body)
    }

    /// The delivery fam-band stream for `body`, if this play carries one.
    pub fn delivery_stream(&self, body: u32) -> Option<&'static DeliveryFamStream> {
        self.delivery.iter().find(|s| s.body == body)
    }

    /// The band-B delivery fam-BAND state for `body` at `tick`
    /// (the recomp law verbatim, `talkcel.rs::delivery_fam_at`):
    /// piecewise-constant `(fam, frame)` over the delivery window —
    /// coverage is [first event, LAST event's tick). The terminal row is
    /// the RELEASE: its tick ends the window and its payload restates the
    /// frozen path's pixels (the byte-safety proof). `None` before the
    /// window, at/after the release, and for every uncovered body/play.
    pub fn delivery_fam_at(&self, body: u32, tick: u64) -> Option<(u32, u32)> {
        let st = self.delivery_stream(body)?;
        let last = st.evs.last()?;
        if tick >= last.0 {
            return None;
        }
        let lo = st.evs.partition_point(|e| e.0 <= tick);
        if lo == 0 {
            return None;
        }
        let (t, fam, frame) = st.evs[lo - 1];
        debug_assert!(t <= tick && tick < last.0);
        Some((fam, frame))
    }

    /// Whether the talk-cel law owns `body` in this play (the twin record
    /// is wired for it).
    pub fn covers(&self, body: u32) -> bool {
        self.stream(body).is_some()
    }

    /// The W43 facing record state for `body` at `tick`: the last event
    /// at or before the tick, `false` before the first event (the
    /// pre-event state — walk-in facing = the authored base side; every
    /// stream's pre-event state is false, a stream MAY open on a True
    /// event, philned Phil @1055). The port read-side adaptation of the
    /// recomp's `stage_all` + exact-tick `advance` pump: the record is
    /// piecewise-constant between events, so the per-draw read is the
    /// prefix fold of the pump — every rendered tick reads exactly the
    /// state the recomp's pump would hold there.
    pub fn facing_record_at(&self, body: u32, tick: u64) -> bool {
        let Some(st) = self.stream(body) else { return false };
        let lo = st.evs.partition_point(|e| e.0 <= tick);
        if lo == 0 {
            return false;
        }
        st.evs[lo - 1].1
    }

    /// The SPEC B record-fam arm law (the recomp `select_actor_art`
    /// :552-567 record_fam leg, law-for-law): the op-4 `k+1` fam override
    /// arms per body — the SPEAKING leg at `talking_from`, the SILENT leg
    /// at `silent_from` (both through capture end; `u64::MAX` = never) —
    /// and consumes `mouth_fam` ONLY for a body the record covers (the
    /// recomp `a.facing_record.and_then(|_| a.mouth_fam)`). `None` =
    /// disarmed or no op-4 record: the lower tiers run.
    pub fn record_fam_at(
        &self,
        body: u32,
        speaking: bool,
        tick: u64,
        mouth_fam: Option<u8>,
    ) -> Option<i32> {
        let arm = self.fam_arm(body)?;
        if !((speaking && tick >= arm.talking_from) || tick >= arm.silent_from) {
            return None;
        }
        if !self.covers(body) {
            return None;
        }
        mouth_fam.map(i32::from)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The recomp `profiles_are_play_keyed_like_the_mouth_law` oracle:
    /// play keying + the fam arms (SPEC B Lane 2 + the W53 span
    /// extension) + the delivery probes, verbatim.
    #[test]
    fn profiles_are_play_keyed_like_the_mouth_law() {
        assert!(profile_for("jjfood.hhi").is_some());
        assert!(profile_for("philned.hhi").is_some());
        assert!(profile_for("bioclass.hhi").is_none());
        // The port carries no demo profile (the W48 demo-pres lane —
        // cel_states/actn_gate — is not this lane; demo stays
        // profile-less so the w43 twin/fam/delivery paths stay inert).
        assert!(profile_for("demo.hhi").is_none());
        assert!(profile_for("005.hhi").is_none());
        let jj = profile_for("jjfood.hhi").unwrap();
        let ph = profile_for("philned.hhi").unwrap();
        for b in [3u32, 6, 7, 8, 10] {
            let arm = jj.fam_arm(b).expect("jjfood arm");
            assert_eq!(arm.talking_from, 0, "jjfood b{b}: the landed talking shape");
            assert_eq!(arm.silent_from, u64::MAX, "jjfood b{b}: no silent arm");
        }
        assert_eq!(
            ph.fam_arm(1).map(|a| (a.talking_from, a.silent_from)),
            Some((0, 5535)),
            "Ned: full-window talking (verdict.3 GO) + the 5535 silent arm (w52-span)",
        );
        assert_eq!(
            ph.fam_arm(4).map(|a| (a.talking_from, a.silent_from)),
            Some((5145, 5145)),
            "Phil: both legs at the record's 3→43 flip (w52-span GO)",
        );
        assert_eq!(
            ph.fam_arm(5).map(|a| (a.talking_from, a.silent_from)),
            Some((5835, 5835)),
            "fox: the finale span (inert — no op-4)",
        );
        // The W53 span delivery row (CONDITION B): Phil's 5030–5145
        // golden lead feeds (3,2) directly; TALKCEL-2 extends the same
        // stream with the tail fam-pin — the golden's fam-4 phone art
        // from the (6345,false) facing row through capture end (census
        // 44U:4401 @6350, static to the last frame, 4401 pixel-verified
        // at 7010).
        assert!(ph.delivery_fam_at(4, 5015).is_none(), "pre-lead: frozen path");
        assert_eq!(ph.delivery_fam_at(4, 5030), Some((3, 2)), "the 4302 lead arms");
        assert_eq!(ph.delivery_fam_at(4, 5135), Some((3, 2)), "the 8-row lead holds");
        assert_eq!(ph.delivery_fam_at(4, 5145), Some((3, 2)), "the lead restater");
        assert_eq!(ph.delivery_fam_at(4, 6330), Some((3, 2)), "the lead restater holds to the pin");
        assert_eq!(ph.delivery_fam_at(4, 6345), Some((4, 1)), "the tail pin arms");
        assert_eq!(ph.delivery_fam_at(4, 6475), Some((4, 1)), "the phone span holds");
        assert_eq!(ph.delivery_fam_at(4, 6480), None, "the terminal releases the composite tail");
        assert_eq!(ph.delivery_fam_at(4, 6475), Some((4, 1)), "the phone span holds");
                        assert!(ph.delivery_fam_at(1, 5100).is_none(), "uncovered body");
    }

    /// The W50 band-B delivery law verbatim: piecewise-constant over
    /// [first event, terminal tick), the terminal row never returned
    /// (the byte-safety proof — the tail falls back to the frozen feed).
    #[test]
    fn delivery_fam_band_coverage_and_release() {
        let jj = profile_for("jjfood.hhi").unwrap();
        // Body 3: the 3304 band arms at 4341, released at 4590.
        assert!(jj.delivery_fam_at(3, 4340).is_none(), "pre-window: frozen path");
        assert_eq!(jj.delivery_fam_at(3, 4341), Some((3, 4)), "the band arms");
        assert_eq!(jj.delivery_fam_at(3, 4589), Some((3, 4)), "holds to the release");
        assert_eq!(jj.delivery_fam_at(3, 4590), None, "the release ends coverage");
        // Body 8 (the W55 pin): the golden fam timeline on its own beats.
        assert!(jj.delivery_fam_at(8, 965).is_none(), "pre-lead");
        assert_eq!(jj.delivery_fam_at(8, 966), Some((3, 2)), "the fam3 lead");
        assert_eq!(jj.delivery_fam_at(8, 1176), Some((2, 2)), "in-speech fam2");
        assert_eq!(jj.delivery_fam_at(8, 2736), Some((1, 2)), "the face-0 reset block");
        assert_eq!(jj.delivery_fam_at(8, 4071), Some((1, 2)), "the second face-0 block");
        assert_eq!(jj.delivery_fam_at(8, 4590), None, "the walk boundary ends coverage");
        assert_eq!(jj.delivery_fam_at(8, 4971), None, "post-coverage: frozen path");
    }

    /// The W43 facing record: piecewise-constant between events, the
    /// pre-first-event state false (walk-in facing = the authored base
    /// side; a stream MAY open on a True event — philned Phil @1055).
    #[test]
    fn facing_record_is_piecewise_constant_from_false() {
        let jj = profile_for("jjfood.hhi").unwrap();
        assert!(jj.covers(8));
        assert!(!jj.covers(4), "jjfood carries bodies 3/6/7/8/10 only");
        assert!(!jj.facing_record_at(8, 680), "pre-first-event: false");
        assert!(!jj.facing_record_at(8, 681), "the first event lands (false)");
        assert!(jj.facing_record_at(8, 1566), "the M span opens");
        assert!(jj.facing_record_at(8, 2210), "holds between events");
        assert!(!jj.facing_record_at(8, 2211), "the flip back");
        assert!(!jj.facing_record_at(8, 99999), "the tail holds the last state");
        let ph = profile_for("philned.hhi").unwrap();
        assert!(!ph.facing_record_at(4, 1054), "pre-event false");
        assert!(ph.facing_record_at(4, 1055), "a stream MAY open on True (Phil)");
        assert!(ph.facing_record_at(5, 5840), "the fox: M from his first census row");
        assert!(!ph.facing_record_at(5, 6515), "the fox U flip");
    }

    /// The SPEC B fam-arm law: the speaking leg at `talking_from`, the
    /// silent leg at `silent_from`, `u64::MAX` = never; the op-4 record
    /// consumed only for covered bodies.
    #[test]
    fn fam_arms_gate_speaking_and_silent_legs() {
        let jj = profile_for("jjfood.hhi").unwrap();
        let ph = profile_for("philned.hhi").unwrap();
        // jjfood: talking-gated only (the landed shape).
        assert!(jj.record_fam_at(8, true, 100, Some(3)).is_some(), "speaking arms");
        assert!(jj.record_fam_at(8, false, 100, Some(3)).is_none(), "no silent arm");
        assert!(jj.record_fam_at(8, true, 100, None).is_none(), "no op-4 record yet");
        // philned Ned: the silent leg opens at 5535.
        assert!(ph.record_fam_at(1, false, 5534, Some(2)).is_none());
        assert!(ph.record_fam_at(1, false, 5535, Some(2)).is_some());
        // philned Phil: both legs at 5145.
        assert!(ph.record_fam_at(4, false, 5144, Some(3)).is_none());
        assert!(ph.record_fam_at(4, false, 5145, Some(3)).is_some());
        // The fox's arm is inert (no op-4 ever fires for char 5).
        assert!(ph.record_fam_at(5, true, 5835, None).is_none());
        // Uncovered bodies have no arm at all.
        assert!(ph.record_fam_at(2, true, 0, Some(2)).is_none());
    }
}
