use std::path::Path;
fn main() {
    let root = std::env::var("HWH_ROOT").unwrap_or_else(|_| "../..".into());
    let assets = hwh_assets::Assets::open(Path::new(&root)).expect("assets");
    let mut c = hwh_logic::CelResolver::new(&assets);
    for (d, a) in [(16u32, 5i16), (22u32, 1i16)] {
        let s = c.action_script(d, a).expect("script");
        println!("design {d} act {a}: total {} frames {}", s.total_ticks, s.frames.len());
        for (i, f) in s.frames.iter().enumerate().take(30) {
            println!("  [{i}] {:?}", f);
        }
    }
}
