// law: the CAST DATABASE resources — ACTR (per-design kid rows, id =
// design), POSE (per-design pose→variant rows, id = design×100 + pose) and
// EXPR (per-design mood overlay rows, id = design×100 + mood) — decoded
// from the four ACTORS RFs of iso_extract/MAIN.RF family (readout
// scout-cast §1/§2, 2026-11-05, byte-verified on the full corpus this run;
// the proxy-chain law: ResProxyLoad FUN_10c0_0667 carries ACTR/POSE/EXPR in
// the 12-fourcc chain — decomp/src/engine/scene_composition.cpp:261-266).
//
// Wire formats (BE; every row exact-consumption, verified on all rows):
//
//   ACTR  id 1..22 (contiguous cross-stem: ACTORS1 1-10, ACTORS2 11-15,
//         ACTORS3 16-18, ACTORS4 19-22; id = the kid's sprite-family
//         DESIGN):
//     u16be L; u8 nameBytes[L-2]; 12 × u16be words;   total = L + 24
//     nameBytes: NUL-padded C string (mac_roman).
//     words: gender, body, voice, poseGroup, 1, {0|1}, 0, defaultRole,
//            hobbyId, 4, 20, facing0. Round 43 (W11Hunt): word 7 = the
//     design's DEFAULT ROLE (demo.hhi's Char blocks copy it verbatim
//     12/12 — Gus 9 student, Gary 7 rock star); word 11 = the DB
//     initializer of actor-token field35 (ActorTokenInit copies DB+0x1e
//     → tok; the plain-vs-+50-mirror band selector — ACTORS1 10/10
//     authored as the POSE-facing complement, POSE.facing + w12 = 3;
//     clobbered before every staged draw, golden-proven).
//
//   POSE  id = design×100 + pose (pose 0..3; 4 rows × 22 designs):
//     u16be facing; u16be x; u16be nameLen; u8 stored[nameLen-2];
//     total = nameLen + 4.
//     nameLen carries the ACTN-l2-family +2 quirk: the STORED name is
//     nameLen-2 bytes (NUL-padded C string). Verified on all 88 rows
//     (every row consumes exactly nameLen+4 bytes).
//
//   EXPR  id = design×100 + mood (mood 1..20; 20 rows × 22 designs + one
//     extra id run 1..20 in ACTORS1 — a design-0 default run, loaded under
//     design 0 and never queried: designs come from ACTR ids 1..22):
//     u16be mood; u16be w1; u16be w2;   total = 6, no exceptions (460/460).
//     w1 = the EXPR eye index (eye cel = base + 10 + w1), w2 = the mouth
//     viseme SET (mouth cel = base + set×5 + 30 + si) — cel_resolution law
//     9 (`1050:21f5-2229`).
//
// The demo's measured POSE/EXPR rows (readout 002 §2 / readout-1653/000
// §4) are byte-identical to these RF rows for designs 12/13/16 — the
// swap is demo-neutral by construction (the golden zero-delta gate).
#![allow(dead_code)]

use crate::mac_roman;
use std::collections::BTreeMap;

/// One decoded ACTR row: the kid's name and the 12 wire words, verbatim.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Actr {
    /// The design (the resource id, 1..22).
    pub id: u32,
    /// The kid's name (mac_roman, NUL-stripped), e.g. `Gary`.
    pub name: String,
    /// The 12 BE words, verbatim.
    pub words: [u16; 12],
}

impl Actr {
    pub fn gender(&self) -> u16 {
        self.words[0]
    }
    /// The kid's DB body field — the identity tuple's body.
    pub fn body(&self) -> u16 {
        self.words[1]
    }
    pub fn voice(&self) -> u16 {
        self.words[2]
    }
    pub fn pose_group(&self) -> u16 {
        self.words[3]
    }
    /// The design's DEFAULT ROLE id (round 43: demo.hhi's Char blocks
    /// carry it verbatim 12/12; the story plays' authored roles may
    /// differ — the .hhi role is the kid's own choice).
    pub fn default_role(&self) -> u16 {
        self.words[7]
    }

