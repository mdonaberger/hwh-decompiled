//! The ▶ Preview lane: walk the doc's serialized play through the
//! playback engine (`hwh-logic::dispatch::walk_play_opt`) and lift the
//! FIRST FRAME (tick-0 surface) out of the walk — the contract's
//! "renders the first frame at tick 0" proof. The full player
//! integration comes later; this is the wiring proof.
//!
//! Walk shape mirrors hwh-logic/src/bin/hwh-play.rs `run` (the bin is
//! the reference caller): `CelResolver::new(&assets)`,
//! `HeadlessHost::new(palette)`, `Timeline::with_clock(SoundClock::open(
//! root/iso_extract))` — with a `Timeline::new()` fallback when the
//! sound-clock asset is unavailable (the tick-0 proof reads no sound
//! durations; the bin's reconciliation note is honored wherever the
//! clock loads).

use std::path::Path;

use hwh_assets::{Assets, SoundClock};
use hwh_hhi::Play;
use hwh_host::{Framebuffer, HeadlessHost, Palette, STAGE_H, STAGE_W};
use hwh_logic::{dispatch, CelResolver, EventLog, Timeline, WalkProgress};

/// The preview result: the walked first frame + the walk's honest stats.
pub struct Preview {
    pub fb: Framebuffer,
    pub stats: Box<dispatch::WalkStats>,
}

/// Walk `play` and capture its tick-0 surface frame. `root` (the
/// decompiled repo root) enables the real sound-clock timeline; `None`
/// falls back to `Timeline::new()` (see the module header).
pub fn preview_first_frame(
    play: &Play,
    assets: &Assets,
    root: Option<&Path>,
) -> Result<Preview, String> {
    let palette = Palette::from_realized(assets.realized());
    let mut host = HeadlessHost::new(palette);
    let mut timeline = match root {
        // SoundClock::open returns the clock directly (hwh-assets).
        Some(root) => Timeline::with_clock(SoundClock::open(&root.join("iso_extract"))),
        None => Timeline::new(),
    };
    let mut events: EventLog = Vec::new();
    let mut cels = CelResolver::new(assets);

    let mut captured: Option<Vec<u8>> = None;
    let stats = dispatch::walk_play_opt(
        play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[0], // the snapshot surface: tick 0 — the first frame
        &mut |p: WalkProgress, frame: &Framebuffer| {
            if matches!(p, WalkProgress::Surface { .. }) && captured.is_none() {
                captured = Some(frame.plane().to_vec());
            }
        },
        None, // no runtime oracle: the doc's own pacing (uniform floors)
    )
    .map_err(|e| format!("walk: {e}"))?;

    let plane = captured.ok_or_else(|| "walk produced no tick-0 surface".to_string())?;
    let mut fb = Framebuffer::sized(STAGE_W, STAGE_H);
    fb.plane_mut().copy_from_slice(&plane);
    // Hit rects are an edit-mode concern — preview frames are read-only.
    Ok(Preview {
        fb,
        stats: Box::new(stats),
    })
}
