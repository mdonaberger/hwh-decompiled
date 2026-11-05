//! hwh-assets-verify — full-corpus oracle sweep (ticket 004 §4).
//!
//! Walks every `iso_extract/*.RF`, re-decodes + re-emits EVERY image/sound/
//! text resource with the dumper's naming law into a temp dir, and compares
//! byte-for-byte against `extracted/`.
//!
//! law: naming `sanitize_filename(name) + "_" + id` —
//! hollywood-asset-dumper/src/main.rs:91-201 (`process_rf` dispatch +
//! `sanitize_filename`). PICT is copy-through compared, informational only.
//! ICONS (HH16.EXE icons/cursors, dumper icons.rs) is out of scope here.

use hwh_assets::{clut, im08, mac_roman, palette, png, rf, snd, text, wav};
use std::path::{Path, PathBuf};

fn main() {
    let root = match parse_root() {
        Ok(r) => r,
        Err(msg) => {
            eprintln!("{}", msg);
            std::process::exit(2);
        }
    };
    let iso_dir = root.join("iso_extract");
    let extracted = root.join("extracted");
    if !iso_dir.join("MAIN.RF").exists() {
        eprintln!(
            "error: MAIN.RF not found under {} — pass --root <repo> or set HWH_ROOT to the hwh-decompiled repo root",
            iso_dir.display()
        );
        std::process::exit(2);
    }
    if !extracted.exists() {
        eprintln!("error: extracted/ not found at {}", extracted.display());
        std::process::exit(2);
    }

    // Master palette, realized once (same order as the dumper's main()).
    let master_clut = match clut::get_clut(&iso_dir.join("MAIN.RF"), 999) {
        Some(c) => c,
        None => {
            eprintln!("error: could not load clut 999 from MAIN.RF");
            std::process::exit(2);
        }
    };
    let realized = palette::realize(&master_clut);

    // Temp output tree mirroring extracted/'s layout (dirs created per-RF below).
    let tmp = std::env::temp_dir().join(format!("hwh-assets-verify-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&tmp);

    let mut mismatches: Vec<(String, &'static str)> = Vec::new();
    let mut pict_ok = 0u32;
    let mut pict_total = 0u32;

    // Re-emit every resource from every .RF (sorted, like the dumper).
    let mut rf_files: Vec<PathBuf> = std::fs::read_dir(&iso_dir)
        .expect("cannot read iso_extract dir")
        .filter_map(|e| e.ok())
        .map(|e| e.path())
        .filter(|p| {
            p.extension()
                .is_some_and(|e| e.eq_ignore_ascii_case("rf"))
        })
        .collect();
    rf_files.sort();

    for rf_path in &rf_files {
        let base = rf_path
            .file_stem()
            .map(|s| s.to_string_lossy().into_owned())
            .unwrap_or_default();
        let data = match std::fs::read(rf_path) {
            Ok(d) => d,
            Err(e) => {
                eprintln!("  cannot read {}: {}", rf_path.display(), e);
                continue;
            }
        };
        let resources = match rf::parse_resource_map(&data) {
            Ok(r) => r,
            Err(e) => {
                eprintln!("  resource map parse error in {}: {}", rf_path.display(), e);
                continue;
            }
        };

        for res in &resources {
            let res_data = match rf::read_resource_data(&data, res) {
                Some(d) => d,
                None => continue,
            };
            let name = sanitize_filename(&res.name);
            let stem = format!("{}_{}", name, res.id);

            match res.type_code.as_str() {
                "Im08" => {
                    if let Some(img) = im08::decode(&res_data) {
                        let dir = tmp.join(&base).join("images");
                        let _ = std::fs::create_dir_all(&dir);
                        let path = dir.join(format!("{}.png", stem));
                        // The decode stays RAW (im08 module header); the
                        // dumper's PNG EXPORT folds outline 0 → 255
                        // (hollywood-asset-dumper/src/im08.rs:69-71) and
                        // extracted/ is that post-remap corpus, so the
                        // byte-for-byte compare applies the same export fold.
                        let export: Vec<u8> = img
                            .pixels
                            .iter()
                            .map(|&v| if v == 0 { 255 } else { v })
                            .collect();
                        png::write_indexed(
                            &path,
                            &export,
                            img.width,
                            img.height,
                            &realized,
                            img.transparent_index,
                        );
                    }
                    // decode failures surface as missing files during compare
                }
                "snd " => {
                    if let Some(wav_data) = snd::decode(&res_data) {
                        let dir = tmp.join(&base).join("sounds");
                        let _ = std::fs::create_dir_all(&dir);
                        let path = dir.join(format!("{}.wav", stem));
                        wav::write(&path, &wav_data);
                    }
                }
                "TEXT" => {
                    let dir = tmp.join(&base).join("text");
                    let _ = std::fs::create_dir_all(&dir);
                    let path = dir.join(format!("{}.txt", stem));
                    text::write_text(&path, &mac_roman::decode(&res_data));
                }
                "STR#" => {
                    if let Some(s) = text::decode_str_array(&res_data) {
                        let dir = tmp.join(&base).join("text");
                        let _ = std::fs::create_dir_all(&dir);
                        let path = dir.join(format!("{}.txt", stem));
                        text::write_text(&path, &s);
                    }
                }
                "STR " => {
                    if let Some(s) = text::decode_pascal_string(&res_data) {
                        let dir = tmp.join(&base).join("text");
                        let _ = std::fs::create_dir_all(&dir);
                        let path = dir.join(format!("{}.txt", stem));
                        text::write_text(&path, &s);
                    }
                }
                "PICT" => {
                    // Copy-through (informational compare happens below; not a gate).
                    let dir = tmp.join(&base).join("pict");
                    let _ = std::fs::create_dir_all(&dir);
                    let path = dir.join(format!("{}.pct", stem));
                    let _ = std::fs::write(&path, &res_data);
                }
                _ => {} // skip unhandled types (icons live in HOLLYWD.RF but are not requested)
            }
        }
    }

    // Compare per kind, both directions.
    let counts = compare_kind(&extracted, &tmp, "images", "png", &mut mismatches);
    let snd_counts = compare_kind(&extracted, &tmp, "sounds", "wav", &mut mismatches);
    let txt_counts = compare_kind(&extracted, &tmp, "text", "txt", &mut mismatches);

    // PICT informational compare (copy-through, not a gate).
    let mut oracle_picts: Vec<PathBuf> = Vec::new();
    for stem in &stems_of(&extracted) {
        collect_ext(&stem.join("pict"), "pct", &mut oracle_picts);
    }
    oracle_picts.sort();
    for p in &oracle_picts {
        pict_total += 1;
        let rel = p.strip_prefix(&extracted).unwrap_or(p);
        let cand = tmp.join(rel);
        if let (Ok(ours), Ok(theirs)) = (std::fs::read(&cand), std::fs::read(p)) {
            if ours == theirs {
                pict_ok += 1;
            }
        }
    }

    println!(
        "images {}/{}  sounds {}/{}  text {}/{}",
        counts.0, counts.1, snd_counts.0, snd_counts.1, txt_counts.0, txt_counts.1
    );
    println!("pict {}/{} (informational, not a gate)", pict_ok, pict_total);

    if mismatches.is_empty() {
        println!("mismatches 0");
    } else {
        println!("mismatches {} (first {}):", mismatches.len(), mismatches.len().min(10));
        for (path, kind) in mismatches.iter().take(10) {
            println!("  [{}] {}", kind, path);
        }
    }

    let _ = std::fs::remove_dir_all(&tmp);

    let pass = counts.0 == counts.1
        && snd_counts.0 == snd_counts.1
        && txt_counts.0 == txt_counts.1
        && mismatches.is_empty();
    std::process::exit(if pass { 0 } else { 1 });
}

/// Byte-compare one kind: oracle files under extracted/<STEM>/<kind>/ against
/// the re-emitted tmp/<STEM>/<kind>/ counterparts, plus extra emitted files.
fn compare_kind(
    extracted: &Path,
    tmp: &Path,
    kind_dir: &'static str,
    ext: &str,
    mismatches: &mut Vec<(String, &'static str)>,
) -> (u32, u32) {
    let mut oracle_files: Vec<PathBuf> = Vec::new();
    let mut stems: Vec<PathBuf> = std::fs::read_dir(extracted)
        .map(|rd| {
            rd.filter_map(|e| e.ok())
                .map(|e| e.path())
                .filter(|p| p.is_dir())
                .collect()
        })
        .unwrap_or_default();
    stems.sort();
    for stem in &stems {
        collect_ext(&stem.join(kind_dir), ext, &mut oracle_files);
    }
    oracle_files.sort();

    let mut matched = 0u32;
    let total = oracle_files.len() as u32;
    for oracle in &oracle_files {
        // …/<extracted>/<DIR>/<kind>/<name> → …/<tmp>/<DIR>/<kind>/<name>
        let rel = match oracle.strip_prefix(extracted) {
            Ok(r) => r,
            Err(_) => continue,
        };
        let cand = tmp.join(rel);
        match std::fs::read(&cand) {
            Ok(bytes) => {
                if bytes == std::fs::read(oracle).unwrap_or_default() {
                    matched += 1;
                } else {
                    push_capped(mismatches, (rel.to_string_lossy().into_owned(), kind_dir));
                }
            }
            Err(_) => {
                push_capped(mismatches, (rel.to_string_lossy().into_owned(), kind_dir));
            }
        }
    }

    // Extra files we emitted that the oracle doesn't have (would mean the
    // port's decode differs from the dumper's — a law divergence).
    let mut emitted: Vec<PathBuf> = Vec::new();
    collect_ext(&tmp.join(kind_dir), ext, &mut emitted);
    for e in emitted {
        let rel = match e.strip_prefix(tmp) {
            Ok(r) => r,
            Err(_) => continue,
        };
        if !extracted.join(rel).exists() {
            push_capped(mismatches, (format!("{} (extra)", rel.to_string_lossy()), kind_dir));
        }
    }

    (matched, total)
}

fn push_capped(mismatches: &mut Vec<(String, &'static str)>, m: (String, &'static str)) {
    if mismatches.len() < 10_000 {
        mismatches.push(m);
    }
}

fn collect_ext(dir: &Path, ext: &str, out: &mut Vec<PathBuf>) {
    let Ok(entries) = std::fs::read_dir(dir) else {
        return;
    };
    for e in entries.flatten() {
        let p = e.path();
        if p.is_dir() {
            collect_ext(&p, ext, out);
        } else if p.extension().is_some_and(|x| x.eq_ignore_ascii_case(ext)) {
            out.push(p);
        }
    }
}

fn stems_of(extracted: &Path) -> Vec<PathBuf> {
    let mut stems: Vec<PathBuf> = std::fs::read_dir(extracted)
        .map(|rd| {
            rd.filter_map(|e| e.ok())
                .map(|e| e.path())
                .filter(|p| p.is_dir())
                .collect()
        })
        .unwrap_or_default();
    stems.sort();
    stems
}

/// law: hollywood-asset-dumper/src/main.rs:186-201 — sanitize a resource
/// name for use as a filename (matches Python's sanitize_filename).
fn sanitize_filename(name: &str) -> String {
    let clean: String = name
        .chars()
        .map(|c| {
            if c.is_alphanumeric() || matches!(c, ' ' | '_' | '-' | '(' | ')' | '[' | ']') {
                c
            } else {
                '_'
            }
        })
        .collect();
    let trimmed = clean.trim();
    if trimmed.is_empty() {
        "unnamed".to_string()
    } else {
        trimmed.to_string()
    }
}

fn parse_root() -> Result<PathBuf, String> {
    let mut args = std::env::args().skip(1);
    let mut root: Option<PathBuf> = None;
    while let Some(a) = args.next() {
        match a.as_str() {
            "--root" => {
                root = Some(PathBuf::from(
                    args.next().ok_or("--root needs a value")?,
                ));
            }
            other => {
                return Err(format!(
                    "unknown argument: {}\nusage: hwh-assets-verify [--root <repo-root>]",
                    other
                ));
            }
        }
    }
    if let Some(r) = root {
        return Ok(r);
    }
    if let Ok(env) = std::env::var("HWH_ROOT") {
        return Ok(PathBuf::from(env));
    }
    // Default: cargo layout — port/target/release/hwh-assets-verify → repo root.
    // ancestors() yields the exe itself first: [exe, release, target, port, repo].
    let exe = std::env::current_exe().map_err(|e| format!("cannot locate exe: {}", e))?;
    if let Some(repo) = exe.ancestors().nth(4) {
        return Ok(repo.to_path_buf());
    }
    Err("cannot determine repo root — pass --root <repo> or set HWH_ROOT".into())
}
