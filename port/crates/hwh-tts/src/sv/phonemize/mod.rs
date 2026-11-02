//! The SoftVoice phonemizer — the full text→phoneme stage behind
//! [`crate::sv::PhonemeSource`].
//!
//! PIPELINE (per SVENG32 driver fn+0x0c @0x1c2067d0: tokenize → word
//! stages → LTS → post):
//! 1. [`commands::strip_commands`] — embedded `[\kw value]` marks →
//!    parameter commands (keyword table byte-exact from SVctl32 §C);
//! 2. words split on spaces; each word walked by [`lts::Lts`] (the
//!    exception lexicon + letter-to-sound database, byte-exact from
//!    SVENG32 .text 0x1c209dd8..0x1c249a40);
//! 3. each word's spelling parsed into tokens ([`stream`]);
//! 4. the 45 allophone rules applied ([`postproc`]);
//! 5. tokens packed into [`PhonemeRecord`]s with REAL codes (L9: the
//!    per-code table SVENG32 .data 0x1c24e918 — names, feature dwords,
//!    formant targets, lo/hi durations; record content law in
//!    [`crate::sv::record`]).
//!
//! NOT YET PORTED (honest gaps, each returns an error when hit):
//! - the number/ordinal/date stage (binary stage .text+0x8120 + the
//!   number pool `[286]=TUW5EY5TIYSIH2KS\`): digits in input → error;
//! - the syllable-position law inside the rules ((SP) is approximated —
//!   [VERIFY-syllable] in postproc.rs).

pub mod commands;
pub mod lts;
pub mod postproc;
pub mod rules;
pub mod stream;
pub mod tables;

use crate::sv::engine::{PhonemeRecord, PhonemeSource};
use std::sync::atomic::Ordering;

use stream::Token;

/// The SoftVoice phonemizer over the HH-authoritative table set — the
/// 16-bit svtran.dll database (B2): Hollywood High loads svtran.dll's
/// `SVTextToPhon@24`, so THIS database is the game-visible law. Where the
/// 16-bit and SVENG32 databases disagree, the 16-bit side wins here; the
/// SVENG32 extraction stays reachable via [`lts::Lts::default`] for A/B
/// (the pinned delta: 117/908 HH-corpus words — [`crate::sv::svtran`]).
pub struct SoftVoicePhonemizer {
    lts: lts::Lts,
}

impl Default for SoftVoicePhonemizer {
    fn default() -> Self {
        Self {
            lts: lts::Lts::svtran(),
        }
    }
}

impl SoftVoicePhonemizer {
    /// A fresh phonemizer (no mutable state beyond deferred-entry counts).
    #[must_use]
    pub fn new() -> Self {
        Self::default()
    }

    /// The full pipeline for one utterance. Returns the token stream and
    /// the applied-rewrite trace (for tests + the readout evidence).
    ///
    /// # Errors
    /// - embedded-command syntax errors (see [`commands`]);
    /// - digits in the input (number stage not ported);
    /// - a character with no LTS coverage at a word position;
    /// - a spelling that cannot be tokenized.
    pub fn phonemize(&self, text: &str) -> Result<(Vec<Token>, Vec<postproc::Rewrite>), String> {
        let (plain, cmds) = commands::strip_commands(text)?;
        let _ = cmds; // commands ride along; EngineParams application is the caller's law
        let words = plain.split(' ').filter(|w| !w.is_empty());
        let mut all: Vec<Token> = Vec::new();
        for word in words {
            let upper: Vec<u8> = word.bytes().map(|b| b.to_ascii_uppercase()).collect();
            for &b in &upper {
                if b.is_ascii_digit() {
                    return Err(format!(
                        "sv: number stage not ported (SVENG32 .text+0x8120): digit in input {word:?}"
                    ));
                }
                // '.'/'?' are consumed by the sentence slicer before this
                // stage (0x1c00ea30); ',' and '-' ride into the ring as
                // codes 3/4 (the char map 0x1c015ac8)
                if !(b.is_ascii_alphabetic() || matches!(b, b'\'' | b'-' | b',')) {
                    return Err(format!(
                        "sv: unsupported input char {:?} in {word:?} (the slicer consumes . ? only)",
                        b as char
                    ));
                }
            }
            // '-' → code 4 (the dash pause marker); split the word so the
            // LTS sees letters only (the map treats '-' as a marker char)
            for (si, sub) in upper.split(|&b| b == b'-').enumerate() {
                if si > 0 {
                    all.push(Token::Mark(4));
                }
                if sub.is_empty() {
                    continue;
                }
                // ',' → code 3 (the comma pause marker)
                let (sub, comma) = match sub.last() {
                    Some(b',') => (&sub[..sub.len() - 1], true),
                    _ => (sub, false),
                };
                let mut tokens = self.phonemize_word(sub, word)?;
                if !all.is_empty() {
                    all.push(Token::Mark(0));
                }
                all.append(&mut tokens);
                if comma {
                    all.push(Token::Mark(3));
                }
            }
        }
        postproc::apply(&all)
    }

