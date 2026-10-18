//! W53 exit rides — the golden-only per-play exit-ride data carry
//! (target/w52-exitrides SPEC §1/§3; "the golden measurement IS the
//! data" — measured per-frame rows, NOT a WalkMove: no walk dispatch
//! exists at a hide beat, the measured steps fit no single rate, and
//! the demo rides carry one visible frame each).
//!
//! Four golden-only exit rides at the op-16 hide dispatches (the w40
//! masked-NCC instrument, `target/w51-walk/hides_raw.json` + the
//! w52-exitrides per-ride census): the port's landed draw-then-hide
//! parks the ON-tick twin motionless — Gary +21 px short on the
//! boundary frame, Matt's twin mistimed (his cel_states row keyed 4830;
//! the golden twin parks from 4665, retimed in `cel_data.rs`), JJ not
//! riding at all.
//!
//! Rows are `(tick, dx, dy, bank)`: **dx/dy are the measured THING
//! deltas applied to the staged park thing** (`thing := park_thing +
//! (dx,dy)` — the drawn TL follows through the cel's authored anchor +
//! ACTOR_K; the w51 census "things" are record-space (TL − census
//! anchor − K) per cel, so an art flip moves the anchor, not the
//! thing). The frame-probe gate (SPEC R2/R3: "validated against the
//! §1 TLs, not trusted from the scalars") is the authority — it
//! invalidated the w51 jjfood walk-bank ids outright (see the JJFOOD
//! doc: the R4 re-census) and pinned Gary's dy 0 (his +1 TL y is the
//! 16152 anchor) and Matt's retime. The pump holds between rows; the
//! terminal is the hide. `bank: Some(i)` selects `banks[i]` onto the
//! action_cel slot via the existing `set_walk_cel` (draws verbatim,
//! restores the family law on clear). demo rows carry `None` (the
//! stream twins already draw via `cel_states`).
//!
//! `hide_at` is the **first hidden tick** (the golden manifest frame
//! that shows the body gone): Gary 4606 = dispatch+1 — the landed
//! draw-then-hide deferral expressed as data (golden renders the twin
//! ON the 4605 hide tick, hidden from the next frame; byte-identical
//! pixels, the same drain log); Matt 4860 and JJ 5631 defer the hide
//! further (both post-ride). The dispatch-side record still logs at the
//! dispatch tick (the page-clock datum); the pixel write rides the
//! step-top drain exactly like `pending_visibility`.
//!
//! Play keying (the WalkProfile/mouth filename convention): demo +
//! jjfood carry streams; bioclass/005/philned are `None` — both hooks
//! (the visibility reroute, the step pump) are no-ops and those plays
//! stay byte-frozen (the bioclass hard byte gate).

/// One measured ride row: the thing delta vs the staged park thing and
/// the ride-bank selection (`None` = no bank write — the demo twins
/// draw via `cel_states`).
pub struct ExitRideRow {
    pub tick: u64,
    pub dx: i16,
    pub dy: i16,
    pub bank: Option<u8>,
}

/// One body's ride: rows keyed on absolute ticks (hold between rows),
/// `hide_at` = the first hidden tick (see the module doc).
pub struct ExitRide {
    pub body: u32,
    pub hide_at: u64,
    pub rows: &'static [ExitRideRow],
}

/// Per-play exit-ride law. `banks` indexes the ride art (jjfood's
/// body-8 walk bank); demo carries none (its twins are `cel_states`
/// rows — retimed to 4665 for Matt per SPEC §3.2).
pub struct ExitRideProfile {
    pub rides: &'static [ExitRide],
    pub banks: &'static [u16],
}

impl ExitRideProfile {
    /// The ride for `body`, if this play carries one.
    pub fn ride_for_body(&self, body: u32) -> Option<&'static ExitRide> {
        self.rides.iter().find(|r| r.body == body)
    }
}

/// demo — Gary (body 16, hide dispatch 4605) and Matt (body 13, hide
/// dispatch 4830). Gary: the twin cel 16152 takes ONE +21 px step right
/// ON the hide tick (thing (116,59) → (137,59); the TL lands at
/// (328,85) — the +1 of the golden ΔTL is the 16102→16152 census-anchor
/// delta, so dy is 0: probe-verified, SPEC R3) — one visible frame,
/// hidden from 4606 (the landed deferral). Matt: +41 px @4830 then
/// +104 px cumulative @4845 (stepped, not linear; his art swap is the
/// `cel_data.rs` 4665 retime) — the 4845 row and the 4860 hide are
/// past the demo capture boundary (act end 4830) and never render;
/// carried for byte-truth (SPEC R1).
pub static DEMO: ExitRideProfile = ExitRideProfile {
    rides: &[
        ExitRide {
            body: 16,
            hide_at: 4606, // dispatch+1: the landed deferral, byte-exact
            rows: &[ExitRideRow { tick: 4605, dx: 21, dy: 0, bank: None }],
        },
        ExitRide {
            body: 13,
            hide_at: 4860, // golden f184 (4860) hidden; unrenderable, truth
            rows: &[
                ExitRideRow { tick: 4830, dx: 41, dy: 0, bank: None },
                ExitRideRow { tick: 4845, dx: 104, dy: 0, bank: None },
            ],
        },
    ],
    banks: &[],
};

