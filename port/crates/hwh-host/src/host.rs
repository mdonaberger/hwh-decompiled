// law: the headless engine host — the WM_TIMER body and its pools.
//
// WmTimer @ 1098:015b (FUN_1098_015b, HH16.EXE) — decomp/src/engine/
// window_manager.cpp:163-171: each tick is the DEFERRED RECT-BATCH DRAIN
// (pending count at *param_1+4 with a -1 sentinel; 8-byte rects,
// hh16_raw.c:18554-18585; FUN_1120_1c90) + the palette-half reload.
//
// Rect-batch cap law: "Too_many_rects_in_one_time_slice" — the string ref
// at decomp/src/engine/window_manager.cpp:56 (census convention renders the
// engine string's spaces as underscores; hh16_raw.c:18534-18616 is the
// guarded band). Pool caps are behavior (readout 003 §1.4 #5): the cap is
// 100 rects per time slice; the 101st is refused with the exact law string.
//
// Determinism: the tick counter is integer state advanced by the pump
// (`crate::pump`) — NEVER a wall-clock read (PLAN.md:25-31); presentation
// goes through a caller-set frame sink so the golden path and any future
// window host run the identical engine code (readout 003 §1.2).
#![allow(dead_code)]

use crate::framebuffer::{Framebuffer, Palette};
use crate::pump::Pump;
use hwh_assets::png;

/// One 8-byte dirty rect (hh16_raw.c:18554-18585 "8-byte rects").
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Rect {
    pub left: i16,
    pub top: i16,
    pub right: i16,
    pub bottom: i16,
}

impl Rect {
    pub fn new(left: i16, top: i16, right: i16, bottom: i16) -> Rect {
        Rect {
            left,
            top,
            right,
            bottom,
        }
    }
}

/// The exact law string of the rect-batch cap (window_manager.cpp:56;
/// engine string with census underscores spelled out).
pub const TOO_MANY_RECTS: &str = "Too many rects in one time slice";

/// Pool cap: 100 queued rects per time slice (hh16_raw.c:18534-18616 band,
/// cited at window_manager.cpp:169).
pub const RECT_BATCH_CAP: usize = 100;

/// Queue refusal past the cap.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RectCapError;

impl std::fmt::Display for RectCapError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(TOO_MANY_RECTS)
    }
}

impl std::error::Error for RectCapError {}

/// The deferred rect batch: capped queue drained once per WM_TIMER tick.
#[derive(Debug, Default)]
pub struct RectBatch {
    pending: Vec<Rect>,
}

impl RectBatch {
    pub fn new() -> RectBatch {
        RectBatch::default()
    }

    pub fn len(&self) -> usize {
        self.pending.len()
    }

    pub fn is_empty(&self) -> bool {
        self.pending.is_empty()
    }

    /// Queue one rect; the cap is enforced AT QUEUE TIME — the 101st rect
    /// in one time slice is refused (law string above).
    pub fn push(&mut self, rect: Rect) -> Result<(), RectCapError> {
        if self.pending.len() >= RECT_BATCH_CAP {
            return Err(RectCapError);
        }
        self.pending.push(rect);
        Ok(())
    }

    /// The per-tick drain (WmTimer's deferred drain): take everything.
    pub fn drain(&mut self) -> Vec<Rect> {
        std::mem::take(&mut self.pending)
    }
}

/// Frame sink: receives the composed index plane + palette + tick. The
/// headless golden path writes PNGs through it; a future window host would
/// present through the same hook (readout 003 §1.2 — one engine, two hosts).
pub type FrameSink<'a> = Box<dyn FnMut(&Framebuffer, &Palette, u16) + 'a>;

/// The headless host: integer ticks, the capped rect pool, one stage
/// framebuffer, the mutable palette, and a frame sink. No threads, no
/// clocks — `tick_once` IS the WM_TIMER.
pub struct HeadlessHost {
    pump: Pump,
    palette: Palette,
    frame: Framebuffer,
    rects: RectBatch,
    sink: Option<FrameSink<'static>>,
}

impl HeadlessHost {
    pub fn new(palette: Palette) -> HeadlessHost {
        HeadlessHost {
            pump: Pump::new(),
            palette,
            frame: Framebuffer::new(),
            rects: RectBatch::new(),
            sink: None,
        }
    }

    /// Integer tick counter (u16 wrapping — behavior), read-only view.
    pub fn now_tick(&self) -> u16 {
        self.pump.tick()
    }

    /// The pump (drive N ticks synchronously in tests / the dispatcher).
    pub fn pump_mut(&mut self) -> &mut Pump {
        &mut self.pump
    }

    /// One WM_TIMER tick: advance the counter, drain the deferred rect
    /// batch (FUN_1098_015b body), then emit the frame to the sink.
    /// Returns the drained rects.
    pub fn tick_once(&mut self) -> Vec<Rect> {
        self.pump.step();
        let drained = self.rects.drain();
        if let Some(sink) = self.sink.as_mut() {
            sink(&self.frame, &self.palette, self.pump.tick());
        }
        drained
    }

    /// Queue a dirty rect into this time slice's batch (cap 100 — law).
    pub fn queue_rect(&mut self, rect: Rect) -> Result<(), RectCapError> {
        self.rects.push(rect)
    }

    pub fn rects_pending(&self) -> usize {
        self.rects.len()
    }

    pub fn frame(&self) -> &Framebuffer {
        &self.frame
    }

    pub fn frame_mut(&mut self) -> &mut Framebuffer {
        &mut self.frame
    }

    pub fn palette(&self) -> &Palette {
        &self.palette
    }

    pub fn palette_mut(&mut self) -> &mut Palette {
        &mut self.palette
    }

    /// Install the frame sink (PNG writer, counters, golden capture …).
    pub fn set_frame_sink(&mut self, sink: FrameSink<'static>) {
        self.sink = Some(sink);
    }

    /// Sink-less emission helper: write the current frame as an indexed PNG
    /// in the oracle dialect (hwh-assets::png — full 256-entry PLTE from the
    /// realized palette, no tRNS: the stage plane has no transparent index).
    pub fn write_frame_png(&self, path: &std::path::Path) -> bool {
        png::write_indexed(
            path,
            self.frame.plane(),
            self.frame.width() as u32,
            self.frame.height() as u32,
            self.palette.entries(),
            None,
        )
    }
}
