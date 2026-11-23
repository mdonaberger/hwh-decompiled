//! The letter-to-sound / exception-lexicon matcher — a faithful port of
//! SVENG32 stage `.text+0x6870` (VA 0x1c206870), the LTS stage the
//! text→phoneme driver fn+0x0c (VA 0x1c2067d0) runs after tokenizing
//! (stages .text+0x9770 → +0x71e0 → +0x8120 → +0x6870 → +0x7760; the
//! stage order read off the driver at 0x1c206807-0x1c206859).
//!
//! MATCH LAW (every step cited to the disassembly; this is the law the
//! captured engine rings exercise — hello /HEH5LOW, fox FAAKS+AA5):
//!
//! - the word is matched inside a SPACE-PADDED buffer (the driver
//!   uppercases the text first — the LTS class table has ZERO for every
//!   lowercase row 0x61..0x7a, `CLASS[0x61] = 0x0000`, so a lowercase
//!   byte could never match an uppercase pattern);
//! - the scan STARTS at the input char's pool: `movsx eax, cl;
//!   mov edi, [eax*4 + 0x1c24d744]` (0x1c2068d1-0x1c2068d8) — the
//!   123-row raw-char pool table at .data 0x1c24d744 (file 0x4b544),
//!   offsets from the flat db base 0x1c209dd8 (file 0x91d9); a char
//!   whose class word lacks bit 0x80 (letter) or that is > 0x7a takes
//!   the catch-all pool `mov edi, [0x1c24d8b4]` (0x1c2068dd) = row 0x5c
//!   = db offset 9660;
//! - the scan runs FORWARD over whole entries and the FIRST FULL MATCH
//!   wins: on success the stage jumps straight to the emit epilogue
//!   (`jmp 0x1c206ecc`, 0x1c206cb6) — there is NO best-tracking; every
//!   mismatch path (0x1c206cce/cec/d0a/d28/d46/d64/d82...) skips to the
//!   entry terminator (`\` or backquote) and advances to the next `[`;
//! - an entry = backward-context bytes, then `[`FORWARD-PATTERN`]`, then
//!   the post-`]` tests, then `=` PHONEMES, then the terminator `\` or
//!   backquote (0x1c206947-0x1c20695c: the walk stops at 0x5c/0x60/0x3d);
//!   the FORWARD pattern is a literal folded compare (0x1c2068fd-92b);
//!   the backcontext and the posttests share ONE test loop (0x1c206947+)
//!   walked twice: pass 1 backward over the backcontext (esi = -1,
//!   0x1c20692d-0x1c206945), pass 2 forward over the posttests
//!   (`esi = 1`, 0x1c206cbc-0x1c206cc9), each ending at the entry
//!   terminator; the pass counter at [esp+0x1c] (0x1c206cad) reaching 2
//!   is the success jump;
//! - a db test byte whose class word carries bit 0x400 dispatches
//!   through the byte map at 0x1c207004 into the 14-row jump table at
//!   0x1c206fcc (`test byte [ecx*2 + 0x1c209bd9], 4` 0x1c206966, then
//!   `mov al, [ecx + 0x1c207004]; jmp [eax*4 + 0x1c206fcc]` 0x1c206999-b0,
//!   index = char - 0x20, `ja 0x1c206cec` beyond 'b'); every OTHER db
//!   byte is a LITERAL folded compare (0x1c206970-0x1c206994);
//! - the fold helper 0x1c207050 maps only cp1252 accents (class bit6
//!   letters above 0x7a through the map at 0x1c2070e8 → A E I N O U;
//!   jump table 0x1c2070ac), identity elsewhere — the port folds ASCII
//!   case to lowercase on both sides, equivalent for the ASCII db.
//!
//! TEST-CHAR HANDLERS (each consumed byte advances db and input by the
//! walk direction; FAIL = skip the whole entry):
//! - `' '` 0x1c2069b7: the input char must be a non-letter (class bit
//!   0x80 clear), then a RUN of CRT-whitespace is skipped on the input
//!   (`__pctype[c] & 8` loop 0x1c2069c9-0x1c206a07 — the MSVCRT space
//!   class; single-byte code page path 0x1c2069ea-0x1c2069fc);
//! - `'#'` 0x1c206a09: class bit 0x40 set (the A E I O U Y class);
//! - `'%'` 0x1c206a24: inflectional suffix — `ERS`→3 chars, `ER*`→2,
//!   `ELY`→3, `ES`/`ED`→2, `E*`→1, `INGS`→4, `ING*`→3, else fail; the
//!   char after the suffix must be a non-letter (0x1c206a98);
//! - `'&'` 0x1c206aad: the input char is `H` whose left neighbour is
//!   `C` or `S` (consumes TWO input chars, 0x1c206ac6), else class bit
//!   0x10 (the C/G/S/X class) must be set;
//! - `'+'` 0x1c206ae9: class bit 0x100 (the high-byte vowel class);
//! - `'.'` 0x1c206b04: `(class & 0x28) == 0x28` (the consonant class);
//! - `':'` 0x1c206c7f: zero-or-more consonants — consumes input while
//!   class bit 0x20 is set (0x1c206c8d-0x1c206ca0);
//! - `'<'` 0x1c206b23: not CRT-whitespace AND class bits 0x3 nonzero
//!   (the mark/digit class; the `_isctype`/`__pctype` import pair at
//!   0x1c2570b0/0x1c2570c8 resolves to the CRT space test);
//! - `'>'` 0x1c206b78: class bit 0x1 (the mark class);
//! - `'?'` 0x1c206b93: class bit 0x2 (digit);
//! - `'@'` 0x1c206bae: `H` whose left neighbour is `T`/`C`/`S`
//!   (consumes two input chars), else class bit 0x4 (the D/L/N/R/T/J/Z
//!   alveolar class);
//! - `'^'` 0x1c206bee: class bit 0x20 (consonant);
//! - `'b'` 0x1c206c09: two consecutive class-bit-0x100 chars (dead for
//!   this db — no 0x62 test byte exists in SVENG32's entries; the map
//!   row exists at index 0x42);
//! - any other class-0x400 byte takes map row 13 = fail (0x1c206cec).
//!
//! SUCCESS (0x1c206ecc): the phonemes are the bytes after `=` up to the
//! terminator; a `.` or `?` among them ORs bit 2 into the stage's flag
//! word (0x1c206ee3-0x1c206eeb), a backquote terminator ORs bit 1
//! (0x1c206ef9), a backslash bit 0 (0x1c206efe); the driver then runs
//! the stress assigner 0x1c207760 when the call option bit 1 is set OR
//! the flag word's bit 0 is set (0x1c20684a-0x1c206859).
//!
//! The STRESS ASSIGNER port lives in [`insert_first_stress`] (0x1c207760,
//! fully transcribed in its doc).

