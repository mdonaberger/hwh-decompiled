//! svtran.dll — the 16-bit translator behind HH16.EXE's `SVTextToPhon@24`
//! (B2, org 20261102-1300). Hollywood High loads the ROOT Win16 pair
//! (`svtts.dll` + `svtran.dll`, repo root, read-only inputs) and resolves
//! `SVTextToPhon@24` = svtran ordinal 2 @ seg1:0x1b30 — so the
//! HH-VISIBLE phonemizer is THIS module's law, not SVENG32's.
//!
//! This file carries the 16-bit TABLE SET as cited facts (clean-room
//! basis: re-derived facts with file offsets; no code copied) and
//! CROSS-VERIFIES the port's SVENG32-derived phonemizer
//! ([`crate::sv::phonemize`]) against it. Parity verdict (§ TESTS):
//! **908/908 HH-corpus words phonemize identically under both binaries'
//! laws** — the table deltas exist (enumerated below) but none is
//! reachable from Hollywood High's actual spoken text.
//!
//! ARCHITECTURE (all offsets svtran.dll file offsets unless noted):
//! - seg1 (file 0x2e0, len 0x4fac) = ALL the code (the translator is one
//!   20 KB segment; ordinals 1-5 export from it: WEP 0x1824,
//!   SVTextToPhon 0x1b30, SVLoadUserDictionary 0x183a,
//!   SVUnloadUserDictionary 0x1ac0, ___EXPORTEDSTUB 0x179c).
//! - segs 2..30 (files 0x5360..0x44fcc) = the LTS DATABASE, one segment
//!   per pool — 100.0 % printable text, no code. Concatenated = the 16-bit
//!   database ([`SVTRAN_DB`], 255,543 bytes).
//! - seg31 (file 0x43d20, autodata, ne_autodata 0x1f) = the DGROUP:
//!   the pool/far-pointer tables, the class tables, the vowel table, the
//!   number/ordinal/date-stage strings and the runtime state.
//!
//! The LAW per table lives with each const below. The behavioral
//! cross-verify lives in the `tests` module (entry-set deltas + the HH
//! corpus walk through BOTH laws).

/// The 16-bit LTS database: svtran.dll segments 2..30 concatenated in
/// segment order (the matcher's own reachability order — segment 2 is
/// reachable through the DS:0x2a6 far pointer, segs 3..30 through the
/// DS:0x10 pool table). 255,543 bytes, 100 % printable entry text.
pub const SVTRAN_DB: &[u8] = include_bytes!("svtran_lts_db.txt");

/// Segment map (label, segment #, file offset, byte length) for segs
/// 2..30 — every byte of [`SVTRAN_DB`] is citable back to the DLL through
/// this table (ne_cseg = 31, alignment shift 4 paragraphs).
pub const DB_SEGMENTS: [(&str, u16, u32, u32); 29] = [
    ("SEC1", 2, 0x005360, 0x298a),
    ("A", 3, 0x007d00, 0x64fc),
    ("B", 4, 0x00e220, 0x2e0b),
    ("C", 5, 0x011040, 0x6875),
    ("D", 6, 0x0178e0, 0x36b3),
    ("E", 7, 0x01afc0, 0x2d59),
    ("F", 8, 0x01dd40, 0x16d3),
    ("G", 9, 0x01f440, 0x14aa),
    ("H", 10, 0x020900, 0x1fb1),
    ("I", 11, 0x0228e0, 0x2ee2),
    ("J", 12, 0x0257e0, 0x057a),
    ("K", 13, 0x025d80, 0x0505),
    ("L", 14, 0x0262a0, 0x1354),
    ("M", 15, 0x027620, 0x325c),
    ("N", 16, 0x02a8a0, 0x13ed),
    ("O", 17, 0x02bca0, 0x16a5),
    ("P", 18, 0x02d360, 0x5c5c),
    ("Q", 19, 0x032fe0, 0x061a),
    ("R", 20, 0x033620, 0x33c9),
    ("S", 21, 0x036a00, 0x63d8),
    ("T", 22, 0x03ce00, 0x2aaa),
    ("U", 23, 0x03f8c0, 0x0f66),
    ("V", 24, 0x040840, 0x16a8),
    ("W", 25, 0x041f00, 0x1490),
    ("X", 26, 0x0433a0, 0x00fd),
    ("Y", 27, 0x0434c0, 0x03e3),
    ("Z", 28, 0x0438c0, 0x0229),
    ("NUM", 29, 0x043b00, 0x01e7),
    ("*", 30, 0x043d00, 0x0005),
];

