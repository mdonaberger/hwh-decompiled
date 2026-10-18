//! W48-DEMOPRES demo art-timeline data-carry — DO NOT hand-edit without
//! re-deriving from the census.
//!
//! Source: the w47 demo presence-art census (target/w47-demopres,
//! `layers_golden.json` — masked doorway-NCC body locks, the FINDINGS
//! §2–§3 tables) joined by tick, the same G1-join discipline as
//! facing_data.rs/mouth_data.rs. Each event = the FIRST census frame
//! showing the state; the record holds between events (the golden is
//! pixel-static inside every window — mean|d| 0.14/0.24 on the f114↔f152
//! and f152↔f167 pairs). The frame is the ABSOLUTE art frame: the
//! mirrored 51-99 twins (3765 rest 13152, the 4605/4830 exit twins —
//! Matt's re-keyed to 4665 by the W53 exit-ride retime) are
//! encoded in the data and the family/mirror law is NOT applied on top.
//!
//! The ids decompose exactly as `{body}{fam}{frame}`:
//! Gary (16): 16402 the couch phone poses (W50 phone carry — his couch
//!   windows; the couch FACE overlays live in mouth/face_data.rs — W51
//!   refuted the "baked couch face" reading, target/w51-phonefine),
//!   16102 idle/line-15
//!   stand, 16302 line-13 lean (HOLDS through Matt's line — t3945 golden
//!   16302 while the port reverted to 16102), 16152 the speech-completion
//!   exit twin at 4605.
//! Matt (13): 13402 the arcade phone pose (W50 phone carry), 13102
//!   walk-in stand (unmirrored, his entry TL), 13152 rest (the W50 walk
//!   fix re-keys it at 3660 — the golden's walk window t3675–3735 draws
//!   the mirrored stand pixel-static; target/w49-demowalk SPEC §2),
//!   13252 the (13,1)→2 talk commit his line 14 (the port's fired value
//!   is lost to the same-tick set_speak_state teardown — the record is
//!   per-draw data, immune to that lifecycle), 13352 his exit twin —
//!   W53-retimed to 4665 (the golden twin parks 165 ticks before the
//!   4830 hide dispatch; target/w52-exitrides SPEC §3.2).
//! Lily (12, W50 phone carry): 12402 the bedroom phone poses (her first
//!   stream rows; body 12 is never staged in the hallway).
//!
//! Ticks before a body's first event carry no state — the frozen family
//! path runs there (the pre-phone title/black rows; data, not law).
//! Between windows a covered body is shot-restaged offstage, so the
//! holds are never drawn.
//!
//! Twin-ambiguous ids: none on the BODY tier (the eye tiers carry them —
//! see mouth/face_data.rs).

use super::CelStateStream;

/// demo — the w47 hallway census art timelines (bodies 16/13).
pub static DEMO: &[CelStateStream] = &[
    CelStateStream {
        body: 16,
        evs: &[
            // W50 phone carry (target/w49-phone FINDINGS §2/§5.1): the
            // couch windows' fam-4 phone pose, full cel (Option A — the
            // split's head/body trims ride the same anchor; the full cel
            // recovers ~97.5% of the split's in-box L1 with zero engine
            // change). Thing (116,56)/(117,64)/(123,54) ride the place
            // ops; each row holds through its window end (the kid is
            // offstage — shot-restaged — between windows, and the stage
            // clears at 3135 before the hallway row retakes 3242).
            (315, 4, 2),   // 16402 — couch1 (thing 116,56)
            (2445, 4, 2),  // 16402 — couch2, Gregy SPEAKING (thing 117,64)
            (2865, 4, 2),  // 16402 — couch3 head (thing 123,54)
            // W50 couch3 flip (probe_couch3.py, this lane): the golden's
            // figure CHANGES at f00100 (t2912; the w49-phone census
            // sampled the window head only) — Gary takes the HALLWAY
            // LEAN art (16302, the same (3765,3,2) row that landed
            // byte-exact; eye 16115 rides the same −26 lean offset at
            // the measured TL) for the "Who does that Matt think he is"
            // beat. The lower body is couch-occluded below ~y200 (zero
            // flip diff), the fam-3 head trim locks thing-exact at
            // (123,54), and the eye geometry decides the unmirrored
            // frame.
            (2912, 3, 2),  // 16302 — couch3 lean (the indignation beat)
            (3242, 1, 2),  // 16102 — staging + entry idle (window A)
            (3765, 3, 2),  // 16302 — his line 13 lean (window B; holds through Matt's line, observed t3945)
            (4095, 1, 2),  // 16102 — his line 15 (window C)
            (4605, 1, 52), // 16152 — the speech-completion exit twin
        ],
    }, // 12 census rows,
    CelStateStream {
        body: 13,
        evs: &[
            // W50 phone carry: the arcade window's fam-4 phone pose
            // (13402 full cel; head trim locks thing+(87,17) EXACT — the
            // +20 x is the trim's crop offset inside the full cel).
            (1470, 4, 2),  // 13402 — the counter phone (thing 215,64; holds to 2025)
            (3645, 1, 2),  // 13102 — the entry stand (pre-walk, own TL)
            // W50 walk-window fix 1 (target/w49-demowalk SPEC §2): the
            // golden draws the MIRRORED stand 13152 pixel-static from
            // t3660 — the 3645 (1,2) hold previously spanned the whole
            // walk window (+0.857/row ×5, the unmirrored facing).
            (3660, 1, 52), // 13152 — the walk/rest twin (walk window t3675–3735 draws this)
            (3765, 1, 52), // 13152 — the rest twin (pre-mirrored; mirror_init instrument)
            (3945, 2, 52), // 13252 — HIS line 14 talk art (the (13,1)→2 commit, as data;
                           //   the census cel is the fam-2 *52* twin — consistent with his
                           //   m6 eye decade: Matt's golden talk window is mirrored)
            (4230, 1, 52), // 13152 — rest again ("Me too!" + his line 18 stay rest art)
            // W53 exit-ride retime (target/w52-exitrides SPEC §3.2, the
            // open w49-demowalk fix 3): the golden twin parks at 4665,
            // 165 ticks BEFORE the 4830 hide dispatch (band 0.9966;
            // 13152 drops to 0.5072). Extend-hold makes the old
            // 4830 row redundant; `cel_state_at(13, 4830)` stays
            // Some((3,52)) by the hold.
            (4665, 3, 52), // 13352 — his exit twin from the park (the ride's art)
        ],
    }, // 12 census rows,
    // W50 phone carry: body 12 (Lily, the bedroom phone — the w49-phone
    // census; her first stream rows; offstage outside her three windows,
    // and never staged in the hallway — the hold past 2865 is never
    // drawn).
    CelStateStream {
        body: 12,
        evs: &[
            (1035, 4, 2), // 12402 — bedroom1 (thing 181,51)
            (2025, 4, 2), // 12402 — bedroom2 (thing 192,62)
            (2715, 4, 2), // 12402 — bedroom3 (thing 186,54)
        ],
    }, // 12 census rows,
];
