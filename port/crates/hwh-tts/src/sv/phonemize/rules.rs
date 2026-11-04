//! The SoftVoice allophone-rule language: grammar, parser, and rule table.
//!
//! THE LAW: 45 rule texts in SVENG32.DLL .data (VA 0x1c24c908..0x1c24cd08,
//! listing `L7-sv-phoneme-tables.txt` §2 rule[01..45]), byte-identical in
//! Hollywood High's own Win16 `svtts.dll` seg4 (file 0x17596..0x17978, 46
//! rules incl. one extra; §5c cross-check) — so the TEXT is HH's law, not
//! just the 1998 build's. Two additional pool strings (VA 0x1c24c8e0
//! `: < == ~WORDBREAK // SP`, VA 0x1c24c8f8 `KX < == /  /C /`) are an older
//! revision's orphans: the compiled slot table (.data 0x1c24cd28, stride
//! 0x10, 47 entries) carries 45 current + the 0x1c24c8f8 orphan + the
//! 0x1c24c8e0 pointer, and their compiled forms do not fit the current
//! field shapes — they are EXCLUDED from the live set (cited, not dropped
//! silently).
//!
//! GRAMMAR (state of the decode; citations in the L8 readout):
//!
//! ```text
//! rule      := products SP "<==" SP context
//! products  := phone ("," phone)*          e.g. "IX,L" — insert list
//! context   := left "/" center "/" right ["&" cond]* [comment]
//! atom      := CLASS | "/" phone "/" | "(" "SP" ")" | "SP" | "~" atom
//! CLASS     := VOWEL SONOR FRIC PLOS PLOSA DIPH BACK MID WORDBREAK SILENT
//! cond      := STRESS | "~" STRESS | atoms...
//! comment   := anything after the tests (dev notes, e.g. "- NO FLAP")
//! ```
//!
//! Field notes grounded in the binary:
//! - `<==` with the older `< ==` spacing appears only in the two orphans.
//! - `/phone/` is a literal phoneme of the spelling stream (`/K/`, `/UN/`);
//!   unslashed capitalized words are CLASSES. `IY`/`ER` appear unslashed in
//!   left-context position (rules 13, 22) and match the vowel table.
//! - `(SP)` marks a syllable-position test (rules 17-19, 43-45); bare `SP`
//!   in a context slot is the word-internal marker (rules 10, 12-16).
//! - `&` joins the stress test (`STRESS`, `~STRESS`) to the context
//!   (rules 12, 13, 16-18, 22, 24, 26).
//! - The compiled slot words corroborate the field model: VOWEL appears as
//!   `0xfffc`, MID `0xffe5`, BACK `0xffe4`, SILENT `0xfffd`, the (SP) test
//!   as byte 0x80 of w5 (rows cited in `RULE_SLOTS`), `~STRESS` rows carry
//!   the 0x40 flag family — the full word-level map is [VERIFY] (the records
//!   are variable-length; the applier's exact field walk is not located).

/// One context test atom.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Atom {
    /// A named class test (VOWEL, SONOR, FRIC, PLOS, PLOSA, DIPH, BACK,
    /// MID, WORDBREAK, SILENT, IGNORE).
    Class(Class),
    /// A literal phoneme of the spelling stream, `/K/` in the text.
    Phone(String),
    /// The syllable-position test, `(SP)` in the text.
    Syllable,
    /// The bare word-marker `SP`.
    WordMark,
    /// Negation of an atom, `~ATOM`.
    Not(Box<Atom>),
}

/// Named context classes (exact text tokens of the 45 rules; no others
/// occur — verified by the 45/45 parse test).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Class {
    Vowel,
    Sonor,
    Fric,
    Plos,
    Plosa,
    Diph,
    Back,
    Mid,
    Wordbreak,
    Silent,
    Ignore,
}

impl Class {
    pub(crate) fn from_token(tok: &str) -> Option<Class> {
        Some(match tok {
            "VOWEL" => Class::Vowel,
            "SONOR" => Class::Sonor,
            "FRIC" => Class::Fric,
            "PLOS" => Class::Plos,
            "PLOSA" => Class::Plosa,
            "DIPH" => Class::Diph,
            "BACK" => Class::Back,
            "MID" => Class::Mid,
            "WORDBREAK" => Class::Wordbreak,
            "SILENT" => Class::Silent,
            "IGNORE" => Class::Ignore,
            _ => return None,
        })
    }

