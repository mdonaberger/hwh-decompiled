//! L8 extracted phonemizer tables — BYTE-EXACT facts from SVENG32.DLL
//! (SHA-256 f151731be026f794394bb017df4f51666edf267a6db626a78d0a60d8d67159e3).
//!
//! Every value cites its file offset. Regenerate with
//! `/tmp/slow-sv/l8_extract.py`. Clean-room basis: PROVENANCE.md — tables are
//! re-derived facts, no SoftVoice code is copied.

/// The letter-to-sound / exception-lexicon database: the ASCII run at
/// SVENG32 .text+0x8dd8..0x48a40 (VA 0x1c209dd8..0x1c249a40, 261,225 bytes,
/// printable ASCII + cp1252 currency/symbol entries (± ¢ £ ° ¼ …) —
/// embedded data, never executed). Entry grammar
/// (decoded from the matcher .text+0x6870 and its handler table 0x1c206fcc):
/// `[PATTERN]=PHONEMES\\` — bracketed pattern, `=` phoneme spelling,
/// backslash terminator; a backquote (0x60) terminator also occurs. The
/// pattern may carry backward context stored BEFORE the `[` (matched
/// right-to-left against the input left of the cursor — e.g. the default
/// pool's `C['S] =S` = "C's" -> S) and post-`]` test chars
/// (`#` digit, `+`, `%`, `&`, `.`, `:`, `<`, `>`, `?`, `@` — handler cases
/// 0..12 in the dispatch table at 0x1c206fcc, selectors 0x1c207004).
pub const LTS_DB: &[u8] = include_bytes!("lts_db.txt");

/// Pair-list row: the trigger char and its `(key, code)` pairs.
pub type CharmapRow = (&'static [u8], &'static [(u8, u16)]);