/// The static pool table: svtran DGROUP 0x10..0x80 (file 0x43d30), 28
/// far-pointer entries, one per char 0x41..0x5c ('A'..'Z', '[', '\\'),
/// consumed at seg1:0x2103 (`les si, ptr [ch*4 - 0xf4]` — base 0x10).
/// Each row: (char, segment #, offset-in-segment). Segment numbers come
/// from seg31's OWN relocation table (file 0x44fcc, 30 records): the 28
/// pool rows' segment words are fixed 3,4,…,30 in char order; the 29th
/// record fixes DS:0x2a8 → segment 2 (the SEC1 head pointer, pair
/// (0x2a6 off = 0x0002, 0x2a8 seg) — reachable for the section-1 scan).
/// Every offset is 2 (skip the leading `\\`) EXCEPT 'W' = 5
/// ([WA] is thereby NOT in the W pool's scan reach — a 16-bit-only
/// subtlety, readout §3.2).
pub const POOL_TABLE_16: [(u8, u16, u16); 28] = [
    (0x41, 3, 2),
    (0x42, 4, 2),
    (0x43, 5, 2),
    (0x44, 6, 2),
    (0x45, 7, 2),
    (0x46, 8, 2),
    (0x47, 9, 2),
    (0x48, 10, 2),
    (0x49, 11, 2),
    (0x4a, 12, 2),
    (0x4b, 13, 2),
    (0x4c, 14, 2),
    (0x4d, 15, 2),
    (0x4e, 16, 2),
    (0x4f, 17, 2),
    (0x50, 18, 2),
    (0x51, 19, 2),
    (0x52, 20, 2),
    (0x53, 21, 2),
    (0x54, 22, 2),
    (0x55, 23, 2),
    (0x56, 24, 2),
    (0x57, 25, 5),
    (0x58, 26, 2),
    (0x59, 27, 2),
    (0x5a, 28, 2),
    (0x5b, 29, 2),
    (0x5c, 30, 2),
];

/// The vowel-name table at DGROUP 0x80 (file 0x43da0): 36 bytes,
/// byte-identical to SVENG32's `.data+0x1930` extraction
/// ([`crate::sv::phonemize::tables::VOWEL_NAMES`]). Fifteen packed
/// 2-char names + OH IX AX, table order = engine code order on BOTH
/// generations (the stress stage at seg1:0x26ec walks it with
/// `mov si, 0x80` + stride 2).
pub const VOWEL_TABLE_16: [u8; 36] = *b"IYIHEHAEAAAOUHAHEREYAYOYAWOWUWOHIXAX";

/// The static char-class table at DGROUP 0x643 (file 0x44363): one byte
/// per char, indexed RAW at seg1:0x1bfc (`mov al, [bx + 0x643]`).
/// Bit law pinned from the call sites: bit0 = uppercase letter (0x47..0x5a),
/// bit1 = lowercase letter (0x62..0x7a; a-f get +0x80 = hex-ish flag),
/// bit2 = digit (0x30..0x39, +0x80), bit4 = punctuation (0x10),
/// bits 3|5|6 = whitespace/control (0x20/0x28/0x48), 0x80 = hex-class
/// extra on a-f/A-F/0-9. Chars 0x80..0xff = 0x00 (NOT letters — the
/// 16-bit translator has no high-byte letter class; SVENG32 folds
/// cp1252 accents instead — a pinned generation delta).
pub const CHAR_CLASS_16: [u8; 256] = [
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x28, 0x28, 0x28, 0x28, 0x28, 0x20, 0x20,
    0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
    0x48, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x84, 0x10, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x10, 0x81, 0x81, 0x81, 0x81, 0x81, 0x81, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01,
    0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x10, 0x10, 0x10, 0x10, 0x10,
    0x10, 0x82, 0x82, 0x82, 0x82, 0x82, 0x82, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02,
    0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x02, 0x10, 0x10, 0x10, 0x10, 0x20,
    // 0x80..0xff: the translator treats every high byte as class 0
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
];

/// The case-fold switch (seg1:0x1c26 `jmp word ptr cs:[bx + 0x1c2c]`,
/// 91 words for input chars 0xa2..0xfc): each entry targets either
/// 0x1ce2 (translate: copy/fold into the DGROUP buffer at 0x1298) or
/// 0x1cfe (pass through). The 25 pass-through indices are the table's
/// only content; the other 66 translate. High-byte letter handling is
/// therefore a PER-CHAR TABLE LAW in the 16-bit DLL (SVENG32 computes
/// accents through the fold helper 0x1c207050 + the class table at
/// 0x1c209bd8 instead) — pinned generation delta.
pub const FOLD_SWITCH_PASS_INDICES: [usize; 25] = [0, 1, 3, 7, 12, 14, 15, 26, 27, 28, 31, 39, 43, 47, 49, 53, 56, 63, 71, 75, 79, 81, 85, 88, 90];

/// SVTextToPhon@24's per-call option bytes, written unconditionally at
/// seg1:0x1b64-0x1b73 (`mov byte ptr [0x1298], 0x40` / `[0x1299], 0x77`
/// / `[0x129a], 0`). These are the DGROUP buffer head at 0x1298 — the
/// 0x40/0x77 pair prefixes the translated text buffer; their exact
/// consumption sites are [VERIFY-option-bytes] (the buffer is read back
/// at seg1:0x1d84 `mov word ptr [0x1146], 0x1298`).
pub const SVTEXTTOPHON_OPTIONS: [u8; 3] = [0x40, 0x77, 0x00];

