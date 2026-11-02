// law: hollywood-asset-dumper/src/rsrc.rs:114-143 (`get_clut`) — clut
// resource → [Rgb; 256], ported near-1:1. Resource layout: 8-byte clut
// header (u16be seed @0, u16be flags @2, u16be count−1 @6) then 8-byte
// entries (value u16be, R/G/B u16be each — take the high byte).
// The master palette is clut 999 in MAIN.RF, shared across all .RF files
// (README.md §How colors work). No decomp FUN id (UNMAIN16 manager layer
// unannotated — see rf.rs header).

use crate::byter;
use crate::palette::Rgb;
use std::path::Path;

/// Load the clut (color lookup table) resource with the given ID from a .RF file.
/// Returns 256 RGB colors, or None if not found.
pub fn get_clut(rf_path: &Path, want_id: i16) -> Option<[Rgb; 256]> {
    let data = std::fs::read(rf_path).ok()?;
    let resources = crate::rf::parse_resource_map(&data).ok()?;
    let res = resources
        .iter()
        .find(|r| r.type_code == "clut" && r.id == want_id)?;
    let clut_data = crate::rf::read_resource_data(&data, res)?;

    if clut_data.len() < 8 {
        return None;
    }
    let count = (byter::u16be_at(&clut_data, 6)? as usize) + 1;
    let mut pal = [Rgb::default(); 256];
    for (c, entry) in pal.iter_mut().take(count.min(256)).enumerate() {
        let off = 8 + c * 8;
        if off + 8 > clut_data.len() {
            break;
        }
        // entry: value(u16), R(u16), G(u16), B(u16) — all big-endian
        let r = byter::u16be_at(&clut_data, off + 2).unwrap();
        let g = byter::u16be_at(&clut_data, off + 4).unwrap();
        let b = byter::u16be_at(&clut_data, off + 6).unwrap();
        *entry = Rgb {
            r: (r >> 8) as u8,
            g: (g >> 8) as u8,
            b: (b >> 8) as u8,
        };
    }
    Some(pal)
}
