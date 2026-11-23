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
        // The VOWEL class also holds the SYLLABIC peaks (IL/UL/IM/IN/UM/
        // UN): the seal capture (run 20261104-1727) pins it — "little"
        // = L IH5 T UL takes `DX <== VOWEL /T/ (SP) VOWEL & ~STRESS` with
        // UL in the right (SP) VOWEL slot (the engine ring carries the
        // 63 flap 25 ms where an UL-less class kept plain T 55 ms). The
        // syllabics are syllable peaks, not [`is_vowel`] names (that fn
        // stays product-side), so the membership lives here.
        Class::Vowel => {
            is_vowel(sp) || matches!(sp, "IL" | "UL" | "IM" | "IN" | "UM" | "UN")
        }
        Class::Diph => matches!(sp.trim_end_matches(char::is_numeric), "EY" | "AY" | "OY" | "AW" | "OW"),
        // AH joined BACK on the seal capture (run 20261104-1727): "fuck"
        // = F AH5 K takes `KX <== /K/ BACK` on the word-final K (the
        // engine ring carries KX 51 ms where the port's AH-less BACK
        // class kept plain K 45 ms).
        Class::Back => matches!(
            sp.trim_end_matches(char::is_numeric),
            "AA" | "AO" | "OW" | "UW" | "OH" | "AH"
        ),
        Class::Mid => matches!(sp.trim_end_matches(char::is_numeric), "EH" | "ER" | "AX" | "IX"),
        Class::Sonor => {
            // sonorant CONSONANTS (rule 30's "& ~VOWEL" note documents that
            // vowels must not fire the SONOR context). W is NOT in the
            // class: the pangram capture pins it — quick's word-initial K
            // takes `KX <== MID /K/ ~SONOR` with W on the right (the
            // engine ring carries KX 0x55 for "quick"), so ~SONOR(W) is
            // TRUE and the engine's sonorant set excludes W.
            // The VOWELS ARE in the class: the seal capture (run
            // 20261104-1727) pins it — "fucking" = F AH5 K IH NX keeps
            // plain K 56 ms (`KX <== BACK /K/ ~SONOR` blocked by IH on
            // the right), where the vowel-less class rewrote it KX 60.
            matches!(sp, "L" | "R" | "M" | "N" | "Y" | "LX" | "RX") || is_vowel(sp)
        }
        Class::Fric => matches!(sp, "F" | "V" | "S" | "Z" | "HH" | "DH" | "TH" | "SH"),
        Class::Plos => matches!(sp, "P" | "T" | "K" | "B" | "D" | "G"),
        // PLOSA = the UNVOICED stop family, aspirated or not (the compiled
        // slot word's class 0xfff8 region). The osama capture (run
        // 20261104-1727) pins P as a member: "Ripe | Peppers" — the word
        // gap between P|P takes `Q <== PLOSA // IGNORE PLOSA` (the engine
        // ring carries P 52 KEPT + Q 26 INSERTED at the boundary), so
        // plain P is in the class beside the aspirates.
        Class::Plosa => matches!(sp, "P" | "T" | "K" | "KX" | "GX"),
        // SILENT/IGNORE appear only in the (SP) SILENT / IGNORE comment
        // contexts; nothing in the stream is tagged silent by the LTS.
        // WORDBREAK is decided in atom_matches, never via in_class.
        Class::Silent | Class::Ignore | Class::Wordbreak => false,
    }
}

