//! The activity's DATA tables — MAIN.RF's ROLE / HBBY / MOOD / VOX
//! resources (round 40, 2026-11-07; every claim corpus-locked over
//! MAIN.RF's 27 + 29 + 20 + 26 records).
//!
//! Wire law (big-endian; the SAME string-block family as SCNE/ACTN —
//! `len = pad_even(str + NUL) + 2` with the OVERLAP QUIRK: a block's
//! last 2 bytes are the NEXT block's length word, no prefix of its own):
//!
//! ```text
//! ROLE id: 3 chained blocks (singular, plural, gerund) + u16 tail
//!          = the related-role id (0 = none; 6 parent→12 class bully,
//!          26 teacher→21 prom queen)
//! HBBY id: 3 chained blocks (singular, plural, gerund) + u16 tail
//!          = the related-hobby id (2→12, 6→24, 12→25, 13→4, 28→23)
//! MOOD id: 1 chained block (name) + u16 tail (0 corpus-wide)
//! VOX  id: 2 chained blocks (display name, sv_PERS_* constant)
//!          + 6 × u16 params + raw tail (the Macintalk fallback-voice
//!          list: Junior/Ralph/Boris… 'mtk3'/'mtk2' — carried verbatim)
//! ```
//!
//! THE VOICE LAW this pins: a `Char:` voiceType indexes VOX (0..=25),
//! NOT the svtts personality table — VOX carries the casting: vt 7 =
//! "husky male" (`sv_PERS_LARGEMALE`, rate 150), vt 5 = "whispering"
//! (`sv_PERS_MELLOWMALE`), vt 2 = "mellow female", vt 11 = "booming"
//! (`sv_PERS_GIANTMALE`). The params are the SVSet* defaults for the
//! voice: HH16 binds SVTTS's SVSet* exports dynamically (seg43 name
//! table "SVSetRate@8/SVSetPitch@8/SVSetF0Perturb@8/SVSetF0Range@8/
//! SVSetAVBias@8/SVSetVowelFactor@8/SVSetPersonality@8/SVSetVoicingMode@8/
//! SVSetF0Style@8" → seg39 cells 0x8de0..0x8e00; the apply fn
//! seg39:0x61d wires obj+0x10→SetRate, +0x14→SetPitch, +0x1c→
//! SetF0Perturb, +0x1e→SetF0Range, +0x20→SetAVBias, +0x22→
//! SetVowelFactor, +0x26→SetPersonality, +0x28→SetVoicingMode, +0x2c→
//! SetF0Style), and the six words map by range onto six of those nine
//! fields: w1 = rate % (100 natural, 150 large-male, 65 fast-talking),
//! w3 = pitch word (70..300), w4 = F0Range % (80..250 — the melodic
//! castings ride 200..250), w2 = AVBias (SIGNED: −12 robotic, −3
//! quivering/TheFly, −1 mellow/whisper, +3 large-male), w0 = F0Perturb
//! (0..120 — quivering/TheFly ride 90..120), w5 = vowel factor
//! (8..14, always even). The VOX-word→field order is
//! range-corroborated, not byte-pinned (the copy rides the dynamic
//! dispatch path).

use crate::byter;
use crate::RfFile;

fn chained_blocks(data: &[u8], n: usize) -> Result<(Vec<String>, usize), String> {
    let mut o = 0usize;
    let mut l = byter::u16be_at(data, o).ok_or("length word truncated")? as usize;
    o += 2;
    let mut names = Vec::with_capacity(n);
    for i in 0..n {
        let end = o + l;
        let blk = data.get(o..end).ok_or("block overruns record")?;
        let nul = blk.iter().position(|&b| b == 0).ok_or("block has no NUL")?;
        names.push(crate::mac_roman::decode(&blk[..nul]));
        // the +2 length law disciplines every block
        let want = nul + 1 + ((nul + 1) & 1) + 2;
        if l != want {
            return Err(format!(
                "block {} len {} violates the +2 law (wants {})",
                i, l, want
            ));
        }
        o = end;
        if i + 1 < n {
            // THE OVERLAP LAW: the next length lives in this block's tail
            l = byter::u16be_at(blk, l - 2).ok_or("block < 2 bytes")? as usize;
        }
    }
    Ok((names, o))
}

/// One ROLE row: the three word-forms + the related-role link.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct RoleRecord {
    pub id: u16,
    pub singular: String,
    pub plural: String,
    pub gerund: String,
    /// The idea generator's related-role id (0 = none).
    pub related: u16,
}

