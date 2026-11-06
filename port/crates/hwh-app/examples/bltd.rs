fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() { root.pop(); }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let rf = assets.rf("UNMAIN").expect("unmain");
    for id in [200i16, 201, 202, 951, 952, 1000, 1001, 1002] {
        let res = rf.find("BLTd", id);
        let Some(r) = res else { continue };
        let Some(d) = rf.data_of(r) else { continue };
        if id == 951 || id == 200 { println!("BLTd {id} ({} B) full: {:02x?}", d.len(), d); }
    }
    // Hot# 0 — the hotspot list (rect + id pairs?)
    if let Some(r) = rf.find("Hot#", 0) {
        let d = rf.data_of(r).unwrap();
        println!("Hot#0 ({} B) first 32: {:02x?}", d.len(), &d[..32.min(d.len())]);
    }
}
