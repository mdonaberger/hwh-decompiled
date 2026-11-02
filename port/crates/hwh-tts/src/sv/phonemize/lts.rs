//! The letter-to-sound / exception-lexicon matcher — a faithful port of
//! SVENG32 stage `.text+0x6870` (VA 0x1c206870), the LTS stage the
//! text→phoneme driver fn+0x0c (VA 0x1c2067d0) runs after tokenizing
//! (stages .text+0x9770 → +0x71e0 → +0x8120 → +0x6870 → +0x7760).
//!
//! MATCH LAW (cited to the disasm; proven 9/9 byte-exact against the
//! binary's own lexicon outputs — see the L8 readout):
//! - the word is matched inside a SPACE-PADDED text buffer (the db's
//!   inter-entry spaces are word-boundary context: entry `C['S] =S`
//!   matches "C's" with the back-context byte `C` before the cursor);
//! - an entry = backward-context bytes, then `[`FORWARD-PATTERN`]`, then
//!   optional post-`]` tests, then `=` PHONEMES, then a terminator `\` or
//!   backquote (the engine: forward match from the cursor 0x1c2068fd-0x92b,
//!   backward match to the left terminators `\` 0x5c / backquote 0x60 /
//!   `=` 0x3d at 0x1c206947-0x98a, then the post-`]` walk 0x1c206ca4+);
//! - matches are CASE-FOLDED (db patterns are uppercase; folding helper
//!   0x1c207050 also maps cp1252 accented letters to A/E/I/N/O/U — here
//!   only ASCII case folding is applied, accents pass through);
//! - SELECTION: longest consumed pattern wins. The binary's priority law
//!   is not decoded (entries sit in alphabetical order, so first-match
//!   would pick `[CA]` over `[CAFE]` for "cafe", contradicting the
//!   lexicon's existence) — longest-match reproduces the binary's own
//!   outputs on the fixture corpus. [VERIFY-selection]
//! - post-`]` tests: `#` (a digit must follow the pattern) is implemented
//!   (`[CABL]#=KEY5BUL`); any OTHER test char makes the entry unmatchable
//!   and counts in [`Lts::deferred`] — never guessed.

use std::sync::atomic::{AtomicU32, Ordering};

use super::tables::LTS_DB;

/// One matched LTS entry's output.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Match {
    /// How many input chars the forward pattern (plus `#` test) consumed.
    pub consumed: usize,
    /// The `=...` phoneme spelling (before the terminator).
    pub phonemes: String,
}

/// The LTS database matcher.
pub struct Lts {
    /// The database in force. The DEFAULT is the SVENG32 extraction
    /// ([`LTS_DB`], the L8-gated law); [`Lts::svtran`] switches to the
    /// 16-bit game database (B2: svtran.dll segs 2..30 = the
    /// HH-authoritative table set). The scan law is identical over both —
    /// superscan from the first pool to the end of the db.
    db: &'static [u8],
    /// Entries skipped because they use test chars this port has not
    /// proven. Diagnostic only — the engine never guesses them.
    pub deferred: AtomicU32,
}

impl Default for Lts {
    fn default() -> Self {
        Self {
            db: LTS_DB,
            deferred: AtomicU32::new(0),
        }
    }
}

impl Lts {
    /// The matcher over the 16-bit svtran.dll database — the table set
    /// Hollywood High actually loads ([`crate::sv::svtran::SVTRAN_DB`]).
    #[must_use]
    pub fn svtran() -> Self {
        Self {
            db: crate::sv::svtran::SVTRAN_DB,
            deferred: AtomicU32::new(0),
        }
    }

    /// The database this matcher scans.
    #[must_use]
    pub fn database(&self) -> &'static [u8] {
        self.db
    }
}

impl Lts {
    /// Advance the word walk at `cursor` (index into `text`, which the
    /// caller provides SPACE-PADDED — see the module docs).
    /// Returns `None` when no entry matches.
    ///
    /// REACHABILITY [VERIFY-reachability]: the binary indexes its pool
    /// table with a char of the input (0x1c2068d4) and forward-scans; the
    /// table's section layout is the dictionary letters shifted two slots
    /// (A-words under `_`, B-words under backquote, C-words under `a`, …,
    /// Z-words under `x`, numbers under `y`, catch-alls under `z`), with
    /// shadow entries repeated across sections. The port therefore scans
    /// the FULL database from the first pool (uppercase function words →
    /// punctuation → dictionary → catch-alls), which reaches every entry
    /// the binary can reach; priority among shadow duplicates is the
    /// port's longest-match law.
    pub fn lookup(&self, text: &[u8], cursor: usize) -> Option<Match> {
        // the scan start = the first pool head: SVENG32 POOL_START['A'] =
        // db offset 2; the 16-bit concat's first pool (SEC1) also sits at
        // offset 2 (each pool segment starts `\\` + entries)
        self.scan_pool(2, text, cursor)
    }

