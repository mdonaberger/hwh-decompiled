//! Probe: print Im08 anchors + dims for the cast sprite ids (ticket 016
//! slice 29e — the actor anchor question). Read-only helper, not shipped.
fn main() {
    let lib = hwh_assets::ResourceLibrary::load_dir(std::path::Path::new("../iso_extract"))
        .expect("load iso_extract");
    for id in [
        16000, 16100, 16102, 16200, 16202, // ACTORS3: Gary(16), Ruth(17)
        20000, 20100, 20102, // ACTORS4: Anna(20)
        15000, 15100, 15102, // ACTORS2: ballcap(15)
        18000, 18100, 18102, // ACTORS4: Baby(18)
        11000, 11100, 11102, // ACTORS2: Jenny(11)
        12000, 12100, 12102, // ACTORS2: Susan(12)
        1101, // ACTORS1 custom
        600, 601, 602, // scene bg/fg families
    ] {
        match lib.lookup(b"Im08", id) {
            Some((path, data)) => match hwh_assets::im08::decode(data) {
                Some(img) => println!(
                    "Im08 {id:5}: {}x{} anchor=({},{}) hdr={:02x?}  <- {}",
                    img.width,
                    img.height,
                    img.anchor_x,
                    img.anchor_y,
                    &data[..12],
                    path.file_name().unwrap().to_string_lossy()
                ),
                None => println!("Im08 {id:5}: DECODE FAIL"),
            },
            None => println!("Im08 {id:5}: MISSING"),
        }
    }
}
