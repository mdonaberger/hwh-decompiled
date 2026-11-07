//! BLTd — MAIN.RF's dialog TEMPLATES: the 14 records are a 32-bit
//! item-list format, a different carrier than UNMAIN.RF's 16-bit BLTd
//! (round 17, examples/unlock.rs). Round 44 landed the inventory +
//! header law; round 45 lands the FULL ITEM GRAMMAR.
//!
//! Header law (big-endian, corpus-locked over all 14 records):
//!
//! ```text
//! u32 type_tag       // == 20 everywhere (the template-family tag)
//! u16 count          // item count (130→2, 131→4, 200→1, 201→7,
//!                    //   202→5, 203→6, 204→12, 205→4, 206→2, 207→2,
//!                    //   208→6, 209→9, 210→5, 211→2); the app's own
//!                    //   loader rejects count > 255 (HH16.EXE, below)
//! u16 pad            // == 0 corpus-wide
//! i16 rect[4]        // dialog window rect, (top,left,bottom,right):
//!                    //   the two alerts 130/211 place it explicitly
//!                    //   (93,62,197/217,450); every editor dialog
//!                    //   200..211 carries (0,0,h,w) — auto-placed
//! u32 zero           // +0x10 — 0 corpus-wide (14/14)
//! u32 zero           // +0x14 — 0 corpus-wide (14/14)
//! item[count]        // +0x18 .. exact record end (law below)
//! ```
//!
//! THE ITEM-STREAM LAW (pinned two ways). (a) The app's own code:
//! HH16.EXE's BLTd opener pushes the "BLTd" fourcc (file offset
//! 0x60c4d), reads the u32 tag at +0 and the count at +4 (rejecting
//! count > 255, `cmp word [bx+4], 0xff / jle` at 0x60c80), and
//! computes the item-stream start as `word@+2 + 4` = 20 + 4 = +0x18
//! (0x60caf). Its item walker (file offset 0x60b39 — the destructor)
//! reads `W = u16@item+0`, advances `next = item + W + 2`, walks
//! exactly `count` items, and when the u32 at item+4 is nonzero calls
//! a dispose callback with it as a far pointer (0x60b73). (b) The
//! corpus: chaining +0x18 → W+2 per item lands EXACTLY on the record
//! end for all 14 records, visiting exactly `count` items (67 total).
//!
//! Per item (block = [u16 W][W payload bytes]):
//!
//! ```text
//! u16 W              // 38 + label.len() + (label.len() & 1) — the
//!                    //   block is 2 + W bytes and stays even
//! -- payload (W bytes) --
//! u16 zero           // +0x00 == 0 (67/67)
//! u32 extra          // +0x02 far pointer the walker disposes when
//!                    //   nonzero; 0 corpus-wide (67/67)
//! u16 zero           // +0x06 == 0
//! u16 id             // +0x08 author-assigned control id (1..10 per
//!                    //   record, hand-assigned with gaps — 204's edit
//!                    //   fields get 4/5/6/7 while their caption
//!                    //   statics stay 0; "Click OK please." is 3)
//! u16 zero           // +0x0a == 0
//! u16 size           // +0x0c text-size param [VERIFY]: 12 on every
//!                    //   button, 22 on statics, 17 on the trailing
//!                    //   value item ("21"/"943"…), band 4..26
//! u16 zero           // +0x0e == 0
//! u16 zero           // +0x10 == 0
//! u16 zero           // +0x12 == 0
//! u16 style          // +0x14 style word [VERIFY]: Cancel 0x0804
//!                    //   (0x0806 in 204), big statics 0x0400, text
//!                    //   edits 0x0402, the 208 radio pair 0x0422/
//!                    //   0x0442, plain statics 0x0000/0x0002
//! u16 zero           // +0x16 == 0
//! u16 zero           // +0x18 == 0
//! i16 rect[4]        // +0x1a item rect (top,left,bottom,right);
//!                    //   0 <= top < bottom and 0 <= left < right
//!                    //   (67/67). Four items overshoot their dialog
//!                    //   (authored full-rect copies, e.g. 209's last
//!                    //   item keeps 202's 292x224) — NOT an error.
//! u16 value          // +0x22 0 corpus-wide except 205 item2 ("Voice"
//!                    //   picker) = 58 [VERIFY]
//! u16 strlen         // +0x24
//! bytes label[slen]  // +0x26 MacRoman, NO NUL. 208 item3 embeds the
//!                    //   title-duration menu as LITERAL backslash +
//!                    //   digit separators ("Title on screen\2
//!                    //   Seconds\4 …\10 Seconds"; byte 0x5c, not a
//!                    //   control byte — round 44's 0x02..0x0a note
//!                    //   misread the ASCII dump column).
//! byte pad           // one 0x00 byte IFF slen is odd (keeps blocks
//!                    //   even); the corpus proves it: every one of
//!                    //   the 14 odd-label items advances W by 1
//! ```
//!
//! Round-44's "fixed head" is item 0 seen through this law: item 0's
//! block starts at +0x18, so its strlen sits at +0x3e and its label at
//! +0x40 in every record (payload+0x24/+0x26 of block 0). BLTd 130 and
//! 211 are the SAME "Click OK please." alert (identical items) differing
//! only in window-rect bottom (197 vs 217) and the message rect y.
//! count exceeds the visible-label census where the dialog has
//! unlabeled items (204: 12 items, 9 labels — the profile's edit
//! fields and their caption statics).

