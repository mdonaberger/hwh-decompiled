// law: THE LIVE LINE-EDIT OBJECT gates (round 149) — the ord34 TextList
// class driven through `hwh_editor::LineEdit` (the GUI Script pane's
// current-line host). Pins: the TextAlloc2 open shape (KB12CC 0x12cc),
// the TextListInit load law (JW0E42 0x0e42: len = (WORD)Len1, cap =
// len+1, NUL in place, gInstCount += 1 PER ctor — the C's leak-on-reinit
// counts), the TextDup2 display read, the Splice paste law (KG1907
// 0x1907: tail SHIFT, fragment COPY, len RE-DERIVE from the NUL), the
// EntryQuery append law (KC13E5 0x1486 NUL-inclusive concat), the
// FindChar single-check + NX133D scan ladder (KD14FA 0x15e2), the
// ToUpper 0xe0 8-bit-WRAP / ToLower 0x20 maps (KE1668), the Grow34
// capacity law (KC13E5 0x13e5: UNSIGNED n > cap, len re-derive), and
// the tally as the ctor census.

use hwh_editor::LineEdit;

#[test]
fn open_is_the_textalloc2_shape() {
    // KB12CC 0x12cc: TextAlloc2(0, 0) → len 0, cap 1, one-byte NUL,
    // gInstCount 1.
    let e = LineEdit::new();
    assert_eq!(e.len(), 0);
    assert_eq!(e.cap(), 1);
    assert_eq!(e.buffer(), b"\0");
    assert_eq!(e.tally(), 1);
    assert!(e.is_empty());
    assert_eq!(e.text(), "");
}

#[test]
fn load_is_the_textlistinit_law() {
    // JW0E42 0x0e42: len = (WORD)Len1, cap = len + 1, Move1 + NUL; the
    // tally bumps EVERY load (the C re-inits in place, leaking the old
    // handle — ctor count is the census).
    let mut e = LineEdit::new();
    e.load("Hi");
    assert_eq!(e.len(), 2);
    assert_eq!(e.cap(), 3);
    assert_eq!(e.buffer(), b"Hi\0");
    assert_eq!(e.text(), "Hi");
    e.load("again");
    assert_eq!(e.len(), 5);
    assert_eq!(e.cap(), 6);
    assert_eq!(e.text(), "again");
    assert_eq!(e.tally(), 3); // alloc + two inits
}

#[test]
fn text_read_stops_at_the_nul() {
    // The display read rides the NUL-terminated buffer (TextDup2 copies
    // Len1 bytes at (WORD)cap size): an embedded NUL pins the view.
    let mut e = LineEdit::new();
    e.load("A\0B");
    assert_eq!(e.len(), 1); // LEN1 law
    assert_eq!(e.text(), "A");
}

#[test]
fn paste_splice_shifts_the_tail_and_re_derives_len() {
    // KG1907 0x1907: Grow34(m+n), shift k = m..at up by n, copy the
    // fragment at `at`, len = (WORD)Len1(buf). "Horld" + "ell"@1 →
    // "Hello" — and the fragment's own length is its LEN1 (init law).
    let mut e = LineEdit::new();
    e.load("Horld");
    e.insert_at(1, "ell");
    assert_eq!(e.text(), "Hellorld");
    assert_eq!(e.len(), 8);
    assert_eq!(e.buffer(), b"Hellorld\0");
    // paste at 0 and at the tail:
    e.insert_at(0, "» "); // multi-byte rides the BYTE law
    assert_eq!(e.text(), "» Hellorld");
    e.insert_at(e.len() as usize, "!");
    assert_eq!(e.text(), "» Hellorld!");
    // empty fragment: the n == 0 early return, no grow, no shift.
    let before = e.buffer().to_vec();
    e.insert_at(2, "");
    assert_eq!(e.buffer(), before.as_slice());
}

#[test]
fn paste_fragment_length_is_its_len1() {
    // The splice fragment is a TextListInit'd src: LEN1, so an embedded
    // NUL truncates what gets pasted.
    let mut e = LineEdit::new();
    e.load("ab");
    e.insert_at(0, "x\0y");
    assert_eq!(e.text(), "xab");
    assert_eq!(e.len(), 3);
}

#[test]
fn append_is_the_entry_query_concat() {
    // KC13E5 0x1486: grow(m+n), Move1(this + (WORD)len, src) NUL-inclusive,
    // len += src.len — the Z-trio placement string build.
    let mut e = LineEdit::new();
    e.load("Hel");
    e.append("lo");
    assert_eq!(e.text(), "Hello");
    assert_eq!(e.len(), 5);
    e.append("");
    assert_eq!(e.len(), 5);
    assert_eq!(e.buffer(), b"Hello\0");
}

