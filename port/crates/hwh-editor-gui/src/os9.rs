//! THE OS9 WINDOW FACADE (VIS-4): the original presents the play inside
//! a Mac OS 9 document window, and the port's 640×455 stage canvas sits
//! inside that window — presentational only, no window behavior.
//!
//! Pixel laws measured from
//! `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg`
//! (JPEG RGB medians; verified byte-stable across f00002 and the
//! theater-idle capture — 0 differing title-bar pixels idle vs play, so
//! the close/zoom widgets are drawn exactly as captured, never pressed).
//! Window rect raw (310,60)-(962,548) per the session meta's
//! GEOMETRY-V2; the canvas maps to raw (316,84) (VIS-2's registration:
//! engine row 2 = canvas row 0), i.e. canvas (0,0) at facade (6,24).
//!
//! Layout (facade pixels; the image is the window + its 1-px drop
//! shadow on the right and bottom, the OS9 platinum convention):
//!
//! ```text
//! row 0            black outline
//! row 1            white highlight (the full window top, over the bevel)
//! rows 2..3        gray bar
//! rows 4..15       the stripe band: even rows WHITE (cols 5..630), odd
//!                  rows the 119 stripe (cols 6..630) — both skipping the
//!                  title clearing; the 4-px gray gap 631..634 precedes
//!                  the widget
//! rows 16..19      gray bar
//! row 20           shade 153 (the title bar's bottom shadow line)
//! rows 21..23      dark dressing band (canvas registration gap)
//! rows 24..478     THE STAGE CANVAS at cols 6..645
//! rows 479..482    dark dressing band
//! rows 483..486    bottom bevel white/gray/gray/shade (the "grow bar")
//! row 487          black outline; row 488 black drop shadow
//! col 0 / col 651  black outlines; col 652 the drop shadow
//! cols 1..4        left bevel white/gray/gray + shade (the shade column
//!                  starts at the content top, row 21; gray through the
//!                  title zone)
//! col 5, col 646   dark dressing slivers flanking the canvas
//! cols 647..650    right bevel white/gray/gray/shade
//! cols 635..646,
//! rows 4..15       the title-bar widget, replicated at capture level
//! ```
//!
//! The widget art is a 4-level replica of the captured 12×12 pixels
//! (dark 35 / mid 135 / glyph 170 / gray 204) — the capture shows it
//! identical in idle, play, and post-play, so one static map is the law.
//! The title string is the play file name, drawn by egui (the repo
//! carries no Chicago bytes — the engine has no text APIs at all,
//! VIS-3); its 1× layout width also sizes the stripe clearing (the
//! golden clears ink ±4 px, cols 293..358 around ink 297..354).
//!
//! The stage rect stays exactly where VIS-2 pinned it: the facade never
//! touches canvas content, and canvas row 21 (the stage frame line's
//! interior edge) lands on window row 45 = raw 105, the golden's
//! measured line row.

use eframe::egui::{Color32, ColorImage, Vec2};

/// Facade image width: the 652-px window plus the 1-px right shadow.
pub const FACADE_W: i32 = 653;
/// Facade image height: the 488-px window plus the 1-px bottom shadow.
pub const FACADE_H: i32 = 489;
/// The stage canvas's facade x (raw 316 − window 310).
pub const CANVAS_X: i32 = 6;
/// The stage canvas's facade y (raw 84 − window 60; VIS-2 registration).
pub const CANVAS_Y: i32 = 24;
/// The window's horizontal center, continuous coords (pixel 325.5).
pub const TITLE_CENTER_X: f32 = 326.0;
/// The title ink's vertical center, continuous coords (golden rows 66..74).
pub const TITLE_CENTER_Y: f32 = 11.0;
/// The title font size at 1× (golden cap height 9 px, rows 66..74).
pub const TITLE_FONT_SIZE: f32 = 12.5;
/// The golden's measured DEMO.HHI title ink width, 1× px (raw cols
/// 607..664) — the probe's default clearing input.
pub const GOLDEN_TITLE_WIDTH: f32 = 58.0;

