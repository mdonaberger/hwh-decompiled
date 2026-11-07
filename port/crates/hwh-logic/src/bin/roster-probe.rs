// quick probe: dump ACTR w12 + POSE facing/x per design
fn main() {
    let root = std::path::PathBuf::from(std::env::var("HWH_ROOT").unwrap_or_else(|_| "../..".into()));
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let db = hwh_assets::cast::load(&assets);
    println!("design w12 | POSE facing/x (pose 0..3)");
    for d in 1..=22u32 {
        let a = db.actrs.get(&d);
        let w12 = a.map(|x| x.facing0()).unwrap_or(9999);
        let mut row = String::new();
        for p in 0..4u16 {
            match db.poses.get(&(d, p)) {
                Some(r) => row.push_str(&format!(" f{}x{}={} ", r.facing, r.x, r.name)),
                None => row.push_str(" ---"),
            }
        }
        println!("{:2} {:3} |{}", d, w12, row);
    }
    println!("misses: {:?}", db.misses);
    println!("expr16/7: {:?}", db.exprs.get(&(16, 7)));
    println!("expr12/1: {:?}", db.exprs.get(&(12, 1)));
}
