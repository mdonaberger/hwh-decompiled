// law: THE TEXT-OVERLAY FACE LAW (round 45, 2026-11-07) — what
// MAIN16.DLL itself says about the MarkerFeltThin-Plain face and the
// font-template record the engine hands its font factory. Full evidence
// chain: port/docs/OVERLAY-LANE.md. Everything here is transcribed from
// the shipped DLL's own immediates (iso_extract/MAIN16.DLL, NE segmap
// `segid = 0x1000 + 8·(segnum−1)`); anything beyond those bytes is
// re-domiciled (round 86): the template-field SEMANTICS and the felt
// consumers' arming ride the runtime-linked `[0x4f0c]` APIV surface
// (the DGROUP cell is ZERO at build — the link is execution-time), so
// those questions live in the VM-CAPTURE census, not here.
//
// The face census (exhaustive): MAIN16 creates fonts ONLY through the
// engine API vtable `[0x4f0c]+0x138` (CreateFont — face-name FAR ptr,
// template FAR ptr, cdecl 8 bytes of args; `add sp, 8` at every site).
// Twelve call sites exist; eleven pass a literal face from DGROUP
// (seg 0x11c0): nine pass "Times", two pass "MarkerFeltThin-Plain", one
// (1108:0998) takes the face as a caller argument. No other face string
// exists in the DLL and no GDI CreateFont import is called directly.
//
// The two MarkerFelt sites build IDENTICAL 17-word font templates and
// apply IDENTICAL postludes (36 / 45 / 1 / style |= 0x10) — the pair law
// below. The Times sites are their mirror twins with the (14 / 0 / 0 /
// style 0) postlude. Both MarkerFelt consumers are statically
// unreferenced inside the shipped DLL (no far/near call sites, no
// stored seg:off pointers — exhaustive byte scans cited in the doc), so
// their arming path is runtime-computed — VM-CAPTURE round 86 (the
// bytes DECIDE no static arming exists; the arming itself is an
// execution question on the runtime-linked `[0x4f0c]` surface).
#![allow(dead_code)]

use hwh_assets::faces::Face;

/// The engine-side face string, byte-exact (ASCII, NUL-terminated in
/// DGROUP at both sites below).
pub const FACE_NAME: &str = "MarkerFeltThin-Plain";

/// DGROUP = NE segment 57 (file 0x8c000..0x91196); the port/Ghidra segid
/// convention (INTRO-LANE.md §0).
pub const DGROUP_SEG: u16 = 0x11c0;

/// The two DGROUP sites of the face string, as (seg, off) and file
/// offsets. NOTE: the older FONT-LAW cite `@0x8f64c` is off by one — the
/// 'M' is at 0x8f64b (0x8f64c is the 'a'); both are recorded here.
pub const FACE_NAME_SITES: [(u16, u16, u32); 2] = [
    (0x11c0, 0x26f8, 0x8e6f8),
    (0x11c0, 0x364b, 0x8f64b),
];

/// The engine API pointer (DGROUP 0x4f0c — INTRO-LANE §1: stored by the
/// `_SCRIPTMAIN` handshake) and the CreateFont vtable slot every face
/// creation indirects through (`lcall es:[bx + 0x138]`).
pub const ENGINE_API_PTR: u16 = 0x4f0c;
pub const CREATEFONT_SLOT: u16 = 0x138;

/// CreateFont's ABI at the slot: (face FAR, template FAR), cdecl — 8
/// bytes of arguments (`add sp, 8` after every call site).
pub const CREATEFONT_ARG_BYTES: u16 = 8;

/// The face a CreateFont site passes.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SiteFace {
    /// ds:0x5cd / 0x1b42 / 0x203f / 0x2666 / 0x266f / 0x295a / 0x2e38 /
    /// 0x3645 / 0x3cfc — the Times sites (each string file offset =
    /// 0x8c000 + off).
    Times,
    /// The TEXT-OVERLAY face (this module's law).
    MarkerFeltThinPlain,
    /// 1108:0998 — the one dynamic site: the face arrives as a caller
    /// argument ([bp+0xa..0xd]).
    Param,
}

/// One engine CreateFont call site.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CreateFontSite {
    /// seg:off of the `lcall es:[bx + 0x138]`.
    pub call: (u16, u16),
    /// seg:off of the face-name far pointer pushes (the `push ds; push
    /// off` pair — the first push site).
    pub face_push: (u16, u16),
    pub face: SiteFace,
}

