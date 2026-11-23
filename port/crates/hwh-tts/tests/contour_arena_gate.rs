//! THE CONTOUR ARENA GATE (org run 20261104-1314).
//!
//! Byte-diffs the port's per-sentence contour arena (the multipass
//! driver: pre-scan → stages → fill/tail → pursuit, once per comma
//! segment — 2 + #comma passes) against the winedbg captures of run
//! 20261104-1129 (stages2.log: the prescan/fill snapshots h1-h3 per
//! sentence, taken at 0x1c00f550/0x1c00fdf0 through the live arena
//! pointers) plus this run's fill-entry/stage-B-entry captures
//! (fill2_mhv.log / stb_mhv_1c00f6b0.log / sh_mhv.log):
//!
//! - e0 seed (walk A/B + the class-word fixups) per sentence,
//! - cc after pass 1 and after pass 2 (the pass-2 bytes sit at
//!   cc[Σ walked..] — helloLily `37 37 3e 39` at cc[2..6], mhv
//!   `3d 3b 3b 39 39` at cc[4..9]),
//! - the full final cc per sentence.
//!
//! Capture provenance: Gcenx wine /tmp/b5, pristine binaries
//! /tmp/b7/engine, one-bp-per-run; evidence copies in
//! .omc/org/20261104-1129/evidence/captures/.

use hwh_tts::sv::contour::sentence_pass;
use hwh_tts::sv::engine::SvEngine;
use hwh_tts::sv::record::PhonemeRecord;

fn arena_of(text: &str) -> hwh_tts::sv::contour::ContourArena {
    let mut eng = SvEngine::new();
    eng.set_reference_generation(true);
    let frames = eng.frames_text(text).expect("frames");
    let records: Vec<PhonemeRecord> = frames
        .iter()
        .map(|f| PhonemeRecord {
            code: f.code,
            duration_ms: f.duration_ms,
            stress: f.stress,
            flags: f.flags,
            context: hwh_tts::sv::engine_tables::t4_feature(f.code),
            raw: [0; hwh_tts::sv::record::RECORD_STRIDE],
        })
        .collect();
    sentence_pass(&records, 0)
}

fn hex(v: &[u8]) -> String {
    v.iter().map(|b| format!("{b:02x}")).collect()
}

/// The multipass driver + pass-1 cascade run-fill gates (LANDED run
/// 20261104-1900): the driver was already capture-matched (run 1727), and
/// the pass-1 run-fill writer now reproduces the engine's arena bytes on
/// both windows — mhv cc 45 3f 3a 3c | 3d 3b 3b 39 39 (mhvPRES h2/h3),
/// helloLily cc 41 39 | 37 37 3e 39 (lilyPRES h2/h3). The walk counter
/// law (no unstressed decrement), the run-fill [k−inner,k) writer and the
/// pursuit W = 0x1c are the laws that closed it.
#[test]
fn hello_lily_arena_matches_capture() {
    let a = arena_of("Hello, is this Lily?");
    let n = a.c8.len() - 3;
    // n = 6 (the engine's flags&0x80 count); e8 = 3 prescans (2 + comma).
    assert_eq!(a.utterance, 3, "prescan count");
    // walk A/B + fixups seed: byte-exact vs the capture
    // (stages2.log lilyPRES h1 + engine_arena_helloLily_u1.txt).
    assert_eq!(hex(&a.e0[..n]), "29c0808029c0", "e0 seed");
    // cc: pass 1 wrote [41, 39] (lilyPRES h2), pass 2 wrote [37, 37, 3e, 39]
    // (lilyPRES h3 through the +2 pointers) — the full final cc.
    assert_eq!(hex(&a.cc[..n]), "413937373e39", "cc");
}

/// The mhv pass-1 cascade gate (LANDED run 20261104-1900): pass 1's
/// run-fill writes cc[1..3) = 3f 3a (the run BEFORE the stressed slot 3)
/// and pass 2 writes cc[4..9) = 3d 3b 3b 39 39 — the full final cc
/// 45 3f 3a 3c 3d 3b 3b 39 39 matches mhvPRES h2+h3 byte-exact.
#[test]
fn mhv_arena_matches_capture() {
    let a = arena_of("mother have five, moving heavy vans");
    let n = a.c8.len() - 3;
    assert_eq!(a.utterance, 3, "prescan count");
    // e0 seed byte-exact vs the capture (mhvPRES h1).
    assert_eq!(hex(&a.e0[..n]), "298080e727802980e7", "e0 seed");
    // cc: pass 1 wrote [45, 3f, 3a, 3c] (mhvPRES h2), pass 2 wrote
    // [3d, 3b, 3b, 39, 39] at cc[4..9] (mhvPRES h3 through the +4
    // pointers).
    assert_eq!(hex(&a.cc[..n]), "453f3a3c3d3b3b3939", "cc");
}