/// The BUILDER CHAR MAP — the spelling→record-code law the SVctl32 ring
/// builder runs every LTS/dictionary spelling through (SVctl32 .data
/// 0x1c015ac8, file 0x13ec8: a 59-row pointer table, one pair list per
/// char 0x20..0x5a; lists decoded 20261104 from the pristine DLL).
///
/// Each list = `(key, code)` u8 pairs walked IN ORDER: a `key != 0` pair
/// whose key equals the NEXT spelling char consumes TWO chars and emits
/// `code` (the digraph law: `D`+`H` → DH 0x48, `K`+`W` — absent, `A`+`X`
/// → AX 0x17, `/`+`H` → /H 0x4b); the `key == 0` pair is the
/// char-ALONE default (`D` → D 0x4e, `K` → K 0x54), and default `0xff`
/// = the SKIP code (no record: bare `X`, bare `/`, bare `H`).
///
/// The digraph rows are what the 1998 spelling inventory rides on:
/// CH DH SH TH WH ZH (the digraph consonants — "[THE]=DHAX" is DH, not
/// D+/H), NX LX RX QX DX QX, the syllabics IL UL IM IN UM UN, all
/// digraph vowels (AE AH AO AW AX AY EH ER EY IH IY OH OY OW UH AA),
/// `R~` (0x6c), and the punctuation/marker codes (space 0, '.' 1,
/// '?' 2, ',' 3, '-' 4, '(' 5, ')' 6, ':' 7, digits → 0x5e..0x67, the
/// quote folds 0x68/0x69, '*' 0x6a, '@'+'w' 0x6b). Six pair codes
/// (0x72/0x73 from the C row, 0x6e..0x71 from the I/E/O rows) point
/// past the 110-row T4 table; the db sweep (11,023 payloads) shows NO
/// spelling reaches them — the parser refuses them honestly if one
/// ever does.
pub static CHARMAP: &[CharmapRow] = &[
    (b" ", &[(0, 0x00)]),
    (b"!", &[(0, 0xff)]),
    (b"\"", &[(0, 0x69)]),
    (b"#", &[(0, 0xff)]),
    (b"$", &[(0, 0xff)]),
    (b"%", &[(0, 0xff)]),
    (b"&", &[(0, 0xff)]),
    (b"'", &[(0, 0x68)]),
    (b"(", &[(0, 0x05)]),
    (b")", &[(0, 0x06)]),
    (b"*", &[(0, 0x6a)]),
    (b"+", &[(0, 0xff)]),
    (b",", &[(0, 0x03)]),
    (b"-", &[(0, 0x04)]),
    (b".", &[(0, 0x01)]),
    (b"/", &[(b'H', 0x4b), (b'C', 0x5d), (0, 0xff)]),
    (b"0", &[(0, 0x5e)]),
    (b"1", &[(0, 0x5f)]),
    (b"2", &[(0, 0x60)]),
    (b"3", &[(0, 0x61)]),
    (b"4", &[(0, 0x62)]),
    (b"5", &[(0, 0x63)]),
    (b"6", &[(0, 0x64)]),
    (b"7", &[(0, 0x65)]),
    (b"8", &[(0, 0x66)]),
    (b"9", &[(0, 0x67)]),
    (b":", &[(0, 0x07)]),
    (b";", &[(0, 0xff)]),
    (b"<", &[(0, 0xff)]),
    (b"=", &[(0, 0xff)]),
    (b">", &[(0, 0xff)]),
    (b"?", &[(0, 0x02)]),
    (b"@", &[(b'w', 0x6b), (0, 0xff)]),
    (
        b"A",
        &[(b'A', 0x11), (b'E', 0x0f), (b'H', 0x12), (b'O', 0x13), (b'W', 0x25), (b'X', 0x17), (b'Y', 0x21), (0, 0xff)],
    ),
    (b"B", &[(0, 0x4d)]),
    (b"C", &[(b'H', 0x49), (b'X', 0x73), (0, 0x72)]),
    (b"D", &[(b'H', 0x48), (b'X', 0x3f), (0, 0x4e)]),
    (b"E", &[(b'H', 0x0d), (b'Y', 0x1f), (b'R', 0x19), (b'W', 0x6f), (b'O', 0x70), (0, 0xff)]),
    (b"F", &[(0, 0x43)]),
    (b"G", &[(0, 0x4f)]),
    (b"H", &[(b'H', 0x4b), (0, 0xff)]),
    (b"I", &[(b'X', 0x18), (b'H', 0x0b), (b'M', 0x5a), (b'N', 0x5b), (b'L', 0x59), (b'Y', 0x09), (b'W', 0x6e), (0, 0xff)]),
    (b"J", &[(0, 0x4a)]),
    (b"K", &[(0, 0x54)]),
    (b"L", &[(b'X', 0x1e), (0, 0x37)]),
    (b"M", &[(0, 0x3c)]),
    (b"N", &[(b'X', 0x3e), (0, 0x3d)]),
    (b"O", &[(b'W', 0x27), (b'H', 0x5c), (b'Y', 0x23), (b'E', 0x71), (0, 0xff)]),
    (b"P", &[(0, 0x51)]),
    (b"Q", &[(b'X', 0x1b), (0, 0x40)]),
    (b"R", &[(b'X', 0x1d), (b'~', 0x6c), (0, 0x36)]),
    (b"S", &[(b'H', 0x42), (0, 0x41)]),
    (b"T", &[(b'H', 0x44), (0, 0x52)]),
    (b"U", &[(b'H', 0x15), (b'W', 0x29), (b'N', 0x58), (b'M', 0x57), (b'L', 0x56), (0, 0xff)]),
    (b"V", &[(0, 0x47)]),
    (b"W", &[(b'H', 0x35), (0, 0x38)]),
    (b"X", &[(0, 0xff)]),
    (b"Y", &[(0, 0x39)]),
    (b"Z", &[(b'H', 0x46), (0, 0x45)]),
];

