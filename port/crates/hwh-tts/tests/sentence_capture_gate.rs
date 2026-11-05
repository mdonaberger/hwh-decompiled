//! THE SENTENCE-CAPTURE GATE (org run 20261104-1129).
//!
//! Byte-diffs the port's FULL per-sentence chain (slice → ring → flag
//! passes → fn+0x04) against the three winedbg ring captures of this
//! run — the per-record (code, duration_ms, flags) triples the engine's
//! own fn+0x04 wrote:
//!
//! - `Hello, is this Lily?` p00 (the owner's sentence — one utterance;
//!   the ring carries the comma record, the Z|DH glottal Q, and the
//!   '?' terminator 2(140) with NO statement tail),
//! - `mother have five, moving heavy vans` p00 (the M/H/V class
//!   sentence — the comma-phrase 1c release after "five"),
//! - `The quick brown fox jumped over the lazy dog` p00 (the pangram).
//!
//! Capture provenance: /tmp/sentence/capture_chain.log +
//! capture_helloLily.log (dump_sentence.py, Gcenx wine /tmp/b5, pristine
//! binaries /tmp/b7/engine; ctx+0x20 ring walk per the 0951 method).
//! Comparison starts at each side's first phone record (the builder
//! prefixes differ by the port's trailing code-0 pad — [VERIFY-b]); the
//! phone stream to the END must match exactly.

use hwh_tts::sv::engine::SvEngine;
use hwh_tts::sv::phonemize::slice_sentences;

/// (code, duration_ms, flags) — the captured engine ring, phones onward.
type Ring = &'static [(u16, u16, u32)];

const HELLO_LILY: Ring = &[
    (75, 59, 0x1f0),   // /H   "Hello"
    (13, 129, 0x70),   // EH5
    (30, 47, 0x60),    // LX
    (39, 117, 0xcc),   // OW   — the comma's phrase-final pair 0x8|0x4
    (3, 200, 0x0),     // ,    — the comma record, 200 ms
    (24, 52, 0x188),   // IX   "is" — word-initial 0x100
    (69, 54, 0x0),     // Z    — bare; the sizzle record
    (64, 26, 0x0),     // Q    — the Z|DH word-boundary glottal
    (72, 32, 0x180),   // DH   "this" — word-initial 0x100|0x80
    (11, 73, 0x8),     // IH
    (65, 62, 0x0),     // S    — bare
    (55, 44, 0x1f0),   // L    "Lily"
    (11, 104, 0x70),   // IH5
    (30, 47, 0x60),    // LX
    (9, 86, 0xcc),     // IY   — the phrase-final pair 0x8|0x4
    (2, 140, 0x0),     // ?    — the terminator record, NO 1c/4 tail
    (27, 120, 0x100),  // 1b   — the closing silence pair
    (27, 120, 0x0),
];

const MHV: Ring = &[
    (60, 72, 0x1f0),   // M    "mother"
    (18, 125, 0x70),   // AH5
    (72, 36, 0xc0),    // DH
    (25, 81, 0x48),    // ER
    (75, 59, 0x180),   // /H   "have"
    (15, 108, 0x8),    // AE
    (71, 37, 0x0),     // V    — the voiced-fricative record
    (67, 69, 0x1b0),   // F    "five"
    (33, 320, 0x3c),   // AY5  — the comma's phrase-final pair
    (71, 51, 0x24),    // V    — the 0x04 run covers the phrase tail
    (28, 81, 0x24),    // 1c   — the comma-phrase release
    (3, 200, 0x0),     // ,
    (60, 72, 0x1f0),   // M    "moving"
    (41, 148, 0x70),   // UW4
    (71, 44, 0xc0),    // V
    (11, 65, 0x48),    // IH
    (62, 57, 0x40),    // NX
    (75, 44, 0x1f0),   // /H   "heavy"
    (13, 135, 0x70),   // EH5
    (71, 44, 0xc0),    // V
    (9, 68, 0x48),     // IY
    (71, 48, 0x1b0),   // V    "vans"
    (15, 247, 0x3c),   // AE5  — the sentence-final pair
    (61, 67, 0x24),    // N    — the 0x04 run to the end
    (69, 64, 0x24),    // Z
    (28, 81, 0x24),    // 1c   — the sentence-final release
    (4, 96, 0x0),      // 4    — the statement tail
    (27, 120, 0x100),  // 1b
    (27, 120, 0x0),
];

