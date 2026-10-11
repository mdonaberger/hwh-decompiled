//! Segment 11c0 scanf templates — the format contract.
//!
//! These are the literal format strings the original parser uses (MAIN16.DLL
//! seg 11c0; symbol names from the Ghidra decompilation). The Rust parser in
//! `parse.rs` must accept exactly the inputs these templates accept; tests
//! assert these constants never drift.

/// `s_Header___hd__ld__ld__hd__hd__hd___11c0_127c`
pub const HEADER_TEMPLATE: &str = "Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd";

/// `s____s__02d_02d_02d_02d_02d_02d_02d_4d_11c0_4e3f` (Char: lines)
pub const CHAR_TEMPLATE: &str = "%s%s%02d%02d%02d%02d%02d%02d%02d%4d";

/// `s_..._11c0_4c0e` (Map slot entries)
pub const MAP_TEMPLATE: &str = "%02d%02d%04d%2d%02d%02d%02d";

#[cfg(test)]
mod tests {
    use super::{CHAR_TEMPLATE, HEADER_TEMPLATE, MAP_TEMPLATE};

    #[test]
    fn templates_match_seg_11c0() {
        assert_eq!(HEADER_TEMPLATE, "Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd");
        assert_eq!(CHAR_TEMPLATE, "%s%s%02d%02d%02d%02d%02d%02d%02d%4d");
        assert_eq!(MAP_TEMPLATE, "%02d%02d%04d%2d%02d%02d%02d");
    }
}
