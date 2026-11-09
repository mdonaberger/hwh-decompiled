//! THE WALK-V2 SCHEDULING DATA + THE TTS-ANCHORED MOUTH FLIP WINDOWS
//! (REMEASURE-WAVES — the two RE-MEASURE wave classes PARITY-7's residual
//! named, migrated law-for-law from the VM-verified recomp at
//! `git show 3d326120`).
//!
//! ## 1. The walk-art bank pacer (the WALK_SLOT_HOLD wave)
//!
//! Recomp sources: `hwh-logic/src/walk.rs:326-331` (the slot-hold
//! constant), `:334-367` ([`WalkMove`]), `:369-425` ([`WalkProfile`] +
//! the frozen engine), `:408-490` (the measured jjfood table),
//! `:492-537` (the measured philned table); the scheduler lives in
//! `hwh-app/src/bin/play_hhi.rs`: the v2 two-phase arm `:1430-1520` +
//! `:1613-1688` ([`WalkState`]/`WalkDriver::arm` — the window lookup,
//! the deferred release pin, the dispatch-anchored pre-advance skip,
//! `pace_next = now + 1` :1652), the per-tick pacer drain `:1689-1770`
//! (one bank draw per [`WALK_SLOT_HOLD`] — in place at the START rec
//! during a release pin, on the moving window for dispatch-anchored
//! walks; the release crossing drops the held cel once, :1727-1736),
//! the tabled collapse law `walk_instant` `:1774-1800` (a tabled
//! window collapses to the instant delta only when the measured
//! translation has fully elapsed by dispatch — release + 2N ≤ dispatch;
//! within a tabled profile an untabled walk NEVER collapses), and the
//! play-keyed data selection `:461-472` (jjfood/philned by script file
//! name; every other play keeps the frozen engine). The draw seam is
//! `hwh-host/src/player.rs:1181-1191` (`set_walk_cel` — the bank id
//! lands on the actor's action_cel slot, drawn through
//! select_actor_art's action_cel precedence :524-531 VERBATIM, an
//! RF-absent id falls through to the family law) and `:1253-1264`
//! (`clear_walk_cel` — at the release tick the pacer STOPS, the family
//! law draws the walk/stand art through the translation); the held cel
//! does not survive the walk-end restage (wave-26b,
//! `player.rs:1152-1155`).
//!
//! Pure per-play DATA keyed (body, dispatch tick) — never a code path
//! (v2-spec change item 4). The FROZEN default is the port's landed v1
//! stepper byte-for-byte: every non-jjfood/philned play (and every
//! direct-apply test) keeps it.
//!
//! ## 2. The TTS-anchored mouth flip windows (the face-asm §2 wave)
//!
//! Recomp source: `hwh-app/src/bin/play_hhi.rs:3016-3036`
//! (`flip_window(cid)` — the golden AUDIO windows per speaker: the
//! mouth follows the audio, whose golden windows are the face-flip
//! windows per speaker — NOT the caption-LUT segments the text-match
//! binds to; the measured windows are disjoint), `:3039-3063`
//! (`reanchor_events` — the viseme events re-anchor proportionally
//! onto the measured window; chars without a measured window keep the
//! compiled anchor), `:3087-3130` (`apply_mouth_updates` — the
//! word-boundary OPEN/CLOSE flap plus the window-end close: an actor
//! past his measured window = mouth closed, the golden rest law). The
//! port's equivalent seam is the armed [`crate::mouth::MouthArm`]: the
//! override window replaces the armed para window for the MOUTH ONLY —
//! every timing consumer (the para window, captions, fires) stays on
//! the timing channel, exactly the recomp's Δ3 split law (`player.rs:
//! 299-308`). The port scales the same timeline (uniform word slots or
//! the per-phoneme stream) proportionally into the override window —
//! the reanchor law's `frac` mapping.
//!
//! SCOPING (the recomp's own play-keyed corpus-data shape, mouth.rs
//! module header + `profile_for` play_hhi.rs:477-484): the census mouth
//! plays (jjfood/philned) consume their census streams and never reach
//! the generic flip-window path in the recomp; the table itself was
//! measured on the demo capture (face-asm/FINDINGS.md §2). The port
//! carries no census mouth law, so the law scopes to every play EXCEPT
//! jjfood/philned — the recomp's effective surface. The selection is
//! the port's per-play global convention
//! (`cel_resolution::set_title_band_origin`): [`select_play`] keys the
//! file name once at walk start; defaults keep every other entry point
//! byte-frozen.

