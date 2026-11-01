// law: scene composition — backdrop cel + actor cels onto the 640×455 index
// plane through the FUN_10f0 blit family (decomp/src/engine/
// sprite_renderer.cpp:14-15, 79-97; see blit.rs) at the op-18 placement law
// coordinates (placement.rs; HHI_FORMAT.md §4).
//
// Z-order law: the op-18 record's 6th field is the actor's z-order
// (HHI_FORMAT.md:144 worked example `slot 6 at (57, 42), pose 1, mood 3,
// z-order 7`); overlapping pixels resolve to the HIGHER-z cel, ties resolve
// to file/staging order (stable sort — the engine composites records in
// shot order; no decomp counter-evidence, pinned by test here).
//
// The backdrop blits opaquely (no skip index — a scene cel's 255 pixels are
// real art); actor cels blit with the skip-255 transparency law (Im08,
// hwh-assets/src/im08.rs header). Both go through [`crate::blit`], so the
// FUN_10f0_3ef8 any-part-visible result is preserved.
//
// Theater-UI law (readout 000-slow-theater-ui-law, 2026-10-31): compose also
// fills the plane near-black (realized slot 241), blits the scene's dressing
// cel IN FRONT of the actors, and tiles the five MAIN.RF chrome strips
// around the stage in creation order — draw order bottom→top: fill, backdrop,
// actors, dressing, chrome (readout 000 §4).
//
// ACTION-LEGS UNDERLAY law (readout 000 §4, ticket 001): while an actor's
// op-1 action state is up, the caller (`hwh-logic::dispatch::recompose`)
// pushes the X=0 "action legs" cel ({design}003 normal / {design}004
// flipped, `1050:12af-12d7` cel = charId×1000 + (arm ? 4 : 3)) as an EXTRA
// ActorLayer BEFORE the action body at the SAME z — the stable sort below
// preserves push order, so the legs blit beneath the torso-only X=5 body
// at the cel's own Im08 anchor − pin (standard actor law 3; no placement
// change). `compose` itself is layer-agnostic: the underlay is a plain
// actor layer.
//
// EXPR OVERLAY law (readout-1653/000 §4, ticket 001): the eye/brow and
// speech mouth overlays arrive as extra ActorLayers pushed AFTER the body
// at the SAME z (stable sort → adjacent, over the body, UNDER the scene
// dressing — the z=2 records draw body+overlays below SCENES2#351, the
// same order Gary/Matt already use). Each overlay's window dest is the
// standard anchor law with the OVERLAY CEL'S OWN Im08 anchor (eye band
// ~(115–119, 29–35), mouth band ~(118–123, 57–62) for design 12 — read
// from the resource bytes at resolution time, never hard-coded).
#![allow(dead_code)]

use crate::blit::blit_indices;
use crate::framebuffer::Framebuffer;
use crate::placement::{stage_to_window, STAGE_ORIGIN};
use hwh_assets::{Assets, GlyphAtlas, Im08Image};

/// One drawable actor layer: a decoded cel at a stage position with a
/// z-order (the op-18 record fields; pose/mood select the cel upstream).
pub struct ActorLayer {
    pub slot: i16,
    pub cel: Im08Image,
    /// Raw signed stage pixels (offstage negatives legal — blit clips).
    pub x: i32,
    pub y: i32,
    pub z: i16,
    pub visible: bool,
}

impl ActorLayer {
    pub fn new(slot: i16, cel: Im08Image, x: i32, y: i32, z: i16) -> ActorLayer {
        ActorLayer {
            slot,
            cel,
            x,
            y,
            z,
            visible: true,
        }
    }
}

/// The canvas fill index: realized slot 241 = (8,0,3), the near-black the
/// five chrome strips themselves are painted on and the stage's scene-68
/// backdrop (readout 000 §4.1: f00112 stage-area MAE 0.46 against the bare
/// fill). Replaces the old `clear(0)` — there is no GDI fill anywhere; the
/// strips + backdrop tile 99.8 % of the crop (readout 000 Summary).
pub const CANVAS_FILL: u8 = 241;

