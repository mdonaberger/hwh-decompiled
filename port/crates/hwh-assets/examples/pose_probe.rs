use hwh_assets::Assets;
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let assets = Assets::open(&root).unwrap();
    let db = hwh_assets::cast::load(&assets);
    for d in [7u32, 8, 10] {
        let mut row = vec![];
        for p in 0..20u16 {
            if let Some(r) = db.poses.get(&(d, p)) {
                row.push(format!("p{p}:X{}f{}", r.x, r.facing));
            }
        }
        println!("design {d}: {}", row.join(" "));
    }
}
