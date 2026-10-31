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
#![allow(dead_code)]

use crate::blit::blit_indices;
use crate::framebuffer::Framebuffer;
use crate::placement::{stage_to_window, STAGE_ORIGIN};
use hwh_assets::Im08Image;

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

/// Compose the stage: opaque backdrop at the stage origin, then actor layers
/// in ascending z (stable), all through the skip-255 clipped blit.
///
/// Returns `true` when any actor pixel landed (the backdrop is composed
/// unconditionally; the result mirrors FUN_10f0_3ef8 for the actor band).
pub fn compose(fb: &mut Framebuffer, backdrop: &Im08Image, actors: &[ActorLayer]) -> bool {
    blit_indices(
        fb,
        &backdrop.pixels,
        backdrop.width,
        backdrop.height,
        STAGE_ORIGIN.0,
        STAGE_ORIGIN.1,
        None, // backdrop is opaque
    );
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
    any
}

/// The stage rect of the backdrop in window coordinates (region-query
/// helper for tests: `[STAGE_ORIGIN]` .. `+500, +250`).
pub fn backdrop_rect() -> ((i32, i32), u32, u32) {
    (STAGE_ORIGIN, 500, 250)
}
