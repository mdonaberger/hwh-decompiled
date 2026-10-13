//! L2 inventory: scan the ACTORS2/ACTORS3 resource families for every present
//! Im08 cel id with its anchor+dims (read-only helper, not shipped).
//! Run from recomp/: cargo run --release -p hwh-assets --example l2_inventory
use hwh_assets::ResourceLibrary;
fn main() {
    let lib = ResourceLibrary::load_dir(std::path::Path::new("../iso_extract")).expect("lib");
    for (rf, base) in [("ACTORS2.RF", 13000i16), ("ACTORS3.RF", 16000i16)] {
        println!("== {rf}");
        for id in base..base + 1000 {
            if let Some((path, data)) = lib.lookup(b"Im08", id) {
                if let Some(img) = hwh_assets::im08::decode(data) {
                    let file = path.file_name().unwrap().to_string_lossy();
                    if file == rf || file.ends_with(".RF") {
                        println!(
                            "{id}: {}x{} anchor=({},{}) <- {}",
                            img.width, img.height, img.anchor_x, img.anchor_y, file
                        );
                    }
                }
            }
        }
    }
}
