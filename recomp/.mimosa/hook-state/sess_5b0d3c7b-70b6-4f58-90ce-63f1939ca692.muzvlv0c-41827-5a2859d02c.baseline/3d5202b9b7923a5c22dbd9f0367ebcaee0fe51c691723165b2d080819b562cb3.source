//! goldendiff — frame-level comparison of a recomp session against a golden
//! capture (ticket 003).
//!
//! Usage: goldendiff <recomp_frames_dir> <golden_frames_dir> [--start N]
//!                     [--out report.txt] [--cache <dir>]
//!
//! Both dirs hold numbered PNGs/JPGs. Each pair is converted to a 250x125
//! 24bpp BMP via macOS `sips`, luminance-compared with MAE; the golden
//! frame's best match within a ±4-frame slide window is scored.
//!
//! --cache enables a disk-backed luma cache (u8 grayscale, one file per
//! frame, keyed name+len+mtime) under the given dir — ticket 030's frozen
//! baseline depends on reruns being fast AND bit-stable: the resampler
//! (sips) is part of the procedure and must never change.

use std::collections::HashMap;
use std::path::{Path, PathBuf};

fn load_frames(dir: &PathBuf) -> Vec<PathBuf> {
    let mut v: Vec<std::fs::DirEntry> = std::fs::read_dir(dir)
        .unwrap_or_else(|e| panic!("read_dir {}: {e}", dir.display()))
        .filter_map(|e| e.ok())
        .filter(|e| {
            e.path()
                .extension()
                .map(|x| x == "png" || x == "jpg" || x == "bmp")
                .unwrap_or(false)
        })
        .collect();
    v.sort_by_key(|e| e.file_name());
    v.into_iter().map(|e| e.path()).collect()
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 3 {
        eprintln!(
            "usage: goldendiff <recomp_frames> <golden_frames> [--start N] [--out file] [--cache dir]"
        );
        std::process::exit(2);
    }
    let recomp_dir = PathBuf::from(&args[1]);
    let golden_dir = PathBuf::from(&args[2]);
    let start: usize = args
        .iter()
        .position(|a| a == "--start")
        .and_then(|i| args.get(i + 1))
        .and_then(|s| s.parse().ok())
        .unwrap_or(0);
    let cache_dir: Option<PathBuf> = args
        .iter()
        .position(|a| a == "--cache")
        .and_then(|i| args.get(i + 1))
        .map(PathBuf::from);
    if let Some(d) = &cache_dir {
        std::fs::create_dir_all(d).expect("create cache dir");
    }
    // luma memo: (path) -> Vec<u8>; disk-backed when --cache is set.
    let mut memo: HashMap<PathBuf, Vec<u8>> = HashMap::new();

    let recomp = load_frames(&recomp_dir);
    let golden = load_frames(&golden_dir);
    println!("recomp frames: {}, golden frames: {}", recomp.len(), golden.len());

    let mut maes: Vec<f64> = Vec::new();
    let mut per_frame: Vec<(usize, usize, f64)> = Vec::new();
    let n = golden.len().min(recomp.len() + start);
    for g in start..n {
        let gp = &golden[g];
        let ridx = g - start;
        if ridx >= recomp.len() {
            break;
        }
        let gl = luma_of(gp, cache_dir.as_deref(), &mut memo);
        let mut best = (f64::MAX, ridx);
        for r in ridx.saturating_sub(4)..=(ridx + 4).min(recomp.len() - 1) {
            let rl = luma_of(&recomp[r], cache_dir.as_deref(), &mut memo);
            let mae = mae_of_luma(&rl, &gl);
            if mae < best.0 {
                best = (mae, r);
            }
        }
        maes.push(best.0);
        per_frame.push((g, best.1, best.0));
    }
    let mean = maes.iter().sum::<f64>() / maes.len().max(1) as f64;
    let mut sorted = maes.clone();
    sorted.sort_by(|a, b| a.partial_cmp(b).unwrap());
    let median = sorted.get(sorted.len() / 2).copied().unwrap_or(0.0);
    let good = maes.iter().filter(|m| **m < 20.0).count();
    println!(
        "pairs: {}  mean MAE: {:.2}  median MAE: {:.2}  (<20: {}/{})",
        maes.len(),
        mean,
        median,
        good,
        maes.len()
    );
    if let Some(outi) = args.iter().position(|a| a == "--out") {
        let mut text = String::new();
        text.push_str(&format!("pairs {}\nmean {mean:.4}\n", maes.len()));
        for (g, r, m) in &per_frame {
            text.push_str(&format!("{g} {r} {m:.4}\n"));
        }
        let _ = std::fs::write(&args[outi + 1], text);
    }
}

