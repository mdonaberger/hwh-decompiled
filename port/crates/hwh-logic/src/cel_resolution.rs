// law: character→cel + scene→backdrop resolution. Frame-verified
// (readout 006, 2026-10-31) against golden/macos9/sessions/demo-vm-capture
// frames with the corner/MAE method; the load-bearing constants are now
// asm-pinned by readout 009 (placement/anchor: HH16 `10f0:3e52`/`1e8a`;
// id formula: MAIN16 `1050:1e3b`/`1058:02e1`; pin (11,7) = the SCENES
// backdrop anchor convention, corpus-universal). Laws stay [VERIFY] where
// readout 009 keeps them demo-scoped (design=10+slot, the +24 row
// conversion); the playback applier is located (ActionSequence::runStage @
// MAIN16 `1178:03c8`, readout 009 §7) — the cast DB is engine-side —
// ActorTokenInit FUN_1058_025c pulls per-character fields from a DB, and
// ScaledDraw FUN_1118_0691 is the scaled-draw relay whose scale source is
// runtime drag state (MAIN16 `1120:0c34`, readout 009 §6 — no corpus
// law).
//
// MEASURED LAWS (each with its evidence):
//
//  1. ACTORS id space = {design}000 + {X}00 + {YZ}, tiled over four .RF
//     stems by design: ACTORS1 = designs 1-10 (ids 1000-10999, named
//     "Character 1..10 profile" + btn art), ACTORS2 = 11-15 (11000-15999),
//     ACTORS3 = 16-18 (16000-18999), ACTORS4 = 19+ (19000-…).
//
//  2. design = 10 + slot for the demo kid cast — NOT the .hhi bodyType.
//     Evidence: demo slot 6 (Gary) renders design-16 art (frame-exact:
//     ACTORS3#16402 vs f00002/f00080/f00098 — see MEASURED_CELS); demo
//     slot 2 (Lilly) is design-12 art (ACTORS2 12xxx family: blue skin /
//     teal ponytail / striped shirt match; exact cel unresolved — scene 11
//     draws her SCALED, law 5). The doc's
//     `{characterIndex}{poseGroup}{frame}` scheme (HHI_FORMAT.md:90-95)
//     therefore reads characterIndex = 10+slot for this cast, and bodyType
//     selects something else (voice/cast-DB row — asm ticket).
//
//  3. Placement: cel top-left (window) = authored stage position +
//     STAGE_ORIGIN + (anchor_x − PIN_X, anchor_y − PIN_Y). The Im08 header
//     anchor (BE i16 pair at offset 0: anchor_y, anchor_x) minus the pin
//     constant is the cel's window offset. Evidence: design 16, cel 16402
//     (anchor (129,21), 105×221): authored (57,42) → measured (245,77)
//     [= prediction exact, step-1 scan], (64,40) → (252,75) [= exact,
//     step-1, two frames], (58,50) → (247,86) [= pred (246,85), step-3
//     scan]. Pin (11,7) is the SCENES backdrop Im08 anchor convention —
//     corpus-universal (readout 009 §5: every 500×250 SCENES backdrop cel
//     carries anchor_x=11, anchor_y=7; the engine blit adds the header
//     anchor VERBATIM @ HH16 `10f0:3e52`, filled @ `10f0:1e8a`).
//
//  4. pose → X band: measured rows pose 1 → X=4 (Gary's staged pose in
//     every demo shot), pose 2 → X=8 (Lilly's histogram family). X for
//     other poses is UNMEASURED — no invented rows; the resolver misses
//     and the walk records the gap. YZ (frame-in-band) is animation state
//     (the 16xxx band carries 7-15 YZ frames per X band — mouth/talk
//     variants); v0 pins whole cel ids, no frame law.
//
//  5. ScaledDraw: scene 11's bathroom draws the actor proportionally
//     LARGER than any 12xxx cel at 1:1 (head/shoulder width ratio ≈0.58
//     in-frame vs ≈0.37 in-cel; no 1:1 or mirrored 1:1 template of the
//     band scored under the junk floor). The engine has a scaled draw
//     relay (FUN_1118_0691, module_utility.cpp:1717-1721) — the scale
//     source (per-scene? per-position?) is an asm-ticket question. v0
//     composes 1:1 and records the gap; the first-shot gate (scene 14)
//     is 1:1 frame-exact.
//
//  6. Actor cel palettes render through realized clut 999 — frame-exact
//     on Gary; the per-file `clut` 999 resources inside ACTORS*.RF (16-bit
//     Mac RGB) produce DIFFERENT art (e.g. 16402 → yellow-sweater
//     sunglasses variant) and are NOT the playback palette. Silhouette-
//     shaped Im08s (solid-index fills under 999) exist in the bands —
//     their role is unpinned (asm ticket).
//
//  7. SCENES stems by backdrop cel id: SCENES1 = 110-293, SCENES2 =
//     350-523, SCENES3 = 530-663 (corpus census; partition [VERIFY]).
#![allow(dead_code)]

