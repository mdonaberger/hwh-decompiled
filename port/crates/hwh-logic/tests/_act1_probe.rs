//! THROWAWAY probe (round 128): act-1 staging fires — every pose/facing
//! transition of every staged slot, ticks 0..790.
//! Run: cargo test -p hwh-logic --test _act1_probe -- --ignored --nocapture

mod common;

use common::repo_root;
use hwh_host::HeadlessHost;
use hwh_logic::dispatch::walk_play_opt;
use hwh_logic::{CelResolver, EventLog, Timeline};

static ASSETS: std::sync::LazyLock<hwh_assets::Assets> =
    std::sync::LazyLock::new(|| hwh_assets::Assets::open(&repo_root()).expect("assets"));

#[test]
#[ignore = "throwaway probe"]
fn act1_probe() {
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

    let host = &mut HeadlessHost::new(hwh_host::Palette::from_realized(ASSETS.realized()));
    let cels = &mut CelResolver::new(&ASSETS);
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let probe: Vec<u16> = (0..=790).collect();
    type LastMap = std::collections::BTreeMap<i16, (i16, i16, Option<(i32, u32)>)>;
    let mut last: LastMap = Default::default();
    walk_play_opt(
        &play,
        cels,
        host,
        &mut timeline,
        &mut events,
        &probe,
        &mut |p, _frame| match p {
            hwh_logic::WalkProgress::Surface { tick, state } => {
                for a in state.actors.values() {
                    if a.design == 0 {
                        continue;
                    }
                    let cur = (a.pose, a.facing, a.pose_commit);
                    if last.get(&a.slot).copied() == Some(cur) {
                        continue;
                    }
                    println!(
                        "tick {tick} slot {} design {} pose {} facing {} commit {:?}",
                        a.slot, a.design, a.pose, a.facing, a.pose_commit
                    );
                    last.insert(a.slot, cur);
                }
            }
            hwh_logic::WalkProgress::Command { tick, cmd, .. } => {
                println!("cmd {tick} {cmd:?}");
            }
        },
        Some(lut),
    )
    .expect("walk");
}