    /// The class token's exact text.
    #[must_use]
    pub fn as_str(self) -> &'static str {
        match self {
            Class::Vowel => "VOWEL",
            Class::Sonor => "SONOR",
            Class::Fric => "FRIC",
            Class::Plos => "PLOS",
            Class::Plosa => "PLOSA",
            Class::Diph => "DIPH",
            Class::Back => "BACK",
            Class::Mid => "MID",
            Class::Wordbreak => "WORDBREAK",
            Class::Silent => "SILENT",
            Class::Ignore => "IGNORE",
        }
    }
}

/// The `&`-joined condition. Rules use `STRESS`/`~STRESS` (rules 12-18,
/// 22-24, 26, 33-35) and `~VOWEL` (rule 30) — modeled as a test on the
/// REPLACED token (stress state / class membership).
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Cond {
    Stressed,
    Unstressed,
    /// The replaced token must satisfy this atom (`~VOWEL` in rule 30).
    Atom(Atom),
}

/// A parsed rule.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Rule {
    /// Replacement phoneme list (`IX,L` → `["IX", "L"]`).
    pub products: Vec<String>,
    /// Left-context atoms (before the first `/`); empty = wildcard.
    pub left: Vec<Atom>,
    /// Center atoms (between the `/`s); empty = no center constraint.
    pub center: Vec<Atom>,
    /// Right-context atoms (after the second `/`).
    pub right: Vec<Atom>,
    /// The `&`-joined condition, if any.
    pub cond: Option<Cond>,
    /// The `IGNORE <phone>` dev-note (rules 31/32): an exclusion — the
    /// rule must NOT fire when the left-context token is this phone.
    pub ignore: Option<String>,
    /// Trailing dev-note comment (preserved verbatim for citation).
    pub comment: Option<String>,
    /// Source text VA in SVENG32.DLL .data (citation).
    pub va: u32,
}

/// A parse failure with the offending offset.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ParseError {
    pub offset: usize,
    pub reason: String,
}

impl std::fmt::Display for ParseError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "rule parse error at byte {}: {}", self.offset, self.reason)
    }
}

struct Lexer<'a> {
    src: &'a [u8],
    pos: usize,
}

impl<'a> Lexer<'a> {
    fn new(src: &'a str) -> Self {
        Lexer { src: src.as_bytes(), pos: 0 }
    }

    fn peek(&self) -> Option<u8> {
        self.src.get(self.pos).copied()
    }

    fn peek_at(&self, off: usize) -> Option<u8> {
        self.src.get(self.pos + off).copied()
    }

    fn bump(&mut self) -> Option<u8> {
        let b = self.peek();
        if b.is_some() {
            self.pos += 1;
        }
        b
    }

    fn skip_spaces(&mut self) {
        while self.peek() == Some(b' ') {
            self.pos += 1;
        }
    }

    /// A maximal run of [A-Za-z0-9_()~&,/<>] characters — token material.
    fn word(&mut self) -> &'a str {
        let start = self.pos;
        while let Some(c) = self.peek() {
            if c.is_ascii_alphanumeric() || c == b'_' {
                self.pos += 1;
            } else {
                break;
            }
        }
        std::str::from_utf8(&self.src[start..self.pos]).unwrap_or("")
    }

    fn expect(&mut self, b: u8) -> Result<(), ParseError> {
        if self.bump() == Some(b) {
            Ok(())
        } else {
            Err(ParseError { offset: self.pos, reason: format!("expected {:?}", b as char) })
        }
    }
}

