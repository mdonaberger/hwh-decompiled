// law: THE LIVE LINE-EDIT OBJECT — the editor pane's per-line text object,
// the ord34 TextList class (MAIN16.DLL gid 0x1108, band 0x1108:
// TextListInit JW0E42 0x0e42, TextAlloc2 KB12CC 0x12cc, Grow34/EntryQuery
// KC13E5 0x13e5/0x1486, TextDup2/FindChar KD14FA 0x1595/0x15e2,
// TextReset/SyncLen/ToUpper/ToLower KE1668 0x163c-0x1725, Splice KG1907
// 0x1907). The C++ text-list pane's CURRENT LINE lives in one of these
// objects: select loads the row's bytes, typing/paste splice into the
// buffer, the display reads the buffer back, and the commit writes the
// buffer to the line record. This is the production host of
// `hwh_logic::textlist` (the fn-for-fn port) — same field offsets, same
// call ORDER, same integer laws (the (WORD) index truncations, the
// 0xe0/0x20 ASCII maps with the 8-BIT WRAP, the len RE-DERIVE after
// splice, the NUL terminator the BYTE LAW pins). The instance tally
// (`textlist::Tally`, ss:[0x10] gInstCount — ONE cell across MAIN16)
// rides the object: every ctor (init/alloc) bumps it.
//
// GUI twin: the Script pane's edit buffer (`app.rs`, round 149) — select
// `load`s the row slot's text (the fn46 seek's stride-copied slot), typing
// `load`s the edited string, paste `insert_at`s a fragment (the NX133D
// clip-paste lane's splice law), and `text()` reads the buffer back
// through the TextDup2 shape.

use hwh_logic::textlist::{TextList, Tally};

/// THE LIVE LINE-EDIT OBJECT: one TextList instance + the shared MAIN16
/// instance tally it bumps on every ctor. The pane owns exactly one at a
/// time (the C++ "current line" object); a re-select re-inits in place
/// (the C's leak-on-reinit divergence, documented at `TextList::init`).
#[derive(Debug, Default, Clone)]
pub struct LineEdit {
    obj: TextList,
    tally: Tally,
}

impl LineEdit {
    /// The pane opens with `TextAlloc2(this = 0, n = 0)`: len 0, cap 1,
    /// one-byte NUL buffer, vt stamp, gInstCount += 1 (KB12CC 0x12cc).
    pub fn new() -> Self {
        let mut tally = Tally(0);
        let obj = TextList::alloc(None, 0, &mut tally);
        Self { obj, tally }
    }

    /// `TextListInit(this, src)` (JW0e42 0x0e42): load the selected row's
    /// bytes — len = (WORD)Len1(src), cap = len+1, Move1 copy, NUL in
    /// place, gInstCount += 1 (the C's in-place re-init replaces the old
    /// buffer; the port's Vec swap is the documented Drop divergence).
    pub fn load(&mut self, text: &str) {
        self.obj = TextList::init(
            Some(std::mem::take(&mut self.obj)), // the C's in-place re-init
            Some(text.as_bytes()),
            &mut self.tally,
        );
    }

    /// `TextDup2` (KD14FA 0x1595) + the pane's display read: duplicate the
    /// buffer at (WORD)cap size, copy the NUL-terminated string, render
    /// the bytes as the edit string (the C++ CP1252 cells ride the same
    /// lossy law as the pane's line records).
    pub fn text(&self) -> String {
        String::from_utf8_lossy(&self.obj.dup_buffer()).trim_end_matches('\0').to_string()
    }

    /// THE PASTE LANE: `Splice` (KG1907 0x1907) — Grow34(m+n), the tail
    /// SHIFT loop (k = m..at, the hit-stop at 0), the fragment COPY loop,
    /// then len RE-DERIVE from the NUL (an embedded NUL in the pasted
    /// fragment PINS the length). `at` is a byte offset; the C's (WORD)
    /// truncation caps the domain at 0xffff.
    pub fn insert_at(&mut self, at: usize, fragment: &str) {
        let src = TextList::init(None, Some(fragment.as_bytes()), &mut self.tally);
        self.obj.splice(at as i32, &src);
    }

    /// THE APPEND LANE: `EntryQuery` (KC13E5 0x1486) — Grow34(+4 + src->+4),
    /// Move1(this->+8 + (WORD)+4, src->+8) NUL-inclusive, +4 += src->+4.
    /// The Z-trio placement family calls this cell to compose strings
    /// (the Save file-name frame's path build rides it).
    pub fn append(&mut self, tail: &str) {
        let src = TextList::init(None, Some(tail.as_bytes()), &mut self.tally);
        self.obj.entry_query(&src);
    }

    /// `FindChar` (KD14FA 0x15e2): the SINGLE position check —
    /// buf[(WORD)i] == c → i, else −1. The scan law the NX133D ladders
    /// (0x15f9/0x166f) step one position per call.
    pub fn find_char(&self, c: u8, i: i32) -> i32 {
        self.obj.find_char(c, i)
    }

    /// THE NX133D SCAN LADDER: step `find_char` from `from` to the buffer
    /// end (the paste lane's delimiter walk); return the first hit's
    /// position, −1 if the byte is absent. The pane's word-jump law.
    pub fn scan(&self, c: u8, from: i32) -> i32 {
        let mut i = from;
        while i <= self.obj.len as i32 {
            let hit = self.obj.find_char(c, i);
            if hit >= 0 {
                return hit;
            }
            i += 1;
        }
        -1
    }

    /// `ToUpper` (KE1668 0x16ba) over the buffer: the ADD AL,0xe0 law
    /// (8-bit wrap on 'a'..'z'). The C++ upper-cased display lane.
    pub fn upper(&mut self) {
        self.obj.to_upper();
    }

    /// `ToLower` (KE1668 0x1725): the 0x20-add sibling over 0x41..0x5a.
    pub fn lower(&mut self) {
        self.obj.to_lower();
    }

    /// `TextReset` (KE1668 0x163c): +4 = 0, *buf = 0 (keeps cap).
    pub fn reset(&mut self) {
        self.obj.reset();
    }

    /// `SyncLen` (KE1668 0x1668): re-derive +4 from the NUL (the paste
    /// lane's post-strip call); len > cap → ErrAssert29 ds:0x23b8.
    pub fn sync_len(&mut self) {
        self.obj.sync_len();
    }

    /// `Grow34` (KC13E5 0x13e5): n > cap (UNSIGNED) → realloc cap = n+1,
    /// Move1 the old string, len = (WORD)Len1(h) — the RE-DERIVE law.
    pub fn grow(&mut self, n: i32) {
        self.obj.grow(n);
    }

    /// +4 — the C's length cell (the pane's LEN1 == this->+4 gates on
    /// seek read this; round 148's fn46 gate).
    pub fn len(&self) -> u32 {
        self.obj.len
    }

    /// True when the line is empty (len == 0).
    pub fn is_empty(&self) -> bool {
        self.obj.len == 0
    }

    /// +0xc — the allocation cell (Grow34's unsigned compare rides it).
    pub fn cap(&self) -> u32 {
        self.obj.cap
    }

    /// ss:[0x10] gInstCount as the pane sees it: the ctor count this
    /// lane has rung (TextAlloc2 open + one TextListInit per load/paste
    /// fragment).
    pub fn tally(&self) -> i32 {
        self.tally.0
    }

    /// The raw buffer (the vt-stamped object, for gates that pin the
    /// NUL/BYTE-LAW shape directly).
    pub fn buffer(&self) -> &[u8] {
        &self.obj.buf
    }
}
