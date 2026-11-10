//! THROWAWAY probe (round 123 v5): bioclass Gus-span command stamps +
//! which body CEL the compositor draws for Susan (slot 5), by sliding-window
//! MAD match against the candidate pose/base/commit cels (design 15).
//! Golden 33e art timeline: 15352 @~1176, 15152 @~1206, base/revert @~1376,
//! base @~1517, 15452 @~1664.
//! Run: cargo test -p hwh-logic --test susan_probe -- --ignored --nocapture

mod common;

use common::repo_root;
use hwh_assets::im08::Im08Image;
use hwh_host::HeadlessHost;
use hwh_logic::dispatch::walk_play_opt;
use hwh_logic::state::EngineState;
use hwh_logic::{CelResolver, EventLog, Timeline};

static ASSETS: std::sync::LazyLock<hwh_assets::Assets> =
    std::sync::LazyLock::new(|| hwh_assets::Assets::open(&repo_root()).expect("assets"));

#[test]
#[ignore = "throwaway probe"]
fn gus_span_op_timeline() {
    let root = repo_root();
    let raw = std::fs::read(root.join("bioclass.hhi")).expect("read bioclass.hhi");
    let play = hwh_hhi::Play::parse(&raw).expect("parse");
    let lut_path = root.join("golden/macos9/sessions/original-bioclass/durations.json");
    let lut_text = std::fs::read_to_string(&lut_path).expect("lut");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        &lut_path.display().to_string(),
    )
    .expect("parse lut");

    // Susan's slot-5 position/design from the cast, same law as the walk.
    let db = hwh_assets::cast::load(&ASSETS);
    let mut pstate = EngineState::new();
    pstate.load_cast(&play, &db);
    let sdesign = *pstate.cast.get(&5).expect("slot 5 design");
    println!("susan slot5 design {sdesign}");

    let host = &mut HeadlessHost::new(hwh_host::Palette::from_realized(ASSETS.realized()));
    let cels = &mut CelResolver::new(&ASSETS);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let probe = [
        1122u16, 1206, 1300, 1366, 1390, 1450, 1516, 1517, 1523, 1550, 1600, 1664, 1680, 1780,
        1800, 1968, 2000, 2063,
    ];
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    walk_play_opt(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &probe,
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Surface { tick, state } => {
                frames.insert(tick, frame.plane().to_vec());
                if (1090..=2100).contains(&tick) {
                    if let Some(a) = state.actors.get(&5) {
                        println!(
                            "tick {tick} susan mood {} facing {} pose {:?} talk {:?} mouth_fam {:?}",
                            a.mood, a.facing, a.pose_commit, a.talk_commit, a.mouth_fam
                        );
                    }
                }
            }
            hwh_logic::WalkProgress::Command { tick, cmd, .. } => {
                println!("cmd tick {} cmd {:?}", tick, cmd);
            }
        },
        Some(lut.clone()),
    )
    .expect("walk");
    for e in events.iter() {
        let s = format!("{e:?}");
        if s.contains("Beat") || s.contains("Speak") || s.contains("StateOp") {
            println!("{e:?}");
        }
    }
    assert!(frames.len() >= probe.len(), "probe ticks surfaced");

    // Candidate body cels: pose law (design 15 pose 0/1/2 x arm) and the
    // commit families 0..4 at the base frame 2, both mirror twins.
    let mut cands: Vec<(String, Im08Image, (i32, i32))> = Vec::new();
    for pose in [0i16, 1, 2] {
        for arm in [false, true] {
            if let Some(r) = cels.actor_cel(sdesign, pose, arm) {
                cands.push((
                    format!("pose{pose}{}", if arm { "/m" } else { "" }),
                    r.image,
                    r.offset,
                ));
            }
        }
    }
    for fam in 0..5i32 {
        for frame in [2u32, 3] {
            for mirror in [false, true] {
                if let Some(r) = cels.actor_commit_cel(sdesign, fam, frame, mirror) {
                    let id = sdesign * 1000 + fam as u32 * 100 + (mirror as u32) * 50 + frame;
                    cands.push((format!("{id}"), r.image, r.offset));
                }
            }
        }
    }
    println!("{} candidate cels decoded", cands.len());
    std::fs::create_dir_all(root.join("target/susan-probe")).expect("out dir");

    for (tick, plane) in &frames {
        let mut results: Vec<(u64, String)> = Vec::new();
        for (name, img, _) in &cands {
            let (mut best, mut bx, mut by) = (u64::MAX, 0i32, 0i32);
            for y0 in (-40i32..=320).step_by(8) {
                for x0 in (180i32..=440).step_by(8) {
                    let s = mad_at(plane, img, x0, y0);
                    if s < best {
                        best = s;
                        bx = x0;
                        by = y0;
                    }
                }
            }
            for y0 in (by - 8).max(0)..=by + 8 {
                for x0 in (bx - 8).max(0)..=bx + 8 {
                    let s = mad_at(plane, img, x0, y0);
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
            "tick {tick}: best {} mad {} (runner-up {} mad {})",
            results[0].1,
            results[0].0,
            results.get(1).map(|r| r.1.as_str()).unwrap_or("-"),
            results.get(1).map(|r| r.0).unwrap_or(0)
        );
        let path =
            root.join("target/susan-probe").join(format!("port-t{tick:05}.png"));
        assert!(
            hwh_assets::png::write_indexed(&path, plane, 640, 455, ASSETS.realized(), None),
            "write {}",
            path.display()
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