    /// The DB initializer of actor-token field35 — the facing state at
    /// which the design draws its UNMIRRORED band (round 43, asm-pinned:
    /// ActorTokenInit @ actor_manager.cpp:382 copies DB+0x1e; consumer
    /// = the `+50 ⇔ field37≠field35` cel law; never surfaces in staged
    /// draws — staging writes field35 first).
    pub fn facing0(&self) -> u16 {
        self.words[11]
    }
    pub fn hobby(&self) -> u16 {
        self.words[8]
    }
}

/// One decoded POSE row: pose → the variant X digit (+ facing + the prose
/// name as evidence).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PoseRow {
    pub facing: u16,
    /// The variant X digit — the cel law's variant (X = pose + 1 on every
    /// corpus row, 88/88).
    pub x: u16,
    pub name: String,
}

/// One decoded EXPR row: mood → (eye index w1, mouth set w2).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ExprRow {
    pub mood: u16,
    pub w1: u16,
    pub w2: u16,
}

/// The loaded cast database: every ACTR/POSE/EXPR row of the four ACTORS
/// RFs, keyed by (design, pose/mood). `misses` carries decode/duplicate
/// notes — never a silent skip.
#[derive(Debug, Default, Clone)]
pub struct CastDb {
    /// ACTR rows by design (1..22 after a clean load).
    pub actrs: BTreeMap<u32, Actr>,
    /// POSE rows by (design, pose).
    pub poses: BTreeMap<(u32, u16), PoseRow>,
    /// EXPR rows by (design, mood). Design 0 holds the ACTORS1 id-1..20
    /// default run (module header) — the resolver never queries it.
    pub exprs: BTreeMap<(u32, u16), ExprRow>,
    /// Honest load notes: decode failures, cross-stem duplicate ids.
    pub misses: Vec<String>,
}

fn u16be(data: &[u8], p: &mut usize, what: &str) -> Result<u16, String> {
    if p.checked_add(2).map(|e| e > data.len()).unwrap_or(true) {
        return Err(format!("truncated u16 ({}) at offset {}", what, p));
    }
    let v = u16::from_be_bytes([data[*p], data[*p + 1]]);
    *p += 2;
    Ok(v)
}

/// The NUL-terminated string at the head of a byte span (mac_roman law,
/// the ACTN verb-string convention).
fn c_string(bytes: &[u8]) -> String {
    let end = bytes.iter().position(|&b| b == 0).unwrap_or(bytes.len());
    mac_roman::decode(&bytes[..end])
}

/// Decode one ACTR resource body: `u16be L; name[L-2]; 12 × u16be; exact
/// total L + 24` (module header).
pub fn decode_actr(data: &[u8]) -> Result<Actr, String> {
    let mut p = 0usize;
    let l = u16be(data, &mut p, "ACTR name length")? as usize;
    if l < 2 {
        return Err(format!("ACTR name length L={} below the field minimum", l));
    }
    let name_len = l - 2;
    if p + name_len > data.len() {
        return Err(format!(
            "ACTR name span {} overruns {}",
            name_len,
            data.len()
        ));
    }
    let name = c_string(&data[p..p + name_len]);
    p += name_len;
    let mut words = [0u16; 12];
    for w in words.iter_mut() {
        *w = u16be(data, &mut p, "ACTR word")?;
    }
    if p != data.len() {
        return Err(format!(
            "{} trailing bytes after 12 ACTR words (exact-consumption law)",
            data.len() - p
        ));
    }
    Ok(Actr {
        // The design arrives from the resource id, not the bytes — the
        // caller stamps it (decode is id-blind, the load is id-keyed).
        id: 0,
        name,
        words,
    })
}

