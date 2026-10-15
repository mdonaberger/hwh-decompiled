//! Mac resource fork (.RF) parser.
//!
//! Ported from `hollywood-asset-dumper/src/rsrc.rs` (proven against the game's
//! forks). Format: classic Mac OS resource file. The header (first 256 bytes)
//! gives data-offset, map-offset, data-length, map-length. The resource map
//! contains a type list, each type pointing to a reference list of individual
//! resources.

use crate::byter;
use std::collections::HashMap;
use std::path::{Path, PathBuf};

/// A single resource found in a .RF file.
#[derive(Clone)]
pub struct Resource {
    pub type_code: String, // 4-char type, e.g. "Im08", "snd ", "TEXT"
    pub id: i16,
    pub name: String,       // resource name (mac_roman decoded), or the ID as string
    pub data_offset: usize, // offset into the file where the resource data starts (after the 4-byte length prefix)
    pub data_len: usize,
}

/// Decode the name list entry at `name_offset` (relative to the map's name
/// list start): u8 length + mac_roman bytes. Returns None if unset/invalid.
pub fn decode_resource_name(res_map: &[u8], name_list_offset: usize, name_offset: u16) -> Option<String> {
    if name_offset == 0xFFFF {
        return None;
    }
    let base = name_list_offset + name_offset as usize;
    let len = *res_map.get(base)? as usize;
    let bytes = res_map.get(base + 1..base + 1 + len)?;
    Some(crate::mac_roman::decode(bytes))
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
            // Ref-list entry (12 bytes): id(i16) name_off(u16) attrs(u8)
            // data_offset_high(u8) data_offset_low(u16) reserved(u16).
            // The data offset is a 3-byte big-endian value split across bytes [4..7].
            let dhi = res_map[ref_off + 5] as u32;
            let dlo = byter::u16be_at(res_map, ref_off + 6).unwrap() as u32;
            let res_data_offset = ((dhi << 16) | dlo) as usize;

            // Resolve the resource name.
            let name = if name_off != 0xFFFF {
                let name_abs = name_list_offset + name_off as usize;
                if name_abs < res_map.len() {
                    let len = res_map[name_abs] as usize;
                    crate::mac_roman::decode(
                        &res_map[name_abs + 1..name_abs + 1 + len.min(res_map.len() - name_abs - 1)],
                    )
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

/// A loaded set of .RF forks with a type+id → resource index.
pub struct ResourceLibrary {
    files: Vec<(PathBuf, Vec<u8>)>,
    index: HashMap<(String, i16), usize>, // (type, id) -> index into `resources`
    resources: Vec<(usize, Resource)>,    // (file index, resource)
}

impl ResourceLibrary {
    /// Load every `*.RF` file in `dir` (non-recursive).
    pub fn load_dir(dir: &Path) -> Result<Self, String> {
        let mut files = Vec::new();
        let mut resources = Vec::new();
        let mut index = HashMap::new();

        let mut entries: Vec<PathBuf> = std::fs::read_dir(dir)
            .map_err(|e| format!("read_dir {}: {e}", dir.display()))?
            .filter_map(|e| e.ok().map(|e| e.path()))
            .filter(|p| {
                p.extension()
                    .map(|e| e.eq_ignore_ascii_case("rf"))
                    .unwrap_or(false)
            })
            .collect();
        entries.sort();
        if entries.is_empty() {
            return Err(format!("no .RF files in {}", dir.display()));
        }

        for path in entries {
            let data = std::fs::read(&path).map_err(|e| format!("read {}: {e}", path.display()))?;
            let parsed = parse_resource_map(&data)
                .map_err(|e| format!("{}: {e}", path.display()))?;
            let fi = files.len();
            for res in parsed {
                index.entry((res.type_code.clone(), res.id)).or_insert(resources.len());
                resources.push((fi, res));
            }
            files.push((path, data));
        }

        Ok(Self { files, index, resources })
    }

    /// Raw bytes of the first resource with this type+id (search order: sorted paths).
    pub fn resource(&self, type_code: &[u8; 4], id: i16) -> Option<&[u8]> {
        self.lookup(type_code, id).map(|(_, data)| data)
    }

    /// Like [`resource`], but also returns the owning fork's path — needed when
    /// multiple forks carry the same type+id (e.g. Im08 9 exists in several).
    pub fn lookup(&self, type_code: &[u8; 4], id: i16) -> Option<(&Path, &[u8])> {
        let key = (String::from_utf8_lossy(type_code).into_owned(), id);
        let &ri = self.index.get(&key)?;
        let (fi, res) = &self.resources[ri];
        let (path, data) = &self.files[*fi];
        let start = res.data_offset;
        let end = start + res.data_len;
        if end > data.len() {
            return None;
        }
        Some((path.as_path(), &data[start..end]))
    }

    /// Decoded name-table name of a resource (empty string if unset).
    pub fn resource_name(&self, type_code: &[u8; 4], id: i16) -> Option<String> {
        let key = (String::from_utf8_lossy(type_code).into_owned(), id);
        let &ri = self.index.get(&key)?;
        let (_, res) = &self.resources[ri];
        Some(res.name.clone())
    }

    /// All resources of a given type across forks, sorted by id.
    pub fn resources_of_type(&self, type_code: &str) -> Vec<(i16, &[u8])> {
        let mut out: Vec<(i16, &[u8])> = self
            .resources
            .iter()
            .filter(|(_, r)| r.type_code == type_code)
            .map(|(fi, r)| {
                let (_, data) = &self.files[*fi];
                let start = r.data_offset;
                let end = (start + r.data_len).min(data.len());
                (r.id, &data[start..end])
            })
            .collect();
        out.sort_by_key(|(id, _)| *id);
        out.dedup_by_key(|(id, _)| *id);
        out
    }

    /// Look up an ACTR (actor roster) resource by its default character
    /// name, returning the resource id — which IS the sprite family id
    /// (ticket 016 slice 31: ACTR 15 "Susan", 16 "Gary", 20 "Stella",
    /// 11 "Gus"; the MAIN16 consumer pushes the name + 'ACTR' and uses
    /// id×100 as the sprite-id base).
    pub fn actr_by_name(&self, name: &str) -> Option<i16> {
        self.resources
            .iter()
            .filter(|(_, r)| r.type_code == "ACTR" && r.name == name)
            .map(|(_, r)| r.id)
            .next()
    }

    pub fn fork_names(&self) -> Vec<String> {
        self.files
            .iter()
            .map(|(p, _)| p.display().to_string())
            .collect()
    }

    /// Helper for SpriteCache: fetch raw bytes of an Im08 resource by id.
    pub fn get_sprite_data(&self, id: u32) -> Option<&[u8]> {
        self.resource(b"Im08", id as i16)
    }
}

impl ResourceLibrary {
    /// Directory dump: every non-Im08 type with sizes/names, plus the
    /// named Im08 entries — the composite-cel member structure lives in
    /// the named non-Im08 types.
    pub fn dump_types(&self) {
        for tc in [b"EXPR", b"POSE", b"MOOD", b"ACTR"] {
            let rs: Vec<&Resource> = self.resources.iter()
                .map(|(_, r)| r)
                .filter(|r| r.type_code.as_bytes() == &tc[..])
                .collect();
            println!("-- {} x {}", std::str::from_utf8(tc).unwrap(), rs.len());
            for r in &rs {
                println!("   id {} name {:?} len {}", r.id, r.name, r.data_len);
            }
        }
        let mut last = String::new();
        let mut n = 0u32;
        for (_, r) in self.resources.iter() {
            if r.type_code != "Im08" {
                if r.type_code != last {
                    println!("── type {}", r.type_code);
                    last = r.type_code.clone();
                }
                n += 1;
                println!("   id {} name {:?} len {}", r.id, r.name, r.data_len);
            }
        }
        if n == 0 {
            println!("(no non-Im08 resources)");
        }
        let mut im: Vec<&Resource> = self.resources.iter().map(|(_, r)| r).filter(|r| r.type_code == "Im08").collect();
        im.sort_by_key(|r| r.id);
        let named: Vec<_> = im.iter().filter(|r| r.name != r.id.to_string()).collect();
        println!("Im08 total {} named {}", im.len(), named.len());
        for r in named.iter() {
            println!("  Im08 {} name={:?}", r.id, r.name);
        }
    }
}

impl ResourceLibrary {
    /// The ids carrying a type code (sorted).
    pub fn ids(&self, type_code: &[u8; 4]) -> Vec<i16> {
        let mut v: Vec<i16> = self
            .resources
            .iter()
            .map(|(_, r)| r)
            .filter(|r| r.type_code.as_bytes() == type_code)
            .map(|r| r.id)
            .collect();
        v.sort();
        v
    }
}
