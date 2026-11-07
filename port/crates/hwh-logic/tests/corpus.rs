//! Corpus gates (ticket 007): demo.hhi walks end-to-end headless (69
//! commands, monotonic ticks, final scene 20), the corpus opcode union is
//! fully handled-or-dispositioned, and the op-8/12/14 census is pinned.
//! Plus the first-shot internals (backdrop 380 resolution + Gary row).

mod common;

use hwh_host::HeadlessHost;
use hwh_logic::{walk_play, CelResolver, EventLog, Timeline};

fn load(name: &str) -> (std::path::PathBuf, Vec<u8>) {
    let root = common::repo_root();
    let path = root.join(name);
    let bytes = std::fs::read(&path).unwrap_or_else(|e| panic!("read {}: {}", path.display(), e));
    (root, bytes)
}

#[test]
fn demo_walks_end_to_end_headless() {
    let (root, bytes) = load("demo.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse demo.hhi");
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    // The sequential construction (the reconciliation path): the REAL RF
    // sound clock. `Timeline::new()` measures sounds 0 ticks — the cursor
    // reaches 4830 only through the bound windows' absolute anchors.
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(&root.join("iso_extract")));
    let mut events = EventLog::new();
    let mut cels = CelResolver::new(&assets);
    let mut commands_seen = 0usize;
    let stats = walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[],
        &mut |p, _frame| {
            if let hwh_logic::WalkProgress::Command { index, .. } = p {
                commands_seen = index + 1;
            }
        },
    )
    .expect("demo walk applies without panic");

    assert_eq!(stats.commands, 69, "demo.hhi carries exactly 69 commands");
    assert_eq!(commands_seen, 69);
    assert!(stats.ticks_monotonic, "tick stamps increase monotonically");
    // The readout-1653/000 walk census: her (12, ·) rows are measured now —
    // the resolver-miss log carries NO design-12 rows on the demo walk.
    assert!(
        !cels.misses.iter().any(|(d, _)| *d == 12),
        "Lilly leaves the honest-miss list: {:?}",
        cels.misses
    );
    // The readout-004 walk end: P19's window end via the para-tail op-16
    // (R4', speech completion) — the school trio 3135/3180/3240 reached
    // and passed.
    assert_eq!(stats.last_tick, 4830, "walk ends at P19.end (4830)");
    assert_eq!(stats.scene, 20, "the last op-18 leaves scene 20 (the school)");
    assert_eq!(stats.actors_staged, 2, "scene 20 stages Gary; Matt materializes on his move ops");
    assert!(stats.applied_ticks.windows(2).all(|w| w[1] >= w[0]));
    // The readout-002 arrival law, sequential form (ticket 001): the
    // walk-in's ops stamp at the executor's cursor — the P13 ARRIVAL 3614
    // (the reconciliation row; the golden grid reads 3615, Δ−1 capture
    // grid).
    assert!(
        stats.applied_ticks.contains(&3614),
        "the op-15/op-3 pair stamps at the line arrival 3614: {:?}",
        &stats.applied_ticks[stats.applied_ticks.len().saturating_sub(12)..]
    );
    // R1' evidence: the ONE empty beat para (`<< 7 6 >><< 5 822 >>` at the
    // school cut) is unbound — the report lives on the per-line table now
    // (the notes channel carries only true resolver misses under the
    // clocked walk: every demo sound id resolves in the RF clock).
    let beats = stats.lines.iter().filter(|l| l.kind == "beat").count();
    assert_eq!(beats, 1, "exactly the empty school-cut op-7 is the beat line");
    let para_lines = stats.lines.iter().filter(|l| l.kind.starts_with("para")).count();
    assert_eq!(
        stats.lines.iter().filter(|l| l.kind.starts_with("para") && l.window.is_none()).count(),
        0,
        "every demo para binds its LUT window (the beat is the only window-less line)"
    );
    // Ticket A1: the demo's 19th text line (L0, the narrator's chunk-head
    // text "Gary's parents just left…") is a STAGE DIRECTION — silent
    // instructions (no op-7 → no speech; HHI_FORMAT.md's op-7 law), bound
    // for pacing at [315,885), kind "direction". The speech paras are
    // P2..P19 = 18.
    assert_eq!(para_lines, 18, "the demo's 18 speech paras report (P1 is the direction)");
    assert_eq!(
        stats.lines.iter().filter(|l| l.kind == "direction").count(),
        1,
        "exactly L0 is the stage direction"
    );
    // events: 14 sounds + 19 speaks + 2 titles + 2 word-replaces + 1 move-mode
    // + 2 opaque op-16s? no — op 16 is handled; opaques are 0 in demo
    let sounds = events
        .iter()
        .filter(|e| matches!(e, hwh_logic::TimelineEvent::SoundCue { .. }))
        .count();
    let speaks = events
        .iter()
        .filter(|e| matches!(e, hwh_logic::TimelineEvent::Speak { .. }))
        .count();
    let titles = events
        .iter()
        .filter(|e| matches!(e, hwh_logic::TimelineEvent::TitleCard { .. }))
        .count();
    let replaces = events
        .iter()
        .filter(|e| matches!(e, hwh_logic::TimelineEvent::WordReplace { .. }))
        .count();
    let opaques = events
        .iter()
        .filter(|e| matches!(e, hwh_logic::TimelineEvent::Opaque { .. }))
        .count();
    assert_eq!((sounds, speaks, titles, replaces, opaques), (14, 19, 2, 2, 0));
    // Ticket 001 no-op property: the demo carries no op-1, so the walk
    // must produce ZERO ActionPlay events (the demo surface is
    // bit-identical — any drift is a bug).
    assert!(
        events
            .iter()
            .all(|e| !matches!(e, hwh_logic::TimelineEvent::ActionPlay { .. })),
        "the demo never enters the action law"
    );
}