fn atom_matches(
    atom: &Atom,
    stream: &[Token],
    idx: Option<usize>,
    _stressed: Option<bool>,
    dir: isize,
) -> bool {
    // THE KX/GX ASPIRATION-FAMILY TRANSPARENCY: the MID/BACK vowel
    // classes read THROUGH a word-boundary marker to the next real phone
    // (capture: "the quick ..." — quick's word-initial K takes the
    // `KX <== MID /K/ ~SONOR` left context ACROSS the break, at "the"'s
    // final AX → MID fires → the engine ring's word-initial KX 0x55).
    // Scoped to MID/BACK: every other class reads its raw neighbour
    // (capture: lazy's word-initial L keeps L 0x37 — `LX <== VOWEL /L/`
    // does NOT read the break; hello's L still goes dark via its
    // in-word EH5 left context).
    let idx = match atom {
        Atom::Class(Class::Mid | Class::Back) => ctx_index(stream, idx, dir),
        _ => idx,
    };
    let tok = match idx {
        Some(i) => stream.get(i),
        None => None,
    };
    let spell = tok.map(|t| t.spelling());
    match atom {
        Atom::Class(c) => match c {
            Class::Wordbreak => matches!(tok, None | Some(Token::Mark(0))),
            // the compiled SILENT class (slot word 0xfffd) matches NOTHING
            // in a spelling stream — nothing is tagged silent by the LTS.
            // The old invented law (None | Mark(0)) made the word-final
            // AXP/Q rules (43-45/31-32, `(SP) SILENT` slots) fire on every
            // word-final stop/fricative; the engine rings keep those
            // phones (fox S, jumped T, quick K, dog G, kit/tip/bus/bid/
            // cab/kick/wish finals — 17 capture observations, 0 rewrites).
            Class::Silent => false,
            Class::Ignore => false,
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
            tok.is_some() && !matches!(tok, Some(Token::Mark(0)))
        }
        Atom::Not(inner) => {
            // ~CLASS requires a REAL phone to negate — at a word break the
            // test reads THROUGH the gap to the next real phone, and at
            // the stream edge (no phone at all) it FAILS. Both sides are
            // capture-pinned (run 20261104-1727): "fuck | did" — fuck's
            // word-final K takes `KX <== BACK /K/ ~SONOR` with the gap
            // then D on the right (the engine ring carries KX 51 ms),
            // while the pangram's sentence-final "dog" G sees no phone at
            // all past the stream end and `GX <== BACK /G/ ~SONOR` does
            // not fire (the ring keeps G 0x4f).
            let mut cur = idx;
            while let Some(i) = cur {
                if matches!(stream[i], Token::Mark(_)) {
                    cur = if i + 1 < stream.len() { Some(i + 1) } else { None };
                } else {
                    return !atom_matches(inner, stream, cur, _stressed, dir);
                }
            }
            false
        }
    }
}

/// The context index for a CLASS test: the word-boundary marker is
/// transparent — the rule walk reads through it to the next real phone
/// (capture: "the quick ..." — quick's word-initial K takes the
/// `KX <== MID /K/ ~SONOR` left context ACROSS the break, at "the"'s
/// final AX → MID fires → the engine ring's word-initial KX 0x55).
/// Walks at most to the stream edge (None = no phone to test).
fn ctx_index(stream: &[Token], idx: Option<usize>, dir: isize) -> Option<usize> {
    let mut cur = idx;
    while let Some(i) = cur {
        if matches!(stream[i], Token::Mark(0)) {
            cur = if dir < 0 {
                i.checked_sub(1)
            } else if i + 1 < stream.len() {
                Some(i + 1)
            } else {
                None
            };
        } else {
            break;
        }
    }
    cur
}