// Colors: JPEG medians over the measured bands (see module header).
const BLACK: Color32 = Color32::from_rgb(0, 0, 0);
const WHITE: Color32 = Color32::from_rgb(255, 255, 255);
const GRAY: Color32 = Color32::from_rgb(204, 204, 204);
const STRIPE: Color32 = Color32::from_rgb(119, 119, 119);
const SHADE: Color32 = Color32::from_rgb(153, 153, 153);
/// The dark dressing band above the canvas (raw rows 81..83).
const BAND_TOP: Color32 = Color32::from_rgb(5, 0, 2);
/// The dark dressing band below the canvas (raw rows 539..542).
const BAND_BOT: Color32 = Color32::from_rgb(7, 1, 3);
/// The dark slivers flanking the canvas (raw cols 315 / 956).
const SLIVER: Color32 = Color32::from_rgb(3, 0, 0);
/// Widget levels: the captured box's dark border/glyph bars.
const BOX_DARK: Color32 = Color32::from_rgb(35, 35, 35);
/// Widget levels: the box's mid edges and column 0 / column 10.
const BOX_MID: Color32 = Color32::from_rgb(135, 135, 135);
/// Widget levels: the glyph's mid-gray interior blob.
const BOX_GLYPH: Color32 = Color32::from_rgb(170, 170, 170);

/// Stripe band rows (facade) — golden rows 64..75: even facade rows are
/// WHITE (cols 5..630), odd rows the 119 stripe (cols 6..630); both
/// skip the title clearing, and the widget gap 631..634 stays gray.
const BAND_Y0: i32 = 4;
const BAND_Y1: i32 = 15;
/// Stripe column span (facade) — raw 316..940.
const STRIPE_X0: i32 = 6;
const STRIPE_X1: i32 = 630;
/// The widget's facade rect — raw cols 945..956, rows 64..75; pub
/// since round 217 (the close box's click law rides the same rect the
/// art draws).
pub const BOX_X: i32 = 635;
pub const BOX_Y: i32 = 4;

/// The captured title-bar widget, 12×12 at four levels (D dark border
/// and bars, M mid edges, g glyph interior, L the gray face). Replica of
/// the f00136 pixels; identical in every captured session/state.
const BOX_MAP: [&[u8; 12]; 12] = [
    b"MMMMMMMMMMMM",
    b"MDDDDDDDDDDD",
    b"MDLLLLLLLLLD",
    b"MDLggggggLMD",
    b"MDLggggggLMD",
    b"MDDDDDDDDDDD",
    b"MDLgggLLLLMD",
    b"MDDDDDDDDDDD",
    b"MDLgLLLLLLMD",
    b"MDLLLLLLLLMD",
    b"MDLMMMMMMMMD",
    b"MDDDDDDDDDDD",
];

fn box_level(ch: u8) -> Color32 {
    match ch {
        b'D' => BOX_DARK,
        b'M' => BOX_MID,
        b'g' => BOX_GLYPH,
        _ => GRAY,
    }
}

/// The stripe clearing for a title ink of `title_width_1x` px: the
/// golden clears ink ±4 px (ink 297..354, clearing 293..358), centered
/// on the window. Returns the inclusive facade column range, clamped to
/// the stripe span.
pub fn title_clearing(title_width_1x: f32) -> (i32, i32) {
    let half = (title_width_1x / 2.0 + 4.0).round();
    let c0 = ((325.5 - half).ceil() as i32).clamp(STRIPE_X0, STRIPE_X1);
    let c1 = ((325.5 + half).floor() as i32).clamp(STRIPE_X0, STRIPE_X1);
    (c0, c1.max(c0))
}

