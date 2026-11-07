//! BLTd — MAIN.RF's dialog TEMPLATES (round 44, 2026-11-07): the 14
//! records are a 32-bit item-list format, a different carrier than
//! UNMAIN.RF's 16-bit BLTd (round 17, examples/unlock.rs). This module
//! lands the inventory + HEADER law; the per-item grammar (the 48-byte
//! fixed head + variable item blocks) is the next decode round.
//!
//! Header law (big-endian, corpus-locked over all 14 records):
//!
//! ```text
//! u32 type_tag       // == 20 everywhere (the template-family tag)
//! u16 count          // item count (130→2, 131→4, 200→1, 201→7,
//!                    //   202→5, 203→6, 204→12, 205→4, 206→2, 207→2,
//!                    //   208→6, 209→9, 210→5, 211→2)
//! u16 pad            // == 0 corpus-wide
//! i16 rect[4]        // dialog window rect, (top,left,bottom,right):
//!                    //   the two alerts 130/211 place it explicitly
//!                    //   (93,62,197/217,450); every editor dialog
//!                    //   200..211 carries (0,0,h,w) — auto-placed
//! u16 first_len      // @ +0x3e — strlen of item 0's label
//! bytes first[..]    // @ +0x40 — item 0's label, MacRoman, NO NUL
//!                    //   (count==1 records end exactly at
//!                    //   0x40 + first_len; BLTd 200 = 66 B proves it)
//! ```
//!
//! THE FIXED-HEAD LAW: item 0's label starts at +0x40 in every record —
//! the 64-byte head is fixed-width even though the item blocks behind
//! it are not. Later labels are likewise `u16 strlen + bytes, no NUL`
//! (BLTd 208's radio group is ONE label with embedded 0x02..0x0a item
//! separators: "BTitle on screen\2 Seconds\4 Seconds\6 Seconds\8
//! Seconds\10 Seconds" — the 2/4/6/8/10-seconds title-duration menu).
//!
//! Corpus notes: BLTd 130 and 211 are the SAME "Click OK please." alert
//! (identical 122-byte payload) differing only in rect bottom (197 vs
//! 217 — two authored heights); count exceeds the visible-label census
//! where the dialog has unlabeled items (204: 12 items, 9 labels — the
//! Character Profile's edit fields).

use crate::byter;

/// One decoded BLTd header (the item stream stays raw this round).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BltdHead {
    /// Always 20 — the template-family type tag.
    pub type_tag: u32,
    /// The item count (items, not labels: edit fields carry no label).
    pub count: u16,
    /// The dialog's window rect (top, left, bottom, right).
    pub rect: [i16; 4],
    /// Item 0's label (always at +0x40; length word at +0x3e).
    pub first_label: String,
}

/// Decode the header of one MAIN.RF BLTd record. Strict: type must be
/// 20, the pad word 0, and the first label must fit the record.
pub fn decode_head(data: &[u8]) -> Result<BltdHead, String> {
    let type_tag = byter::u32be_at(data, 0).ok_or("type tag truncated")?;
    if type_tag != 20 {
        return Err(format!("type tag {} != 20 (not a BLTd template)", type_tag));
    }
    let count = byter::u16be_at(data, 4).ok_or("count truncated")?;
    let pad = byter::u16be_at(data, 6).ok_or("pad truncated")?;
    if pad != 0 {
        return Err(format!("pad word {} != 0", pad));
    }
    let mut rect = [0i16; 4];
    for (i, slot) in rect.iter_mut().enumerate() {
        *slot = byter::u16be_at(data, 8 + i * 2)
            .ok_or_else(|| format!("rect word {} truncated", i))? as i16;
    }
    if !(rect[0] <= rect[2] && rect[1] <= rect[3]) {
        return Err(format!("rect {:?} is inverted", rect));
    }
    let first_len = byter::u16be_at(data, 0x3e).ok_or("first label length truncated")? as usize;
    let first_end = 0x40 + first_len;
    let label = data
        .get(0x40..first_end)
        .ok_or("first label overruns record")?;
    if label.len() != first_len {
        return Err("first label truncated".to_string());
    }
    Ok(BltdHead {
        type_tag,
        count,
        rect,
        first_label: crate::mac_roman::decode(label),
    })
}