/// One HBBY row: same shape as ROLE.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct HobbyRecord {
    pub id: u16,
    pub singular: String,
    pub plural: String,
    pub gerund: String,
    pub related: u16,
}

/// One MOOD row: the mood's display name.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MoodRecord {
    pub id: u16,
    pub name: String,
    /// The tail word (0 corpus-wide).
    pub tail: u16,
}

/// One VOX row: the voiceType's casting.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct VoxVoice {
    pub id: u16,
    /// The picker's display name ("husky male").
    pub name: String,
    /// The SoftVoice personality constant ("sv_PERS_LARGEMALE").
    pub pers: String,
    /// The 6 SVSet* default words: w1 = rate %, w3 = pitch word,
    /// w4 = F0Range %, w2 = AVBias (signed), w0 = F0Perturb, w5 =
    /// vowel factor (order range-corroborated — see the module
    /// header's HH16 seg39:0x61d SVSet* cite).
    pub params: [u16; 6],
    /// The Macintalk fallback-voice list, verbatim.
    pub tail: Vec<u8>,
}

impl VoxVoice {
    /// The rate percent (params[1]) — 100 natural, 150 large-male,
    /// 65 fast-talking.
    pub fn rate_percent(&self) -> u16 {
        self.params[1]
    }
}

macro_rules! table_decode {
    ($fn_name:ident, $rec:ident, $fourcc:expr, $blocks:expr, $tail_words:expr) => {
        pub fn $fn_name(rf: &RfFile) -> Result<Vec<$rec>, String> {
            let mut out = Vec::new();
            for res in &rf.resources {
                if res.type_code != $fourcc {
                    continue;
                }
                let data = rf
                    .data_of(res)
                    .ok_or_else(|| format!("{} {}: no data", $fourcc, res.id))?;
                let (names, o) = chained_blocks(&data, $blocks)?;
                let mut tail = [0u16; $tail_words];
                let mut t = o;
                for slot in tail.iter_mut() {
                    *slot = byter::u16be_at(&data, t)
                        .ok_or_else(|| format!("{} {}: tail truncated", $fourcc, res.id))?;
                    t += 2;
                }
                if t != data.len() {
                    return Err(format!(
                        "{} {}: not consumed exactly ({} of {})",
                        $fourcc,
                        res.id,
                        t,
                        data.len()
                    ));
                }
                let rec = $rec::from_parts(res.id as u16, names, tail);
                out.push(rec);
            }
            out.sort_by_key(|r| r.id);
            Ok(out)
        }
    };
}

impl RoleRecord {
    fn from_parts(id: u16, names: Vec<String>, tail: [u16; 1]) -> Self {
        Self {
            id,
            singular: names[0].clone(),
            plural: names[1].clone(),
            gerund: names[2].clone(),
            related: tail[0],
        }
    }
}

impl HobbyRecord {
    fn from_parts(id: u16, names: Vec<String>, tail: [u16; 1]) -> Self {
        Self {
            id,
            singular: names[0].clone(),
            plural: names[1].clone(),
            gerund: names[2].clone(),
            related: tail[0],
        }
    }
}

impl MoodRecord {
    fn from_parts(id: u16, names: Vec<String>, tail: [u16; 1]) -> Self {
        Self {
            id,
            name: names[0].clone(),
            tail: tail[0],
        }
    }
}

table_decode!(roles, RoleRecord, "ROLE", 3, 1);
table_decode!(hobbies, HobbyRecord, "HBBY", 3, 1);
table_decode!(moods, MoodRecord, "MOOD", 1, 1);

/// Decode MAIN.RF's VOX table (2 chained blocks + 6 param words + raw
/// fallback-voice tail — the tail is NOT length-disciplined, carried
/// verbatim).
pub fn voices(rf: &RfFile) -> Result<Vec<VoxVoice>, String> {
    let mut out = Vec::new();
    for res in &rf.resources {
        if res.type_code != "VOX " {
            continue;
        }
        let data = rf
            .data_of(res)
            .ok_or_else(|| format!("VOX {}: no data", res.id))?;
        let (names, o) = chained_blocks(&data, 2)?;
        let mut params = [0u16; 6];
        for (i, slot) in params.iter_mut().enumerate() {
            *slot = byter::u16be_at(&data, o + i * 2)
                .ok_or_else(|| format!("VOX {}: params truncated", res.id))?;
        }
        out.push(VoxVoice {
            id: res.id as u16,
            name: names[0].clone(),
            pers: names[1].clone(),
            params,
            tail: data[o + 12..].to_vec(),
        });
    }
    out.sort_by_key(|v| v.id);
    Ok(out)
}

