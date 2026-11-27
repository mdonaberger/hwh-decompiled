//! L9 extracted engine tables — BYTE-EXACT facts (SVENG32.DLL / SVctl32.DLL).
//!
//! Clean-room basis: re-derived constants only, every value re-derivable from
//! the cited VA. Source SHA-256s in the L9 readout. Regenerator:
//! `/tmp/slow-sv/l9_tables.py`.

/// T1 — the per-code feature dword table (SVENG32 .data VA 0x1c24c010, file
/// 0x49e10, 194 dwords = codes 0..0xc1). The expander reads features as
/// `[[rec+8]+0x1c][code]` (fn+0x04 .text+0x10f7), and LoadLanguage fills the
/// iface +0x1c slot with 0x1c24c010 (.text+0x1c201084 `c7 40 1c ..`).
pub const T1_FEATURES: [u32; 194] = [
    0x04100000, 0x26080001, 0x26080001, 0x26080000, 0x26000000, 0x00100000,
    0x00100000, 0x26080000, 0x00100000, 0x18000084, 0x18000084, 0x18000084,
    0x18000084, 0x18000004, 0x18000004, 0x18000004, 0x18000004, 0x18000014,
    0x18000024, 0x18000024, 0x18000024, 0x18000024, 0x18000024, 0x18000024,
    0x18000084, 0x18000014, 0x18000014, 0x2a000014, 0x08000000, 0x18010014,
    0x18010014, 0x18040004, 0x18000004, 0x18040014, 0x18000004, 0x18040024,
    0x18000004, 0x18040014, 0x18200024, 0x18040024, 0x18200024, 0x18240024,
    0x18200024, 0x18040084, 0x18000014, 0x18040004, 0x18000014, 0x18040014,
    0x18000014, 0x18040024, 0x18000014, 0x18240024, 0x18000014, 0x08220026,
    0x08010026, 0x08010026, 0x08220026, 0x08020086, 0x18040084, 0x18200024,
    0x08408406, 0x0840800e, 0x08408886, 0x08c0000a, 0x00400102, 0x0000101a,
    0x00001802, 0x00001402, 0x0000100a, 0x0800100a, 0x08001802, 0x08001402,
    0x0800100a, 0x01404802, 0x08c05802, 0x00002002, 0x08002002, 0x08c00402,
    0x08c0000a, 0x08c00802, 0x08c00802, 0x01400402, 0x0140000a, 0x08400102,
    0x01400802, 0x01400802, 0x18000014, 0x18000014, 0x18000014, 0x18000004,
    0x18000004, 0x18000004, 0x00000000, 0x00000000, 0x40000000, 0x40000000,
    0x40000000, 0x40000000, 0x40000000, 0x40000000, 0x40000000, 0x40000000,
    0x40000000, 0x40000000, 0x00000200, 0x00000200, 0x00000000, 0x00000000,
    0x08010026, 0x00000000, 0x00000001, 0x00000002, 0x00000004, 0x00000008,
    0x00000010, 0x00000020, 0x00000040, 0x00000080, 0x00000100, 0x00000200,
    0x00000400, 0x00000800, 0x00001000, 0x00002000, 0x00004000, 0x00008000,
    0x00010000, 0x00020000, 0x00040000, 0x00080000, 0x00100000, 0x00200000,
    0x00400000, 0x00800000, 0x01000000, 0x02000000, 0x04000000, 0x08000000,
    0x10000000, 0x20000000, 0x40000000, 0x696f6843, 0x6f422072, 0x00000079,
    0x73706954, 0x00000079, 0x6b6c694d, 0x73616f74, 0x00000074, 0x6472654e,
    0x00000000, 0x6c6f7254, 0x0000006c, 0x636e754d, 0x6e696b68, 0x00000000,
    0x20646c4f, 0x616d6f57, 0x0000006e, 0x74736146, 0x65724620, 0x00000064,
    0x6f6c6f43, 0x73757373, 0x00000000, 0x7472614d, 0x006e6169, 0x6f626f52,
    0x64696f74, 0x00000000, 0x20656854, 0x00796c46, 0x73697243, 0x614d2070,
    0x0000656c, 0x6c6c654d, 0x4d20776f, 0x00656c61, 0x6c6c654d, 0x4620776f,
    0x6c616d65, 0x00000065, 0x6e616947, 0x614d2074, 0x0000656c, 0x6c696843,
    0x00000064, 0x6772614c, 0x614d2065, 0x0000656c, 0x616d6546, 0x0000656c,
    0x656c614d, 0x00000000,
];