use crate::byter;

/// One decoded BLTd header. `first_label` is item 0's label (the
/// +0x3e/+0x40 law); use [`decode`] for the full item list.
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

/// One decoded dialog item. Raw unpinned fields keep wire names; the
/// zero fields are verified-and-dropped (law-checked == 0, not stored).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BltdItem {
    /// Author-assigned control id (payload +0x08). 0 = unreferenced.
    pub id: u16,
    /// Text-size param (payload +0x0c) — 12 buttons / 22 statics / 17
    /// value items [VERIFY].
    pub size: u16,
    /// Style word (payload +0x14) [VERIFY].
    pub style: u16,
    /// Item rect (payload +0x1a), (top, left, bottom, right).
    pub rect: [i16; 4],
    /// Initial value (payload +0x22); 0 except 205's Voice picker (58)
    /// [VERIFY].
    pub value: u16,
    /// The label, MacRoman → UTF-8; may embed literal `\`-digit menu
    /// separators (208) and may be empty (edit fields).
    pub label: String,
}

/// One fully decoded BLTd dialog template.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Bltd {
    /// Always 20 — the template-family type tag.
    pub type_tag: u32,
    /// The item count; `items.len() == count` by construction.
    pub count: u16,
    /// The dialog's window rect (top, left, bottom, right).
    pub rect: [i16; 4],
    /// The item list, in wire order.
    pub items: Vec<BltdItem>,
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

/// Decode one MAIN.RF BLTd record fully: header + all `count` items,
/// consuming the record exactly (the item stream ends at the last
/// byte). Strict per the module-doc laws.
pub fn decode(data: &[u8]) -> Result<Bltd, String> {
    let head = decode_head(data)?;
    // The app's own loader caps the count at 255 (HH16.EXE 0x60c80).
    if head.count > 255 {
        return Err(format!("count {} > 255 (loader cap)", head.count));
    }
    if data.len() < 0x18 {
        return Err("record shorter than the +0x18 item stream".to_string());
    }
    if data[0x10..0x18] != [0u8; 8] {
        return Err("reserved words at +0x10 are not zero".to_string());
    }
    let mut pos = 0x18;
    let mut items = Vec::with_capacity(head.count as usize);
    for i in 0..head.count as usize {
        let (item, next) = decode_item(data, pos, i)?;
        pos = next;
        items.push(item);
    }
    if pos != data.len() {
        return Err(format!(
            "item stream ends at {pos:#x}, record is {} bytes",
            data.len()
        ));
    }
    Ok(Bltd {
        type_tag: head.type_tag,
        count: head.count,
        rect: head.rect,
        items,
    })
}

/// Decode one item block at `block`; returns the item and the next
/// block offset (`block + 2 + W`).
fn decode_item(data: &[u8], block: usize, index: usize) -> Result<(BltdItem, usize), String> {
    let word = |off: usize| -> Result<u16, String> {
        byter::u16be_at(data, off).ok_or_else(|| format!("item {index}: truncated at +{off:#x}"))
    };
    let w = word(block)? as usize;
    let pl = block + 2;
    // The even-block law: W = 38 + strlen + (odd-label pad).
    if w < 38 {
        return Err(format!("item {index}: size word {w} below the empty-item floor (38)"));
    }
    // Zero fields: payload +0x00, +0x06, +0x0a, +0x0e, +0x10, +0x12,
    // +0x16, +0x18 are 0 in all 67 corpus items.
    for &off in &[0x00usize, 0x06, 0x0a, 0x0e, 0x10, 0x12, 0x16, 0x18] {
        let v = word(pl + off)?;
        if v != 0 {
            return Err(format!("item {index}: payload +{off:#x} is {v}, law says 0"));
        }
    }
    // The extra far pointer the walker disposes (HH16.EXE 0x60b73):
    // 0 across the corpus.
    if word(pl + 2)? != 0 || word(pl + 4)? != 0 {
        return Err(format!("item {index}: extra pointer +0x02 is nonzero"));
    }
    let id = word(pl + 8)?;
    let size = word(pl + 0xc)?;
    let style = word(pl + 0x14)?;
    let mut rect = [0i16; 4];
    for (i, slot) in rect.iter_mut().enumerate() {
        *slot = word(pl + 0x1a + i * 2)? as i16;
    }
    if rect[0] < 0 || rect[2] < 0 || rect[1] < 0 || rect[3] < 0 {
        return Err(format!("item {index}: rect {rect:?} has a negative edge"));
    }
    if rect[0] >= rect[2] || rect[1] >= rect[3] {
        return Err(format!("item {index}: rect {rect:?} is empty or inverted"));
    }
    let value = word(pl + 0x22)?;
    let slen = word(pl + 0x24)? as usize;
    let pad = slen & 1;
    if w != 38 + slen + pad {
        return Err(format!(
            "item {index}: size word {w} != 38 + {slen} + {pad} (block geometry law)"
        ));
    }
    let label_start = pl + 0x26;
    let label_end = label_start + slen;
    let next = block + 2 + w;
    let label = data
        .get(label_start..label_end)
        .ok_or_else(|| format!("item {index}: label overruns the record"))?;
    if pad == 1 && data.get(label_end) != Some(&0) {
        return Err(format!("item {index}: odd-label pad byte is not 0"));
    }
    let item = BltdItem {
        id,
        size,
        style,
        rect,
        value,
        label: crate::mac_roman::decode(label),
    };
    Ok((item, next))
}