#[test]
fn find_char_is_a_single_position_check() {
    // KD14FA 0x15e2: ONE compare at (WORD)i — hit returns i, miss −1.
    let mut e = LineEdit::new();
    e.load("abc");
    assert_eq!(e.find_char(b'a', 0), 0);
    assert_eq!(e.find_char(b'b', 1), 1);
    assert_eq!(e.find_char(b'c', 2), 2);
    assert_eq!(e.find_char(b'\0', 3), 3); // the terminator cell
    assert_eq!(e.find_char(b'b', 0), -1);
    assert_eq!(e.find_char(b'b', 2), -1);
}
#[test]
fn scan_is_the_nx133d_ladder() {
    // The paste lane's delimiter walk steps find_char one position per
    // call (NX133D 0x15f9/0x166f) through the terminator, else −1.
    let mut e = LineEdit::new();
    e.load("one two");
    assert_eq!(e.scan(b' ', 0), 3);
    assert_eq!(e.scan(b't', 0), 4);
    assert_eq!(e.scan(b'o', 0), 0); // first occurrence (the ladder walks up)
    assert_eq!(e.scan(b'z', 0), -1);
    assert_eq!(e.scan(b'\0', 0), 7); // the end-of-line cell
}
#[test]
fn case_maps_ride_the_byte_laws() {
    // KE1668 0x16ba/0x1725: ToUpper maps 0x61..0x7a with the ADD AL,0xe0
    // 8-bit wrap; ToLower maps 0x41..0x5a with +0x20; everything else
    // stands; the loops run to LEN, not the NUL.
    let mut e = LineEdit::new();
    e.load("aZ9 {b}");
    e.upper();
    assert_eq!(e.text(), "AZ9 {B}");
    e.lower();
    assert_eq!(e.text(), "az9 {b}");
    // the NUL at len+1 is OUTSIDE the loop window (i < len):
    assert_eq!(e.buffer(), b"az9 {b}\0");
}

#[test]
fn reset_keeps_the_allocation() {
    // KE1668 0x163c: +4 = 0, *buf = 0; cap rides (no free).
    let mut e = LineEdit::new();
    e.load("hello");
    e.reset();
    assert_eq!(e.len(), 0);
    assert_eq!(e.cap(), 6);
    assert_eq!(e.text(), "");
    e.sync_len(); // KE1668 0x1668: Len1 re-derive, 0 ≤ cap, no assert
    assert_eq!(e.len(), 0);
}

#[test]
fn grow_compares_unsigned_and_re_derives_len() {
    // KC13E5 0x13e5: n > cap UNSIGNED; cap = n+1 (WORD-alloc), Move1 the
    // string, len = (WORD)Len1(h) — NOT n.
    let mut e = LineEdit::new();
    e.load("Hi");
    e.grow(2); // 2 > 3? no — untouched
    assert_eq!(e.cap(), 3);
    assert_eq!(e.buffer(), b"Hi\0");
    e.grow(4); // 4 > 3 → cap 5, alloc 5, len re-derive 2
    assert_eq!(e.cap(), 5);
    assert_eq!(e.len(), 2);
    assert_eq!(e.buffer(), b"Hi\0\0\0");
    assert_eq!(e.text(), "Hi");
}

#[test]
fn tally_counts_every_ctor_of_the_lane() {
    // The shared gInstCount cell: alloc 1, each init +1 — a paste and an
    // append each init their fragment src (the C's ctor census for this
    // pane's session).
    let mut e = LineEdit::new();
    e.load("ab"); // +1 = 2
    e.insert_at(0, "x"); // src init +1 = 3
    e.append("y"); // src init +1 = 4
    assert_eq!(e.tally(), 4);
    assert_eq!(e.text(), "xaby");
}

#[test]
fn pane_edit_lane_round_trip() {
    // The GUI's live lane through one object: select loads the row slot,
    // typing re-loads the edited string (fn46's LEN1 gate cell rides the
    // object's +4), paste splices mid-caret, commit reads the buffer.
    let mut e = LineEdit::new();
    e.load("Gary walks in"); // select
    assert_eq!(e.text(), "Gary walks in");
    e.load("Gary walks in."); // typing
    assert_eq!(e.len(), 14);
    e.insert_at(4, "the "); // paste at the caret
    assert_eq!(e.text(), "Garythe  walks in.");
    assert_eq!(e.len(), 18); // len RE-DERIVED by the splice
    e.load("Cut to bar"); // re-select (in-place re-init)
    assert_eq!(e.text(), "Cut to bar");
    assert_eq!(e.tally(), 1 + 4); // alloc + four ctors
}
