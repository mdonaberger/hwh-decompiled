//! Duration census: the longest snd resources (intro-music candidates).
fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() { root.pop(); }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let mut rows: Vec<(f32, String, i16)> = Vec::new();
    for stem in ["MAIN", "SOUND1", "SOUND2", "SOUND3", "SOUND4", "SOUND5"] {
        let Ok(rf) = assets.rf(stem) else { continue };
        for res in &rf.resources {
            if res.type_code != "snd " { continue; }
            if let Some((samples, rate, _)) = hwh_app::mix::decode_cue(&assets, stem, res.id, false) {
                rows.push((samples.len() as f32 / rate as f32, stem.into(), res.id));
            }
        }
    }
    rows.sort_by(|a, b| b.0.partial_cmp(&a.0).unwrap());
    println!("decoded {} snd resources; top 12 by duration:", rows.len());
    for (secs, stem, id) in rows.iter().take(12) {
        println!("  {stem}/{id}: {secs:.1}s");
    }
}
