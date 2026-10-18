//! W48-DEMOPRES demo face-thing data-carry — DO NOT hand-edit without
//! re-deriving from the census.
//!
//! Source: the w47 demo presence-art census (target/w47-demopres,
//! `layers_golden.json` — masked doorway-NCC eye/mouth locks ≥0.99, the
//! FINDINGS §2–§3 tables) joined by tick, the same G1-join discipline as
//! mouth_data.rs. Each event = the FIRST census frame showing the state;
//! the WHOLE ROW (eye + mouth + things) holds between events (the golden
//! is pixel-static inside every window).
//!
//! The `*_thing` TLs are the face-thing positions in record+K space,
//! derived as `measured TL − piece anchor` (inventory.json anchors —
//! 16113 (173,27) · 16115 (174,28) · 16119 (174,27) · 16140 (181,61) ·
//! 16143 (181,61) · 16132 (181,60) · 13167 (102,38) · 13163 (102,39) ·
//! 13160 (101,37)). This RESOLVES the FINDINGS' face-thing note: with the
//! true piece anchors, Gary's window-A eyes sit exactly on his body thing
//! (175,73) — the (+26,0) "face-thing offset" was an anchor-table
//! artifact — and the only real per-window moves are the line-13 LEAN
//! (eyes (149,73), mouth (152,72) — the 16302 body art's face sits left)
//! and Matt's talk cel (eyes (191,66) — the 13252 reach art's face sits
//! right). The data carry sidesteps any thing-offset law.
//!
//! Twin-ambiguous ids recorded at the LOWEST id + flagged here (the w40
//! G6 rule): Gary's eyes lock identically as {16113,16213,16313,16413}
//! (the m1 decade kept; 16313 = its fam-3 twin — w42's ids); Matt's rest
//! eye locks identically as {13160,13260,13360,13460} (13160 kept; 13460
//! = its fam-4 twin). Flap off-rows (the census "absent" mouth rows,
//! NCC-junk ≤0.61 at shifted TLs) are carried as `mouth: None` — the
//! baked closed mouth shows (the w40 G2 silent-state class). The exit
//! frames (Gary 4605, Matt 4830) lock NO eye piece (best 0.57-0.59
//! junk-class) — the eye column drops to None there.
//!
//! Gary's mouth flap inside his line 17 is carried at census granularity
//! (absent 4230/4260/4590, present 16132 at 4500) — FINDINGS open thread
//! 3's "carry as data OR hold"; every pinned census tick matches.

use super::{FaceEv, FaceThingStream};

/// demo — the w47 hallway census face things (bodies 16/13).
pub static DEMO: &[FaceThingStream] = &[
    FaceThingStream {
        body: 16,
        evs: &[
            // Window A (3242-3764 staging + entry idle): eyes 16113 @
            // (348,100), mouth 16140 @ (356,134) — things (175,73)/(175,73).
            FaceEv {
                tick: 3242,
                eye: Some(16113),
                mouth: Some(16140),
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // Window B (3765-3944 his line 13, the 16302 lean): eyes
            // 16115 @ (323,101), mouth 16143 @ (333,133) — things
            // (149,73)/(152,72). Eyes HOLD this state through Matt's
            // line (observed t3945, NCC 0.9981).
            FaceEv {
                tick: 3765,
                eye: Some(16115),
                mouth: Some(16143),
                eye_thing: (149, 73),
                mouth_thing: (152, 72),
            },
            // t3945: the mouth returns to the closed patch AT THE LEANED
            // thing (observed 16140 @ (333,133) — thing (152,72), not
            // the rest thing). The eyes HOLD the lean state (observed
            // 16115 @ (323,101), NCC 0.9981) — the row restates both.
            FaceEv {
                tick: 3945,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (149, 73),
                mouth_thing: (152, 72),
            },
            // Window C (4095-4229 his line 15): eyes 16119 @ (349,100),
            // mouth 16132 @ (356,133) — back to the rest thing (175,73).
            FaceEv {
                tick: 4095,
                eye: Some(16119),
                mouth: Some(16132),
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // Window A again (4230-4604): the line-15 eyes HOLD one more
            // census frame (observed 16119 @ (349,100), NCC 0.9979 at
            // t4230) while the flap goes OFF (census junk ≤0.61 — the
            // baked mouth shows).
            FaceEv {
                tick: 4230,
                eye: Some(16119),
                mouth: None,
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // 4260: the A-state eyes are back (observed 16113 @ (348,100),
            // NCC 0.9985 — the 16119→16113 flip lands in (4230,4260]);
            // the mouth holds OFF.
            FaceEv {
                tick: 4260,
                eye: Some(16113),
                mouth: None,
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // 4500: the flap's ON frame (observed 16132 @ (356,133),
            // NCC 0.9941) — census-granularity flap data.
            FaceEv {
                tick: 4500,
                eye: Some(16113),
                mouth: Some(16132),
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // 4590: the flap's OFF frame again (census junk).
            FaceEv {
                tick: 4590,
                eye: Some(16113),
                mouth: None,
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
            // 4605 (the exit twin tick): NO eye overlay is locked on the
            // 16152 exit frame (best 16160 @0.589 junk) — drop the eyes.
            FaceEv {
                tick: 4605,
                eye: None,
                mouth: None,
                eye_thing: (175, 73),
                mouth_thing: (175, 73),
            },
        ],
    }, // 12 census rows,
    FaceThingStream {
        body: 13,
        evs: &[
            // 3765 (his rest, Gary's line 13): eyes 13167 @ (276,102) —
            // thing (174,64), his body thing. NO mouth anywhere (baked).
            FaceEv {
                tick: 3765,
                eye: Some(13167),
                mouth: None,
                eye_thing: (174, 64),
                mouth_thing: (174, 64),
            },
            // 3945 (HIS line 14, the 13252 talk art): eyes 13163 @
            // (293,105) — thing (191,66), the reach art's face position.
            FaceEv {
                tick: 3945,
                eye: Some(13163),
                mouth: None,
                eye_thing: (191, 66),
                mouth_thing: (174, 64),
            },
            // 4230 (rest again — "Me too!" + his line 18): eyes 13160 @
            // (275,101) — the rest thing (174,64). Twin flag: 13460 = the
            // fam-4 byte twin of 13160 (recorded at the lowest id).
            FaceEv {
                tick: 4230,
                eye: Some(13160),
                mouth: None,
                eye_thing: (174, 64),
                mouth_thing: (174, 64),
            },
            // 4830 (the exit twin tick): no eye piece locks on the 13352
            // exit frame (best 13167 @0.567 junk) — drop the eyes.
            FaceEv {
                tick: 4830,
                eye: None,
                mouth: None,
                eye_thing: (174, 64),
                mouth_thing: (174, 64),
            },
        ],
    }, // 12 census rows,
];
