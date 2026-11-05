//! peak_census_gate.rs — the six-voice peak census parity gate (org run
//! 20261104-2119, ticket 000-task-peak-census).
//!
//! THE FINDING THIS GATE PINS: the six popping voices (Child 3,
//! Mellow Male 6, Crisp Male 7, Robotoid 9, Colossus 11, Choir Boy 19)
//! pop because the GAME's own Win16 personality rows drive the ENGINE
//! past its own output word-wrap — the rig engine (SVctl32 1998 under
//! Wine) was captured rendering BOTH row sets:
//!
//! - `e` cells: the engine's OWN 1998 rows (pristine /tmp/b7/engine
//!   binaries). BOUNDED — wraps 0 on every cell, peaks ≤ 17744.
//! - `w` cells: the same engine with the GAME's Win16 table patched
//!   into both row mirrors (SVctl32 0x1c0166a0 / SVENG32 0x1c24c318, 20
//!   ×74 B records). POPS — identical wrap counts and ±1 LSB peaks to
//!   the port's own Win16-generation renders on every word.
//!
//! The wrap site is the engine's own unclamped output emit
//! (`shl ax,3; stosw`, SVctl32 0x1c0068bf — 11025 Hz 16-bit path); the
//! only internal bound in the chain is the T3308 saturation plateau
//! (word indices ≥ 64 read 32767), which the port already implements.
//! ENGINE-TRUE: there is no missing port-side law — the port tracks the
//! engine per sample on both row sets, pops included.
//!
//! Parity bounds: WORDS are the tight pin (the port tracks the engine
//! within 2 LSB; wrap counts within 1 — the capture's ±1 LSB is the
//! f32-seam truncation). The pangram (sentence) carries the known
//! phonemizer event-stream divergence family (the b10 open fields:
//! syllable flags → durations), so its peak bound is 6% and its wrap
//! bound 20% — NOT this ticket's defect family, pinned separately by
//! the b10 ratchet.
//!
//! Fixtures: `engine{e,w}_pcm_p{pid}_{slug}_{word}.wav`, captured per
//! the readout recipe (one rig session per personality per row set;
//! leak-clear recipe between sessions; scripts
//! /tmp/census/{engine_census,engine_capture,dump_mix_trace}.py).
//! See fixtures/engine-captures/PROVENANCE.md §peak-census.

use hwh_tts::sv::engine::SvEngine;
use hwh_tts::sv::engine::VoiceEngine;
use hwh_tts::sv::engine::VoiceSpec;
use hwh_tts::sv::param::ParamId;

const RATE: u32 = 11025;

/// (pid, slug): the six popping voices.
const VOICES: [(usize, &str); 6] = [
    (3, "Child"),
    (6, "MellowMale"),
    (7, "CrispMale"),
    (9, "Robotoid"),
    (11, "Colossus"),
    (19, "ChoirBoy"),
];

/// The standard word set + the census sentence.
const WORDS: [&str; 5] = ["cafe", "cabana", "hello", "fox", "banana"];
const PANGRAM: &str = "The quick brown fox jumps over the lazy dog.";

fn fixture_dir() -> String {
    format!("{}/tests/fixtures/engine-captures/peak-census", env!("CARGO_MANIFEST_DIR"))
}

fn read_wav_i16(path: &str) -> (u32, Vec<i16>) {
    let b = std::fs::read(path).unwrap_or_else(|e| panic!("fixture {path}: {e}"));
    assert_eq!(&b[0..4], b"RIFF", "{path}: not RIFF");
    let rate = u32::from_le_bytes([b[24], b[25], b[26], b[27]]);
    let mut pcm = Vec::with_capacity((b.len() - 44) / 2);
    for c in b[44..].as_chunks::<2>().0 {
        pcm.push(i16::from_le_bytes(*c));
    }
    (rate, pcm)
}

fn census(pcm: &[i16]) -> (u32, usize) {
    let peak = pcm.iter().map(|&v| v.unsigned_abs()).max().unwrap_or(0);
    let wraps = pcm
        .windows(2)
        .filter(|w| {
            let d = i32::from(w[1]) - i32::from(w[0]);
            d.abs() > 32768
        })
        .count();
    (u32::from(peak), wraps)
}

fn to_i16(samples: &[f32]) -> Vec<i16> {
    samples
        .iter()
        .map(|&s| (s.clamp(-1.0, 1.0) * 32767.0) as i16)
        .collect()
}

fn port_render(win16_rows: bool, pid: usize, text: &str) -> Vec<i16> {
    let mut eng = SvEngine::new();
    if !win16_rows {
        eng.set_reference_generation(true);
    }
    eng.set_param(ParamId::Personality, pid as i32)
        .expect("pid in range");
    let a = eng
        .speak(text, &VoiceSpec::default())
        .unwrap_or_else(|e| panic!("p{pid} {text:?}: {e}"));
    assert_eq!(a.sample_rate, RATE);
    to_i16(&a.samples)
}

/// THE PARITY GATE: every cell of the census matrix — port vs the
/// vendored engine capture, both row sets, words tight / pangram loose.
#[test]
fn peak_census_parity_gate() {
    let mut w_pangram_pops = 0usize;
    for (pid, slug) in VOICES {
        // (fixture slug, speak text)
        let cells = WORDS
            .iter()
            .map(|w| (*w, *w))
            .chain(std::iter::once(("pangram", PANGRAM)));
        for (word, text) in cells {
            let sent = word == "pangram";
            for (tag, win16_rows) in [("e", false), ("w", true)] {
                let path = format!(
                    "{}/engine{tag}_pcm_p{pid:02}_{slug}_{word}.wav",
                    fixture_dir()
                );
                let (rate, engine) = read_wav_i16(&path);
                assert_eq!(rate, RATE, "{path}");
                let (epeak, ewraps) = census(&engine);
                let port = port_render(win16_rows, pid, text);
                let (ppeak, pwraps) = census(&port);
                // engine truth: the 1998 rows never wrap; the game's rows pop.
                if tag == "e" {
                    assert_eq!(ewraps, 0, "{path}: the 1998-row engine must stay bounded");
                } else if sent && ewraps > 0 {
                    w_pangram_pops += 1;
                }
                // peak parity: words 0.5% (the observed tracking is ±1 LSB
                // with one 0.14% event-divergence outlier), pangram 6% (the
                // phonemizer event-stream family)
                let peak_tol = if sent {
                    (epeak / 100 * 6).max(48)
                } else {
                    (epeak / 200).max(2)
                };
                assert!(
                    ppeak.abs_diff(epeak) <= peak_tol,
                    "{tag}p{pid:02} {slug} {word}: port peak {ppeak} vs engine {epeak} \
                     (tol {peak_tol})"
                );
                // wrap parity: words ±1, pangram ±max(20%, 2)
                let wrap_tol = if sent { (ewraps / 5).max(2) } else { 1 };
                assert!(
                    pwraps.abs_diff(ewraps) <= wrap_tol,
                    "{tag}p{pid:02} {slug} {word}: port wraps {pwraps} vs engine {ewraps} \
                     (tol {wrap_tol})"
                );
                println!(
                    "{tag}p{pid:02} {slug:10} {word:7}: engine peak {epeak:5} wraps {ewraps:4} | \
                     port peak {ppeak:5} wraps {pwraps:4}"
                );
            }
        }
    }
    assert_eq!(
        w_pangram_pops, 6,
        "the patched-row engine must pop on all six pangram renders"
    );
}