/// Decode one POSE resource body: `u16be facing; u16be x; u16be nameLen;
/// stored[nameLen-2]; exact total nameLen + 4` (module header — the +2
/// nameLen quirk).
pub fn decode_pose(data: &[u8]) -> Result<PoseRow, String> {
    let mut p = 0usize;
    let facing = u16be(data, &mut p, "POSE facing")?;
    let x = u16be(data, &mut p, "POSE variant X")?;
    let name_len = u16be(data, &mut p, "POSE name length")? as usize;
    if name_len < 2 {
        return Err(format!("POSE name length {} below the +2-quirk minimum", name_len));
    }
    let stored = name_len - 2;
    if p + stored > data.len() {
        return Err(format!(
            "POSE name span {} overruns {}",
            stored,
            data.len()
        ));
    }
    let name = c_string(&data[p..p + stored]);
    p += stored;
    if p != data.len() {
        return Err(format!(
            "{} trailing bytes after the POSE name (exact-consumption law)",
            data.len() - p
        ));
    }
    Ok(PoseRow { facing, x, name })
}

/// Decode one EXPR resource body: exactly three BE words —
/// `(mood, w1 eye index, w2 mouth set)` (module header).
pub fn decode_expr(data: &[u8]) -> Result<ExprRow, String> {
    if data.len() != 6 {
        return Err(format!(
            "EXPR body is {} bytes, the wire law is exactly 6",
            data.len()
        ));
    }
    Ok(ExprRow {
        mood: u16::from_be_bytes([data[0], data[1]]),
        w1: u16::from_be_bytes([data[2], data[3]]),
        w2: u16::from_be_bytes([data[4], data[5]]),
    })
}

/// The design of a POSE/EXPR resource id: `id / 100` (ids below 100 are
/// the design-0 default run — module header).
fn design_of_id(id: i16) -> u32 {
    (id as u16 as u32) / 100
}