/// Pool-start offsets into [`LTS_DB`] per char, from the 256-entry pointer
/// table at .data+0x1744 (VA 0x1c24d744, dword per char, indexed by the RAW
/// char code: entry for `ch` lives at table + ch*4). Value = VA - 0x1c209dd8.
/// Absent chars hold non-pool values (code or garbage) and are omitted.
/// The engine scans forward from this offset for the next `[` (0x5b).
pub const POOL_START: &[(u8, u32)] = &[
    (0x41, 0x00000002), // 'A' <- VA 0x1c209dda
    (0x42, 0x00000363), // 'B' <- VA 0x1c20a13b
    (0x43, 0x00000469), // 'C' <- VA 0x1c20a241
    (0x44, 0x0000065f), // 'D' <- VA 0x1c20a437
    (0x45, 0x000007f3), // 'E' <- VA 0x1c20a5cb
    (0x46, 0x00000aa0), // 'F' <- VA 0x1c20a878
    (0x47, 0x00000b6d), // 'G' <- VA 0x1c20a945
    (0x48, 0x00000c28), // 'H' <- VA 0x1c20aa00
    (0x49, 0x00000db2), // 'I' <- VA 0x1c20ab8a
    (0x4a, 0x00001143), // 'J' <- VA 0x1c20af1b
    (0x4b, 0x0000116c), // 'K' <- VA 0x1c20af44
    (0x4c, 0x0000119a), // 'L' <- VA 0x1c20af72
    (0x4d, 0x0000126a), // 'M' <- VA 0x1c20b042
    (0x4e, 0x000013cc), // 'N' <- VA 0x1c20b1a4
    (0x4f, 0x000014ac), // 'O' <- VA 0x1c20b284
    (0x50, 0x0000186f), // 'P' <- VA 0x1c20b647
    (0x51, 0x00001976), // 'Q' <- VA 0x1c20b74e
    (0x52, 0x000019c3), // 'R' <- VA 0x1c20b79b
    (0x53, 0x00001a2a), // 'S' <- VA 0x1c20b802
    (0x54, 0x00001c94), // 'T' <- VA 0x1c20ba6c
    (0x55, 0x00001fa3), // 'U' <- VA 0x1c20bd7b
    (0x56, 0x00002102), // 'V' <- VA 0x1c20beda
    (0x57, 0x00002144), // 'W' <- VA 0x1c20bf1c
    (0x58, 0x0000238f), // 'X' <- VA 0x1c20c167
    (0x59, 0x000023d3), // 'Y' <- VA 0x1c20c1ab
    (0x5a, 0x0000248d), // 'Z' <- VA 0x1c20c265
    (0x5b, 0x000024a7), // '[' <- VA 0x1c20c27f
    (0x5c, 0x000025bc), // '\\' <- VA 0x1c20c394
    (0x5f, 0x00002a26), // '_' <- VA 0x1c20c7fe
    (0x60, 0x0000905d), // '`' <- VA 0x1c212e35
    (0x61, 0x0000bfa1), // 'a' <- VA 0x1c215d79
    (0x62, 0x000129aa), // 'b' <- VA 0x1c21c782
    (0x63, 0x000161d1), // 'c' <- VA 0x1c21ffa9
    (0x64, 0x00018fd9), // 'd' <- VA 0x1c222db1
    (0x65, 0x0001a775), // 'e' <- VA 0x1c22454d
    (0x66, 0x0001bcad), // 'f' <- VA 0x1c225a85
    (0x67, 0x0001dccf), // 'g' <- VA 0x1c227aa7
    (0x68, 0x00020e1f), // 'h' <- VA 0x1c22abf7
    (0x69, 0x000213d4), // 'i' <- VA 0x1c22b1ac
    (0x6a, 0x0002192f), // 'j' <- VA 0x1c22b707
    (0x6b, 0x00022d3e), // 'k' <- VA 0x1c22cb16
    (0x6c, 0x0002609f), // 'l' <- VA 0x1c22fe77
    (0x6d, 0x0002753e), // 'm' <- VA 0x1c231316
    (0x6e, 0x00028c38), // 'n' <- VA 0x1c232a10
    (0x6f, 0x0002e920), // 'o' <- VA 0x1c2386f8
    (0x70, 0x0002ef38), // 'p' <- VA 0x1c238d10
    (0x71, 0x000323d8), // 'q' <- VA 0x1c23c1b0
    (0x72, 0x00038a7f), // 'r' <- VA 0x1c242857
    (0x73, 0x0003b5fa), // 's' <- VA 0x1c2453d2
    (0x74, 0x0003c643), // 't' <- VA 0x1c24641b
    (0x75, 0x0003dd99), // 'u' <- VA 0x1c247b71
    (0x76, 0x0003f341), // 'v' <- VA 0x1c249119
    (0x77, 0x0003f452), // 'w' <- VA 0x1c24922a
    (0x78, 0x0003f833), // 'x' <- VA 0x1c24960b
    (0x79, 0x0003fa81), // 'y' <- VA 0x1c249859
    (0x7a, 0x0003fc66), // 'z' <- VA 0x1c249a3e
];

