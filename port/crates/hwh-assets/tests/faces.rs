// The embedded corpus: every face decodes and carries the census-
// pinned coverage (FONT-LAW.md §2).
use hwh_assets::faces::Face;

#[test]
fn embedded_corpus_decodes_with_pinned_coverage() {
    let expect = [
        (Face::Times, 95),
        (Face::Mini, 95),
        (Face::HelvBold, 95),
        (Face::HelvBold10, 95),
        (Face::HelvBold11, 95),
        (Face::HelvBold14, 95),
        (Face::Helv, 95),
        (Face::SystemWide, 94),
        (Face::System, 74),
        (Face::EditorPartial, 25),
        (Face::MarkerFelt, 95),
    ];
    for (face, n) in expect {
        let a = face.atlas();
        assert_eq!(a.count(), n, "{face:?} glyph count");
        // every printable glyph present for the full-coverage faces
        if n == 95 {
            for c in 32..=126u8 {
                assert!(a.glyph(c).is_some(), "{face:?} missing '{}'", c as char);
            }
        }
    }
    // the frozen default IS the Times carve: same first-glyph bytes
    assert_eq!(
        Face::Times.atlas().glyph(b'A').unwrap().coverage,
        hwh_assets::GlyphAtlas::decode(include_bytes!("../fonts/font.bin"))
            .unwrap()
            .glyph(b'A')
            .unwrap()
            .coverage
    );
}
