// law: THE LIVE PASTE LINE gates (round 151) — the ord45 ClipPaste45
// (NX133D fn23 0x133d) driven through `hwh_editor::ScriptPaste` (the
// GUI Script pane's ⌘V host). Pins: the ARM B CF_TEXT law (U139Fetch →
// K20Size → Grow34 → the CR-STRIP copy loop 0x14df — skip 0x0a KEEP
// 0x0d, NUL-terminate, Ord34End1), the single Ord2Insert of the whole
// block (0x1570) + the U138Close, the ARM A private-format law (U142
// 0x3a19 → lock → TextListInit → the −4 gInstCount quirk → the SECOND
// U137Open 0x1423 → ARM C's one-step walk = ONE Ord10Show/Ord2Insert of
// the whole tail, Ord8Add census 0), the epilogue refresh census (the
// dirty byte, Ord42Extents x2 + the opening one = 3, Ord42Sync, the vt
// +0xc redraw, the API +0x290 close, the Ord48Dtor x2 flag-2 reverse
// scope), the empty-clipboard early epilogue, and the GUI line law (the
// list control's CR-split rows, "Label<quote" = the Para pair).

use hwh_editor::ScriptPaste;

#[test]
fn arm_b_is_the_cr_strip_single_insert() {
    // 0x14df..: skip 0x0a, keep everything else (CR KEPT); ONE Ord2Insert
    // of the whole buffer (0x1570); the list control CR-splits the rows.
    let mut p = ScriptPaste::default();
    let lines = p.paste_text("a\r\nb\r\nc"); // the Windows clipboard shape
    assert_eq!(lines, ["a", "b", "c"], "CRLF → CR-broken rows");
    // Ord2Insert(0x1570) pushes the WHOLE Grow34 buffer: Grow34(size+1)
    // → cap = size+2, the (WORD)cap HAlloc block = the string + the NUL
    // at wr + the slack zeros (here 7 clipboard bytes → cap 9).
    assert_eq!(
        p.inserts(),
        &[b"a\x0db\x0dc\x00\0\0\0".to_vec()],
        "the Grow34 buffer, NUL in place"
    );
    assert_eq!(p.clip_census(), (2, 1, 1, 1));
}

#[test]
fn tally_rides_the_ctor_and_the_minus4_quirk() {
    // TextListInit +1 (0x148f), gInstCount −= 4 (0x1496), the release
    // ladder adds the EhRelease55 word (0).
    let mut p = ScriptPaste::default();
    p.paste_text("hi");
    assert_eq!(p.tally(), -3, "1 − 4 + 0");
    let mut q = ScriptPaste::default();
    q.paste_text("");
    assert_eq!(q.tally(), 0, "the empty clipboard never inits");
}

#[test]
fn empty_clipboard_runs_the_early_epilogue() {
    // si == 0 (0x1446): straight to the epilogue — no insert, no close
    // (U138Close is ARM B's mid-path cell), the refresh census stands.
    let mut p = ScriptPaste::default();
    assert_eq!(p.paste_text(""), Vec::<String>::new());
    assert!(p.inserts().is_empty());
    assert_eq!(p.clip_census(), (2, 0, 1, 1), "the double open, no close");
    assert_eq!(p.refresh_census(), (3, 1, 1), "extents x3, sync, redraw");
    assert!(p.dirty(), "the +0x60 → +0x14 dirty byte");
    let (ctors, dtors) = p.scope();
    assert_eq!(ctors, &[0xe, 0x1a], "the OList48 locals, declaration order");
    assert_eq!(dtors, &[(0x1a, 2), (0xe, 2)], "scope-end pair, flag 2, reverse");
}

#[test]
fn arm_a_is_the_second_open_and_the_one_step_walk() {
    // di != 0 (0x13c5): lock the private block, TextListInit(src), −4,
    // unlock, the SECOND U137Open (0x1423), ARM C: the 0x3c single-check
    // at last_idx = 0 MISSES ('G') → r = −1 → block 1 takes the WHOLE
    // tail: Ord10Show(pair) + Ord2Insert(pair), ONE pass. Block 2's
    // Ord8Add is unreachable as rendered (NOTE, pinned).
    let mut p = ScriptPaste::default();
    let lines = p.paste_private(b"Gus<Hi>");
    assert_eq!(lines, ["Gus<Hi>"], "the whole tail inserts once");
    assert_eq!(p.shows(), &[b"Gus<Hi>\0".to_vec()], "the label pair");
    assert_eq!(p.adds(), 0, "block 2 unreachable (the render law)");
    assert_eq!(p.clip_census(), (2, 0, 1, 1), "the double open (no U138Close in ARM A)");
    assert_eq!(p.tally(), -3, "init(Some) +1, the quirk −4");
}

#[test]
fn gui_paste_law_pairs_label_and_quote() {
    // The GUI lane: ARM B inserts the block; rows = CR-split; a row's
    // "Label<quote" = the Ord10Show/Ord2Insert pair fused into the GUI's
    // Para; a marker-less row rides the standing label.
    let mut p = ScriptPaste::default();
    let lines = p.paste_text("Gus<Hi there>\rNix<Yo>\rAnd scene.");
    assert_eq!(lines, ["Gus<Hi there>", "Nix<Yo>", "And scene."]);
    // the app-side split law:
    let (label, body) = lines[0].split_once('<').unwrap();
    assert_eq!((label, body.trim_end_matches('>')), ("Gus", "Hi there"));
    // ARM A keeps the label census for the marker-less law:
    let mut q = ScriptPaste::default();
    q.paste_private(b"Marc<Welcome to Hollywood High>");
    assert_eq!(q.label(), "Marc<Welcome to Hollywood High>", "the shown pair");
}

#[test]
fn refresh_epilogue_is_the_pane_law() {
    // 0x185f..: the dirty byte, Ord42Extents (epilogue x2 — the opening
    // one rides the head: 3 total), Ord42Sync, the vt +0xc redraw, the
    // APIVTBL close, the OList48 scope-end pair.
    let mut p = ScriptPaste::default();
    p.paste_text("Cut to the roof.");
    assert_eq!(p.refresh_census(), (3, 1, 1));
    assert!(p.dirty());
    assert_eq!(p.clip_census().3, 1, "the +0x290 close");
    let (ctors, dtors) = p.scope();
    assert_eq!(ctors.len(), 2);
    assert_eq!(dtors, &[(0x1a, 2), (0xe, 2)]);
    assert_eq!(lines_of(&mut p, "again"), ["again"], "the pane re-pastes cleanly");
}

fn lines_of(p: &mut ScriptPaste, text: &str) -> Vec<String> {
    p.paste_text(text)
}