fn atoms_match(
    atoms: &[Atom],
    stream: &[Token],
    idx: Option<usize>,
    stressed: Option<bool>,
    dir: isize,
) -> bool {
    atoms.iter().all(|a| atom_matches(a, stream, idx, stressed, dir))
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
        // ---- the word-boundary glottal rules (31/32) ----------------------
        // `Q <== FRIC // IGNORE DH` / `Q <== PLOSA // IGNORE PLOSA`. The
        // compiled slots (0x1c24ca1c: [Q, SP, SP, FRIC-class, DH-class])
        // and the capture disagree with the HH text's "word-final" reading:
        // the rule REPLACES THE WORD GAP with Q when the gap's left
        // neighbour is the left class and its right neighbour is the
        // IGNORE phone/class. Ground truth: "is this" -> IX Z Q DH (engine
        // ring helloLily u1, 20261104-1129: Z 54 ms KEPT, Q 26 ms at the
        // boundary); the negatives are equally pinned — the|quick (DH|KX),
        // lazy|dog (Z|D) and every word-final fricative (bus S, wish SH,
        // fox S — no following word, no gap to replace) carry no Q.
        if rule.center.is_empty()
            && rule.ignore.is_some()
            && rule.products.len() == 1
            && rule.products[0] == "Q"
        {
            let skip = rule.ignore.clone().expect("checked above");
            let skip_class = Class::from_token(&skip); // "PLOSA" -> class test
            let mut i = 0usize;
            while i < out.len() {
                if !matches!(out[i], Token::Mark(0)) || i == 0 || i + 1 >= out.len() {
                    i += 1;
                    continue;
                }
                let left_ok = atoms_match(&rule.left, &out, Some(i - 1), None, -1);
                let right_tok = &out[i + 1];
                let right_ok = match skip_class {
                    // `IGNORE PLOSA` — the right neighbour is a class member
                    Some(cls) => {
                        let atoms = [Atom::Class(cls)];
                        atoms_match(&atoms, &out, Some(i + 1), None, 1)
                    }
                    // `IGNORE DH` — the literal phone
                    None => {
                        right_tok.spelling().trim_end_matches(char::is_numeric) == skip
                    }
                };
                if !left_ok || !right_ok {
                    i += 1;
                    continue;
                }
                let q = Token::Cons('Q');
                let from = out[i - 1].spelling();
                out.splice(i..i + 1, [q, Token::Mark(0)]);
                trace.push(Rewrite { index: i, va: rule.va, from, to: "Q".into() });
                i += 2;
            }
            continue;
        }
        // ---- rule 30: `Q <== T // SP SONOR & ~VOWEL` ----------------
        // The seal capture (run 20261104-1727) pins the BOUNDARY
        // behavior: "about | me" — the word gap takes the Q INSERT
        // with the T KEPT (the engine ring carries T 46 KEPT + Q 26
        // INSERTED, both flags 0x60), and the (SP) SONOR right
        // context reads THROUGH the gap (the port's old WordMark
        // law tested the Mark(0) itself and never fired). The
        // negatives are pinned too: What|the (T|DH — DH not SONOR),
        // just|fucking (T|F), shit? (T then the terminator — no
        // gap), little's word-internal T (no gap) — none fire.
        if rule.center.is_empty()
            && rule.ignore.is_none()
            && rule.products.len() == 1
            && rule.products[0] == "Q"
            && !rule.left.is_empty()
            && matches!(rule.right.first(), Some(Atom::WordMark))
        {
            let mut i = 0usize;
            while i < out.len() {
                if !matches!(out[i], Token::Mark(0)) || i == 0 || i + 1 >= out.len() {
                    i += 1;
                    continue;
                }
                let left_ok = atoms_match(&rule.left, &out, Some(i - 1), None, -1);
                if !left_ok {
                    i += 1;
                    continue;
                }
                // the (SP) opener consumed by the gap itself; the rest
                // of the right context tests the token AFTER the gap.
                let rest = &rule.right[1..];
                let right_ok = rest.is_empty()
                    || atoms_match(rest, &out, Some(i + 1), None, 1);
                // The conditions bind the token AFTER the gap: the
                // say|about negative (run 20261104-1727) pins it —
                // `Q <== VOWEL // SP VOWEL & STRESS` did NOT fire on
                // EY4|AX, so & STRESS tested the RIGHT vowel (AX,
                // unstressed) and blocked.
                let rstress = match out[i + 1] {
                    Token::Vowel(_, Some(_)) => Some(true),
                    Token::Vowel(_, None) => Some(false),
                    _ => None,
                };
                let cond_ok = match &rule.cond {
                    None => true,
                    Some(Cond::Atom(a)) => {
                        atom_matches(a, &out, Some(i + 1), None, 1)
                    }
                    Some(Cond::Stressed) => rstress == Some(true),
                    Some(Cond::Unstressed) => rstress != Some(true),
                };
                if !right_ok || !cond_ok {
                    i += 1;
                    continue;
                }
                let q = Token::Cons('Q');
                let from = out[i - 1].spelling();
                out.splice(i..i + 1, [q, Token::Mark(0)]);
                trace.push(Rewrite { index: i, va: rule.va, from, to: "Q".into() });
                i += 2;
            }
            continue;
        }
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
            let raw_left = replace_idx.checked_sub(1);
            // THE RX LEFT-CLASS EXCLUSION (engine captures 2026-11-05:
            // "More four pure fire air care." + "Unfortunately the
            // fortune counted."): the compiled `RX <== VOWEL /R/` rule's
            // VOWEL class does NOT cover the five builder-merge vowels
            // {IY, EH, AA, OW, UW} — their R sequences reach the ring
            // builder UNREWRITTEN and merge into the r-color rows
            // (records()::try_r_color, SVctl32 0x1c00740c-0x1c00748d:
            // more/four OH5+R → OWR 49 dur 210 stress 5; air/care EH5+R
            // → EHR 45). UH+R ("pure" = P Y UH4 RX) DOES take the
            // rewrite. [VERIFY-rx-rule-compiled-class]: the exact
            // compiled left class (the svtts.dll seg-4 slots) is
            // undecoded; the exclusion set is capture-pinned on its
            // behavior.
            if rule.va == 0x1c24cb58 {
                if let Some(li) = raw_left {
                    let ls = out[li].spelling();
                    let ls = ls.trim_end_matches(char::is_numeric);
                    if matches!(ls, "IY" | "EH" | "AA" | "OW" | "UW") {
                        i += 1;
                        continue;
                    }
                }
            }
            let raw_right =
                if replace_idx + 1 < out.len() { Some(replace_idx + 1) } else { None };
            let (left_idx, right_idx) = (raw_left, raw_right);
            // For empty-center rules the LEFT field is the match constraint
            // on the replaced token itself.
            let center_ok = if rule.center.is_empty() {
                atoms_match(&rule.left, &out, Some(match_idx), stressed, 0)
            } else {
                atoms_match(&rule.center, &out, Some(match_idx), stressed, 0)
            };
            if !center_ok {
                i += 1;
                continue;
            }
            let left_ok = !rule.center.is_empty()
                && !rule.left.is_empty()
                && !atoms_match(&rule.left, &out, left_idx, stressed, -1);
            // (rules 31/32 — the `IGNORE` family — are fully handled in the
            // boundary-glottal pre-pass above and never reach this loop.)
            let right_ok = if !rule.right.is_empty() {
                atoms_match(&rule.right, &out, right_idx, None, 1)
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
                Some(Cond::Atom(a)) => atom_matches(a, &out, right_idx, None, 1),
            };
            if left_ok || !right_ok || !stress_ok {
                i += 1;
                continue;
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
    fn word_final_stops_are_kept() {
        // AXP <== PLOS // (SP) SILENT does NOT fire — the compiled SILENT
        // class (0xfffd) matches nothing in a spelling stream, and the
        // engine rings keep every word-final stop/fricative: kit K·IH·T,
        // tip T·IH·P, bus B·AH·S, wish W·IH·SH (rings ring_kit_0_h1 et
        // al., org 20261103-2322) and the pangram (jumped …M P T, fox
        // …KX S, quick …IH5 K — engine ring p00_pangram, 20261104).
        let (out, trace) = apply(&toks("KAE4T")).unwrap();
        assert_eq!(to_spelling(&out).trim_end(), "KAE4T");
        assert!(trace.iter().all(|r| r.to != "AXP"), "no AXP rewrite");
    }
}