/// The slot-hold of the walk-art bank pacer (v2-spec §2.2, §5 risk 2):
/// one bank id holds 30-45+ ticks (celcensus3 §4 sampling note — the
/// 15-tick golden cadence bounds slot holds ≥15 with ~2-4 slots per
/// walk; the recomp's v1 per-tick rotation drew ~10× too many slot
/// changes and is CUT). 45 sits inside the measured 30-45+ band.
/// (recomp `walk.rs:326-331`.)
pub const WALK_SLOT_HOLD: u64 = 45;

/// One measured walk window (v2-spec §1 census tables + chargecensus
/// §4): the release tick of the half-rate translation plus the window's
/// walk-family bank. Pure per-play DATA — keyed (body, dispatch tick),
/// never a code path (recomp `walk.rs:334-367`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct WalkMove {
    /// The cast body the window is measured on (the §1 lookup key after
    /// the driver's char_id → body resolution; the port keys the actor's
    /// ACTR design, the same row space).
    pub body: u32,
    /// The decoded dispatch tick (the walk arm tick — the same ticks the
    /// chargecensus §1 tables trace).
    pub dispatch: u64,
    /// The measured golden start/release of the translation.
    /// release > dispatch = the DEFERRED class: the walk pins at the
    /// START rec from dispatch+1 (phase 1: the bank pacer runs in
    /// place, position pinned) and the translation releases at this
    /// tick (phase 2, half rate). release ≤ dispatch = dispatch-
    /// anchored: the translation runs from dispatch+1 pre-advanced by
    /// floor((dispatch−release)/2) steps (the golden walk is already
    /// running at dispatch — the start skew carried as data, not chased
    /// with a law).
    pub release: u64,
    /// The window's §1 walk-family bank, census draw order. An EMPTY
    /// bank (Billie's frame-poor windows; JJ@675's pre-dispatch walk)
    /// draws nothing — the family law renders the window. 104-only
    /// locks never gate a bank (celcensus3 §1 negative control).
    pub bank: &'static [i16],
}