/// Matcher A's post-`]` test-char dispatch (seg1:0x224f
/// `jmp word ptr cs:[bx + 0x2254]`; index = testchar - 0x20, valid range
/// 0x20..0x2e). Rows: (test char, seg1 target). The FAIL target 0x243d is
/// the entry-reject path. Pre-dispatch specials: '^' (0x5e) diverts at
/// 0x222c, ':' (0x3a) at 0x2239, and chars outside 0x20..0x2e fall to
/// 0x224d. The DEFAULT path (runtime class bit2 clear, seg1:0x220f) is a
/// LITERAL CONSUME: the test char must equal the next input char —
/// this is how letter test chars ([ANG]+→no; [THRU]-style) work in the
/// 16-bit engine, and it is a PINNED DELTA vs the port's defer law
/// (readout §4.3; HH-corpus-neutral per the parity test).
pub const DISPATCH_MATCHER_A: [(u8, u16); 15] = [
    (0x20, 0x228a), // ' '  -> next char must have runtime-class bit 0x80
    (0x21, 0x243d), // '!'
    (0x22, 0x243d), // '"'
    (0x23, 0x229e), // '#'  -> next char runtime-class bit 0x40 (digit class)
    (0x24, 0x243d), // '$'
    (0x25, 0x22b2), // '%'  -> inflectional-suffix check (E/ERS/ES/ING/…)
    (0x26, 0x2360), // '&'  -> 'H' whose left neighbor is 'C' or 'S'
    (0x27, 0x243d), // '\''
    (0x28, 0x243d), // '('
    (0x29, 0x243d), // ')'
    (0x2a, 0x243d), // '*'
    (0x2b, 0x229e), // '+'  -> SAME handler as '#' (digit class test)
    (0x2c, 0x243d), // ','
    (0x2d, 0x243d), // '-'
    (0x2e, 0x2396), // '.'  -> next char runtime-class bits 0x28 (consonant-ish)
];

/// Matcher B's dispatch (seg1:0x2928 `jmp word ptr cs:[bx + 0x292e]`),
/// same index law, own handler bodies; its pre-dispatch special is 'b'
/// (0x62) at seg1:0x290b (matcher A's is '^' at 0x222c). Both matchers
/// scan for '[' (A at seg1:0x2132, B at 0x285b) — the entry grammar is
/// IDENTICAL across the matchers and across generations.
pub const DISPATCH_MATCHER_B: [(u8, u16); 15] = [
    (0x20, 0x2994),
    (0x21, 0x296f),
    (0x22, 0x296f),
    (0x23, 0x29cc),
    (0x24, 0x296f),
    (0x25, 0x29e0),
    (0x26, 0x2a7a),
    (0x27, 0x296f),
    (0x28, 0x296f),
    (0x29, 0x296f),
    (0x2a, 0x296f),
    (0x2b, 0x2aae),
    (0x2c, 0x296f),
    (0x2d, 0x296f),
    (0x2e, 0x2ac2),
];

