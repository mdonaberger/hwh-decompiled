//! The 20 Win16 personality presets — Hollywood High's authority.
//!
//! LAW: `.omc/org/20261101-1852/evidence/L6-sv-tables.md` §A. Table at
//! repo-root `svtts.dll` file 0x16380 (NE seg4 @file 0x13dd0), 20 records,
//! stride 0x48 = 72 B = 1 word name-pointer + 35 parameter words (LE u16).
//! Proven by disasm: `SVSETPERSONALITY` seg1:0xcdf4 validates 0..0x13,
//! copier seg1:0xc580 does `imul bx,di,0x48`, takes the name ptr from
//! `[bx+0x25b0]` and the 35 words from `[bx+0x25b2]`, and copies 0x6a
//! bytes to the instance context +0xae.
//!
//! The Win16 table is tuned DIFFERENTLY from the 1998 Win32 build
//! (SVctl32.DLL .data 0x1c0166a0): Male 100/155 vs 90/150, Female 220 vs
//! 200, Giant Male 75 vs 45, Large Male 90 vs 80, Troll glottal 0 vs 6,
//! Munchkin w19 -1 vs 0, Choir Boy w4 2 vs 3 (L6 §B). The Win16 table is
//! the clone target; the 1998 table is carried in [`reference_1998`] for
//! A/B validation ONLY — never as a default.
//!
//! Values here are the verbatim §A rows as signed i16 (the DLL stores
//! u16; negative biases wrap, e.g. 0xfffe = -2). The byte-fidelity gate
//! reinterprets these words and diffs them 1:1 against the raw dump in
//! `crate::voice::PERSONALITIES` (L5), which was golden-diffed against
//! the binary itself (0 mismatches / 700 words, port/PROGRESS.md).

/// One personality record: name + the 35 synthesis parameter words.
///
/// Field keys (L6 §A/§4): w0 = pitch, w2 = rate, w7 = glottal source,
/// w8 = tempo, w9 = jitter, w16 = f0-range, w22..w24 = f-biases,
/// w31..w34 = vocal-tract. Every key beyond {pitch, rate, glottal,
/// f0-range} is [VERIFY] (values exact, semantics inferred — L6 §4).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct PersonalityPreset {
    /// The DLL's own NUL-terminated name (seg4 string, file 0x17b1a+).
    pub name: &'static str,
    /// Words w0..w34 of the record (word "-1" of the file record was the
    /// name pointer and is resolved to `name` here). File offset of word
    /// *j*: `0x16380 + i*0x48 + j*2 + 2` for record *i*.
    pub params: [i16; 35],
}

impl PersonalityPreset {
    /// The record's 35 words as the DLL stores them (LE u16).
    pub fn words_u16(&self) -> [u16; 35] {
        self.params.map(|w| w as u16)
    }

    /// Rebuild a preset from the raw u16 word dump (the extractor's form).
    pub fn from_words_u16(name: &'static str, words: [u16; 35]) -> Self {
        PersonalityPreset { name, params: words.map(|w| w as i16) }
    }
}

