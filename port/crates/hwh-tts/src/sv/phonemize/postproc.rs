//! The 45 allophone rules applied over a word's phoneme stream.
//!
//! The rules (see [`super::rules`]) rewrite single phonemes by context —
//! flapping (`/T/ → DX`), dark/clear L and R (`/L/ → LX`), aspiration
//! (`/K/ → KX`), glottal stops (`T → Q`), syllabic consonants
//! (`/UN/ → AX,N`), and unreleased finals (`→ AXP`). The STREAM the rules
//! see is the LTS output spelling: word tokens with `Break` between words
//! (the rules' WORDBREAK class).
//!
//! CLASS MEMBERSHIPS — [VERIFY-class]: the per-phoneme feature table the
//! binary tests in fn+0x04 (`.text+0x10d0`, e.g. `test byte [0x1c25654b],
//  0x10/0x40/0x80`) is filled by an init this session did not locate; the
//! compiled rule slots (.data 0x1c24cd28) corroborate that BACK/MID
//! (0xffe4/0xffe5), VOWEL (0xfffc), FRIC/PLOS/PLOSA (0xffec/0xfff7/0xfff8
//! region) are distinct classes but not their members. The tables below
//! follow each class's use in the rule texts themselves + the vowel-name
//! table (the only binary-proven membership). G1 (oracle compare) checks
//! them first.
//!
//! APPLICATION ORDER is the [`super::rules::RULE_TABLE`] order (slot-table
//! pointer order 0x1c24cd34..0x1c24d014 = rule 45 first — the engine's own
//! ordering). [VERIFY-order]: the binary's per-rule apply order is not
//! observed at runtime; the slot-table order is the engine's own data.

use super::rules::{parse_all, Atom, Class, Cond, Rule};
use super::stream::{to_spelling, Token};

/// The proven vowel set (the 18-name table, .data+0x1930).
fn is_vowel(sp: &str) -> bool {
    let base = sp.trim_end_matches(|c: char| c.is_ascii_digit());
    super::tables::VOWEL_NAMES.contains(&base)
}

/// Grounded-ish class membership [VERIFY-class — see module docs].
fn in_class(sp: &str, class: Class) -> bool {
    match class {
        Class::Vowel => is_vowel(sp),
        Class::Diph => matches!(sp.trim_end_matches(char::is_numeric), "EY" | "AY" | "OY" | "AW" | "OW"),
        Class::Back => matches!(sp.trim_end_matches(char::is_numeric), "AA" | "AO" | "OW" | "UW" | "OH"),
        Class::Mid => matches!(sp.trim_end_matches(char::is_numeric), "EH" | "ER" | "AX" | "IX"),
        Class::Sonor => {
            // sonorant CONSONANTS (rule 30's "& ~VOWEL" note documents that
            // vowels must not fire the SONOR context)
            matches!(sp, "L" | "R" | "M" | "N" | "W" | "Y" | "LX" | "RX")
        }
        Class::Fric => matches!(sp, "F" | "V" | "S" | "Z" | "HH" | "DH" | "TH" | "SH"),
        Class::Plos => matches!(sp, "P" | "T" | "K" | "B" | "D" | "G"),
        Class::Plosa => matches!(sp, "KX" | "GX"),
        // SILENT/IGNORE appear only in the (SP) SILENT / IGNORE comment
        // contexts; nothing in the stream is tagged silent by the LTS.
        // WORDBREAK is decided in atom_matches, never via in_class.
        Class::Silent | Class::Ignore | Class::Wordbreak => false,
    }
}