fn mae_of_luma(a: &[u8], b: &[u8]) -> f64 {
    if a.len() != b.len() || a.is_empty() {
        return f64::MAX;
    }
    a.iter()
        .zip(b.iter())
        .map(|(x, y)| (*x as f64 - *y as f64).abs())
        .sum::<f64>()
        / a.len() as f64
}

/// Luminance with memoization. Non-BMP inputs go through sips → BMP once;
/// the u8 luma vector is memoized in-process and (with --cache) on disk,
/// keyed by name+len+mtime so a changed source re-converts.
fn luma_of(p: &Path, cache: Option<&Path>, memo: &mut HashMap<PathBuf, Vec<u8>>) -> Vec<u8> {
    if let Some(v) = memo.get(p) {
        return v.clone();
    }
    let cache_path = cache.map(|d| {
        let meta = std::fs::metadata(p).ok();
        let len = meta.as_ref().map(|m| m.len()).unwrap_or(0);
        let mtime = meta
            .and_then(|m| m.modified().ok())
            .and_then(|t| t.duration_since(std::time::UNIX_EPOCH).ok())
            .map(|d| d.as_secs())
            .unwrap_or(0);
        d.join(format!(
            "{}.{len}.{mtime}.luma",
            p.file_name().map(|s| s.to_string_lossy().to_string()).unwrap_or_default()
        ))
    });
    if let Some(cp) = &cache_path {
        if let Ok(bytes) = std::fs::read(cp) {
            memo.insert(p.to_path_buf(), bytes.clone());
            return bytes;
        }
    }
    let v: Vec<u8> = match to_luma_f64(p) {
        v if v.is_empty() => Vec::new(),
        v => v.iter().map(|x| x.round().clamp(0.0, 255.0) as u8).collect(),
    };
    if let Some(cp) = &cache_path {
        if !v.is_empty() {
            let _ = std::fs::write(cp, &v);
        }
    }
    memo.insert(p.to_path_buf(), v.clone());
    v
}

/// Convert to luminance. BMPs are parsed directly (fast path); anything
/// else goes through sips → BMP once.
fn to_luma_f64(p: &Path) -> Vec<f64> {
    if p.extension().map(|x| x == "bmp").unwrap_or(false) {
        if let Some(v) = parse_bmp(p) {
            return v;
        }
    }
    let tmp = std::env::temp_dir().join(format!("gd_{}.bmp", std::process::id()));
    let _ = std::fs::remove_file(&tmp);
    let out = tmp.to_string_lossy().to_string();
    let ok = std::process::Command::new("sips")
        .args([
            "-s", "format", "bmp",
            "--resampleHeightWidth", "125", "250",
            &p.to_string_lossy(), "--out", &out,
        ])
        .output()
        .map(|o| o.status.success())
        .unwrap_or(false);
    if !ok {
        return Vec::new();
    }
    let v = parse_bmp(&tmp).unwrap_or_default();
    let _ = std::fs::remove_file(&tmp);
    v
}

fn parse_bmp(p: &Path) -> Option<Vec<f64>> {
    let data = std::fs::read(p).ok()?;
    if data.len() < 54 {
        return None;
    }
    let offset = u32::from_le_bytes([data[10], data[11], data[12], data[13]]) as usize;
    let width = i32::from_le_bytes([data[18], data[19], data[20], data[21]]) as usize;
    let height = i32::from_le_bytes([data[22], data[23], data[24], data[25]]).abs() as usize;
    let bpp = u16::from_le_bytes([data[28], data[29]]);
    if bpp != 24 {
        return None;
    }
    let row_size = (width * 3 + 3) & !3;
    let mut luma = vec![0f64; width * height];
    for y in 0..height {
        let src_y = height - 1 - y; // BMP rows are bottom-up
        let start = offset + src_y * row_size;
        if start + width * 3 > data.len() {
            return None;
        }
        let row = &data[start..start + width * 3];
        for x in 0..width {
            let b = row[x * 3] as f64;
            let g = row[x * 3 + 1] as f64;
            let r = row[x * 3 + 2] as f64;
            luma[y * width + x] = 0.299 * r + 0.587 * g + 0.114 * b;
        }
    }
    Some(luma)
}
