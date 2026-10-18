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
//! 16's couch3 rows (this wave's probe_couch3.py: the w49 census sampled
//! the window head only): eye 16113 thing (131,63) from 2865, the t2912
//! flip to the lean eyes 16115 thing (97,54).
//!
//! W52 PHONE-FACE carry (target/w51-phonefine, `spec_rows.tsv` — 73
//! frame-true rows, extend-only): the w49 "baked couch face" doctrine
//! was a search-window clip artifact — the couch overlays sit at
//! x ≈ thing+181–188, outside the w49 +140 face cap. EVERY phone figure
//! draws eye+mouth overlays and every mouth runs a flap cadence the
//! landed rows held as one state or none: the couch figure carries
//! eye+mouth in ALL THREE couch windows (couch1 eye 16119 (124,65) /
//! mouth thing (123,66); couch2 16113 (125,73) / (124,74); couch3 gains
//! the measured mouth column (130,64) pre-flip, (100,53) post-flip),
//! with frame-true beats couch 16140–16144 · arcade 13131–13134 ·
//! bedroom 12132–12144 (every lock ≥ 0.9932, per-window mouth thing).
//! Three landed holds are superseded BY EXTENSION (boundary rows after
//! the landed row, never edits): bedroom2 closes at 2265, arcade at
//! 1815, bedroom3 at 2730 plus the 12142 kind rows at 2745/2820. At the
//! three same-tick supersede rows (16: 2865/2912, 13: 1470 — mouths the
//! earlier censuses had as None/baked) the W51 row FOLLOWS the landed
//! row: `MouthProfile::face_at` partition_points to the LAST ev ≤ tick,
//! so the measured row wins and the landed row stays untouched (the w48
//! discipline). Four spec rows are byte-identical to landed rows
//! (12: 1035/2025/2250/2715; 13: 1800) and are not duplicated. The
//! unused mouth column on None rows carries the window's census thing
//! (the landed convention).

use super::{FaceEv, FaceThingStream};