    fn phonemize_word(&self, upper: &[u8], word: &str) -> Result<Vec<Token>, String> {
        if upper.is_empty() {
            return Ok(Vec::new());
        }
        // space-padded matching buffer (the db's inter-entry spaces are
        // word-boundary context)
        let mut text = b" ".to_vec();
        text.extend_from_slice(upper);
        text.push(b' ');
        let mut spelling = String::new();
        let mut cur = 1usize;
        while cur < text.len() - 1 {
            let m = self
                .lts
                .lookup(&text, cur)
                .ok_or_else(|| format!("sv: no LTS coverage for {word:?} at offset {}", cur - 1))?;
            spelling.push_str(&m.phonemes);
            cur += m.consumed;
        }
        stream::parse_spelling(&spelling)
    }

    /// Entries skipped for unproven test chars (diagnostic).
    #[must_use]
    pub fn deferred_entries(&self) -> u32 {
        self.lts.deferred.load(Ordering::Relaxed)
    }
}

/// The sentence slicer (SVctl32 0x1c00ea30): one ring per sentence —
/// `.` and `?` terminate a sentence and are CONSUMED (the slicer advances
/// ctx+8 past them, 0x1c00ea49-0x1c00ea6f); `@` terminates too (game-side
/// marker, accepted here for parity). The terminator record never enters a
/// ring — sentences end through the ring tail instead.
#[must_use]
pub fn slice_sentences(text: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut cur = String::new();
    for ch in text.chars() {
        match ch {
            '.' | '?' | '@' => {
                if !cur.trim().is_empty() {
                    out.push(std::mem::take(&mut cur));
                } else {
                    cur.clear();
                }
            }
            _ => cur.push(ch),
        }
    }
    if !cur.trim().is_empty() {
        out.push(cur);
    }
    out
}

impl PhonemeSource for SoftVoicePhonemizer {
    fn phonemize(&self, text: &str) -> Result<Vec<PhonemeRecord>, String> {
        let (tokens, _) = self.phonemize(text)?;
        records(&tokens)
    }
}

/// Phoneme name → T4 code (L9: the per-code table SVENG32 .data 0x1c24e918,
/// 110 × 26 B; names at +0x00 high-byte-first — see
/// `engine_tables::T4_PHONEMES`).
#[must_use]
pub fn code_by_name(name: &str) -> Option<u16> {
    let name = name.strip_prefix('/').unwrap_or(name); // T4 stores H as "/H"
    super::engine_tables::T4_PHONEMES
        .iter()
        .position(|r| r.name == name || r.name.strip_prefix('/') == Some(name))
        .map(|i| i as u16)
}

