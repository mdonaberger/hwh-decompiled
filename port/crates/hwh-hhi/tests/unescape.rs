//! HHI escape decoding (HHI_FORMAT.md §2/§4 + ticket 003): `\s` space,
//! `\0` terminator, `\r` title prefix; undocumented escapes verbatim.

#[test]
fn title_token_decodes_to_display_text() {
    // The demo's real op-9 token (demo.hhi chunk 0).
    assert_eq!(hwh_hhi::unescape("\\rFriends\\sForever?\\0"), "\rFriends Forever?");
}

#[test]
fn terminator_stops_decode_and_unknown_escapes_stay() {
    assert_eq!(hwh_hhi::unescape("Gus\\0"), "Gus");
    assert_eq!(hwh_hhi::unescape("before\\0after"), "before");
    assert_eq!(hwh_hhi::unescape("a\\qb"), "a\\qb", "undocumented escape stays verbatim");
    assert_eq!(hwh_hhi::unescape("trailing\\"), "trailing\\", "lone backslash stays");
    assert_eq!(hwh_hhi::unescape("plain"), "plain");
}

#[test]
fn names_decode_the_same_way() {
    // Char: records carry `Gus\0`-style names (HHI_FORMAT.md §2).
    assert_eq!(hwh_hhi::unescape("Narrator\\0"), "Narrator");
    assert_eq!(hwh_hhi::unescape("Two\\sWords\\0"), "Two Words");
}
