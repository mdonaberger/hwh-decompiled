//! L9 evidence dump (run: `cargo test -p hwh-tts --test frames_evidence
//! -- --ignored --nocapture`) — writes the frame-stream output of the
//! REAL phoneme→frame prefix for /tmp probing. NOTE: this is NOT audio —
//! the per-sample DSP stream decode is pending (sv::dsp module docs), so
//! `speak` refuses; these are the grounded frames the CEO can diff.
use hwh_tts::sv::{SvEngine, VoiceEngine, VoiceSpec};

#[test]
#[ignore]
fn dump_frames_evidence() {
    let eng = SvEngine::new();
    let samples = [
        "cafe",
        "cabana water",
        "Gabriel took the vacant table at the cabaret.",
    ];
    for text in samples {
        let out = match eng.frames_text(text) {
            Ok(f) => f,
            Err(e) => {
                println!("== {text:?} -> ERR: {e}");
                continue;
            }
        };
        let total: u32 = out.iter().map(|f| u32::from(f.frame_count)).sum();
        let ms: u32 = out.iter().map(|f| u32::from(f.duration_ms)).sum();
        println!("== {text:?} -> {} phonemes, {ms} ms, {total} frames (8 ms each)", out.len());
        for f in &out {
            let t = hwh_tts::sv::engine_tables::T4_PHONEMES[f.code as usize % 110].name;
            println!("   {:>5} ({:#04x}) stress {} dur {:>4} ms frames {:>3} params {:?}",
                t, f.code, f.stress, f.duration_ms, f.frame_count, f.params);
        }
        let _ = std::fs::write(
            format!("/tmp/sv_l9_frames_{}.txt", text.split(' ').next().unwrap_or("x").to_ascii_lowercase()),
            format!("text: {text}\nphonemes: {}\ntotal_ms: {ms}\ntotal_frames: {total}\n", out.len()),
        );
    }
    // speak contract: the grounded prefix then the honest refusal
    match eng.speak(samples[0], &VoiceSpec::default()) {
        Ok(_) => panic!("speak must refuse while the DSP stream decode is pending"),
        Err(e) => println!("\nspeak(cafe) -> Err: {e}"),
    }
}
