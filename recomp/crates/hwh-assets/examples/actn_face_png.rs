//! Render the tree's face-piece Im08s (the ACTN 603 Face-op ids). Read-only.
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = hwh_assets::rsrc::ResourceLibrary::load_dir(&root.join("iso_extract")).unwrap();
    let out_dir = root.join("recomp/target/w35-actn/cels");
    let realized = hwh_assets::palette::realize(&lib.clut999().unwrap());
    for id in [6000i16, 6001, 6002, 6003, 6004, 6005, 6006, 6007, 6008, 8301, 8302, 8303, 8304] {
        let Some(data) = lib.resource(b"Im08", id) else {
            println!("Im08 {id}: ABSENT");
            continue;
        };
        let Some(img) = hwh_assets::im08::decode(data) else {
            println!("Im08 {id}: decode failed");
            continue;
        };
        let path = out_dir.join(format!("cel{:05}.png", id));
        hwh_assets::pngenc::write_indexed(&path, &img.pixels, img.width, img.height, &realized, img.transparent_index);
        println!("Im08 {id}: {}x{} anchor=({},{})", img.width, img.height, img.anchor_x, img.anchor_y);
    }
}