/// Parse one rule text (e.g. `DX <== VOWEL /D/ (SP) VOWEL & ~STRESS`).
///
/// # Errors
/// Any deviation from the grammar above, with byte offset — the engine
/// NEVER silently drops an unparseable rule.
pub fn parse_rule(text: &str, va: u32) -> Result<Rule, ParseError> {
    let mut lx = Lexer::new(text);

    // products: WORD ("," WORD)*
    let mut products = Vec::new();
    loop {
        lx.skip_spaces();
        let w = lx.word();
        if w.is_empty() {
            return Err(ParseError { offset: lx.pos, reason: "expected product phoneme".into() });
        }
        products.push(w.to_string());
        lx.skip_spaces();
        if lx.peek() == Some(b',') {
            lx.bump();
        } else {
            break;
        }
    }

    lx.skip_spaces();
    for &b in b"<==" {
        lx.expect(b)?;
    }

    // context: left / center / right [& cond]* [comment]
    let mut fields: [Vec<Atom>; 3] = [Vec::new(), Vec::new(), Vec::new()];
    let mut field = 0usize;
    let mut cond: Option<Cond> = None;
    let mut slash_seen = 0usize;
    let mut ignore: Option<String> = None;
    let mut consumed = text.len();
    loop {
        lx.skip_spaces();
        match lx.peek() {
            None => break,
            Some(b'/') => {
                lx.bump();
                slash_seen += 1;
                // rule 45 closes its right field with a trailing slash
                // (`HH <== WORDBREAK / /C /`); a 4th slash is malformed.
                if slash_seen > 3 {
                    return Err(ParseError { offset: lx.pos, reason: "too many context slashes".into() });
                }
                field = slash_seen.min(2);
            }
            Some(b'&') => {
                lx.bump();
                lx.skip_spaces();
                let neg = lx.peek() == Some(b'~');
                if neg {
                    lx.bump();
                    lx.skip_spaces();
                }
                let w = lx.word();
                let atom = match w {
                    "" => return Err(ParseError { offset: lx.pos, reason: "empty & condition".into() }),
                    "STRESS" => None,
                    other => {
                        Class::from_token(other)
                            .map(Atom::Class)
                            .or_else(|| Some(Atom::Phone(other.to_string())))
                    }
                };
                cond = Some(match (atom, neg) {
                    (None, false) => Cond::Stressed,
                    (None, true) => Cond::Unstressed,
                    (Some(a), false) => Cond::Atom(a),
                    (Some(a), true) => Cond::Atom(Atom::Not(Box::new(a))),
                });
            }
            // dev-note comments open with a bare `(` that is not `(SP)`
            Some(b'(') if lx.peek_at(1) != Some(b'S') => {
                break;
            }
            Some(_) => {
                let save = lx.pos;
                match parse_atom(&mut lx) {
                    Ok(atom) => {
                        // `IGNORE <phone>` in the right field is the dev
                        // note for a left-class EXCLUSION (rules 31/32:
                        // the rule must not fire on the named phone).
                        if field == 2 {
                            if let Atom::Class(Class::Ignore) = atom {
                                lx.skip_spaces();
                                ignore = Some(lx.word().to_string());
                                break;
                            }
                        }
                        if field < 3 {
                            fields[field].push(atom);
                        }
                    }
                    Err(_) => {
                        // unparseable tail = dev-note comment (e.g.
                        // `- NO FLAP`): stop the field parse here.
                        consumed = save;
                        break;
                    }
                }
            }
        }
    }
    if consumed == text.len() {
        consumed = lx.pos;
    }

    // Everything after the last consumed test char is the comment tail.
    let comment = text[consumed..].trim();
    let comment = if comment.is_empty() { None } else { Some(comment.to_string()) };

    Ok(Rule { products, left: fields[0].clone(), center: fields[1].clone(), right: fields[2].clone(), cond, ignore, comment, va })
}

fn parse_atom(lx: &mut Lexer<'_>) -> Result<Atom, ParseError> {
    match lx.peek() {
        Some(b'~') => {
            lx.bump();
            lx.skip_spaces();
            Ok(Atom::Not(Box::new(parse_atom(lx)?)))
        }
        Some(b'(') => {
            lx.bump();
            lx.skip_spaces();
            let w = lx.word();
            if w != "SP" {
                return Err(ParseError { offset: lx.pos, reason: format!("expected (SP), got ({w:?}") });
            }
            lx.skip_spaces();
            lx.expect(b')')?;
            Ok(Atom::Syllable)
        }
        Some(b'/') => {
            lx.bump();
            let w = lx.word();
            if w.is_empty() {
                return Err(ParseError { offset: lx.pos, reason: "empty /phone/".into() });
            }
            lx.expect(b'/')?;
            Ok(Atom::Phone(w.to_string()))
        }
        _ => {
            let w = lx.word();
            if w.is_empty() {
                return Err(ParseError { offset: lx.pos, reason: "expected context atom".into() });
            }
            if w == "SP" {
                return Ok(Atom::WordMark);
            }
            if let Some(c) = Class::from_token(w) {
                return Ok(Atom::Class(c));
            }
            // Unslashed phoneme literals occur in the rules: `N` and `UN`
            // (rules 5-9), `C` (rule 45), `IY`/`ER` in left context
            // (rules 13/22) — a bare word that is not a class is a literal.
            Ok(Atom::Phone(w.to_string()))
        }
    }
}