/// One `spot` hotspot record: a self-length header + a 4-word rect in
/// raw stage pixels (signed — negatives reach offstage); the axis law
/// is DATA-proven by the id-0..9 zones themselves: (w0,w1,w2,w3) =
/// (left,top,right,bottom) — spot 1 x 7..257 / spot 4 x 257..500 are
/// the LEFT/RIGHT halves over the full y band 10..510, spot 3 y −20..10
/// / spot 5 y 510..660 the TOP/BOTTOM bands over the full x span.
/// MAIN.RF ids 0..9 tile the stage space — scene-9 "nowhere"'s click
/// zones; the degenerate rects (0/8/9: w0=w2, w1=w3 zero-area points)
/// are placeholders.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SpotRecord {
    pub id: u16,
    pub rect: [i16; 4],
}

/// One `spt#` hotspot-id list: a count word + the spot ids. spt# 0 =
/// all ten; spt# 1 = {0,1,2,3,4,7} (one surface's subset).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SpotList {
    pub id: u16,
    pub ids: Vec<u16>,
}

/// Decode MAIN.RF's `spot` records (10 B each: u16be self-length + 4 ×
/// i16be). NOTE: the SCENES RFs carry NO spot/spt# resources — a scene
/// row's SCNE field6=256 does NOT mean spot resources exist (the
/// round-40 reading, corrected round 42); the flag marks the hotspot
/// GRID, computed engine-side.
pub fn spots(rf: &RfFile) -> Result<Vec<SpotRecord>, String> {
    let mut out = Vec::new();
    for res in &rf.resources {
        if res.type_code != "spot" {
            continue;
        }
        let data = rf
            .data_of(res)
            .ok_or_else(|| format!("spot {}: no data", res.id))?;
        if data.len() != 10 {
            return Err(format!("spot {}: {} bytes, want 10", res.id, data.len()));
        }
        let hdr = byter::u16be_at(&data, 0).ok_or("spot: header truncated")?;
        if hdr as usize != data.len() {
            return Err(format!("spot {}: header {} != length {}", res.id, hdr, data.len()));
        }
        let mut rect = [0i16; 4];
        for (i, slot) in rect.iter_mut().enumerate() {
            *slot = byter::i16be_at(&data, 2 + i * 2)
                .ok_or_else(|| format!("spot {}: rect truncated", res.id))?;
        }
        out.push(SpotRecord {
            id: res.id as u16,
            rect,
        });
    }
    out.sort_by_key(|s| s.id);
    Ok(out)
}

/// Decode MAIN.RF's `spt#` id lists.
pub fn spot_lists(rf: &RfFile) -> Result<Vec<SpotList>, String> {
    let mut out = Vec::new();
    for res in &rf.resources {
        if res.type_code != "spt#" {
            continue;
        }
        let data = rf
            .data_of(res)
            .ok_or_else(|| format!("spt# {}: no data", res.id))?;
        // The count is a leading u8 (10 → `0a 00`; 6 → `06 00`), then
        // big-endian ids — a mixed-endian quirk unique to this type.
        let count = usize::from(data.first().copied().ok_or("spt#: empty record")?);
        if data.len() != 2 + count * 2 {
            return Err(format!(
                "spt# {}: {} bytes, want {}",
                res.id,
                data.len(),
                2 + count * 2
            ));
        }
        let mut ids = Vec::with_capacity(count);
        for i in 0..count {
            ids.push(
                byter::u16be_at(&data, 2 + i * 2)
                    .ok_or_else(|| format!("spt# {}: id truncated", res.id))?,
            );
        }
        out.push(SpotList {
            id: res.id as u16,
            ids,
        });
    }
    out.sort_by_key(|s| s.id);
    Ok(out)
}

/// One `STR#` string list (the idea generator's word banks; 1108 lists
/// in MAIN.RF, ids 1010..5224). Classic Mac STR# wire form: u16be count
/// then pascal strings (u8 length + bytes). Round 42: 1108/1108 parse
/// exactly (969 carry content, 139 empty).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct StrList {
    pub id: i16,
    pub strings: Vec<String>,
}

