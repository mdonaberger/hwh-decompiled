//! THE PEAK GATE (owner ruling 2026-11-05, un-parking the peak-census
//! decision): the product voice — [`hwh_tts::sv::presets::bias_fixed`],
//! the shipped Win16 rows with the vendor's own 1998 bias words — must
//! be BOUNDED on every personality: no full-scale wraps anywhere. The
//! authentic rows stay the parity gates' generation (the pops are
//! engine-true, readout 001 run 20261104-2119); this gate pins the
//! bounded product surface the owner ruled for.

use hwh_tts::sv::VoiceEngine;
use hwh_tts::sv::engine::{SvEngine, VoiceSpec};

#[test]
fn bias_fixed_generation_is_bounded_on_every_row() {
    let text = "The quick brown fox jumps over the lazy dog.";
    for row in 0..20i32 {
        let mut eng = SvEngine::new();
        eng.set_bias_fixed(true);
        eng.set_param(hwh_tts::sv::ParamId::Personality, row)
            .expect("personality in range");
        let a = eng.speak(text, &VoiceSpec::default()).expect("speak");
        let mut peak: i32 = 0;
        let mut wraps = 0usize;
        let mut prev = 0.0f32;
        for &s in &a.samples {
            let m = ((s * 32768.0) as i32).abs();
            peak = peak.max(m);
            if prev * s < 0.0 && m > 30_000 {
                wraps += 1;
            }
            prev = s;
        }
        assert_eq!(wraps, 0, "row {row} ({}) wraps at full scale", eng.params().preset().name);
        assert!(
            peak <= 31_000,
            "row {row} ({}) peaks {peak} — the plateau ride is back",
            eng.params().preset().name
        );
    }
}

/// The shipped rows' authentic behavior is UNCHANGED by the switch:
/// with bias_fixed off the census rows still ride the plateau (the
/// engine-true pops the parity gates pin) — switching must not leak.
#[test]
fn authentic_generation_is_the_default() {
    let eng = SvEngine::new();
    assert!(!eng.params().bias_fixed);
    assert_eq!(eng.params().preset().params[22], 0, "row 0's shipped w22");
    let mut fixed = SvEngine::new();
    fixed.set_bias_fixed(true);
    assert_eq!(fixed.params().preset().params[22], -2, "row 0's 1998 w22");
}
