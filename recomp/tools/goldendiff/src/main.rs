//! goldendiff — frame-level comparison of a recomp session against a golden
//! capture (ticket 003).
//!
//! Usage: goldendiff <recomp_frames_dir> <golden_frames_dir> [--start N]
//!                     [--out report.txt] [--cache <dir>]
//!                     [--crop-golden x0,y0,x1,y1]
//!
//! Both dirs hold numbered PNGs/JPGs. Each pair is converted to a 250x125
//! 24bpp BMP via macOS `sips`, luminance-compared with MAE; the golden
//! frame's best match within a ±4-frame slide window is scored.
//!
//! --crop-golden (AMENDMENT 2, .taskloom/OBJECTIVE.md) switches only the
//! GOLDEN side to: sips → full-size BMP, crop to the exclusive rect in
//! memory, sips --resampleHeightWidth 455 640 onto the recomp canvas, then
//! the common 250x125 step. Absent the flag the v1 chain runs
//! bit-identically.
//!
//! --cache enables a disk-backed luma cache (u8 grayscale, one file per
//! frame, keyed name+len+mtime plus the procedure tag: "-c<crop>" when
//! --crop-golden is set) under the given dir — ticket 030's frozen
//! baseline depends on reruns being fast AND bit-stable: the resampler
//! (sips) is part of the procedure and must never change.
//!
//! --audio mode: compare two PCM WAVs instead of frames (ticket 003 §2).
//! Hand-rolled RIFF walker (no crates, workspace policy), NCC auto-alignment
//! with a coarse-to-fine probe, first-divergence with ms tolerance,
//! speech-LUT masking, and per-10 s band MAE. See the audio section below.
//!
//! --events mode: compare two events.jsonl files as normalized records —
//! (tick, event) plus char/line/dur_ms on speech records; msg/text/frame
//! are dropped, so free-text template edits never diverge. See the events
//! section below.
//!
//! --vm-manifest mode: the golden side is a TSV manifest of VM-capture
//! desktop JPGs keyed by wall-clock tick (30 ticks/s); the recomp side is a
//! rendered frame directory numbered by render order, where frame k is
//! written at tick ticks_per_frame*(k-1). Golden tick T therefore pairs
//! with base name round(T/ticks_per_frame)+1 and the ±4 slide becomes a ±4
//! NAME window; ticks_per_frame = tick_rate/fps from meta.toml beside the
//! frames dir (default 3). Rows whose window is empty — the render is
//! shorter than the capture — are skipped and counted, never invented.
//! The golden side runs the --crop-golden chain when the flag is given.

use std::collections::HashMap;
use std::path::{Path, PathBuf};

/// Golden-side source crop rect in pixels; x1/y1 exclusive (--crop-golden).
type CropRect = (u32, u32, u32, u32);

/// Parse "x0,y0,x1,y1" into an exclusive rect; None unless all four
/// fields are unsigned ints and the rect is non-empty.
fn parse_crop(s: &str) -> Option<CropRect> {
    let parts: Vec<&str> = s.split(',').collect();
    if parts.len() != 4 {
        return None;
    }
    let n: Vec<u32> = parts.iter().map(|p| p.parse().ok()).collect::<Option<_>>()?;
    match n[..] {
        [x0, y0, x1, y1] if x0 < x1 && y0 < y1 => Some((x0, y0, x1, y1)),
        _ => None,
    }
}

/// Cache-key tag partitioning luma-cache entries by procedure: v1 runs
/// use "" and cropped runs use "-c<x0,y0,x1,y1>", so v1-cached entries are
/// never reused for v2 or vice versa.
fn crop_cache_tag(crop: Option<CropRect>) -> String {
    match crop {
        None => String::new(),
        Some((x0, y0, x1, y1)) => format!("-c{x0},{y0},{x1},{y1}"),
    }
}

/// Disk-cache filename for one source frame under a procedure tag.
fn cache_key(name: &str, len: u64, mtime: u64, tag: &str) -> String {
    format!("{name}.{len}.{mtime}{tag}.luma")
}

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

/// Usage text. The frames line is the original frozen text, byte-for-byte;
/// the --audio, --crop-golden and --events lines are appended after it.
const USAGE: &str = "usage: goldendiff <recomp_frames> <golden_frames> [--start N] [--out file] [--cache dir]\n       goldendiff --audio <recomp.wav> <golden.wav> [--offset-samples N] [--probe-samples N] [--audio-tolerance-ms T] [--speech-lut file.json]\n       goldendiff <recomp_frames> <golden_frames> [--crop-golden x0,y0,x1,y1]  (AMENDMENT 2: golden-side content crop)\n       goldendiff --events <recomp.jsonl> <golden.jsonl>  (normalized compare: tick/event + speech char/line/dur_ms; msg/text/frame dropped)\n       goldendiff --vm-manifest <manifest.tsv> <recomp_frames> [--crop-golden x0,y0,x1,y1]  (VM-capture mode: TSV rows \"jpg_path<TAB>tick\" at 30 ticks/s; recomp pair = round(tick/ticks_per_frame)+1 within +/-4 names; ticks_per_frame = tick_rate/fps from meta.toml beside the frames dir, default 3)";