/// The vowel phoneme-name table at .data+0x1930 (VA 0x1c24d930): 15 packed
/// 2-char names + OH IX AX (36 bytes), followed directly by the
/// lexicon string "PERSEH5NT ". This is the table the phoneme-name validator
/// (stage .text+0x7760) checks 2-char windows against — count 16 or 18
/// entries depending on ctx flags bit 1 (.text+0x7794..0x77a3); all 19 are
/// listed here in table order = phoneme code order.
pub const VOWEL_NAMES: [&str; 18] = [
    "IY", "IH", "EH", "AE", "AA", "AO", "UH", "AH", "ER", "EY", "AY", "OY", "AW", "OW", "UW", "OH", "IX", "AX",
];

/// The compiled rule-slot table (SVENG32 .data+0xd28 VA 0x1c24cd28; 47 slots
/// anchored at +0xc, stride 0x10: dword text-ptr + 6 u16 fields). This is
/// SVENG32's own compilation of the 45 allophone rules + 2 orphan texts —
/// the runtime grammar law. Field meanings below are decoded by
/// text<->bytes correspondence (see rules.rs tests; residual unknowns are
/// [VERIFY] in the L8 readout):
/// - w0: 0xff-extended product/context enum (product phoneme codes 0x17 AX,
///   0x18 IX, 0x3c M, 0x3d N, 0x40 IY-adjacent class, 0x4b, 0x50 T?, 0x55 K?,
///   0x58 UN, 0x5d C ...)
/// - w1..w4: context/center/left/right codes (0xffff = wildcard; classes
///   appear as 0xff-prefixed bytes: FRIC 0xf7ff, PLOS 0xf8ff, PLOSA 0xf9ff)
/// - w5: condition flags (0x00ff plain, 0x40ff family for ~STRESS rows,
///   0x80ff for the (SP) SILENT family)
pub const RULE_SLOTS: &[(u32, [u16; 6])] = &[
    (0x1c24cd08, [0xffff, 0xff1c, 0xffff, 0xf7ff, 0xfffd, 0x80ff]), // 'AXP <== FRIC // (SP) SILENT'
    (0x1c24ccec, [0xffff, 0xff1c, 0xffff, 0xf8ff, 0xfffd, 0x80ff]), // 'AXP <== PLOS // (SP) SILENT'
    (0x1c24cccc, [0x40ff, 0x3dff, 0x5852, 0xffff, 0xffff, 0x00ff]), // 'AXP <== PLOSA // (SP) SILENT'
    (0x1c24ccbc, [0x53ff, 0xffff, 0x5852, 0xfffc, 0xffff, 0x00ff]), // 'Q <== N /T/ UN'
    (0x1c24cca8, [0x53ff, 0xffff, 0x3d52, 0xfffc, 0xffff, 0x00ff]), // 'TQ <== VOWEL /T/ UN'
    (0x1c24cc94, [0x58ff, 0x40ff, 0xff58, 0xffff, 0xffff, 0x00ff]), // 'TQ <== VOWEL /T/ N'
    (0x1c24cc84, [0x58ff, 0x53ff, 0xff58, 0xffff, 0xffff, 0x00ff]), // 'UN <== Q /UN/'
    (0x1c24cc74, [0x17ff, 0xff3d, 0xff58, 0xffff, 0xffff, 0x00ff]), // 'UN <== TQ /UN/'
    (0x1c24cc64, [0x17ff, 0xff3c, 0xff57, 0xffff, 0xffff, 0x00ff]), // 'AX,N <== /UN/'
    (0x1c24cc54, [0x18ff, 0xff3c, 0xff5a, 0xffff, 0xffff, 0x40ff]), // 'AX,M <== /UM/'
    (0x1c24cc44, [0x18ff, 0xff3d, 0xff5b, 0xffff, 0xffff, 0x40ff]), // 'IX,M <== /IM/'
    (0x1c24cc34, [0x18ff, 0x2137, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'IX,N <== /IN/'
    (0x1c24cc24, [0x18ff, 0x1f37, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'IX,L <== AY /L/'
    (0x1c24cc14, [0x18ff, 0x2337, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'IX,L <== EY /L/'
    (0x1c24cc04, [0x18ff, 0x2737, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'IX,L <== OY /L/'
    (0x1c24cbf4, [0x18ff, 0x2937, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'IX,L <== OW /L/'
    (0x1c24cbe4, [0x17ff, 0xff37, 0xff56, 0xfffc, 0xffff, 0x40ff]), // 'IX,L <== UW /L/'
    (0x1c24cbd0, [0x17ff, 0xff37, 0xff56, 0xffee, 0xffff, 0x40ff]), // 'AX,L <== VOWEL /UL/'
    (0x1c24cbd0, [0x18ff, 0xff37, 0xff59, 0xffff, 0xffff, 0x40ff]), // 'AX,L <== VOWEL /UL/'
    (0x1c24cbc0, [0x37ff, 0xffff, 0xff37, 0xfffc, 0xa07c, 0x00ff]), // 'IX,L <== /IL/'
    (0x1c24cba0, [0x1eff, 0xffff, 0xff37, 0xfffc, 0xffff, 0x00ff]), // 'L <== VOWEL /L/ VOWEL & STRESS'
    (0x1c24cb8c, [0x36ff, 0xffff, 0xff36, 0xfffc, 0xa07c, 0x00ff]), // 'LX <== VOWEL /L/'
    (0x1c24cb6c, [0x1dff, 0xffff, 0xff36, 0xfffc, 0xffff, 0x00ff]), // 'R <== VOWEL /R/ VOWEL & STRESS'
    (0x1c24cb58, [0xffff, 0xff36, 0xff19, 0xffff, 0xa07c, 0x00ff]), // 'RX <== VOWEL /R/'
    (0x1c24cb3c, [0x52ff, 0x1eff, 0xff52, 0xffff, 0xffff, 0x00ff]), // 'R <== ER // VOWEL & STRESS'
    (0x1c24cb20, [0x4eff, 0x1eff, 0xff4e, 0xffff, 0xffff, 0x00ff]), // 'T <== LX /T/   (NO FLAP)'
    (0x1c24cb04, [0x52ff, 0xffff, 0xff52, 0xfffc, 0xfff2, 0x80ff]), // 'D <== LX /D/   (NO FLAP)'
    (0x1c24cae0, [0x3fff, 0xffff, 0xff52, 0xfffc, 0x807c, 0x80ff]), // 'T <== VOWEL /T/ (SP) DIPH - NO FLAP'
    (0x1c24cab8, [0x3fff, 0xffff, 0xff4e, 0xfffc, 0x807c, 0x80ff]), // 'DX <== VOWEL /T/ (SP) VOWEL & ~STRESS'
    (0x1c24ca90, [0xff40, 0x52ff, 0xff00, 0xffff, 0xdc62, 0x00ff]), // 'DX <== VOWEL /D/ (SP) VOWEL & ~STRESS'
    (0x1c24ca50, [0xff40, 0xffff, 0xffff, 0xf4f8, 0xfff8, 0x00ff]), // 'Q <== T // SP SONOR & ~VOWEL (~VOWEL IS '
    (0x1c24ca34, [0xff40, 0xffff, 0x48ff, 0xf4ec, 0xffff, 0x00ff]), // 'Q <== PLOSA // IGNORE PLOSA'
    (0x1c24ca1c, [0xff40, 0x09ff, 0x09ff, 0xf4ff, 0xffa0, 0x00ff]), // 'Q <== FRIC // IGNORE DH'
    (0x1c24ca00, [0xff40, 0xffff, 0xffff, 0xf4fc, 0xa07c, 0x00ff]), // 'Q <== IY // SP IY & STRESS'
    (0x1c24c9dc, [0x40ff, 0xffff, 0x3752, 0xffff, 0xffff, 0x00ff]), // 'Q <== VOWEL // SP VOWEL & STRESS'
    (0x1c24c9d0, [0xff40, 0x52ff, 0x3700, 0xffff, 0xffff, 0x00ff]), // 'Q <== /T/ L'
    (0x1c24c9c0, [0x50ff, 0xffff, 0xff4f, 0xffff, 0xffe4, 0x00ff]), // 'Q <== T // SP L'
    (0x1c24c9b0, [0x50ff, 0xffff, 0xff4f, 0xffff, 0xffe5, 0x00ff]), // 'GX <== /G/ MID'
    (0x1c24c9a0, [0x55ff, 0xffff, 0xff54, 0xffff, 0xffe4, 0x00ff]), // 'GX <== /G/ BACK'
    (0x1c24c990, [0x55ff, 0xffff, 0xff54, 0xffff, 0xffe5, 0x00ff]), // 'KX <== /K/ MID'
    (0x1c24c980, [0x50ff, 0xffff, 0xff4f, 0xffe4, 0xffc2, 0x00ff]), // 'KX <== /K/ BACK'
    (0x1c24c968, [0x50ff, 0xffff, 0xff4f, 0xffe5, 0xffc2, 0x00ff]), // 'GX <== MID /G/ ~SONOR'
    (0x1c24c950, [0x55ff, 0xffff, 0xff54, 0xffe4, 0xffc2, 0x00ff]), // 'GX <== BACK /G/ ~SONOR'
    (0x1c24c938, [0x55ff, 0xffff, 0xff54, 0xffe5, 0xffc2, 0x00ff]), // 'KX <== MID /K/ ~SONOR'
    (0x1c24c920, [0x4bff, 0xffff, 0xff5d, 0xfffa, 0xffff, 0x00ff]), // 'KX <== BACK /K/ ~SONOR'
    (0x1c24c908, [0x55ff, 0xffff, 0xff5d, 0xffff, 0xffff, 0x00ff]), // 'HH <== WORDBREAK / /C /'
    (0x1c24c8f8, [0x07ff, 0xffff, 0xff00, 0xffda, 0xffff, 0x31ff]), // 'KX < == /  /C /'
];

/// Rule TEXT pointers into the .data rule pool (VA of each NUL-terminated
/// rule string), preserved so tests can cite offsets. Key = pointer value.
pub const RULE_TEXT_VA: &[u32] = &[
    0x1c24cd08,
    0x1c24ccec,
    0x1c24cccc,
    0x1c24ccbc,
    0x1c24cca8,
    0x1c24cc94,
    0x1c24cc84,
    0x1c24cc74,
    0x1c24cc64,
    0x1c24cc54,
    0x1c24cc44,
    0x1c24cc34,
    0x1c24cc24,
    0x1c24cc14,
    0x1c24cc04,
    0x1c24cbf4,
    0x1c24cbe4,
    0x1c24cbd0,
    0x1c24cbc0,
    0x1c24cba0,
    0x1c24cb8c,
    0x1c24cb6c,
    0x1c24cb58,
    0x1c24cb3c,
    0x1c24cb20,
    0x1c24cb04,
    0x1c24cae0,
    0x1c24cab8,
    0x1c24ca90,
    0x1c24ca50,
    0x1c24ca34,
    0x1c24ca1c,
    0x1c24ca00,
    0x1c24c9dc,
    0x1c24c9d0,
    0x1c24c9c0,
    0x1c24c9b0,
    0x1c24c9a0,
    0x1c24c990,
    0x1c24c980,
    0x1c24c968,
    0x1c24c950,
    0x1c24c938,
    0x1c24c920,
    0x1c24c908,
    0x1c24c8f8,
];

#[cfg(test)]
mod tests {
    use super::{LTS_DB, RULE_SLOTS, VOWEL_NAMES};

    #[test]
    fn lts_db_is_byte_exact_at_the_cited_offsets() {
        // VA 0x1c209dd8 (.text+0x8dd8) begins the ASCII database
        // (od-verified head: two literal backslashes then the A entries):
        assert!(LTS_DB.starts_with(b"\\\\ [A.] =EY5` [A]<= EY5`"));
        assert_eq!(LTS_DB.len(), 261_224);
        // the [CAFE] entry sits at VA 0x1c215efa = db offset 0xc122
        assert_eq!(&LTS_DB[0xc122..0xc122 + 15], b"[CAFE]=KAEFEY4\\");
        // the db tail: catch-all entries, then the code bytes begin
        assert!(LTS_DB.ends_with(b"THRIY4\\[*\\[*"));
    }

    #[test]
    fn compiled_rule_slots_carry_the_rule_text_pointers() {
        assert_eq!(RULE_SLOTS.len(), 47);
        // slot 0 cites the AXP <== FRIC rule at VA 0x1c24cd08; its
        // SILENT+(SP) compiled words back the word-final IGNORE reading
        assert_eq!(RULE_SLOTS[0].0, 0x1c24cd08);
        assert_eq!(RULE_SLOTS[0].1[4], 0xfffd);
        assert_eq!(RULE_SLOTS[0].1[5], 0x80ff);
    }

    #[test]
    fn vowel_table_is_the_extracted_18_names() {
        assert_eq!(VOWEL_NAMES.len(), 18);
        assert_eq!(VOWEL_NAMES[0], "IY");
        assert_eq!(VOWEL_NAMES[17], "AX");
    }
}
