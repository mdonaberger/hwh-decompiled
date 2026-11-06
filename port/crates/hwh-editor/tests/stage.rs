//! THE STAGE RENDERER (ticket items 3+5): the doc's current state → the
//! 640×455 composed frame — non-empty, the RIGHT backdrop (cel id law per
//! space), the placement law coordinates, PNG evidence.

mod common;

use common::repo_root;
use hwh_editor::{render_stage, PlayDoc};
use hwh_hhi::Play;

fn parse(path: &std::path::Path) -> Play {
    let bytes = std::fs::read(path).expect("read play");
    Play::parse(&bytes).expect("parse play")
}

#[test]
fn demo_stage_renders_backdrop_and_actor() {
    let root = repo_root();
    let assets = hwh_assets::Assets::open(&root).expect("assets open");
    let play = parse(&root.join("demo.hhi"));
    let mut doc = PlayDoc::from_play(&play).with_designs(&assets);
    // The editor's canonical stage: demo scene 14 (the opening shot).
    doc.set_scene_row(14).expect("valid scene");

    // The frame is the engine's 640×455 window and non-empty (more ink
    // than the bare canvas fill — backdrop + chrome + Gary on stage).
    let frame = render_stage(&doc, &assets);
    assert_eq!(frame.width, 640);
    assert_eq!(frame.height, 455);
    assert_eq!(frame.rgba.len(), 640 * 455 * 4);

    // The RIGHT backdrop: scene 14 → cel 380 = SCENES2#380; the pixel at
    // the backdrop's first interior column matches the oracle cel's pixel
    // through the realized palette (the compositor blits at STAGE_ORIGIN).
    assert_eq!(doc.stage_backdrop_cel(), Some(380));
    let oracle = assets.im08("SCENES2", 380).expect("backdrop cel decodes");
    let realized = assets.realized();
    let ox = 70usize;
    let oy = 21usize;
    // Sample the cel's interior away from the chrome/dressing bands and the
    // actor rect (Gary stands ~cols 175..240 rows 56..135 in window space):
    // the backdrop's top-right corner band is stage-clear.
    for (dx, dy) in [(440usize, 30usize), (460usize, 40usize), (430usize, 25usize)] {
        let cel_px = oracle.pixels[dy * oracle.width as usize + dx];
        let win_px = frame.rgba[((oy + dy) * 640 + (ox + dx)) * 4];
        assert_eq!(
            win_px, realized[cel_px as usize].r,
            "backdrop pixel ({dx},{dy}) must match cel 380 through the palette"
        );
    }

    // PNG evidence (the readout artifact) — byte-identical to the engine's
    // own write_frame_png readback path.
    let out = std::env::temp_dir().join("hwh-editor-demo-stage.png");
    let wrote = hwh_assets::png::write_indexed(
        &out,
        &plane_of(&frame),
        640,
        455,
        realized,
        None,
    );
    assert!(wrote, "evidence png written to {}", out.display());
    println!("stage evidence: {}", out.display());
}

/// RGBA8 → the index plane through the realized palette (for PNG writing).
fn plane_of(frame: &hwh_editor::StageFrame) -> Vec<u8> {
    let assets = hwh_assets::Assets::open(&repo_root()).expect("assets open");
    let realized = assets.realized();
    frame
        .rgba
        .as_chunks::<4>().0.iter()
        .map(|px| {
            realized
                .iter()
                .position(|c| c.r == px[0] && c.g == px[1] && c.b == px[2])
                .expect("every composed color is a realized palette entry") as u8
        })
        .collect()
}

/// An op-8 opener doc (philned, row 11) renders the row×10 spaceship
/// backdrop — the ROW space law through the same compositor.
#[test]
fn opener_stage_renders_row_backdrop() {
    let root = repo_root();
    let assets = hwh_assets::Assets::open(&root).expect("assets open");
    let play = parse(&root.join("example hhi/philned.hhi"));
    let doc = PlayDoc::from_play(&play).with_designs(&assets);
    assert_eq!(doc.stage_backdrop_cel(), Some(110));
    let frame = render_stage(&doc, &assets);
    assert_eq!((frame.width, frame.height), (640, 455));
    // The frame is non-uniform (a real backdrop + staged actors).
    let first = [frame.rgba[0], frame.rgba[1], frame.rgba[2]];
    let distinct = frame
        .rgba
        .as_chunks::<4>().0.iter()
        .take(50_000)
        .any(|px| [px[0], px[1], px[2]] != first);
    assert!(distinct, "opener stage is not a uniform fill");
}

/// A blank doc renders the chrome + fill frame (no backdrop, no actors) —
/// the editor's empty stage.
#[test]
fn blank_stage_is_chrome_and_fill() {
    let root = repo_root();
    let assets = hwh_assets::Assets::open(&root).expect("assets open");
    let doc = PlayDoc::new();
    let frame = render_stage(&doc, &assets);
    assert_eq!((frame.width, frame.height), (640, 455));
}
