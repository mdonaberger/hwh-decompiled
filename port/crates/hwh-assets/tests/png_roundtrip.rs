//! Ticket 004 §3: prove the strict dialect decoder BEFORE it is trusted
//! against oracles — `write_indexed` → `read_indexed` round-trips indices,
//! PLTE and tRNS on synthetic data across several geometries.

use hwh_assets::png;
use std::path::PathBuf;

struct Case {
    tag: &'static str,
    width: u32,
    height: u32,
    transparent: Option<u8>,
}

#[test]
fn png_roundtrip_indices_plte_trns() {
    let tmp = std::env::temp_dir().join(format!("hwh-png-roundtrip-{}", std::process::id()));
    let _ = std::fs::create_dir_all(&tmp);

    let cases = [
        Case { tag: "1x1", width: 1, height: 1, transparent: Some(255) },
        Case { tag: "7x5", width: 7, height: 5, transparent: None },
        Case { tag: "259x173", width: 259, height: 173, transparent: Some(0) },
        Case { tag: "640x455", width: 640, height: 455, transparent: Some(255) },
    ];

    for case in &cases {
        let n = (case.width * case.height) as usize;
        // Deterministic index data (LCG — no PRNG crate; PLAN.md bans rand
        // in the port, synthetic test data is fine and reproducible).
        let mut x: u32 = 0x1357_9BDF;
        let mut pixels = Vec::with_capacity(n);
        for _ in 0..n {
            x = x.wrapping_mul(1_664_525).wrapping_add(1_013_904_223);
            pixels.push((x >> 16) as u8);
        }

        let palette = std::array::from_fn(|i: usize| hwh_assets::Rgb {
            r: (i.wrapping_mul(37) ^ (i << 2)) as u8,
            g: (i.wrapping_mul(91)) as u8,
            b: (i.wrapping_add(17) ^ (i >> 1)) as u8,
        });

        let path: PathBuf = tmp.join(format!("{}.png", case.tag));
        assert!(
            png::write_indexed(
                &path,
                &pixels,
                case.width,
                case.height,
                &palette,
                case.transparent,
            ),
            "write {} failed",
            path.display()
        );

        let decoded = png::read_indexed(&std::fs::read(&path).expect("read back"))
            .unwrap_or_else(|e| panic!("read_indexed {}: {}", case.tag, e));

        assert_eq!(decoded.width, case.width, "{}", case.tag);
        assert_eq!(decoded.height, case.height, "{}", case.tag);
        assert_eq!(decoded.pixels, pixels, "{}: index plane", case.tag);
        assert_eq!(
            decoded.transparent_index, case.transparent,
            "{}: tRNS",
            case.tag
        );
        for i in 0..256 {
            assert_eq!(
                (decoded.palette[i].r, decoded.palette[i].g, decoded.palette[i].b),
                (palette[i].r, palette[i].g, palette[i].b),
                "{}: palette entry {}",
                case.tag,
                i
            );
        }
    }

    let _ = std::fs::remove_dir_all(&tmp);
}

/// The decoder must REJECT dialect violations, not approximate them.
#[test]
fn png_read_rejects_off_dialect() {
    let tmp = std::env::temp_dir().join(format!("hwh-png-reject-{}", std::process::id()));
    let _ = std::fs::create_dir_all(&tmp);

    let palette = std::array::from_fn(|i: usize| hwh_assets::Rgb::new(i as u8, i as u8, i as u8));
    let pixels = vec![7u8; 16];

    // A filter byte != 0 in scanline 1 must be rejected.
    let path = tmp.join("badfilter.png");
    write_with_corrupted_filter(&path, &pixels, 4, 4, &palette, 0x01);
    let err = png::read_indexed(&std::fs::read(&path).unwrap()).unwrap_err();
    assert!(err.contains("filter"), "expected filter rejection, got: {}", err);

    // A flipped payload byte must break the CRC check.
    let path = tmp.join("badcrc.png");
    assert!(png::write_indexed(&path, &pixels, 4, 4, &palette, None));
    let mut bytes = std::fs::read(&path).unwrap();
    let mid = bytes.len() / 2;
    bytes[mid] ^= 0xFF;
    let err = png::read_indexed(&bytes).unwrap_err();
    assert!(
        err.contains("CRC") || err.contains("Adler") || err.contains("filter"),
        "expected corruption rejection, got: {}",
        err
    );

    let _ = std::fs::remove_dir_all(&tmp);
}

/// Hand-assemble a dialect PNG whose scanline filter bytes are `filter`,
/// repairing the IDAT chunk CRC so the decoder reaches the filter check
/// (CRC fires first otherwise — that path is covered by the next test).
fn write_with_corrupted_filter(
    path: &std::path::Path,
    pixels: &[u8],
    width: u32,
    height: u32,
    palette: &[hwh_assets::Rgb; 256],
    filter: u8,
) -> bool {
    // Build the correct PNG, then swap every scanline filter byte.
    let ok = png::write_indexed(path, pixels, width, height, palette, None);
    if !ok {
        return false;
    }
    let mut bytes = std::fs::read(path).unwrap();
    // Scanlines start right after the zlib header (2 bytes) inside the IDAT.
    // Find IDAT data start.
    let mut pos = 8usize;
    while pos + 8 <= bytes.len() {
        let len = u32::from_be_bytes([bytes[pos], bytes[pos + 1], bytes[pos + 2], bytes[pos + 3]])
            as usize;
        if &bytes[pos + 4..pos + 8] == b"IDAT" {
            let start = pos + 8 + 2; // skip zlib header
            let stride = width as usize + 1;
            for y in 0..height as usize {
                bytes[start + y * stride] = filter;
            }
            // Repair the zlib Adler-32 (over the raw stored payload) and
            // then the chunk CRC, so only the filter check can fire.
            let raw_len = (width as usize + 1) * height as usize;
            let raw = &bytes[start + 5..start + 5 + raw_len]; // past block header
            let adler = adler32_local(raw);
            let adler_pos = pos + 8 + len - 4;
            bytes[adler_pos..adler_pos + 4].copy_from_slice(&adler.to_be_bytes());
            let crc = crc32_local(&bytes[pos + 4..pos + 8 + len]);
            bytes[pos + 8 + len..pos + 8 + len + 4].copy_from_slice(&crc.to_be_bytes());
            break;
        }
        pos += 8 + len + 4;
    }
    std::fs::write(path, &bytes).is_ok()
}

/// Minimal CRC32 for test-side chunk repair only.
fn crc32_local(data: &[u8]) -> u32 {
    let mut crc = 0xFFFF_FFFFu32;
    for &b in data {
        crc ^= b as u32;
        for _ in 0..8 {
            crc = if crc & 1 != 0 { 0xEDB8_8320 ^ (crc >> 1) } else { crc >> 1 };
        }
    }
    crc ^ 0xFFFF_FFFF
}

/// Minimal Adler-32 for test-side stream repair only.
fn adler32_local(data: &[u8]) -> u32 {
    const MOD: u32 = 65521;
    let (mut a, mut b) = (1u32, 0u32);
    for &byte in data {
        a = (a + byte as u32) % MOD;
        b = (b + a) % MOD;
    }
    (b << 16) | a
}
