//! hwh-assets — resource forks, Im08 sprites, palette, audio, text resources.
//!
//! Ports of the proven decoders in `hollywood-asset-dumper/src/`, extended with
//! the metadata the engine needs (anchors, masks). Formats documented at each
//! module; bit-level verification against `extracted/` in tests.

pub mod byter;
pub mod im08;
pub mod mac_roman;
pub mod packbits;
pub mod pngenc;
pub mod palette;
pub mod region;
pub mod rsrc;
pub mod snd;
pub mod textres;

pub use im08::Im08Image;
pub use palette::{Palette256, Rgb};
pub use rsrc::ResourceLibrary;
pub use snd::Pcm;

impl ResourceLibrary {
    /// The master 256-color palette: `MAIN.RF` clut ID 999, shared by all forks.
    pub fn clut999(&self) -> Option<Palette256> {
        let data = self.resource(b"clut", 999)?;
        palette::decode_clut(data)
    }

    /// Decoded Im08 sprite.
    pub fn im08(&self, type_code: &[u8; 4], id: i16) -> Option<Im08Image> {
        im08::decode(self.resource(type_code, id)?)
    }

    /// Decoded PCM for a `snd ` resource.
    pub fn snd(&self, id: i16) -> Option<Pcm> {
        snd::decode(self.resource(b"snd ", id)?)
    }

    /// Decoded STR# entries for a resource id.
    pub fn strs(&self, id: i16) -> Option<Vec<String>> {
        textres::decode_str_array(self.resource(b"STR#", id)?)
    }
}
