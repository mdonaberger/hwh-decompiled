//! goldendiff — the port's own parity measurement harness (P2 opener,
//! ticket 010 §1). Compares the port's rendered frames (`hwh-play <play>
//! --frames DIR` shotNN_tickTTTTT.png, or `--video DIR` fTTTTT.png
//! per-tick frames) against the golden VM-capture
//! session frames (manifest `jpg_path<TAB>tick`), over a crop window, in
//! 8-bit BT.601 luma, and emits the frozen baseline's perframe shape:
//!
//! ```text
//! pairs 181
//! mean 3.4342
//! skipped 6
//! <tick> <port frame name> <mae .4>
//! ```
//!
//! law: this tool MEASURES, it does not tune. A gate miss is a parity
//! finding to report with its per-frame MAE column (ticket 010 §3 CEO
//! amendment); no port constant may be adjusted to close a gap here.
//!
//! Golden-side JPEG decode stays external: frames are converted to
//! uncompressed BMP once via the platform `sips` tool and only the derived
//! luma is cached under `--cache` (keyed by canonical path + mtime) —
//! zero image crates, and a warm cache runs with no external tools at all.

#![allow(dead_code)]

mod bmp;
mod cache;
mod luma;
mod pair;

use cache::CacheStats;
use hwh_assets::png;
use pair::{pair, parse_crop, parse_manifest, parse_pairing, scan_port_frames, CropRect, Pairing};
use std::path::{Path, PathBuf};

struct Args {
    manifest: PathBuf,
    frames: PathBuf,
    crop: Option<CropRect>,
    cache: PathBuf,
    pairing: Pairing,
    out: Option<PathBuf>,
}

fn usage() -> String {
    "usage: goldendiff --manifest <vm_manifest.tsv> --frames <dir> --crop-golden x0,y0,x1,y1 \
     [--cache DIR] [--pairing same|asof] [--out FILE]"
        .to_string()
}

fn parse_args() -> Result<Args, String> {
    let mut manifest = None;
    let mut frames = None;
    let mut crop = None;
    let mut cache = None;
    let mut pairing = Pairing::Same;
    let mut out = None;
    let mut it = std::env::args().skip(1);
    while let Some(a) = it.next() {
        match a.as_str() {
            "--manifest" => manifest = Some(PathBuf::from(it.next().ok_or("--manifest needs a value")?)),
            "--frames" => frames = Some(PathBuf::from(it.next().ok_or("--frames needs a value")?)),
            "--crop-golden" => {
                crop = Some(parse_crop(&it.next().ok_or("--crop-golden needs a value")?)?)
            }
            "--cache" => cache = Some(PathBuf::from(it.next().ok_or("--cache needs a value")?)),
            "--pairing" => pairing = parse_pairing(&it.next().ok_or("--pairing needs a value")?)?,
            "--out" => out = Some(PathBuf::from(it.next().ok_or("--out needs a value")?)),
            other => return Err(format!("unknown argument {:?}\n{}", other, usage())),
        }
    }
    Ok(Args {
        manifest: manifest.ok_or("--manifest is required")?,
        frames: frames.ok_or("--frames is required")?,
        crop,
        cache: cache.unwrap_or_else(default_cache_dir),
        pairing,
        out,
    })
}

/// Default cache: `<exe dir>/../goldendiff-cache` — i.e. `port/target/`
/// when run from `target/release`, keeping the only mutable state under
/// target/ as the ticket requires.
fn default_cache_dir() -> PathBuf {
    std::env::current_exe()
        .ok()
        .and_then(|e| e.ancestors().nth(2).map(Path::to_path_buf))
        .map(|d| d.join("goldendiff-cache"))
        .unwrap_or_else(|| PathBuf::from("goldendiff-cache"))
}

fn main() {
    let args = match parse_args() {
        Ok(a) => a,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };
    match run(&args) {
        Ok(report) => {
            println!("pairs {}", report.pairs);
            println!("mean {:.4}", report.mean);
            println!("skipped {}", report.skipped);
        }
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(1);
        }
    }
}

struct Report {
    pairs: u32,
    skipped: u32,
    mean: f64,
}

