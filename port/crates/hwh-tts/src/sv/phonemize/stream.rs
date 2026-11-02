//! The phoneme spelling stream: tokens, the vowel table, and classification.
//!
//! The LTS stage emits a concatenated ASCII spelling per word — exactly what
//! the binary's lexicon stores (e.g. `KAEFEY4` = K AE F EY+stress4, binary
//! `[CAFE]=KAEFEY4\` at SVENG32 .text db). Token grammar (grounded in the
//! vowel-name table at .data+0x1930 VA 0x1c24d930 and the lexicon
//! spellings): 2-char vowel names greedily first, single-letter consonants,
//! stress digits 1-5 attach to the preceding vowel, `X` is never a
//! standalone consonant here (`AX` is the vowel).

use super::tables::VOWEL_NAMES;

/// One phoneme token of a word's spelling stream.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Token {
    /// A vowel name from [`VOWEL_NAMES`] with optional stress digit 1-5.
    Vowel(String, Option<u8>),
    /// A consonant/glide letter (K T D F V S Z M N L R B G P H J W Y ...).
    Cons(char),
    /// A syllabic consonant of the rule alphabet — IL UL IM IN UM UN —
    /// matched by the rules as `/IL/` etc. (e.g. rule 9 `AX,N <== /UN/`).
    Syllabic(String),
    /// An allophone produced by the 45 rules (KX GX DX LX RX TQ UN AXP Q HH).
    Allophone(String),
    /// A direct ring marker: the builder's char→code map (SVctl32
    /// 0x1c015ac8 pair lists; fn0c-stream-law §3) — 0 space, 1 '.', 2 '?',
    /// 3 ',', 4 '-', 5 '(', 6 ')', 7 ':', 95-103 stress digits, 0x68/0x69
    /// quotes, 0x6a '*', 0x6b "@w".
    Mark(u16),
}

impl Token {
    /// The token's spelling-stream text (`EH5`, `K`, `KX`, ` `).
    #[must_use]
    pub fn spelling(&self) -> String {
        match self {
            Token::Vowel(v, Some(s)) => format!("{v}{s}"),
            Token::Vowel(v, None) => v.clone(),
            Token::Cons(c) => c.to_string(),
            Token::Syllabic(s) => s.clone(),
            Token::Allophone(a) => a.clone(),
            Token::Mark(code) => match *code {
                0 => " ".to_string(),
                1 => ".".to_string(),
                2 => "?".to_string(),
                3 => ",".to_string(),
                4 => "-".to_string(),
                5 => "(".to_string(),
                6 => ")".to_string(),
                7 => ":".to_string(),
                95..=103 => ((*code - 94) as u8).to_string(),
                0x68 => "'".to_string(),
                0x69 => "\"".to_string(),
                other => format!("<mark {other:#x}>"),
            },
        }
    }

    /// Whether this token is a vowel (the rules' VOWEL class).
    #[must_use]
    pub fn is_vowel(&self) -> bool {
        matches!(self, Token::Vowel(_, _))
    }
}

/// The vowel-name set, in table order (= engine code order).
#[must_use]
pub fn vowel_names() -> &'static [&'static str; 18] {
    &VOWEL_NAMES
}

/// Parse a concatenated spelling into tokens.
///
/// # Errors
/// A character that cannot start any token of the inventory (honest
/// failure — the caller names the offending word).
pub fn parse_spelling(spelling: &str) -> Result<Vec<Token>, String> {
    let b = spelling.as_bytes();
    let mut out = Vec::new();
    let mut i = 0;
    while i < b.len() {
        let two = if i + 1 < b.len() {
            Some(&spelling[i..i + 2])
        } else {
            None
        };
        if let Some(t) = two {
            if VOWEL_NAMES.contains(&t) {
                let mut stress = None;
                let mut next = i + 2;
                if next < b.len() && b[next].is_ascii_digit() && b[next] != b'0' {
                    stress = Some(b[next] - b'0');
                    next += 1;
                }
                out.push(Token::Vowel(t.to_string(), stress));
                i = next;
                continue;
            }
            if matches!(t, "IL" | "UL" | "IM" | "IN" | "UM" | "UN") {
                out.push(Token::Syllabic(t.to_string()));
                i += 2;
                continue;
            }
        }
        let c = spelling[i..].chars().next().expect("non-empty");
        match c {
            'A'..='Z' => {
                // the builder's pair lists (0x1c015ac8): bare 'X' has NO
                // pair entry — its list carries only the {0, 255} terminator
                // = the SKIP code (no record). Every other consonant letter
                // maps through its own list.
                if c == 'X' {
                    i += 1;
                    continue;
                }
                out.push(Token::Cons(c));
                i += 1;
            }
            '0'..='9' => {
                return Err(format!("stress digit {c:?} without a preceding vowel"));
            }
            // the syllable-boundary marker: 173 db rules emit it (e.g.
            // [AHEAD]=AH/HEH4D); the ring builder's char map sends it to the
            // 0xff skip class — no record (fn0c-stream-law §3)
            '/' => {
                i += 1;
            }
            '(' => {
                out.push(Token::Mark(5));
                i += 1;
            }
            ')' => {
                out.push(Token::Mark(6));
                i += 1;
            }
            ':' => {
                out.push(Token::Mark(7));
                i += 1;
            }
            '\'' => {
                out.push(Token::Mark(0x68));
                i += 1;
            }
            '"' => {
                out.push(Token::Mark(0x69));
                i += 1;
            }
            ' ' => {
                out.push(Token::Mark(0));
                i += 1;
            }
            other => return Err(format!("unexpected spelling char {other:?}")),
        }
    }
    Ok(out)
}

/// Concatenate tokens back into a spelling (round-trip law for tests).
#[must_use]
pub fn to_spelling(tokens: &[Token]) -> String {
    tokens.iter().map(Token::spelling).collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_lexicon_style_spellings() {
        // [CAFE]=KAEFEY4\ — binary entry, db offset for 'c' pool
        let t = parse_spelling("KAEFEY4").unwrap();
        assert_eq!(
            t,
            vec![
                Token::Cons('K'),
                Token::Vowel("AE".into(), None),
                Token::Cons('F'),
                Token::Vowel("EY".into(), Some(4)),
            ]
        );
        // [CABANA]=KAXBAE5NAH\
        let t = parse_spelling("KAXBAE5NAH").unwrap();
        assert_eq!(
            t,
            vec![
                Token::Cons('K'),
                Token::Vowel("AX".into(), None),
                Token::Cons('B'),
                Token::Vowel("AE".into(), Some(5)),
                Token::Cons('N'),
                Token::Vowel("AH".into(), None),
            ]
        );
        // [GABRIEL]=GEY4BRIYUL\ — final UL is a syllabic token
        let t = parse_spelling("GEY4BRIYUL").unwrap();
        assert_eq!(t.len(), 6);
        assert_eq!(t[1], Token::Vowel("EY".into(), Some(4)));
        assert_eq!(t[5], Token::Syllabic("UL".into()));
    }

    #[test]
    fn round_trips() {
        let t = parse_spelling("TAEBLOW5").unwrap();
        assert_eq!(to_spelling(&t), "TAEBLOW5");
    }

    #[test]
    fn orphan_digits_error() {
        // a stress digit rides a vowel; after a consonant it is orphaned
        assert!(parse_spelling("K5").is_err());
        let t = parse_spelling("KAE5").unwrap();
        assert_eq!(t, vec![Token::Cons('K'), Token::Vowel("AE".into(), Some(5))]);
    }
}
