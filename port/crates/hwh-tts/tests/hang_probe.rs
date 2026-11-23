use hwh_tts::sv::engine::SvEngine;
#[test]
fn hang_probe() {
    println!("++ frames_text");
    let mut eng = SvEngine::new();
    eng.set_reference_generation(true);
    let frames = eng.frames_text("banana").expect("frames");
    println!("++ frames {} last code {}", frames.len(), frames.last().unwrap().code);
    let recs: Vec<hwh_tts::sv::PhonemeRecord> = frames.iter().map(|f| hwh_tts::sv::PhonemeRecord {
        code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags: f.flags,
        context: hwh_tts::sv::engine_tables::t4_feature(f.code),
        raw: [0; hwh_tts::sv::record::RECORD_STRIDE],
    }).collect();
    println!("++ recs {}", recs.len());
    for (i, r) in recs.iter().enumerate() { println!("   [{}] code {} dur {} flags {:#x} frames {}", i, r.code, r.duration_ms, r.flags, hwh_tts::sv::record::duration_to_frames(r.duration_ms)); }
    let ctx = eng.render_config();
    let classes: Vec<u16> = recs.iter().map(|r| u16::from(hwh_tts::sv::record::classify(r.context))).collect();
    println!("++ emit");
    let events = hwh_tts::sv::fn08::emit_utterance(&recs, &ctx, &classes);
    println!("++ events {}", events.len());
    println!("++ contour");
    let _ = hwh_tts::sv::contour::sentence_pass(&recs, 0);
    println!("++ done");
}