use hwh_assets::{Assets, Im08Image};

/// The placement pin (law 3): anchor − pin = the cel's window offset.
/// (11,7) = the SCENES backdrop Im08 anchor convention — a corpus-universal
/// constant, not a one-design measurement (readout 009 §5: every 500×250
/// SCENES backdrop cel carries anchor_x=11, anchor_y=7; the engine blit
/// adds the header anchor VERBATIM @ HH16 `10f0:3e52`, filled from the
/// Im08 header dword 0 @ `10f0:1e8a`).
pub const PIN_X: i32 = 11;
pub const PIN_Y: i32 = 7;

/// design = 10 + slot (law 2). [VERIFY] demo-scoped: the engine's id law
/// is `charId×1000 + variant×100 + pose(+50 talking)` (MAIN16 `1050:1e3b`,
/// preload family `1058:02e1` — readout 009 §4); the `+10` slot→charId
/// conversion site was not isolated (vtable/api-dispatched) and stays a
/// demo-cast regularity (ids 1..12 → designs 11..22, slots == displayIds).
pub const DESIGN_SLOT_OFFSET: i32 = 10;

/// One measured actor cel row (law 4): the resolved id for a
/// (slot, pose) query. Rows are added ONLY from frame evidence.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MeasuredCel {
    pub slot: i16,
    pub pose: i16,
    pub stem: &'static str,
    pub id: u32,
}

/// The measured cel table (law 4).
const MEASURED_CELS: &[MeasuredCel] = &[
    // Gary, pose 1 (the demo's staged pose in every scene-14/20 shot):
    // frame-exact vs f00002 tl(245,77) MAE 12.57; f00098 tl(252,75) MAE
    // 16.32; f00080 tl(247,86) MAE 28.56 (step-3 scan, counter/couch
    // occlusion included in score).
    MeasuredCel { slot: 6, pose: 1, stem: "ACTORS3", id: 16402 },
];

/// A resolved, ready-to-compose actor cel with its window offset (law 3).
pub struct ResolvedCel {
    pub image: Im08Image,
    pub offset: (i32, i32),
}

/// The ACTORS stem for a 4/5-digit cel id (law 1). [VERIFY] partition.
pub fn actors_stem(id: u32) -> Option<&'static str> {
    match id {
        1000..=10999 => Some("ACTORS1"),
        11000..=15999 => Some("ACTORS2"),
        16000..=18999 => Some("ACTORS3"),
        19000..=29999 => Some("ACTORS4"),
        _ => None,
    }
}

/// The SCENES stem for a backdrop cel id (law 7). [VERIFY] partition.
pub fn scene_stem(id: u32) -> Option<&'static str> {
    match id {
        100..=349 => Some("SCENES1"),
        350..=529 => Some("SCENES2"),
        530..=699 => Some("SCENES3"),
        _ => None,
    }
}

/// The design band for a cast slot (law 2); `None` outside the id space.
pub fn design_of_slot(slot: i16) -> Option<u32> {
    let d = DESIGN_SLOT_OFFSET + slot as i32;
    if (1..=39).contains(&d) {
        Some(d as u32)
    } else {
        None
    }
}