/// Pack the token stream into phoneme records with REAL codes — now the
/// RING law (fn0c-stream-law §3/§7): the builder walks the spelling chars,
/// stress digits/quote marks become their own marker records (codes 95-103 /
/// 0x68 / 0x69) AND write the preceding vowel's `+0x10` (0x1c0072b3-0x1c0072d8);
/// spaces are code 0 (the char map 0x1c015ac8 `' '`→0 — T1[0x00] 0x0410_0000
/// carries the allocator's no-render bit, so they occupy the ring/window but
/// emit no events). Durations stay 0 — the fn+0x04 expander writes them
/// ([`crate::sv::frames::SvFrameExpander`]). Unstressed vowels keep the
/// port's neutral 4 [VERIFY-unstressed-stress-slot] — the binary leaves the
/// calloc-zero stress unless a marker follows.
///
/// # Errors
/// A token whose name has no T4 record (e.g. an allophone the code table
/// does not list) — honest failure, never a guessed code.
pub fn records(tokens: &[Token]) -> Result<Vec<PhonemeRecord>, String> {
    let mut out = Vec::new();
    for t in tokens {
        let cons;
        let (name, stress) = match t {

            Token::Vowel(v, s) => (v.as_str(), i32::from(s.unwrap_or(4))),
            Token::Cons(c) => {
                cons = c.to_string();
                (cons.as_str(), 4)
            }
            Token::Syllabic(s) => (s.as_str(), 4),
            Token::Allophone(a) => {
                // the 45-rule outputs are SPELLING text (the binary's rule
                // stage rewrites the string; the builder's pair walk then
                // reads it — e.g. "AXP" = AX(23) + P, "KX" = K + X-skip).
                // Decompose through the same parser instead of expecting a
                // 1:1 T4 row [VERIFY-allophone-codes narrows to true atomics].
                let sub = stream::parse_spelling(a).map_err(|e| {
                    format!("sv: allophone {a:?} does not decompose: {e}")
                })?;
                let recs = records(&sub)?;
                out.extend(recs);
                continue;
            }
            Token::Mark(code) => {
                out.push(record_with(*code, 0));
                continue;
            }
        };
        let stress = u16::try_from(stress).unwrap_or(4);
        let code = code_by_name(name).ok_or_else(|| {
            format!(
                "sv: phoneme {name:?} has no T4 record (code-table gap [VERIFY-allophone-codes])"
            )
        })?;
        out.push(record_with(code, stress));
        // the stress marker record rides AFTER the vowel (the spelling digit
        // is its own ring entry; 0x1c0074a1 emits it like any char)
        if let Token::Vowel(_, Some(d)) = t {
            if (1..=9).contains(d) {
                out.push(record_with(u16::from(94 + d), 0));
            }
        }
    }
    Ok(out)
}

/// The per-sentence ring skeleton (fn0c-stream-law §3, the builder's
/// pre-fill 0x1c007021-0x1c0070e5 + tail 0x1c00758a-0x1c007661): two code-0
/// records, two code-0x1b silences with duration pre-fill 0x50, then the
/// sentence's records, then the tail — last code 0 → 4, a voiced-final
/// append of code 4, and two more 0x1b silences. The builder's 0xff
/// TERMINATOR RECORD is the driver walk's stopper (0x1c007dc8) — fn+0x08's
/// call on it merely re-arms the init and emits nothing, and the port's
/// [`super::fn08::emit_utterance`] appends the terminator EVENT itself, so
/// the record is intentionally not included here (the frame expander's own
/// 0xff pad records supply the R±2 window slots).
#[must_use]
pub fn ring(mut recs: Vec<PhonemeRecord>) -> Vec<PhonemeRecord> {
    let mut out = Vec::with_capacity(recs.len() + 10);
    for code in [0u16, 0, 0x1b, 0x1b] {
        let mut r = record_with(code, 0);
        if code == 0x1b {
            r.duration_ms = 0x50; // the builder's pre-fill (0x1c00707d)
        }
        out.push(r);
    }
    // last-record normalization: code 0 → 4 (0x1c0075b1)
    if let Some(last) = recs.last_mut() {
        if last.code == 0 {
            last.code = 4;
        }
    }
    out.append(&mut recs);
    // voiced-final append of code 4 (0x1c0075c2-0x1c0075e0; the port models
    // the voiced test on T1 byte3 bit 0x10)
    if let Some(last) = out.last() {
        let feat = super::engine_tables::t1_feature(u32::from(last.code));
        let voiced = feat & 0x0010_0000 == 0 && last.code != 0x1b && last.code != 0;
        if voiced {
            out.push(record_with(4, 0));
        }
    }
    // two closing silences (0x1c007604-0x1c00761f)
    out.push(record_with(0x1b, 0));
    out.push(record_with(0x1b, 0));
    out
}

