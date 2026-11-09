// quick probe: dump ACTR w12 + POSE facing/x per design
fn main() {
    // The repo-root law (hwh-editor-gui's resolve_root): HWH_ROOT wins,
    // else walk up from cwd for iso_extract/MAIN.RF.
    let root = std::env::var("HWH_ROOT")
        .map(std::path::PathBuf::from)
        .ok()
        .or_else(|| {
            let mut cwd = std::env::current_dir().ok()?;
            for _ in 0..8 {
                if cwd.join("iso_extract/MAIN.RF").exists() {
                    return Some(cwd);
                }
                if !cwd.pop() {
                    break;
                }
            }
            None
        })
        .expect("assets: MAIN.RF not found — set HWH_ROOT to the hwh-decompiled repo root");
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