/// Per-play walk scheduling data (v2-spec §1-§2 data layer). The
/// default is the FROZEN engine: no table, no half-rate — the port's
/// landed one-step-per-tick stepper verbatim, byte-frozen for every
/// play but jjfood and philned (the bioclass/demo/005 CMP gates).
/// (recomp `walk.rs:369-425`.)
#[derive(Clone, Copy, Default, Debug, PartialEq, Eq)]
pub struct WalkProfile {
    /// The measured timescale (the τ=2 half-rate stand-in — the golden
    /// 4.07px/t: one 8.15px step per 2 ticks, duration ≈ 2N; recomp
    /// `walk.rs:370-379`). The frozen engine = 0.
    pub timescale: i32,
    /// The per-move measured windows; empty = the frozen engine.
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
    /// `None` = no window (a tabled-profile untabled dispatch spreads
    /// dispatch-anchored at the profile timescale — spec §3: within a
    /// tabled play the collapse branch is gone entirely). (recomp
    /// `walk.rs:402-407`.)
    pub fn move_for(&self, body: u32, dispatch: u64) -> Option<&'static WalkMove> {
        self.moves
            .iter()
            .find(|m| m.body == body && m.dispatch == dispatch)
    }

    /// The tabled collapse law (`walk_instant`, recomp
    /// `play_hhi.rs:1774-1800`): a TABLED window collapses to the
    /// instant delta only when the measured translation has fully
    /// elapsed by dispatch (release + 2N ≤ dispatch — the golden walk
    /// is already over); within a tabled profile an untabled walk
    /// NEVER collapses. `None` = the frozen engine (the caller keeps
    /// its landed law — the port's v1 stepper has no charge-collapse
    /// branch to reproduce).
    pub fn instant_for(&self, body: u32, dispatch: u64, n: u16) -> Option<bool> {
        if self.is_frozen() {
            return None;
        }
        Some(match self.move_for(body, dispatch) {
            Some(m) => m.release.saturating_add(2 * u64::from(n)) <= dispatch,
            None => false,
        })
    }

    /// jjfood — the measured table (chargecensus §4 release ticks +
    /// celcensus3 §1 banks; v2-spec §1/§2.3, carried verbatim as
    /// implementation targets until the op-list decode sources them).
    /// Release values are the §2.3 measured start/release ticks (ABSOLUTE
    /// golden ticks, verbatim); banks are the §1 per-window census ids in
    /// draw order. Billie (body 7) is frame-poor (spec §3): no bank —
    /// her windows schedule the position only.
    ///
    /// DISPATCH KEYS = the PORT's decoded dispatch ticks — the
    /// [`WalkMove::dispatch`] field doc's own definition ("the decoded
    /// dispatch tick — the walk_trace arm/collapse tick"): the port's
    /// walk pass stamps the walk lines at its own bindings (the
    /// exact-bound sequential-arrival law), so six rows carry the
    /// port-traced arm tick instead of the recomp pass's tick. Every
    /// release/bank value is the recomp's verbatim census data
    /// (recomp `walk.rs:408-490`); the port-traced keys cite the
    /// HWH_PROBE_GLIDE arm trace (slot/from/to/N all matching the
    /// census walk identities — e.g. JJ's Δ(70,−2) N=8 walk = the
    /// census's J8 walk, armed at 4640 here, 4590 in the recomp pass).
    pub fn jjfood() -> WalkProfile {
        WalkProfile {
            timescale: 2,
            moves: &[
                // B7 @0 ✓ (the port arms the opener walk-in at 0): edge-park
                // through the title beat, first motion 126 (census §1 row 1).
                WalkMove { body: 7, dispatch: 0, release: 126, bank: &[] },
                // J8: JJ's entrance walk (from (379,13) N=23 — the census's
                // N=23; golden walk 631→675, arrival = speech_start 675).
                // Port arm 451 (the recomp pass dispatched 675).
                WalkMove { body: 8, dispatch: 451, release: 631, bank: &[] },
                // L10 @1515 ✓ (start ≈ speech_stop 1515, delta ≈0); 1551
                // lock = 10130 (W52: RIGHT→LEFT entry, parks (348,17) by
                // 1551).
                WalkMove { body: 10, dispatch: 1515, release: 1515, bank: &[10130] },
                // L10 @2280 ✓: exit walk_to, ≈0 skew; 2286 → 10330,
                // 2301 → 10304.
                WalkMove { body: 10, dispatch: 2280, release: 2281, bank: &[10330, 10304] },
                // C6 @2685 ✓: start = speech_start 2625 +1 (delta −59);
                // 2691 lock .976 = 6537 (release 2626 + 2N=16 ≤ dispatch →
                // the instant collapse — Chuck parked before dispatch).
                WalkMove { body: 6, dispatch: 2685, release: 2626, bank: &[6537] },
                // C6 @3675 ✓: +1; 3681 → 6304; arrival ~3750 = 2N.
                WalkMove { body: 6, dispatch: 3675, release: 3676, bank: &[6304] },
                // T3 @3810 ✓: −26; 3831/3846 → 3500 (release 3784 + 2N=14 ≤
                // dispatch → collapse).
                WalkMove { body: 3, dispatch: 3810, release: 3784, bank: &[3500] },
                // T3 @4590 ✓: deferred +26 (the twirl-glasses 7-op pose
                // queued @4590); start-rec frames 3135/3144/3154 (weak
                // locks — spec risk 4: keep the ids, don't over-weight).
                WalkMove { body: 3, dispatch: 4590, release: 4616, bank: &[3135, 3144, 3154] },
                // J8: THE deferred window — cels in place at (192,41)
                // (8519 through ~4641+, 8104 4656-4686), release ~4690,
                // arrival ~4707. Port arm 4640 (the recomp pass dispatched
                // 4590; the port's Δ(70,−2) N=8 walk = the census walk).
                WalkMove { body: 8, dispatch: 4640, release: 4690, bank: &[8519, 8104] },
                // B7: holds (124,71) through ~4725, walks to her
                // speech_start 4740 boundary (arrival ≈4746). Port arm
                // 4690 (the recomp pass dispatched 4590; the port's
                // (124,71)→(206,78) walk = the census walk).
                WalkMove { body: 7, dispatch: 4690, release: 4726, bank: &[] },
            ],
        }
    }

    /// philned — the W52 walk-defer land (target/w51-walk FINDINGS
    /// lever 1, the §3 philned rows + the w50-gate trace's collapses).
    /// τ=2 (the same measured golden 4.07px/t half-rate as jjfood: the
    /// c4@4635 ride covers 246 px in 60 ticks). Two DEFERRED windows
    /// carry the census's defers; the other six collapses are KEEPERS —
    /// their release pins the collapse arithmetic (release + 2N ≤
    /// dispatch, the [`WalkProfile::instant_for`] identity at the data
    /// layer). An untabled philned walk keeps the port's landed v1
    /// stepper (see the arm-site adaptation note).
    ///
    /// DISPATCH KEYS = the PORT's decoded dispatch ticks (the
    /// [`WalkMove::dispatch`] field doc, as in [`WalkProfile::jjfood`]):
    /// the two defers and the c5@5835 keeper arm at the same ticks both
    /// passes trace (✓ verbatim); the five late-play keepers arm 15-100
    /// ticks earlier in the port's pass — each row re-keyed to the
    /// port-traced arm of the SAME walk (same from/to/park), releases
    /// verbatim (recomp `walk.rs:492-537`).
    pub fn philned() -> WalkProfile {
        WalkProfile {
            timescale: 2,
            moves: &[
                // c4@4635 ✓: the deferred class — release 4670, arrival
                // 4730 (census §3: the ride tl 189→434 t4670–4730);
                // the phase-1 bank draws the census's in-window head
                // art 4182 (the 0.996 lock at t4640).
                WalkMove { body: 4, dispatch: 4635, release: 4670, bank: &[4182] },
                // c1@4665 ✓: THE HOLD — the +145 px teleport gated;
                // release 4740 (the −20 px stride lands the 4745
                // frame). Bank [1154] = the measured hold art.
                WalkMove { body: 1, dispatch: 4665, release: 4740, bank: &[1154] },
                // c4 (parks (220,76); golden walk 4791–4815,
                // match(family) from the 4820 frame). Port arm 4715 (the
                // recomp pass dispatched 4815).
                WalkMove { body: 4, dispatch: 4715, release: 4791, bank: &[] },
                // c5@5835 ✓: collapse keeper — the op-15 walk-in + the
                // same-tick op-3 pin both collapse (the golden rides
                // 5743→5840).
                WalkMove { body: 5, dispatch: 5835, release: 5737, bank: &[] },
                // c1 (parks (18,52); the golden ride 6140–6170, release
                // bracket ≤6153 at the collapse edge). Port arm 6150.
                WalkMove { body: 1, dispatch: 6150, release: 6153, bank: &[] },
                // c5 (parks (139,87); match from the 6260 frame). Port
                // arm 6240.
                WalkMove { body: 5, dispatch: 6240, release: 6247, bank: &[] },
                // c4 (parks (241,81); the wrong-cel residual is the
                // park-art lever, talkcel lane). Port arm 6330.
                WalkMove { body: 4, dispatch: 6330, release: 6341, bank: &[] },
                // c1 (parks (−17,74); the golden 1237 flick at 6455 is
                // the arrival stride). Port arm 6435.
                WalkMove { body: 1, dispatch: 6435, release: 6440, bank: &[] },
            ],
        }
    }
}

