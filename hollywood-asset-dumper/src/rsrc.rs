//! Mac resource fork (.RF) parser.
//!
//! Format: classic Mac OS resource file. The header (first 256 bytes) gives
//! data-offset, map-offset, data-length, map-length. The resource map contains
//! a type list, each type pointing to a reference list of individual resources.

use crate::byter;
use std::path::Path;

/// A single resource found in a .RF file.
pub struct Resource {
    pub type_code: String, // 4-char type, e.g. "Im08", "snd ", "TEXT"
    pub id: i16,
    pub name: String,   // resource name (mac_roman decoded), or the ID as string
    pub data_offset: usize, // offset into the file where the resource data starts (after the 4-byte length prefix)
    pub data_len: usize,
}

/// Parse the resource map of a .RF file, returning all resources.
pub fn parse_resource_map(data: &[u8]) -> Result<Vec<Resource>, String> {
    if data.len() < 256 {
        return Err("file too small for resource header".into());
    }
    let data_offset = byter::u32be_at(data, 0).unwrap() as usize;
    let map_offset = byter::u32be_at(data, 4).unwrap() as usize;
    if map_offset == 0 || map_offset >= data.len() {
        return Err("invalid resource map offset".into());
    }

    let res_map = &data[map_offset..];
    if res_map.len() < 28 {
        return Err("resource map too small".into());
    }

    // At map+24: type_list_offset and name_list_offset (both u16be, relative to map start).
    let type_list_offset = byter::u16be_at(res_map, 24).unwrap() as usize;
    let name_list_offset = byter::u16be_at(res_map, 26).unwrap() as usize;

    // type_list_offset points to: u16 count_minus_1, then entries.
    let num_types = (byter::u16be_at(res_map, type_list_offset).unwrap() as usize) + 1;
    let type_start = type_list_offset + 2;

    let mut resources = Vec::new();
    for i in 0..num_types {
        let entry_off = type_start + i * 8;
        if entry_off + 8 > res_map.len() {
            break;
        }
        let t_code = &res_map[entry_off..entry_off + 4];
        let type_code = String::from_utf8_lossy(t_code).into_owned();
        let num_res = byter::u16be_at(res_map, entry_off + 4).unwrap() as usize; // count minus 1
        let ref_list_offset = byter::u16be_at(res_map, entry_off + 6).unwrap() as usize;

        let ref_start = type_list_offset + ref_list_offset;
        for r in 0..=num_res {
            let ref_off = ref_start + r * 12;
            if ref_off + 12 > res_map.len() {
                break;
            }
            let res_id = byter::i16be_at(res_map, ref_off).unwrap();
            let name_off = byter::u16be_at(res_map, ref_off + 2).unwrap();
            // Ref-list entry (12 bytes): id(i16) name_off(u16) attrs(u8) data_offset_high(u8) data_offset_low(u16) reserved(u16).
            // The data offset is a 3-byte big-endian value split across bytes [4..7].
            let dhi = res_map[ref_off + 5] as u32;
            let dlo = byter::u16be_at(res_map, ref_off + 6).unwrap() as u32;
            let res_data_offset = ((dhi << 16) | dlo) as usize;

            // Resolve the resource name.
            let name = if name_off != 0xFFFF {
                let name_abs = name_list_offset + name_off as usize;
                if name_abs < res_map.len() {
                    let len = res_map[name_abs] as usize;
                    crate::mac_roman::decode(&res_map[name_abs + 1..name_abs + 1 + len.min(res_map.len() - name_abs - 1)])
                } else {
                    res_id.to_string()
                }
            } else {
                res_id.to_string()
            };

            // The resource data blob: at (data_offset + res_data_offset) there is a
            // 4-byte big-endian length prefix, then the data itself.
            let abs = data_offset + res_data_offset;
            let (d_off, d_len) = if abs + 4 <= data.len() {
                let len = byter::u32be_at(data, abs).unwrap() as usize;
                (abs + 4, len.min(data.len() - abs - 4))
            } else {
                (abs, 0)
            };

            resources.push(Resource {
                type_code: type_code.clone(),
                id: res_id,
                name,
                data_offset: d_off,
                data_len: d_len,
            });
        }
    }

    Ok(resources)
}

/// Read the raw bytes of a resource from the file data.
pub fn read_resource_data(file_data: &[u8], res: &Resource) -> Option<Vec<u8>> {
    if res.data_offset + res.data_len > file_data.len() {
        return None;
    }
    Some(file_data[res.data_offset..res.data_offset + res.data_len].to_vec())
}

/// Load the clut (color lookup table) resource with the given ID from a .RF file.
/// Returns 256 RGB colors, or None if not found.
pub fn get_clut(rf_path: &Path, want_id: i16) -> Option<[crate::palette::Rgb; 256]> {
    let data = std::fs::read(rf_path).ok()?;
    let resources = parse_resource_map(&data).ok()?;
    let res = resources
        .iter()
        .find(|r| r.type_code == "clut" && r.id == want_id)?;
    let clut_data = read_resource_data(&data, res)?;

    if clut_data.len() < 8 {
        return None;
    }
    let count = (byter::u16be_at(&clut_data, 6)? as usize) + 1;
    let mut pal = [crate::palette::Rgb::default(); 256];
    for c in 0..count.min(256) {
        let off = 8 + c * 8;
        if off + 8 > clut_data.len() {
            break;
        }
        // entry: value(u16), R(u16), G(u16), B(u16) — all big-endian
        let r = byter::u16be_at(&clut_data, off + 2).unwrap();
        let g = byter::u16be_at(&clut_data, off + 4).unwrap();
        let b = byter::u16be_at(&clut_data, off + 6).unwrap();
        pal[c] = crate::palette::Rgb {
            r: (r >> 8) as u8,
            g: (g >> 8) as u8,
            b: (b >> 8) as u8,
        };
    }
    Some(pal)
}