/// Build one record with the cited field packing (raw mirrors the +0x0c /
/// +0x10 offsets; the pointer fields +0x00/+0x04/+0x08 are engine-runtime
/// values the port does not synthesize).
#[must_use]
pub fn record_with(code: u16, stress: u16) -> PhonemeRecord {
    use crate::sv::record::field as f;
    let mut raw = [0u8; crate::sv::record::RECORD_STRIDE];
    raw[f::CODE..f::CODE + 2].copy_from_slice(&code.to_le_bytes());
    raw[f::STRESS..f::STRESS + 2].copy_from_slice(&stress.to_le_bytes());
    PhonemeRecord::from_raw(&raw)
}

#[cfg(test)]
mod tests {
    use super::*;
    use stream::to_spelling;

    fn tokens(text: &str) -> String {
        let (t, _) = SoftVoicePhonemizer::new().phonemize(text).expect("phonemize");
        to_spelling(&t)
    }

    #[test]
    fn lexicon_word_full_pipeline() {
        // "cafe" → LTS [CAFE]=KAEFEY4 → tokens; no rule fires on this stream
        assert_eq!(tokens("cafe"), "KAEFEY4");
    }

    #[test]
    fn flapping_word() {
        // water -> LTS WAO4TER; T between stressed vowel and unstressed
        // ER flaps to DX (rule VA 0x1c24cab8).
        let t = tokens("water");
        assert_eq!(t, "WAO4DXER");
    }

    #[test]
    fn digits_are_an_honest_error() {
        let err = SoftVoicePhonemizer::new().phonemize("call 911").unwrap_err();
        assert!(err.contains("number stage not ported"), "{err}");
    }

    #[test]
    fn embedded_commands_strip_and_flow() {
        let (t, _) = SoftVoicePhonemizer::new()
            .phonemize("[\\rate 200] cafe")
            .expect("commands strip");
        assert_eq!(to_spelling(&t), "KAEFEY4");
    }

    #[test]
    fn records_carry_real_t4_codes_and_stress() {
        let (t, _) = SoftVoicePhonemizer::new().phonemize("cafe").unwrap();
        let recs = records(&t).expect("records");
        // ring-exact (fn0c-stream-law §3/§7): K, AE, F, EY, and the stress
        // digit '4' as its own marker record (code 94+4 = 98) AFTER the
        // vowel it marks (0x1c0072d1-0x1c0072d8 writes the vowel's +0x10).
        assert_eq!(recs.len(), 5);
        assert_eq!(recs[0].code, 0x54); // K
        assert_eq!(recs[1].code, 0x0f); // AE
        assert_eq!(recs[2].code, 0x43); // F
        assert_eq!(recs[3].code, 0x1f); // EY
        assert_eq!(recs[4].code, 98); // the '4' stress marker (0x1c015ac8 map)
        assert_eq!(recs[3].stress, 4);
        assert_eq!(recs[4].stress, 0); // markers carry no stress themselves
        assert!(recs.iter().all(|r| r.duration_ms == 0)); // expander fills
        // raw mirrors the pinned layout: code at +0x0c LE
        assert_eq!(recs[0].raw[0x0c], 0x54);
        assert_eq!(recs[0].raw[0x0d], 0x00);
        assert_eq!(recs[0].raw[0x10], 4); // stress
    }