/// jjfood — JJ (body 8, hide dispatch 5595). The W53 implementer probe
/// invalidated the w51 ride ids (SPEC R4: "if the implementer's probes
/// disagree, re-census — never silently swap ids"): the full body-8
/// re-census (all 120+ pieces, this directory's instrument) shows the
/// golden NEVER rides the walk bank — at 5556–5589 JJ HOLDS THE PARK
/// (the fam-3 pose the landed family law already draws: the pre rows
/// sat at/below the 8.066 floor, and the slot-cel experiment proved
/// the family composite is NOT reproducible by a bare action_cel —
/// the first post2 A/B worsened 5571/5589 +0.54 each and was pulled).
/// The golden's only ride beats:
///   5601  8354 @ (414,65) 0.941/0.949 — the +50 MIRROR of the pose,
///         +9 px right (TL 414 = 283+131) — exactly 5556+45 ticks (the
///         WALK_SLOT_HOLD beat survives as the mirror flip);
///   5616  8354 @ (477,65) 0.924/0.939 — the +63 px τ=2 stride
///         (TL 477 = 346+131);
///   5631  hidden (junk only through f00386).
/// The w51 "+16 px at 5571 / hold at 5589" steps were the 8104-anchor
/// illusion of the in-place art flip; the "8104/8154 walk-cycle" ids
/// were its shadow locks. Rows: the two ride beats only — the family
/// law keeps 5541–5589 byte-for-byte, and the hide clears the slot.
pub static JJFOOD: ExitRideProfile = ExitRideProfile {
    rides: &[ExitRide {
        body: 8,
        hide_at: 5631,
        rows: &[
            // The ride: the +50 MIRROR of the fam-3 pose carrying the
            // translation. Record-space deltas vs the park (262,39):
            // TL 414 = 283+131, TL 477 = 346+131 (the 8354 anchor).
            ExitRideRow { tick: 5601, dx: 21, dy: 0, bank: Some(0) },
            ExitRideRow { tick: 5616, dx: 84, dy: 0, bank: Some(0) },
        ],
    }],
    banks: &[8354],
};

/// Play-keyed profile selection (the WalkProfile / mouth filename
/// convention). `None` = no ride streams: both hooks no-op and the
/// play stays byte-frozen (bioclass/005/philned — the hard byte gates).
pub fn profile_for(script: &std::path::Path) -> Option<&'static ExitRideProfile> {
    let name = script
        .file_name()
        .map(|n| n.to_string_lossy().to_lowercase())
        .unwrap_or_default();
    if name.contains("jjfood") {
        Some(&JJFOOD)
    } else if name.contains("demo") {
        Some(&DEMO)
    } else {
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn profiles_are_play_keyed_like_the_walk_law() {
        assert!(profile_for(std::path::Path::new("/x/demo.hhi")).is_some());
        assert!(profile_for(std::path::Path::new("/x/DEMO.HHI")).is_some());
        assert!(profile_for(std::path::Path::new("/x/jjfood.hhi")).is_some());
        for play in ["bioclass.hhi", "005.hhi", "philned.hhi"] {
            assert!(
                profile_for(std::path::Path::new(&format!("/x/{play}"))).is_none(),
                "{play} must stay on the frozen path (the byte gates)"
            );
        }
    }

    /// The streams carry the SPEC §3.1 census rows (the probe-corrected
    /// port-space scalars — see the module doc: the per-cel census
    /// spaces + the R3 frame-probe gate). Do not re-derive by hand:
    /// w51-walk hides_raw.json + w52-exitrides §1 are the source, the
    /// TL gate is the authority.
    #[test]
    fn streams_carry_the_spec_rows_verbatim() {
        let demo = profile_for(std::path::Path::new("/x/demo.hhi")).unwrap();
        let gary = demo.ride_for_body(16).expect("Gary carried");
        assert_eq!(gary.hide_at, 4606, "the landed deferral as data");
        assert_eq!(gary.rows.len(), 1);
        assert_eq!(
            (gary.rows[0].tick, gary.rows[0].dx, gary.rows[0].dy, gary.rows[0].bank),
            (4605, 21, 0, None),
            "one +21 px step ON the hide tick (TL (328,85): the +1 is the 16152 anchor)"
        );
        let matt = demo.ride_for_body(13).expect("Matt carried");
        assert_eq!(matt.hide_at, 4860, "golden f184 (4860) hidden");
        let m: Vec<_> = matt.rows.iter().map(|r| (r.tick, r.dx, r.dy, r.bank)).collect();
        assert_eq!(m, vec![(4830, 41, 0, None), (4845, 104, 0, None)]);
        assert!(demo.banks.is_empty(), "demo twins ride cel_states, no bank");

        let jj = profile_for(std::path::Path::new("/x/jjfood.hhi")).unwrap();
        let ride = jj.ride_for_body(8).expect("JJ carried");
        assert_eq!(ride.hide_at, 5631, "golden f385 (5631) hidden");
        let r: Vec<_> = ride.rows.iter().map(|r| (r.tick, r.dx, r.dy, r.bank)).collect();
        assert_eq!(
            r,
            vec![(5601, 21, 0, Some(0)), (5616, 84, 0, Some(0))],
            "the R4 re-census stream: the ONLY ride beats are the +50 MIRROR \
             8354 at +9 px (5601) and the τ=2 stride to +84 (5616); the \
             5541–5589 park holds stay on the family law byte-for-byte \
             (the w51 walk-cycle rows were anchor illusions — see the doc)"
        );
        assert_eq!(jj.banks, &[8354], "the mirrored fam-3 pose carries the ride");
        // Bank indices resolve.
        for row in ride.rows {
            assert!((row.bank.unwrap() as usize) < jj.banks.len());
        }
    }
}