/// The per-play selection (the port's per-play global convention —
/// `cel_resolution::set_title_band_origin`): the walk profile + the
/// mouth flip-window scope, keyed by the play FILE NAME exactly as the
/// recomp selects its corpus data (`play_hhi.rs:461-484`,
/// `mouth::profile_for`). Defaults: frozen + scope-off — every other
/// entry point (direct-apply tests, the editor) keeps the byte-frozen
/// behavior.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum PlayProfile {
    Frozen,
    Jjfood,
    Philned,
}

static ACTIVE_PROFILE: std::sync::atomic::AtomicU8 = std::sync::atomic::AtomicU8::new(0);
static MOUTH_FLIP_SCOPE: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

impl PlayProfile {
    fn from_name(file_name: &str) -> PlayProfile {
        // recomp `play_hhi.rs:461-472`: the script file NAME keys the
        // per-play walk data (the same per-play corpus-pacing shape as
        // the act lane's play pins).
        if file_name.contains("jjfood") {
            PlayProfile::Jjfood
        } else if file_name.contains("philned") {
            PlayProfile::Philned
        } else {
            PlayProfile::Frozen
        }
    }

    pub fn profile(self) -> WalkProfile {
        match self {
            PlayProfile::Frozen => WalkProfile::frozen(),
            PlayProfile::Jjfood => WalkProfile::jjfood(),
            PlayProfile::Philned => WalkProfile::philned(),
        }
    }
}

