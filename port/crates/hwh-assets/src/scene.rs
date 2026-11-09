//! SCNE — the scene-descriptor resource (INTRO-LANE.md §4, 2026-11-07).
//!
//! Wire format (big-endian, corpus-locked over ALL 52 SCNE resources:
//! MAIN.RF 9 + SCENES1 11..29 + SCENES2 35..52 + SCENES3 53..66):
//!
//! ```text
//! u16 grid_w          // hotspot-grid width  (6..34 corpus band)
//! u16 grid_h          // hotspot-grid height (5..28)
//! u16 field2          // no decoded consumer: the RF loader (MAIN16
//!                     // 10f0:0x4c1) marshals ids only and reads NO
//!                     // SCNE words (VM-CAPTURE class); corpus varies
//!                     // 5..16, clustered per file (MAIN 16, S1 10..13,
//!                     // S2 5..9, S3 5..8), no in-record correlation
//! u16 scene_number    // == the resource id everywhere but SCENES1 15
//!                     // ("jungle" declares 30 — data, not an address)
//! u16 ambience_snd    // 0, or the scene's `snd ` ambience id (1511..1562)
//! u16 field5          // 0 corpus-wide
//! u16 field6          // 0 or 256 (0x0100); 256 = the row HAS a hotspot
//!                     // grid (engine-computed) — NOT spot RESOURCES:
//!                     // the SCENES RFs carry none (round 42, tables.rs)
//! u16 field7          // 0 corpus-wide
//! u16 len1;  bytes name1_block[len1]   // name + NUL + pad-to-even + 2 extra
//! u16 len2;  bytes name2_block[len2]   // phrase + NUL + pad-to-even + 2 extra
//! u16 tail[3]                         // per-scene geometry triple, no
//!                                     // decoded consumer (VM-CAPTURE):
//!                                     // 51/52 rows carry tail[1]=306
//!                                     // ("movies" 62: 320); tail[0]=17
//!                                     // in 44/52; tail[2] 343..507
//!                                     // varies per scene; MAIN#9 all 0
//! ```
//!
//! THE OVERLAP LAW (the +2 quirk, same carrier as `actn`'s verb blocks,
//! actn.rs): `len1` = `pad_even(name + NUL) + 2`, and the last 2 bytes of
//! `name1_block` ARE the `len2` word — `name2_block` starts immediately
//! after `name1_block` with no separate length prefix. `len2` obeys the
//! same `pad_even(phrase + NUL) + 2` law (the 2 extra bytes close
//! `name2_block`). Pinned by exact-length consumption on 52/52 records;
//! hypothesis "len2 stands alone after block1" fails on every record
//! (reads the phrase's first two ASCII bytes as a length).
//!
//! The id ↔ row law (INTRO-LANE.md §4): SCENES1/2/3 rows are one id space
//! (11..29, 35..52, 53..66 — gaps 30..34 and 67+ hold no SCNE), each row's
//! Im08 art is the decade `row×10 + {0..3}` in the SAME file, and a play's
//! op-18 scene id S addresses row S+24 (hwh_host::placement::
//! scene_backdrop_cel; now corpus-corroborated: bioclass scene 36 → row
//! 60 "classroom", demo 14 → 38 "living room", 11 → 35 "bathroom"). The
//! one mismatch: SCENES1 resource 15 ("jungle") carries scene_number 30 —
//! an override with no SCNE/cels at 30 (origin-gloss carried: possibly
//! the Hollywood-1 import number — the bytes never decide it; MAIN16
//! 10f0:0x4c1 provably loads SCNE si and Im08 si×10..si×10+9 from the
//! CALLER's si alone — `imul ax,si,0xa` at 0x4f2/0x504 — never the
//! record's id word, so 30 is inert to loading); its art stays at
//! 150..153 per that same-si law.

use crate::byter;

/// One decoded SCNE record. Raw fields keep their wire names where the
/// semantics are unpinned; nothing is invented.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SceneRecord {
    pub grid_w: u16,
    pub grid_h: u16,
    pub field2: u16,
    pub id: u16,
    pub ambience_snd: u16,
    pub field5: u16,
    pub field6: u16,
    pub field7: u16,
    /// The scene's own name ("kitchen", "nowhere").
    pub name: String,
    /// The "in the …" phrase ("in the kitchen", "nowhere").
    pub phrase: String,
    /// The raw block length words (both obey the +2 law).
    pub name1_len: u16,
    pub name2_len: u16,
    /// The 3-word trailing geometry block, verbatim.
    pub tail: [u16; 3],
}

/// `pad_even(bytes) + 2` — the corpus's string-block length law.
fn block_len(nul_terminated_len: usize) -> Option<u16> {
    let padded = nul_terminated_len + (nul_terminated_len & 1);
    u16::try_from(padded + 2).ok()
}

fn block_string(block: &[u8]) -> Option<(String, usize)> {
    let nul = block.iter().position(|&b| b == 0)?;
    let s = crate::mac_roman::decode(&block[..nul]);
    Some((s, nul + 1))
}

/// Decode one SCNE record body (the resource payload, length prefix
/// already stripped). Strict: the record must consume exactly.
pub fn decode(data: &[u8]) -> Result<SceneRecord, String> {
    let mut head = [0u16; 8];
    for (i, slot) in head.iter_mut().enumerate() {
        *slot = byter::u16be_at(data, i * 2)
            .ok_or_else(|| format!("head word {} truncated", i))?;
    }
    let mut o = 16usize;
    let len1 = byter::u16be_at(data, o).ok_or("len1 truncated")? as usize;
    o += 2;
    let block1_end = o + len1;
    let block1 = data.get(o..block1_end).ok_or("name1 block overruns")?;
    let (name, nul_len) = block_string(block1)
        .ok_or_else(|| format!("name1 block has no NUL: {:?}", block1))?;
    if block_len(nul_len) != Some(len1 as u16) {
        return Err(format!(
            "name1 len {} violates the +2 law (string {:?} wants {})",
            len1,
            name,
            block_len(nul_len).unwrap_or(0)
        ));
    }
    // THE OVERLAP LAW: len2 is the last word OF block1.
    let len2 = byter::u16be_at(block1, len1 - 2).ok_or("len1 block < 2 bytes")? as usize;
    let block2_end = block1_end + len2;
    let block2 = data
        .get(block1_end..block2_end)
        .ok_or("name2 block overruns")?;
    let (phrase, nul_len2) = block_string(block2)
        .ok_or_else(|| format!("name2 block has no NUL: {:?}", block2))?;
    if block_len(nul_len2) != Some(len2 as u16) {
        return Err(format!(
            "name2 len {} violates the +2 law (phrase {:?} wants {})",
            len2,
            phrase,
            block_len(nul_len2).unwrap_or(0)
        ));
    }
    let mut tail = [0u16; 3];
    let mut t = block2_end;
    for (i, slot) in tail.iter_mut().enumerate() {
        *slot = byter::u16be_at(data, t).ok_or_else(|| format!("tail word {} truncated", i))?;
        t += 2;
    }
    if t != data.len() {
        return Err(format!("record not consumed exactly: {} of {}", t, data.len()));
    }
    Ok(SceneRecord {
        grid_w: head[0],
        grid_h: head[1],
        field2: head[2],
        id: head[3],
        ambience_snd: head[4],
        field5: head[5],
        field6: head[6],
        field7: head[7],
        name,
        phrase,
        name1_len: len1 as u16,
        name2_len: len2 as u16,
        tail,
    })
}
