
// The caption-duration validation (2026-11-06): the user recording's timed
// captions (user-recording-1108/durations.json, 240fps capture) vs the
// port's duration law. "Hello!" observed 1.10s EXACTLY = 33 ticks; "Why
// hello there." within one capture frame (1.47 vs 1.50). Longer visible
// spans (Mama mia! +0.3s, the boogie-board line +2.1s) are script HOLDS
// after speech — the caption law: starts + speech core = TTS ticks,
// visibility extended by script timing (the captions.rs [VERIFY] paging
// note's audio-driven half, now evidence-backed).
#[test]
fn caption_duration_matches_the_user_recording() {
    let eng = hwh_tts::sv::SvEngine::new();
    assert_eq!(eng.speech_duration_ticks("Hello").unwrap(), 33, "1.10s observed");
    let why = eng.speech_duration_ticks("Why hello there").unwrap();
    assert!((43..=45).contains(&why), "1.50s observed ±1 frame: {why}");
}
