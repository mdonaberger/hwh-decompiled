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
    let mut cafe_frames = 0usize;
    for text in samples {
        let out = match eng.frames_text(text) {
            Ok(f) => f,
            Err(e) => {
                println!("== {text:?} -> ERR: {e}");
                continue;
            }
        };
        if text == samples[0] {
            cafe_frames = out.iter().map(|f| usize::from(f.frame_count)).sum();
        }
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
    // speak contract (L10): the full chain renders real audio; the span
    // band proves the event-count × N-law arithmetic end to end.
    match eng.speak(samples[0], &VoiceSpec::default()) {
        Ok(a) => {
            let frames = cafe_frames;
            // the synth plays from event index 5 (the lead-trim, ctl.rs
            // render_events doc) and pads to the 0x2000-byte pump buffer.
            let speech = frames.saturating_sub(5) * 91; // N = fs*1.25/rate, rate 150
            let ratio = a.samples.len() as f64 / speech.max(1) as f64;
            println!(
                "\nspeak(cafe) -> Ok: {} samples, {} frames → {} played; span {ratio:.2}×",
                a.samples.len(),
                frames,
                frames.saturating_sub(5)
            );
            assert!(
                speech <= a.samples.len() && a.samples.len() < speech + 4096,
                "render {len} samples vs {speech} played-event N-law words \
                 (must land inside one 0x2000-byte pump pad)",
                len = a.samples.len()
            );
        }
        Err(e) => panic!("speak must render through the full chain: {e}"),
    }
}
