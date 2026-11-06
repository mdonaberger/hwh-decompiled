use hwh_assets::png::write_indexed;
use hwh_host::Framebuffer;
fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() { root.pop(); }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let entries = assets.realized();
    // One canvas 640x480; lay the cels out grid-wise.
    let mut fb = Framebuffer::sized(640, 480);
    fb.plane_mut().fill(7);
    let mut x = 5; let mut y = 5; let mut row_h = 0;
    for id in [9i16, 128, 129, 130, 131, 132, 133, 134, 135, 136] {
        let Some(c) = assets.im08("UNMAIN", id) else { continue };
        if x + c.width as i32 > 635 { x = 5; y += row_h + 6; row_h = 0; }
        hwh_host::blit::blit_cel(&mut fb, &c, x, y);
        x += c.width as i32 + 6;
        row_h = row_h.max(c.height as i32);
    }
    let out = root.join(".omc/org/20261104-2119/readouts/unmain-sheet.png");
    write_indexed(out.as_path(), fb.plane(), fb.width().into(), fb.height().into(), entries, None);
    println!("sheet at {}", out.display());
}