use std::sync::atomic::{AtomicU32, Ordering};

use super::tables::LTS_DB;

/// One matched LTS entry's output.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Match {
    /// Input chars consumed by the forward pattern (+ explicit consumes
    /// from `:` runs and the `'&'`/`'@'` two-char laws).
    pub consumed: usize,
    /// The entry's `=` phoneme bytes (spaces trimmed, as the stream
    /// parser expects — the engine feeds the raw spelling to its own
    /// builder, whose char map ignores whitespace rows).
    pub phonemes: String,
    /// The entry terminator byte: `b'\\'` (flag bit 0) or `b'`'` (bit 1)
    /// — the driver's stress-assigner gate (0x1c206efe / 0x1c206ef9).
    pub terminator: u8,
}

/// The LTS character-class table — SVENG32 .data 0x1c209bd8 (file
/// 0x8fd8), one u16 per char, indexed RAW (`mov ax, word [eax*2 +
/// 0x1c209bd8]`, 0x1c2068ad). Bit law as exercised by the LTS code:
/// 0x80 letter (low byte), 0x100 vowel (high byte), 0x40 the
/// AEIOUY class, 0x20 consonant, 0x10 the C/G/S/X class, 0x4 the
/// D/L/N/R/T/J/Z class, 0x2 digit, 0x1 mark, 0x400 = "the test-char
/// dispatch class" (high byte bit 2, 0x1c206966), 0x800/0x1000 the
/// '9'/comma-dash extras (unreferenced by the LTS).
pub static CLASS: [u16; 128] = [
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0c01, 0x0801, 0x0001, 0x0c01, 0x0401, 0x0401, 0x0401, 0x0001,
    0x0801, 0x0801, 0x0401, 0x0401, 0x0801, 0x0801, 0x0c01, 0x0001,
    0x0002, 0x0002, 0x0002, 0x1002, 0x1002, 0x1002, 0x1002, 0x1002,
    0x1002, 0x1002, 0x0401, 0x0001, 0x0401, 0x0001, 0x0401, 0x0c01,
    0x0401, 0x00c0, 0x00a8, 0x00b0, 0x00ac, 0x01c0, 0x00a0, 0x00b8,
    0x00a0, 0x01c0, 0x00bc, 0x00a0, 0x00ac, 0x00a8, 0x00ac, 0x00c0,
    0x00a0, 0x00a0, 0x00ac, 0x00b4, 0x00a4, 0x00c0, 0x00a8, 0x00a8,
    0x00b0, 0x01c0, 0x00bc, 0x0001, 0x0001, 0x0001, 0x0401, 0x0001,
    0x0001, 0x0000, 0x0400, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0001, 0x0001, 0x0001, 0x0001, 0x0000,
];

/// The LTS pool-start table (the letter rows), as db offsets: SVENG32
/// .data 0x1c24d744 (file 0x4b544), read as `mov edi, [eax*4 +
/// 0x1c24d744]` with the raw cursor char (0x1c2068d1). Uppercase rows =
/// the function-word + dictionary letter sections; lowercase rows = the
/// dictionary sections proper (reachable only for lowercase input,
/// which the driver's uppercase law never delivers); the catch-all row
/// (0x5c, db offset 9660) is the non-letter fallback (0x1c2068dd).
static POOLS_UPPER: [(u8, u32); 30] = [
    (b'A', 2),
    (b'B', 867),
    (b'C', 1129),
    (b'D', 1631),
    (b'E', 2035),
    (b'F', 2720),
    (b'G', 2925),
    (b'H', 3112),
    (b'I', 3506),
    (b'J', 4419),
    (b'K', 4460),
    (b'L', 4506),
    (b'M', 4714),
    (b'N', 5068),
    (b'O', 5292),
    (b'P', 6255),
    (b'Q', 6518),
    (b'R', 6595),
    (b'S', 6698),
    (b'T', 7316),
    (b'U', 8099),
    (b'V', 8450),
    (b'W', 8516),
    (b'X', 9103),
    (b'Y', 9171),
    (b'Z', 9357),
    (b'[', 9383),
    (b'\\', 9660),
    (b'_', 10790),
    (b'`', 36957),
];

