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
//! mirrored 51-99 twins (3765 rest 13152, the 4605/4830 exit twins) are
//! encoded in the data and the family/mirror law is NOT applied on top.
//!
//! The ids decompose exactly as `{body}{fam}{frame}`:
//! Gary (16): 16102 idle/line-15 stand, 16302 line-13 lean (HOLDS through
//!   Matt's line — t3945 golden 16302 while the port reverted to 16102),
//!   16152 the speech-completion exit twin at 4605.
//! Matt (13): 13102 walk-in stand (unmirrored, his entry TL), 13152 rest,
//!   13252 the (13,1)→2 talk commit his line 14 (the port's fired value
//!   is lost to the same-tick set_speak_state teardown — the record is
//!   per-draw data, immune to that lifecycle), 13352 his exit twin at
//!   4830. His walk window (3675–3764) belongs to the walk lane (FINDINGS
//!   open thread 2 — the record holds the 3645 state until 3765).
//!
//! Ticks before a body's first event (the phone scenes) carry no state —
//! the frozen family path runs there (uncensused; data, not law).
//!
//! Twin-ambiguous ids: none on the BODY tier (the eye tiers carry them —
//! see mouth/face_data.rs).

use super::CelStateStream;

/// demo — the w47 hallway census art timelines (bodies 16/13).
pub static DEMO: &[CelStateStream] = &[
    CelStateStream {
        body: 16,
        evs: &[
            (3242, 1, 2),  // 16102 — staging + entry idle (window A)
            (3765, 3, 2),  // 16302 — his line 13 lean (window B; holds through Matt's line, observed t3945)
            (4095, 1, 2),  // 16102 — his line 15 (window C)
            (4605, 1, 52), // 16152 — the speech-completion exit twin
        ],
    }, // 12 census rows,
    CelStateStream {
        body: 13,
        evs: &[
            (3645, 1, 2),  // 13102 — the entry stand (pre-walk, own TL)
            (3765, 1, 52), // 13152 — the rest twin (pre-mirrored; mirror_init instrument)
            (3945, 2, 52), // 13252 — HIS line 14 talk art (the (13,1)→2 commit, as data;
                           //   the census cel is the fam-2 *52* twin — consistent with his
                           //   m6 eye decade: Matt's golden talk window is mirrored)
            (4230, 1, 52), // 13152 — rest again ("Me too!" + his line 18 stay rest art)
            (4830, 3, 52), // 13352 — his speech-completion exit twin
        ],
    }, // 12 census rows,
];
