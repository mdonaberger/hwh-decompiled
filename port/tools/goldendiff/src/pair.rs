//! Pairing + crop geometry for the goldendiff comparison.
//!
//! Pairing (ticket 010 §1, CEO dispatch amendment §3): manifest rows are
//! `jpg_path<TAB>tick`; each row is paired with a port frame from
//! `hwh-play --frames DIR` (files `shotNN_tickTTTTT.png`, tick embedded).
//! Two modes:
//!   * `same` (ticket spec, default) — only a port frame whose boundary
//!     tick equals the manifest tick pairs. Under the v0 timeline
//!     (PARA_STEP=197 uniform → 242-step boundaries) this legitimately
//!     matches few manifest ticks; misses are counted `skipped`, never
//!     force-paired, never debugged away (CEO: not a pairing bug).
//!   * `asof` (frozen-baseline semantics) — the most recent port frame
//!     at-or-before the manifest tick (ties → highest shot index), which
//!     is what golden/baselines/demo.perframe.txt rows encode (e.g. its
//!     row `450 000447.png` pairs the tick-450 capture with the frame the
//!     recomp engine had at that moment, not a frame stamped 450).

use std::path::{Path, PathBuf};

#[derive(Debug, Clone)]
pub struct ManifestRow {
    pub tick: u32,
    pub jpg: PathBuf, // resolved against the manifest's parent dir
}

pub fn parse_manifest(path: &Path) -> Result<Vec<ManifestRow>, String> {
    let text = std::fs::read_to_string(path)
        .map_err(|e| format!("read {}: {}", path.display(), e))?;
    let base = path
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .map(Path::to_path_buf)
        .unwrap_or_else(|| PathBuf::from("."));
    let mut rows = Vec::new();
    for (i, line) in text.lines().enumerate() {
        if i == 0 && line.starts_with("jpg_path") {
            continue; // header
        }
        if line.trim().is_empty() {
            continue;
        }
        let mut it = line.split('\t');
        let jpg = it
            .next()
            .ok_or_else(|| format!("{}:{}: missing jpg_path", path.display(), i + 1))?
            .trim();
        let tick_s = it
            .next()
            .ok_or_else(|| format!("{}:{}: missing tick", path.display(), i + 1))?
            .trim();
        let tick = tick_s.parse::<u32>().map_err(|e| {
            format!(
                "{}:{}: bad tick {:?}: {}",
                path.display(),
                i + 1,
                tick_s,
                e
            )
        })?;
        rows.push(ManifestRow {
            tick,
            jpg: base.join(jpg),
        });
    }
    if rows.is_empty() {
        return Err(format!("{}: no manifest rows", path.display()));
    }
    Ok(rows)
}

#[derive(Debug, Clone)]
pub struct PortFrame {
    pub tick: u32,
    pub idx: u32, // shotNN — order within the walk
    pub path: PathBuf,
    pub name: String,
}

/// One port frame name -> (tick, idx). Two layouts:
///   * `shotNN_tickTTTTT.png` — `--frames` shot-boundary snapshots
///   * `fTTTTT.png` — `--video` frames (1 tick = 1 frame, the 30-tps law;
///     idx 0). The VM-capture manifests (2 fps, 15-tick stride) need these
///     — shot frames alone are far too sparse to asof-pair them
///     (PARITY-SESSIONS measurement lane).
pub fn parse_frame_name(name: &str) -> Result<(u32, u32), String> {
    if let Some(rest) = name.strip_prefix("shot") {
        let us = rest.find("_tick").ok_or(format!("bad frame name: {}", name))?;
        let idx: u32 = rest[..us]
            .parse()
            .map_err(|_| format!("bad shot index in {}", name))?;
        let tick_s = rest[us + 5..]
            .strip_suffix(".png")
            .ok_or(format!("bad frame extension: {}", name))?;
        let tick: u32 = tick_s
            .parse()
            .map_err(|_| format!("bad tick in {}", name))?;
        return Ok((tick, idx));
    }
    let tick_s = name
        .strip_prefix('f')
        .and_then(|r| r.strip_suffix(".png"))
        .filter(|t| !t.is_empty() && t.chars().all(|c| c.is_ascii_digit()))
        .ok_or(format!(
            "unexpected file in frames dir (want shotNN_tickTTTTT.png or fTTTTT.png): {}",
            name
        ))?;
    let tick: u32 = tick_s
        .parse()
        .map_err(|_| format!("bad tick in {}", name))?;
    Ok((tick, 0))
}