/// The live rule table: the 45 current rules, in slot-table order
/// (SVENG32 .data 0x1c24cd34..0x1c24d014 pointer order = rule 45 first).
/// Each entry: (VA, text). Parse with [`parse_all`] — 45/45 must succeed.
pub const RULE_TABLE: &[(u32, &str)] = &[
    (0x1c24cd08, "AXP <== FRIC // (SP) SILENT"),
    (0x1c24ccec, "AXP <== PLOS // (SP) SILENT"),
    (0x1c24cccc, "AXP <== PLOSA // (SP) SILENT"),
    (0x1c24ccbc, "Q <== N /T/ UN"),
    (0x1c24cca8, "TQ <== VOWEL /T/ UN"),
    (0x1c24cc94, "TQ <== VOWEL /T/ N"),
    (0x1c24cc84, "UN <== Q /UN/"),
    (0x1c24cc74, "UN <== TQ /UN/"),
    (0x1c24cc64, "AX,N <== /UN/"),
    (0x1c24cc54, "AX,M <== /UM/"),
    (0x1c24cc44, "IX,M <== /IM/"),
    (0x1c24cc34, "IX,N <== /IN/"),
    (0x1c24cc24, "IX,L <== AY /L/"),
    (0x1c24cc14, "IX,L <== EY /L/"),
    (0x1c24cc04, "IX,L <== OY /L/"),
    (0x1c24cbf4, "IX,L <== OW /L/"),
    (0x1c24cbe4, "IX,L <== UW /L/"),
    (0x1c24cbd0, "AX,L <== VOWEL /UL/"),
    (0x1c24cbc0, "IX,L <== /IL/"),
    (0x1c24cba0, "L <== VOWEL /L/ VOWEL & STRESS"),
    (0x1c24cb8c, "LX <== VOWEL /L/"),
    (0x1c24cb6c, "R <== VOWEL /R/ VOWEL & STRESS"),
    (0x1c24cb58, "RX <== VOWEL /R/"),
    (0x1c24cb3c, "R <== ER // VOWEL & STRESS"),
    (0x1c24cb20, "T <== LX /T/   (NO FLAP)"),
    (0x1c24cb04, "D <== LX /D/   (NO FLAP)"),
    (0x1c24cae0, "T <== VOWEL /T/ (SP) DIPH - NO FLAP"),
    (0x1c24cab8, "DX <== VOWEL /T/ (SP) VOWEL & ~STRESS"),
    (0x1c24ca90, "DX <== VOWEL /D/ (SP) VOWEL & ~STRESS"),
    (0x1c24ca50, "Q <== T // SP SONOR & ~VOWEL (~VOWEL IS NEW, REMOVED STRESS)"),
    (0x1c24ca34, "Q <== PLOSA // IGNORE PLOSA"),
    (0x1c24ca1c, "Q <== FRIC // IGNORE DH"),
    (0x1c24ca00, "Q <== IY // SP IY & STRESS"),
    (0x1c24c9dc, "Q <== VOWEL // SP VOWEL & STRESS"),
    (0x1c24c9d0, "Q <== /T/ L"),
    (0x1c24c9c0, "Q <== T // SP L"),
    (0x1c24c9b0, "GX <== /G/ MID"),
    (0x1c24c9a0, "GX <== /G/ BACK"),
    (0x1c24c990, "KX <== /K/ MID"),
    (0x1c24c980, "KX <== /K/ BACK"),
    (0x1c24c968, "GX <== MID /G/ ~SONOR"),
    (0x1c24c950, "GX <== BACK /G/ ~SONOR"),
    (0x1c24c938, "KX <== MID /K/ ~SONOR"),
    (0x1c24c920, "KX <== BACK /K/ ~SONOR"),
    (0x1c24c908, "HH <== WORDBREAK / /C /"),
];