/// The resolver: decode + the measured-cel law. Missing rows are counted
/// in `misses` — the walk's honest gap report (never invented).
pub struct CelResolver<'a> {
    assets: &'a Assets,
    /// (slot, pose) queries that had no measured row or failed decode.
    pub misses: Vec<(i16, i16)>,
    /// The five MAIN.RF theater chrome strips, loaded once (session-static:
    /// the theater-view constructor loads them once, readout 000 §3).
    /// `None` = a strip decode miss — compose skips chrome and the
    /// first-shot gate's chrome line assertion fails on it (never invented).
    pub chrome: Option<hwh_host::TheaterChrome>,
    /// The frozen caption atlas (font.bin, readout 002 §2), loaded once.
    /// `None` = the oracle input was absent or malformed — captions are
    /// skipped and the walk reports the gap (never an invented glyph).
    pub font: Option<hwh_assets::GlyphAtlas>,
    /// True when the font atlas failed to load (walk stats line).
    pub font_miss: Option<String>,
}

impl<'a> CelResolver<'a> {
    pub fn new(assets: &'a Assets) -> CelResolver<'a> {
        let (font, font_miss) = match assets.font_atlas() {
            Ok(atlas) => (Some(atlas), None),
            Err(e) => (None, Some(e)),
        };
        CelResolver {
            assets,
            misses: Vec::new(),
            chrome: hwh_host::TheaterChrome::load(assets),
            font,
            font_miss,
        }
    }

    /// The scene backdrop cel (clut-999 realized, composed opaquely).
    pub fn scene_backdrop(&mut self, cel: u32) -> Option<Im08Image> {
        let stem = scene_stem(cel)?;
        self.assets.im08(stem, cel as i16)
    }

    /// The scene dressing cel (row×10+1): engine site MAIN16
    /// `1178:1009..1023` — `[this+0x2c] = row×10+1` when the scene-has-
    /// overlay flag is set, else the unused marker 1 (readout 000 §3). The
    /// port keys on cel-exists: an absent cel (scene 68 and any scene
    /// without overlay art) → `None` → no dressing. The returned offset is
    /// the cel's RAW Im08 anchor — NO pin subtraction: the dressing window
    /// dest is `DRESSING_ORIGIN + anchor` and the (59,14) origin ≡
    /// STAGE_ORIGIN − (11,7) already folds the pin in (readout 000 §5).
    pub fn scene_dressing(&mut self, cel: u32) -> Option<ResolvedCel> {
        let stem = scene_stem(cel)?;
        let image = self.assets.im08(stem, cel as i16)?;
        let (ax, ay) = self.anchor_of(stem, cel)?;
        Some(ResolvedCel {
            image,
            offset: (ax, ay),
        })
    }

    /// The actor cel for (slot, pose): measured table → id → decode +
    /// anchor offset (law 3). Unmeasured queries return `None` and are
    /// recorded in `misses` — never invented.
    pub fn actor_cel(&mut self, slot: i16, pose: i16) -> Option<ResolvedCel> {
        let row = MEASURED_CELS.iter().find(|r| r.slot == slot && r.pose == pose);
        let resolved = row.and_then(|r| {
            let image = self.assets.im08(r.stem, r.id as i16)?;
            let (ax, ay) = self.anchor_of(r.stem, r.id)?;
            Some(ResolvedCel {
                image,
                offset: (ax - PIN_X, ay - PIN_Y),
            })
        });
        if resolved.is_none() {
            self.misses.push((slot, pose));
        }
        resolved
    }

    /// The Im08 header anchor (BE i16 pair @0: anchor_y, anchor_x) read
    /// from the live resource bytes (hwh-assets::im08 header law).
    fn anchor_of(&self, stem: &str, id: u32) -> Option<(i32, i32)> {
        let rf = self.assets.rf(stem).ok()?;
        let res = rf.find("Im08", id as i16)?;
        let data = rf.data_of(res)?;
        if data.len() < 8 {
            return None;
        }
        let ay = i16::from_be_bytes([data[0], data[1]]) as i32;
        let ax = i16::from_be_bytes([data[2], data[3]]) as i32;
        Some((ax, ay))
    }
}

/// The window offset for a resolved cel (law 3) — free function so
/// `dispatch::recompose` reads it without touching resolver internals.
pub fn window_offset_of(cel: &ResolvedCel) -> (i32, i32) {
    cel.offset
}