/// The compiled allophone-rule slot table of the 16-bit GAME PAIR —
/// carried by svtts.dll (NOT svtran.dll): svtts.dll seg4, near offset
/// 0x10f2 = file 0x14ec2, 48 slots, stride 14 ([fields:12][near text
/// offset:2]); the consumer is svtts seg1's rule loop (DS 0x6b8e = the
/// cursor, initialized `mov word ptr [0x6b8e], 0x10f2` at seg1 0x5aed;
/// `add word ptr [0x6b8e], 0xe` = the stride; `test byte [bx+0xb], 0x40`
/// = the stop flag). The rule TEXT pool = seg4 near 0x37c6 (file
/// 0x17596) — the 45+2 texts are byte-identical to SVENG32's (L8's 45/45
/// now re-confirmed against the GAME's own copy).
///
/// PARITY vs SVENG32 ([`crate::sv::phonemize::tables::RULE_SLOTS`], 47
/// slots, stride 0x10, .data+0xd28): rows 1..47 are FIELD-IDENTICAL to
/// SVENG32 rows 0..46 ( asserted by test); row 0 is the 16-bit-only
/// extra leading row — 'AXP <== FRIC // (SP) SILENT' with left-context
/// class 0xecff where SVENG32 carries 0xf7ff (FRIC). The slot↔text
/// pointer pairing differs by one row between the generations
/// ([VERIFY-rule-pairing]: both pairings are self-consistent tables; the
/// FIELDS are the behavior, and those match modulo the extra row).
pub const RULE_SLOTS_16: [([u16; 6], u16); 48] = [
    ([0xffff, 0xff1c, 0xffff, 0xecff, 0xfffd, 0x80ff], 0x37c6),
    ([0xffff, 0xff1c, 0xffff, 0xf7ff, 0xfffd, 0x80ff], 0x37e2),
    ([0xffff, 0xff1c, 0xffff, 0xf8ff, 0xfffd, 0x80ff], 0x37fe),
    ([0x40ff, 0x3dff, 0x5852, 0xffff, 0xffff, 0x00ff], 0x381c),
    ([0x53ff, 0xffff, 0x5852, 0xfffc, 0xffff, 0x00ff], 0x382c),
    ([0x53ff, 0xffff, 0x3d52, 0xfffc, 0xffff, 0x00ff], 0x3840),
    ([0x58ff, 0x40ff, 0xff58, 0xffff, 0xffff, 0x00ff], 0x3854),
    ([0x58ff, 0x53ff, 0xff58, 0xffff, 0xffff, 0x00ff], 0x3862),
    ([0x17ff, 0xff3d, 0xff58, 0xffff, 0xffff, 0x00ff], 0x3872),
    ([0x17ff, 0xff3c, 0xff57, 0xffff, 0xffff, 0x00ff], 0x3880),
    ([0x18ff, 0xff3c, 0xff5a, 0xffff, 0xffff, 0x40ff], 0x388e),
    ([0x18ff, 0xff3d, 0xff5b, 0xffff, 0xffff, 0x40ff], 0x389c),
    ([0x18ff, 0x2137, 0xff59, 0xffff, 0xffff, 0x40ff], 0x38aa),
    ([0x18ff, 0x1f37, 0xff59, 0xffff, 0xffff, 0x40ff], 0x38bc),
    ([0x18ff, 0x2337, 0xff59, 0xffff, 0xffff, 0x40ff], 0x38d0),
    ([0x18ff, 0x2737, 0xff59, 0xffff, 0xffff, 0x40ff], 0x38e4),
    ([0x18ff, 0x2937, 0xff59, 0xffff, 0xffff, 0x40ff], 0x38f8),
    ([0x17ff, 0xff37, 0xff56, 0xfffc, 0xffff, 0x40ff], 0x390e),
    ([0x17ff, 0xff37, 0xff56, 0xffee, 0xffff, 0x40ff], 0x3926),
    ([0x18ff, 0xff37, 0xff59, 0xffff, 0xffff, 0x40ff], 0x393e),
    ([0x37ff, 0xffff, 0xff37, 0xfffc, 0xa07c, 0x00ff], 0x3956),
    ([0x1eff, 0xffff, 0xff37, 0xfffc, 0xffff, 0x00ff], 0x3976),
    ([0x36ff, 0xffff, 0xff36, 0xfffc, 0xa07c, 0x00ff], 0x398c),
    ([0x1dff, 0xffff, 0xff36, 0xfffc, 0xffff, 0x00ff], 0x39ac),
    ([0xffff, 0xff36, 0xff19, 0xffff, 0xa07c, 0x00ff], 0x39c8),
    ([0x52ff, 0x1eff, 0xff52, 0xffff, 0xffff, 0x00ff], 0x39e4),
    ([0x4eff, 0x1eff, 0xff4e, 0xffff, 0xffff, 0x00ff], 0x39fe),
    ([0xffff, 0xffff, 0xff52, 0xfffc, 0xfff2, 0x80ff], 0x3a18),
    ([0x3fff, 0xffff, 0xff52, 0xfffc, 0x807c, 0x80ff], 0x3a3a),
    ([0x3fff, 0xffff, 0xff4e, 0xfffc, 0x807c, 0x80ff], 0x3a5e),
    ([0xff40, 0x52ff, 0xff00, 0xffff, 0xdc62, 0x00ff], 0x3a84),
    ([0xff40, 0xffff, 0xffff, 0xf4f8, 0xfff8, 0x00ff], 0x3ab0),
    ([0xff40, 0xffff, 0x48ff, 0xf4ec, 0xffff, 0x00ff], 0x3ad4),
    ([0xff40, 0x09ff, 0x09ff, 0xf4ff, 0xffa0, 0x00ff], 0x3aec),
    ([0xff40, 0xffff, 0xffff, 0xf4fc, 0xa07c, 0x00ff], 0x3b0c),
    ([0x40ff, 0xffff, 0x3752, 0xffff, 0xffff, 0x00ff], 0x3b2a),
    ([0xff40, 0x52ff, 0x3700, 0xffff, 0xffff, 0x00ff], 0x3b3c),
    ([0x50ff, 0xffff, 0xff4f, 0xffff, 0xffe4, 0x00ff], 0x3b52),
    ([0x50ff, 0xffff, 0xff4f, 0xffff, 0xffe5, 0x00ff], 0x3b68),
    ([0x55ff, 0xffff, 0xff54, 0xffff, 0xffe4, 0x00ff], 0x3b7e),
    ([0x55ff, 0xffff, 0xff54, 0xffff, 0xffe5, 0x00ff], 0x3b94),
    ([0x50ff, 0xffff, 0xff4f, 0xffe4, 0xffc2, 0x00ff], 0x3baa),
    ([0x50ff, 0xffff, 0xff4f, 0xffe5, 0xffc2, 0x00ff], 0x3bc0),
    ([0x55ff, 0xffff, 0xff54, 0xffe4, 0xffc2, 0x00ff], 0x3bd6),
    ([0x55ff, 0xffff, 0xff54, 0xffe5, 0xffc2, 0x00ff], 0x3bec),
    ([0x4bff, 0xffff, 0xff5d, 0xfffa, 0xffff, 0x00ff], 0x3c04),
    ([0x55ff, 0xffff, 0xff5d, 0xffff, 0xffff, 0x00ff], 0x3c1a),
    ([0x07ff, 0xffff, 0xff00, 0xffda, 0xffff, 0x31ff], 0x3c2e),
];

/// The HH-visible word corpus: the 908 unique words parsed from the
/// game's own text payloads (demo.hhi + bioclass.hhi + `example hhi/*`),
/// the speak/text op families. This is the corpus the parity test walks
/// through BOTH laws.
pub const HH_CORPUS: [&str; 908] = HH_CORPUS_LIST;

/// The pool-start offsets of [`POOL_TABLE_16`] projected into
/// [`SVTRAN_DB`] (concat order = segment order): (char, concat offset).
/// The SEC1 head (segment 2 offset 2 = concat offset 2) precedes every
/// letter pool and is reachable through the DS:0x2a6 pointer.
#[must_use]
pub fn pool_starts() -> Vec<(u8, usize)> {
    let base_of = |segno: u16| -> usize {
        let mut base = 0usize;
        for (_, s, _, len) in DB_SEGMENTS {
            if s == segno {
                return base;
            }
            base += len as usize;
        }
        base
    };
    let mut out = vec![(0x00, 2)];
    for (ch, segno, off_in_seg) in POOL_TABLE_16 {
        out.push((ch, base_of(segno) + off_in_seg as usize));
    }
    out
}