static POOLS_LOWER: [(u8, u32); 26] = [
    (b'a', 49057),
    (b'b', 76202),
    (b'c', 90577),
    (b'd', 102361),
    (b'e', 108405),
    (b'f', 113837),
    (b'g', 122063),
    (b'h', 134687),
    (b'i', 136148),
    (b'j', 137519),
    (b'k', 142654),
    (b'l', 155807),
    (b'm', 161086),
    (b'n', 166968),
    (b'o', 190752),
    (b'p', 192312),
    (b'q', 205784),
    (b'r', 232063),
    (b's', 243194),
    (b't', 247363),
    (b'u', 253337),
    (b'v', 258881),
    (b'w', 259154),
    (b'x', 260147),
    (b'y', 260737),
    (b'z', 261222),
];

/// The cp1252 accent fold (0x1c207050): class-bit6 letters above 0x7a
/// through the byte map 0x1c2070e8 + jump table 0x1c2070ac. Rows:
/// À→A É→E Í→I Ñ→N Ó→O Ú→U Ü→U á→A é→E í→I ñ→N ó→O ú→U ü→U; the
/// 0x0e default = unchanged.
static ACCENTS: [(u8, u8); 14] = [
    (0xc1, b'a'),
    (0xc9, b'e'),
    (0xcd, b'i'),
    (0xd1, b'n'),
    (0xd3, b'o'),
    (0xda, b'u'),
    (0xdc, b'u'),
    (0xe1, b'a'),
    (0xe9, b'e'),
    (0xed, b'i'),
    (0xf1, b'n'),
    (0xf3, b'o'),
    (0xfa, b'u'),
    (0xfc, b'u'),
];

/// The test-char byte map at 0x1c207004: `map[char - 0x20]` → jump-table
/// row (0x1c206fcc, 14 rows). Rows 0..12 are the live handlers above;
/// row 13 = fail. Chars beyond 'b' (index > 0x42) fail at 0x1c206cec.
fn dispatch_row(c: u8) -> Option<u8> {
    let idx = c.wrapping_sub(0x20);
    if idx > 0x42 {
        return None;
    }
    Some(match idx {
        0x00 => 0,                     // ' '
        0x03 => 1,                     // '#'
        0x05 => 2,                     // '%'
        0x06 => 3,                     // '&'
        0x0b => 4,                     // '+'
        0x0e => 5,                     // '.'
        0x1a => 6,                     // ':'
        0x1c => 7,                     // '<'
        0x1e => 8,                     // '>'
        0x1f => 9,                     // '?'
        0x20 => 10,                    // '@'
        0x3e => 11,                    // '^'
        0x42 => 12,                    // 'b'
        _ => 13,                       // fail
    })
}

/// The case/accent fold: ASCII uppercase down, cp1252 accents to their
/// base letter (0x1c207050), bytes the helper leaves alone pass through.
fn fold(b: u8) -> u8 {
    if b.is_ascii_uppercase() {
        return b + 0x20;
    }
    if b > 0x7a {
        if let Some(&(_, base)) = ACCENTS.iter().find(|(from, _)| *from == b) {
            return base;
        }
    }
    b
}

/// Which db the matcher scans — the pool-start law differs by
/// generation (the SVENG32 raw-char row table vs the 16-bit segment
/// concatenation with the SEC1 head).
#[derive(Clone, Copy, PartialEq, Eq)]
enum DbKind {
    Sveng32,
    Svtran,
}

/// The LTS database matcher (the SVENG32 pool-first law).
pub struct Lts {
    /// The database in force. The DEFAULT is the SVENG32 extraction
    /// ([`LTS_DB`], the engine-ring oracle's own table set — B8 §1: the
    /// captured rings ride this db, banana `BAXNAE5NAH` AE5);
    /// [`Lts::svtran`] switches to the 16-bit game database for A/B
    /// ([`crate::sv::svtran`]).
    db: &'static [u8],
    kind: DbKind,
    /// Entries skipped because they hit a matcher path this port cannot
    /// honor. The 2026-11-03 decode implemented every handler row, so
    /// the count stays 0 unless a future decode gap reopens it.
    pub deferred: AtomicU32,
}

impl Default for Lts {
    fn default() -> Self {
        Self {
            db: LTS_DB,
            kind: DbKind::Sveng32,
            deferred: AtomicU32::new(0),
        }
    }
}

impl Lts {
    /// The matcher over the 16-bit svtran.dll database — kept reachable
    /// for the B2 A/B pins ([`crate::sv::svtran`]); the engine-ring
    /// oracle (B8/B9) is the SVENG32 db, which is why the runtime
    /// default is [`Lts::default`]. Its pool law = the 16-bit walk's own
    /// starts: the SEC1 head (concat offset 2) + the input letter's
    /// segment pool ([`crate::sv::svtran::pool_starts`]).
    #[must_use]
    pub fn svtran() -> Self {
        Self {
            db: crate::sv::svtran::SVTRAN_DB,
            kind: DbKind::Svtran,
            deferred: AtomicU32::new(0),
        }
    }

