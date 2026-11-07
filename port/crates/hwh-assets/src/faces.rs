// law: port/docs/FONT-LAW.md (2026-11-06 round 20/21). The
// executables' own tables: HH16 ConfigureGPortModule @0x718f6 maps
// Mac {Monaco, Geneva, Chicago, Helvetica, "New York", Times} to Win
// {MS Sans Serif, Courier New, Arial, MS Serif}; MAIN16.DLL draws
// Times × 9 sites + MarkerFeltThin-Plain (the handwriting face);
// UNLOCK.EXE's key dialog is Arial/COMBOBOX. "Comic Sans" appears in
// no shipped binary — the rounded 10px carve's engine-side name is
// [VERIFY].
//
// This module embeds the session-carved corpus (the frozen atlas
// format; see glyph_atlas.rs) and binds each Face to its bin. The
// bins are bitmaps carved from original captures — ground truth for
// every glyph they carry; the GUI previously loaded these from the
// gitignored golden/ tree at runtime (app.rs), which made the port
// unrunnable without the capture tree. Embedded = self-contained.
//
// Corpus (10 bins, 94,665 B after de-duplicating font.bin ≡
// font-times14-carvedadv, md5 d722d61466):
//   font.bin               95/95  Times-14 serif (the frozen default)
//   font-comicsans-10px    95/95  the rounded 10px face [VERIFY name]
//   font-helv12-bold       95/95  bold sans, 18-row window
//   font-helv12-bold-10px  95/95  the bold sans, 10px carve
//   font-helv12-bold-11px  95/95  the bold sans, 11px carve
//   font-helv12-bold-14px  95/95  the bold sans, 14px carve
//   font-helv13-s090       95/95  clean sans, ~90% scale variant
//   font-editor-specimen   94/95  the square UI face, wide carve
//   font_specimen          74/95  the square UI face [VERIFY: Chicago]
//   font_editor            25/95  partial editor carve (reference)

use crate::GlyphAtlas;
use std::sync::LazyLock;

/// Every face's decoded atlas, built once.
struct Corpus {
    times: GlyphAtlas,
    mini: GlyphAtlas,
    helv_bold: GlyphAtlas,
    helv_bold_10: GlyphAtlas,
    helv_bold_11: GlyphAtlas,
    helv_bold_14: GlyphAtlas,
    helv: GlyphAtlas,
    system_wide: GlyphAtlas,
    system: GlyphAtlas,
    editor_partial: GlyphAtlas,
    marker_felt: GlyphAtlas,
}

impl Corpus {
    fn new() -> Corpus {
        fn dec(bytes: &'static [u8]) -> GlyphAtlas {
            GlyphAtlas::decode(bytes).expect("embedded font bin decodes")
        }
        Corpus {
            times: dec(include_bytes!("../fonts/font.bin")),
            mini: dec(include_bytes!("../fonts/font-comicsans-10px.bin")),
            helv_bold: dec(include_bytes!("../fonts/font-helv12-bold.bin")),
            helv_bold_10: dec(include_bytes!("../fonts/font-helv12-bold-10px.bin")),
            helv_bold_11: dec(include_bytes!("../fonts/font-helv12-bold-11px.bin")),
            helv_bold_14: dec(include_bytes!("../fonts/font-helv12-bold-14px.bin")),
            helv: dec(include_bytes!("../fonts/font-helv13-s090.bin")),
            system_wide: dec(include_bytes!("../fonts/font-editor-specimen.bin")),
            system: dec(include_bytes!("../fonts/font_specimen.bin")),
            editor_partial: dec(include_bytes!("../fonts/font_editor.bin")),
            marker_felt: dec(include_bytes!("../fonts/font-markerfelt-capline.bin")),
        }
    }
}

static CORPUS: LazyLock<Corpus> = LazyLock::new(Corpus::new);

/// One carve of one typeface from the session corpus.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Face {
    /// Times-14 serif — MAIN16's workhorse face, the frozen `font.bin`.
    Times,
    /// The rounded 10px face (session name "comic sans"; the engine-side
    /// name is [VERIFY] — no shipped binary carries it).
    Mini,
    /// Helvetica bold, the 18-row window carve.
    HelvBold,
    /// Helvetica bold at the 10px carve.
    HelvBold10,
    /// Helvetica bold at the 11px carve.
    HelvBold11,
    /// Helvetica bold at the 14px carve.
    HelvBold14,
    /// The clean sans at ~90% scale (the GUI's chrome face).
    Helv,
    /// The square UI face, wide carve (editor specimen; 94 glyphs).
    SystemWide,
    /// The square UI face, compact carve (74 glyphs; the Mac UI-font
    /// candidate [VERIFY: Chicago]).
    System,
    /// The partial editor carve (25 glyphs; reference only).
    EditorPartial,
    /// The felt-pen TEXT OVERLAY face (MarkerFeltThin-Plain, MAIN16.DLL
    /// @0x8f64c — the overlay feature's font, NOT the caption face;
    /// owner 2026-11-07: captions are the serif font.bin "related to
    /// Times"). Full ASCII rasterized from the owner's
    /// `fonts/Marker Felt.ttf` at the strip-measured size 14 with hmtx
    /// advances (evidence/gen_markerfelt_atlas.py; supersedes the
    /// round-24 strip carve).
    MarkerFelt,
}

impl Face {
    /// The decoded atlas (all faces decode once, lazily, on first use).
    pub fn atlas(self) -> &'static GlyphAtlas {
        let c = &*CORPUS;
        match self {
            Face::Times => &c.times,
            Face::Mini => &c.mini,
            Face::HelvBold => &c.helv_bold,
            Face::HelvBold10 => &c.helv_bold_10,
            Face::HelvBold11 => &c.helv_bold_11,
            Face::HelvBold14 => &c.helv_bold_14,
            Face::Helv => &c.helv,
            Face::SystemWide => &c.system_wide,
            Face::System => &c.system,
            Face::EditorPartial => &c.editor_partial,
            Face::MarkerFelt => &c.marker_felt,
        }
    }
}