/// The 20 Win16 personalities, IN TABLE ORDER (svtts.dll file 0x16380,
/// stride 0x48) — verbatim L6-sv-tables.md §A. THE clone target.
#[rustfmt::skip]
pub const PRESETS_WIN16: [PersonalityPreset; 20] = [
    //          name              w0   w1   w2   w3   w4   w5   w6   w7   w8   w9  w10  w11  w12  w13  w14  w15  w16  w17  w18  w19  w20  w21   w22   w23  w24  w25  w26  w27  w28  w29  w30   w31   w32   w33   w34
    PersonalityPreset { name: "Male",          params: [ 100,   0, 155,   0,   1,   0,   2,   0, 125,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,   0,   0,   -2, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
    PersonalityPreset { name: "Female",        params: [ 220,   1, 150,   1,   2,   0,   0,   0, 100,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,   0,   0,    0, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
    PersonalityPreset { name: "Large Male",    params: [  90,   0, 150,   3,   1,   0,   0,   0, 150,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,   3,   0,    0, 100, 100, 100, 100, 100, 100, 3300,  250, 3850,  200] },
    PersonalityPreset { name: "Child",         params: [ 350,   1, 130,   2,   3,   0,   0,   0, 150,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   0,   0,    0, 100, 100, 100, 100, 100, 100, 2500, 2000, 4500, 2000] },
    PersonalityPreset { name: "Giant Male",    params: [  75,  -1, 140,   3,   1,   0,   0,   0, 150,  10,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   3,   0,    0,  97,  95,  95, 100, 100, 100, 3300,  350, 3850,  300] },
    PersonalityPreset { name: "Mellow Female", params: [ 190,   1, 140,   1,   2,   1,   0,   0, 125,   0,   0,  75,  75,   0,  25, 110, 120,   0,   0,   0,   0,   0,   0,   0,    0, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
    PersonalityPreset { name: "Mellow Male",   params: [ 110,   0, 150,   0,   5,   1,   0,   0, 100,   0,   0, 180, 180,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -1,   0,    0, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
    PersonalityPreset { name: "Crisp Male",    params: [ 125,   0, 150,   0,   6,   0,   2,   0, 100,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0, -13,   0,    0, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  500] },
    PersonalityPreset { name: "The Fly",       params: [ 480,   2, 150,   2,   4,   0,  -4,   0, 180, 120,   0,  70,  70,   0,  25, 110, 140,   0,   0,   0,   0,   0,  -8,   0,    0, 120, 120, 120, 110, 110, 100, 2500, 2000, 4500, 2000] },
    PersonalityPreset { name: "Robotoid",      params: [  90,   0, 150,   0,   6,   0,  -1,   2, 100,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0, -13,   0,    0, 100, 100, 100, 100, 100, 100, 3300,  450, 3850,  400] },
    PersonalityPreset { name: "Martian",       params: [  80,   0, 150,   0,   7,   0,   0,   2, 100,  30,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -2,   0,    0, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
    PersonalityPreset { name: "Colossus",      params: [  66,  -1, 138,   0,   8,   0,   3,   2, 100,   0,   0,  80,  80,   0,  25, 110, 110,   0,   0,   0,   0,   0,  -7,   0,    0, 100, 100, 100, 100, 100, 100, 3500, 2000, 4500, 2000] },
    PersonalityPreset { name: "Fast Fred",     params: [ 135,   0, 300,   0,   1,   0,   0,   0,  65,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   0,   0,    0, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
    PersonalityPreset { name: "Old Woman",     params: [ 270,   1, 115,   1,   2,   0,   1,   0, 160,  90,   0,  65,  65,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -3,   0,    0, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
    PersonalityPreset { name: "Munchkin",      params: [  90,   0, 150,   2,   1,   0,   1,   0, 180,  15,   0,  80,  80,   0,  25, 110, 100,   0,   0,  -1,   0,   0,   0,   0,    0, 100,  95,  95, 100, 100, 100, 4000, 2000, 4500, 2000] },
    PersonalityPreset { name: "Troll",         params: [ 110,   0, 200,   1,   1,   0,   0,   0, 160,   0,   0,  80,  80,   0,  25, 110, 165,   0,   0,   0,   0,   0,   4,   0,    0, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
    PersonalityPreset { name: "Nerd",          params: [ 140,   0, 155,   0,   1,   0,   0,   0, 200,  20,   0,  80,  80,   0,  25, 110,  80,   0,   0,   0,   0,   0,  -2,   0,    0, 135, 100, 100, 150, 115, 100, 3600,  400, 4300,  300] },
    PersonalityPreset { name: "Milktoast",     params: [ 120,   0, 165,   0,   1,   0,  -2,   0, 160,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   0,   0,    0,  90, 120, 120, 100, 130, 200, 3600,  400, 4300,  400] },
    PersonalityPreset { name: "Tipsy",         params: [ 145,   0, 115,   0,   1,   0,   2,   4, 100,  15,   0,  50,  50,   0,  25, 110, 250,   0,   0,   0,   0,   0,   0,   0,    0, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
    PersonalityPreset { name: "Choir Boy",     params: [ 310,   1,  90,   0,   2,   0,   0,   4, 100,  15,   0, 125, 125,   0,  25, 110, 250,   0,   0,   0,   0,   0,   0, -10,    0, 110, 115, 115, 135, 115, 115, 4100,  400, 4900, 1000] },
];

/// The 1998 Win32 build's presets (SVctl32.DLL .data 0x1c0166a0, 20 × 74 B
/// records: 4-byte name pointer + 35 words; L6-sv-tables.md §B) — A/B
/// validation reference ONLY. `SVSetPersonality(0)` still = Male even
/// though the names sit REVERSE in .data (choirboy first 0x1c01541c →
/// male last 0x1c0154e8); rows here are in PERSONALITY index order
/// (0 = Male), the same order the Win16 table uses.
///
/// Cross-validation (L6 §B): w0 = MIT sv_voices.hpp `natural_pitch` 20/20
/// exact; w7 = the MIT-attested glottal set (Robotoid/Martian/Colossus 2,
/// Tipsy/Choir Boy 4); w2 within ±2 of the MIT-measured rates.
#[rustfmt::skip]
pub mod reference_1998 {
    use super::PersonalityPreset;

    #[rustfmt::skip]
    pub const PRESETS: [PersonalityPreset; 20] = [
        //          name              w0   w1   w2   w3   w4   w5   w6   w7   w8   w9  w10  w11  w12  w13  w14  w15  w16  w17  w18  w19  w20  w21   w22   w23   w24  w25  w26  w27  w28  w29  w30   w31   w32   w33   w34
        PersonalityPreset { name: "Male",          params: [  90,   0, 150,   0,   1,   0,  -2,   0, 170,   7,   0, 100, 100,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -2,   -4,   -8, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
        PersonalityPreset { name: "Female",        params: [ 200,   1, 150,   1,   2,   0,  -2,   0, 100,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -4,   -5,   -8, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
        PersonalityPreset { name: "Large Male",    params: [  80,   0, 150,   3,   1,   0,   4,   0, 100,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -2,   -4,   -8, 100, 100, 100, 100, 100, 100, 3300,  250, 3850,  200] },
        PersonalityPreset { name: "Child",         params: [ 350,   1, 130,   2,   3,   0,   0,   0, 150,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -9,    0,    0, 100, 100, 100, 100, 100, 100, 2500, 2000, 4500, 2000] },
        PersonalityPreset { name: "Giant Male",    params: [  45,  -1, 140,   3,   1,   0,   4,   0, 300,  20,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,    0,    0,   -6,  97,  95,  95, 100, 100, 100, 3200,  350, 3700,  300] },
        PersonalityPreset { name: "Mellow Female", params: [ 190,   1, 140,   1,   2,   1,   0,   0, 125,   0,   0,  75,  75,   0,  25, 110, 120,   0,   0,   0,   0,   0,   -6,   -2,   -4, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
        PersonalityPreset { name: "Mellow Male",   params: [ 110,   0, 150,   0,   5,   1,   0,   0, 100,   0,   0, 180, 180,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -15,   -6,   -5, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
        PersonalityPreset { name: "Crisp Male",    params: [ 125,   0, 150,   0,   6,   0,  -2,   0, 100,   0,   0, 120, 120,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -24,   -5,   -5, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  500] },
        PersonalityPreset { name: "The Fly",       params: [ 480,   2, 150,   2,   4,   0,  -4,   0, 180, 120,   0,  70,  70,   0,  25, 110, 140,   0,   0,   0,   0,   0,  -16,    0,    0, 120, 120, 120, 110, 110, 100, 2500, 2000, 4500, 2000] },
        PersonalityPreset { name: "Robotoid",      params: [  90,   0, 150,   0,   6,   0,  -2,   2, 100,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -24,   -5,   -5, 100, 100, 100, 100, 100, 100, 3300,  450, 3850,  400] },
        PersonalityPreset { name: "Martian",       params: [  80,   0, 150,   0,   7,   0,   0,   2, 100,  30,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -15,   -4,   -4, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
        PersonalityPreset { name: "Colossus",      params: [  66,  -1, 138,   0,   8,   0,   3,   2, 100,   0,   0,  80,  80,   0,  25, 110, 110,   0,   0,   0,   0,   0,  -21,   -4,   -5, 100, 100, 100, 100, 100, 100, 3500, 2000, 4500, 2000] },
        PersonalityPreset { name: "Fast Fred",     params: [ 135,   0, 300,   0,   1,   0,   0,   0,  65,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -4,   -1,   -2, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
        PersonalityPreset { name: "Old Woman",     params: [ 270,   1, 115,   1,   2,   0,   1,   0, 160,  90,   0,  65,  65,   0,  25, 110, 100,   0,   0,   0,   0,   0,  -10,   -4,   -8, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
        PersonalityPreset { name: "Munchkin",      params: [  90,   0, 150,   2,   1,   0,  -2,   0, 180,  15,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,    9,   -4,   -4,  95,  95,  95, 120, 130, 140, 4000, 2000, 4500, 2000] },
        PersonalityPreset { name: "Troll",         params: [ 110,   0, 200,   1,   1,   0,   6,   0, 160,   0,   0,  80,  80,   0,  25, 110, 165,   0,   0,   0,   0,   0,    4,    0,    0, 100, 100, 100, 100, 100, 100, 4200, 1200, 4200, 1200] },
        PersonalityPreset { name: "Nerd",          params: [ 140,   0, 155,   0,   1,   0,   2,   0, 200,  20,   0,  80,  80,   0,  25, 110,  80,   0,   0,   0,   0,   0,   -9,   -3,   -2, 135, 100, 100, 150, 115, 100, 3600,  400, 4300,  300] },
        PersonalityPreset { name: "Milktoast",     params: [ 120,   0, 165,   0,   1,   0,  -2,   0, 160,   0,   0,  80,  80,   0,  25, 110, 100,   0,   0,   0,   0,   0,   -6,   -3,   -3,  90, 120, 120, 100, 130, 200, 3600,  400, 4300,  400] },
        PersonalityPreset { name: "Tipsy",         params: [ 145,   0, 115,   0,   1,   0,  -1,   4, 100,  15,   0,  50,  50,   0,  25, 110, 250,   0,   0,   0,   0,   0,   -7,   -2,   -2, 100, 100, 100, 100, 100, 100, 3600,  400, 4300,  150] },
        PersonalityPreset { name: "Choir Boy",     params: [ 310,   1,  90,   0,   3,   0,  -1,   4, 100,  15,   0, 125, 125,   0,  25, 110, 250,   0,   0,   0,   0,   0,   -9,  -10,   -4, 110, 115, 115, 135, 115, 115, 4100,  400, 4900, 1000] },
    ];
}

/// THE VENDOR BIAS CORRECTION (the owner's ruling 2026-11-05, un-parking
/// the peak-census decision): the GAME's Win16 rows carry avb/ahb/afb
/// bias columns (w22/w23/w24) up to 18 higher than the vendor's own 1998
/// fix, pushing the voiced-gain byte into T3308's saturation plateau —
/// the port census (2026-11-05): 16/20 Win16 rows peak ≥ 32440 with
/// wrap counts up to 557 per pangram; the same engine on the 1998 rows
/// is bounded everywhere (peaks ≤ 17744, wraps 0 — readout 001, run
/// 20261104-2119). [`bias_fixed::PRESETS`] is [`PRESETS_WIN16`] with
/// EXACTLY the three bias words — plus Choir Boy's (row 19) w4, per the
/// census — taken from [`reference_1998`]. Every other word keeps the
/// shipped Win16 identity (rate/pitch/glottal/etc. unchanged); the
/// product voice path opts in via
/// [`crate::sv::engine::SvEngine::set_bias_fixed`], the parity gates
/// stay on the authentic rows.
pub mod bias_fixed {
    const fn build() -> [super::PersonalityPreset; 20] {
        let mut out = super::PRESETS_WIN16;
        let mut i = 0usize;
        while i < 20 {
            out[i].params[22] = super::reference_1998::PRESETS[i].params[22];
            out[i].params[23] = super::reference_1998::PRESETS[i].params[23];
            out[i].params[24] = super::reference_1998::PRESETS[i].params[24];
            if i == 19 {
                // Choir Boy's census delta: w4 2 → 3 (the tilt/noise feed
                // that set chainMax ~1650 vs the 1998 ~630)
                out[i].params[4] = super::reference_1998::PRESETS[i].params[4];
            }
            i += 1;
        }
        out
    }
    /// The Win16 table with the vendor's 1998 bias words (see the module
    /// docs) — the bounded product voice.
    pub const PRESETS: [super::PersonalityPreset; 20] = build();
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::voice;

    /// BYTE FIDELITY (G0): the sv presets must equal L5's raw dump of
    /// svtts.dll file 0x16380 word-for-word (700 words, golden-diffed
    /// against the binary — port/PROGRESS.md), names included. This is
    /// the round-trip gate: extractor table == §A == compiled const.
    #[test]
    fn win16_table_is_byte_identical_to_the_l5_binary_dump() {
        assert_eq!(PRESETS_WIN16.len(), voice::PERSONALITIES.len());
        for (sv, l5) in PRESETS_WIN16.iter().zip(voice::PERSONALITIES.iter()) {
            assert_eq!(sv.name, l5.name, "name order is table order");
            assert_eq!(sv.words_u16(), l5.params, "{}: word diff", sv.name);
        }
    }

    /// The §A spot rows a reviewer can diff against the appendix by eye —
    /// including the deltas that PROVE this is the Win16 table, not the
    /// 1998 retune (L6 §B "Differences that matter").
    #[test]
    fn win16_appendix_spot_rows_match_section_a() {
        let get = |name: &str| {
            &PRESETS_WIN16[voice::personality_index(name).unwrap() as usize - 1]
        };
        let male = get("Male");
        assert_eq!((male.pitch(), male.rate()), (100, 155)); // not 90/150
        assert_eq!(get("Female").pitch(), 220); // not 200
        assert_eq!(get("Large Male").pitch(), 90); // not 80
        assert_eq!(get("Giant Male").pitch(), 75); // NOT 45 — the decisive row
        assert_eq!(get("Child").pitch(), 350);
        assert_eq!(get("Troll").glottal(), 0); // 1998 has 6
        assert_eq!(get("Munchkin").params[19], -1); // 1998 has 0
        assert_eq!(get("Choir Boy").params[4], 2); // 1998 has 3
        // Attested glottal set (MIT cross-validation, L6 §B).
        assert_eq!(get("Robotoid").glottal(), 2);
        assert_eq!(get("Martian").glottal(), 2);
        assert_eq!(get("Colossus").glottal(), 2);
        assert_eq!(get("Tipsy").glottal(), 4);
        // Tract band w31..w34 spot (Male: 3600/400/4300/150).
        assert_eq!(male.tract(), [3600, 400, 4300, 150]);
    }

    /// The words round-trip through the raw u16 dump form losslessly.
    #[test]
    fn u16_round_trip_is_lossless() {
        for p in PRESETS_WIN16.iter() {
            let words = p.words_u16();
            let back = PersonalityPreset::from_words_u16(p.name, words);
            assert_eq!(&back, p, "{}", p.name);
        }
    }

    /// reference_1998: the §B spot rows — its w0 column is the MIT
    /// sv_voices.hpp natural_pitch table EXACT (L6 §B), and it differs
    /// from the Win16 table exactly where §B says it does.
    #[test]
    fn reference_1998_matches_section_b_spots() {
        let w32 = &reference_1998::PRESETS;
        assert_eq!(w32.len(), 20);
        assert_eq!(w32[0].name, "Male");
        assert_eq!((w32[0].pitch(), w32[0].rate()), (90, 150));
        assert_eq!(w32[4].pitch(), 45); // Giant Male — the decisive delta
        assert_eq!(w32[1].pitch(), 200); // Female
        assert_eq!(w32[2].pitch(), 80); // Large Male
        // The L6 §B summary line says "Troll glottal 0 vs 6", but BOTH
        // tables carry Troll w7 (glottal) = 0; the 0-vs-6 delta is w6
        // in the §A/§B tables. Recorded here as the tables have it.
        assert_eq!(w32[15].params[6], 6);
        assert_eq!(w32[15].glottal(), 0);
        assert_eq!(PRESETS_WIN16[15].params[6], 0);
        assert_eq!(PRESETS_WIN16[15].glottal(), 0);
        assert_eq!(w32[14].params[19], 0); // Munchkin
        assert_eq!(w32[19].params[4], 3); // Choir Boy
        // MIT sv_voices.hpp NATURAL_PITCH (svhost.py:47-50), 20/20 exact:
        let natural: [i16; 20] =
            [90, 200, 80, 350, 45, 190, 110, 125, 480, 90,
             80, 66, 135, 270, 90, 110, 140, 120, 145, 310];
        for (i, n) in natural.iter().enumerate() {
            assert_eq!(w32[i].pitch(), *n, "1998 w0[{}]", i);
        }
    }

    /// The two tables must NOT be equal — if they ever converge, the A/B
    /// gate is dead and the §4 authenticity finding is being papered over.
    #[test]
    fn win16_and_1998_tables_are_genuinely_different() {
        let diffs: Vec<&str> = PRESETS_WIN16
            .iter()
            .zip(reference_1998::PRESETS.iter())
            .filter(|(a, b)| a.params != b.params || a.name != b.name)
            .map(|(a, _)| a.name)
            .collect();
        assert_eq!(diffs.len(), 20, "every row is retuned: {diffs:?}");
    }
}