fn main() {
    let args: Vec<String> = std::env::args().collect();
    if args.get(1).map(|a| a.as_str()) == Some("--audio") {
        std::process::exit(audio_main(&args));
    }
    if args.get(1).map(|a| a.as_str()) == Some("--events") {
        std::process::exit(events_main(&args));
    }
    if args.get(1).map(|a| a.as_str()) == Some("--vm-manifest") {
        std::process::exit(vm_manifest_main(&args));
    }
    if args.len() < 3 {
        eprintln!("{USAGE}");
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
    let crop_golden: Option<CropRect> = match args.iter().position(|a| a == "--crop-golden") {
        Some(i) => match args.get(i + 1).and_then(|s| parse_crop(s)) {
            Some(c) => Some(c),
            None => {
                eprintln!("--crop-golden expects x0,y0,x1,y1 (exclusive x1/y1, x0<x1, y0<y1)");
                std::process::exit(2);
            }
        },
        None => None,
    };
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
        let gl = golden_luma(gp, crop_golden, cache_dir.as_deref(), &mut memo);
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

/// Luminance with memoization (v1 chain). Non-BMP inputs go through sips →
/// BMP once; the u8 luma vector is memoized in-process and (with --cache)
/// on disk, keyed by name+len+mtime (+ procedure tag, see cached_luma).
fn luma_of(p: &Path, cache: Option<&Path>, memo: &mut HashMap<PathBuf, Vec<u8>>) -> Vec<u8> {
    cached_luma(p, cache, memo, &crop_cache_tag(None), to_luma_f64)
}

/// Golden-side entry: the v1 chain absent a crop, the AMENDMENT 2 chain
/// with one. Recomp-side frames never take the cropped path.
fn golden_luma(
    p: &Path,
    crop: Option<CropRect>,
    cache: Option<&Path>,
    memo: &mut HashMap<PathBuf, Vec<u8>>,
) -> Vec<u8> {
    match crop {
        None => luma_of(p, cache, memo),
        Some(c) => cached_luma(p, cache, memo, &crop_cache_tag(Some(c)), |q| golden_luma_f64(q, c)),
    }
}

/// Shared memoize/disk-cache path. `tag` partitions cache entries by
/// procedure variant ("" = v1) so luma computed under one chain is never
/// served for another; `compute` produces f64 luma for one source frame.
fn cached_luma(
    p: &Path,
    cache: Option<&Path>,
    memo: &mut HashMap<PathBuf, Vec<u8>>,
    tag: &str,
    compute: impl Fn(&Path) -> Vec<f64>,
) -> Vec<u8> {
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
        d.join(cache_key(
            &p.file_name()
                .map(|s| s.to_string_lossy().to_string())
                .unwrap_or_default(),
            len,
            mtime,
            tag,
        ))
    });
    if let Some(cp) = &cache_path {
        if let Ok(bytes) = std::fs::read(cp) {
            memo.insert(p.to_path_buf(), bytes.clone());
            return bytes;
        }
    }
    let v: Vec<u8> = match compute(p) {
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

/// AMENDMENT 2 golden chain: sips → full-size BMP; crop the rect in
/// memory; write the cropped BMP under a deterministic temp name including
/// the input stem and the crop tag (so v1/v2 temp files never alias;
/// concurrent runs on the same input would share paths by design); sips
/// --resampleHeightWidth 455 640 onto the recomp canvas; then the existing
/// common 250x125 resample; parse luma. sips failures yield an empty
/// vector (f64::MAX MAE) exactly like v1; a crop rect that cannot apply to
/// a frame is a hard error — that is a wrong procedure, not bad data.
fn golden_luma_f64(p: &Path, crop: CropRect) -> Vec<f64> {
    let tag = crop_cache_tag(Some(crop));
    let stem = p
        .file_name()
        .map(|s| s.to_string_lossy().to_string())
        .unwrap_or_default();
    let tmp = std::env::temp_dir();
    let conv = tmp.join(format!("gd_{stem}{tag}_conv.bmp"));
    let cropped = tmp.join(format!("gd_{stem}{tag}_cropped.bmp"));
    let mid = tmp.join(format!("gd_{stem}{tag}_mid640x455.bmp"));
    let small = tmp.join(format!("gd_{stem}{tag}_final250x125.bmp"));
    let run_sips = |args: &[&str]| -> bool {
        std::process::Command::new("sips")
            .args(args)
            .output()
            .map(|o| o.status.success())
            .unwrap_or(false)
    };
    for f in [&conv, &cropped, &mid, &small] {
        let _ = std::fs::remove_file(f);
    }
    // full-size format conversion (no resample)
    if !run_sips(&[
        "-s", "format", "bmp",
        &p.to_string_lossy(),
        "--out",
        &conv.to_string_lossy(),
    ]) {
        return Vec::new();
    }
    let raw = match std::fs::read(&conv) {
        Ok(d) => d,
        Err(e) => panic!("crop-golden: cannot read converted BMP {}: {e}", conv.display()),
    };
    let cropped_bytes = match crop_bmp_bytes(&raw, crop) {
        Some(c) => c,
        None => {
            let dims = bmp_info(&raw)
                .map(|i| format!("{}x{}", i.width, i.height))
                .unwrap_or_else(|| "unparseable".to_string());
            panic!(
                "crop-golden rect ({},{},{},{}) not applicable to {} ({}); check --crop-golden",
                crop.0, crop.1, crop.2, crop.3,
                p.display(),
                dims
            );
        }
    };
    if std::fs::write(&cropped, &cropped_bytes).is_err() {
        return Vec::new();
    }
    // resample onto the recomp canvas, then the existing common 250x125 step
    let ok = run_sips(&[
        "-s", "format", "bmp",
        "--resampleHeightWidth", "455", "640",
        &cropped.to_string_lossy(),
        "--out",
        &mid.to_string_lossy(),
    ]) && run_sips(&[
        "-s", "format", "bmp",
        "--resampleHeightWidth", "125", "250",
        &mid.to_string_lossy(),
        "--out",
        &small.to_string_lossy(),
    ]);
    let v = if ok { parse_bmp(&small).unwrap_or_default() } else { Vec::new() };
    for f in [&conv, &cropped, &mid, &small] {
        let _ = std::fs::remove_file(f);
    }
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
    parse_bmp_bytes(&std::fs::read(p).ok()?)
}

/// In-memory BMP → f64 luminance (row-major, top-down).
fn parse_bmp_bytes(data: &[u8]) -> Option<Vec<f64>> {
    let info = bmp_info(data)?;
    let mut luma = vec![0f64; info.width * info.height];
    for y in 0..info.height {
        let src_y = info.height - 1 - y; // BMP rows are bottom-up
        let start = info.offset + src_y * info.row_size;
        if start + info.width * 3 > data.len() {
            return None;
        }
        let row = &data[start..start + info.width * 3];
        for x in 0..info.width {
            let b = row[x * 3] as f64;
            let g = row[x * 3 + 1] as f64;
            let r = row[x * 3 + 2] as f64;
            luma[y * info.width + x] = 0.299 * r + 0.587 * g + 0.114 * b;
        }
    }
    Some(luma)
}

/// 24bpp BMP layout facts for in-memory inspection. `top_down` reflects
/// the header's height sign: sips writes TOP-DOWN BMPs (height < 0).
struct BmpLayout {
    offset: usize,
    width: usize,
    height: usize,
    top_down: bool,
    row_size: usize,
}

fn bmp_info(data: &[u8]) -> Option<BmpLayout> {
    if data.len() < 54 || data[0] != b'B' || data[1] != b'M' {
        return None;
    }
    let offset = u32::from_le_bytes([data[10], data[11], data[12], data[13]]) as usize;
    let width = i32::from_le_bytes([data[18], data[19], data[20], data[21]]);
    let height = i32::from_le_bytes([data[22], data[23], data[24], data[25]]);
    let bpp = u16::from_le_bytes([data[28], data[29]]);
    if bpp != 24 || width <= 0 || height == 0 {
        return None;
    }
    let width = width as usize;
    Some(BmpLayout {
        offset,
        width,
        height: height.unsigned_abs() as usize,
        top_down: height < 0,
        row_size: (width * 3 + 3) & !3,
    })
}

/// Crop an in-memory 24bpp BMP to the exclusive rect, returning new BMP
/// bytes. Orientation-preserving: the physical row band covering display
/// rows [y0, y1) is copied in the source's own physical order and the
/// header keeps the source's height sign, so any spec-compliant reader
/// (sips) sees exactly the display rect. None when the rect is empty or
/// exceeds the image bounds — never clamped.
fn crop_bmp_bytes(data: &[u8], (x0, y0, x1, y1): CropRect) -> Option<Vec<u8>> {
    let info = bmp_info(data)?;
    let (x0, y0, x1, y1) = (x0 as usize, y0 as usize, x1 as usize, y1 as usize);
    if x0 >= x1 || y0 >= y1 || x1 > info.width || y1 > info.height {
        return None;
    }
    let cw = x1 - x0;
    let ch = y1 - y0;
    let row_size = (cw * 3 + 3) & !3;
    let image_size = row_size * ch;
    let mut out = Vec::with_capacity(54 + image_size);
    out.extend_from_slice(b"BM");
    out.extend_from_slice(&((54 + image_size) as u32).to_le_bytes());
    out.extend_from_slice(&0u32.to_le_bytes()); // reserved
    out.extend_from_slice(&54u32.to_le_bytes()); // pixel data offset
    out.extend_from_slice(&40u32.to_le_bytes()); // BITMAPINFOHEADER
    out.extend_from_slice(&(cw as i32).to_le_bytes());
    out.extend_from_slice(&if info.top_down { -(ch as i32) } else { ch as i32 }.to_le_bytes());
    out.extend_from_slice(&1u16.to_le_bytes()); // planes
    out.extend_from_slice(&24u16.to_le_bytes()); // bpp
    out.extend_from_slice(&0u32.to_le_bytes()); // BI_RGB
    out.extend_from_slice(&(image_size as u32).to_le_bytes());
    out.extend_from_slice(&2835u32.to_le_bytes()); // 72 dpi
    out.extend_from_slice(&2835u32.to_le_bytes()); // 72 dpi
    out.extend_from_slice(&0u32.to_le_bytes()); // colors used
    out.extend_from_slice(&0u32.to_le_bytes()); // important colors
    // First physical row of the source band: top-down sources store the
    // top display row first; bottom-up sources (positive height) store
    // the bottom display row first.
    let band = if info.top_down { y0 } else { info.height - y1 };
    for k in 0..ch {
        let src = info.offset + (band + k) * info.row_size + x0 * 3;
        if src + cw * 3 > data.len() {
            return None;
        }
        out.extend_from_slice(&data[src..src + cw * 3]);
        out.extend(std::iter::repeat(0u8).take(row_size - cw * 3));
    }
    Some(out)
}

// ─────────────────────────────────────────────────────────────────────────────
// --audio mode (ticket 003 §2: PCM compare)
//
// Offset convention: recomp sample i pairs with golden sample i + offset, so
// positive offset = golden runs ahead, negative = recomp leads (a lead-in
// can sit on either side). --offset-samples sets it manually; otherwise it
// is auto-probed by normalized cross-correlation (NCC): the first
// min(--probe-samples, shorter side) samples — default 30 s — of one track
// slide over the LONGER side across its full containment range (a
// forward-only probe used to pin offset 0 whenever the shorter track fit
// under the cap):
//   stage 0: 16:1 abs-envelope global coarse pass — locates the search
//            window even when the lead-in sits far outside ±2 s of zero;
//   stage 1: full-rate NCC over that center ±2 s at 16-sample stride;
//   stage 2: ±16-sample refinement at single-sample stride.
// A fully silent track skips probing (correlation is undefined there).
//
// std-only by policy: the WAV reader is a hand-rolled RIFF walker and the
// speech LUT reader a hand-rolled JSON parser; no external crates.
// ─────────────────────────────────────────────────────────────────────────────

struct Wav {
    rate: u32,
    channels: u16,
    /// Mono downmix (stereo channels averaged) as raw PCM levels.
    samples: Vec<f32>,
}

fn die(msg: String) -> ! {
    eprintln!("{msg}");
    std::process::exit(2);
}

fn audio_usage() -> ! {
    eprintln!("{USAGE}");
    std::process::exit(2);
}

/// Parse a 16-bit PCM RIFF/WAVE file. The chunk walk is robust: unknown
/// chunks (the golden capture carries a LIST chunk) are skipped, odd-length
/// chunks carry a pad byte, and a truncated tail is clamped to what is
/// present. Mono or stereo; stereo is downmixed by averaging.
fn parse_wav(bytes: &[u8]) -> Result<Wav, String> {
    if bytes.len() < 12 || &bytes[0..4] != b"RIFF" || &bytes[8..12] != b"WAVE" {
        return Err("not a RIFF/WAVE file".to_string());
    }
    let mut fmt: Option<(u16, u16, u32, u16)> = None; // (tag, channels, rate, bits)
    let mut data: Option<(usize, usize)> = None; // (body offset, usable length)
    let mut i = 12usize;
    while i + 8 <= bytes.len() {
        let id = [bytes[i], bytes[i + 1], bytes[i + 2], bytes[i + 3]];
        let len = u32::from_le_bytes([bytes[i + 4], bytes[i + 5], bytes[i + 6], bytes[i + 7]])
            as usize;
        let body = i + 8;
        let avail = len.min(bytes.len() - body);
        match &id {
            b"fmt " => {
                if avail < 16 {
                    return Err("fmt chunk shorter than 16 bytes".to_string());
                }
                let tag = u16::from_le_bytes([bytes[body], bytes[body + 1]]);
                let channels = u16::from_le_bytes([bytes[body + 2], bytes[body + 3]]);
                let rate =
                    u32::from_le_bytes([bytes[body + 4], bytes[body + 5], bytes[body + 6], bytes[body + 7]]);
                let bits = u16::from_le_bytes([bytes[body + 14], bytes[body + 15]]);
                fmt = Some((tag, channels, rate, bits));
            }
            b"data" => data = Some((body, avail)),
            _ => {} // unknown chunk: skipped
        }
        i = body + len + (len & 1); // chunks are word-aligned via pad byte
    }
    let (tag, channels, rate, bits) = fmt.ok_or("no fmt chunk")?;
    if tag != 1 && tag != 0xFFFE {
        return Err(format!("unsupported WAV format tag 0x{tag:04X} (want PCM)"));
    }
    if bits != 16 {
        return Err(format!("unsupported WAV bit depth {bits} (want 16-bit PCM)"));
    }
    if channels == 0 || channels > 2 {
        return Err(format!("unsupported WAV channel count {channels} (want mono or stereo)"));
    }
    let (off, len) = data.ok_or("no data chunk")?;
    let usable = len - (len % 2);
    let raw = &bytes[off..off + usable];
    let mut samples = Vec::new();
    let mut ch = raw.chunks_exact(2);
    if channels == 2 {
        loop {
            let l = match ch.next() {
                Some(c) => i16::from_le_bytes([c[0], c[1]]),
                None => break,
            };
            let r = match ch.next() {
                Some(c) => i16::from_le_bytes([c[0], c[1]]),
                None => break,
            };
            samples.push((l as f32 + r as f32) / 2.0);
        }
    } else {
        for c in &mut ch {
            samples.push(i16::from_le_bytes([c[0], c[1]]) as f32);
        }
    }
    Ok(Wav {
        rate,
        channels,
        samples,
    })
}

/// Decimate `samples` from `rate` down to `target` Hz when `target` divides
/// `rate` exactly: each output sample is the mean of `rate/target`
/// consecutive input samples (a moving-average low-pass over the decimation
/// factor, which also keeps the result alias-free); the trailing partial
/// block is dropped. None when the ratio is not an exact positive integer —
/// this tool deliberately has no arbitrary-ratio resampler.
fn decimate_to_rate(samples: &[f32], rate: u32, target: u32) -> Option<Vec<f32>> {
    if target == 0 || rate < target || rate % target != 0 {
        return None;
    }
    let f = (rate / target) as usize;
    Some(
        samples
            .chunks_exact(f)
            .map(|c| c.iter().sum::<f32>() / f as f32)
            .collect(),
    )
}

/// Bring both tracks to one sample rate before comparison: when the rates
/// differ, the HIGHER-rate side is decimated to the lower (see
/// decimate_to_rate); a ratio that is not an exact integer is a hard error.
/// Returns the aligned pair plus a header note describing the conversion
/// (None when the rates already matched).
fn align_sample_rates(mut a: Wav, mut g: Wav) -> (Wav, Wav, Option<String>) {
    if a.rate == g.rate {
        return (a, g, None);
    }
    if a.rate > g.rate {
        let conv = decimate_to_rate(&a.samples, a.rate, g.rate).unwrap_or_else(|| {
            die(format!(
                "incommensurate sample rates: recomp {} Hz vs golden {} Hz — the ratio is not an integer and goldendiff only decimates by integer factors",
                a.rate, g.rate
            ))
        });
        let note = format!(
            "rate conversion: recomp {} Hz → {} Hz (decimation ×{}, moving-average low-pass)",
            a.rate,
            g.rate,
            a.rate / g.rate
        );
        a.samples = conv;
        a.rate = g.rate;
        (a, g, Some(note))
    } else {
        let conv = decimate_to_rate(&g.samples, g.rate, a.rate).unwrap_or_else(|| {
            die(format!(
                "incommensurate sample rates: recomp {} Hz vs golden {} Hz — the ratio is not an integer and goldendiff only decimates by integer factors",
                a.rate, g.rate
            ))
        });
        let note = format!(
            "rate conversion: golden {} Hz → {} Hz (decimation ×{}, moving-average low-pass)",
            g.rate,
            a.rate,
            g.rate / a.rate
        );
        g.samples = conv;
        g.rate = a.rate;
        (a, g, Some(note))
    }
}

/// Auto-probe alignment. Returns (offset_samples, ncc_at_that_offset, note);
/// ncc is None when probing was skipped (reason in `note`).
///
/// The probe is the SHORTER side's opening window — its length is
/// `probe_samples` capped at that side — and it slides over the LONGER side
/// across every position where the shorter track can sit inside it,
/// 0..=(longer−probe_len); in the shorter track's centered frame that is
/// ±(longer−shorter)/2. The old forward-only probe degenerated to offset 0
/// whenever the shorter track fit under the cap. The offset keeps the
/// established convention — recomp sample i pairs with golden sample
/// i + offset — so a golden-side lead-in yields a positive offset and a
/// recomp-side lead-in a negative one. For a manual offset pass
/// --offset-samples.
fn probe_align(a: &[f32], g: &[f32], rate: u32, probe_samples: usize) -> (i64, Option<f64>, &'static str) {
    if g.iter().all(|x| *x == 0.0) {
        return (0, None, "golden track is fully silent; correlation skipped");
    }
    // Which side donates the probe, and the sign mapping back to the offset
    // convention: a probe from recomp found at target position p means
    // offset +p; a probe from golden found at position p means recomp p
    // pairs with golden 0, i.e. offset −p.
    let probe_from_recomp = a.len() <= g.len();
    let (probe_track, target) = if probe_from_recomp { (a, g) } else { (g, a) };
    let probe_len = probe_samples.min(probe_track.len());
    if probe_len == 0 {
        return (0, None, "no probe samples; correlation skipped");
    }
    let probe = &probe_track[..probe_len];
    let probe_sq: f64 = probe.iter().map(|x| *x as f64 * *x as f64).sum();
    if probe_sq < 1e-6 {
        return (
            0,
            None,
            if probe_from_recomp {
                "recomp probe is fully silent; correlation skipped"
            } else {
                "golden probe is fully silent; correlation skipped"
            },
        );
    }
    let mut tsq = vec![0f64; target.len() + 1]; // prefix sums of squares: O(1) window energy
    for i in 0..target.len() {
        tsq[i + 1] = tsq[i] + target[i] as f64 * target[i] as f64;
    }

    // Stage 0: decimated 16:1 abs-envelope global coarse pass.
    const DEC: usize = 16;
    let env = |x: &[f32]| -> Vec<f32> {
        x.chunks(DEC)
            .map(|c| c.iter().map(|v| v.abs()).sum::<f32>() / c.len() as f32)
            .collect()
    };
    let pe = env(probe);
    let te = env(target);
    let pe_sq: f32 = pe.iter().map(|x| x * x).sum();
    let mut te_sq = vec![0f64; te.len() + 1];
    for i in 0..te.len() {
        te_sq[i + 1] = te_sq[i] + te[i] as f64 * te[i] as f64;
    }
    let mut best_env = 0usize;
    let mut best_env_ncc = -1.0f64;
    for off in 0..=(te.len() - pe.len()) {
        let mut dot = 0f32;
        for k in 0..pe.len() {
            dot += pe[k] * te[off + k];
        }
        let den = ((pe_sq as f64) * (te_sq[off + pe.len()] - te_sq[off])).sqrt();
        let n = if den < 1e-9 {
            0.0
        } else {
            (dot as f64 / den).clamp(-1.0, 1.0)
        };
        if n > best_env_ncc {
            best_env_ncc = n;
            best_env = off;
        }
    }
    let center = best_env * DEC;

    let full_ncc = |off: usize| -> f64 {
        if off + probe_len > target.len() {
            return 0.0;
        }
        let mut dot = 0f64;
        for k in 0..probe_len {
            dot += probe[k] as f64 * target[off + k] as f64;
        }
        let t_sq = tsq[off + probe_len] - tsq[off];
        let den = (probe_sq * t_sq).sqrt();
        if den < 1e-12 {
            0.0
        } else {
            (dot / den).clamp(-1.0, 1.0)
        }
    };

    // Stage 1: ±2 s full-rate window, 16-sample stride.
    let win = (2.0 * rate as f64) as usize;
    let max_off = target.len() - probe_len;
    let lo = center.saturating_sub(win);
    let hi = (center + win).min(max_off);
    let mut best = center.min(max_off);
    let mut best_ncc = full_ncc(best);
    if lo <= hi {
        for off in (lo..=hi).step_by(16) {
            let n = full_ncc(off);
            if n > best_ncc {
                best_ncc = n;
                best = off;
            }
        }
    }
    // Stage 2: ±16-sample refinement at stride 1.
    let lo2 = best.saturating_sub(16);
    let hi2 = (best + 16).min(max_off);
    for off in lo2..=hi2 {
        let n = full_ncc(off);
        if n > best_ncc {
            best_ncc = n;
            best = off;
        }
    }
    let offset = if probe_from_recomp {
        best as i64
    } else {
        -(best as i64)
    };
    (offset, Some(best_ncc), "")
}

/// (overlap sample count, mean abs diff, rms diff) over the aligned overlap.
fn overlap_stats(a: &[f32], b: &[f32], offset: i64) -> (usize, f64, f64) {
    let i0 = (-offset).max(0) as usize;
    let mut n = 0usize;
    let mut sum_abs = 0f64;
    let mut sum_sq = 0f64;
    let mut i = i0;
    while i < a.len() {
        let gi = i as i64 + offset;
        if gi >= b.len() as i64 {
            break;
        }
        let d = a[i] - b[gi as usize];
        n += 1;
        sum_abs += d.abs() as f64;
        sum_sq += d as f64 * d as f64;
        i += 1;
    }
    if n == 0 {
        (0, 0.0, 0.0)
    } else {
        (n, sum_abs / n as f64, (sum_sq / n as f64).sqrt())
    }
}

/// First divergence: a sample where |a−b| > 1 counts only once a run of at
/// least `tol_ms` worth of consecutive such samples exists (tol_ms <= 0 means
/// exact: a single sample counts). Returns (recomp index, a value, b value)
/// at the start of the first over-tolerance run.
fn first_divergence(a: &[f32], b: &[f32], offset: i64, tol_ms: f64, rate: u32) -> Option<(usize, f32, f32)> {
    let min_run = if tol_ms <= 0.0 {
        1usize
    } else {
        ((tol_ms * rate as f64 / 1000.0).ceil() as usize).max(1)
    };
    let i0 = (-offset).max(0) as usize;
    let mut run_start: Option<usize> = None;
    let mut i = i0;
    while i < a.len() {
        let gi = i as i64 + offset;
        if gi >= b.len() as i64 {
            break;
        }
        if (a[i] - b[gi as usize]).abs() > 1.0 {
            if run_start.is_none() {
                run_start = Some(i);
            }
            let s = run_start.unwrap();
            if i - s + 1 >= min_run {
                return Some((s, a[s], b[(s as i64 + offset) as usize]));
            }
        } else {
            run_start = None;
        }
        i += 1;
    }
    None
}

// ── minimal JSON reader for the speech LUT (std-only policy) ──

enum Json {
    Num(f64),
    Str(String),
    /// true/false/null: parsed and ignored (the LUT's `notes` field is null).
    Null,
    Arr(Vec<Json>),
    Obj(Vec<(String, Json)>),
}

struct JsonCursor<'a> {
    b: &'a [u8],
    i: usize,
}

impl JsonCursor<'_> {
    fn ws(&mut self) {
        while self.i < self.b.len() && self.b[self.i].is_ascii_whitespace() {
            self.i += 1;
        }
    }
    fn peek(&self) -> Option<u8> {
        self.b.get(self.i).copied()
    }
    fn expect(&mut self, c: u8) -> Result<(), String> {
        self.ws();
        if self.peek() == Some(c) {
            self.i += 1;
            Ok(())
        } else {
            Err(format!("json: expected '{}' at byte {}", c as char, self.i))
        }
    }
    fn value(&mut self) -> Result<Json, String> {
        self.ws();
        match self.peek() {
            Some(b'{') => self.object(),
            Some(b'[') => self.array(),
            Some(b'"') => Ok(Json::Str(self.string()?)),
            Some(b't') | Some(b'f') | Some(b'n') => self.literal(),
            Some(_) => self.number(),
            None => Err("json: unexpected end of input".to_string()),
        }
    }
    fn literal(&mut self) -> Result<Json, String> {
        let start = self.i;
        while self.i < self.b.len() && self.b[self.i].is_ascii_alphabetic() {
            self.i += 1;
        }
        match &self.b[start..self.i] {
            b"null" | b"true" | b"false" => Ok(Json::Null),
            _ => Err(format!("json: unexpected token at byte {start}")),
        }
    }
    fn object(&mut self) -> Result<Json, String> {
        self.expect(b'{')?;
        let mut out = Vec::new();
        self.ws();
        if self.peek() == Some(b'}') {
            self.i += 1;
            return Ok(Json::Obj(out));
        }
        loop {
            self.ws();
            let k = self.string()?;
            self.expect(b':')?;
            let v = self.value()?;
            out.push((k, v));
            self.ws();
            match self.peek() {
                Some(b',') => self.i += 1,
                Some(b'}') => {
                    self.i += 1;
                    return Ok(Json::Obj(out));
                }
                _ => return Err(format!("json: expected ',' or '}}' at byte {}", self.i)),
            }
        }
    }
    fn array(&mut self) -> Result<Json, String> {
        self.expect(b'[')?;
        let mut out = Vec::new();
        self.ws();
        if self.peek() == Some(b']') {
            self.i += 1;
            return Ok(Json::Arr(out));
        }
        loop {
            out.push(self.value()?);
            self.ws();
            match self.peek() {
                Some(b',') => self.i += 1,
                Some(b']') => {
                    self.i += 1;
                    return Ok(Json::Arr(out));
                }
                _ => return Err(format!("json: expected ',' or ']' at byte {}", self.i)),
            }
        }
    }
    fn string(&mut self) -> Result<String, String> {
        self.expect(b'"')?;
        let mut s = String::new();
        loop {
            match self.peek() {
                None => return Err("json: unterminated string".to_string()),
                Some(b'"') => {
                    self.i += 1;
                    return Ok(s);
                }
                Some(b'\\') => {
                    self.i += 1;
                    let e = self.peek().ok_or("json: bad escape")?;
                    self.i += 1;
                    match e {
                        b'"' => s.push('"'),
                        b'\\' => s.push('\\'),
                        b'/' => s.push('/'),
                        b'b' => s.push('\u{0008}'),
                        b'f' => s.push('\u{000C}'),
                        b'n' => s.push('\n'),
                        b'r' => s.push('\r'),
                        b't' => s.push('\t'),
                        b'u' => {
                            let cp = self.hex4()?;
                            if (0xD800..0xDC00).contains(&cp) {
                                // high surrogate: expect a \uDC00-\uDFFF low half
                                if self.i + 6 <= self.b.len()
                                    && self.b[self.i] == b'\\'
                                    && self.b[self.i + 1] == b'u'
                                {
                                    self.i += 2;
                                    let lo = self.hex4()?;
                                    if (0xDC00..0xE000).contains(&lo) {
                                        let c = 0x10000 + ((cp - 0xD800) << 10) + (lo - 0xDC00);
                                        s.push(char::from_u32(c).unwrap_or('\u{FFFD}'));
                                        continue;
                                    }
                                }
                                s.push('\u{FFFD}');
                            } else {
                                s.push(char::from_u32(cp).unwrap_or('\u{FFFD}'));
                            }
                        }
                        _ => return Err(format!("json: bad escape \\{}", e as char)),
                    }
                }
                Some(_) => {
                    // UTF-8 passthrough: copy one full character
                    let start = self.i;
                    self.i += 1;
                    while self.i < self.b.len() && (self.b[self.i] & 0xC0) == 0x80 {
                        self.i += 1;
                    }
                    match std::str::from_utf8(&self.b[start..self.i]) {
                        Ok(t) => s.push_str(t),
                        Err(_) => return Err("json: invalid utf-8 in string".to_string()),
                    }
                }
            }
        }
    }
    fn hex4(&mut self) -> Result<u32, String> {
        if self.i + 4 > self.b.len() {
            return Err("json: bad \\u escape".to_string());
        }
        let t = std::str::from_utf8(&self.b[self.i..self.i + 4]).map_err(|_| "json: bad \\u")?;
        let v = u32::from_str_radix(t, 16).map_err(|_| "json: bad \\u")?;
        self.i += 4;
        Ok(v)
    }
    fn number(&mut self) -> Result<Json, String> {
        self.ws();
        let start = self.i;
        while self.i < self.b.len()
            && matches!(self.b[self.i], b'0'..=b'9' | b'-' | b'+' | b'.' | b'e' | b'E')
        {
            self.i += 1;
        }
        let t = std::str::from_utf8(&self.b[start..self.i]).map_err(|_| "json: bad number")?;
        t.parse::<f64>()
            .map(Json::Num)
            .map_err(|_| format!("json: bad number '{t}'"))
    }
}