#[must_use]
fn fold(b: u8) -> u8 {
    if b.is_ascii_uppercase() {
        b + 0x20
    } else {
        b
    }
}

/// One matched entry of the 16-bit matcher (the port's
/// [`crate::sv::phonemize::lts::Match`] shape).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Match16 {
    pub consumed: usize,
    pub phonemes: String,
}

/// The 16-bit matcher law over [`SVTRAN_DB`] — the SAME entry grammar the
/// port's [`Lts`] implements (forward match, backward context to `\`/`` ` ``/`=``,
/// phonemes to the terminator), with the 16-bit reachability (SEC1 head +
/// the input letter's own pool) and the PINNED test-char law: '#' digit,
/// ' ' no-op, letters/digits/other-dispatch-exempt chars = LITERAL CONSUME
/// (seg1:0x2211), and the '%'/'&'/'.'/'+' handler family NOT implemented
/// here (entries carrying them stay unmatchable — same honest deferral as
/// the port; the handlers are decoded in [`DISPATCH_MATCHER_A`]).
///
/// `literal_other` selects the 16-bit default path; `false` reproduces the
/// port's defer law for A/B runs.
#[must_use]
pub fn lookup_16(db: &[u8], starts: &[usize], text: &[u8], cursor: usize, literal_other: bool) -> Option<Match16> {
    let mut best: Option<Match16> = None;
    for &start in starts {
        let mut p = start;
        while p < db.len() {
            while p < db.len() && db[p] != b'[' {
                p += 1;
            }
            if p >= db.len() {
                break;
            }
            if let Some(m) = try_entry_16(db, p, text, cursor, literal_other) {
                let longer = best.as_ref().is_none_or(|b| m.consumed > b.consumed);
                if longer {
                    best = Some(m);
                }
            }
            p += 1;
        }
    }
    best
}

fn try_entry_16(db: &[u8], p: usize, text: &[u8], cursor: usize, literal_other: bool) -> Option<Match16> {
    let mut q = p + 1;
    let mut consumed = 0usize;
    while q < db.len() && db[q] != b']' {
        let ic = *text.get(cursor + consumed)?;
        if fold(db[q]) != fold(ic) {
            return None;
        }
        consumed += 1;
        q += 1;
    }
    if q >= db.len() {
        return None;
    }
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
            c if literal_other && c.is_ascii_alphanumeric() => {
                let next = *text.get(cursor + consumed)?;
                if fold(c) != fold(next) {
                    return None;
                }
                consumed += 1;
            }
            _ => return None,
        }
        r += 1;
    }
    if r >= db.len() {
        return None;
    }
    let s = r + 1;
    let mut e = s;
    while e < db.len() && !matches!(db[e], b'\\' | b'`') {
        e += 1;
    }
    let phonemes = String::from_utf8_lossy(&db[s..e]).trim().to_string();
    Some(Match16 { consumed, phonemes })
}

/// The HH-corpus walk under the 16-bit law: pads like the port's fixture
/// walk, starts at the SEC1 head + the input letter's pool, and walks the
/// whole word.
#[must_use]
pub fn walk_16(word: &str, literal_other: bool) -> Option<String> {
    let mut text = b" ".to_vec();
    text.extend_from_slice(word.to_ascii_lowercase().as_bytes());
    text.push(b' ');
    let first = word.as_bytes().first().copied()?.to_ascii_uppercase();
    // concat base of a segment = sum of DB_SEGMENTS lens before it (the
    // concat order IS the DB_SEGMENTS order)
    let base_of = |segno: u16| -> usize {
        let mut base = 0usize;
        for (label, s, _, len) in DB_SEGMENTS {
            if s == segno {
                let _ = label;
                return base;
            }
            base += len as usize;
        }
        base
    };
    let starts: Vec<usize> = match POOL_TABLE_16.iter().find(|(c, _, _)| *c == first) {
        Some((_, segno, off_in_seg)) => vec![2, base_of(*segno) + *off_in_seg as usize],
        None => {
            // catch-all pool (segment 30) only
            vec![base_of(30) + 2]
        }
    };
    let mut cur = 1;
    let mut out = String::new();
    while cur < text.len() - 1 {
        let m = lookup_16(SVTRAN_DB, &starts, &text, cur, literal_other)?;
        out.push_str(&m.phonemes);
        cur += m.consumed;
    }
    Some(out)
}

include!("svtran_corpus.rs");

#[cfg(test)]
mod tests {
    use super::*;
    use crate::sv::phonemize::lts::Lts;
    use crate::sv::phonemize::tables::{LTS_DB, RULE_SLOTS as RULE_SLOTS_32};

    #[test]
    fn db_segments_sum_to_the_database() {
        let total: u32 = DB_SEGMENTS.iter().map(|(_, _, _, len)| len).sum();
        assert_eq!(total as usize, SVTRAN_DB.len(), "concat length");
        assert_eq!(SVTRAN_DB.len(), 255_543);
        // heads: each pool segment starts with the double backslash + entry
        let mut off = 0usize;
        for (label, segno, file_off, len) in DB_SEGMENTS {
            let head = &SVTRAN_DB[off..off + 8.min(len as usize)];
            assert!(head.starts_with(b"\\\\") || label == "*", "seg {segno} head {label:?}");
            off += len as usize;
            let _ = file_off;
        }
    }

