// law: hwh-host — the P1 engine-host crate (ticket 006): the 640×455 8-bit
// index framebuffer + realized palette (readout 003 §1.3), the FUN_10f0
// index-plane blit family (decomp/src/engine/sprite_renderer.cpp:14-15,
// 79-97), op-18/3/15 placement (HHI_FORMAT.md §4), the WM_TIMER 30 Hz tick
// pump and the capped rect pool (FUN_1098_015b + the
// "Too_many_rects_in_one_time_slice" cap, decomp/src/engine/
// window_manager.cpp:56,163-171), and the HeadlessHost frame path.
//
// Dependency law (root PLAN.md §Architecture): workspace siblings only —
// `hwh-assets` (oracle codecs, Im08 decode, palette realization) and
// `hwh-hhi` (the parse surface, `Play`/`Command`). No window, no audio, no
// image crates; no PRNG; no wall-clock reads in logic.
//
// Stage-plane geometry 640×455 and the stage→window offset are [VERIFY]-
// grade named constants — see `framebuffer::STAGE_W/H` and
// `placement::STAGE_ORIGIN_*` for the evidence and the open asm ticket
// (readout 003 §2.7 NOT-grounded #6).

pub mod blit;
pub mod bltd_ui;
pub mod chrome;
pub mod compositor;
pub mod chrome_bands;
pub mod editor_ui;
pub mod framebuffer;
pub mod host;
pub mod placement;
pub mod pump;
pub mod text;
pub mod title_atlas;

pub use compositor::{
    compose, backdrop_rect, ActorLayer, CANVAS_FILL, CHROME_CEL_IDS, CHROME_DESTS, CHROME_STEM,
    DRESSING_ORIGIN, PROJECTOR_BUTTON_CEL_PAUSE, PROJECTOR_BUTTON_CEL_PLAY, PROJECTOR_BUTTON_DEST,
    TheaterChrome,
};
pub use framebuffer::{Framebuffer, Palette, STAGE_H, STAGE_W};
pub use host::{HeadlessHost, Rect, RectBatch, RectCapError, TOO_MANY_RECTS, RECT_BATCH_CAP};
pub use placement::{
    absolute_move_of, decode_shot, scene_backdrop_cel, shot_of, stage_to_window, walk_start_of,
    AbsoluteMove, Placement, Shot, WalkStart, STAGE_ORIGIN,
};
pub use pump::{sleep_one_tick, Pump, PUMP_PERIOD_MS, TICKS_PER_SECOND};
pub use text::{
    draw_caption, draw_overlay, draw_title, CaptionLine, InkExtent, TextLayer, CAPTION_BAND_TOP,
    CAPTION_SLOT, CENTER_X, TITLE_SLOT,
};
