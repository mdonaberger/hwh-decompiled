//! Render every Im08 of bodies 6 and 8 + print the anchor table. Read-only.
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::rsrc::ResourceLibrary::load_dir(&root.join("iso_extract")).unwrap();
    let out_dir = root.join("recomp/target/w35-actn/cels");
    let realized = hwh_assets::palette::realize(&lib.clut999().unwrap());
    for body in [6i32, 8] {
        for fam in 0..10 {
            for fr in 0..100 {
                let id = body * 1000 + fam * 100 + fr;
                if id > 8999 { continue }
                let Some(data) = lib.resource(b"Im08", id as i16) else { continue };
                let Some(img) = hwh_assets::im08::decode(data) else { continue };
                // whole-figure filter: height >= 150 (skip tiny patches) but keep
                // face-sized pieces too — print everything, render everything.
                let path = out_dir.join(format!("cel{:05}.png", id));
                hwh_assets::pngenc::write_indexed(&path, &img.pixels, img.width, img.height, &realized, img.transparent_index);
                println!("{} {}x{} a=({},{})", id, img.width, img.height, img.anchor_x, img.anchor_y);
            }
        }
    }
}