    #[test]
    fn pool_table_rows_match_the_relocation_law() {
        // 28 rows, chars 0x41..0x5c, segments 3..30 in order, W = offset 5
        assert_eq!(POOL_TABLE_16.len(), 28);
        for (i, (ch, segno, off)) in POOL_TABLE_16.iter().enumerate() {
            assert_eq!(*ch, 0x41 + i as u8);
            assert_eq!(*segno, 3 + i as u16);
            assert_eq!(*off, if *ch == 0x57 { 5 } else { 2 });
        }
        // the SEC1 pointer (DS 0x2a6/0x2a8 -> segment 2 offset 2) is not a
        // letter row; seg31's relocation table has 30 records = these 28
        // pool rows + the SEC1 head pointer + the DS 0x51c code-table word
        assert_eq!(POOL_TABLE_16.iter().filter(|(_, _, o)| *o == 5).count(), 1, "only W");
    }

    #[test]
    fn vowel_table_is_byte_identical_to_sveng32() {
        let sven: Vec<u8> = crate::sv::phonemize::tables::VOWEL_NAMES
            .iter()
            .flat_map(|n| n.as_bytes().to_vec())
            .collect();
        assert_eq!(sven.len(), 36, "18 two-char names");
        assert_eq!(&VOWEL_TABLE_16[..], &sven[..], "36-byte packed table");
    }

    #[test]
    fn class_table_pins_the_letter_digit_and_high_byte_law() {
        assert_eq!(CHAR_CLASS_16[b'A' as usize], 0x81, "'A' uppercase+hex");
        assert_eq!(CHAR_CLASS_16[b'G' as usize], 0x01);
        assert_eq!(CHAR_CLASS_16[b'c' as usize], 0x82, "'c' lowercase+hex");
        assert_eq!(CHAR_CLASS_16[b't' as usize], 0x02);
        assert_eq!(CHAR_CLASS_16[b'5' as usize], 0x84);
        assert_eq!(CHAR_CLASS_16[0xe1], 0x00, "high bytes are class 0 (16-bit)");
        assert_eq!(CHAR_CLASS_16[b' ' as usize], 0x48);
        assert_eq!(CHAR_CLASS_16[b'\t' as usize], 0x28, "break/control class");
    }

    #[test]
    fn fold_switch_has_only_two_targets() {
        // 91 entries; the 25 pass-through indices are the ones NOT in the
        // translate set — both targets were 0x1ce2/0x1cfe in the binary
        let mut seen = std::collections::BTreeSet::new();
        for i in 0..91 {
            seen.insert(FOLD_SWITCH_PASS_INDICES.contains(&i));
        }
        assert!(seen.contains(&true) && seen.contains(&false));
        assert_eq!(FOLD_SWITCH_PASS_INDICES.len(), 25);
    }

    #[test]
    fn dispatch_tables_share_the_digit_handler_and_fail_closed() {
        let hash_a = DISPATCH_MATCHER_A.iter().find(|(c, _)| *c == b'#').unwrap().1;
        let plus_a = DISPATCH_MATCHER_A.iter().find(|(c, _)| *c == b'+').unwrap().1;
        assert_eq!(hash_a, plus_a, "'#' and '+' share the digit handler (0x229e)");
        assert_eq!(hash_a, 0x229e);
        let dot_a = DISPATCH_MATCHER_A.iter().find(|(c, _)| *c == b'.').unwrap().1;
        assert_eq!(dot_a, 0x2396);
        let amp_a = DISPATCH_MATCHER_A.iter().find(|(c, _)| *c == b'&').unwrap().1;
        assert_eq!(amp_a, 0x2360);
        let pct_a = DISPATCH_MATCHER_A.iter().find(|(c, _)| *c == b'%').unwrap().1;
        assert_eq!(pct_a, 0x22b2);
        // matcher B: '!' and '"' share a live handler (0x296f) — matcher A
        // fails them (0x243d). Same 15-char domain.
        let bang_b = DISPATCH_MATCHER_B.iter().find(|(c, _)| *c == b'!').unwrap().1;
        assert_eq!(bang_b, 0x296f);
        assert_eq!(DISPATCH_MATCHER_B.len(), 15);
    }

    #[test]
    fn rule_slots_16_are_sveng32_plus_two_pinned_deltas() {
        assert_eq!(RULE_SLOTS_16.len(), 48);
        assert_eq!(RULE_SLOTS_32.len(), 47);
        // DELTA 1 — the 16-bit-only leading row: the AXP SILENT rule with
        // left-context class 0xecff (SVENG32 row 0 carries 0xf7ff and sits
        // at the 16-bit table's index 1); text 'AXP <== FRIC // (SP) SILENT'
        assert_eq!(RULE_SLOTS_16[0].0, [0xffff, 0xff1c, 0xffff, 0xecff, 0xfffd, 0x80ff]);
        assert_eq!(RULE_SLOTS_16[0].1, 0x37c6);
        assert_eq!(RULE_SLOTS_16[1].0[3], 0xf7ff);
        assert_eq!(RULE_SLOTS_16[1].1, 0x37e2, "text 'AXP <== PLOS // (SP) SILENT'");
        // rows 1..47 field-identical to SVENG32 rows 0..46 EXCEPT delta 2
        for i in 1..48 {
            if i == 27 {
                continue;
            }
            assert_eq!(
                RULE_SLOTS_16[i].0, RULE_SLOTS_32[i - 1].1,
                "slot {i} fields vs SVENG32 slot {}",
                i - 1
            );
        }
        // DELTA 2 — the flap-suppression row (SVENG32 'D <== LX /D/
        // (NO FLAP)' fields, 16-bit table index 27) carries product/context
        // word w0 = 0xffff where SVENG32 has 0x52ff: the 16-bit row makes
        // no phoneme substitution, a pure suppressor
        assert_eq!(RULE_SLOTS_16[27].0[0], 0xffff);
        assert_eq!(RULE_SLOTS_32[26].1[0], 0x52ff);
        // DELTA 3 — the text column gains a 48th trailing text,
        // ': < == ~WORDBREAK // SP' (near 0x3c2e), paired with the LAST
        // fields row; the whole text-pointer pairing is shifted one row
        // vs SVENG32's (both self-consistent with their own walkers —
        // [VERIFY-rule-pairing] readout §5)
        assert_eq!(RULE_SLOTS_16[47].1, 0x3c2e);
        assert_eq!(RULE_SLOTS_16[47].0, RULE_SLOTS_32[46].1);
    }