/// Build the facade image: the 640×455 stage `stage` embedded at
/// [`CANVAS_X`]/[`CANVAS_Y`] inside the OS9 window furniture. Pure pixel
/// math (no egui textures, no behavior) — the GUI paints the title
/// string itself at [`TITLE_CENTER_X`]/[`TITLE_CENTER_Y`].
pub fn facade(stage: &ColorImage, title_width_1x: f32) -> ColorImage {
    debug_assert_eq!(stage.width(), 640);
    debug_assert_eq!(stage.height(), 455);
    let mut px = vec![GRAY; (FACADE_W * FACADE_H) as usize];
    let at = |x: i32, y: i32| -> usize { (y * FACADE_W + x) as usize };
    let fill = |px: &mut [Color32], x0: i32, y0: i32, x1: i32, y1: i32, c: Color32| {
        for y in y0..=y1 {
            for x in x0..=x1 {
                px[at(x, y)] = c;
            }
        }
    };

    // Window top: the white highlight runs the full width over the
    // bevel (raw row 61 reads 254/255 across cols 311..960).
    fill(&mut px, 1, 1, 650, 1, WHITE);
    // Bevel columns, rows 2..486 (row 1 stays the highlight): left
    // white/gray/gray then the shade column, right white/gray/gray/shade.
    // The left shade column starts BELOW the title bar — through the
    // title zone it reads gray (raw col 314: ~200 on rows 62..79, 154
    // from the content zone down).
    for y in 2..=486 {
        px[at(1, y)] = WHITE;
        px[at(647, y)] = WHITE;
        px[at(4, y)] = if y <= 20 { GRAY } else { SHADE };
        px[at(650, y)] = SHADE;
    }
    // Title bar band between the bevels (cols 5..646): the bottom
    // shadow line row 20; rows 2..3 and 16..19 are the fill gray.
    fill(&mut px, 5, 20, 646, 20, SHADE);
    // The stripe band rows 4..15: white/stripe alternation. White rows
    // carry col 5 (raw 315 reads 255 there); stripe rows start at col 6.
    // Both skip the title clearing (gray) — the 4-px widget gap 631..634
    // lies outside both spans and stays gray.
    let (c0, c1) = title_clearing(title_width_1x);
    for y in BAND_Y0..=BAND_Y1 {
        let (x0, ink) = if y % 2 == 0 { (5, WHITE) } else { (STRIPE_X0, STRIPE) };
        for x in x0..=STRIPE_X1 {
            if !(c0..=c1).contains(&x) {
                px[at(x, y)] = ink;
            }
        }
    }
    // Dark dressing bands above/below the canvas + the flanking slivers.
    fill(&mut px, 5, 21, 646, 23, BAND_TOP);
    fill(&mut px, 5, 479, 646, 482, BAND_BOT);
    fill(&mut px, 5, 24, 5, 478, SLIVER);
    fill(&mut px, 646, 24, 646, 478, SLIVER);
    // THE STAGE: canvas rows 24..478, cols 6..645 — untouched pixels.
    for y in 0..455 {
        let row = &stage.pixels[(y * 640) as usize..((y + 1) * 640) as usize];
        let dst = (CANVAS_Y + y) as usize * FACADE_W as usize + CANVAS_X as usize;
        px[dst..dst + 640].copy_from_slice(row);
    }
    // Bottom bevel (the "grow bar"): white/gray/gray/shade, cols 5..650.
    fill(&mut px, 5, 483, 650, 483, WHITE);
    fill(&mut px, 5, 484, 650, 485, GRAY);
    fill(&mut px, 5, 486, 650, 486, SHADE);
    // Outlines: row 0 / row 487 / col 0 / col 651, then the drop shadow.
    fill(&mut px, 0, 0, 651, 0, BLACK);
    fill(&mut px, 0, 487, 651, 487, BLACK);
    fill(&mut px, 0, 0, 0, 487, BLACK);
    fill(&mut px, 651, 0, 651, 487, BLACK);
    fill(&mut px, 652, 0, 652, 488, BLACK);
    fill(&mut px, 0, 488, 652, 488, BLACK);
    // The title-bar widget (last: it sits over the stripe band).
    for (dy, row) in BOX_MAP.iter().enumerate() {
        for (dx, &ch) in row.iter().enumerate() {
            px[at(BOX_X + dx as i32, BOX_Y + dy as i32)] = box_level(ch);
        }
    }

    ColorImage {
        size: [FACADE_W as usize, FACADE_H as usize],
        source_size: Vec2::new(FACADE_W as f32, FACADE_H as f32),
        pixels: px,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A distinctive stage so canvas/blit assertions can't pass by
    /// accident (the furniture grays never repeat this triple).
    fn stage() -> ColorImage {
        ColorImage {
            size: [640, 455],
            source_size: Vec2::new(640.0, 455.0),
            pixels: vec![Color32::from_rgb(10, 20, 30); 640 * 455],
        }
    }

    fn img(title_w: f32) -> ColorImage {
        facade(&stage(), title_w)
    }

    fn px(img: &ColorImage, x: i32, y: i32) -> Color32 {
        img.pixels[(y * FACADE_W + x) as usize]
    }

    #[test]
    fn facade_dims_and_canvas_placement() {
        let f = img(GOLDEN_TITLE_WIDTH);
        assert_eq!((f.width(), f.height()), (653, 489));
        // Canvas (0,0) at facade (6,24); the stage interior stays at the
        // VIS-2 pin (canvas (70,21) → facade (76,45) = raw (386,105+1)).
        assert_eq!(px(&f, 6, 24), Color32::from_rgb(10, 20, 30));
        assert_eq!(px(&f, 645, 478), Color32::from_rgb(10, 20, 30));
        assert_eq!(px(&f, 76, 45), Color32::from_rgb(10, 20, 30));
        // One canvas pixel short of each flank stays furniture.
        assert_ne!(px(&f, 5, 100), Color32::from_rgb(10, 20, 30));
        assert_ne!(px(&f, 646, 100), Color32::from_rgb(10, 20, 30));
    }

    #[test]
    fn outlines_and_shadow_are_black() {
        let f = img(GOLDEN_TITLE_WIDTH);
        for x in [0, 325, 651] {
            assert_eq!(px(&f, x, 0), BLACK, "top outline col {x}");
            assert_eq!(px(&f, x, 487), BLACK, "bottom outline col {x}");
            assert_eq!(px(&f, x, 488), BLACK, "shadow row col {x}");
        }
        for y in [0, 250, 487, 488] {
            assert_eq!(px(&f, 0, y), BLACK, "left outline row {y}");
            assert_eq!(px(&f, 651, y), BLACK, "right outline row {y}");
            assert_eq!(px(&f, 652, y), BLACK, "shadow col row {y}");
        }
    }

    #[test]
    fn title_bar_rows() {
        let f = img(GOLDEN_TITLE_WIDTH);
        // Row 1 the white highlight (over the bevel), rows 2..3 gray,
        // rows 16..19 gray, row 20 the shade line — sampled outside the
        // clearing and the box.
        assert_eq!(px(&f, 200, 1), WHITE);
        assert_eq!(px(&f, 200, 2), GRAY);
        assert_eq!(px(&f, 200, 3), GRAY);
        assert_eq!(px(&f, 200, 16), GRAY);
        assert_eq!(px(&f, 200, 19), GRAY);
        assert_eq!(px(&f, 200, 20), SHADE);
        // The stripe band rows 4..15: even rows WHITE (col 5 included),
        // odd rows the stripe starting at col 6.
        for &y in &[4, 6, 8, 10, 12, 14] {
            assert_eq!(px(&f, 200, y), WHITE, "light row {y}");
            assert_eq!(px(&f, 5, y), WHITE, "light row {y} col 5");
        }
        for &y in &[5, 7, 9, 11, 13, 15] {
            assert_eq!(px(&f, 200, y), STRIPE, "stripe row {y}");
            assert_eq!(px(&f, 5, y), GRAY, "stripe row {y} col 5 gray");
            assert_eq!(px(&f, 6, y), STRIPE, "stripe row {y} col 6");
        }
        assert_eq!(px(&f, 630, 5), STRIPE);
        // The widget gap 631..634 stays gray on every band row.
        for &y in &[4, 5, 10, 15] {
            for x in 631..=634 {
                assert_eq!(px(&f, x, y), GRAY, "gap col {x} row {y}");
            }
        }
        // Bevel shade column: gray through the title zone, shade below.
        assert_eq!(px(&f, 4, 10), GRAY);
        assert_eq!(px(&f, 4, 21), SHADE);
        assert_eq!(px(&f, 4, 300), SHADE);
        // Right bevel white column runs the full window height.
        assert_eq!(px(&f, 647, 10), WHITE);
        assert_eq!(px(&f, 647, 300), WHITE);
    }

    #[test]
    fn title_clearing_tracks_the_ink() {
        let f = img(GOLDEN_TITLE_WIDTH);
        // Golden law: clearing = ink ±4 → cols 293..358 around center 325.5.
        // Stripe rows: no stripe in the clearing, stripe on both sides.
        for x in 293..=358 {
            assert_eq!(px(&f, x, 5), GRAY, "clearing col {x}");
        }
        assert_eq!(px(&f, 292, 5), STRIPE);
        assert_eq!(px(&f, 359, 5), STRIPE);
        // Light rows: white on both sides of the same clearing.
        assert_eq!(px(&f, 292, 4), WHITE);
        assert_eq!(px(&f, 359, 4), WHITE);
        for x in 293..=358 {
            assert_eq!(px(&f, x, 4), GRAY, "light clearing col {x}");
        }
        // A wider title widens the clearing; a zero title leaves the
        // minimum ±4 window (cols 322..329).
        let f0 = img(0.0);
        assert_eq!(px(&f0, 321, 5), STRIPE);
        assert_eq!(px(&f0, 322, 5), GRAY);
        assert_eq!(px(&f0, 329, 5), GRAY);
        assert_eq!(px(&f0, 330, 5), STRIPE);
    }

    #[test]
    fn bevel_columns_and_bottom_bands() {
        let f = img(GOLDEN_TITLE_WIDTH);
        // Left bevel white/gray/gray/shade, right the same (rows 2..486).
        assert_eq!(px(&f, 1, 300), WHITE);
        assert_eq!(px(&f, 2, 300), GRAY);
        assert_eq!(px(&f, 4, 300), SHADE);
        assert_eq!(px(&f, 647, 300), WHITE);
        assert_eq!(px(&f, 650, 300), SHADE);
        // Dark dressing bands and slivers.
        assert_eq!(px(&f, 300, 21), BAND_TOP);
        assert_eq!(px(&f, 300, 23), BAND_TOP);
        assert_eq!(px(&f, 300, 479), BAND_BOT);
        assert_eq!(px(&f, 300, 482), BAND_BOT);
        assert_eq!(px(&f, 5, 300), SLIVER);
        assert_eq!(px(&f, 646, 300), SLIVER);
        // Bottom bevel (the grow bar) white/gray/gray/shade.
        assert_eq!(px(&f, 300, 483), WHITE);
        assert_eq!(px(&f, 300, 484), GRAY);
        assert_eq!(px(&f, 300, 485), GRAY);
        assert_eq!(px(&f, 300, 486), SHADE);
    }

    #[test]
    fn widget_matches_the_capture_map() {
        let f = img(GOLDEN_TITLE_WIDTH);
        // Box at cols 635..646, rows 4..15 — sampled against BOX_MAP.
        for (dy, row) in BOX_MAP.iter().enumerate() {
            for (dx, &ch) in row.iter().enumerate() {
                assert_eq!(
                    px(&f, BOX_X + dx as i32, BOX_Y + dy as i32),
                    box_level(ch),
                    "box cell ({dx},{dy})"
                );
            }
        }
        // The widget sits over the stripe band: no stripe leaks inside.
        for y in BAND_Y0..=BAND_Y1 {
            for x in BOX_X..=BOX_X + 11 {
                assert_ne!(px(&f, x, y), STRIPE, "stripe leak at ({x},{y})");
            }
        }
    }
}