/// demo — the w47 hallway + w49-phone census face things (bodies 16/13,
/// plus body 12's bedroom windows from the W50 phone carry).
pub static DEMO: &[FaceThingStream] = &[
    FaceThingStream {
        body: 16,
        evs: &[
            // W52 PHONE-FACE (target/w51-phonefine spec_rows.tsv): the
            // couch figure draws eye+mouth overlays in ALL THREE couch
            // windows — the W50 "couch1/couch2 baked, no mouth anywhere"
            // reading was a +140 search-window clip artifact (the couch
            // overlays live at x ≈ thing+181–188; W51's +230 re-sweep
            // locks every row ≥ 0.9932). couch1: eye 16119 @ (298,92) —
            // thing (124,65) — through the window, mouth at thing
            // (123,66) with the flap beats 16144@930 · 16141@960/990 ·
            // 16143@1005 (rest 16140).
            FaceEv {
                tick: 315,
                eye: Some(16119),
                mouth: Some(16140),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 930,
                eye: Some(16119),
                mouth: Some(16144),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 945,
                eye: Some(16119),
                mouth: Some(16140),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 960,
                eye: Some(16119),
                mouth: Some(16141),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 975,
                eye: Some(16119),
                mouth: Some(16140),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 990,
                eye: Some(16119),
                mouth: Some(16141),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 1005,
                eye: Some(16119),
                mouth: Some(16143),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            FaceEv {
                tick: 1020,
                eye: Some(16119),
                mouth: Some(16140),
                eye_thing: (124, 65),
                mouth_thing: (123, 66),
            },
            // couch2 (2445-2714): eye 16113 @ (298,100) — thing (125,73)
            // — mouth thing (124,74), beats 16142@2595 · 16141@2625/2670
            // · 16143@2640/2685.
            FaceEv {
                tick: 2445,
                eye: Some(16113),
                mouth: Some(16140),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2595,
                eye: Some(16113),
                mouth: Some(16142),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2625,
                eye: Some(16113),
                mouth: Some(16141),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2640,
                eye: Some(16113),
                mouth: Some(16143),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2670,
                eye: Some(16113),
                mouth: Some(16141),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2685,
                eye: Some(16113),
                mouth: Some(16143),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            FaceEv {
                tick: 2700,
                eye: Some(16113),
                mouth: Some(16140),
                eye_thing: (125, 73),
                mouth_thing: (124, 74),
            },
            // W50 couch3 carry (probe_couch3.py, this lane): eye 16113
            // @ (304,90) — thing (131,63) = measured TL − anchor
            // (173,27) — from the window head, switching at the t2912
            // flip to eye 16115 @ (271,82) — thing (97,54), the −26 LEAN
            // offset (the same geometry as the hallway window-B lean).
            // The W50 "baked in couch1/couch2, NO mouth anywhere" reading
            // was the same clip artifact — REFUTED by W51: the measured
            // mouth rows follow at the same ticks and WIN the face_at
            // tie (last ev ≤ tick); the landed rows stay untouched.
            FaceEv {
                tick: 2865,
                eye: Some(16113),
                mouth: None,
                eye_thing: (131, 63),
                mouth_thing: (123, 54),
            },
            // W51 couch3 mouth column (supersedes the landed None at the
            // same tick): rest 16140 @ (311,125) — thing (130,64) =
            // TL − anchor (181,61); beats 16142@2880.
            FaceEv {
                tick: 2865,
                eye: Some(16113),
                mouth: Some(16140),
                eye_thing: (131, 63),
                mouth_thing: (130, 64),
            },
            FaceEv {
                tick: 2880,
                eye: Some(16113),
                mouth: Some(16142),
                eye_thing: (131, 63),
                mouth_thing: (130, 64),
            },
            FaceEv {
                tick: 2895,
                eye: Some(16113),
                mouth: Some(16140),
                eye_thing: (131, 63),
                mouth_thing: (130, 64),
            },
            FaceEv {
                tick: 2912,
                eye: Some(16115),
                mouth: None,
                eye_thing: (97, 54),
                mouth_thing: (123, 54),
            },
            // W51 lean-row mouth (supersedes the landed None at the same
            // tick): mouth thing (100,53); the post-flip flap cycle
            // 16144@2912 · 16140@2925/2970/3060/3090/3120 · 16142@2940/
            // 2985 · 16141@2955/3030/3075 · 16143@3105.
            FaceEv {
                tick: 2912,
                eye: Some(16115),
                mouth: Some(16144),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 2925,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 2940,
                eye: Some(16115),
                mouth: Some(16142),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 2955,
                eye: Some(16115),
                mouth: Some(16141),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 2970,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 2985,
                eye: Some(16115),
                mouth: Some(16142),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3030,
                eye: Some(16115),
                mouth: Some(16141),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3060,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3075,
                eye: Some(16115),
                mouth: Some(16141),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3090,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3105,
                eye: Some(16115),
                mouth: Some(16143),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
            },
            FaceEv {
                tick: 3120,
                eye: Some(16115),
                mouth: Some(16140),
                eye_thing: (97, 54),
                mouth_thing: (100, 53),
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
            // anchor (96,39), inventory13.json). The W50 "closed
            // 1470–1710 except ONE flap beat at 1800" reading was census
            // granularity — W51's frame sweep rows the whole cadence
            // below (13131/13132/13134 beats, rest None at thing
            // (215,64)); the landed rows stay untouched and the W51 row
            // at 1470 supersedes the landed None at the same tick (the
            // face_at tie goes to the last ev).
            FaceEv {
                tick: 1470,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            // W51 arcade cadence (spec_rows.tsv): the golden mouth is
            // OPEN at the window head — 13132 @ (316,132) 0.9982, thing
            // (215,66) = TL − anchor (101,66).
            FaceEv {
                tick: 1470,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1485,
                eye: Some(13117),
                mouth: Some(13131),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1501,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1515,
                eye: Some(13117),
                mouth: Some(13131),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1530,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1545,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1560,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1575,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1590,
                eye: Some(13117),
                mouth: Some(13131),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1620,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1665,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1680,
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
            // W51: the golden is CLOSED at 1815 (f00047) — the landed
            // (1800, 13132) hold overdraws; superseded by extension.
            FaceEv {
                tick: 1815,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1860,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            // W51: the cadence continues past the landed 1860 close —
            // 13132@1890 · closed 1905 · 13131@1937 · 13134@1950 (the
            // wide beat) · closed 1965 · 13132@1995 · closed 2010 to
            // the window end.
            FaceEv {
                tick: 1890,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1905,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1937,
                eye: Some(13117),
                mouth: Some(13131),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1950,
                eye: Some(13117),
                mouth: Some(13134),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 1965,
                eye: Some(13117),
                mouth: None,
                eye_thing: (214, 63),
                mouth_thing: (215, 64),
            },
            FaceEv {
                tick: 1995,
                eye: Some(13117),
                mouth: Some(13132),
                eye_thing: (214, 63),
                mouth_thing: (215, 66),
            },
            FaceEv {
                tick: 2010,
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
    // The unused mouth column carries the window's census thing, the
    // established convention. W51 refuted the W50 "couch face fully
    // baked" reading (a +140 search-window clip artifact — the couch
    // overlays live at x ≈ thing+181–188): body 16 now carries
    // couch1/couch2 face rows from 315/2445 (see that stream).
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
            // W51 bedroom1 cadence (spec_rows.tsv): 12132 @ (302,112)
            // 0.9942 at 1170 — thing (185,49) — closed 1185, 12142 @
            // 1425, closed 1440 to the window end.
            FaceEv {
                tick: 1170,
                eye: Some(12117),
                mouth: Some(12132),
                eye_thing: (184, 50),
                mouth_thing: (185, 49),
            },
            FaceEv {
                tick: 1185,
                eye: Some(12117),
                mouth: None,
                eye_thing: (184, 50),
                mouth_thing: (181, 51),
            },
            FaceEv {
                tick: 1425,
                eye: Some(12117),
                mouth: Some(12142),
                eye_thing: (184, 50),
                mouth_thing: (185, 49),
            },
            FaceEv {
                tick: 1440,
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
            // (thing (196,60)); the beat sits inside (2025,2250). W51:
            // the golden CLOSES at 2265 — the landed hold-last-state
            // overdraws six frames; superseded by extension below (the
            // 12137 beats at 2280/2340/2370/2400, closed between).
            FaceEv {
                tick: 2250,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            FaceEv {
                tick: 2265,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            FaceEv {
                tick: 2280,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            FaceEv {
                tick: 2295,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            FaceEv {
                tick: 2340,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            FaceEv {
                tick: 2355,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            FaceEv {
                tick: 2370,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            FaceEv {
                tick: 2385,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            FaceEv {
                tick: 2400,
                eye: Some(12110),
                mouth: Some(12137),
                eye_thing: (195, 61),
                mouth_thing: (196, 60),
            },
            FaceEv {
                tick: 2415,
                eye: Some(12110),
                mouth: None,
                eye_thing: (195, 61),
                mouth_thing: (192, 62),
            },
            // bedroom3 (2715-2864): eye 12117 @ (301,87) 0.9988 — thing
            // (189,53); mouth open 12144 @ (306,113) 0.9932 — thing
            // (190,52). W51: the golden closes at 2730 and runs 12142
            // (NOT 12144 — the kind correction) at 2745/2820, closed
            // between; superseded by extension below.
            FaceEv {
                tick: 2715,
                eye: Some(12117),
                mouth: Some(12144),
                eye_thing: (189, 53),
                mouth_thing: (190, 52),
            },
            FaceEv {
                tick: 2730,
                eye: Some(12117),
                mouth: None,
                eye_thing: (189, 53),
                mouth_thing: (186, 54),
            },
            FaceEv {
                tick: 2745,
                eye: Some(12117),
                mouth: Some(12142),
                eye_thing: (189, 53),
                mouth_thing: (190, 52),
            },
            FaceEv {
                tick: 2790,
                eye: Some(12117),
                mouth: None,
                eye_thing: (189, 53),
                mouth_thing: (186, 54),
            },
            FaceEv {
                tick: 2820,
                eye: Some(12117),
                mouth: Some(12142),
                eye_thing: (189, 53),
                mouth_thing: (190, 52),
            },
            FaceEv {
                tick: 2835,
                eye: Some(12117),
                mouth: None,
                eye_thing: (189, 53),
                mouth_thing: (186, 54),
            },
        ],
    }, // 12 census rows,
];