/// Scan a `hwh-play --frames`/`--video` directory; sorted by (tick, idx).
pub fn scan_port_frames(dir: &Path) -> Result<Vec<PortFrame>, String> {
    let mut frames = Vec::new();
    let entries = std::fs::read_dir(dir).map_err(|e| format!("frames dir {}: {}", dir.display(), e))?;
    for e in entries {
        let e = e.map_err(|er| format!("frames dir {}: {}", dir.display(), er))?;
        let name = e.file_name().to_string_lossy().to_string();
        let (tick, idx) = parse_frame_name(&name)?;
        frames.push(PortFrame {
            tick,
            idx,
            path: e.path(),
            name,
        });
    }
    if frames.is_empty() {
        return Err(format!(
            "frames dir {} has no shotNN_tickTTTTT.png / fTTTTT.png",
            dir.display()
        ));
    }
    frames.sort_by_key(|f| (f.tick, f.idx));
    Ok(frames)
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Pairing {
    Same,
    AsOf,
}

pub fn parse_pairing(s: &str) -> Result<Pairing, String> {
    match s {
        "same" => Ok(Pairing::Same),
        "asof" => Ok(Pairing::AsOf),
        other => Err(format!(
            "--pairing {:?} unknown (want same|asof)",
            other
        )),
    }
}

/// The port frame paired with a manifest tick, per mode; `None` = skipped.
pub fn pair(manifest_tick: u32, frames: &[PortFrame], mode: &Pairing) -> Option<PortFrame> {
    match mode {
        Pairing::Same => frames
            .iter()
            .filter(|f| f.tick == manifest_tick)
            .max_by_key(|f| f.idx) // duplicate-tick snapshots: latest state wins
            .cloned(),
        Pairing::AsOf => {
            // Eligibility first: the walk has not reached ticks beyond the
            // port's final boundary — there is no port state as-of such a
            // tick, so the row is skipped (never compared against a stale
            // frame from the end of the walk).
            let last = frames.last()?;
            if manifest_tick > last.tick {
                return None;
            }
            frames
                .iter()
                .filter(|f| f.tick <= manifest_tick)
                .max_by_key(|f| (f.tick, f.idx))
                .cloned()
        }
    }
}

/// A crop window `x0,y0,x1,y1` with x1/y1 EXCLUSIVE (the frozen-baseline
/// convention: demo 316,84,957,539 = 641x455, mapped onto the 640x455
/// plane by clipping to each image — readout 007 §frame-measurement).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CropRect {
    pub x0: u32,
    pub y0: u32,
    pub x1: u32,
    pub y1: u32,
}

pub fn parse_crop(s: &str) -> Result<CropRect, String> {
    let parts: Vec<&str> = s.split(',').collect();
    if parts.len() != 4 {
        return Err(format!(
            "--crop-golden {:?} want x0,y0,x1,y1 (4 comma-separated ints)",
            s
        ));
    }
    let n: Vec<u32> = parts
        .iter()
        .map(|p| {
            p.trim()
                .parse()
                .map_err(|e| format!("--crop-golden {:?}: {}", s, e))
        })
        .collect::<Result<_, _>>()?;
    let c = CropRect {
        x0: n[0],
        y0: n[1],
        x1: n[2],
        y1: n[3],
    };
    if c.x1 <= c.x0 || c.y1 <= c.y0 {
        return Err(format!(
            "--crop-golden {}: x1/y1 must exceed x0/y0 (got {}x{})",
            s,
            c.x0.abs_diff(c.x1),
            c.y0.abs_diff(c.y1)
        ));
    }
    Ok(c)
}