/// The MAIN.RF stem holding the five theater chrome strips.
pub const CHROME_STEM: &str = "MAIN";

/// The five chrome cel ids in creation/draw order — top/left/right/subtitle/
/// bottom (`push 0x3BE/0x3BF/0x3C0/0x3C1/0x3C2` at MAIN16 `11a8:03fb/042b/
/// 045b/048b/04bb`, the theater-view constructor `FUN_11a8_0260`; creation
/// order ⇒ draw order under the LayersRender ring walk, readout 000 §3).
pub const CHROME_CEL_IDS: [i16; 5] = [958, 959, 960, 961, 962];

/// Chrome destinations, same order as [`CHROME_CEL_IDS`]: each strip's Im08
/// anchor IS its engine placement (`dest = point + anchor`, asm-pinned HH16
/// `10f0:3e52`) — and the port's crop-identity canvas = the engine canvas
/// shifted up 2 rows, so dest = anchor − (0,2) (readout 000 §5 registration
/// law, raw = (316+x, 82+y) uniformly):
///   * #958 top (640×23, anchor (0,0)) → (0,−2): 2 rows clip at y<0, its
///     frame line (cel row 22) lands on plane row 20;
///   * #959 left (70×250, anchor (0,23)) → (0,21): frame line col 69;
///   * #960 right (70×250, anchor (570,23)) → (570,21): line col 570;
///   * #961 subtitle strip (640×72, anchor (0,273)) → (0,271): line row 271;
///   * #962 bottom (640×117, anchor (0,344)) → (0,342): 4 rows clip at
///     y ≥ 455.
/// All opaque blits, none skipped — the strips' own 241 fill IS the theater
/// background (readout 000 §2 lock table).
pub const CHROME_DESTS: [(i32, i32); 5] = [(0, -2), (0, 21), (570, 21), (0, 271), (0, 342)];

/// The dressing window origin: `(59,14) ≡ STAGE_ORIGIN − (11,7)` — the
/// engine blits the dressing cel at `point + anchor` with the anchor
/// VERBATIM (no pin subtraction; the pin is folded into the origin). The
/// dressing dest is therefore `DRESSING_ORIGIN + (anchor_x, anchor_y)`
/// (readout 000 §5: dressing 381 anchor (11,173) → (70,187)).
pub const DRESSING_ORIGIN: (i32, i32) = (59, 14);

/// The five loaded chrome strips (creation order = [`CHROME_CEL_IDS`]).
/// Session-static: the constructor loads them once into the theater view
/// (`11a8:02d8..0363`), and the surround is 100 % static across all 188
/// golden frames (readout 000 §1/§3).
pub struct TheaterChrome {
    pub cels: [Im08Image; 5],
}

impl TheaterChrome {
    /// Load the five strips through the realized-palette law (their indices
    /// include realized-swap slots — e.g. the exit sign's pink is realized
    /// slot 253 = (244,71,176), readout 000 §3). `None` = a decode miss —
    /// recorded honestly by the resolver, the first-shot gate's chrome
    /// assertion fails on it (never invented).
    pub fn load(assets: &Assets) -> Option<TheaterChrome> {
        let mut cels = Vec::with_capacity(CHROME_CEL_IDS.len());
        for &id in &CHROME_CEL_IDS {
            cels.push(assets.im08(CHROME_STEM, id)?);
        }
        cels.try_into().ok().map(|cels| TheaterChrome { cels })
    }
}