/// Parse durations.json into merged SPEECH windows in SECONDS on the golden
/// (recording) timeline. The golden sessions store an object wrapping the
/// segment array under "segments"; a top-level array is accepted too (both
/// are {text,start,end,dur} records). Each window gets a ±0.25 s guard and
/// overlaps are merged.
fn parse_speech_windows(text: &str) -> Result<Vec<(f64, f64)>, String> {
    let mut c = JsonCursor {
        b: text.as_bytes(),
        i: 0,
    };
    let v = c.value()?;
    let arr = match &v {
        Json::Arr(a) => a,
        Json::Obj(kv) => match &kv.iter().find(|(k, _)| k == "segments").ok_or_else(|| "speech-lut: object has no \"segments\" array".to_string())?.1 {
            Json::Arr(a) => a,
            _ => return Err("speech-lut: \"segments\" is not an array".to_string()),
        },
        _ => return Err("speech-lut: top level must be an array or object".to_string()),
    };
    let mut w = Vec::new();
    for (n, e) in arr.iter().enumerate() {
        let kv = match e {
            Json::Obj(kv) => kv,
            _ => return Err(format!("speech-lut: segment {n} is not an object")),
        };
        let num = |key: &str| -> Result<f64, String> {
            match kv.iter().find(|(k, _)| k == key) {
                Some((_, Json::Num(x))) => Ok(*x),
                _ => Err(format!("speech-lut: segment {n} missing number field \"{key}\"")),
            }
        };
        let s0 = num("start")?;
        // The golden LUT marks the final segment's end/dur as null ("runs to
        // the end of the capture"): an explicit null end is open-ended.
        let e0 = match kv.iter().find(|(k, _)| k == "end") {
            Some((_, Json::Num(x))) => *x,
            Some((_, Json::Null)) => f64::INFINITY,
            Some(_) => return Err(format!("speech-lut: segment {n} field \"end\" is not a number")),
            None => return Err(format!("speech-lut: segment {n} missing number field \"end\"")),
        };
        w.push((s0 - 0.25, e0 + 0.25));
    }
    w.sort_by(|a, b| a.0.partial_cmp(&b.0).unwrap());
    let mut merged: Vec<(f64, f64)> = Vec::new();
    for (s, e) in w {
        match merged.last_mut() {
            Some(l) if s <= l.1 => {
                if e > l.1 {
                    l.1 = e;
                }
            }
            _ => merged.push((s, e)),
        }
    }
    Ok(merged)
}