/// Select the per-play laws for `file_name` (hwh-play calls this once
/// before the walk — recomp `play_hhi.rs:461-484`'s selection, port
/// convention per `set_title_band_origin`). The census mouth plays
/// (jjfood/philned) never reach the generic flip-window path in the
/// recomp (their census mouth law intercepts, `apply_mouth_updates`
/// :3087-3103); every other play carries the demo-measured table's
/// scope.
pub fn select_play(file_name: &str) {
    let p = PlayProfile::from_name(file_name);
    ACTIVE_PROFILE.store(p as u8, std::sync::atomic::Ordering::Relaxed);
    MOUTH_FLIP_SCOPE.store(
        !matches!(p, PlayProfile::Jjfood | PlayProfile::Philned),
        std::sync::atomic::Ordering::Relaxed,
    );
}

/// The active walk profile (the walk reads it once at walk start).
pub fn active_profile() -> WalkProfile {
    match ACTIVE_PROFILE.load(std::sync::atomic::Ordering::Relaxed) {
        1 => WalkProfile::jjfood(),
        2 => WalkProfile::philned(),
        _ => WalkProfile::frozen(),
    }
}

/// The active play's W42 census mouth streams (REMEASURE-WAVES — the
/// recomp census mouth profiles key the same play names,
/// `profile_for` play_hhi.rs:477-484; `None` = the frozen mouth paths).
pub fn active_census_streams() -> Option<&'static [crate::mouth::MouthStream]> {
    match ACTIVE_PROFILE.load(std::sync::atomic::Ordering::Relaxed) {
        1 => Some(crate::mouth::JJFOOD_STREAMS),
        2 => Some(crate::mouth::PHILNED_STREAMS),
        _ => None,
    }
}

/// The active play's TALKCEL profile (the W43 facing records + the SPEC B
/// fam arms + the W50 delivery fam-band — recomp
/// `talkcel::profile_for`, play_hhi.rs:491-497; `None` = the frozen
/// talk-cel paths byte-exact for every non-census play; the recomp's
/// demo profile is the demo-pres lane the port does not carry).
pub fn active_talkcel() -> Option<&'static crate::talkcel::TalkCelProfile> {
    match ACTIVE_PROFILE.load(std::sync::atomic::Ordering::Relaxed) {
        1 => Some(&crate::talkcel::JJFOOD_PROFILE),
        2 => Some(&crate::talkcel::PHILNED_PROFILE),
        _ => None,
    }
}

/// Whether the TTS-anchored flip-window scope is active for this play.
pub fn mouth_flip_windows_active() -> bool {
    MOUTH_FLIP_SCOPE.load(std::sync::atomic::Ordering::Relaxed)
}

/// The TTS-anchored mouth flip windows (face-asm/FINDINGS.md §2 —
/// recomp `play_hhi.rs:3028-3036`, verbatim): the mouth follows the
/// AUDIO, whose golden windows are the face-flip windows per speaker —
/// NOT the caption-LUT segments the text-match binds to (the measured
/// windows are disjoint). The viseme timeline re-anchors proportionally
/// onto these windows (`reanchor_events` :3039-3063); a speaker without
/// a measured window keeps the armed anchor.
pub fn flip_window(slot: i16) -> Option<(u16, u16)> {
    match slot {
        6 => Some((1366, 1447)),
        5 => Some((1553, 1689)),
        10 => Some((1932, 2185)),
        _ => None,
    }
}