    fn scan_pool(&self, start: u32, text: &[u8], cursor: usize) -> Option<Match> {
        let db = self.db;
        let mut p = start as usize;
        let mut best: Option<Match> = None;
        while p < db.len() {
            while p < db.len() && db[p] != b'[' {
                p += 1;
            }
            if p >= db.len() {
                break;
            }
            if let Some(m) = self.try_entry(p, text, cursor) {
                let longer = best.as_ref().is_none_or(|b| m.consumed > b.consumed);
                if longer {
                    best = Some(m);
                }
            }
            p += 1;
        }
        best
    }

    fn try_entry(&self, p: usize, text: &[u8], cursor: usize) -> Option<Match> {
        let db = self.db;
        // forward pattern until `]`
        let mut q = p + 1;
        let mut consumed = 0usize;
        while q < db.len() && db[q] != b']' {
            let db = db[q];
            let ic = *text.get(cursor + consumed)?;
            if fold(db) != fold(ic) {
                return None;
            }
            consumed += 1;
            q += 1;
        }
        if q >= db.len() {
            return None;
        }
        // backward context: bytes before `[`, stopping at \ ` =
        let mut b_i = p;
        let mut in_i = cursor;
        while b_i > 0 && !matches!(db[b_i - 1], b'\\' | b'`' | b'=') {
            let dbb = db[b_i - 1];
            let ic = if in_i == 0 { return None } else { text[in_i - 1] };
            if fold(dbb) != fold(ic) {
                return None;
            }
            b_i -= 1;
            in_i -= 1;
        }
        // post-`]` tests until `=`
        let mut r = q + 1;
        while r < db.len() && db[r] != b'=' {
            match db[r] {
                b'#' => {
                    let next = *text.get(cursor + consumed)?;
                    if !next.is_ascii_digit() {
                        return None;
                    }
                    consumed += 1;
                }
                b' ' => {}
                _ => {
                    self.deferred.fetch_add(1, Ordering::Relaxed);
                    return None;
                }
            }
            r += 1;
        }
        if r >= db.len() {
            return None;
        }
        // phonemes until terminator
        let s = r + 1;
        let mut e = s;
        while e < db.len() && !matches!(db[e], b'\\' | b'`') {
            e += 1;
        }
        let phonemes = String::from_utf8_lossy(&db[s..e]).trim().to_string();
        Some(Match { consumed, phonemes })
    }
}

fn fold(b: u8) -> u8 {
    if b.is_ascii_uppercase() {
        b + 0x20
    } else {
        b
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Space-padded lowercase buffer, cursor shifted by 1.
    fn padded(word: &str) -> Vec<u8> {
        let mut v = b" ".to_vec();
        v.extend_from_slice(word.to_ascii_lowercase().as_bytes());
        v.push(b' ');
        v
    }

    /// A whole-word walk: repeatedly look up at the cursor, assert the
    /// concatenated phonemes.
    fn walk(lts: &mut Lts, word: &str) -> Option<String> {
        let text = padded(word);
        let mut cur = 1;
        let mut out = String::new();
        while cur < text.len() - 1 {
            let m = lts.lookup(&text, cur)?;
            out.push_str(&m.phonemes);
            cur += m.consumed;
        }
        Some(out)
    }

    #[test]
    fn lexicon_words_reproduce_the_binary_spellings() {
        // every expectation is the binary's own db entry for the word
        let cases = [
            ("cabana", "KAXBAE5NAH"),
            ("cafe", "KAEFEY4"),
            ("gabriel", "GEY4BRIYUL"),
            ("cabaret", "KAEBERREY5"),
            ("qantas", "KWAA4NTAHS"),
            ("waco", "WEY4KOW"),
            ("vacant", "VEY5KINT"),
            ("tableau", "TAEBLOW5"),
            ("ubiquitous", "YUWBIH5KWIXTAXS"),
        ];
        let mut lts = Lts::default();
        for (w, want) in cases {
            let got = walk(&mut lts, w).unwrap_or_else(|| panic!("{w} did not fully match"));
            assert_eq!(got, want, "word {w}");
        }
        // deferred entries exist in the db (specials this port has not
        // proven); they are diagnostic and must not have blocked matches.
        assert!(lts.deferred.load(Ordering::Relaxed) > 0);
    }

    #[test]
    fn backward_context_and_digit_test() {
        let lts = Lts::default();
        // default pool: C['S] =S — "c's" -> S (back-ctx C, forward S)
        let text = padded("c's");
        let m = lts.lookup(&text, 2).expect("c's possessive must match");
        assert_eq!(m.phonemes, "S");
        // [CABL]#=KEY5BUL — digit must follow; without one the '#' entry
        // must not fire (any other matching entry is fine)
        let t1 = padded("cabl1");
        let m = lts.lookup(&t1, 1).expect("CABL+digit must match");
        assert_eq!(m.phonemes, "KEY5BUL");
        let m2 = lts.lookup(&padded("cablx"), 1);
        if let Some(m) = m2 {
            assert_ne!(m.phonemes, "KEY5BUL", "'#' test must block the CABL entry on a non-digit");
        }
    }
}
