// law: port-authored glue (ticket 004 §2 lib.rs spec) over the ported law
// modules. Opens the asset store: MAIN.RF clut 999 → palette realization
// exactly once (palette.rs header for the realization law; README.md:84-90
// for the outcome). Consumption-law seam: ResProxyLoad FUN_10c0_0667
// (MAIN16) resolves the 12-fourcc proxy chain — decomp/src/engine/
// scene_composition.cpp:261-266 — here reduced to typed lookups by
// (stem, fourcc, id), which is all P0 needs.
#![allow(dead_code)]

pub mod actn;
pub mod bltd;
pub mod byter;
pub mod cast;
pub mod clut;
pub mod glyph_atlas;
pub mod faces;
pub mod idea;
pub mod im08;
pub mod mac_roman;
pub mod packbits;
pub mod palette;
pub mod png;
pub mod region;
pub mod rf;
pub mod scene;
pub mod tables;
pub mod snd;
pub mod sfx;
pub mod soundclock;
pub mod text;
pub mod tnr14_adv;
pub mod wav;

pub use glyph_atlas::{GlyphAtlas, GlyphRec};
pub use im08::Im08Image;
pub use palette::Rgb;
pub use region::QdRegion;
pub use rf::Resource;
pub use soundclock::SoundClock;
pub use wav::WavData;

use std::path::{Path, PathBuf};

/// A parsed .RF resource fork: the file bytes plus its resource map.
pub struct RfFile {
    pub data: Vec<u8>,
    pub resources: Vec<Resource>,
}

impl RfFile {
    pub fn open(path: &Path) -> Result<RfFile, String> {
        let data = std::fs::read(path)
            .map_err(|e| format!("cannot read {}: {}", path.display(), e))?;
        let resources = rf::parse_resource_map(&data)?;
        Ok(RfFile { data, resources })
    }

    /// First resource of `type_code` with `id` (dumper semantics).
    pub fn find(&self, type_code: &str, id: i16) -> Option<&Resource> {
        self.resources
            .iter()
            .find(|r| r.type_code == type_code && r.id == id)
    }

    pub fn data_of(&self, res: &Resource) -> Option<Vec<u8>> {
        rf::read_resource_data(&self.data, res)
    }
}

/// The P0 asset store: repo root in, decoded assets out.
pub struct Assets {
    iso_dir: PathBuf, // the directory holding the .RF files (repo_root/iso_extract)
    realized: [Rgb; 256],
    root: PathBuf, // the decompiled repo root (golden/ oracle inputs live here)
}

impl Assets {
    /// Open the asset store. `root` is the decompiled repo root (contains
    /// `iso_extract/`). Loads MAIN.RF clut 999 and realizes the palette
    /// exactly once.
    pub fn open(root: &Path) -> Result<Assets, String> {
        let iso_dir = root.join("iso_extract");
        let main_rf = iso_dir.join("MAIN.RF");
        if !main_rf.exists() {
            return Err(format!(
                "MAIN.RF not found at {} — set HWH_ROOT to the hwh-decompiled repo root",
                main_rf.display()
            ));
        }
        let clut = clut::get_clut(&main_rf, 999)
            .ok_or_else(|| "clut 999 not found or undecodable in MAIN.RF".to_string())?;
        Ok(Assets {
            iso_dir,
            realized: palette::realize(&clut),
            root: root.to_path_buf(),
        })
    }

    /// The realized palette (256 entries). This is the rendering truth.
    pub fn realized(&self) -> &[Rgb; 256] {
        &self.realized
    }

    /// THE CAPTION/TEXT FACE (FONT-LAW.md §5 v4): Times New Roman 14 —
    /// the owner's 2026-11-07 call ("something like Garamond or Times"),
    /// matching the session's own extracted glyph masks (two-story 'a')
    /// and the capline strip widths within 1% (three sentences). The
    /// embedded `fonts/font-times14.bin` (gen_times14_atlas.py) replaces
    /// the frozen `font.bin` loader — that file's GLYPH bits are a casual
    /// single-story face despite its times14 filename (ASCII-art proof in
    /// FONT-LAW.md §5 v4); it stays on disk untouched as the historical
    /// artifact. The atlas's trailing advances are the SAME natural law
    /// as `tnr14_adv` (PIL getlength × 0.99), so the pen and the atlas
    /// table can never disagree. A decode failure is a format-law bug,
    /// carried as the error string.
    pub fn font_atlas(&self) -> Result<GlyphAtlas, String> {
        static ATLAS: std::sync::LazyLock<Result<GlyphAtlas, String>> =
            std::sync::LazyLock::new(|| GlyphAtlas::decode(include_bytes!("../fonts/font-times14.bin")));
        ATLAS.clone()
    }


    /// Parse one resource fork by stem, e.g. `rf("SCENES1")` → `SCENES1.RF`.
    pub fn rf(&self, stem: &str) -> Result<RfFile, String> {
        RfFile::open(&self.iso_dir.join(format!("{}.RF", stem)))
    }

    /// Decode an Im08 sprite by (stem, id). Indices stay RAW (0 = drawn
    /// black via the blit translate, 255 = transparent) — see im08 module header.
    pub fn im08(&self, stem: &str, id: i16) -> Option<Im08Image> {
        let file = self.rf(stem).ok()?;
        let res = file.find("Im08", id)?;
        let data = file.data_of(res)?;
        im08::decode(&data)
    }

    /// Decode a `snd ` resource by (stem, id) to PCM-ready WavData.
    pub fn snd(&self, stem: &str, id: i16) -> Option<WavData> {
        let file = self.rf(stem).ok()?;
        let res = file.find("snd ", id)?;
        let data = file.data_of(res)?;
        snd::decode(&data)
    }

    /// Decode an `ACTN` action-script resource by (stem, id) — format v3
    /// byte-exact (actn.rs module header; readout 000 §2.1). The
    /// fourcc-surface peer of `im08`/`snd`: same (stem, id) lookup shape.
    pub fn actn(&self, stem: &str, id: i16) -> Option<actn::ActnScript> {
        let file = self.rf(stem).ok()?;
        let res = file.find("ACTN", id)?;
        let data = file.data_of(res)?;
        actn::decode(&data).ok()
    }
}