#[test]
fn first_shot_resolves_through_the_measured_rows() {
    let (root, bytes) = load("demo.hhi");
    let _play = hwh_hhi::Play::parse(&bytes).expect("parse");
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let mut cels = CelResolver::new(&assets);

    // scene 14 → backdrop cel 380 through the placement law
    assert_eq!(hwh_host::scene_backdrop_cel(14), 380);
    assert_eq!(hwh_logic::scene_stem(380), Some("SCENES2"));
    let bg = cels.scene_backdrop(380).expect("SCENES2#380 decodes");
    assert_eq!((bg.width, bg.height), (500, 250));

    // Gary (design 16 — slot 6's ACTR row, pose 3, un-armed) → the
    // frame-verified phone row (readout-002 re-key: the demo's op-18
    // records carry pose in field 5)
    let gary = cels.actor_cel(16, 3, false).expect("variant row: design 16 pose 3");
    assert_eq!((gary.image.width, gary.image.height), (105, 221));
    // pin law: anchor (129,21) − (11,7) = window offset (118,14)
    assert_eq!(gary.offset, (118, 14));
    // → tick-0 stage (57,42) + origin (70,21) + offset = window (245,77)
    assert_eq!(
        (57 + 70 + gary.offset.0, 42 + 21 + gary.offset.1),
        (245, 77),
        "matches the f00002 measured top-left"
    );

    // Matt (design 13 — slot 3's ACTR row, pose 3) resolves the "phone"
    // row (13402, readout 002 §2); the +50 arm (armed=true) → the walk-in's
    // 13152 (the materialization-facing law, readout 002 §2). Lilly
    // (design 12, pose 3) resolves her phone row 12402 — the
    // readout-1653/000 law (POSE 1200-1203 exist; the old "scaled art /
    // honest miss" note is dead) — ids are never invented.
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 3, false), Some(13402));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 13, 0, true), Some(13152));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 16, 0, false), Some(16102));
    assert_eq!(hwh_logic::actor_body_id(&cels.cast, 12, 3, false), Some(12402));
    let matt = cels.actor_cel(13, 3, false).expect("Matt phone row resolves");
    assert_eq!((matt.image.width, matt.image.height), (86, 235));
    let lilly = cels.actor_cel(12, 3, false).expect("Lilly phone row resolves");
    assert_eq!((lilly.image.width, lilly.image.height), (107, 222));
    // the resolver carries NO design-12 honest-miss rows any more
    assert!(!cels.misses.iter().any(|(d, _)| *d == 12), "Lilly's rows are measured");
}