    #[test]
    fn ring_carries_the_skeleton_law() {
        // fn0c-stream-law §3: pre-fill 2×code-0 + 2×code-0x1b (dur 0x50),
        // the sentence records, the voiced-final code-4 append, two 0x1b —
        // the 0xff terminator record is the driver walk's stopper and the
        // port's emit_utterance appends the terminator event itself
        // (0x1c007021-0x1c0070e5 / 0x1c00758a-0x1c007661).
        let recs = records(&SoftVoicePhonemizer::new().phonemize("cafe").unwrap().0)
            .expect("records");
        let ring = ring(recs);
        // 4 pre-fill + 5 sentence records + 1 voiced-final 4 + 2 closing
        assert_eq!(ring.len(), 12);
        assert_eq!(ring[0].code, 0);
        assert_eq!(ring[2].code, 0x1b);
        assert_eq!(ring[2].duration_ms, 0x50);
        assert_eq!(ring[3].duration_ms, 0x50);
        assert_eq!(ring[4].code, 0x54); // the first real record
        assert_eq!(ring[9].code, 4); // the voiced-final append (EY is voiced)
        assert_eq!(ring[10].code, 0x1b);
        assert_eq!(ring[11].code, 0x1b);
    }
}

#[cfg(test)]
mod fixture_corpus {
    //! G1 hand-trace fixture corpus: every expectation is derived from the
    //! binary's own database entries (cited VAs) + the 45 rule texts — the
    //! decomp-annotation fallback for the unavailable Windows oracle.
    use super::stream::to_spelling;
    use super::*;

    fn stream(text: &str) -> String {
        let (t, _) = SoftVoicePhonemizer::new().phonemize(text).expect(text);
        to_spelling(&t)
    }

    #[test]
    fn g1_fixture_corpus() {
        // LTS-STAGE equality (the strongest oracle-free evidence: the
        // binary's own db entries, cited VAs):
        let mut lts = lts::Lts::default();
        let text = |w: &str| {
            let mut v = b" ".to_vec();
            v.extend_from_slice(w.to_ascii_uppercase().as_bytes());
            v.push(b' ');
            v
        };
        let walk = |lts: &mut lts::Lts, w: &str| {
            let t = text(w);
            let mut cur = 1;
            let mut out = String::new();
            while cur < t.len() - 1 {
                let m = lts.lookup(&t, cur).expect(w);
                out.push_str(&m.phonemes);
                cur += m.consumed;
            }
            out
        };
        assert_eq!(walk(&mut lts, "cafe"), "KAEFEY4"); // [CAFE] @0x1c215efa
        assert_eq!(walk(&mut lts, "cabana"), "KAXBAE5NAH"); // @0x1c215e0a
        assert_eq!(walk(&mut lts, "water"), "WAO4TER");

        // PIPELINE (LTS + allophone rules): no rule fires on "cafe"'s
        // stream, so the final stream keeps the db spelling.
        assert_eq!(stream("cafe"), "KAEFEY4");
        // "water": the flap rule (DX <== VOWEL /T/ (SP) VOWEL & ~STRESS,
        // VA 0x1c24cab8) rewrites T -> DX in the final stream.
        assert_eq!(stream("water"), "WAO4DXER");
        // multi-word: Break between words.
        assert_eq!(stream("cafe water"), "KAEFEY4 WAO4DXER");
        // "cabana": KX fires (rule 0x1c24c990 KX <== /K/ MID — AX is in
        // the port's MID membership [VERIFY-class]); the rest is the db
        // spelling.
        assert_eq!(stream("cabana"), "KXAXBAE5NAH");
    }
}
