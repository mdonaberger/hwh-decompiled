fn main() {
    let lib = hwh_assets::rsrc::ResourceLibrary::load_dir(std::path::Path::new("/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract")).unwrap();
    let mut strs: Vec<i16> = lib.ids(b"STR#").into_iter().collect();
    strs.sort();
    for id in strs {
        if let Some(d) = lib.resource(b"STR#", id) {
            println!("STR# {} len {} : {:02x?}", id, d.len(), &d[..d.len().min(60)]);
        }
    }
}