const PANGRAM: Ring = &[
    (72, 40, 0x180),   // DH   "the"
    (23, 56, 0x8),     // AX
    (85, 55, 0x1b0),   // KX   "quick" — the MID/BACK rewrite
    (56, 47, 0x30),    // W
    (11, 96, 0x38),    // IH5
    (84, 45, 0x20),    // K
    (77, 49, 0x1b0),   // B    "brown"
    (54, 41, 0x30),    // R
    (37, 185, 0x38),   // AW4
    (61, 48, 0x20),    // N
    (67, 69, 0x1b0),   // F    "fox"
    (17, 156, 0x38),   // AA5
    (85, 51, 0x20),    // KX
    (65, 53, 0x20),    // S
    (74, 74, 0x1b0),   // J    "jumped"
    (18, 114, 0x38),   // AH5
    (60, 55, 0x20),    // M
    (81, 45, 0x20),    // P
    (82, 46, 0x20),    // T
    (39, 158, 0x1f0),  // OW5  "over"
    (71, 44, 0xc0),    // V    — the voiced-fricative record
    (25, 81, 0x48),    // ER
    (72, 40, 0x180),   // DH   "the"
    (23, 56, 0x8),     // AX
    (55, 48, 0x1f0),   // L    "lazy"
    (31, 150, 0x70),   // EY5
    (69, 68, 0xc0),    // Z    — the voiced-fricative record
    (9, 68, 0x48),     // IY
    (78, 60, 0x1b0),   // D    "dog"
    (17, 318, 0x3c),   // AA5  — the sentence-final pair
    (79, 77, 0x24),    // G    — the 0x04 run to the end
    (28, 81, 0x24),    // 1c   — the sentence-final release
    (4, 96, 0x0),      // 4    — the statement tail
    (27, 120, 0x100),  // 1b
    (27, 120, 0x0),
];

fn first_phone(frames: &[hwh_tts::sv::Frame]) -> usize {
    frames
        .iter()
        .position(|f| f.code != 0 && f.code != 0x1b)
        .expect("ring carries phones")
}

fn diff(name: &str, text: &str, want: Ring) -> Result<(), String> {
    let mut eng = SvEngine::new();
    eng.set_reference_generation(true);
    let sentence = slice_sentences(text)
        .into_iter()
        .next()
        .expect("one sentence");
    let frames = eng.frames_text(&sentence).map_err(|e| e.to_string())?;
    let start = first_phone(&frames);
    // the capture's ring walk skips the code-0 word-gap pads (the
    // no-render records) — filter the port's frames the same way
    let got: Vec<(u16, u16, u32)> = frames[start..]
        .iter()
        .filter(|f| f.code != 0)
        .map(|f| (f.code, f.duration_ms, f.flags))
        .collect();
    let want: Vec<(u16, u16, u32)> = want.to_vec();
    let mut bad = Vec::new();
    let n = got.len().max(want.len());
    for i in 0..n {
        let g = got.get(i).copied();
        let w = want.get(i).copied();
        if g != w {
            bad.push(format!(
                "  [{:02}] got {:?} want {:?}{}",
                i,
                g,
                w,
                if g.is_none() || w.is_none() { "  (length)" } else { "" }
            ));
        }
    }
    if bad.is_empty() {
        println!("{name}: {} records — ring byte-exact vs the capture", want.len());
        Ok(())
    } else {
        Err(format!(
            "{name}: {}/{} records differ vs the capture:\n{}",
            bad.len(),
            n,
            bad.join("\n")
        ))
    }
}

#[test]
fn hello_lily_ring_matches_capture() {
    if let Err(e) = diff("helloLily", "Hello, is this Lily?", HELLO_LILY) {
        panic!("{e}");
    }
}

#[test]
fn mhv_ring_matches_capture() {
    if let Err(e) = diff("mhv", "mother have five, moving heavy vans", MHV) {
        panic!("{e}");
    }
}

/// CLOSED (was [VERIFY-pangram-fn04-pad-window]): the two deltas were
/// IH5 (engine 96, port 121) and OW5 (engine 158, port 183) — the port
/// OVER-added the +25, reading feat(B-2) at .text+0x1c2019b6 where the
/// binary reads byte 3 of the SCRATCH slot 0x1c25650c = the head-loaded
/// feat(B-1) saved at 0x1c201828 BEFORE the code(B-1)==0 pad
/// substitution (which patches only the working slot 0x1c256534).
/// IH5's B-1 = W(56, T1 0x08220026 — no byte-3 bit) and OW5's B-1 = the
/// gap pad: no +25 on either, exactly the capture. The SAME law fires
/// +25 on osama's EH5 and the am sentence's UH5 (B-1 = P(81), T1
/// 0x01400402 — bit set). 35/35 byte-exact.
#[test]
fn pangram_ring_matches_capture() {
    if let Err(e) = diff("pangram", "The quick brown fox jumped over the lazy dog", PANGRAM) {
        panic!("{e}");
    }
}