/// Load the whole cast database: walk the four ACTORS RFs and decode every
/// ACTR/POSE/EXPR resource (the ACTN load law: read the RFs once at
/// construction; failures land in `misses` — never a panic, never a
/// silent skip).
pub fn load(assets: &crate::Assets) -> CastDb {
    let mut db = CastDb::default();
    for stem in ["ACTORS1", "ACTORS2", "ACTORS3", "ACTORS4"] {
        let rf = match assets.rf(stem) {
            Ok(rf) => rf,
            Err(e) => {
                db.misses.push(format!("{}: {}", stem, e));
                continue;
            }
        };
        for res in &rf.resources {
            let data = match rf.data_of(res) {
                Some(d) => d,
                None => {
                    db.misses
                        .push(format!("{}#{}: no data", stem, res.id));
                    continue;
                }
            };
            let id = res.id as u16 as u32;
            match res.type_code.as_str() {
                "ACTR" => match decode_actr(&data) {
                    Ok(mut actr) => {
                        actr.id = id;
                        if db.actrs.insert(id, actr).is_some() {
                            db.misses
                                .push(format!("ACTR id {} re-decoded from {} (cross-stem duplicate)", id, stem));
                        }
                    }
                    Err(e) => db.misses.push(format!("ACTR {}#{}: {}", stem, id, e)),
                },
                "POSE" => {
                    let key = (design_of_id(res.id), (res.id as u16 as u32 % 100) as u16);
                    match decode_pose(&data) {
                        Ok(row) => {
                            if db.poses.insert(key, row).is_some() {
                                db.misses.push(format!(
                                    "POSE id {} re-decoded from {} (cross-stem duplicate)",
                                    res.id, stem
                                ));
                            }
                        }
                        Err(e) => db.misses.push(format!("POSE {}#{}: {}", stem, res.id, e)),
                    }
                }
                "EXPR" => {
                    let key = (design_of_id(res.id), (res.id as u16 as u32 % 100) as u16);
                    match decode_expr(&data) {
                        Ok(row) => {
                            // The row's own mood word must agree with the id
                            // law (id % 100, corpus-verified 460/460).
                            if row.mood != key.1 {
                                db.misses.push(format!(
                                    "EXPR id {} carries mood {} (id-law mismatch)",
                                    res.id, row.mood
                                ));
                            }
                            if db.exprs.insert(key, row).is_some() {
                                db.misses.push(format!(
                                    "EXPR id {} re-decoded from {} (cross-stem duplicate)",
                                    res.id, stem
                                ));
                            }
                        }
                        Err(e) => db.misses.push(format!("EXPR {}#{}: {}", stem, res.id, e)),
                    }
                }
                _ => {}
            }
        }
    }
    db
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Build one ACTR body the way the files do: L counts the name bytes
    /// + its own 2; the name NUL-pads to even.
    fn build_actr(name: &str, words: [u16; 12]) -> Vec<u8> {
        let mut block = name.as_bytes().to_vec();
        block.push(0);
        if !block.len().is_multiple_of(2) {
            block.push(0);
        }
        let mut out = Vec::new();
        out.extend_from_slice(&((block.len() + 2) as u16).to_be_bytes());
        out.extend_from_slice(&block);
        for w in words {
            out.extend_from_slice(&w.to_be_bytes());
        }
        out
    }

    /// Build one POSE body: nameLen = stored + 2 (the +2 quirk); the
    /// stored name NUL-pads to even.
    fn build_pose(facing: u16, x: u16, name: &str) -> Vec<u8> {
        let mut block = name.as_bytes().to_vec();
        block.push(0);
        if !block.len().is_multiple_of(2) {
            block.push(0);
        }
        let mut out = Vec::new();
        out.extend_from_slice(&facing.to_be_bytes());
        out.extend_from_slice(&x.to_be_bytes());
        out.extend_from_slice(&((block.len() + 2) as u16).to_be_bytes());
        out.extend_from_slice(&block);
        out
    }

    #[test]
    fn decodes_the_actr_wire_law() {
        // Gary's real row (probe-verified): name + 12 words, exact.
        let data = build_actr(
            "Gary",
            [1, 8, 7, 4, 1, 0, 0, 7, 10, 4, 20, 1],
        );
        let a = decode_actr(&data).expect("decode");
        assert_eq!(a.name, "Gary");
        assert_eq!((a.body(), a.voice(), a.pose_group(), a.default_role()), (8, 7, 4, 7));
        assert_eq!(a.facing0(), 1, "Gary's field35 initializer (round 43)");
        assert_eq!((a.gender(), a.hobby()), (1, 10));
        assert!(decode_actr(&data[..data.len() - 1]).is_err(), "truncation");
        let mut extra = data.clone();
        extra.push(0);
        assert!(decode_actr(&extra).is_err(), "exact consumption");
    }

    #[test]
    fn decodes_the_pose_wire_law_with_the_plus2_quirk() {
        // POSE 1603's real bytes: facing 2, X 4, "on the phone".
        let data = build_pose(2, 4, "on the phone");
        let p = decode_pose(&data).expect("decode");
        assert_eq!((p.facing, p.x, p.name.as_str()), (2, 4, "on the phone"));
        assert!(decode_pose(&data[..data.len() - 1]).is_err(), "truncation");
        let mut extra = data.clone();
        extra.push(0);
        assert!(decode_pose(&extra).is_err(), "exact consumption");
    }

    #[test]
    fn decodes_the_expr_wire_law_exactly_six_bytes() {
        // EXPR 1607's real bytes: mood 7 → (w1 9, w2 2).
        let row = decode_expr(&[0, 7, 0, 9, 0, 2]).expect("decode");
        assert_eq!(row, ExprRow { mood: 7, w1: 9, w2: 2 });
        assert!(decode_expr(&[0, 7, 0, 9, 0]).is_err(), "5 bytes");
        assert!(decode_expr(&[0, 7, 0, 9, 0, 2, 0]).is_err(), "7 bytes");
    }
}