/// The exhaustive census (round 45 sweep: the byte pattern
/// `26 ff 9f 38 01` occurs exactly 12 times in the DLL's code segments).
pub const CREATEFONT_SITES: [CreateFontSite; 12] = [
    CreateFontSite { call: (0x1048, 0x0581), face_push: (0x1048, 0x0573), face: SiteFace::Times },
    CreateFontSite { call: (0x10a0, 0x1a9b), face_push: (0x10a0, 0x1a8e), face: SiteFace::Times },
    CreateFontSite { call: (0x10d8, 0x11fe), face_push: (0x10d8, 0x11f0), face: SiteFace::Times },
    CreateFontSite { call: (0x1108, 0x09b6), face_push: (0x1108, 0x09a7), face: SiteFace::Param },
    CreateFontSite { call: (0x1110, 0x189d), face_push: (0x1110, 0x188f), face: SiteFace::Times },
    CreateFontSite { call: (0x1110, 0x19af), face_push: (0x1110, 0x19a2), face: SiteFace::Times },
    CreateFontSite { call: (0x1120, 0x0432), face_push: (0x1120, 0x0425), face: SiteFace::MarkerFeltThinPlain },
    CreateFontSite { call: (0x1138, 0x050a), face_push: (0x1138, 0x04fd), face: SiteFace::Times },
    CreateFontSite { call: (0x1180, 0x03e6), face_push: (0x1180, 0x03d9), face: SiteFace::Times },
    CreateFontSite { call: (0x1190, 0x0570), face_push: (0x1190, 0x0562), face: SiteFace::Times },
    CreateFontSite { call: (0x1190, 0x0657), face_push: (0x1190, 0x0649), face: SiteFace::MarkerFeltThinPlain },
    CreateFontSite { call: (0x11a8, 0x053e), face_push: (0x11a8, 0x0530), face: SiteFace::Times },
];

/// The 17-word font template record the two MarkerFelt sites build
/// (word[i] = template byte offset 2·i; both fills are instruction
/// immediates — 1120:03d0..0x0424 and 1190:05b1..0x0648, identical).
///
/// Field map (BYTE LAW round 86: the call-time bytes below are pinned;
/// the fields' SEMANTICS beyond the call-time SIZE word are read by the
/// engine's font factory behind the runtime-linked `[0x4f0c]+0x138`
/// slot — the DGROUP cell is zero at build, so the reader is an
/// execution-time surface → VM-CAPTURE):
/// `+0x06/+0x08/+0x0a = -1,-1,-1`, `+0x0c = 0`, **`+0x0e` = the font
/// size passed to CreateFont (9 at call time in ALL three pinned
/// builds)**, `+0x10..+0x16 = 0`, `+0x18` = style (0 at call time),
/// `+0x1a = -1`, `+0x1c = -1`, `+0x1e = 1`, `+0x20 = 1`.
pub const TEMPLATE_CALL_TIME: [i16; 17] = [
    0, 0, 0, // +0x00 +0x02 +0x04
    -1, -1, -1, // +0x06 +0x08 +0x0a
    0, //            +0x0c
    9, //            +0x0e  the call-time font SIZE
    0, 0, 0, 0, //      +0x10 +0x12 +0x14 +0x16
    0, //            +0x18  style
    -1, //           +0x1a
    -1, //           +0x1c
    1, 1, //         +0x1e +0x20
];

/// The MarkerFelt postlude (BOTH felt sites, byte-identical):
/// `+0x0e = 36`, `+0x12 = 45`, `+0x14 = 1`, `+0x18 |= 0x10`
/// (1120:043a..0x0449; 1190:065f..0x067d). The decomp's reading of these
/// as dialog width/height/visible/style (decomp/src/auth/
/// registration.cpp StateDump) is carried as the working gloss —
/// VM-CAPTURE round 86 (what READS +0x0e/+0x12/+0x14/+0x18 after the
/// create is the runtime-linked font factory; the Times twin's
/// (14/0/0/0) postlude fits no simple rect gloss).
pub const POSTLUDE_MARKERFELT: [(usize, i16); 3] = [(7, 36), (9, 45), (10, 1)];
/// The style-word OR mask of the same postlude (`or word ptr [+0x18],
/// 0x10` @1120:0449 / 1190:067d).
pub const POSTLUDE_STYLE_OR: i16 = 0x10;

/// The Times twin postlude (FUN_1190_0442-band, the felt pair's mirror):
/// `+0x18 = 0`, `+0x0e = 14`, `+0x12 = 0`, `+0x14 = 0`
/// (1190:055c..0x0596) — 14 = the Times-14 point size the port's
/// caption pen already carries (hwh_assets::tnr14_adv, FONT-LAW §5 v4).
pub const POSTLUDE_TIMES_SIZE: i16 = 14;

/// The port-side consumer of the face: the full-ASCII MarkerFelt atlas
/// (`fonts/Marker Felt.ttf` rasterized at the strip-measured size 14,
/// FONT-LAW §5 v3) behind `Face::MarkerFelt`. This is the corpus's
/// declared binding: engine face string → port atlas.
pub const PORT_FACE: Face = Face::MarkerFelt;

