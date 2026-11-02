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
//! 5. tokens packed into 32-byte [`PhonemeRecord`]s (record size
//!    binary-proven: alloc fn+0x00 @.text+0x6790 `calloc(1,
//!    (ctx[0x106] >> 5) * 0x20)`; the CONTENT layout remains [VERIFY
//!    layout] — this port stores the token spelling + a sequential code;
//!    the fn+0x04 expander field map is the L9 law).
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

/// The SoftVoice phonemizer over the extracted SVENG32 database.
#[derive(Default)]
pub struct SoftVoicePhonemizer {
    lts: lts::Lts,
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
                if !(b.is_ascii_alphabetic() || matches!(b, b'\'' | b'-' | b'.')) {
                    return Err(format!(
                        "sv: unsupported input char {:?} in {word:?} (punct stage not ported)",
                        b as char
                    ));
                }
            }
            let mut tokens = self.phonemize_word(&upper, word)?;
            if !all.is_empty() {
                all.push(Token::Break);
            }
            all.append(&mut tokens);
        }
        postproc::apply(&all)
    }

    fn phonemize_word(&self, upper: &[u8], word: &str) -> Result<Vec<Token>, String> {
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

impl PhonemeSource for SoftVoicePhonemizer {
    fn phonemize(&self, text: &str) -> Result<Vec<PhonemeRecord>, String> {
        let (tokens, _) = self.phonemize(text)?;
        Ok(records(&tokens))
    }
}

/// Pack the token stream into 32-byte phoneme records. The RECORD SIZE is
/// binary law (alloc fn+0x00 @.text+0x6790; ctl ring 100×32-B @inst+0xc84);
/// the CONTENT layout is [VERIFY layout] — the fn+0x04 expander's field map
/// (L9) pins it. Layout here: byte 0..NUL-terminated spelling.
#[must_use]
pub fn records(tokens: &[Token]) -> Vec<PhonemeRecord> {
    tokens
        .iter()
        .map(|t| {
            let mut rec = [0u8; 32];
            let sp = t.spelling();
            let bytes = sp.as_bytes();
            let n = bytes.len().min(31);
            rec[..n].copy_from_slice(&bytes[..n]);
            PhonemeRecord(rec)
        })
        .collect()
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
    fn records_are_32_bytes_with_spelling_prefix() {
        let (t, _) = SoftVoicePhonemizer::new().phonemize("cafe").unwrap();
        let recs = records(&t);
        assert_eq!(recs.len(), 4);
        // byte 0 = 'K', rest NUL
        assert_eq!(recs[0].0[0], b'K');
        assert!(recs[0].0[1..].iter().all(|&b| b == 0));
        // recs: K, AE, F, EY4 — the stress digit rides the vowel spelling
        assert_eq!(&recs[3].0[..3], b"EY4");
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
