//! BLTd dialog rendering — the consumer of `hwh_assets::bltd` (round 47).
//!
//! GEOMETRY IS PINNED (round 46, HH16.EXE builder @0x5f7bd): every
//! control lands at (left+4, top+4) from its item rect, sized
//! (right−left, bottom−top) — the +4 is the dialog frame inset
//! (0x5fcb1-0x5fd06). `place()` is that law, unit-gated over the whole
//! 67-item corpus (tests/bltd_ui.rs).
//!
//! CHROME IS PORT-AUTHORED (the unlock-screen precedent, examples/
//! unlock.rs): a Mac-style panel + push buttons + wrapped statics +
//! sunken edit/picker wells, drawn with the engine's own Comic Sans
//! 10px atlas on the 8-bit index plane. Kind treatment:
//!
//! ```text
//! 12      push button — frame + light fill + centered label
//! 13/14/22 static — word-wrapped label at the rect (pitch 12)
//! 18/23   sunken well (frame + light fill) + label when present —
//!         the census styles 0x0402/0x0422/0x0442 are the authored
//!         edit/radio columns (runtime-unread, round 46)
//! 26      picker well + label; `value` (the kind-26 create param,
//!         205 "Voice" = 58) drawn as the well's marker
//! 17      NO control — the builder writes a 3-string tuple into the
//!         dialog sub-object; nothing to draw
//! 4..11   the builder's skip stub; the corpus carries none
//! ```
//!
//! The four render targets (examples/bltd_dialogs.rs): 130 the
//! "Click OK please." alert, 131 the save alert, 204 the Character
//! Profile, 208 the title dialog with the literal "\2..\10 Seconds"
//! menu label.

use hwh_assets::bltd::{Bltd, BltdItem};
use hwh_assets::GlyphAtlas;

use crate::framebuffer::Framebuffer;

/// Background index (the unlock-screen precedent: fb fill 7).
pub const BG: u8 = 7;
/// Panel/button frame ink — realized slot 255 is black (the im08
/// outline remap law; confirmed visually on the round-47 renders).
pub const FRAME: u8 = 255;
/// Light fill ink — realized slot 0 is white.
pub const FILL: u8 = 0;
/// Label ink (black).
pub const INK: u8 = 255;

/// One item under the pinned placement law.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PlacedControl {
    pub x: i32,
    pub y: i32,
    pub w: u32,
    pub h: u32,
    pub kind: u16,
    pub value: u16,
}

/// THE PLACEMENT LAW (round 46): control rect = (left+4, top+4,
/// right−left, bottom−top) from the item's (top,left,bottom,right).
pub fn place(item: &BltdItem) -> PlacedControl {
    let [top, left, bottom, right] = item.rect;
    PlacedControl {
        x: left as i32 + 4,
        y: top as i32 + 4,
        w: (right - left) as u32,
        h: (bottom - top) as u32,
        kind: item.kind,
        value: item.value,
    }
}

/// Where a dialog's window rect lands on the stage. The two alerts
/// carry absolute rects (93,62,197,450 / 93,62,217,450); every editor
/// dialog carries (0,0,h,w) — a size, not a position — so callers
/// place those (the example centers them on the 640×455 stage).
pub fn dialog_rect(tpl: &Bltd) -> (i32, i32, u32, u32) {
    let [top, left, bottom, right] = tpl.rect;
    (left as i32, top as i32, (right - left) as u32, (bottom - top) as u32)
}

fn set_px(fb: &mut Framebuffer, x: i32, y: i32, v: u8) {
    let (w, h) = (fb.width() as i32, fb.height() as i32);
    if x >= 0 && y >= 0 && x < w && y < h {
        fb.plane_mut()[y as usize * w as usize + x as usize] = v;
    }
}

fn fill(fb: &mut Framebuffer, x: i32, y: i32, w: i32, h: i32, v: u8) {
    for dy in 0..h {
        for dx in 0..w {
            set_px(fb, x + dx, y + dy, v);
        }
    }
}