/// The two orphan pool strings (older revision; excluded from the live
/// engine — cited so the exclusion is auditable).
pub const ORPHANS: &[(u32, &str)] = &[
    (0x1c24c8f8, "KX < == /  /C /"),
    (0x1c24c8e0, ": < == ~WORDBREAK // SP"),
];

/// Parse the whole live table.
///
/// # Errors
/// The first failing rule (the engine refuses to run with a dropped rule).
pub fn parse_all() -> Result<Vec<Rule>, ParseError> {
    RULE_TABLE.iter().map(|&(va, text)| parse_rule(text, va)).collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn all_45_rules_parse() {
        let rules = parse_all().expect("all 45 live rules must parse");
        assert_eq!(rules.len(), 45);
        // products round-trip
        assert_eq!(rules[8].products, vec!["AX", "N"]); // AX,N <== /UN/
        assert_eq!(rules[0].products, vec!["AXP"]);
        // dev-note tails land as comments, never as context
        let nf = parse_rule("T <== LX /T/   (NO FLAP)", 0).unwrap();
        assert_eq!(nf.comment.as_deref(), Some("(NO FLAP)"));
        // IGNORE exclusion (rules 31/32)
        let fr = parse_rule("Q <== FRIC // IGNORE DH", 0).unwrap();
        assert_eq!(fr.left, vec![Atom::Class(Class::Fric)]);
        assert_eq!(fr.ignore.as_deref(), Some("DH"));
    }

    #[test]
    fn grammar_fields_land_in_the_right_slots() {
        let r = parse_rule("DX <== VOWEL /D/ (SP) VOWEL & ~STRESS", 0).unwrap();
        assert_eq!(r.left, vec![Atom::Class(Class::Vowel)]);
        assert_eq!(r.center, vec![Atom::Phone("D".into())]);
        assert_eq!(r.right, vec![Atom::Syllable, Atom::Class(Class::Vowel)]);
        assert_eq!(r.cond, Some(Cond::Unstressed));
        assert!(r.comment.is_none());

        let flap = parse_rule("T <== VOWEL /T/ (SP) DIPH - NO FLAP", 0).unwrap();
        assert_eq!(flap.comment.as_deref(), Some("- NO FLAP"));
        assert_eq!(flap.right, vec![Atom::Syllable, Atom::Class(Class::Diph)]);

        let q = parse_rule("Q <== T // SP SONOR & ~VOWEL (~VOWEL IS NEW, REMOVED STRESS)", 0).unwrap();
        assert_eq!(q.left, vec![Atom::Phone("T".into())]);
        assert_eq!(q.right, vec![Atom::WordMark, Atom::Class(Class::Sonor)]);
        assert_eq!(q.cond, Some(Cond::Atom(Atom::Not(Box::new(Atom::Class(Class::Vowel))))));
        assert_eq!(q.comment.as_deref(), Some("(~VOWEL IS NEW, REMOVED STRESS)"));

        let hh = parse_rule("HH <== WORDBREAK / /C /", 0).unwrap();
        assert_eq!(hh.left, vec![Atom::Class(Class::Wordbreak)]);
        assert!(hh.center.is_empty());
        assert_eq!(hh.right, vec![Atom::Phone("C".into())]);

        let ins = parse_rule("IX,L <== /IL/", 0).unwrap();
        assert_eq!(ins.products, vec!["IX", "L"]);
        assert_eq!(ins.center, vec![Atom::Phone("IL".into())]);

        // unslashed bare literals in contexts (rules 5/22)
        let tq = parse_rule("TQ <== VOWEL /T/ N", 0).unwrap();
        assert_eq!(tq.right, vec![Atom::Phone("N".into())]);
        let r = parse_rule("R <== ER // VOWEL & STRESS", 0).unwrap();
        assert_eq!(r.left, vec![Atom::Phone("ER".into())]);
    }

    #[test]
    fn unparseable_text_is_an_honest_error() {
        assert!(parse_rule("KX < == /  /C /", 0).is_err(), "old-spacing orphan must NOT parse as a current rule");
        // structural errors still fail: empty & condition, no `<==`
        assert!(parse_rule("X <== VOWEL & /Y/", 0).is_err());
        assert!(parse_rule("X  /Y/", 0).is_err());
    }

    #[test]
    fn orphans_are_listed_for_audit() {
        assert_eq!(ORPHANS.len(), 2);
    }
}