#[test]
fn corpus_opcode_union_is_handled_or_dispositioned() {
    // the union over the 7-fixture corpus: {1,2,3,4,5,7,8,9,12,13,14,15,
    // 16,17,18,19} — each must apply (state/event/opaque), never panic.
    let union: &[(u8, &[i32])] = &[
        (1, &[6, 5]),
        (2, &[6, 3]),
        (3, &[3, 115, 50]),
        (4, &[6, 2]),
        (5, &[1538]),
        (7, &[6]),
        (8, &[19, 1]),
        (9, &[2, 0, 0]),
        (12, &[3, 1]),
        (13, &[1]),
        (14, &[2, 1, 5]),
        (15, &[3, 237, 54, 0]),
        (16, &[6, 0]),
        (17, &[0, 0]), // arg shape opaque at dispatch; retained as event
        (18, &[14, 0]),
        (19, &[3, 2]),
    ];
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = hwh_logic::EngineState::new();
    for (op, args) in union {
        let c = hwh_hhi::Command {
            op: *op,
            args: args.iter().map(|v| v.to_string()).collect(),
            raw: b"<< x >>".to_vec(),
        };
        hwh_logic::apply(&c, 0, &mut state, &mut events, &mut cels, &mut host)
            .unwrap_or_else(|e| panic!("op {} must apply: {}", op, e));
    }
    // ops 8/12/14 land as Opaque events (disposition: retained, unpinned)
    let opaque_ops: Vec<u8> = events
        .iter()
        .filter_map(|e| match e {
            hwh_logic::TimelineEvent::Opaque { op, .. } => Some(*op),
            _ => None,
        })
        .collect();
    assert!(opaque_ops.contains(&8) && opaque_ops.contains(&12) && opaque_ops.contains(&14));
}

#[test]
fn op_8_12_14_census_matches_the_corpus() {
    // scanner-truth counts over the 7 fixtures (demo, bioclass, 005,
    // philned, jjfood, hippie, Brndead) via the hwh-hhi scan law:
    // op 8 ×4 (all `<<  8 … >>` double-space forms in the example plays),
    // op 12 ×88 (philned 60 + jjfood 17 + hippie 4 + Brndead 7) — the
    // TALK-STATE TOGGLE (round 39: reader `1090:1219`, rides speech
    // boundaries; redundant with the pose+50 cel arm); op 14 ×6
    // (philned) — the action-band flag record (`1180`). Pinned below.

    let mut counts: std::collections::BTreeMap<u8, usize> = Default::default();
    for name in [
        "demo.hhi",
        "bioclass.hhi",
        "example hhi/005.hhi",
        "example hhi/philned.hhi",
        "example hhi/jjfood.hhi",
        "example hhi/hippie.hhi",
        "example hhi/Brndead.hhi",
    ] {
        let (_, bytes) = load(name);
        let play = hwh_hhi::Play::parse(&bytes).expect(name);
        for c in play.chunks().flat_map(|ch| ch.commands()) {
            *counts.entry(c.op).or_default() += 1;
        }
    }
    assert_eq!(counts.get(&8), Some(&4), "op 8 corpus census");
    assert_eq!(counts.get(&12), Some(&88), "op 12 corpus census");
    assert_eq!(counts.get(&14), Some(&6), "op 14 corpus census");
    // the union assertion of the ticket
    for op in [1u8, 2, 3, 4, 5, 7, 8, 9, 12, 13, 14, 15, 16, 17, 18, 19] {
        assert!(counts.contains_key(&op), "corpus union missing op {}", op);
    }
    // disposition: the walk treats all three as Opaque passthrough —
    // the demo walk never sees them (demo census has none), the corpus
    // census above pins their instances; nothing is dropped.
    let total: usize = counts.values().sum();
    assert_eq!(total, 916, "the ticket-005 corpus census (916 commands)");
}