/// Comparison window: the crop rect is in GOLDEN coordinates; the port
/// plane is that content offset by (x0,y0) — golden pixel (x0+dx, y0+dy)
/// compares against port pixel (dx, dy), which is how the frozen 641x455
/// crop maps onto the 640x455 plane (readout 007 §frame-measurement).
/// Returns (golden x0, golden y0, width, height), the rect clipped to the
/// golden image and the plane; None when nothing overlaps.
pub fn compare_window(c: &CropRect, golden: (u32, u32), port: (u32, u32)) -> Option<(u32, u32, u32, u32)> {
    let g_w = c.x1.min(golden.0).saturating_sub(c.x0);
    let g_h = c.y1.min(golden.1).saturating_sub(c.y0);
    let w = g_w.min(port.0);
    let h = g_h.min(port.1);
    if w == 0 || h == 0 {
        return None;
    }
    Some((c.x0, c.y0, w, h))
}

#[cfg(test)]
mod tests {
    use super::*;

    fn frame(tick: u32, idx: u32) -> PortFrame {
        PortFrame {
            tick,
            idx,
            path: PathBuf::from(format!("shot{:02}_tick{:05}.png", idx, tick)),
            name: format!("shot{:02}_tick{:05}.png", idx, tick),
        }
    }

    #[test]
    fn pairing_same_needs_exact_tick() {
        let frames = vec![frame(0, 0), frame(0, 1), frame(242, 2), frame(484, 3)];
        assert_eq!(
            pair(0, &frames, &Pairing::Same).unwrap().idx,
            1,
            "duplicate tick: highest idx wins"
        );
        assert!(pair(243, &frames, &Pairing::Same).is_none());
        assert_eq!(pair(242, &frames, &Pairing::Same).unwrap().idx, 2);
    }

    #[test]
    fn frame_names_shot_and_video_layouts() {
        // --frames shot snapshots keep (tick, idx)
        assert_eq!(parse_frame_name("shot07_tick01234.png").unwrap(), (1234, 7));
        // --video per-tick frames: tick-only, idx 0 (the VM-capture lane)
        assert_eq!(parse_frame_name("f00000.png").unwrap(), (0, 0));
        assert_eq!(parse_frame_name("f01688.png").unwrap(), (1688, 0));
        // rejects non-frame names and non-numeric ticks
        assert!(parse_frame_name("frame.png").is_err());
        assert!(parse_frame_name("f00x00.png").is_err());
        assert!(parse_frame_name("f.png").is_err());
        assert!(parse_frame_name("shot07_tick.png").is_err());
    }

    #[test]
    fn pairing_asof_takes_latest_at_or_before() {
        let frames = vec![frame(0, 0), frame(0, 1), frame(242, 2), frame(484, 3)];
        assert_eq!(pair(0, &frames, &Pairing::AsOf).unwrap().idx, 1);
        assert_eq!(pair(241, &frames, &Pairing::AsOf).unwrap().idx, 1);
        assert_eq!(pair(300, &frames, &Pairing::AsOf).unwrap().idx, 2);
        assert_eq!(pair(484, &frames, &Pairing::AsOf).unwrap().idx, 3);
        // beyond the port's final boundary tick: no port state exists there
        assert!(pair(485, &frames, &Pairing::AsOf).is_none());
        assert!(pair(99999, &frames, &Pairing::AsOf).is_none());
        assert!(pair(99999, &[], &Pairing::AsOf).is_none());
    }

    #[test]
    fn crop_parse_and_compare_window() {
        let c = parse_crop("316,84,957,539").unwrap();
        assert_eq!(c, CropRect { x0: 316, y0: 84, x1: 957, y1: 539 });
        // golden 1280x768: full 641x455 crop, plane side clips to 640x455
        assert_eq!(compare_window(&c, (1280, 768), (640, 455)), Some((316, 84, 640, 455)));
        // a 640x455 "golden": rect clips at the golden edge too
        assert_eq!(compare_window(&c, (640, 455), (640, 455)), Some((316, 84, 324, 371)));
        assert_eq!(parse_crop("316,84,957").unwrap_err(), "--crop-golden \"316,84,957\" want x0,y0,x1,y1 (4 comma-separated ints)");
        assert!(parse_crop("10,10,5,5").is_err());
        assert_eq!(compare_window(&parse_crop("2000,2000,2100,2100").unwrap(), (1280, 768), (640, 455)), None);
    }
}
