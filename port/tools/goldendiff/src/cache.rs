//! Luma cache — the ONLY mutable state of goldendiff, by ticket 010 §1:
//! run under `--cache <dir under target/>`. Entries are keyed by the
//! canonical input path + its mtime (nanosecond precision), so a
//! re-captured or re-converted golden frame invalidates its own entry.
//!
//! Entry format (fixed, versioned magic): `HGL1` + u32le width + u32le
//! height + width*height luma bytes. On a miss the golden JPG is converted
//! to BMP once via the platform `sips` tool, parsed (bmp.rs), reduced to
//! luma, cached, and the intermediate BMP is deleted. `sips` is only
//! invoked on a miss; a fully warm cache runs with zero external tools.

use crate::bmp::read_bmp_luma;
use crate::luma::Luma;
use std::path::Path;
use std::process::Command;
use std::time::SystemTime;

const MAGIC: &[u8; 4] = b"HGL1";

fn fnv1a64(bytes: &[u8]) -> u64 {
    let mut h: u64 = 0xcbf2_9ce4_8422_2325;
    for &b in bytes {
        h ^= b as u64;
        h = h.wrapping_mul(0x0000_0100_0000_01b3);
    }
    h
}

/// Cache entry filename: `gdl-<fnv1a64(path)>-<secs>-<nanos>.luma`.
fn entry_name(path: &Path, mtime: SystemTime) -> String {
    let canon = path.to_string_lossy();
    let (secs, nanos) = match mtime.duration_since(SystemTime::UNIX_EPOCH) {
        Ok(d) => (d.as_secs(), d.subsec_nanos()),
        Err(e) => {
            let d = e.duration();
            (0, d.subsec_nanos().wrapping_add(1))
        }
    };
    format!(
        "gdl-{:016x}-{}-{}.luma",
        fnv1a64(canon.as_bytes()),
        secs,
        nanos
    )
}

pub struct CacheStats {
    pub hits: u32,
    pub misses: u32,
}

/// Luma of `jpg`, via the cache dir. FNV-1a is implemented inline (few
/// lines, no dependency); see module doc for the key formula.
pub fn load_or_build_luma(jpg: &Path, cache_dir: &Path, stats: &mut CacheStats) -> Result<Luma, String> {
    let meta = std::fs::metadata(jpg)
        .map_err(|e| format!("stat {}: {}", jpg.display(), e))?;
    let mtime = meta
        .modified()
        .map_err(|e| format!("mtime {}: {}", jpg.display(), e))?;
    let entry = cache_dir.join(entry_name(&jpg.canonicalize().unwrap_or_else(|_| jpg.to_path_buf()), mtime));

    if let Ok(l) = read_entry(&entry) {
        stats.hits += 1;
        return Ok(l);
    }
    stats.misses += 1;

    std::fs::create_dir_all(cache_dir)
        .map_err(|e| format!("cache dir {}: {}", cache_dir.display(), e))?;
    let bmp_path = cache_dir.join(format!(
        "gdl-tmp-{}-{}.bmp",
        std::process::id(),
        entry_name(jpg, mtime)
    ));
    let out = Command::new("sips")
        .args(["-s", "format", "bmp"])
        .arg(jpg)
        .arg("--out")
        .arg(&bmp_path)
        .output()
        .map_err(|e| {
            "cannot run `sips` (macOS built-in) to convert the golden JPG once: \
             pre-populate the cache by running goldendiff once on a macOS host, \
             or convert the frames yourself and keep the .luma entries — key = \
             gdl-<fnv1a64 of canonical path>-<mtime secs>-<mtime nanos>.luma; \
             sips error: ".to_string()
                + &e.to_string()
        })?;
    if !out.status.success() {
        let _ = std::fs::remove_file(&bmp_path);
        return Err(format!(
            "sips failed for {}: {}",
            jpg.display(),
            String::from_utf8_lossy(&out.stderr).trim()
        ));
    }
    let bmp = std::fs::read(&bmp_path)
        .map_err(|e| format!("read {}: {}", bmp_path.display(), e))?;
    let luma = read_bmp_luma(&bmp).map_err(|e| {
        let _ = std::fs::remove_file(&bmp_path);
        format!("{} (from {})", e, jpg.display())
    })?;
    let _ = std::fs::remove_file(&bmp_path);

    let mut bytes = Vec::with_capacity(12 + luma.rows.len());
    bytes.extend_from_slice(MAGIC);
    bytes.extend_from_slice(&luma.width.to_le_bytes());
    bytes.extend_from_slice(&luma.height.to_le_bytes());
    bytes.extend_from_slice(&luma.rows);
    // Same-mtime concurrent writers produce identical bytes — last one wins.
    std::fs::write(&entry, bytes).map_err(|e| format!("cache write {}: {}", entry.display(), e))?;
    Ok(luma)
}