/// The mouth ARM window law (the port's reanchor seam): the override
/// window replaces the armed para window for the MOUTH ONLY — the para
/// window (captions, fires, speak windows) stays on the timing channel
/// (the recomp Δ3 split, `player.rs:299-308`). Inert while the scope
/// flag is off (the frozen byte behavior).
pub fn arm_window(scope: bool, slot: i16, w: (u16, u16)) -> (u16, u16) {
    if scope {
        flip_window(slot).unwrap_or(w)
    } else {
        w
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn jjfood_table_rows_key_the_port_traced_dispatches() {
        let p = WalkProfile::jjfood();
        assert_eq!(p.timescale, 2);
        assert!(!p.is_frozen());
        // The deferred JJ window (the census pin: release 4690 — port
        // arm 4640) and JJ's entrance (release 631, N=23 — port arm 451).
        let m = p.move_for(8, 4640).expect("JJ deferred window");
        assert_eq!((m.release, m.bank), (4690, &[8519, 8104][..]));
        let m = p.move_for(8, 451).expect("JJ entrance");
        assert_eq!((m.release, m.bank), (631, &[][..]));
        // Billie's frame-poor windows schedule the position only.
        let m = p.move_for(7, 0).expect("B7@0 tabled");
        assert_eq!((m.release, m.bank), (126, &[][..]));
        let m = p.move_for(7, 4690).expect("B7 late window");
        assert_eq!((m.release, m.bank), (4726, &[][..]));
        assert!(p.move_for(9, 4590).is_none(), "untabled body");
    }

    #[test]
    fn philned_defers_and_collapse_arithmetic() {
        // recomp `play_hhi.rs:5452` walk_instant_philned_defers_
        // never_collapse_keepers_do, at the port-traced keys.
        let p = WalkProfile::philned();
        // The two defers never collapse (the port's own geometry:
        // c4@4635 N=30 (246px), c1@4665 N=18 (145px)).
        assert_eq!(p.instant_for(4, 4635, 30), Some(false), "defer spreads");
        assert_eq!(p.instant_for(1, 4665, 18), Some(false), "hold never collapses");
        // The one keeper whose port dispatch still satisfies the
        // collapse identity: 5835 — 5737 + 2·32 = 5801 ≤ 5835.
        assert_eq!(p.instant_for(5, 5835, 32), Some(true), "keeper collapses");
        // The five re-keyed keepers arm 15 ticks before their releases:
        // short defers (pin at the start rec, then the half-rate walk).
        assert_eq!(p.instant_for(1, 6150, 6), Some(false));
        assert_eq!(p.instant_for(5, 6240, 4), Some(false));
        assert_eq!(p.instant_for(4, 6330, 2), Some(false));
        assert_eq!(p.instant_for(1, 6435, 5), Some(false));
        // An untabled walk never collapses within a tabled profile.
        assert_eq!(p.instant_for(9, 5835, 4), Some(false), "untabled spreads");
        // The frozen engine defers to the caller's landed law.
        assert_eq!(WalkProfile::frozen().instant_for(4, 4635, 30), None);
    }

    #[test]
    fn jjfood_tabled_collapse_shape() {
        // The dispatch-anchored collapses: C6@2685 (2626+16 ≤ 2685) and
        // T3@3810 (3784+14 ≤ 3810) — Chuck/Tiffanie parked pre-dispatch.
        assert_eq!(WalkProfile::jjfood().instant_for(6, 2685, 8), Some(true));
        assert_eq!(WalkProfile::jjfood().instant_for(3, 3810, 7), Some(true));
        // The entrance/deferred windows never collapse.
        assert_eq!(WalkProfile::jjfood().instant_for(8, 451, 23), Some(false));
        assert_eq!(WalkProfile::jjfood().instant_for(10, 1515, 6), Some(false));
    }

    #[test]
    fn mouth_flip_window_table_and_scope() {
        // recomp `play_hhi.rs:3028-3036` — verbatim.
        assert_eq!(flip_window(6), Some((1366, 1447)));
        assert_eq!(flip_window(5), Some((1553, 1689)));
        assert_eq!(flip_window(10), Some((1932, 2185)));
        assert_eq!(flip_window(8), None, "unmeasured speaker keeps the anchor");
        // Scope off: the armed window passes through untouched.
        assert_eq!(arm_window(false, 6, (969, 1061)), (969, 1061));
        // Scope on: the measured window overrides the mouth arm only.
        assert_eq!(arm_window(true, 6, (969, 1061)), (1366, 1447));
        assert_eq!(arm_window(true, 8, (969, 1061)), (969, 1061));
    }

    #[test]
    fn play_selection_defaults_frozen() {
        // (runs on the test binary's untouched globals)
        assert_eq!(active_profile(), WalkProfile::frozen());
        select_play("jjfood.hhi");
        assert_eq!(active_profile(), WalkProfile::jjfood());
        assert!(!mouth_flip_windows_active(), "census mouth play intercepts");
        select_play("philned.hhi");
        assert_eq!(active_profile(), WalkProfile::philned());
        assert!(!mouth_flip_windows_active());
        select_play("demo.hhi");
        assert_eq!(active_profile(), WalkProfile::frozen());
        assert!(mouth_flip_windows_active(), "the demo-measured table's scope");
        select_play("bioclass.hhi");
        assert_eq!(active_profile(), WalkProfile::frozen());
        // restore the frozen default for the other tests in this binary
        select_play("");
        assert_eq!(active_profile(), WalkProfile::frozen());
    }
}