fn frame(fb: &mut Framebuffer, x: i32, y: i32, w: i32, h: i32, v: u8) {
    for dx in 0..w {
        set_px(fb, x + dx, y, v);
        set_px(fb, x + dx, y + h - 1, v);
    }
    for dy in 0..h {
        set_px(fb, x, y + dy, v);
        set_px(fb, x + w - 1, y + dy, v);
    }
}

fn text_width(atlas: &GlyphAtlas, s: &str) -> i32 {
    s.bytes().map(|c| atlas.advance_16(c) / 16).sum::<i32>()
}

fn text(fb: &mut Framebuffer, atlas: &GlyphAtlas, s: &str, x: i32, y: i32, ink: u8) {
    let mut cx = x;
    for ch in s.bytes() {
        if let Some(g) = atlas.glyph(ch) {
            for row in 0..g.height {
                for col in 0..g.width {
                    if g.bit(col, row) {
                        set_px(fb, cx + col as i32, y + row as i32, ink);
                    }
                }
            }
            cx += atlas.advance_16(ch) / 16;
        }
    }
}

/// Draw a static's word-wrapped label inside its rect (pitch 12, the
/// unlock-screen wrap law).
fn wrapped_static(fb: &mut Framebuffer, atlas: &GlyphAtlas, label: &str, x: i32, y: i32, w: i32, h: i32) {
    let mut cx = x;
    let mut cy = y;
    for word in label.split_whitespace() {
        let ww = text_width(atlas, word) + 3;
        if cx + ww > x + w {
            cx = x;
            cy += 12;
        }
        if cy + 10 > y + h {
            break;
        }
        text(fb, atlas, word, cx, cy, INK);
        cx += ww;
    }
}

/// Draw one placed control. `origin` is the dialog's stage position.
pub fn draw_control(fb: &mut Framebuffer, atlas: &GlyphAtlas, item: &BltdItem, origin: (i32, i32)) {
    let p = place(item);
    let (x, y) = (origin.0 + p.x, origin.1 + p.y);
    let (w, h) = (p.w as i32, p.h as i32);
    if w <= 0 || h <= 0 {
        return;
    }
    match p.kind {
        12 => {
            // Mac push button: frame, light fill, centered label.
            fill(fb, x, y, w, h, FRAME);
            fill(fb, x + 1, y + 1, w - 2, h - 2, FILL);
            let tw = text_width(atlas, &item.label);
            text(fb, atlas, &item.label, x + (w - tw) / 2, y + (h - 10) / 2, INK);
        }
        13 | 14 | 22 => wrapped_static(fb, atlas, &item.label, x, y, w, h),
        18 | 23 | 26 => {
            // Sunken well (edit/radio/picker): frame + fill; label
            // above-right of the well, the kind-26 value as a marker.
            frame(fb, x, y, w, h, INK);
            fill(fb, x + 1, y + 1, w - 2, h - 2, FILL);
            if !item.label.is_empty() {
                text(fb, atlas, &item.label, x, y - 12, INK);
            }
            if p.kind == 26 && p.value != 0 {
                let mark = format!("value {}", p.value);
                text(fb, atlas, &mark, x + 2, y + (h - 10) / 2, INK);
            }
        }
        // Kind 17 draws nothing (no control); kinds 4..11 are the
        // builder's skip stub and never occur in the corpus.
        _ => {}
    }
}

/// Draw a whole decoded template at `origin`. Returns the count of
/// drawn controls (kinds other than 17 / skip stubs).
pub fn draw_dialog(fb: &mut Framebuffer, atlas: &GlyphAtlas, tpl: &Bltd, origin: (i32, i32)) -> usize {
    let (dx, dy, dw, dh) = dialog_rect(tpl);
    let (px, py) = (origin.0 + dx, origin.1 + dy);
    // Panel: outer frame, light body, the +4 client inset the
    // placement law already bakes into every control.
    fill(fb, px, py, dw as i32, dh as i32, FRAME);
    fill(fb, px + 2, py + 2, dw as i32 - 4, dh as i32 - 4, FILL);
    let mut drawn = 0usize;
    for item in &tpl.items {
        let before = drawn;
        draw_control(fb, atlas, item, (px, py));
        if !matches!(item.kind, 17 | 4..=11) {
            drawn = before + 1;
        }
    }
    drawn
}
