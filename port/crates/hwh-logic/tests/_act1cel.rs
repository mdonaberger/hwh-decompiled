//! THROWAWAY probe (round 128): which design-15 cel does the GOLDEN act-1
//! wide shot draw for Susan? MAD-match candidate pose/commit cels against
//! exported golden RGB frames (nearest-palette-index plane).
//! Run: cargo test -p hwh-logic --test _act1cel -- --ignored --nocapture

mod common;

use common::repo_root;
use hwh_assets::im08::Im08Image;
use hwh_logic::CelResolver;

static ASSETS: std::sync::LazyLock<hwh_assets::Assets> =
    std::sync::LazyLock::new(|| hwh_assets::Assets::open(&repo_root()).expect("assets"));

#[test]
#[ignore = "throwaway probe"]
fn act1_golden_cel() {
    let root = repo_root();
    let raw = std::fs::read(root.join("bioclass.hhi")).expect("read bioclass.hhi");
    let play = hwh_hhi::Play::parse(&raw).expect("parse");
    let db = hwh_assets::cast::load(&ASSETS);
    let mut pstate = hwh_logic::state::EngineState::new();
    pstate.load_cast(&play, &db);
    let sdesign = *pstate.cast.get(&5).expect("slot 5 design");
    println!("susan slot5 design {sdesign}");

    let cels = &mut CelResolver::new(&ASSETS);
    let pal: &[hwh_assets::palette::Rgb; 256] = ASSETS.realized();
    // palette as RGB triples
    let pal_rgb: Vec<[u8; 3]> =
        pal.iter().map(|c| [c.r, c.g, c.b]).collect();

    let mut cands: Vec<(String, Im08Image)> = Vec::new();
    for pose in [0i16, 1, 2] {
        for arm in [false, true] {
            if let Some(r) = cels.actor_cel(sdesign, pose, arm) {
                cands.push((format!("pose{pose}{}", if arm { "/m" } else { "" }), r.image));
            }
        }
    }
    for fam in 0..8i32 {
        for frame in [0u32, 1, 2, 3] {
            for mirror in [false, true] {
                if let Some(r) = cels.actor_commit_cel(sdesign, fam, frame, mirror) {
                    let id = sdesign * 1000 + fam as u32 * 100 + (mirror as u32) * 50 + frame;
                    cands.push((format!("{id}"), r.image));
                }
            }
        }
    }
    println!("{} candidate cels decoded", cands.len());

    let mut files: Vec<String> = std::fs::read_dir("/tmp/goldrgb")
        .expect("goldrgb")
        .flatten()
        .map(|e| e.path().display().to_string())
        .collect();
    files.sort();
    for f in files {
        let bytes = std::fs::read(&f).expect("rgb");
        let mut plane = vec![0u8; 640 * 455];
        for py in 0..455i32 {
            for px in 0..640i32 {
                let o = ((py * 640 + px) as usize) * 3;
                let (r, g, b) = (bytes[o], bytes[o + 1], bytes[o + 2]);
                let mut best = usize::MAX;
                let mut bd = u64::MAX;
                for (i, p) in pal_rgb.iter().enumerate() {
                    let d = (i32::from(p[0]) - i32::from(r)).unsigned_abs() as u64
                        + (i32::from(p[1]) - i32::from(g)).unsigned_abs() as u64
                        + (i32::from(p[2]) - i32::from(b)).unsigned_abs() as u64;
                    if d < bd {
                        bd = d;
                        best = i;
                    }
                }
                plane[(py * 640 + px) as usize] = best as u8;
            }
        }
        let mut results: Vec<(u64, String)> = Vec::new();
        for (name, img) in &cands {
            let (mut best, mut bx, mut by) = (u64::MAX, 0i32, 0i32);
            for y0 in (-40i32..=320).step_by(10) {
                for x0 in (180i32..=440).step_by(10) {
                    let s = mad_at(&plane, img, x0, y0);
                    if s < best {
                        best = s;
                        bx = x0;
                        by = y0;
                    }
                }
            }
            for y0 in (by - 10).max(0)..=by + 10 {
                for x0 in (bx - 10).max(0)..=bx + 10 {
                    let s = mad_at(&plane, img, x0, y0);
                    if s < best {
                        best = s;
                    }
                }
            }
            if best != u64::MAX {
                results.push((best, name.clone()));
            }
        }
        results.sort();
        println!(
            "{}: best {} mad {} (2nd {} mad {})",
            f.rsplit('/').next().unwrap(),
            results[0].1,
            results[0].0,
            results.get(1).map(|r| r.1.as_str()).unwrap_or("-"),
            results.get(1).map(|r| r.0).unwrap_or(0)
        );
    }
}

fn mad_at(plane: &[u8], img: &Im08Image, x0: i32, y0: i32) -> u64 {
    let mut sum = 0u64;
    let mut n = 0u64;
    for cy in (0..img.height as i32).step_by(2) {
        let py = y0 + cy;
        if !(0..455).contains(&py) {
            continue;
        }
        for cx in (0..img.width as i32).step_by(2) {
            let px = x0 + cx;
            if !(0..640).contains(&px) {
                continue;
            }
            let v = img.pixels[(cy * img.width as i32 + cx) as usize];
            if v == 255 {
                continue;
            }
            let f = plane[(py * 640 + px) as usize];
            sum += (i64::from(f) - i64::from(v)).unsigned_abs();
            n += 1;
        }
    }
    if n < 800 {
        return u64::MAX;
    }
    sum / n
}
