//! Render the intro-music candidates to WAV for owner review.
fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() { root.pop(); }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let out = root.join(".omc/org/20261104-2119/readouts/wavs/intro");
    std::fs::create_dir_all(&out).ok();
    for (stem, id) in [("SOUND3", 1013i16), ("SOUND3", 1011), ("SOUND3", 1016)] {
        let Some((samples, rate, _)) = hwh_app::mix::decode_cue(&assets, stem, id, false) else { continue };
        let mut wav = Vec::new();
        let byte_rate = rate * 2;
        wav.extend_from_slice(b"RIFF");
        let sz = (samples.len() * 2 + 36) as u32;
        wav.extend_from_slice(&sz.to_le_bytes());
        wav.extend_from_slice(b"WAVEfmt ");
        wav.extend_from_slice(&16u32.to_le_bytes());
        wav.extend_from_slice(&1u16.to_le_bytes());
        wav.extend_from_slice(&1u16.to_le_bytes());
        wav.extend_from_slice(&(rate as u16).to_le_bytes());
        wav.extend_from_slice(&(byte_rate as u16).to_le_bytes());
        wav.extend_from_slice(&2u16.to_le_bytes());
        wav.extend_from_slice(&16u16.to_le_bytes());
        wav.extend_from_slice(b"data");
        wav.extend_from_slice(&(samples.len() as u32 * 2).to_le_bytes());
        for s in &samples { wav.extend_from_slice(&s.to_le_bytes()); }
        let p = out.join(format!("{stem}_{id}.wav"));
        std::fs::write(&p, wav).ok();
        println!("wrote {}", p.display());
    }
}