    /// The database this matcher scans.
    #[must_use]
    pub fn database(&self) -> &'static [u8] {
        self.db
    }

    /// Advance the word walk at `cursor` (index into `text`, which the
    /// caller provides SPACE-PADDED — the db's inter-entry spaces are
    /// the word-boundary test bytes). FIRST full match wins (0x1c206cb6).
    ///
    /// # Errors-free
    /// Returns `None` when no entry from the pool start to the db end
    /// matches — the honest no-coverage case (the binary would run its
    /// scan past the db; the port refuses instead of guessing).
    pub fn lookup(&self, text: &[u8], cursor: usize) -> Option<Match> {
        let cl = *text.get(cursor)?;
        // 0x1c2068a9-0x1c2068dd: class gate → the char's own pool row,
        // or the catch-all pool (row 0x5c) for non-letters / > 0x7a.
        let cls = u32::from(CLASS[cl as usize]);
        let starts: Vec<u32> = match self.kind {
            DbKind::Sveng32 => {
                let start = if cls & 0x80 != 0 && cl <= 0x7a {
                    if cl.is_ascii_uppercase() {
                        POOLS_UPPER
                            .iter()
                            .find(|(c, _)| *c == cl)
                            .map(|&(_, off)| off)
                    } else {
                        POOLS_LOWER
                            .iter()
                            .find(|(c, _)| *c == cl)
                            .map(|&(_, off)| off)
                    }
                } else {
                    None
                }
                .unwrap_or(9660); // mov edi, [0x1c24d8b4] — the catch-all row
                vec![start]
            }
            // the 16-bit walk's reachability: the SEC1 head + the letter
            // pool (svtran.rs pool_starts; the catch-all = segment 30).
            // The 16-bit class law has lowercase rows (CHAR_CLASS_16
            // bit 1), unlike the SVENG32 table — use it for this kind.
            DbKind::Svtran => {
                let c16 = crate::sv::svtran::CHAR_CLASS_16[cl as usize];
                let mut out = vec![2u32];
                if c16 & 0x03 != 0 {
                    if let Some((_, off)) = crate::sv::svtran::pool_starts()
                        .into_iter()
                        .find(|(c, _)| *c == cl.to_ascii_uppercase())
                    {
                        out.push(off as u32);
                    }
                } else {
                    let base = crate::sv::svtran::DB_SEGMENTS
                        .iter()
                        .filter(|(_, s, _, _)| *s < 30)
                        .map(|(_, _, _, len)| *len as usize)
                        .sum::<usize>();
                    out.push(base as u32 + 2);
                }
                out
            }
        };
        // the 16-bit A/B model keeps the B2-era selection law: the
        // LONGEST match across its two starts (the B2 corpus pins are
        // measured under it; the decoded first-match law is the SVENG32
        // stage's own and applies to [`DbKind::Sveng32`])
        if self.kind == DbKind::Svtran {
            let mut best: Option<Match> = None;
            for start in starts {
                if let Some(m) = self.scan_pool_inner(start, text, cursor, false, true) {
                    if best.as_ref().is_none_or(|b| m.consumed > b.consumed) {
                        best = Some(m);
                    }
                }
            }
            return best;
        }
        for start in starts {
            if let Some(m) = self.scan_pool_inner(start, text, cursor, false, false) {
                return Some(m);
            }
        }
        None
    }

    /// The DICTIONARY stage (SVENG32 0x1c2071e0) — the matcher the
    /// driver runs BEFORE the small-pool LTS: its pool table is the same
    /// 0x1c24d744 rows SHIFTED BY 30 (`mov esi, [eax*4 + 0x1c24d7bc]`,
    /// 0x1c20721c — 0x1c24d7bc = 0x1c24d744 + 30*4): row['A'] = main
    /// row['_'] = the A-dictionary section at 10790, row['B'] = main
    /// row['`'] = the B-dictionary (36957 — [BANANA] lives here),
    /// digits take main row['y'] (260737, the [286] number pool), every
    /// other char main row['z'] (the db tail). A match writes the
    /// phonemes, sets the flag word to 2 (0x1c207659) and advances the
    /// input cursor past the word, so the small LTS never sees it; the
    /// driver's stage order is +0x9770 → +0x71e0 → +0x8120 → +0x6870 →
    /// +0x7760 (0x1c206807-0x1c206836).
    ///
    /// Dispatch deltas vs [`Lts::lookup`] (the dict stage's own byte map
    /// 0x1c207718 + jump table 0x1c2076e8): `'+'` takes row 1 = the
    /// AEIOUY class (0x1c20736e, `test ... 0x40`) — NOT the high-byte
    /// vowel; `'<'` and every unmapped char take row 11 = the loop head
    /// 0x1c207517 = an always-pass advance; the pass-boundary
    /// terminators are `\` and `=` only (0x1c2072eb-0x1c2072f8 — no
    /// backquote); the `' '` handler consumes one non-letter with NO
    /// CRT-whitespace run (0x1c207353-0x1c207369).
    pub fn lookup_dict(&self, text: &[u8], cursor: usize) -> Option<Match> {
        // the 16-bit A/B model ([`DbKind::Svtran`]) has no dictionary
        // stage — the B2 walk pins SEC1 + the letter pool only
        if self.kind == DbKind::Svtran {
            return None;
        }
        let cl = *text.get(cursor)?;
        let start = if cl.is_ascii_uppercase() {
            // row[cl] + 30 rows: A→'_' (10790) .. Z→'x' (260147)
            let dict_row = usize::from(cl) + 30;
            POOLS_UPPER
                .iter()
                .chain(POOLS_LOWER.iter())
                .find(|(c, _)| *c as usize == dict_row)
                .map(|&(_, off)| off)
        } else if CLASS[cl as usize] as u32 & 0x2 != 0 {
            Some(260737) // digits: mov esi, [0x1c24d928] — main row 'y'
        } else {
            Some(261222) // others: mov esi, [0x1c24d92c] — main row 'z'
        }?;
        self.scan_pool_inner(start, text, cursor, true, false)
    }

    /// The entry walk: first `[` from `start`, try, on failure skip to
    /// the terminator (0x1c206cce/cec) and continue. FIRST match wins.
    fn scan_pool_inner(
        &self,
        start: u32,
        text: &[u8],
        cursor: usize,
        dict: bool,
        longest: bool,
    ) -> Option<Match> {
        let db = self.db;
        let mut p = start as usize;
        let mut best: Option<Match> = None;
        while p < db.len() {
            match db[p..].iter().position(|&b| b == b'[') {
                Some(off) => p += off,
                None => break,
            }
            // NOTE: the sorted-skip at 0x1c207285 belongs to the
            // '*'-marked USER-DICTIONARY entries only (0x1c207258
            // `cmp byte [esi], '*'`); the compiled dict sections take
            // the plain literal path 0x1c20729e with no fast exit.
            // PRUNE (behavior-identical): the forward literal compare
            // (0x1c2068fd-0x1c20692b) starts at consumed 0, so an entry
            // whose FIRST pattern byte folds differently from the cursor
            // char can never match — skip it without the walk.
            if let Some(&pc) = db.get(p + 1) {
                match text.get(cursor) {
                    Some(&ic) if fold(pc) == fold(ic) => {}
                    _ => {
                        // skip to the entry terminator (both generations
                        // end entries with `\`; only the small stage
                        // also accepts the backquote variant)
                        let mut q = p + 1;
                        while q < db.len() && db[q] != b'\\' && !(matches!(db[q], b'`') && !dict) {
                            q += 1;
                        }
                        p = q + 1;
                        continue;
                    }
                }
            }
            if let Some(m) = self.try_entry(p, text, cursor, dict) {
                if !longest {
                    return Some(m);
                }
                if best.as_ref().is_none_or(|b| m.consumed > b.consumed) {
                    best = Some(m);
                }
            }
            // skip to the entry terminator, then re-scan for '['
            let mut q = p + 1;
            while q < db.len() && !matches!(db[q], b'\\' | b'`') {
                q += 1;
            }
            p = q + 1;
        }
        best
    }

    /// One entry: forward literal match, then the two-pass test walk
    /// (backward over the backcontext, forward over the posttests),
    /// ending at the entry terminator. Every step cited in the module
    /// docs.
    fn try_entry(&self, p: usize, text: &[u8], cursor: usize, dict: bool) -> Option<Match> {
        let db = self.db;
        // FORWARD PATTERN (0x1c2068fd-0x1c20692b)
        let mut q = p + 1;
        let mut consumed = 0usize;
        while q < db.len() && db[q] != b']' {
            let dbc = db[q];
            let ic = *text.get(cursor + consumed)?;
            if fold(dbc) != fold(ic) {
                return None;
            }
            consumed += 1;
            q += 1;
        }
        if q >= db.len() {
            return None;
        }
        let pat_end = q; // the ']' index

        // TWO-PASS TEST WALK. Pass 1: db bytes [p-1 .. entry-start],
        // input leftward from cursor-1. Pass 2: db bytes [pat_end+1 ..],
        // input rightward from cursor+consumed. Terminator = \ ` =.
        // (pass 1 head 0x1c20692d-0x1c206947; the loop 0x1c206947+;
        // pass switch 0x1c206cbc-0x1c206cc9; success at the second
        // terminator 0x1c206cb6 → 0x1c206ecc.)
        let mut pass = 0u32;
        let mut d: isize = p as isize - 1; // db walk position
        let mut x: isize = cursor as isize - 1; // input walk position
        let mut dir: isize = -1; // esi
        loop {
            if d < 0 {
                return None; // walked off the db head — unmatchable here
            }
            let c = db[d as usize];
            let boundary = if dict {
                matches!(c, b'\\' | b'=')
            } else {
                matches!(c, b'\\' | b'`' | b'=')
            };
            if boundary {
                // 0x1c206cad: pass boundary
                pass += 1;
                if pass >= 2 {
                    break; // SUCCESS → 0x1c206ecc
                }
                dir = 1;
                d = pat_end as isize + 1;
                x = (cursor + consumed) as isize;
                continue;
            }
            // 0x1c206962: the dispatch gate — class high-byte bit 2
            let cls = u32::from(CLASS[c as usize]);
            let at = |off: isize| -> Option<u8> {
                if off < 0 {
                    None
                } else {
                    text.get(off as usize).copied()
                }
            };
            if cls & 0x0400 != 0 {
                if self.kind == DbKind::Svtran && dir == 1 {
                    // the B2 A/B model defers the '%'/'&'/'.'/'+'/'^'/
                    // ':' family (entries unmatchable — svtran.rs
                    // lookup_16's `_ => None`), treats ' ' as a no-op
                    // byte and '#' as the digit test; kept so the B2
                    // corpus pins stay meaningful under the new matcher.
                    // The BACKWARD pass (dir == -1) falls through to the
                    // pure literal compare — lookup_16's backward law.
                    match c {
                        b' ' => {
                            d += dir;
                            continue;
                        }
                        b'#' => {
                            let ic = at(x)?;
                            if !ic.is_ascii_digit() {
                                return None;
                            }
                            consumed += 1;
                            d += dir;
                            x += dir;
                            continue;
                        }
                        _ => {
                            self.deferred.fetch_add(1, Ordering::Relaxed);
                            return None;
                        }
                    }
                }
                let row = if dict {
                    // the dict map's default is row 11 = the loop head
                    // (always-pass); chars beyond '^' jump there too
                    // (0x1c20733b `ja 0x1c207517`)
                    let idx = c.wrapping_sub(0x20);
                    if idx > 0x3e {
                        11
                    } else {
                        match c {
                            b' ' => 0,
                            b'#' => 1,
                            b'%' => 2,
                            b'&' => 3,
                            b'+' => 4,
                            b'.' => 5,
                            b':' => 6,
                            b'>' => 7,
                            b'?' => 8,
                            b'@' => 9,
                            b'^' => 10,
                            _ => 11, // '<' and everything else: pass
                        }
                    }
                } else {
                    dispatch_row(c)?
                };
                match row {
                    0 => {
                        // ' ' 0x1c2069b7 (dict 0x1c207353): non-letter at
                        // the walk pos; the small stage then skips a
                        // CRT-whitespace run (0x1c2069c9+), the dict
                        // stage consumes one char with no run
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x80 != 0 {
                            return None;
                        }
                        d += dir;
                        x += dir;
                        if !dict {
                            while let Some(nc) = at(x) {
                                if !matches!(nc, b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r') {
                                    break;
                                }
                                x += dir;
                            }
                        }
                        continue;
                    }
                    1 => {
                        // '#' 0x1c206a09: class bit 0x40 (AEIOUY)
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x40 == 0 {
                            return None;
                        }
                    }
                    2 => {
                        // '%' 0x1c206a24: the inflectional suffix
                        let e = at(x)?;
                        let n = |k: isize| at(x + k);
                        let len: isize = match e {
                            b'E' => {
                                if n(1) == Some(b'R') {
                                    if n(2) == Some(b'S') {
                                        3
                                    } else {
                                        2
                                    }
                                } else if n(1) == Some(b'L') && n(2) == Some(b'Y') {
                                    3
                                } else if matches!(n(1), Some(b'S') | Some(b'D')) {
                                    2
                                } else {
                                    1
                                }
                            }
                            b'I' if n(1) == Some(b'N') && n(2) == Some(b'G') => {
                                if n(3) == Some(b'S') {
                                    4
                                } else {
                                    3
                                }
                            }
                            _ => return None, // 0x1c206d64
                        };
                        // the char after the suffix must be a non-letter
                        // (0x1c206a98)
                        let after = at(x + len)?;
                        if CLASS[after as usize] as u32 & 0x80 != 0 {
                            return None;
                        }
                        // `add ebx, eax` consumes the suffix on the input
                        // side; the db side advances one (0x1c206ca2)
                        x += len * dir;
                        d += dir;
                        continue;
                    }
                    3 => {
                        // '&' 0x1c206aad: H after C/S (two input chars),
                        // else class bit 0x10
                        let ic = at(x)?;
                        if ic == b'H' {
                            let left = at(x - dir);
                            if left == Some(b'C') || left == Some(b'S') {
                                d += dir;
                                x += dir * 2; // lea ebx,[ebx + esi*2]
                                continue;
                            }
                            return None; // 0x1c206d82
                        }
                        if CLASS[ic as usize] as u32 & 0x10 == 0 {
                            return None;
                        }
                    }
                    4 => {
                        // '+' 0x1c206ae9: the small stage tests the
                        // high-byte vowel bit; the dict stage maps '+' to
                        // row 1 = the AEIOUY class (0x1c20736e)
                        let bit = if dict { 0x40u32 } else { 0x0100 };
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & bit == 0 {
                            return None;
                        }
                    }
                    5 => {
                        // '.' 0x1c206b04: (class & 0x28) == 0x28
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x28 != 0x28 {
                            return None;
                        }
                    }
                    6 => {
                        // ':' 0x1c206c7f: zero-or-more consonants; the
                        // consume loop advances the INPUT side itself
                        // (0x1c206c92), then the handler advances ONLY
                        // the db side (0x1c206ca2 `add edi,esi`) before
                        // the terminator check
                        if let Some(ic) = at(x) {
                            if CLASS[ic as usize] as u32 & 0x20 != 0 {
                                while let Some(ic) = at(x) {
                                    if CLASS[ic as usize] as u32 & 0x20 == 0 {
                                        break;
                                    }
                                    x += dir;
                                }
                            }
                        }
                        d += dir;
                        continue;
                    }
                    7 if dict => {
                        // the dict map sends '<' to row 11 = the loop
                        // head 0x1c207517 = an always-pass advance
                        d += dir;
                        x += dir;
                        continue;
                    }
                    7 => {
                        // '<' 0x1c206b23: not CRT-whitespace + class&3
                        let ic = at(x)?;
                        if matches!(ic, b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r') {
                            return None;
                        }
                        if CLASS[ic as usize] as u32 & 0x3 == 0 {
                            return None;
                        }
                    }
                    8 => {
                        // '>' 0x1c206b78: class bit 0x1
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x1 == 0 {
                            return None;
                        }
                    }
                    9 => {
                        // '?' 0x1c206b93: class bit 0x2 (digit)
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x2 == 0 {
                            return None;
                        }
                    }
                    10 => {
                        // '@' 0x1c206bae: H after T/C/S, else bit 0x4
                        let ic = at(x)?;
                        if ic == b'H' {
                            let left = at(x - dir);
                            if matches!(left, Some(b'T') | Some(b'C') | Some(b'S')) {
                                d += dir;
                                x += dir * 2;
                                continue;
                            }
                            return None; // 0x1c206e54
                        }
                        if CLASS[ic as usize] as u32 & 0x4 == 0 {
                            return None;
                        }
                    }
                    11 => {
                        // '^' 0x1c206bee: class bit 0x20
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x20 == 0 {
                            return None;
                        }
                    }
                    12 => {
                        // 'b' 0x1c206c09: two consecutive bit-0x100 chars
                        // (dead for this db; transcribed from the binary)
                        let ic = at(x)?;
                        if CLASS[ic as usize] as u32 & 0x0100 == 0 {
                            return None;
                        }
                        let ic2 = at(x + dir)?;
                        if CLASS[ic2 as usize] as u32 & 0x0100 == 0 {
                            return None;
                        }
                        x += dir;
                    }
                    _ => return None, // row 13 → 0x1c206cec
                }
                d += dir;
                x += dir;
                continue;
            }
            // LITERAL compare (0x1c206970-0x1c206994). The B2 A/B
            // model defers non-alphanumeric posttest literals
            // (lookup_16's `_ => None` arm)
            if self.kind == DbKind::Svtran
                && dir == 1
                && !c.is_ascii_alphanumeric()
            {
                self.deferred.fetch_add(1, Ordering::Relaxed);
                return None;
            }
            let ic = at(x)?;
            if fold(c) != fold(ic) {
                return None;
            }
            d += dir;
            x += dir;
        }

        // SUCCESS (0x1c206ecc): phonemes after '=' to the terminator.
        let mut e = pat_end + 1;
        while e < db.len() && db[e] != b'=' {
            e += 1;
        }
        if e >= db.len() {
            return None;
        }
        let s = e + 1;
        let mut t = s;
        while t < db.len() && !matches!(db[t], b'\\' | b'`') {
            t += 1;
        }
        if t > db.len() {
            return None;
        }
        let terminator = if t < db.len() { db[t] } else { b'\\' };
        let phonemes = String::from_utf8_lossy(&db[s..t]).trim().to_string();
        Some(Match {
            consumed,
            phonemes,
            terminator,
        })
    }
}