/// One T4 per-code phoneme record (SVENG32 .data VA 0x1c24e918, 110 x 26 B).
/// Layout (classifier fn+0x1c203040 reads feat at `[tbl + code*26 + 2]`; the
/// expander's hi/lo duration law reads +0x12/+0x14 at .text+0x1931-0x194f):
/// `+0x00` name (2 B, high byte first), `+0x02` feature dword,
/// `+0x06..0x12` six i16 formant/bandwidth/amplitude targets,
/// `+0x12` lo (word), `+0x14` hi (word), `+0x16` two tail u16 [VERIFY-tail].
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct T4Record {
    /// Phoneme name (1-2 chars).
    pub name: &'static str,
    /// +0x02 feature dword (the fn+0x04 window laws + the classifier).
    pub feature: u32,
    /// +0x06..+0x12: the six per-phoneme targets. Order under the 17-block
    /// names: F1 F2 F3 then three bandwidth/amplitude words — exact slot
    /// mapping [VERIFY-t4-param-order] (F1/F2/F3 proven by magnitude).
    pub params: [i16; 6],
    /// +0x12: the duration-table low word (ms) — used when...
    pub lo_ms: i16,
    /// +0x14: the duration-table high word (ms).
    pub hi_ms: i16,
}

/// T4 row byte +0x17 — the fn+0x08 next-phoneme selector column
/// (SVENG32 .text+0x1c205a9e-0x1c205b18 writes `byte[ev+0x1a]` from
/// `byte[T4 + code*26 + 0x17]`, or `[T4 + (code+1)*26 + 0x17]` when
/// `dword[R.ctx] & 0xc0100000 != 0` past the phoneme's midpoint, with the
/// `sel == 0 → keep previous` fallback, 0x1c205afa-0x1c205b08, seeded 1 at
/// the fn08 init 0x1c204a15). Extracted from the female table 0x1c24e918;
/// the male table 0x1c24f448 carries the IDENTICAL column (byte-diffed,
/// 110/110) — the selector is family-independent. It is the mouth class
/// the SoftVoice streamer posts as `SVSyncMessages` 1008 (`sv::sync`);
/// the Win16 engine's column differs at one code ([`T4_SEL_WIN16_DIFF`]).
pub const T4_SEL: [u8; 110] = [
    0, 1, 1, 1, 1, 0, 0, 0, 0, 7, 7, 7, 7, 8, 8, 8,
    8, 5, 6, 5, 5, 4, 4, 6, 6, 6, 6, 1, 6, 6, 9, 8,
    7, 8, 7, 4, 7, 5, 4, 4, 4, 4, 4, 7, 6, 8, 6, 5,
    6, 4, 6, 4, 6, 3, 6, 9, 3, 7, 7, 4, 1, 9, 2, 9,
    0, 2, 2, 10, 9, 2, 2, 10, 9, 2, 2, 0, 0, 1, 9, 6,
    6, 1, 6, 9, 6, 6, 9, 1, 6, 9, 1, 6, 5, 6, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0,
];

/// The same column in the Win16 engine — the one Hollywood High shipped
/// with (svtts.dll DGROUP: byte +23 of the 26-byte record at
/// `0x1A0E + 26·(code − 1)`, name first, feature dword next). That table's
/// feature dwords equal [`T4_PHONEMES`]' at every row it covers (codes
/// 0..=93), and its selector column equals [`T4_SEL`] everywhere but T
/// (0x52): 9 there — the class D has — where the 1998 engine says 6.
/// The Win16 table ends at code 93.
pub const T4_SEL_WIN16_DIFF: [(u8, u8); 1] = [(0x52, 9)];