fn audio_main(args: &[String]) -> i32 {
    if args.len() < 4 {
        audio_usage();
    }
    let recomp_path = PathBuf::from(&args[2]);
    let golden_path = PathBuf::from(&args[3]);
    let audio_flag = |name: &str| -> Option<&str> {
        let i = args.iter().position(|a| a == name)?;
        Some(
            args.get(i + 1)
                .unwrap_or_else(|| die(format!("missing value for {name}"))),
        )
    };
    let offset_opt = audio_flag("--offset-samples").map(|v| {
        v.parse::<i64>()
            .unwrap_or_else(|_| die(format!("bad --offset-samples value: {v}")))
    });
    let tol_ms = audio_flag("--audio-tolerance-ms")
        .map(|v| {
            v.parse::<f64>()
                .unwrap_or_else(|_| die(format!("bad --audio-tolerance-ms value: {v}")))
        })
        .unwrap_or(0.0);
    let probe_override = audio_flag("--probe-samples").map(|v| {
        v.parse::<usize>()
            .unwrap_or_else(|_| die(format!("bad --probe-samples value: {v}")))
    });
    let speech_lut: Option<PathBuf> = audio_flag("--speech-lut").map(PathBuf::from);

    let a_bytes = std::fs::read(&recomp_path)
        .unwrap_or_else(|e| die(format!("read {}: {e}", recomp_path.display())));
    let g_bytes = std::fs::read(&golden_path)
        .unwrap_or_else(|e| die(format!("read {}: {e}", golden_path.display())));
    let wa = parse_wav(&a_bytes)
        .unwrap_or_else(|e| die(format!("{}: {e}", recomp_path.display())));
    let wg = parse_wav(&g_bytes)
        .unwrap_or_else(|e| die(format!("{}: {e}", golden_path.display())));

    println!(
        "audio mode: recomp {} vs golden {}",
        recomp_path.display(),
        golden_path.display()
    );
    let a_max = wa.samples.iter().fold(0.0f32, |m, x| m.max(x.abs()));
    let g_max = wg.samples.iter().fold(0.0f32, |m, x| m.max(x.abs()));
    println!(
        "recomp: {} Hz, {} ch, {} samples ({:.2} s), max |sample| {}",
        wa.rate,
        wa.channels,
        wa.samples.len(),
        wa.samples.len() as f64 / wa.rate as f64,
        a_max
    );
    println!(
        "golden: {} Hz, {} ch, {} samples ({:.2} s), max |sample| {}",
        wg.rate,
        wg.channels,
        wg.samples.len(),
        wg.samples.len() as f64 / wg.rate as f64,
        g_max
    );
    // Rate alignment BEFORE anything downstream (probe, sweep, divergence):
    // the higher-rate side is decimated to the lower. The channel downmix
    // already happened in parse_wav, ahead of this. The per-side lines
    // above describe the native files; everything below runs on the
    // aligned pair.
    let (wa, wg, rate_note) = align_sample_rates(wa, wg);
    if let Some(note) = &rate_note {
        println!("{note}");
    }
    if g_max == 0.0 {
        println!("note: golden track is fully silent — diffs are recomp vs digital zero");
    }
    if a_max == 0.0 {
        println!("note: recomp track is fully silent — diffs are digital zero vs golden");
    }

    // (a) alignment offset
    let offset = match offset_opt {
        Some(o) => {
            println!(
                "alignment: offset {o} samples ({:.2} ms)  [--offset-samples]",
                o as f64 * 1000.0 / wa.rate as f64
            );
            o
        }
        None => {
            let probe_samples = probe_override.unwrap_or(30 * wa.rate as usize);
            let (o, n, note) = probe_align(&wa.samples, &wg.samples, wa.rate, probe_samples);
            match n {
                Some(n) => println!(
                    "alignment: auto-probe offset {o} samples ({:.2} ms)  ncc {n:.4}",
                    o as f64 * 1000.0 / wa.rate as f64
                ),
                None => println!(
                    "alignment: offset {o} samples ({:.2} ms)  [probe skipped]",
                    o as f64 * 1000.0 / wa.rate as f64
                ),
            }
            if !note.is_empty() {
                println!("note: {note}");
            }
            if let Some(n) = n {
                if n < 0.05 {
                    println!(
                        "note: correlation weak (ncc {n:.4} < 0.05) — alignment may be unreliable"
                    );
                }
            }
            o
        }
    };

    // (d) speech LUT windows (parsed before the sweep so it can classify)
    let windows = speech_lut.map(|p| {
        let text = std::fs::read_to_string(&p)
            .unwrap_or_else(|e| die(format!("read {}: {e}", p.display())));
        let w = parse_speech_windows(&text)
            .unwrap_or_else(|e| die(format!("{}: {e}", p.display())));
        println!(
            "speech-lut: {} — {} merged window(s), ±0.25 s guard, golden timeline",
            p.display(),
            w.len()
        );
        w
    });

    // (b)/(c)/(d)/(e) one aligned sweep for speech/sfx split and band MAE
    let mut speech = (0f64, 0f64, 0usize); // sum |d|, sum d², count
    let mut sfx = (0f64, 0f64, 0usize);
    let mut wi = 0usize;
    let band_samples = 10 * wa.rate as usize;
    let mut bands: Vec<(f64, usize)> = Vec::new();
    let i0 = (-offset).max(0) as usize;
    let mut i = i0;
    while i < wa.samples.len() {
        let gi = i as i64 + offset;
        if gi >= wg.samples.len() as i64 {
            break;
        }
        let d = (wa.samples[i] - wg.samples[gi as usize]).abs() as f64;
        if let Some(ws) = &windows {
            let t = gi as f64 / wa.rate as f64;
            while wi < ws.len() && ws[wi].1 < t {
                wi += 1;
            }
            let tgt = if wi < ws.len() && ws[wi].0 <= t {
                &mut speech
            } else {
                &mut sfx
            };
            tgt.0 += d;
            tgt.1 += d * d;
            tgt.2 += 1;
        }
        let bi = i / band_samples;
        if bands.len() <= bi {
            bands.resize(bi + 1, (0.0, 0));
        }
        bands[bi].0 += d;
        bands[bi].1 += 1;
        i += 1;
    }

    let (n_ov, mean_abs, rms) = overlap_stats(&wa.samples, &wg.samples, offset);
    if n_ov == 0 {
        die(format!("no overlapping samples at offset {offset}"));
    }
    println!(
        "overlap: {n_ov} samples ({:.2} s)",
        n_ov as f64 / wa.rate as f64
    );

    // (b) first divergence
    let div = first_divergence(&wa.samples, &wg.samples, offset, tol_ms, wa.rate);
    let min_run = if tol_ms <= 0.0 {
        1usize
    } else {
        ((tol_ms * wa.rate as f64 / 1000.0).ceil() as usize).max(1)
    };
    match div {
        Some((idx, av, bv)) => println!(
            "first divergence: recomp sample {idx} ({:.2} ms) = golden sample {} ({:.2} ms)  a={av} b={bv}  (tolerance {tol_ms} ms = min run {min_run})",
            idx as f64 * 1000.0 / wa.rate as f64,
            idx as i64 + offset,
            (idx as i64 + offset) as f64 * 1000.0 / wa.rate as f64,
        ),
        None => println!(
            "first divergence: NONE  (|a-b| > 1, tolerance {tol_ms} ms = min run {min_run})"
        ),
    }
    // (c) overall stats
    println!(
        "mean abs diff: {mean_abs:.4}   rms diff: {rms:.4}   (16-bit LSB units, {n_ov} overlap samples)"
    );
    // (d) speech vs sfx
    if windows.is_some() {
        let row = |name: &str, s: (f64, f64, usize)| {
            if s.2 > 0 {
                println!(
                    "  {name}: mean abs {:.4}  rms {:.4}  ({} samples)",
                    s.0 / s.2 as f64,
                    (s.1 / s.2 as f64).sqrt(),
                    s.2
                );
            } else {
                println!("  {name}: no overlap samples");
            }
        };
        println!("speech vs sfx (golden timeline):");
        row("SPEECH", speech);
        row("SFX", sfx);
    }
    // (e) band table
    println!("per-10s band MAE (recomp timeline):");
    for (bi, (sum, n)) in bands.iter().enumerate() {
        if *n == 0 {
            continue;
        }
        let t0 = bi * band_samples;
        let t1 = (t0 + band_samples).min(wa.samples.len());
        println!(
            "  {:>4}-{:>4} s  MAE {:9.4}  ({} samples)",
            t0 / wa.rate as usize,
            t1 / wa.rate as usize,
            sum / *n as f64,
            n
        );
    }

    if div.is_some() {
        1
    } else {
        0
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// --events mode (ticket 003 §3: structured events.jsonl compare)
//
// Both inputs parse as JSON Lines. Each line normalizes to its compared
// identity: (tick, event) for every record, plus char+line and dur_ms when
// present on speech_start/speech_stop records. msg/text/frame and every
// other field are dropped, so free-text template edits never read as
// divergence. The report carries line counts, the first differing line
// index with both normalized forms, the exact-match count, and a
// per-event-type summary. Exit 0 identical / 1 divergent / 2 parse error.
// std-only by policy: the parser is the audio mode's JsonCursor, extended
// to retain string values.
// ─────────────────────────────────────────────────────────────────────────────

/// One normalized events.jsonl line: exactly what the compare keeps.
#[derive(Clone, Debug, PartialEq)]
struct NormEvent {
    tick: f64,
    event: String,
    /// (char, line, dur_ms?) — Some exactly on speech_start/speech_stop.
    speech: Option<(f64, f64, Option<f64>)>,
}

/// Render a JSON number the way the events writer emits integers:
/// integral values without a decimal tail.
fn jnum(x: f64) -> String {
    if x.fract() == 0.0 && x.abs() < 1e15 {
        format!("{}", x as i64)
    } else {
        format!("{x}")
    }
}

impl NormEvent {
    /// The normalized form as shown in reports.
    fn render(&self) -> String {
        let mut s = format!("{}@{}", self.event, jnum(self.tick));
        if let Some((ch, line, dur)) = &self.speech {
            s.push_str(&format!(" char={} line={}", jnum(*ch), jnum(*line)));
            if let Some(d) = dur {
                s.push_str(&format!(" dur_ms={}", jnum(*d)));
            }
        }
        s
    }
}

/// (tick, event) per record; speech records additionally keep char+line
/// and dur_ms when present. msg/text/frame and unknown fields are dropped.
fn normalize_event(kv: &[(String, Json)]) -> Result<NormEvent, String> {
    let num = |k: &str| -> Result<f64, String> {
        match kv.iter().find(|(key, _)| key == k) {
            Some((_, Json::Num(x))) => Ok(*x),
            _ => Err(format!("missing number field \"{k}\"")),
        }
    };
    let event = match kv.iter().find(|(k, _)| k == "event") {
        Some((_, Json::Str(s))) => s.clone(),
        _ => return Err("missing string field \"event\"".to_string()),
    };
    let tick = num("tick")?;
    let speech = if event == "speech_start" || event == "speech_stop" {
        let dur_ms = match kv.iter().find(|(k, _)| k == "dur_ms") {
            None => None,
            Some((_, Json::Num(x))) => Some(*x),
            Some(_) => return Err("speech field \"dur_ms\" is not a number".to_string()),
        };
        Some((num("char")?, num("line")?, dur_ms))
    } else {
        None
    };
    Ok(NormEvent { tick, event, speech })
}

/// Parse a JSONL body into normalized events; Err carries `path: line`.
fn parse_events_jsonl(src: &str, path: &str) -> Result<Vec<NormEvent>, String> {
    let mut out = Vec::new();
    for (n, raw) in src.lines().enumerate() {
        let raw = raw.trim();
        if raw.is_empty() {
            continue;
        }
        let mut c = JsonCursor {
            b: raw.as_bytes(),
            i: 0,
        };
        let v = c.value().map_err(|e| format!("{path}: line {}: {e}", n + 1))?;
        let kv = match v {
            Json::Obj(kv) => kv,
            _ => return Err(format!("{path}: line {}: not a JSON object", n + 1)),
        };
        out.push(normalize_event(&kv).map_err(|e| format!("{path}: line {}: {e}", n + 1))?);
    }
    Ok(out)
}

/// Pairwise normalized compare with the full report. Returns (identical,
/// report); the report carries the per-event-type summary, the exact
/// match count and — on divergence — the first differing line index with
/// both normalized forms (a shorter side reports `<missing>`).
fn events_report(recomp: &[NormEvent], golden: &[NormEvent]) -> (bool, String) {
    let mut types: Vec<(String, usize, usize)> = Vec::new(); // (event, recomp, golden)
    for e in recomp {
        match types.iter_mut().find(|t| t.0 == e.event) {
            Some(t) => t.1 += 1,
            None => types.push((e.event.clone(), 1, 0)),
        }
    }
    for e in golden {
        match types.iter_mut().find(|t| t.0 == e.event) {
            Some(t) => t.2 += 1,
            None => types.push((e.event.clone(), 0, 1)),
        }
    }
    types.sort_by(|a, b| a.0.cmp(&b.0));
    let summary = types
        .iter()
        .map(|(name, r, g)| format!("{name} {r}/{g}"))
        .collect::<Vec<_>>()
        .join(", ");
    let mut rep = format!("per-event (recomp/golden): {summary}\n");

    let n = recomp.len().min(golden.len());
    let mut matches = 0usize;
    for i in 0..n {
        if recomp[i] != golden[i] {
            rep.push_str(&format!(
                "first differing line {i}:\n  recomp: {}\n  golden: {}\n",
                recomp[i].render(),
                golden[i].render()
            ));
            rep.push_str(&format!("exact matches: {matches}/{n}\ndivergent\n"));
            return (false, rep);
        }
        matches += 1;
    }
    if recomp.len() != golden.len() {
        rep.push_str(&format!(
            "first differing line {n}:\n  recomp: {}\n  golden: {}\n",
            recomp
                .get(n)
                .map(NormEvent::render)
                .unwrap_or_else(|| "<missing>".to_string()),
            golden
                .get(n)
                .map(NormEvent::render)
                .unwrap_or_else(|| "<missing>".to_string()),
        ));
        rep.push_str(&format!("exact matches: {matches}/{n}\ndivergent\n"));
        return (false, rep);
    }
    rep.push_str(&format!("exact matches: {matches}/{n}\nidentical\n"));
    (true, rep)
}

/// `goldendiff --events <recomp.jsonl> <golden.jsonl>`; returns the
/// process exit code (0 identical / 1 divergent / 2 parse error).
fn events_main(args: &[String]) -> i32 {
    if args.len() < 4 {
        eprintln!("usage: goldendiff --events <recomp.jsonl> <golden.jsonl>");
        return 2;
    }
    let recomp_path = PathBuf::from(&args[2]);
    let golden_path = PathBuf::from(&args[3]);
    let a_txt = std::fs::read_to_string(&recomp_path)
        .unwrap_or_else(|e| die(format!("read {}: {e}", recomp_path.display())));
    let g_txt = std::fs::read_to_string(&golden_path)
        .unwrap_or_else(|e| die(format!("read {}: {e}", golden_path.display())));
    let (recomp, golden) = match (
        parse_events_jsonl(&a_txt, &args[2]),
        parse_events_jsonl(&g_txt, &args[3]),
    ) {
        (Ok(r), Ok(g)) => (r, g),
        (Err(e), _) | (_, Err(e)) => {
            eprintln!("{e}");
            return 2;
        }
    };
    println!(
        "events mode: recomp {} vs golden {}",
        recomp_path.display(),
        golden_path.display()
    );
    println!("lines: recomp {}, golden {}", recomp.len(), golden.len());
    let (identical, rep) = events_report(&recomp, &golden);
    print!("{rep}");
    if identical {
        0
    } else {
        1
    }
}

/// --vm-manifest mode (VM-capture golden verification, e.g. demo-vm-capture
/// vs the heuristic recomp-demo-hhi render). Golden rows are captured desktop
/// frames keyed by wall-clock tick; render frame k is written at tick
/// ticks_per_frame*(k-1), so tick T maps to base name round(T/ticks_per_frame)+1
/// and the ±4 slide is a ±4 NAME window (absent names are simply not
/// candidates). Rows with an empty window — the render is shorter than the
/// capture — are skipped and counted, never invented. Exit code is always 0:
/// this is a characterization metric, not an identity gate.
fn vm_manifest_main(args: &[String]) -> i32 {
    if args.len() < 4 {
        eprintln!("usage: goldendiff --vm-manifest <manifest.tsv> <recomp_frames> [--crop-golden x0,y0,x1,y1] [--cache dir] [--out file]");
        return 2;
    }
    let manifest_path = PathBuf::from(&args[2]);
    let recomp_dir = PathBuf::from(&args[3]);
    let crop_golden: Option<CropRect> = match args.iter().position(|a| a == "--crop-golden") {
        Some(i) => match args.get(i + 1).and_then(|s| parse_crop(s)) {
            Some(c) => Some(c),
            None => {
                eprintln!("--crop-golden expects x0,y0,x1,y1 (exclusive x1/y1, x0<x1, y0<y1)");
                return 2;
            }
        },
        None => None,
    };
    let cache_dir: Option<PathBuf> = args
        .iter()
        .position(|a| a == "--cache")
        .and_then(|i| args.get(i + 1))
        .map(PathBuf::from);
    if let Some(d) = &cache_dir {
        std::fs::create_dir_all(d).expect("create cache dir");
    }
    let tpf = meta_ticks_per_frame(&recomp_dir);
    let text = std::fs::read_to_string(&manifest_path)
        .unwrap_or_else(|e| die(format!("read {}: {e}", manifest_path.display())));
    let base_dir = manifest_path
        .parent()
        .map(|p| p.to_path_buf())
        .unwrap_or_else(|| PathBuf::from("."));
    let rows = parse_manifest(&text, &base_dir);
    if rows.is_empty() {
        eprintln!(
            "manifest {}: no usable rows (want \"jpg_path<TAB>tick\" lines)",
            manifest_path.display()
        );
        return 2;
    }
    let recomp = load_frames(&recomp_dir);
    println!(
        "vm-manifest: {} manifest rows, {} recomp frames, ticks-per-frame {tpf}",
        rows.len(),
        recomp.len()
    );
    // Numbered render frames only: stem "000123" -> name 123 -> index.
    let mut by_name: HashMap<u32, usize> = HashMap::new();
    for (i, p) in recomp.iter().enumerate() {
        if let Some(stem) = p.file_stem().and_then(|s| s.to_str()) {
            if let Ok(n) = stem.parse::<u32>() {
                by_name.entry(n).or_insert(i);
            }
        }
    }
    let max_name = by_name.keys().copied().max().unwrap_or(0);
    let mut memo: HashMap<PathBuf, Vec<u8>> = HashMap::new();
    let mut maes: Vec<f64> = Vec::new();
    let mut per_frame: Vec<(i64, usize, f64)> = Vec::new();
    let mut no_candidate = 0usize;
    let mut failed = 0usize;
    for (gp, tick) in &rows {
        let gl = golden_luma(gp, crop_golden, cache_dir.as_deref(), &mut memo);
        if gl.is_empty() {
            failed += 1;
            eprintln!("golden chain failed for {}", gp.display());
            continue;
        }
        let cands = recomp_candidates(*tick, tpf, max_name);
        if cands.is_empty() {
            no_candidate += 1;
            continue;
        }
        let mut best: Option<(f64, usize)> = None;
        for name in cands {
            let Some(&idx) = by_name.get(&name) else {
                continue;
            };
            let rl = luma_of(&recomp[idx], cache_dir.as_deref(), &mut memo);
            let mae = mae_of_luma(&rl, &gl);
            if mae < f64::MAX && best.map_or(true, |(b, _)| mae < b) {
                best = Some((mae, idx));
            }
        }
        match best {
            Some((mae, idx)) => {
                maes.push(mae);
                per_frame.push((*tick, idx, mae));
            }
            None => failed += 1,
        }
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
    println!(
        "skipped: {} ({} no candidate in render coverage, {} failed pair)",
        no_candidate + failed,
        no_candidate,
        failed
    );
    if let Some(outi) = args.iter().position(|a| a == "--out") {
        let mut out = String::new();
        out.push_str(&format!(
            "pairs {}\nmean {mean:.4}\nskipped {}\n",
            maes.len(),
            no_candidate + failed
        ));
        for (tick, idx, mae) in &per_frame {
            let name = recomp[*idx]
                .file_name()
                .map(|s| s.to_string_lossy().to_string())
                .unwrap_or_default();
            out.push_str(&format!("{tick} {name} {mae:.4}\n"));
        }
        let _ = std::fs::write(&args[outi + 1], out);
    }
    0
}

/// Parse --vm-manifest TSV text into (path, tick) rows. Each usable line is
/// "jpg_path<TAB>tick"; a relative path resolves against the manifest's own
/// directory. Lines without a TAB-separated integer tick — including any
/// header — are skipped, never errors; tick filtering (e.g. pre-click
/// negatives) is the manifest's job, not the parser's.
fn parse_manifest(text: &str, base_dir: &Path) -> Vec<(PathBuf, i64)> {
    let mut rows = Vec::new();
    for line in text.lines() {
        let line = line.trim_end_matches('\r');
        let mut fields = line.split('\t');
        let (Some(path_f), Some(tick_f)) = (fields.next(), fields.next()) else {
            continue;
        };
        let Ok(tick) = tick_f.trim().parse::<i64>() else {
            continue;
        };
        let p = Path::new(path_f.trim());
        let full = if p.is_absolute() {
            p.to_path_buf()
        } else {
            base_dir.join(p)
        };
        rows.push((full, tick));
    }
    rows
}

/// Recomp render-frame name candidates for one golden tick. Render frame k
/// (1-based) is written at tick ticks_per_frame*(k-1), so golden tick T maps
/// to base name round(T/ticks_per_frame)+1; the ±4 slide becomes a ±4 name
/// window clamped to 1..=max_name. ticks_per_frame <= 0 or an empty render
/// yields no candidates: a misconfiguration must not silently pair frames.
fn recomp_candidates(tick: i64, ticks_per_frame: f64, max_name: u32) -> Vec<u32> {
    if ticks_per_frame <= 0.0 || max_name == 0 {
        return Vec::new();
    }
    let base = (tick as f64 / ticks_per_frame).round() as i64 + 1;
    let lo = (base - 4).max(1);
    let hi = (base + 4).min(max_name as i64);
    (lo..=hi).map(|n| n as u32).collect()
}

/// ticks_per_frame for a rendered frame directory: tick_rate / fps from the
/// meta.toml inside the dir or beside it, since render frame k lands at
/// tick tick_rate/fps*(k-1). Non-positive stated values return 0.0 (all
/// rows will report no candidate — loud, not silent); absent file or keys
/// fall back to 3.0, the demo render's fps 10 at tick_rate 30.
fn meta_ticks_per_frame(frames_dir: &Path) -> f64 {
    let mut files = vec![frames_dir.join("meta.toml")];
    if let Some(parent) = frames_dir.parent() {
        files.push(parent.join("meta.toml"));
    }
    let mut fps: Option<f64> = None;
    let mut tick_rate: Option<f64> = None;
    for f in files {
        let Ok(text) = std::fs::read_to_string(&f) else {
            continue;
        };
        for line in text.lines() {
            let Some((k, v)) = line.split_once('=') else {
                continue;
            };
            let v = v.trim().trim_matches('"');
            match k.trim() {
                "fps" => fps = v.parse().ok().or(fps),
                "tick_rate" => tick_rate = v.parse().ok().or(tick_rate),
                _ => {}
            }
        }
        if fps.is_some() && tick_rate.is_some() {
            break;
        }
    }
    match (fps, tick_rate) {
        (Some(f), Some(t)) if f > 0.0 && t > 0.0 => t / f,
        (Some(_), Some(_)) => 0.0,
        _ => 3.0,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Build a RIFF/WAVE byte vector with an odd-length junk chunk (pad-byte
    /// exercise) and a LIST chunk between fmt and data, mirroring the real
    /// golden capture's layout.
    fn make_wav(channels: u16, rate: u32, samples: &[i16]) -> Vec<u8> {
        let mut b: Vec<u8> = Vec::new();
        b.extend_from_slice(b"RIFF");
        let mut body: Vec<u8> = Vec::new();
        body.extend_from_slice(b"WAVE");
        body.extend_from_slice(b"junk");
        body.extend_from_slice(&5u32.to_le_bytes());
        body.extend_from_slice(b"hello");
        body.push(0); // pad byte after odd-length chunk
        body.extend_from_slice(b"LIST");
        body.extend_from_slice(&4u32.to_le_bytes());
        body.extend_from_slice(b"INFO");
        body.extend_from_slice(b"fmt ");
        body.extend_from_slice(&16u32.to_le_bytes());
        body.extend_from_slice(&1u16.to_le_bytes()); // PCM
        body.extend_from_slice(&channels.to_le_bytes());
        body.extend_from_slice(&rate.to_le_bytes());
        body.extend_from_slice(&(rate * channels as u32 * 2).to_le_bytes());
        body.extend_from_slice(&((channels * 2) as u16).to_le_bytes());
        body.extend_from_slice(&16u16.to_le_bytes());
        body.extend_from_slice(b"data");
        body.extend_from_slice(&(samples.len() as u32 * 2).to_le_bytes());
        for s in samples {
            body.extend_from_slice(&s.to_le_bytes());
        }
        b.extend_from_slice(&(body.len() as u32).to_le_bytes());
        b.extend_from_slice(&body);
        b
    }

    #[test]
    fn parses_wav_skips_chunks_and_downmixes_stereo() {
        let mono = make_wav(1, 22050, &[-32768, -1, 0, 1, 32767]);
        let w = parse_wav(&mono).unwrap();
        assert_eq!(w.rate, 22050);
        assert_eq!(w.channels, 1);
        assert_eq!(w.samples, vec![-32768.0, -1.0, 0.0, 1.0, 32767.0]);
        let stereo = make_wav(2, 44100, &[100, -100, 7, 9]);
        let w2 = parse_wav(&stereo).unwrap();
        assert_eq!(w2.rate, 44100);
        assert_eq!(w2.channels, 2);
        assert_eq!(w2.samples, vec![0.0, 8.0]);
    }

    #[test]
    fn wav_errors_and_truncation_are_handled() {
        assert!(parse_wav(b"not a wav").is_err());
        let mut w = make_wav(1, 22050, &[1, 2, 3]);
        w.truncate(w.len() - 2); // drop half of the final sample
        let parsed = parse_wav(&w).unwrap();
        assert_eq!(parsed.samples, vec![1.0, 2.0]);
    }

    #[test]
    fn first_divergence_respects_tolerance() {
        let a: Vec<f32> = (0..100).map(|i| ((i % 7) as f32) * 10.0).collect();
        let mut b = a.clone();
        b[10] += 3.0; // 2-sample blip of amplitude 3 at index 10
        b[11] += 3.0;
        let rate = 1000; // 1 ms per sample
        assert_eq!(
            first_divergence(&a, &b, 0, 0.0, rate).map(|(i, _, _)| i),
            Some(10)
        );
        // a 5 ms tolerance requires a 5-sample run: the 2-sample blip is swallowed
        assert_eq!(first_divergence(&a, &b, 0, 5.0, rate), None);
        // a 1 ms tolerance allows a 1-sample run: the blip start counts
        assert_eq!(
            first_divergence(&a, &b, 0, 1.0, rate).map(|(i, _, _)| i),
            Some(10)
        );
        // sustained divergence from index 50 onward: reported at run start
        for x in b.iter_mut().skip(50) {
            *x += 5.0;
        }
        assert_eq!(
            first_divergence(&a, &b, 0, 5.0, rate).map(|(i, _, _)| i),
            Some(50)
        );
    }

    #[test]
    fn overlap_stats_handles_positive_and_negative_offsets() {
        let a = vec![1.0, 2.0, 3.0, 4.0];
        let b = vec![10.0, 1.0, 2.0, 3.0];
        let (n, mean, rms) = overlap_stats(&a, &b, 1);
        assert_eq!(n, 3);
        assert_eq!(mean, 0.0);
        assert_eq!(rms, 0.0);
        // recomp ahead by one: a[1..] vs b[0..]
        let (n2, mean2, rms2) = overlap_stats(&a, &b, -1);
        assert_eq!(n2, 3);
        assert_eq!(mean2, 4.0);
        assert!((rms2 - (72.0f64 / 3.0).sqrt()).abs() < 1e-12);
        assert_eq!(
            first_divergence(&a, &b, -1, 0.0, 1000).map(|(i, _, _)| i),
            Some(1)
        );
    }

    #[test]
    fn probe_finds_synthetic_offsets() {
        // deterministic LCG "audio", boxcar-smoothed twice so it is
        // band-limited like real audio (the spec'd 16-sample coarse stride
        // presumes an autocorrelation wider than the stride)
        let mut s = 12345u32;
        let mut raw = (0..8000)
            .map(|_| {
                s = s.wrapping_mul(1664525).wrapping_add(1013904223);
                (s >> 16) as i16 as f32
            })
            .collect::<Vec<f32>>();
        let smooth = |x: &mut Vec<f32>| {
            let w = 16;
            let mut acc = 0f64;
            let mut out = vec![0f64; x.len()];
            for i in 0..x.len() {
                acc += x[i] as f64;
                if i >= w {
                    acc -= x[i - w] as f64;
                }
                out[i] = acc / w.min(i + 1) as f64;
            }
            *x = out.iter().map(|v| *v as f32).collect();
        };
        smooth(&mut raw);
        smooth(&mut raw);
        let sig = raw;
        for lead in [4000usize, 4007] {
            let mut golden = vec![0f32; lead];
            golden.extend_from_slice(&sig);
            let (off, ncc, _) = probe_align(&sig, &golden, 22050, sig.len());
            assert_eq!(off, lead as i64, "lead {lead}");
            assert!(ncc.unwrap() > 0.99, "lead {lead}");
        }
    }

    #[test]
    fn probe_skips_silent_tracks() {
        let sig = vec![100.0f32; 1000];
        let silent = vec![0.0f32; 3000];
        let (off, ncc, note) = probe_align(&sig, &silent, 22050, 1000);
        assert_eq!(off, 0);
        assert!(ncc.is_none());
        assert!(!note.is_empty());
    }

    #[test]
    fn parses_speech_lut_object_and_array_forms() {
        let obj = r#"{"play":"bioclass.hhi","playback_start_s":13.23,"notes":null,"ok":true,"segments":[
            {"text":"a","start":13.23,"end":16.97,"dur":3.74},
            {"text":"b","start":17.03,"end":21.17,"dur":4.14}]}"#;
        let w = parse_speech_windows(obj).unwrap();
        assert_eq!(w.len(), 1); // ±0.25 s guard makes the windows overlap → merged
        assert!((w[0].0 - (13.23 - 0.25)).abs() < 1e-9);
        assert!((w[0].1 - (21.17 + 0.25)).abs() < 1e-9);
        let arr = r#"[{"start":1.0,"end":2.0},{"start":5.0,"end":6.0}]"#;
        let w2 = parse_speech_windows(arr).unwrap();
        assert_eq!(w2, vec![(0.75, 2.25), (4.75, 6.25)]);
        // explicit null end: open-ended window (golden LUT final-segment convention)
        let open = r#"[{"start":72.57,"end":null,"dur":null}]"#;
        let w3 = parse_speech_windows(open).unwrap();
        assert_eq!(w3, vec![(72.32, f64::INFINITY)]);
        assert!(parse_speech_windows("{\"nope\":1}").is_err());
        assert!(parse_speech_windows("[{\"start\":1}]").is_err());
    }

    /// Deterministic band-limited signal: LCG noise smoothed twice with a
    /// 16-sample boxcar (the convention probe_finds_synthetic_offsets
    /// established), so the 16:1 coarse envelope pass resolves it. Pure
    /// tones would alias against their own period in the NCC search.
    fn test_signal(n: usize) -> Vec<f32> {
        let mut s = 424242u32;
        let mut x: Vec<f64> = (0..n)
            .map(|_| {
                s = s.wrapping_mul(1664525).wrapping_add(1013904223);
                (s >> 16) as i16 as f64
            })
            .collect();
        for _ in 0..2 {
            let mut acc = 0f64;
            let mut out = vec![0f64; n];
            for i in 0..n {
                acc += x[i];
                if i >= 16 {
                    acc -= x[i - 16];
                }
                out[i] = acc / 16.min(i + 1) as f64;
            }
            x = out;
        }
        x.into_iter().map(|v| v as f32).collect()
    }

    #[test]
    fn decimation_averages_by_the_integer_factor() {
        let s = vec![3.0f32, 6.0, 9.0, 1.0, 2.0, 3.0];
        // 44100 → 22050: factor 2, pairwise moving average
        assert_eq!(decimate_to_rate(&s, 44100, 22050).unwrap(), vec![4.5, 5.0, 2.5]);
        // 44100 → 14700: factor 3
        assert_eq!(decimate_to_rate(&s, 44100, 14700).unwrap(), vec![6.0, 2.0]);
        // trailing partial block is dropped
        assert_eq!(decimate_to_rate(&[1.0, 2.0, 3.0], 44100, 22050).unwrap(), vec![1.5]);
        // non-integer ratio and upsampling are rejected
        assert!(decimate_to_rate(&s, 44100, 30000).is_none());
        assert!(decimate_to_rate(&s, 22050, 44100).is_none());
        assert!(decimate_to_rate(&s, 44100, 0).is_none());
    }

    #[test]
    fn align_sample_rates_decimates_the_higher_side() {
        // Stereo 44100 recomp vs mono 22050 golden: the stereo downmix in
        // parse_wav runs BEFORE the rate alignment, then the recomp side is
        // decimated ×2. [100,-100, 300,-300, 10,30, 50,70] downmixes to
        // [0, 0, 20, 60], which decimates to [0, 40].
        let recomp = make_wav(2, 44100, &[100, -100, 300, -300, 10, 30, 50, 70]);
        let golden = make_wav(1, 22050, &[5, 7]);
        let (wa, wg, note) = align_sample_rates(parse_wav(&recomp).unwrap(), parse_wav(&golden).unwrap());
        assert_eq!(wa.rate, 22050);
        assert_eq!(wa.samples, vec![0.0, 40.0]);
        assert_eq!(wg.rate, 22050);
        assert_eq!(wg.samples, vec![5.0, 7.0]);
        let note = note.unwrap();
        assert!(note.contains("recomp 44100 Hz → 22050 Hz"), "{note}");
        // matched rates: identity, no conversion note
        let (m, n, none) =
            align_sample_rates(parse_wav(&golden).unwrap(), parse_wav(&golden).unwrap());
        assert!(none.is_none());
        assert_eq!((m.rate, n.rate), (22050, 22050));
        assert_eq!(m.samples, vec![5.0, 7.0]);
    }

    #[test]
    fn probe_window_covers_longer_recomp_past_thirty_seconds() {
        // Golden (2 s) sits >30 s into a 36 s recomp track. The old rule
        // (probe = min(30 s, recomp, golden), forward-only over golden)
        // collapsed to offset 0 whenever the shorter side fit under the
        // cap; the search window over the longer side must find the
        // recomp-side lead-in as a negative offset.
        let rate = 8000usize;
        let sig = test_signal(2 * rate);
        let lead = 33 * rate;
        let mut recomp = vec![0f32; lead];
        recomp.extend_from_slice(&sig);
        recomp.extend_from_slice(&test_signal(rate));
        let (off, ncc, note) = probe_align(&recomp, &sig, rate as u32, 30 * rate);
        assert_eq!(off, -(lead as i64));
        assert!(ncc.unwrap() > 0.99);
        assert!(note.is_empty());
    }

    #[test]
    fn probe_window_still_finds_long_golden_lead_ins() {
        // Symmetric direction: golden (35 s) fully contains the 2 s recomp
        // track after a 33 s lead-in — beyond the 30 s probe cap.
        let rate = 8000u32;
        let sig = test_signal(2 * rate as usize);
        let lead = 33 * rate as usize;
        let mut golden = vec![0f32; lead];
        golden.extend_from_slice(&sig);
        let (off, ncc, note) = probe_align(&sig, &golden, rate, 30 * rate as usize);
        assert_eq!(off, lead as i64);
        assert!(ncc.unwrap() > 0.99);
        assert!(note.is_empty());
    }

    // ── --events mode (ticket 003 §3) ──

    const EVENTS_LINES: &str = concat!(
        "{\"tick\":5,\"event\":\"pose\",\"msg\":\"pose 6 2\"}\n",
        "{\"tick\":969,\"event\":\"speech_start\",\"char\":6,\"line\":1,\"dur_ms\":933,\"text\":\"So Susan,\",\"msg\":\"speak_pages 6 2 page(s) [Some(969)..Some(997)]\"}\n",
        "{\"tick\":969,\"event\":\"frame\",\"frame\":971,\"msg\":\"frame 971\"}\n",
        "{\"tick\":1061,\"event\":\"speech_stop\",\"char\":6,\"line\":1,\"msg\":\"speak_stop 6\"}\n",
    );

    #[test]
    fn events_mode_identical_files_pass() {
        let a = parse_events_jsonl(EVENTS_LINES, "a").unwrap();
        let g = parse_events_jsonl(EVENTS_LINES, "g").unwrap();
        assert_eq!(a.len(), 4);
        assert_eq!(a[1], NormEvent {
            tick: 969.0,
            event: "speech_start".into(),
            speech: Some((6.0, 1.0, Some(933.0))),
        });
        assert_eq!(a[0], NormEvent { tick: 5.0, event: "pose".into(), speech: None });
        let (identical, rep) = events_report(&a, &g);
        assert!(identical);
        assert!(rep.contains("identical\n"), "{rep}");
        assert!(rep.contains("frame 1/1"), "{rep}");
        assert!(rep.contains("speech_start 1/1"), "{rep}");
        assert!(rep.contains("exact matches: 4/4"), "{rep}");
    }

    #[test]
    fn events_mode_flipped_dur_ms_diverges() {
        let flipped = EVENTS_LINES.replace("\"dur_ms\":933", "\"dur_ms\":931");
        assert_ne!(flipped, EVENTS_LINES);
        let a = parse_events_jsonl(EVENTS_LINES, "a").unwrap();
        let g = parse_events_jsonl(&flipped, "g").unwrap();
        let (identical, rep) = events_report(&a, &g);
        assert!(!identical);
        assert!(rep.contains("first differing line 1:"), "{rep}");
        assert!(rep.contains("dur_ms=933"), "{rep}");
        assert!(rep.contains("dur_ms=931"), "{rep}");
        assert!(rep.contains("divergent\n"), "{rep}");
    }

    #[test]
    fn events_mode_missing_event_diverges() {
        let shorter = EVENTS_LINES
            .lines()
            .filter(|l| !l.contains("\"speech_stop\""))
            .collect::<Vec<_>>()
            .join("\n");
        let a = parse_events_jsonl(EVENTS_LINES, "a").unwrap();
        let g = parse_events_jsonl(&shorter, "g").unwrap();
        let (identical, rep) = events_report(&a, &g);
        assert!(!identical);
        assert!(rep.contains("first differing line 3:"), "{rep}");
        assert!(rep.contains("<missing>"), "{rep}");
    }

    #[test]
    fn events_mode_msg_text_and_frame_edits_pass() {
        // Normalization drops msg/text/frame: only tick/event and the
        // speech identity remain, so free-text template churn and frame
        // renumbering never read as divergence.
        let edited = EVENTS_LINES
            .replace("pose 6 2", "pose 6 9 (reworded)")
            .replace("\"text\":\"So Susan,\"", "\"text\":\"DIFFERENT\"")
            .replace("\"frame\":971", "\"frame\":999");
        assert_ne!(edited, EVENTS_LINES);
        let a = parse_events_jsonl(EVENTS_LINES, "a").unwrap();
        let g = parse_events_jsonl(&edited, "g").unwrap();
        let (identical, _) = events_report(&a, &g);
        assert!(identical);
    }

    #[test]
    fn events_mode_parse_error_and_exit_codes() {
        let dir = std::env::temp_dir();
        let ok = dir.join(format!("goldendiff-events-ok-{}.jsonl", std::process::id()));
        let bad = dir.join(format!("goldendiff-events-bad-{}.jsonl", std::process::id()));
        std::fs::write(&ok, EVENTS_LINES).unwrap();
        std::fs::write(&bad, "{\"tick\":1,\"event\":\n").unwrap();
        let s = |p: &std::path::Path| p.to_string_lossy().into_owned();
        // identical pair → 0
        assert_eq!(
            events_main(&["goldendiff".into(), "--events".into(), s(&ok), s(&ok)]),
            0
        );
        // parse error → 2
        assert_eq!(
            events_main(&["goldendiff".into(), "--events".into(), s(&bad), s(&ok)]),
            2
        );
        // one flipped dur_ms on disk → 1
        let flip = dir.join(format!("goldendiff-events-flip-{}.jsonl", std::process::id()));
        std::fs::write(&flip, EVENTS_LINES.replace("\"dur_ms\":933", "\"dur_ms\":931")).unwrap();
        assert_eq!(
            events_main(&["goldendiff".into(), "--events".into(), s(&ok), s(&flip)]),
            1
        );
        let _ = std::fs::remove_file(&ok);
        let _ = std::fs::remove_file(&bad);
        let _ = std::fs::remove_file(&flip);
    }
}

#[cfg(test)]
mod crop_tests {
    use super::*;

    /// Synthetic 24bpp BMP (54-byte header) with per-pixel RGB from a
    /// closure over (x, y_from_top), in either row orientation (sips
    /// writes top-down, height < 0; classic BMPs are bottom-up). Mirrors
    /// crop_bmp_bytes's header layout so a full-rect crop is
    /// byte-identical.
    fn synth_bmp(w: u32, h: u32, top_down: bool, px: impl Fn(u32, u32) -> (u8, u8, u8)) -> Vec<u8> {
        let (w, h) = (w as usize, h as usize);
        let row_size = (w * 3 + 3) & !3;
        let image_size = row_size * h;
        let mut v = Vec::with_capacity(54 + image_size);
        v.extend_from_slice(b"BM");
        v.extend_from_slice(&((54 + image_size) as u32).to_le_bytes());
        v.extend_from_slice(&0u32.to_le_bytes()); // reserved
        v.extend_from_slice(&54u32.to_le_bytes()); // pixel data offset
        v.extend_from_slice(&40u32.to_le_bytes()); // BITMAPINFOHEADER
        v.extend_from_slice(&(w as i32).to_le_bytes());
        v.extend_from_slice(&if top_down { -(h as i32) } else { h as i32 }.to_le_bytes());
        v.extend_from_slice(&1u16.to_le_bytes()); // planes
        v.extend_from_slice(&24u16.to_le_bytes()); // bpp
        v.extend_from_slice(&0u32.to_le_bytes()); // BI_RGB
        v.extend_from_slice(&(image_size as u32).to_le_bytes());
        v.extend_from_slice(&2835u32.to_le_bytes()); // 72 dpi
        v.extend_from_slice(&2835u32.to_le_bytes()); // 72 dpi
        v.extend_from_slice(&0u32.to_le_bytes()); // colors used
        v.extend_from_slice(&0u32.to_le_bytes()); // important colors
        let mut row = |y: usize| {
            for x in 0..w {
                let (r, g, b) = px(x as u32, y as u32);
                v.extend_from_slice(&[b, g, r]);
            }
            v.extend(std::iter::repeat(0u8).take(row_size - w * 3));
        };
        if top_down {
            for y in 0..h {
                row(y);
            }
        } else {
            for y in (0..h).rev() {
                row(y);
            }
        }
        v
    }

    /// Pixel rows in DISPLAY order (honoring the header's height sign) —
    /// what a spec-compliant reader like sips sees.
    fn display_rows(data: &[u8]) -> Vec<Vec<u8>> {
        let info = bmp_info(data).expect("valid bmp");
        let mut rows: Vec<Vec<u8>> = (0..info.height)
            .map(|i| {
                let s = info.offset + i * info.row_size;
                data[s..s + info.width * 3].to_vec()
            })
            .collect();
        if !info.top_down {
            rows.reverse();
        }
        rows
    }

    fn band_rows(
        px: &impl Fn(u32, u32) -> (u8, u8, u8),
        x0: u32,
        y0: u32,
        x1: u32,
        y1: u32,
    ) -> Vec<Vec<u8>> {
        (y0..y1)
            .map(|y| (x0..x1).flat_map(|x| { let (r, g, b) = px(x, y); [b, g, r] }).collect())
            .collect()
    }

    #[test]
    fn parse_crop_accepts_only_well_formed_rects() {
        assert_eq!(parse_crop("16,48,1296,964"), Some((16, 48, 1296, 964)));
        assert_eq!(parse_crop("0,0,1,1"), Some((0, 0, 1, 1)));
        assert_eq!(parse_crop("1,1,1,2"), None, "zero width");
        assert_eq!(parse_crop("1,2,1,3"), None, "zero height");
        assert_eq!(parse_crop("2,0,1,1"), None, "x1 <= x0");
        assert_eq!(parse_crop("0,2,1,1"), None, "y1 <= y0");
        assert_eq!(parse_crop("1,2,3"), None, "missing field");
        assert_eq!(parse_crop("1,2,3,4,5"), None, "extra field");
        assert_eq!(parse_crop("1,2,x,4"), None, "non-numeric field");
        assert_eq!(parse_crop("-1,0,1,1"), None, "negative field");
        assert_eq!(parse_crop(""), None, "empty");
    }

    #[test]
    fn cache_tag_partitions_v1_from_v2() {
        assert_eq!(crop_cache_tag(None), "");
        assert_eq!(crop_cache_tag(Some((16, 48, 1296, 964))), "-c16,48,1296,964");
        // Same source identity must map to DIFFERENT cache entries under
        // v1 and v2, and the v1 key must stay byte-identical to the
        // historical untagged name.
        let v1 = cache_key("p00001.jpg", 62311, 1728576000, &crop_cache_tag(None));
        let v2 = cache_key(
            "p00001.jpg",
            62311,
            1728576000,
            &crop_cache_tag(Some((16, 48, 1296, 964))),
        );
        assert_eq!(v1, "p00001.jpg.62311.1728576000.luma");
        assert_ne!(v1, v2);
        assert!(v2.ends_with("-c16,48,1296,964.luma"));
    }

    #[test]
    fn crop_is_orientation_preserving_exclusive_and_pixel_exact() {
        // 4x3: R = 10x + 100y, G = x, B = 0. The sips reality is top-down
        // (height < 0); classic bottom-up must behave identically.
        let px = |x: u32, y: u32| ((10 * x + 100 * y) as u8, x as u8, 0);
        for top_down in [false, true] {
            let src = synth_bmp(4, 3, top_down, px);
            let dims = |d: &[u8]| bmp_info(d).map(|i| (i.width, i.height, i.top_down));

            // Full-rect crop is the identity.
            assert_eq!(crop_bmp_bytes(&src, (0, 0, 4, 3)).unwrap(), src);

            // Exclusive x1/y1: (1,1,3,3) -> 2x2 covering x 1..=2, y 1..=2.
            let c = crop_bmp_bytes(&src, (1, 1, 3, 3)).expect("in-bounds crop");
            assert_eq!(dims(&c), Some((2, 2, top_down)));
            assert_eq!(display_rows(&c), band_rows(&px, 1, 1, 3, 3));

            // Rect stopping at y1=2 excludes display row 2.
            let top = crop_bmp_bytes(&src, (0, 0, 4, 2)).expect("two-row crop");
            assert_eq!(display_rows(&top), band_rows(&px, 0, 0, 4, 2));

            // Out-of-bounds / empty rects are rejected, not clamped.
            assert_eq!(crop_bmp_bytes(&src, (0, 0, 5, 3)), None, "x1 past width");
            assert_eq!(crop_bmp_bytes(&src, (0, 0, 4, 4)), None, "y1 past height");
            assert_eq!(crop_bmp_bytes(&src, (2, 0, 2, 3)), None, "empty x range");
            assert_eq!(crop_bmp_bytes(&src, (3, 0, 3, 3)), None);
        }
    }

    #[test]
    fn top_down_crop_matches_frozen_parse_convention() {
        // parse_bmp (frozen v1) always walks stored rows bottom-up, so a
        // top-down BMP parses vertically flipped — the same flip v1 bakes
        // into every sips-produced frame. Pin that end-to-end convention
        // for a cropped top-down BMP: the band comes out bottom row first.
        let px = |x: u32, y: u32| ((10 * x + 100 * y) as u8, x as u8, 0);
        let src = synth_bmp(4, 3, true, px);
        let c = crop_bmp_bytes(&src, (1, 1, 3, 3)).expect("crop");
        let luma = parse_bmp_bytes(&c).expect("parses");
        let want = |r: f64, g: f64| 0.299 * r + 0.587 * g;
        assert_eq!(
            luma,
            vec![
                want(210.0, 1.0), // display (1,2)
                want(220.0, 2.0), // display (2,2)
                want(110.0, 1.0), // display (1,1)
                want(120.0, 2.0), // display (2,1)
            ]
        );
    }

    #[test]
    fn crop_survives_row_padding() {
        // Width 3 -> 9 payload bytes padded to 12, both orientations; the
        // padding must not skew the cropped pixel grid.
        let px = |x: u32, y: u32| ((30 * x + 5 * y) as u8, 0, 0);
        for top_down in [false, true] {
            let src = synth_bmp(3, 2, top_down, px);
            let c = crop_bmp_bytes(&src, (1, 0, 3, 2)).expect("padded crop");
            assert_eq!(bmp_info(&c).map(|i| i.width), Some(2));
            assert_eq!(display_rows(&c), band_rows(&px, 1, 0, 3, 2));
        }
    }

    #[test]
    fn parse_bmp_bytes_rejects_garbage() {
        assert_eq!(parse_bmp_bytes(&[]), None);
        assert_eq!(parse_bmp_bytes(&[0u8; 53]), None, "short header");
        assert_eq!(parse_bmp_bytes(&[0u8; 54]), None, "missing BM magic");
        let mut bad = synth_bmp(2, 1, false, |_, _| (0, 0, 0));
        bad[28] = 32; // bpp
        assert_eq!(parse_bmp_bytes(&bad), None, "bpp != 24");
    }
}

#[cfg(test)]
mod vm_manifest_tests {
    use super::*;

    #[test]
    fn parse_manifest_skips_header_and_bad_rows_and_resolves_relative() {
        let text = "jpg_path\ttick\nframes/f00002.jpg\t0\r\nframes/f00003.jpg\t300\n\nbadline\nframes/f00004.jpg\tnotatick\t9\n/tmp/abs.jpg\t450\nframes/f00001.jpg\t-30\n";
        let rows = parse_manifest(text, Path::new("/cap"));
        assert_eq!(
            rows,
            vec![
                (PathBuf::from("/cap/frames/f00002.jpg"), 0),
                (PathBuf::from("/cap/frames/f00003.jpg"), 300),
                (PathBuf::from("/tmp/abs.jpg"), 450),
                (PathBuf::from("/cap/frames/f00001.jpg"), -30),
            ]
        );
        assert!(parse_manifest("", Path::new("/cap")).is_empty());
    }

    #[test]
    fn recomp_candidates_time_align_clamp_and_fail_loud() {
        // tick 0 -> base name 1, window clamped at the bottom
        assert_eq!(recomp_candidates(0, 3.0, 259), vec![1, 2, 3, 4, 5]);
        // tick 720 -> base 240+1 = 241, full nine-name window
        assert_eq!(
            recomp_candidates(720, 3.0, 259),
            (237..=245).collect::<Vec<u32>>()
        );
        // half-tick rounding: 15/3 = 5 -> base 6 -> window 2..=10
        assert_eq!(recomp_candidates(15, 3.0, 259)[0], 2);
        // past the render's end: empty, the caller skips and counts
        assert!(recomp_candidates(8490, 3.0, 259).is_empty());
        // non-positive ticks-per-frame or an empty render: no candidates
        assert!(recomp_candidates(0, 0.0, 259).is_empty());
        assert!(recomp_candidates(0, 3.0, 0).is_empty());
    }

    #[test]
    fn meta_ticks_per_frame_reads_sibling_meta_toml() {
        let dir = std::env::temp_dir().join(format!("gd_vmtpf_{}", std::process::id()));
        let frames = dir.join("frames");
        std::fs::create_dir_all(&frames).unwrap();
        std::fs::write(
            dir.join("meta.toml"),
            "fps = 10\ntick_rate = 30\nstage = \"640x320\"\n",
        )
        .unwrap();
        assert_eq!(meta_ticks_per_frame(&frames), 3.0);
        // stated-but-non-positive values fail loudly (0.0 -> no candidates)
        std::fs::write(dir.join("meta.toml"), "fps = 0\ntick_rate = 30\n").unwrap();
        assert_eq!(meta_ticks_per_frame(&frames), 0.0);
        // absent meta.toml everywhere: the documented demo default (a
        // fresh dir, since the parent lookup would find dir/meta.toml)
        let bare = std::env::temp_dir().join(format!("gd_vmtpf_bare_{}", std::process::id()));
        std::fs::create_dir_all(&bare).unwrap();
        assert_eq!(meta_ticks_per_frame(&bare), 3.0);
        let _ = std::fs::remove_dir_all(&bare);
        let _ = std::fs::remove_dir_all(&dir);
    }
}