/// The STRESS ASSIGNER (SVENG32 0x1c207760, fully transcribed): scan the
/// word's spelling from its start for the first vowel-table hit (2-char
/// names, `cmp [edx], row[0]; cmp [edx+1], row[1]`, 0x1c2077b8-0x1c2077c3),
/// then — when the next char is NOT a digit (class bit 2, 0x1c2077e8) —
/// insert `5` right after the vowel by shifting the tail right
/// (0x1c20780c-0x1c207822). The budget (`[ecx+0x14]`, 0x1c2077f9) gates
/// and is DECREMENTED per insert; at < 1 the binary returns 1 = the
/// driver's error exit (the port reports the refusal instead). The
/// driver calls this per word after the LTS when the option bit or the
/// last entry's backslash flag is set (0x1c20684a-0x1c206859); `rows`
/// is the vowel-name count the option word selects: bit 1 clear → 16
/// rows, set → 18 (`and eax, 2; cmp eax, 1; sbb edi, edi` 0x1c207794-a3 —
/// [VERIFY-stress-rowcount]: the HH option value is not captured; both
/// row counts agree on every corpus word, the difference being only the
/// trailing OH/IX/AX rows).
///
/// Returns `false` when the budget refused the insert (the binary's
/// return-1); the caller keeps the LTS spelling untouched in that case.
#[must_use]
pub fn insert_first_stress(spelling: &mut String, rows: usize, budget: &mut u32) -> bool {
    let bytes = spelling.as_bytes().to_vec();
    // the vowel table: SVENG32 .data 0x1c24d930, byte-identical to the
    // port's VOWEL_NAMES (the first `rows` entries)
    let table: Vec<[u8; 2]> = crate::sv::phonemize::tables::VOWEL_NAMES
        .iter()
        .take(rows)
        .map(|n| {
            let b = n.as_bytes();
            [b[0], b[1]]
        })
        .collect();
    let mut i = 0usize;
    let mut hit: Option<usize> = None;
    while i + 1 < bytes.len() {
        let pair = [bytes[i], bytes[i + 1]];
        if table.contains(&pair) {
            hit = Some(i + 2);
            break;
        }
        i += 1;
    }
    let Some(ins) = hit else {
        return true; // no vowel → 0x1c2077d3, no insert
    };
    // the char after the vowel must not be a digit (0x1c2077e8)
    if bytes.get(ins).is_some_and(|c| CLASS[*c as usize] as u32 & 0x2 != 0) {
        return true;
    }
    if *budget < 1 {
        return false; // 0x1c2077ff: budget exhausted → return 1
    }
    *budget -= 1; // 0x1c20780b-0x1c20780e
    spelling.insert(ins, '5');
    true
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Space-padded UPPERCASE buffer, cursor shifted by 1 — the driver's
    /// uppercase law (class rows 0x61..0x7a are zero).
    fn padded(word: &str) -> Vec<u8> {
        let mut v = b" ".to_vec();
        v.extend_from_slice(word.to_ascii_uppercase().as_bytes());
        v.push(b' ');
        v
    }

    /// The two-stage word walk — the driver's stage order: the
    /// dictionary matcher first (+0x71e0), the small-pool LTS second
    /// (+0x6870). Returns (spelling, any-dict-match, last-small-
    /// terminator) — the assigner gate needs the last two.
    fn walk_stages(lts: &Lts, word: &str) -> Option<(String, bool, u8)> {
        let text = padded(word);
        let mut cur = 1;
        let mut out = String::new();
        let mut dict_any = false;
        let mut dict_alive = true;
        let mut term = b'\\';
        while cur < text.len() - 1 {
            if dict_alive {
                if let Some(m) = lts.lookup_dict(&text, cur) {
                    out.push_str(&m.phonemes);
                    cur += m.consumed;
                    dict_any = true;
                    continue;
                }
                dict_alive = false;
            }
            let m = lts.lookup(&text, cur)?;
            out.push_str(&m.phonemes);
            term = m.terminator;
            cur += m.consumed;
        }
        Some((out, dict_any, term))
    }

    /// The full per-word result: the walk + the stress assigner under
    /// its gate (dict-matched words skip it; small-matched words run it
    /// on the `\` flag) — the captured pad texts.
    fn spelled(lts: &Lts, word: &str) -> Option<String> {
        let (mut s, dict_any, term) = walk_stages(lts, word)?;
        if !dict_any && term == b'\\' {
            let mut budget = (word.len() + 10) as u32;
            let _ = insert_first_stress(&mut s, 16, &mut budget);
        }
        Some(s)
    }

    #[test]
    fn engine_ring_spellings_reproduce_the_captures() {
        // the winedbg pad texts (B8 §1): hello " /HEH5LOW" (the stress
        // assigner inserts the 5, the '/' rides the [H]#=/H entry),
        // fox FAAKXS+ (AA5 assigned; the '+' is the builder wordbreak),
        // and the db-entry words byte-exact.
        let lts = Lts::default();
        assert_eq!(spelled(&lts, "hello").as_deref(), Some("/HEH5LOW"));
        // the assigner inserts after the FIRST vowel pair — AA — so the
        // ring's stressed AA (0x11, s5): "FAA5KS"
        assert_eq!(spelled(&lts, "fox").as_deref(), Some("FAA5KS"));
        assert_eq!(spelled(&lts, "banana").as_deref(), Some("BAXNAE5NAH"));
        assert_eq!(spelled(&lts, "cafe").as_deref(), Some("KAEFEY4"));
        assert_eq!(spelled(&lts, "cabana").as_deref(), Some("KAXBAE5NAH"));
    }

    #[test]
    fn pool_first_match_law_pins_the_entry_choices() {
        let lts = Lts::default();
        // hello's E: every earlier E-pool entry carries a boundary test
        // that fails between the two H's — the final `[E]=EH` wins.
        let text = padded("hello");
        let m = lts.lookup(&text, 2).expect("hello E pick");
        assert_eq!(m.phonemes, "EH");
        assert_eq!(m.consumed, 1);
        // fox's O: `[O] = OW5` fails on the word-internal boundary; the
        // final `[O]=AA` (no backcontext, no posttest) wins.
        let text = padded("fox");
        let m = lts.lookup(&text, 2).expect("fox O pick");
        assert_eq!(m.phonemes, "AA");
        // the [CA] anomaly resolves through the entry's own boundary:
        // `[CA] =SIY5EY3` needs CA at word end — cafe stays KAEFEY4.
        assert_eq!(spelled(&lts, "cafe").as_deref(), Some("KAEFEY4"));
        // ... and a genuine word-final CA takes the [CA] entry — in the
        // C-DICTIONARY section, through the dict stage
        let text = padded("ca");
        let m = lts.lookup_dict(&text, 1).expect("standalone CA");
        assert_eq!(m.phonemes, "SIY5EY3");
    }

    #[test]
    fn lexicon_words_reproduce_the_binary_spellings() {
        // every expectation is the binary's own db entry for the word
        // (the dict-stage entries; the assigner adds nothing — db digits)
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
        let lts = Lts::default();
        for (word, want) in cases {
            assert_eq!(
                spelled(&lts, word).as_deref(),
                Some(want),
                "fixture {word}"
            );
        }
    }

    #[test]
    fn the_stress_assigner_matches_the_capture() {
        // hello: LTS "/HEHLOW" → assigner → "/HEH5LOW" (B8 §4 item 4)
        let mut s = "/HEHLOW".to_string();
        let mut budget = 8u32;
        assert!(insert_first_stress(&mut s, 16, &mut budget), "insert allowed");
        assert_eq!(s, "/HEH5LOW");
        assert_eq!(budget, 7, "one insert consumed one budget unit");
        // a db digit suppresses the insert (banana BAXNAE5NAH)
        let mut s = "BAXNAE5NAH".to_string();
        let mut budget = 8;
        assert!(insert_first_stress(&mut s, 16, &mut budget), "insert allowed");
        assert_eq!(s, "BAXNAE5NAH");
        assert_eq!(budget, 8, "digit after the vowel blocks the insert");
        // fox: FAAKS → FAA5KS (the AA pair is the first vowel hit; the
        // ring's stressed record is the AA)
        let mut s = "FAAKS".to_string();
        let mut budget = 8;
        assert!(insert_first_stress(&mut s, 16, &mut budget), "insert allowed");
        assert_eq!(s, "FAA5KS");
        // budget exhaustion refuses (the binary's return 1) — the
        // post-LTS spelling carries the vowel names, not the word
        let mut s = "/HEHLOW".to_string();
        let mut budget = 0;
        assert!(!insert_first_stress(&mut s, 16, &mut budget), "budget refusal");
        assert_eq!(s, "/HEHLOW");
    }

    #[test]
    fn hello_and_fox_word_walks_carry_the_backslash_gate() {
        // the assigner runs when the word went through the small LTS and
        // its last entry ended with '\' — hello and fox both do; banana
        // and cafe take the dictionary stage (flag word 2 = no assigner)
        let lts = Lts::default();
        assert_eq!(
            walk_stages(&lts, "hello").map(|(_, d, t)| (d, t)),
            Some((false, b'\\'))
        );
        assert_eq!(
            walk_stages(&lts, "fox").map(|(_, d, t)| (d, t)),
            Some((false, b'\\'))
        );
        assert_eq!(walk_stages(&lts, "banana").map(|(_, d, _)| d), Some(true));
        assert_eq!(walk_stages(&lts, "cafe").map(|(_, d, _)| d), Some(true));
    }

    #[test]
    fn the_catch_all_pool_and_boundary_laws_hold() {
        let lts = Lts::default();
        // the silent-final-E law: `^:[E] =\`-family entries (consonant
        // run left, word end) emit nothing; the [E]=EH catch-all is the
        // last resort for a word-INTERNAL E (hello's pick)
        let text = padded("time");
        let m = lts.lookup(&text, 4).expect("word-final E of time");
        assert_eq!(m.phonemes, "");
        // the '%' inflection handler: [E]^% = IY4 fires on E+LY endings
        let text = padded("able");
        // ABLE: the A-pool scan — sanity only, the corpus test pins it
        let m = lts.lookup(&text, 1).expect("able A");
        assert!(!m.phonemes.is_empty());
    }
}
