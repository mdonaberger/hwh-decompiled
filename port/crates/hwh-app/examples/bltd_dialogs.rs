//! bltd_dialogs — render MAIN.RF's BLTd dialog templates through the
//! port (round 47): the first visual consumer of `hwh_assets::bltd`.
//! Targets: 130 the "Click OK please." alert, 131 the save alert,
//! 204 the Character Profile, 208 the title dialog (the literal
//! "\2..\10 Seconds" menu label). Chrome is port-authored (bltd_ui.rs
//! header); geometry is the pinned round-46 placement law.
fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let rf = assets.rf("MAIN").expect("main");
    let atlas = hwh_assets::GlyphAtlas::decode(
        &std::fs::read(root.join("golden/macos9/sessions/original-bioclass/font/font-comicsans-10px.bin"))
            .unwrap(),
    )
    .unwrap();
    let entries = assets.realized();

    // (id, stage origin). The alerts carry absolute window rects
    // (top 93, left 62) — origin (0,0) honors them; the editor dialogs
    // carry (0,0,h,w) sizes, so they are centered on the 640×455 stage.
    for (id, origin) in [
        (130i16, (0i32, 0i32)),
        (131, (0, 0)),
        (204, (13, 220)),
        (208, (70, 195)),
    ] {
        let Some(r) = rf.find("BLTd", id) else { continue };
        let d = rf.data_of(r).unwrap();
        let tpl = hwh_assets::bltd::decode(&d).expect("decode");
        let mut fb = hwh_host::Framebuffer::sized(640, 455);
        fb.plane_mut().fill(hwh_host::bltd_ui::BG);
        let drawn = hwh_host::bltd_ui::draw_dialog(&mut fb, &atlas, &tpl, origin);
        let out = format!("/tmp/bltd-{id}.png");
        let out_path = std::path::Path::new(&out);
        if !hwh_assets::png::write_indexed(
            out_path,
            fb.plane(),
            fb.width().into(),
            fb.height().into(),
            entries,
            None,
        ) {
            panic!("png write failed: {out}");
        }
        println!(
            "BLTd {id}: {} items, {} drawn controls -> {out}",
            tpl.items.len(),
            drawn
        );
    }
}
