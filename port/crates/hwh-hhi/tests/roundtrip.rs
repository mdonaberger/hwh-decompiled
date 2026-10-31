//! law: ticket 005 acceptance — byte-exact round-trip (`cmp` equivalent:
//! length + bytes asserted) for ALL seven fixtures, plus the replay
//! invariant `Ok(parse(x)) ⇒ serialize(x) == x` under truncation.

mod common;

use common::{read_fixture, FIXTURES};

#[test]
fn roundtrip_byte_exact_all_seven_fixtures() {
    for name in FIXTURES {
        let original = read_fixture(name);
        let play = hwh_hhi::Play::parse(&original)
            .unwrap_or_else(|e| panic!("{}: parse failed: {}", name, e));
        let serialized = play.serialize();
        assert_eq!(
            serialized.len(),
            original.len(),
            "{}: length diverges",
            name
        );
        assert_eq!(serialized, original, "{}: bytes diverge", name);
    }
}

#[test]
fn truncation_never_panics_and_ok_implies_exact_replay() {
    // Full prefix sweep on demo.hhi; stride sweep on the rest. For every
    // prefix: parse returns Ok or Err (never panics), and Ok implies the
    // serialization reproduces the truncated bytes exactly.
    for (i, name) in FIXTURES.iter().enumerate() {
        let original = read_fixture(name);
        let stride = if i == 0 { 1 } else { 89 };
        let mut checked = 0u32;
        let mut ok_count = 0u32;
        for cut in (0..=original.len()).step_by(stride) {
            let prefix = &original[..cut];
            match hwh_hhi::Play::parse(prefix) {
                Ok(play) => {
                    assert_eq!(
                        play.serialize(),
                        prefix,
                        "{}: truncated prefix of {} bytes did not replay exactly",
                        name,
                        cut
                    );
                    ok_count += 1;
                }
                Err(_) => {}
            }
            checked += 1;
        }
        assert!(checked >= 1);
        assert!(ok_count >= 1, "{}: no prefix parsed", name);
    }
}

#[test]
fn malformed_inputs_error_without_panicking() {
    let cases: Vec<(&str, Vec<u8>)> = vec![
        ("empty", b"".to_vec()),
        ("bare keyword", b"Header:".to_vec()),
        ("missing fields", b"Header: 110 3047\r\n".to_vec()),
        // NOTE: junk after the header's 9th field is VALID padding (the
        // stale-buffer law — bioclass carries old Map text there), so a
        // "Nope: x" line must parse Ok; the malformed case is a header whose
        // 9th field is not followed by the separating space.
        (
            "missing space after 9th header field",
            b"Header: 1 2 3 4 5 6 7 8 9\r\nChar: 0 0 X\\0 2 26 2 6 0 0\r\n".to_vec(),
        ),
        (
            "char too few fields",
            b"Header: 110 10 10 5 0 1 1 0 0 \r\nChar: 0 0 Narrator\\0 2\r\n".to_vec(),
        ),
        (
            "char double space",
            b"Header: 110 10 10 5 0 1 1 0 0 \r\nChar: 0  0 Narrator\\0 2 26 2 6 0 0\r\n".to_vec(),
        ),
        (
            "unterminated command",
            b"Header: 110 10 10 5 0 0 1 0 0 \r\nChunk: 0 << 5 1538 \r\n".to_vec(),
        ),
        (
            "opcode too large",
            b"Header: 110 10 10 5 0 0 1 0 0 \r\nChunk: 0 << 300 1 >>\r\n".to_vec(),
        ),
        (
            "opcode missing",
            b"Header: 110 10 10 5 0 0 1 0 0 \r\nChunk: 0 << >>\r\n".to_vec(),
        ),
        (
            "int overflow in header",
            b"Header: 99999999999 10 10 5 0 0 1 0 0 \r\n".to_vec(),
        ),
        (
            "negative slot is fine grammar-wise but char field must parse",
            b"Header: 110 10 10 5 0 1 1 0 0 \r\nChar: 0 0 X\\0 2 26 2 6 0 notanumber\r\n".to_vec(),
        ),
    ];
    for (name, input) in cases {
        let result = hwh_hhi::Play::parse(&input);
        assert!(result.is_err(), "{}: expected error, got Ok", name);
    }
}