fn run(args: &Args) -> Result<Report, String> {
    let manifest = parse_manifest(&args.manifest)?;
    let frames = scan_port_frames(&args.frames)?;
    let mut stats = CacheStats { hits: 0, misses: 0 };

    // Phase 1 — pairing (per mode). Unpaired manifest rows are counted
    // `skipped`, never force-paired.
    let mut pairs_plan: Vec<(&pair::ManifestRow, pair::PortFrame)> = Vec::new();
    let mut skipped = 0u32;
    for row in &manifest {
        match pair(row.tick, &frames, &args.pairing) {
            Some(f) => pairs_plan.push((row, f)),
            None => skipped += 1,
        }
    }
    if pairs_plan.is_empty() {
        return Err(format!(
            "no pairs under pairing {:?} ({} manifest rows, {} port frames) — nothing to report",
            args.pairing,
            manifest.len(),
            frames.len()
        ));
    }

    // Phase 2 — decode each UNIQUE paired port frame once (asof modes can
    // hit the same boundary frame from many manifest ticks).
    let mut port_by_name: std::collections::HashMap<String, (u32, u32, Vec<u8>, Vec<u8>)> =
        std::collections::HashMap::new(); // name -> (w, h, luma LUT, indices)
    for (_, f) in &pairs_plan {
        if port_by_name.contains_key(&f.name) {
            continue;
        }
        let bytes = std::fs::read(&f.path).map_err(|e| format!("read {}: {}", f.path.display(), e))?;
        let img = png::read_indexed(&bytes).map_err(|e| format!("{}: {}", f.path.display(), e))?;
        let lut: Vec<u8> = (0..256)
            .map(|i| luma::luma(img.palette[i].r, img.palette[i].g, img.palette[i].b))
            .collect();
        port_by_name.insert(f.name.clone(), (img.width, img.height, lut, img.pixels));
    }

    // Phase 3 — compare over the crop window (clipped to both images).
    let mut rows_out: Vec<String> = Vec::new();
    let mut sum = 0f64;
    for (row, frame) in &pairs_plan {
        let golden = cache::load_or_build_luma(&row.jpg, &args.cache, &mut stats)?;
        let (pw, ph, lut, indices) = &port_by_name[&frame.name];
        let crop = match args.crop {
            Some(c) => c,
            None => CropRect {
                x0: 0,
                y0: 0,
                x1: *pw,
                y1: *ph,
            },
        };
        let (x0, y0, w, h) = pair::compare_window(&crop, (golden.width, golden.height), (*pw, *ph))
            .ok_or_else(|| {
                format!(
                    "crop {:?} does not overlap golden {}x{} / port {}x{}",
                    crop, golden.width, golden.height, pw, ph
                )
            })?;
        let mut acc = 0u64;
        for dy in 0..h {
            let gy = ((y0 + dy) as usize) * golden.width as usize + x0 as usize;
            let py = (dy as usize) * *pw as usize; // port plane anchors at (0,0)
            let grow = &golden.rows[gy..gy + w as usize];
            let prow = &indices[py..py + w as usize];
            for (g, p) in grow.iter().zip(prow.iter()) {
                acc += (*g as i64 - lut[*p as usize] as i64).unsigned_abs();
            }
        }
        let mae = acc as f64 / (w as f64 * h as f64);
        sum += mae;
        rows_out.push(format!("{} {} {:.4}", row.tick, frame.name, mae));
    }
    let pairs = pairs_plan.len() as u32;
    let mean = sum / pairs as f64;

    if let Some(out) = &args.out {
        let mut text = String::new();
        text.push_str(&format!("pairs {}\n", pairs));
        text.push_str(&format!("mean {:.4}\n", mean));
        text.push_str(&format!("skipped {}\n", skipped));
        for r in &rows_out {
            text.push_str(r);
            text.push('\n');
        }
        std::fs::write(out, text).map_err(|e| format!("write {}: {}", out.display(), e))?;
    }

    eprintln!(
        "goldendiff: pairing={:?} crop={:?} cache hits={} misses={} pairs={} skipped={}",
        args.pairing,
        args.crop.map(|c| (c.x0, c.y0, c.x1, c.y1)),
        stats.hits,
        stats.misses,
        pairs,
        skipped
    );
    Ok(Report {
        pairs,
        skipped,
        mean,
    })
}
