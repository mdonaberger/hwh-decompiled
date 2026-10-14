//! hwh-assets — resource forks, Im08 sprites, palette, audio, text resources.
//!
//! Ports of the proven decoders in `hollywood-asset-dumper/src/`, extended with
//! the metadata the engine needs (anchors, masks). Formats documented at each
//! module; bit-level verification against `extracted/` in tests.

pub mod actn;
pub mod byter;
pub mod db;
pub mod im08;
pub mod mac_roman;
pub mod packbits;
pub mod pngenc;
pub mod palette;
pub mod region;
pub mod resproxy;
pub mod rsrc;
pub mod snd;
pub mod spot;
pub mod textres;

pub use im08::Im08Image;
pub use palette::{Palette256, Rgb};
pub use rsrc::ResourceLibrary;
pub use snd::Pcm;
pub use spot::{Spot, SpotRegistry};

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

    /// A background's spot registry: the background's `spt#` resource lists
    /// `spot` resource ids — format (verified on MAIN.RF spt# 0/1):
    /// `u8 count, u8 pad, count × u16be spot-id`. Each spot's data + name
    /// come from the `spot` type. Mirrors the original's LoadSpotList_2
    /// (seg 10a0, "Couldn_t_find_spot_resource").
    pub fn spots(&self, id: i16) -> Option<SpotRegistry> {
        let data = self.resource(b"spt#", id)?;
        if data.len() < 2 || data[1] != 0 {
            return None;
        }
        let n = data[0] as usize;
        if 2 + n * 2 > data.len() {
            return None;
        }
        let mut spots = Vec::with_capacity(n);
        for i in 0..n {
            let sid = i16::from_be_bytes([data[2 + 2 * i], data[3 + 2 * i]]);
            let sdata = self.resource(b"spot", sid)?;
            let name = self.resource_name(b"spot", sid).unwrap_or_else(|| sid.to_string());
            spots.push(spot::Spot::decode(&name, sdata)?);
        }
        Some(SpotRegistry::from_spots(spots))
    }
}
