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
//!
//! W50 phone carry (target/w49-phone FINDINGS §§2/§5.2, inventory12/13
//! anchors): body 13's arcade face (eye 13117 (96,39), the one 13132
//! (101,66) flap beat at 1800, closed by 1860) and body 12's bedroom
//! faces (12117 (112,34) / 12110 (114,32) eyes, the 12137 (114,59)
//! bedroom2 flap at 2250, 12144 (116,61) open through bedroom3). Body
//! 16's couch1/couch2 windows carry NO rows — the couch face is baked —
//! but couch3 does (this lane's probe_couch3.py: the w49 census sampled
//! the window head only): eye 16113 thing (131,63) from 2865, the t2912
//! flip to the lean eyes 16115 thing (97,54); no mouth (baked) anywhere
//! in the phone act.

use super::{FaceEv, FaceThingStream};

/// demo — the w47 hallway + w49-phone census face things (bodies 16/13,
/// plus body 12's bedroom windows from the W50 phone carry).
pub static DEMO: &[FaceThingStream] = &[
    FaceThingStream {
        body: 16,
        evs: &[
            // W50 couch3 carry (probe_couch3.py, this lane): the couch
            // face is BAKED in couch1/couch2 (best junk ≤0.59, re-verified
            // on f00004/10/16/80/87) but couch3 draws overlays: eye 16113
            // @ (304,90) — thing (131,63) = measured TL − anchor (173,27)
            // — from the window head, switching at the t2912 flip to eye
            // 16115 @ (271,82) — thing (97,54), the −26 LEAN offset (the
            // same geometry as the hallway window-B lean). NO mouth
            // anywhere in the phone act (the mouth band never locks —
            // the baked mouth shows).
            FaceEv {
                tick: 2865,
                eye: Some(16113),
                mouth: None,
                eye_thing: (131, 63),
                mouth_thing: (123, 54),
            },
            FaceEv {
                tick: 2912,
                eye: Some(16115),
                mouth: None,
                eye_thing: (97, 54),
                mouth_thing: (123, 54),
            },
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
            // W50 phone carry (target/w49-phone FINDINGS §2/§5.2): the
            // arcade window's face — eye 13117 @ (310,102) locked at
            // every census tick 1501–1860, thing (214,63) (measured TL −
            // anchor (96,39), inventory13.json). The mouth is closed
            // 1470–1710 except ONE flap beat: open 13132 @ (316,132)
            // 0.9982 at 1800 (thing (215,66) = TL − anchor (101,66)),
            // closed again by 1860 — carried at census granularity, the
            // boundaries within (1710,1800)→(1800,1860).
            FaceEv {
                tick: 1470,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1800,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1860,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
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
    // W50 phone carry: body 12 (Lily, the bedroom phone — the w49-phone
    // census §§2/§5.2; her first stream rows). Anchors (inventory12.json):
    // 12117 (112,34) · 12110 (114,32) · 12137 (114,59) · 12144 (116,61).
    // The unused mouth column carries the window's body thing, the
    // established convention. The couch windows (body 16) carry NO face
    // rows — the couch figure's face is fully baked (best junk 0.39) and
    // body 16's stream correctly has no pre-3242 events.
    FaceThingStream {
        body: 12,
        evs: &[
            // bedroom1 (1035-1469): eye 12117 @ (296,84) 0.9987 — thing
            // (184,50), +3/−1 px off the body thing (the census Δ; the
            // carry records the measured TL). Mouth none at 1095/1335.
            FaceEv {
                tick: 1035,
                eye: Some(12117),
                mouth: None,
                eye_thing: (184, 50),
                mouth_thing: (181, 51),
            },
            // bedroom2 (2025-2444): eye 12110 @ (309,93) 0.9989 — thing
            // (195,61). Mouth none at 2025.
            FaceEv {
                tick: 2025,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            // 2250: the flap's ON frame — open 12137 @ (310,119) 0.9943
            // (thing (196,60)); the beat sits inside (2025,2250), carried
            // hold-last-state to the window end (FINDINGS §5.3).
            FaceEv {
                tick: 2250,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            // bedroom3 (2715-2864): eye 12117 @ (301,87) 0.9988 — thing
            // (189,53); mouth open 12144 @ (306,113) 0.9932 — thing
            // (190,52).
            FaceEv {
                tick: 2715,
                eye: Some(12117),
                mouth: Some(12144),
                eye_thing: (189, 53),
                mouth_thing: (190, 52),
            },
        ],
    }, // 12 census rows,
];
