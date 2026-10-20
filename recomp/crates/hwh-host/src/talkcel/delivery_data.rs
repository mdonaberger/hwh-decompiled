//! W50 band-B delivery fam-band timeline (target/w50-bandb SPEC §2,
//! Fix A option A: the dedicated static table) — hand-carried with the
//! documented cite; DO NOT hand-edit without re-reading the spec §2/§6.
//!
//! Source: target/w47-bandb/cels.json (the census body-3 band locks:
//! golden 3304 @ (435,61) through the delivery window) + the SPEC §2
//! byte-safety proofs. Consumers (both read-side, stateless):
//!   * select_actor_art — the (family, base_frame) band tier between
//!     the demo cel_states and the record fam (NOT talking-gated: the
//!     golden flips pre-speech — that is the whole defect);
//!   * the mouth-strip draw — the fam override at covered ticks (the
//!     4488 `face 3 2` op write is consistent: fam 3 both sides).
//!
//! Coverage ENDS at the release row (terminal row): the band's (1,1) =
//! 3101 ≡ 3102 byte-identical (md5; the frozen-path identity), and the
//! strip returns to today's op-record law so the tail keeps its fam-3
//! delivery-anchor feed byte-today. The tail (TiffArt's lane) is
//! untouched. Rows 4491–4581 stay hidden behind her stare act's
//! action_cel until the ACTN 307 suppression lands (SPEC §4 — the act
//! lane's co-fix; the draw stays today's, improve-or-hold safe).

use super::DeliveryFamStream;

/// jjfood — the delivery fam-band timelines: body 3 (the W50 band-B
/// delivery window) + body 8 (the W55 JJ fam-pin timeline,
/// target/w54-jjfam).
pub static JJFOOD: &[DeliveryFamStream] = &[
    DeliveryFamStream {
        body: 3,
        evs: &[
            // The delivery band 3304: holds to the release row. First census
            // frame showing the state (no manifest tick inside the
            // (4326,4341] flip interval — nothing left uncollected).
            (4341, 3, 4),
            // The release = her walk tick (`pose 3 8` @4590, `walk_cel 3135`
            // @4591). Coverage ends here for BOTH consumers (see the module
            // doc); the payload restates the frozen-path pixels.
            (4590, 1, 1),
        ],
    },
    DeliveryFamStream {
        body: 8,
        evs: &[
            // The golden's fam3 LEAD (966, one beat ahead of the port's
            // @1020 record write; byte-today from 1020). First census frame
            // showing the state (no manifest tick inside (951,966]).
            (966, 3, 2),
            // In-speech fam2 (8202): the port holds the record's fam3 to 1305.
            (1176, 2, 2),
            // In-speech fam4 (8402): the port holds fam2 to 1515.
            (1431, 4, 2),
            // The long fam3 hold: restates the record/pose fam3 byte-today
            // and repairs the 1521–1551 8354 op_frame-pin skew (golden 8352).
            (1515, 3, 2),
            // Speech 2625–2685 + the fam4 TAIL HOLD past the @2685 face-0
            // stop (golden 8402 through 2721; the frozen path diverges
            // 2691–2721).
            (2625, 4, 2),
            // THE face-0 reset block (8152 mirrored ×69): the port's
            // pose_family latch pins fam3 here — the whole parked/listener
            // defect.
            (2736, 1, 2),
            // In-speech fam4, mirrored (8452; speech 3765–3810).
            (3771, 4, 2),
            // The post-speech fam3 hold: restates the frozen record/pose
            // pixels.
            (3816, 3, 2),
            // The second face-0 block (8152 mirrored); coverage ENDS at
            // the 4590 walk boundary — see the terminal row below.
            (4071, 1, 2),
            // GAP row (fam 0 = sentinel, never returned as a payload): unresolvable
            // boundary [4590,4746) — walk pin to walk_end_restage @4705 to the pocket
            // edge. delivery_fam_at => None; base falls to the record/latch law (the
            // restage fam3), strip falls to mouth_fam (record fam1) — byte-today,
            // per the w55 A/B evidence (2 worsened strip rows +0.2792 otherwise).
            (4590, 0, 0),
            // The sfx pocket (golden 8104 unmirrored; the port's op_frame pin already
            // agrees on frame 4): collects the 5 class ticks 8104→8304.
            (4746, 1, 4),
            // TERMINAL at the band-A boundary (never returned): band A incl. the
            // wave-53 ExitRideStream rows runs the frozen path byte-exact.
            (4821, 1, 4),
        ],
    },
];

/// W53 span (target/w52-span FINDINGS §0b/§3, CONDITION B): philned
/// body 4 — the golden LEADS the record. 4302 (43U) shows from t5030
/// (mid-line-28; pinned (5000,5030] — the manifest row 5015 is still
/// golden 41-variant) while the record fam is 1 until the @5145 flip:
/// the first 8 manifest rows (5030–5135) are not record-expressible.
/// The delivery tier feeds (3,2) directly; the terminal row restates
/// what the (W53-extended) record-fam arm draws from 5145 (fam 3, the
/// frozen 2/52 frame) so the tail is byte-continuous. Phil speaks the
/// whole window (line 28, 4890–5145); the twin law keys off the
/// facing record (4890,false) → U — golden 4302U.
pub static PHILNED: &[DeliveryFamStream] = &[DeliveryFamStream {
    body: 4,
    evs: &[
        (5030, 3, 2), // the golden's 4302 lead (census 5030: 43U 0.584 vs
                      // port 41M; recblock still 41)
        (5145, 3, 2), // the record flip tick ENDS coverage (the delivery_fam_at
                      // law) — the fam arm takes over with the same pixels.
    ],
}];

// The W55 JJ fam-pin timeline rides `JJFOOD` above (the body-8 stream):
// the golden fam timeline 3→2→4→3→4→1→4→3 on its own op beats
// (target/w54-jjfam FINDINGS §4 + spec_rows.json), decoupled from the
// port's op-fire timing exactly the way band-B did. `frame` = the
// golden's base frame; the +50 twin stays the facing/applied-latch law's.
// Play-keyed per body: bioclass/005 have no profile (the hard byte
// gates), philned's and demo's `delivery` slices untouched; zero engine
// moves — `fam_arms`, `mouth_data`, db.rs, the facing records and the
// op-timing law are untouched. Coverage [966,4821) with the fam-0 GAP
// sentinel blanking the unresolvable walk bridge [4590,4746) — each
// consumer's landed fallback serves itself (see the gap row's cite).
// The matched spans ride byte-today restaters ((1515,3,2), (3816,3,2)),
// the pocket row collects the 5 sfx class ticks (8104→8304, 4746–4806),
// and the 4821 terminal row ends coverage at the band-A boundary (see
// the terminal row's cite).
