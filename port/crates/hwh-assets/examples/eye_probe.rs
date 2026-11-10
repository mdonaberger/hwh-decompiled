use hwh_assets::Assets;
fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let assets = Assets::open(&root).unwrap();
    let db = hwh_assets::cast::load(&assets);
    for d in [7u32, 8, 10, 12, 15, 18, 19, 20] {
        let actr = db.actrs.get(&d).map(|a| a.name.clone()).unwrap_or_default();
        let mut row = vec![];
        for m in 0..8u16 {
            match db.exprs.get(&(d, m)) {
                Some(r) => row.push(format!("m{m}:{}-{}", r.w1, r.w2)),
                None => row.push(format!("m{m}:-")),
            }
        }
        println!("design {d} ({actr}) {}", row.join(" "));
    }
}