#[cfg(test)]
mod tests {
    use super::*;

    /// The face string is byte-exact and lives at exactly two DGROUP
    /// sites (file offsets per FACE_NAME_SITES).
    #[test]
    fn face_name_is_the_engine_string() {
        assert_eq!(FACE_NAME.as_bytes(), b"MarkerFeltThin-Plain");
        assert_eq!(FACE_NAME.len(), 20);
        // the corrected file offsets (FONT-LAW's 0x8f64c cite was off by
        // one — 'M' at 0x8f64b).
        assert_eq!(FACE_NAME_SITES[1].2, 0x8f64b);
        assert_eq!(FACE_NAME_SITES[0].2, 0x8e6f8);
    }

    /// The census: exactly 12 CreateFont sites — 9 Times, 2
    /// MarkerFeltThin-Plain, 1 dynamic — all through slot +0x138 with 8
    /// argument bytes.
    #[test]
    fn createfont_census_is_locked() {
        assert_eq!(CREATEFONT_SITES.len(), 12);
        let felt = CREATEFONT_SITES
            .iter()
            .filter(|s| s.face == SiteFace::MarkerFeltThinPlain)
            .count();
        let times =
            CREATEFONT_SITES.iter().filter(|s| s.face == SiteFace::Times).count();
        let param = CREATEFONT_SITES.iter().filter(|s| s.face == SiteFace::Param).count();
        assert_eq!((felt, times, param), (2, 9, 1));
        assert_eq!(CREATEFONT_SLOT, 0x138);
        assert_eq!(CREATEFONT_ARG_BYTES, 8);
        assert_eq!(ENGINE_API_PTR, 0x4f0c);
        // the two felt sites' exact addresses (the doc's evidence chain).
        assert_eq!(CREATEFONT_SITES[6], CreateFontSite {
            call: (0x1120, 0x0432),
            face_push: (0x1120, 0x0425),
            face: SiteFace::MarkerFeltThinPlain,
        });
        assert_eq!(CREATEFONT_SITES[10], CreateFontSite {
            call: (0x1190, 0x0657),
            face_push: (0x1190, 0x0649),
            face: SiteFace::MarkerFeltThinPlain,
        });
    }

    /// The call-time template both felt sites build (immediate-locked).
    #[test]
    fn template_call_time_fill_is_locked() {
        assert_eq!(TEMPLATE_CALL_TIME.len(), 17);
        assert_eq!(TEMPLATE_CALL_TIME[7], 9, "+0x0e = the call-time SIZE");
        assert_eq!(&TEMPLATE_CALL_TIME[3..6], &[-1, -1, -1]);
        assert_eq!(TEMPLATE_CALL_TIME[12], 0, "style starts 0");
        assert_eq!(&TEMPLATE_CALL_TIME[13..14], &[-1]);
        assert_eq!(TEMPLATE_CALL_TIME[14], -1);
        assert_eq!(&TEMPLATE_CALL_TIME[15..17], &[1, 1]);
    }

    /// The postlude pair law: felt (36/45/1/|0x10), Times (14/0/0/0).
    #[test]
    fn postlude_pair_law_is_locked() {
        assert_eq!(POSTLUDE_MARKERFELT, [(7, 36), (9, 45), (10, 1)]);
        assert_eq!(POSTLUDE_STYLE_OR, 0x10);
        assert_eq!(POSTLUDE_TIMES_SIZE, 14);

        // apply the felt postlude to the call-time template.
        let mut t = TEMPLATE_CALL_TIME;
        for (i, v) in POSTLUDE_MARKERFELT {
            t[i] = v;
        }
        t[12] |= POSTLUDE_STYLE_OR;
        assert_eq!(t[7], 36);
        assert_eq!(t[9], 45);
        assert_eq!(t[10], 1);
        assert_eq!(t[12], 0x10);

        // the Times twin differs in every postlude word.
        let mut s = TEMPLATE_CALL_TIME;
        s[12] = 0;
        s[7] = POSTLUDE_TIMES_SIZE;
        s[9] = 0;
        s[10] = 0;
        assert_eq!((s[7], s[9], s[10], s[12]), (14, 0, 0, 0));
    }

    /// The port binding: the corpus atlas for the overlay face is
    /// `Face::MarkerFelt` and covers full printable ASCII — the consumer
    /// gate for hwh-host's overlay draw.
    #[test]
    fn port_face_atlas_covers_printable_ascii() {
        let atlas = PORT_FACE.atlas();
        for code in 32..=126u8 {
            assert!(atlas.glyph(code).is_some(), "code {code} covered");
        }
        assert_eq!(atlas.count(), 95);
    }
}