/// Compose the theater frame (readout 000 §4 draw order, bottom → top):
///
/// 1. near-black canvas fill ([`CANVAS_FILL`]) over the whole plane;
/// 2. the opaque backdrop at the stage origin (skipped for no-backdrop
///    scenes — scene 68 composes over the fill, f00112);
/// 3. the op-9 TITLE ink ([`crate::text::draw_title`], readout 002 §1) —
///    BEHIND the actors per the CEO z ruling (readout 003 §Evidence #7:
///    golden f00002 shows Gary's head/phone occluding the title ink);
///    slot-53 color law unchanged;
/// 4. actor layers in ascending z (stable), skip-255 clipped;
/// 5. the scene dressing cel at [`DRESSING_ORIGIN`] + its raw Im08 anchor,
///    skip-255, IN FRONT of the actors (frame-pinned z law, readout 000
///    §4.4 — [VERIFY] per that readout: no counter-example in the capture);
/// 6. the five chrome strips ([`CHROME_DESTS`], opaque, creation order) —
///    they tile AROUND the stage and never cover the stage interior;
/// 7. the op-5 CAPTION band ([`crate::text::draw_caption`], readout 002
///    §2) — the topmost surface, over chrome; the well never intersects
///    actors, so the caption's on-top position is corpus-safe.
///
/// Returns `true` when any actor pixel landed (the fill/backdrop/title/
/// chrome/caption compose unconditionally; the result mirrors
/// FUN_10f0_3ef8 for the actor band).
pub fn compose(
    fb: &mut Framebuffer,
    backdrop: Option<&Im08Image>,
    actors: &[ActorLayer],
    dressing: Option<(&Im08Image, (i32, i32))>,
    chrome: Option<&TheaterChrome>,
    text: Option<(&crate::text::TextLayer, Option<&GlyphAtlas>)>,
) -> bool {
    fb.clear(CANVAS_FILL);
    if let Some(bg) = backdrop {
        blit_indices(
            fb,
            &bg.pixels,
            bg.width,
            bg.height,
            STAGE_ORIGIN.0,
            STAGE_ORIGIN.1,
            None, // backdrop is opaque
        );
    }
    // Stage 3: the op-9 title — BEHIND the actors (CEO decision b,
    // readout 003 §Evidence #7; f00002-class occlusion). Its color law is
    // unchanged (slot 53, carved atlas, readout 002 §1). The band origin
    // is per-play measured (readout 000 §4); the caption atlas doubles as
    // the uncovered-glyph fallback (ticket 001 scope 3).
    if let Some((layer, atlas)) = text {
        if let Some(title) = &layer.title {
            crate::text::draw_title(fb, title, layer.band_origin, atlas);
        }
    }
    let mut any = false;
    let mut order: Vec<&ActorLayer> = actors.iter().collect();
    order.sort_by_key(|a| a.z); // stable: ties keep staging order
    for actor in order {
        if !actor.visible {
            continue;
        }
        let (wx, wy) = stage_to_window(actor.x, actor.y);
        if blit_indices(
            fb,
            &actor.cel.pixels,
            actor.cel.width,
            actor.cel.height,
            wx,
            wy,
            actor.cel.transparent_index,
        ) {
            any = true;
        }
    }
    if let Some((cel, (ax, ay))) = dressing {
        blit_indices(
            fb,
            &cel.pixels,
            cel.width,
            cel.height,
            DRESSING_ORIGIN.0 + ax,
            DRESSING_ORIGIN.1 + ay,
            cel.transparent_index, // skip-255: the dressing is foreground art
        );
    }
    if let Some(ch) = chrome {
        for (cel, &(dx, dy)) in ch.cels.iter().zip(CHROME_DESTS.iter()) {
            blit_indices(fb, &cel.pixels, cel.width, cel.height, dx, dy, None);
        }
    }
    // Stage 7: the op-5 caption band — the topmost surface (readout 002
    // §2), over chrome. The title drew at stage 3, behind the actors.
    if let Some((layer, caption_atlas)) = text {
        if let (Some(line), Some(atlas)) = (&layer.caption, caption_atlas) {
            crate::text::draw_caption(fb, atlas, &line.text);
        }
        // No atlas loaded: no caption — never an invented glyph (the
        // resolver records the load miss; the walk reports it).
    }
    any
}

/// The stage rect of the backdrop in window coordinates (region-query
/// helper for tests: `[STAGE_ORIGIN]` .. `+500, +250`).
pub fn backdrop_rect() -> ((i32, i32), u32, u32) {
    (STAGE_ORIGIN, 500, 250)
}