fn atom_matches(atom: &Atom, stream: &[Token], idx: Option<usize>, stressed: Option<bool>) -> bool {
    let tok = match idx {
        Some(i) => stream.get(i),
        None => None,
    };
    let spell = tok.map(|t| t.spelling());
    match atom {
        Atom::Class(c) => match c {
            Class::Wordbreak => matches!(tok, None | Some(Token::Mark(0))),
            Class::Silent => tok.is_none() || matches!(tok, Some(Token::Mark(0))),
            _ => spell.is_some_and(|s| in_class(&s, *c)),
        },
        Atom::Phone(p) => spell.is_some_and(|s| s.trim_end_matches(char::is_numeric) == *p),
        Atom::Syllable => {
            // (SP): the matched center begins the word's stressed-to-unstressed
            // tail — approximated here by "center is word-initial after a
            // break or follows a stressed vowel". [VERIFY-syllable]
            idx.is_some()
                && match idx.unwrap() {
                    0 => true,
                    i => matches!(stream.get(i - 1), Some(Token::Mark(0)))
                        || stream[..i]
                            .iter()
                            .rev()
                            .take_while(|t| !matches!(t, Token::Mark(0)))
                            .any(|t| matches!(t, Token::Vowel(_, Some(_)))),
                }
        }
        Atom::WordMark => {
            // bare SP in a context slot: a word-internal position marker.
            // Rules 10/12-16 use it as the RIGHT context opener: match when
            // the next token exists inside the same word. [VERIFY-wordmark]
            matches!(tok, Some(_)) && !matches!(tok, Some(Token::Mark(0)))
        }
        Atom::Not(inner) => !atom_matches(inner, stream, idx, stressed),
    }
}

fn atoms_match(atoms: &[Atom], stream: &[Token], idx: Option<usize>, stressed: Option<bool>) -> bool {
    atoms.iter().all(|a| atom_matches(a, stream, idx, stressed))
}

/// One applied-rewrite record (for tests and the readout).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Rewrite {
    /// Index of the rewritten token in the OUTPUT stream.
    pub index: usize,
    /// Rule source VA (citation).
    pub va: u32,
    /// `from -> to` spellings.
    pub from: String,
    pub to: String,
}

/// Apply all 45 rules to `stream` (one word's tokens, `Break`-terminated
/// between words). Returns the rewritten stream and a trace.
///
/// # Errors
/// If any rule fails to parse (the engine refuses to run with a dropped
/// rule).
pub fn apply(stream: &[Token]) -> Result<(Vec<Token>, Vec<Rewrite>), String> {
    let rules = parse_all().map_err(|e| e.to_string())?;
    apply_with(&rules, stream)
}

fn apply_with(rules: &[Rule], stream: &[Token]) -> Result<(Vec<Token>, Vec<Rewrite>), String> {
    let mut out: Vec<Token> = stream.to_vec();
    let mut trace = Vec::new();
    for rule in rules {
        let mut i = 0;
        while i < out.len() {
            // CONTEXT SPAN LAW: a non-empty center matches (and is replaced
            // at) token i; an EMPTY center makes the rule replace the LEFT
            // token instead (rule 1 `HH <== WORDBREAK / /C /` = the break
            // becomes the aspiration; rules 10/30-36: `Q <== T // SP L` = T
            // becomes Q; rules 43-45: the final stop becomes AXP).
            let (match_idx, replace_idx) = if rule.center.is_empty() {
                match i.checked_sub(1) {
                    None => {
                        i += 1;
                        continue;
                    }
                    Some(l) => (l, l),
                }
            } else {
                (i, i)
            };
            let tok = &out[match_idx];
            if matches!(tok, Token::Mark(0)) {
                i += 1;
                continue;
            }
            let spell = tok.spelling();
            let stressed = match tok {
                Token::Vowel(_, Some(_)) => Some(true),
                Token::Vowel(_, None) => Some(false),
                _ => None,
            };
            let left_idx = replace_idx.checked_sub(1);
            let right_idx = if replace_idx + 1 < out.len() { Some(replace_idx + 1) } else { None };
            // For empty-center rules the LEFT field is the match constraint
            // on the replaced token itself.
            let center_ok = if rule.center.is_empty() {
                atoms_match(&rule.left, &out, Some(match_idx), stressed)
            } else {
                atoms_match(&rule.center, &out, Some(match_idx), stressed)
            };
            if !center_ok {
                i += 1;
                continue;
            }
            let left_ok = !rule.center.is_empty()
                && !rule.left.is_empty()
                && !atoms_match(&rule.left, &out, left_idx, stressed);
            // Rules 31/32 (`Q <== FRIC // IGNORE DH`, `Q <== PLOSA //
            // IGNORE PLOSA`): the text's bare `//` right field is, per the
            // compiled slots' `0xfffd 0x80ff` (SILENT + (SP) flag, .data
            // 0x1c24cd28), the WORD-FINAL context — the compiled revision
            // of the HH text [VERIFY-text-vs-compiled]. Fire only at a
            // word boundary; other empty-right rules are unconstrained.
            let right_ok = if !rule.right.is_empty() {
                atoms_match(&rule.right, &out, right_idx, None)
            } else if rule.ignore.is_some() {
                matches!(out.get(replace_idx + 1), None | Some(Token::Mark(0)))
            } else {
                true
            };
            let stress_ok = match &rule.cond {
                None => true,
                // stress conditions bind the REPLACED token (rules 12/13:
                // the glottalized vowel must be stressed)
                Some(Cond::Stressed) => stressed == Some(true),
                Some(Cond::Unstressed) => stressed != Some(true),
                // atom conditions bind the RIGHT context token (rule 30:
                // the following SONOR must be ~VOWEL)
                Some(Cond::Atom(a)) => atom_matches(a, &out, right_idx, None),
            };
            if left_ok || !right_ok || !stress_ok {
                i += 1;
                continue;
            }
            // `IGNORE <phone>`: the rule never fires when the REPLACED
            // (left) token is that phone (rules 31/32 — FRIC-minus-DH).
            if let Some(skip) = &rule.ignore {
                if out[match_idx].spelling().trim_end_matches(char::is_numeric) == *skip {
                    i += 1;
                    continue;
                }
            }
            let from = spell.clone();
            let products: Vec<Token> = rule
                .products
                .iter()
                .map(|p| {
                    if is_vowel(p) {
                        Token::Vowel(p.clone(), None)
                    } else if matches!(p.as_str(), "IL" | "UL" | "IM" | "IN" | "UM" | "UN") {
                        Token::Syllabic(p.clone())
                    } else if p.chars().count() == 1 {
                        Token::Cons(p.chars().next().expect("1 char"))
                    } else {
                        Token::Allophone(p.clone())
                    }
                })
                .collect();
            out.splice(replace_idx..replace_idx + 1, products.iter().cloned());
            trace.push(Rewrite {
                index: replace_idx,
                va: rule.va,
                from,
                to: to_spelling(&products),
            });
            i = replace_idx + products.len();
        }
    }
    Ok((out, trace))
}