/// The selector column of the Win16 engine: [`T4_SEL`] with
/// [`T4_SEL_WIN16_DIFF`] applied.
#[must_use]
pub fn t4_sel_win16(code: u16) -> u8 {
    let code = code.min(u16::try_from(T4_SEL.len() - 1).unwrap_or(0));
    T4_SEL_WIN16_DIFF
        .iter()
        .find(|(c, _)| u16::from(*c) == code)
        .map_or(T4_SEL[usize::from(code)], |&(_, sel)| sel)
}

/// T4 — all 110 records, indexed by phoneme code.
pub const T4_PHONEMES: [T4Record; 110] = [
    T4Record { name: " ", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: ".", feature: 0x20800000, params: [400, 1400, 2400, 120, 140, 250], lo_ms: 255, hi_ms: 255 },
    T4Record { name: "?", feature: 0x20800000, params: [400, 1400, 2400, 120, 140, 250], lo_ms: 255, hi_ms: 255 },
    T4Record { name: ",", feature: 0x20800100, params: [400, 1400, 2400, 120, 140, 250], lo_ms: 200, hi_ms: 200 },
    T4Record { name: "-", feature: 0x20800100, params: [400, 1400, 2400, 120, 140, 250], lo_ms: 200, hi_ms: 200 },
    T4Record { name: "(", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: ")", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: ":", feature: 0x20800100, params: [400, 1400, 2450, 120, 140, 250], lo_ms: 60, hi_ms: 60 },
    T4Record { name: "", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "IY", feature: 0x5a8002a0, params: [300, 2300, 2850, 65, 120, 200], lo_ms: 60, hi_ms: 160 },
    T4Record { name: "", feature: 0x00000000, params: [340, 2270, 2850, 80, 350, 350], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "IH", feature: 0x1a801290, params: [400, 1800, 2670, 50, 100, 140], lo_ms: 60, hi_ms: 150 },
    T4Record { name: "", feature: 0x00000000, params: [470, 1700, 2600, 50, 100, 140], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "EH", feature: 0x1a801080, params: [550, 1800, 2600, 60, 70, 160], lo_ms: 90, hi_ms: 170 },
    T4Record { name: "", feature: 0x00000000, params: [620, 1530, 2530, 60, 70, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "AE", feature: 0x1a805090, params: [620, 1680, 2500, 70, 130, 300], lo_ms: 80, hi_ms: 230 },
    T4Record { name: "", feature: 0x00000000, params: [640, 1500, 2470, 70, 130, 300], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "AA", feature: 0x1a804000, params: [700, 1120, 2600, 130, 80, 160], lo_ms: 100, hi_ms: 240 },
    T4Record { name: "AH", feature: 0x1a800000, params: [610, 1300, 2520, 80, 70, 140], lo_ms: 80, hi_ms: 160 },
    T4Record { name: "AO", feature: 0x1aa05010, params: [600, 1015, 2700, 90, 100, 80], lo_ms: 100, hi_ms: 240 },
    T4Record { name: "", feature: 0x00000000, params: [630, 1040, 2600, 90, 100, 80], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "UH", feature: 0x1aa01210, params: [450, 1100, 2350, 80, 100, 80], lo_ms: 60, hi_ms: 160 },
    T4Record { name: "", feature: 0x00000000, params: [500, 1180, 2390, 80, 100, 80], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "AX", feature: 0x1ac01000, params: [550, 1260, 2470, 80, 50, 140], lo_ms: 50, hi_ms: 110 },
    T4Record { name: "IX", feature: 0x1ac01280, params: [420, 1680, 2520, 50, 100, 140], lo_ms: 50, hi_ms: 100 },
    T4Record { name: "ER", feature: 0x1a880010, params: [410, 1430, 1740, 100, 150, 200], lo_ms: 80, hi_ms: 180 },
    T4Record { name: "", feature: 0x00000000, params: [460, 1350, 1800, 100, 100, 180], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "QX", feature: 0x20800100, params: [400, 1400, 2400, 120, 140, 250], lo_ms: 60, hi_ms: 120 },
    T4Record { name: "", feature: 0x08801000, params: [430, 1500, 2500, 120, 60, 120], lo_ms: 70, hi_ms: 70 },
    T4Record { name: "RX", feature: 0x08882000, params: [460, 1260, 1560, 60, 60, 70], lo_ms: 70, hi_ms: 80 },
    T4Record { name: "LX", feature: 0x08802800, params: [530, 950, 2900, 65, 120, 80], lo_ms: 70, hi_ms: 90 },
    T4Record { name: "EY", feature: 0x5a800090, params: [550, 1900, 2620, 70, 100, 200], lo_ms: 100, hi_ms: 190 },
    T4Record { name: "", feature: 0x00000000, params: [400, 2225, 2740, 70, 100, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "AY", feature: 0x5a804010, params: [700, 1300, 2700, 130, 80, 160], lo_ms: 150, hi_ms: 250 },
    T4Record { name: "", feature: 0x00000000, params: [400, 2200, 2750, 80, 100, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "OY", feature: 0x5aa00010, params: [550, 940, 2300, 80, 120, 160], lo_ms: 150, hi_ms: 280 },
    T4Record { name: "", feature: 0x00000000, params: [360, 1900, 2500, 80, 150, 180], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "AW", feature: 0x9a804010, params: [650, 1250, 2550, 80, 90, 110], lo_ms: 100, hi_ms: 260 },
    T4Record { name: "", feature: 0x00000000, params: [500, 1000, 2350, 80, 70, 110], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "OW", feature: 0x9aa00010, params: [600, 1100, 2300, 80, 70, 70], lo_ms: 80, hi_ms: 220 },
    T4Record { name: "", feature: 0x00000000, params: [450, 900, 2300, 80, 70, 70], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "UW", feature: 0x9aa00210, params: [400, 1280, 2475, 65, 110, 140], lo_ms: 70, hi_ms: 210 },
    T4Record { name: "", feature: 0x00000000, params: [350, 1100, 2500, 70, 140, 140], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "", feature: 0x1a900290, params: [320, 1900, 2700, 70, 80, 120], lo_ms: 100, hi_ms: 230 },
    T4Record { name: "", feature: 0x00000000, params: [465, 1620, 1900, 70, 80, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "", feature: 0x1a900090, params: [460, 1770, 2450, 60, 80, 140], lo_ms: 130, hi_ms: 270 },
    T4Record { name: "", feature: 0x00000000, params: [570, 1500, 1800, 60, 80, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "", feature: 0x1a904010, params: [690, 1100, 2425, 100, 60, 110], lo_ms: 130, hi_ms: 220 },
    T4Record { name: "", feature: 0x00000000, params: [600, 1300, 1650, 100, 80, 120], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "", feature: 0x1ab00010, params: [450, 760, 2200, 80, 90, 150], lo_ms: 130, hi_ms: 240 },
    T4Record { name: "", feature: 0x00000000, params: [550, 1160, 1600, 80, 100, 200], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "", feature: 0x1a900210, params: [360, 800, 2000, 60, 60, 80], lo_ms: 110, hi_ms: 230 },
    T4Record { name: "", feature: 0x00000000, params: [390, 1150, 1550, 60, 60, 180], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "WH", feature: 0x08a02604, params: [330, 600, 2100, 150, 60, 60], lo_ms: 60, hi_ms: 70 },
    T4Record { name: "R", feature: 0x08882000, params: [330, 930, 1380, 70, 100, 120], lo_ms: 65, hi_ms: 100 },
    T4Record { name: "L", feature: 0x08802800, params: [350, 840, 3000, 50, 100, 280], lo_ms: 65, hi_ms: 110 },
    T4Record { name: "W", feature: 0x08a02600, params: [300, 600, 2170, 50, 100, 80], lo_ms: 80, hi_ms: 100 },
    T4Record { name: "Y", feature: 0x088122a0, params: [230, 2370, 3120, 40, 140, 300], lo_ms: 80, hi_ms: 110 },
    T4Record { name: "YU", feature: 0x98a002b0, params: [290, 1900, 2600, 70, 160, 220], lo_ms: 150, hi_ms: 230 },
    T4Record { name: "", feature: 0x00000000, params: [330, 1200, 2100, 70, 160, 220], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "M", feature: 0x09808400, params: [480, 1050, 2100, 200, 175, 120], lo_ms: 60, hi_ms: 90 },
    T4Record { name: "N", feature: 0x09808002, params: [480, 1400, 2700, 200, 300, 260], lo_ms: 50, hi_ms: 80 },
    T4Record { name: "NX", feature: 0x0d808000, params: [480, 1600, 2050, 200, 250, 130], lo_ms: 60, hi_ms: 95 },
    T4Record { name: "DX", feature: 0x09000002, params: [200, 1600, 2700, 120, 140, 250], lo_ms: 20, hi_ms: 20 },
    T4Record { name: "Q", feature: 0x09000100, params: [400, 1400, 2450, 120, 140, 250], lo_ms: 30, hi_ms: 50 },
    T4Record { name: "S", feature: 0x00000042, params: [400, 1700, 2700, 200, 130, 150], lo_ms: 60, hi_ms: 105 },
    T4Record { name: "SH", feature: 0x00010040, params: [400, 1650, 2400, 200, 110, 280], lo_ms: 80, hi_ms: 105 },
    T4Record { name: "F", feature: 0x00000440, params: [400, 1130, 2100, 225, 120, 175], lo_ms: 80, hi_ms: 100 },
    T4Record { name: "TH", feature: 0x00000048, params: [400, 1400, 2700, 225, 95, 200], lo_ms: 60, hi_ms: 90 },
    T4Record { name: "Z", feature: 0x08000042, params: [300, 1600, 2700, 70, 85, 190], lo_ms: 40, hi_ms: 100 },
    T4Record { name: "ZH", feature: 0x08010040, params: [300, 1650, 2400, 220, 140, 250], lo_ms: 40, hi_ms: 70 },
    T4Record { name: "V", feature: 0x08000440, params: [300, 1130, 2100, 55, 95, 125], lo_ms: 40, hi_ms: 60 },
    T4Record { name: "DH", feature: 0x08000048, params: [300, 1400, 2700, 60, 95, 185], lo_ms: 30, hi_ms: 50 },
    T4Record { name: "CH", feature: 0x01050001, params: [300, 1700, 2400, 200, 110, 270], lo_ms: 90, hi_ms: 120 },
    T4Record { name: "J", feature: 0x09050001, params: [200, 1700, 2400, 50, 110, 270], lo_ms: 80, hi_ms: 110 },
    T4Record { name: "/H", feature: 0x00800104, params: [450, 1450, 2450, 300, 160, 300], lo_ms: 20, hi_ms: 80 },
    T4Record { name: "", feature: 0x08800104, params: [450, 1450, 2450, 200, 120, 200], lo_ms: 25, hi_ms: 70 },
    T4Record { name: "B", feature: 0x09040400, params: [250, 900, 2100, 165, 90, 125], lo_ms: 60, hi_ms: 85 },
    T4Record { name: "D", feature: 0x09040002, params: [250, 1800, 2700, 170, 115, 180], lo_ms: 50, hi_ms: 75 },
    T4Record { name: "G", feature: 0x0d060000, params: [250, 1950, 2800, 180, 140, 300], lo_ms: 60, hi_ms: 90 },
    T4Record { name: "GX", feature: 0x0d040000, params: [250, 1600, 1900, 170, 145, 300], lo_ms: 60, hi_ms: 90 },
    T4Record { name: "P", feature: 0x01040400, params: [300, 900, 2100, 300, 190, 185], lo_ms: 50, hi_ms: 90 },
    T4Record { name: "T", feature: 0x01040002, params: [300, 1600, 2700, 300, 180, 220], lo_ms: 50, hi_ms: 75 },
    T4Record { name: "", feature: 0x09040002, params: [200, 1600, 2700, 120, 140, 250], lo_ms: 50, hi_ms: 75 },
    T4Record { name: "K", feature: 0x05060000, params: [300, 1950, 2800, 150, 200, 250], lo_ms: 40, hi_ms: 80 },
    T4Record { name: "KX", feature: 0x05040000, params: [350, 1800, 2100, 280, 220, 250], lo_ms: 60, hi_ms: 80 },
    T4Record { name: "UL", feature: 0x0a802800, params: [450, 800, 2850, 65, 60, 80], lo_ms: 110, hi_ms: 255 },
    T4Record { name: "UM", feature: 0x0b808400, params: [200, 900, 2100, 120, 60, 70], lo_ms: 140, hi_ms: 200 },
    T4Record { name: "UN", feature: 0x0b808002, params: [200, 1600, 2700, 120, 70, 110], lo_ms: 130, hi_ms: 200 },
    T4Record { name: "IL", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "IM", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "IN", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "OH", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "/C", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "0", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "1", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "2", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "3", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "4", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "5", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "6", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "7", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "8", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "9", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "'", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "\"", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "*", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "@", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
    T4Record { name: "R~", feature: 0x08882000, params: [330, 930, 1380, 70, 100, 120], lo_ms: 40, hi_ms: 80 },
    T4Record { name: " ", feature: 0x00000000, params: [0, 0, 0, 0, 0, 0], lo_ms: 0, hi_ms: 0 },
];

/// Token-dispatch index bytes (SVENG32 .text VA 0x1c201a6c, 0xe7 bytes):
/// for token type t >= 0x50 the handler = TOKEN_JUMP[t-0x50], table 0x1c201a50
/// = [0] dur-op 0x1c2012ac, [1] ->ctx+0xb6, [2] ->ctx+0xb4, [3] ->ctx+0xb8,
/// [4] nop, [5] movsx ->ctx+0x5a.
pub const TOKEN_INDEX: [u8; 0xe7] = [
    0x00, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x01, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x02, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x03, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x04, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x06,
    0x06, 0x06, 0x06, 0x06, 0x06, 0x06, 0x05,
];

/// The stress->percent law: fn+0x04 jumps through the 10-entry table at
/// .text VA 0x1c201b54 (.text+0x1491 `jmp [eax*4 + 0x1c201b54]`); target
/// 0x1c2014a4 stores 100%, 0x1c2014b0 90%, 0x1c2014bc 93%, 0x1c2014c8 96%,
/// 0x1c2014d4/0x1c2014d4 100%, 0x1c2014e0 110%, 0x1c2014ec 120%, 0x1c2014f8 130%, 0x1c201504 140%.
pub const STRESS_PERCENT: [i32; 10] = [100, 90, 93, 96, 100, 100, 110, 120, 130, 140];

/// The 17 parameter slots: index -> (block VA, interp-buffer VA, name,
/// block+0x08 default if absolute). Names read through the pointer array at
/// .data 0x1c24d158 (into the name records 0x1c24d0d4..: MW MH DI TL Q1 K1
/// AK AH AF AV B3 B2 B1 F3 F2 F1 F0, reversed by the pointer array to
/// F0 F1 F2 F3 B1 B2 B3 AV AF AH AK K1 Q1 TL DI MH MW); slot->block wiring
/// from the fn+0x08 init replay .text+0x470b-0x4ab; buffer wiring
/// .text+0x4b5-0x4bd (block+0x04); defaults L7 evidence §3c.
pub const PARAM_SLOTS: [(u32, u32, &str, Option<u32>); 17] = [
    (0x1c251890, 0x1c2520f0, "F0", Some(0x64)),
    (0x1c2518d0, 0x1c2524f0, "F1", Some(0x190)),
    (0x1c251950, 0x1c2528f0, "F2", Some(0x578)),
    (0x1c251990, 0x1c252cf0, "F3", Some(0x960)),
    (0x1c2517b0, 0x1c2530f0, "B1", Some(0x64)),
    (0x1c251800, 0x1c2534f0, "B2", Some(0x64)),
    (0x1c251840, 0x1c2538f0, "B3", Some(0xc8)),
    (0x1c251ab0, 0x1c253cf0, "AV", None),
    (0x1c251910, 0x1c2540f0, "AF", None),
    (0x1c2519d0, 0x1c2544f0, "AH", None),
    (0x1c251a20, 0x1c2548f0, "AK", None),
    (0x1c251af0, 0x1c254cf0, "K1", Some(0xbb8)),
    (0x1c251b30, 0x1c2550f0, "Q1", Some(0x190)),
    (0x1c251c10, 0x1c2554f0, "TL", Some(0xf)),
    (0x1c251a70, 0x1c2558f0, "DI", None),
    (0x1c251b70, 0x1c255cf0, "MH", None),
    (0x1c251bc0, 0x1c2560f0, "MW", None),
];

/// SVctl32 .text VA 0x1c008334: first 128 words of the excitation-wave
/// region (L6 §D: words descend 55870.., mirror-rise; per-source selection
/// [VERIFY-excitation-source]).
pub const CTL_EXCITATION_HEAD: [u16; 128] = [
    0xda3e, 0xda3e, 0xda3d, 0xda3c, 0xda3b, 0xda3a, 0xda39, 0xda37,
    0xda36, 0xda35, 0xda34, 0xda33, 0xda31, 0xda2e, 0xda2b, 0xda28,
    0xda25, 0xda21, 0xda1d, 0xda1a, 0xda16, 0xda12, 0xda0e, 0xda0a,
    0xda06, 0xda01, 0xd9fb, 0xd9f5, 0xd9ef, 0xd9e9, 0xd9e2, 0xd9db,
    0xd9d4, 0xd9cc, 0xd9c4, 0xd9bc, 0xd9b4, 0xd9ac, 0xd9a4, 0xd99c,
    0xd994, 0xd98d, 0xd986, 0xd97e, 0xd976, 0xd96e, 0xd965, 0xd95c,
    0xd952, 0xd948, 0xd93f, 0xd935, 0xd92c, 0xd923, 0xd91b, 0xd912,
    0xd909, 0xd900, 0xd8f6, 0xd8ed, 0xd8e3, 0xd8d9, 0xd8cf, 0xd8c5,
    0xd8bc, 0xd8b2, 0xd8a9, 0xd8a0, 0xd897, 0xd88d, 0xd884, 0xd87a,
    0xd870, 0xd866, 0xd85c, 0xd851, 0xd847, 0xd83c, 0xd832, 0xd827,
    0xd81b, 0xd810, 0xd804, 0xd7f8, 0xd7eb, 0xd7df, 0xd7d3, 0xd7c7,
    0xd7ba, 0xd7ae, 0xd7a1, 0xd794, 0xd787, 0xd77b, 0xd76e, 0xd761,
    0xd755, 0xd74a, 0xd73e, 0xd732, 0xd726, 0xd71a, 0xd70d, 0xd700,
    0xd6f3, 0xd6e5, 0xd6d7, 0xd6ca, 0xd6bc, 0xd6af, 0xd6a2, 0xd695,
    0xd689, 0xd67c, 0xd66f, 0xd663, 0xd656, 0xd649, 0xd63d, 0xd630,
    0xd624, 0xd617, 0xd60b, 0xd5ff, 0xd5f3, 0xd5e7, 0xd5db, 0xd5cf,
];

/// The T4 feature dword for a code (bounds-clamped past the table — the
/// [VERIFY-out-of-range-codes] law maps overruns onto the last record).
#[must_use]
pub fn t4_feature(code: u16) -> u32 {
    T4_PHONEMES[usize::from(code).min(T4_PHONEMES.len() - 1)].feature
}

/// The T1 feature dword for a code (SVENG32 .data 0x1c24c010, dword per
/// code — the allocator's no-render test reads byte 2 bit 0x10,
/// 0x1c00e99a `test byte ptr [edx + ecx*4 + 2], 0x10`; the flag pass
/// 0x1c00ed07 classes on bits 0x0400_0000/0x1000_0000; fn+0x04 reads
/// `[[rec+8]+0x1c][code]` .text+0x10f7). Bounds-clamped past the table.
#[must_use]
pub fn t1_feature(code: u32) -> u32 {
    T1_FEATURES[usize::try_from(code).unwrap_or(0).min(T1_FEATURES.len() - 1)]
}