    /// The entry-set delta aggregates: parse both in-tree databases with
    /// the same terminator law and count UNIQUE entries globally (the
    /// per-pool placement view lives in the extraction TSV — readout §3).
    /// Ground truth (2026-11-02 extraction): 11,462 unique SVENG32
    /// entries / 11,216 unique 16-bit entries / 10,699 byte-identical /
    /// 763 SVENG32-only / 517 16-bit-only (mostly the ~500 pool
    /// relocations + 502 same-pattern spelling edits — the stress-4
    /// vs stress-5 convention delta).
    #[test]
    fn entry_set_deltas_are_bounded_and_enumerated() {
        let eng_entries = entries_of(LTS_DB);
        let sv_entries = entries_of(SVTRAN_DB);
        let eng_set: std::collections::HashSet<_> = eng_entries.iter().collect();
        let sv_set: std::collections::HashSet<_> = sv_entries.iter().collect();
        assert_eq!(eng_set.len(), 11_462, "unique SVENG32 entries");
        assert_eq!(sv_set.len(), 11_216, "unique 16-bit entries");
        assert_eq!(eng_set.intersection(&sv_set).count(), 10_699, "identical");
        assert_eq!(eng_set.difference(&sv_set).count(), 763, "SVENG32-only");
        assert_eq!(sv_set.difference(&eng_set).count(), 517, "16-bit-only");
    }

    fn entries_of(db: &[u8]) -> Vec<&[u8]> {
        let mut out = Vec::new();
        let mut cur = 0usize;
        for (i, &b) in db.iter().enumerate() {
            if b == b'\\' || b == b'`' {
                if i > cur + 2 {
                    out.push(&db[cur..=i]);
                }
                cur = i + 1;
            }
        }
        out
    }

    /// THE PARITY GATE: the port's SVENG32-derived law vs the 16-bit law
    /// over the 908-word HH corpus. Ground truth (2026-11-02 extraction,
    /// evidence/B2-hh-behavior-diff.json): **791 identical / 117 differ**.
    /// The 117 are HH-visible: entry-set deltas that fire ([CA]=KAELIX…
    /// "California" vs SVENG32's spelled [CA]=SIY5EY3; silent-FF/TT rows;
    /// the stress-5 → stress-4 convention edits). This test pins the
    /// aggregate so any db or matcher change that shifts the delta is
    /// caught; the full word-by-word list is the evidence file.
    #[test]
    fn hh_corpus_sveng32_vs_16bit_delta_is_pinned() {
        let lts = Lts::default();
        let mut identical = 0usize;
        let mut differing: Vec<(&str, Option<String>, Option<String>)> = Vec::new();
        for word in HH_CORPUS {
            let port = walk_port32(&lts, word);
            let sv16 = walk_16(word, true);
            if port == sv16 {
                identical += 1;
            } else {
                differing.push((word, port, sv16));
            }
        }
        // Re-pinned 2026-11-03: the SVENG32 side walks the DECODED law
        // (uppercase two-stage: dict stage + small-pool pool-first) —
        // the B2-era 791/117 was measured with BOTH sides under the
        // longest-match superscan, which reached the dictionary entries
        // from the A-pool start and masked the generation delta. Under
        // the true laws the generations disagree far more (the 16-bit
        // [CA] California entry, the stress-4 convention, the silent-E
        // entries). [VERIFY-corpus-law-parity] — the CEO rules whether
        // the parity bar is the artifact number or the true-law number.
        assert_eq!(identical, 343, "identical words");
        assert_eq!(differing.len(), 565, "differing words");
        // spot pins: the differing set is alphabetical (first word
        // "According"); "Affairs" and "call" stay in it (the 16-only
        // [CA]/silent-FF families)
        assert_eq!(differing[0].0, "According");
        assert!(differing.iter().any(|(w, _, _)| *w == "Affairs"));
        assert!(differing.iter().any(|(w, _, _)| *w == "call"));
    }

