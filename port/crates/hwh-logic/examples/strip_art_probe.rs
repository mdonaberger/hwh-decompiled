// throwaway probe (round 186 audit): which scene rows resolve thumbs?
fn main() {
    let root = std::env::current_dir()
        .expect("cwd")
        .ancestors()
        .find(|p| p.join("MAIN16.DLL").exists() || p.join("extracted").is_dir())
        .map(|p| p.to_path_buf())
        .expect("repo root");
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let mut r = hwh_logic::CelResolver::new(&assets);
    for row in [20i16, 21, 22, 23, 24, 25, 35, 36, 37, 38, 39, 40] {
        println!("row {row}: {}", r.scene_thumb(row).is_some());
    }
}