#[cfg(test)]
mod tests {
    use super::*;
    use super::super::stream::parse_spelling;

    fn toks(s: &str) -> Vec<Token> {
        let mut v = parse_spelling(s).expect("parse");
        v.push(Token::Mark(0));
        v
    }

    fn applied(s: &str) -> String {
        let (out, _) = apply(&toks(s)).unwrap();
        to_spelling(&out).trim_end().to_string()
    }

    #[test]
    fn flapping_applies_to_unstressed_t() {
        // DX <== VOWEL /T/ (SP) VOWEL & ~STRESS — "water" WAH5 T ER
        assert_eq!(applied("WAH5TER"), "WAH5DXER");
        let (_, trace) = apply(&toks("WAH5TER")).unwrap();
        assert_eq!(trace.len(), 1);
        assert_eq!(trace[0].va, 0x1c24cab8);
    }

    #[test]
    fn stressed_t_does_not_flap() {
        // & ~STRESS — a stressed T stays T
        let (out, trace) = apply(&toks("TOW5N")).unwrap();
        assert_eq!(to_spelling(&out).trim_end(), "TOW5N");
        assert!(trace.iter().all(|r| r.to != "DX"), "no flap on stressed T");
    }

    #[test]
    fn dark_l_after_word_break() {
        // LX <== VOWEL /L/ — full → F UH1 LX ; clear L needs & STRESS
        let (out, trace) = apply(&toks("FUH1L")).unwrap();
        assert_eq!(to_spelling(&out).trim_end(), "FUH1LX");
        assert!(trace.iter().any(|r| r.va == 0x1c24cb8c));
    }

    #[test]
    fn syllabic_n_un_to_axn() {
        // AX,N <== /UN/ (with the Q/TQ chain upstream)
        let (out, _) = apply(&toks("BAH1QUN")).unwrap();
        assert_eq!(to_spelling(&out).trim_end(), "BAH1QAXN");
    }

    #[test]
    fn unreleased_final_stop_to_axp() {
        // AXP <== PLOS // (SP) SILENT — word-final P/T/K/B/D/G
        let (out, trace) = apply(&toks("KAE4T")).unwrap();
        assert_eq!(to_spelling(&out).trim_end(), "KAE4AXP");
        assert!(trace.iter().any(|r| r.to == "AXP" && r.va == 0x1c24ccec));
    }
}
