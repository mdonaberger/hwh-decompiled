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

/// Parse a concatenated spelling into tokens — through THE BUILDER CHAR
/// MAP ([`super::tables::CHARMAP`], SVctl32 .data 0x1c015ac8): the
/// pair-list walk the ring builder runs every spelling through
/// (fn0c-stream-law §3). A `key != 0` pair matching the NEXT char
/// consumes two chars and emits that code (the digraph law: `DH` → one
/// DH record 0x48, `TH`/`SH`/`CH`/`WH`/`ZH`/`NX`/`LX`/`RX`/`QX`/`DX`,
/// the syllabics, the digraph vowels, `/H` /C `R~`); the `key == 0`
/// default emits the char-alone code (`0xff` = the SKIP code — bare
/// `X`, bare `/`, bare `H` emit NO record, 0x1c015ac8's own rows).
/// Vowel codes carry a following stress digit attached (`AE5` = Vowel
/// ("AE", 5)); a digit after a non-vowel DROPS silently (the builder's
/// fold-else — see the parse loop).
///
/// # Errors
/// A character with no pair list, or a pair code past the 110-row T4
/// table (the db sweep shows none) — honest failure, the caller names the
/// offending word.
pub fn parse_spelling(spelling: &str) -> Result<Vec<Token>, String> {
    let b = spelling.as_bytes();
    let mut out: Vec<Token> = Vec::new();
    let mut i = 0;
    while i < b.len() {
        let c = b[i];
        let (_, pairs) = super::tables::CHARMAP
            .iter()
            .find(|(ch, _)| *ch == [c])
            .ok_or_else(|| format!("unexpected spelling char {:?}", c as char))?;
        // first key != 0 pair matching the next char wins (in-order walk)
        let next = b.get(i + 1).copied();
        let hit = pairs
            .iter()
            .find(|(k, _)| *k != 0 && Some(*k) == next)
            .map(|&(_, code)| (code, 2usize));
        let (mut code, adv) = hit.unwrap_or_else(|| {
            // the char-alone default (the key == 0 pair)
            let d = pairs.iter().find(|(k, _)| *k == 0).map_or(0xffu16, |&(_, v)| v);
            (d, 1usize)
        });
        // THE OH REMAP (SVctl32 0x1c007488 `cmp ebx,0x5c; mov ebx,0x27`):
        // the char map's O+H byte 0x5c names the DEAD T4 row 92 ("OH",
        // lo/hi 0/0 — never a renderable phone); every record the builder
        // writes with code 0x5c becomes OW (0x27) at the write block's
        // tail. Pinned by the engine capture "Unfortunately the fortune
        // counted." (run 2026-11-05): F OH5 R renders F OWR(49) stress 5 —
        // OW first (the stress folds onto it, T1[39] is vowel-classed),
        // then the R-color merge consumes it.
        if code == 0x5c {
            code = 0x27;
        }
        if code == 0xff {
            i += adv; // the SKIP code: no record
            continue;
        }
        if (0x5e..=0x67).contains(&code) {
            // a stress digit: ATTACHES to the previous vowel (overwriting
            // an earlier digit — the builder's fold writes the value
            // unconditionally, 0x1c0072b3-0x1c0072d8); after a NON-vowel
            // the engine's fold-else emits NO record and writes NOTHING —
            // the digit DROPS silently (the bioclass law, 2026-11-05: the
            // svtran dict's own spellings carry `FOH4RCHUNIXT` /
            // `AHNFOH5RCHUNIXT` where OH (code 92, T1 0x0000_0000) is
            // NOT vowel-classed — the original engine renders these words
            // with the dropped stress, never an error). '0' never
            // attaches (the old parser's law).
            let digit = u8::try_from(code - 0x5e).unwrap_or(0);
            if digit != 0 {
                if let Some(Token::Vowel(_, stress)) = out.last_mut() {
                    *stress = Some(digit);
                }
            }
            i += adv;
            continue;
        }
        out.push(token_for_code(code)?);
        i += adv;
    }
    Ok(out)
}

/// The pair code's token: vowels (T1 bit 0x1000_0000) become
/// [`Token::Vowel`] (name = the T4 name), the syllabics
/// [`Token::Syllabic`], single-letter consonants [`Token::Cons`], the
/// digraph/slash phones [`Token::Allophone`] (whose records() resolution
/// prefers the direct T4 row — KX 0x55, LX 0x1e, RX 0x1d, DH 0x48 …),
/// markers 0..7 / 0x68 / 0x69 / 0x6a / 0x6b [`Token::Mark`].
fn token_for_code(code: u16) -> Result<Token, String> {
    if matches!(code, 0..=7 | 0x68 | 0x69 | 0x6a | 0x6b) {
        return Ok(Token::Mark(code));
    }
    let name = super::super::engine_tables::T4_PHONEMES
        .get(usize::from(code))
        .map(|r| r.name)
        .filter(|n| !n.is_empty())
        .ok_or_else(|| format!("pair code {code:#04x} has no T4 record"))?;
    if matches!(name, "IL" | "UL" | "IM" | "IN" | "UM" | "UN") {
        // the syllabics carry the T1 vowel bit — the syllabic token shape
        // wins (the old parser's shape; rules match the spelling either way)
        return Ok(Token::Syllabic(name.to_string()));
    }
    if super::super::engine_tables::t1_feature(u32::from(code)) & 0x1000_0000 != 0 {
        return Ok(Token::Vowel(name.to_string(), None));
    }
    let mut chars = name.chars();
    if chars.next().is_some() && chars.next().is_none() && name != " " {
        let c = name.chars().next().expect("1 char");
        return Ok(Token::Cons(c));
    }
    Ok(Token::Allophone(name.to_string()))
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
    fn orphan_digits_drop_after_nonvowels() {
        // THE BIOCLASS LAW (engine captures 2026-11-05): a stress digit
        // after a non-vowel DROPS silently (the builder's fold-else —
        // SVctl32 0x1c0072b3-0x1c0072d8 writes nothing and emits no
        // record; the svtran dict's own "FOH4RCHUNIXT" spellings ride
        // it), and a digit after an already-stressed vowel OVERWRITES
        // (the fold writes the value unconditionally).
        let t = parse_spelling("K5").unwrap();
        assert_eq!(t, vec![Token::Cons('K')]);
        let t = parse_spelling("KAE5").unwrap();
        assert_eq!(t, vec![Token::Cons('K'), Token::Vowel("AE".into(), Some(5))]);
        let t = parse_spelling("KAE54").unwrap();
        assert_eq!(t, vec![Token::Cons('K'), Token::Vowel("AE".into(), Some(4))]);
    }
}
