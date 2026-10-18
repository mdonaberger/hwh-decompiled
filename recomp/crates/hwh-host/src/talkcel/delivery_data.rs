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

/// jjfood body 3 — the delivery window (t4341 → the 4590 walk release).
pub static JJFOOD: &[DeliveryFamStream] = &[DeliveryFamStream {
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
}];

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