fn read_entry(entry: &Path) -> Result<Luma, String> {
    let data = std::fs::read(entry).map_err(|e| format!("read {}: {}", entry.display(), e))?;
    if data.len() < 12 || &data[0..4] != MAGIC {
        return Err(format!("bad cache entry {}", entry.display()));
    }
    let width = u32::from_le_bytes([data[4], data[5], data[6], data[7]]);
    let height = u32::from_le_bytes([data[8], data[9], data[10], data[11]]);
    let rows = &data[12..];
    if rows.len() != (width as usize) * (height as usize) {
        return Err(format!("cache entry size mismatch {}", entry.display()));
    }
    Ok(Luma {
        width,
        height,
        rows: rows.to_vec(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::path::PathBuf;

    fn write_temp_jpg(dir: &Path, name: &str, body: &[u8]) -> PathBuf {
        let p = dir.join(name);
        std::fs::write(&p, body).unwrap();
        p
    }

    #[test]
    fn key_tracks_path_and_mtime() {
        let dir = std::env::temp_dir().join(format!("gdl-test-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let a = write_temp_jpg(&dir, "a.jpg", b"x");
        let b = write_temp_jpg(&dir, "b.jpg", b"x");
        let ma = a.metadata().unwrap().modified().unwrap();
        assert_ne!(
            entry_name(&a, ma),
            entry_name(&b, ma),
            "same mtime, different path must differ"
        );
        let mb = b.metadata().unwrap().modified().unwrap();
        let bumped = mb + std::time::Duration::from_nanos(1);
        assert_ne!(entry_name(&b, mb), entry_name(&b, bumped));
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn roundtrip_entry() {
        let dir = std::env::temp_dir().join(format!("gdl-test2-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let entry = dir.join("gdl-test.luma");
        let l = Luma {
            width: 3,
            height: 2,
            rows: vec![1, 2, 3, 4, 5, 6],
        };
        let mut bytes = Vec::new();
        bytes.extend_from_slice(MAGIC);
        bytes.extend_from_slice(&l.width.to_le_bytes());
        bytes.extend_from_slice(&l.height.to_le_bytes());
        bytes.extend_from_slice(&l.rows);
        std::fs::write(&entry, &bytes).unwrap();
        let back = read_entry(&entry).unwrap();
        assert_eq!((back.width, back.height), (3, 2));
        assert_eq!(back.rows, vec![1, 2, 3, 4, 5, 6]);
        let _ = std::fs::remove_dir_all(&dir);
    }

    #[test]
    fn missing_sips_is_a_clear_error() {
        // A nonexistent input must fail with a stat error before any
        // conversion is attempted (cache stays untouched).
        let mut stats = CacheStats { hits: 0, misses: 0 };
        let err = load_or_build_luma(
            Path::new("/nonexistent/gdl-nope.jpg"),
            Path::new("/tmp/gdl-never"),
            &mut stats,
        )
        .unwrap_err();
        assert!(err.contains("/nonexistent/gdl-nope.jpg"));
        assert_eq!((stats.hits, stats.misses), (0, 0));
    }
}