/// Decode every `STR#` resource of an RF file (strict: the record must
/// consume exactly).
pub fn str_lists(rf: &RfFile) -> Result<Vec<StrList>, String> {
    let mut out = Vec::new();
    for res in &rf.resources {
        if res.type_code != "STR#" {
            continue;
        }
        let data = rf
            .data_of(res)
            .ok_or_else(|| format!("STR# {}: no data", res.id))?;
        let count = byter::u16be_at(&data, 0).ok_or("STR#: count truncated")? as usize;
        let mut o = 2usize;
        let mut strings = Vec::with_capacity(count);
        for i in 0..count {
            let l = *data
                .get(o)
                .ok_or_else(|| format!("STR# {}: string {} length truncated", res.id, i))?
                as usize;
            o += 1;
            let bytes = data
                .get(o..o + l)
                .ok_or_else(|| format!("STR# {}: string {} overruns", res.id, i))?;
            strings.push(crate::mac_roman::decode(bytes));
            o += l;
        }
        if o != data.len() {
            return Err(format!(
                "STR# {}: not consumed exactly ({} of {})",
                res.id,
                o,
                data.len()
            ));
        }
        out.push(StrList {
            id: res.id,
            strings,
        });
    }
    out.sort_by_key(|s| s.id);
    Ok(out)
}

/// One `sndF` sound-family record (MAIN.RF ids 0..13): the family name
/// + its (name, snd-id) entries — the SFX picker's own data.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SndFamily {
    pub id: u16,
    pub family: String,
    /// (display name, `snd ` resource id) pairs.
    pub entries: Vec<(String, u32)>,
}

/// Decode MAIN.RF's `sndF` records. Wire (round 42, corpus-locked 14/14):
/// u16be famLen; famLen bytes (name + NUL + pad-even + 2 — the +2 law
/// whose last 2 bytes are the CHAINED entry count, the SCNE law); then
/// count × { u16be nameLen (+2 law: name + NUL + pad-even + 2 bytes
/// whose TAIL 2 bytes are the CHAINED u16be snd id — no separate id
/// field) }.
pub fn snd_families(rf: &RfFile) -> Result<Vec<SndFamily>, String> {
    let mut out = Vec::new();
    for res in &rf.resources {
        if res.type_code != "sndF" {
            continue;
        }
        let data = rf
            .data_of(res)
            .ok_or_else(|| format!("sndF {}: no data", res.id))?;
        let mut o = 0usize;
        let fam_len = byter::u16be_at(&data, o).ok_or("sndF: famLen truncated")? as usize;
        o += 2;
        let fam_block = data.get(o..o + fam_len).ok_or("sndF: family block overruns")?;
        let nul = fam_block
            .iter()
            .position(|&b| b == 0)
            .ok_or("sndF: family name has no NUL")?;
        let family = crate::mac_roman::decode(&fam_block[..nul]);
        if fam_len != nul + 1 + ((nul + 1) & 1) + 2 {
            return Err(format!(
                "sndF {}: famLen {} violates the +2 law",
                res.id, fam_len
            ));
        }
        // THE CHAIN LAW (the SCNE family): the block's last 2 bytes ARE
        // the entry count — no standalone count word.
        let count = byter::u16be_at(fam_block, fam_len - 2).ok_or("sndF: block < 2")? as usize;
        o += fam_len;
        let mut entries = Vec::with_capacity(count);
        for i in 0..count {
            let l = byter::u16be_at(&data, o)
                .ok_or_else(|| format!("sndF {}: entry {} nameLen truncated", res.id, i))?
                as usize;
            o += 2;
            let blk = data.get(o..o + l).ok_or("sndF: entry name overruns")?;
            let nul = blk
                .iter()
                .position(|&b| b == 0)
                .ok_or_else(|| format!("sndF {}: entry {} has no NUL", res.id, i))?;
            let name = crate::mac_roman::decode(&blk[..nul]);
            if l != nul + 1 + ((nul + 1) & 1) + 2 {
                return Err(format!(
                    "sndF {}: entry {} len {} violates the +2 law",
                    res.id, i, l
                ));
            }
            // FULL CHAIN: the block's tail 2 bytes ARE the snd id.
            let sid = byter::u16be_at(blk, l - 2)
                .ok_or_else(|| format!("sndF {}: entry {} id truncated", res.id, i))?;
            o += l;
            entries.push((name, u32::from(sid)));
        }
        if o != data.len() {
            return Err(format!(
                "sndF {}: not consumed exactly ({} of {})",
                res.id,
                o,
                data.len()
            ));
        }
        out.push(SndFamily {
            id: res.id as u16,
            family,
            entries,
        });
    }
    out.sort_by_key(|f| f.id);
    Ok(out)
}