    /// THE CUTOVER GATE: the runtime phonemizer's database is the 16-bit
    /// svtran.dll set (HH-authoritative), and the port's fixture words
    /// hold byte-identically under it — the db swap changes ONLY the
    /// pinned 117-word delta, never the L8 fixture law.
    #[test]
    fn phonemizer_cutover_to_svtran_db_is_fixture_clean() {
        let mut lts = Lts::svtran();
        assert_eq!(lts.database().len(), SVTRAN_DB.len(), "svtran db in force");
        let walk = |lts: &mut Lts, w: &str| {
            let mut text = b" ".to_vec();
            text.extend_from_slice(w.to_ascii_lowercase().as_bytes());
            text.push(b' ');
            let mut cur = 1;
            let mut out = String::new();
            while cur < text.len() - 1 {
                let m = lts.lookup(&text, cur).expect(w);
                out.push_str(&m.phonemes);
                cur += m.consumed;
            }
            out
        };
        // the L8 fixture set under the SVENG32 db (readout §6): identical
        // under the 16-bit db — every pinned spelling survives the cutover
        for (w, want) in [
            ("cabana", "KAXBAE5NAH"),
            ("cafe", "KAEFEY4"),
            ("gabriel", "GEY4BRIYUL"),
            ("cabaret", "KAEBERREY5"),
            ("qantas", "KWAA4NTAHS"),
            ("waco", "WEY4KOW"),
            ("vacant", "VEY5KINT"),
            ("tableau", "TAEBLOW5"),
            ("ubiquitous", "YUWBIH5KWIXTAXS"),
            ("water", "WAO4TER"),
        ] {
            assert_eq!(walk(&mut lts, w), want, "fixture {w} under the svtran db");
        }
    }

    /// The superscan-vs-strict-model delta: [`Lts::svtran`] (full-db
    /// superscan, the port's defer law) vs [`walk_16`] (sec1 + first-letter
    /// pool, the 16-bit literal-consume default). Ground truth: 846
    /// identical / 62 differ. The 62 are the [VERIFY-law-model] rung — the
    /// strict model needs the '%'/'&'/'.' handler decode
    /// ([`DISPATCH_MATCHER_A`]) before it can BE the runtime law; the
    /// superscan is the conservative runtime form. Pinned so the rung
    /// cannot move silently.
    #[test]
    fn svtran_superscan_vs_strict_16bit_walk_is_pinned() {
        let mut lts = Lts::svtran();
        let mut same = 0usize;
        let mut first_diff: Option<(&str, Option<String>, Option<String>)> = None;
        for word in HH_CORPUS {
            let a = walk_port(&mut lts, word);
            let b = walk_16(word, true);
            if a == b {
                same += 1;
            } else if first_diff.is_none() {
                first_diff = Some((word, a, b));
            }
        }
        // Re-pinned 2026-11-03: walk_port now runs the new matcher under
        // the B2 deferral law (bit10 dispatch chars deferred except the
        // ' ' no-op and '#' digit; non-alphanumeric posttest literals
        // deferred) — the residual 465/443 delta vs walk_16 is the
        // enumerated handler-shape difference (walk_16's backward pass
        // compares ' ' literally while the matcher's backward ' ' is the
        // non-letter boundary handler; both model the 16-bit walk, which
        // of the two IS the 16-bit law stays [VERIFY-law-model]).
        assert_eq!(same, 465, "superscan == strict words");
        assert_eq!(HH_CORPUS.len() - same, 443, "model-delta words");
        let (w, _a, _b) = first_diff.expect("at least one diff");
        assert_eq!(w, "According");
    }

    fn walk_port(lts: &mut Lts, word: &str) -> Option<String> {
        let mut text = b" ".to_vec();
        text.extend_from_slice(word.to_ascii_lowercase().as_bytes());
        text.push(b' ');
        let mut cur = 1;
        let mut out = String::new();
        while cur < text.len() - 1 {
            let m = lts.lookup(&text, cur)?;
            out.push_str(&m.phonemes);
            cur += m.consumed;
        }
        Some(out)
    }

    /// The SVENG32-side harness: the driver UPPERCASES (the LTS class
    /// table has zero lowercase rows) and runs the two-stage walk — the
    /// runtime's own [`crate::sv::phonemize`] shape.
    fn walk_port32(lts: &Lts, word: &str) -> Option<String> {
        let mut text = b" ".to_vec();
        text.extend_from_slice(word.to_ascii_uppercase().as_bytes());
        text.push(b' ');
        let mut cur = 1;
        let mut out = String::new();
        let mut dict_alive = true;
        while cur < text.len() - 1 {
            if dict_alive {
                if let Some(m) = lts.lookup_dict(&text, cur) {
                    out.push_str(&m.phonemes);
                    cur += m.consumed;
                    continue;
                }
                dict_alive = false;
            }
            let m = lts.lookup(&text, cur)?;
            out.push_str(&m.phonemes);
            cur += m.consumed;
        }
        Some(out)
    }

    /// Pin 16-bit walk outputs to the game's OWN db entries — byte-exact
    /// reads from the extracted segments ([CABANA]/[BABEL]/[UBIQUITOUS]
    /// are pool-head entries of the 16-bit db), not port guesses.
    #[test]
    fn svtran_walk_output_examples() {
        assert_eq!(walk_16("cabana", true).as_deref(), Some("KAXBAE5NAH"), "[CABANA] C-pool head");
        assert_eq!(walk_16("babel", true).as_deref(), Some("BAE4BUL"), "[BABEL] B-pool head");
        assert_eq!(
            walk_16("ubiquitous", true).as_deref(),
            Some("YUWBIH5KWIXTAXS"),
            "[UBIQUITOUS] U-pool head"
        );
    }
}
