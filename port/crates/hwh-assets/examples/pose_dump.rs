use hwh_assets::Assets;
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let assets = Assets::open(&root).unwrap();
    let db = hwh_assets::cast::load(&assets);
    for d in [3u32, 6, 7, 8, 10, 11, 13, 16] {
        let mut row = vec![];
        for p in 0..4u16 {
            if let Some(r) = db.poses.get(&(d, p)) { row.push(format!("p{}:f{}", p, r.facing)); }
        }
        let actr = db.actrs.get(&d).map(|a| a.name.clone()).unwrap_or_default();
        println!("design {} ({}): {}", d, actr, row.join(" "));
    }
    // ACTR w12 for designs
    for d in [3u32,6,7,8,10,11,13,16] {
        if let Some(a) = db.actrs.get(&d) { println!("actr {} w12={}", a.name, a.words[11]); }
    }
}
