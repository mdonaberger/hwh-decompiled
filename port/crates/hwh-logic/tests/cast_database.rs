//! Cast-database gates (scout-cast §1-§5, wave 2 — the ACTR/POSE/EXPR RF
//! system): the RF-driven design law resolves the demo cast byte-neutrally
//! (Char rows 1..12 = ACTR 11..22 verbatim) and gains ALL FOUR staged
//! bioclass actors (Gus 11, Susan 15, Gary 16, Stella 20 — identity
//! fallbacks: poseGroup edit → (body,voice,costume), costume/name edits →
//! name; the renamed Mr. Sternwell honestly misses and never stages). The
//! Gus-vanish law: a held STANCE draws between action bursts (the
//! END/RESTORE expiry falls back to the stance cel, not to nothing), and
//! the mouth gate fires on speak windows for any resolved design.

mod common;

use common::{cmd, repo_root};
use hwh_host::HeadlessHost;
use hwh_logic::{apply, walk_play, CelResolver, EngineState, EventLog, Timeline};
use hwh_logic::WALK_MAT_FACING;

fn load_play(name: &str) -> hwh_hhi::Play {
    let bytes = std::fs::read(repo_root().join(name))
        .unwrap_or_else(|e| panic!("read {}: {}", name, e));
    hwh_hhi::Play::parse(&bytes).unwrap_or_else(|e| panic!("parse {}: {:?}", name, e))
}

/// The process-wide asset store (the sibling rigs' LazyLock shape —
/// HWH_ROOT/repo default + Assets::open, handing out borrows to the
/// resolver in the same test scope).
static ASSETS: std::sync::LazyLock<hwh_assets::Assets> =
    std::sync::LazyLock::new(|| hwh_assets::Assets::open(&repo_root()).expect("assets"));

fn rig() -> (HeadlessHost, CelResolver<'static>) {
    let assets: &'static hwh_assets::Assets = &ASSETS;
    let host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let cels = CelResolver::new(assets);
    (host, cels)
}

/// The window rect of a staged actor's body cel: `stage_to_window(x, y) +
/// anchor − pin` (law 3).
fn body_rect(
    cels: &mut CelResolver,
    design: u32,
    pose: i16,
    arm: bool,
    x: i16,
    y: i16,
) -> (i32, i32, u32, u32) {
    let cel = cels
        .actor_cel(design, pose, arm)
        .unwrap_or_else(|| panic!("body cel for design {} pose {} missing", design, pose));
    let (wx, wy) = hwh_host::stage_to_window(x as i32, y as i32);
    let (ox, oy) = cel.offset;
    (wx + ox, wy + oy, cel.image.width, cel.image.height)
}

fn rect_diff(a: &[u8], b: &[u8], rect: (i32, i32, u32, u32)) -> usize {
    let (x0, y0, w, h) = rect;
    let mut n = 0usize;
    for y in y0..y0 + h as i32 {
        for x in x0..x0 + w as i32 {
            if x < 0 || y < 0 || x >= 640 || y >= 455 {
                continue;
            }
            let i = y as usize * 640 + x as usize;
            if (a[i] as i32 - b[i] as i32).abs() > 40 {
                n += 1;
            }
        }
    }
    n
}

// ---------------------------------------------------------------------------
// The design law (scout-cast §1/§5).
// ---------------------------------------------------------------------------

/// THE DEMO BYTE-NEUTRAL GATE: every demo Char slot resolves to exactly
/// its ACTR 11..22 row (the old demo law design = 10 + slot was this
/// table's accident), so the demo renders identically through the generic
/// law. The narrator slot 0 (26, 2, 6, 0) is the honest miss.
#[test]
fn the_design_law_resolves_the_demo_cast_11_to_22() {
    let (_host, cels) = rig();
    let play = load_play("demo.hhi");
    let (cast, misses) = hwh_logic::resolve_cast(&play, &cels.cast);
    for slot in 1..=12i16 {
        assert_eq!(
            cast.get(&slot),
            Some(&(slot as u32 + 10)),
            "demo slot {} resolves design {}",
            slot,
            slot + 10
        );
    }
    assert!(
        misses.iter().any(|m| m.contains("slot 0")),
        "the narrator row (26,2,6,0) honestly misses: {:?}",
        misses
    );
    assert_eq!(misses.len(), 1, "no other demo slot misses: {:?}", misses);
}

/// THE BIOCLASS GAIN: the edited cast resolves through the cascade —
/// poseGroup edits fall to (body, voice, costume), costume/voice edits to
/// (body, voice), deeper edits to the name, and the renamed Mr. Sternwell
/// (26, 24, 11, 0 — no ACTR row) honestly misses (he never stages).
#[test]
fn the_design_law_resolves_the_bioclass_cast() {
    let (_host, cels) = rig();
    let play = load_play("bioclass.hhi");
    let (cast, misses) = hwh_logic::resolve_cast(&play, &cels.cast);
    let want: [(i16, u32, &str); 11] = [
        (1, 11, "Gus: poseGroup edited 7→4 → (11,8,9) hits ACTR 11"),
        (2, 12, "Lilly: body 21 edited → name"),
        (3, 13, "Matt: verbatim exact tuple"),
        (4, 14, "Jenny: poseGroup edited → (9,23,3)"),
        (5, 15, "Susan: (9,14,·,8) → name"),
        (6, 16, "Gary: (23,21,·,7) → name"),
        (7, 17, "Ruth: poseGroup edited → (1,10,0)"),
        (8, 18, "Glenn: poseGroup edited → (14,17,3)"),
        (9, 19, "Baby: verbatim exact tuple"),
        (10, 20, "Stella: (18,22,·,0) → name"),
        (11, 21, "Anna: voice edited → name"),
    ];
    for (slot, design, why) in want {
        assert_eq!(cast.get(&slot), Some(&design), "bioclass {}", why);
    }
    assert!(
        misses.iter().any(|m| m.contains("slot 12")),
        "the renamed Mr. Sternwell honestly misses: {:?}",
        misses
    );
    assert_eq!(misses.len(), 1, "no other bioclass slot misses: {:?}", misses);
}

// ---------------------------------------------------------------------------
// The staged walk: all four actors resolve, zero resolver misses.
// ---------------------------------------------------------------------------

/// The bioclass walk (72 commands, the readout-005 reference walk): zero
/// resolver misses for the staged cast — the former (5,0)/(10,0)/(1,1)
/// refusal rows are gone because the RF POSE table carries every design.
#[test]
fn bioclass_walk_resolves_the_whole_staged_cast() {
    let play = load_play("bioclass.hhi");
    let (mut host, mut cels) = rig();
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(
        &repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    let stats = walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[],
        &mut |_, _| {},
    )
    .expect("bioclass walk");
    // Zero honest misses: every (design, pose) the walk queried decoded.
    assert!(
        cels.misses.is_empty(),
        "zero resolver misses for the staged cast: {:?}",
        cels.misses
    );
    // The cast gap is exactly the renamed Sternwell (the bioclass
    // narrator's (1,1,6,0) falls through the body-as-design convention —
    // design 1 — and never stages, so it draws nothing either way).
    assert_eq!(stats.cast_misses.len(), 1, "{:?}", stats.cast_misses);
    assert!(stats.ticks_monotonic);
    // The staged slots carry their ACTR designs at the walk's end state
    // (re-checked through a fresh direct-apply rig for full state access).
    let (mut host2, mut cels2) = rig();
    let mut events2 = EventLog::new();
    let mut state = EngineState::new();
    state.load_cast(&play, &cels2.cast);
    state.restage(&hwh_host::shot_of(&cmd(
        18,
        &[36, 3, 10, 50, 8, 1, 0, 1, 6, -102, 43, 2, 0, 10, 5, 326, 30, 1, 0, 7],
    )).unwrap());
    assert_eq!(state.actors[&10].design, 20, "Stella stages design 20");
    assert_eq!(state.actors[&5].design, 15, "Susan stages design 15");
    assert_eq!(state.actors[&6].design, 16, "Gary stages design 16");
    // THE WALK-IN (the real op-15/op-3 pair at the line arrival 3015):
    // Gus materializes with design 11 and the walk-marker arm.
    apply(&cmd(15, &[1, -88, 50, 1]), 3015, &mut state, &mut events2, &mut cels2, &mut host2)
        .expect("op 15");
    apply(&cmd(3, &[1, 51, 36]), 3015, &mut state, &mut events2, &mut cels2, &mut host2)
        .expect("op 3");
    assert_eq!(state.actors[&1].design, 11, "Gus stages design 11");
    assert_eq!(state.actors[&1].mat_facing, WALK_MAT_FACING);
    assert!(state.actors[&1].armed());
    // His stance (pose 1 → X2, armed) resolves the 11252 cel — the exact
    // cel the END/RESTORE law restores after ACTN 1108 runs out.
    assert_eq!(
        hwh_logic::actor_body_id(&cels2.cast, 11, 1, true),
        Some(11252),
        "Gus's held stance = the armed X2 body"
    );
    assert!(cels2.actor_cel(11, 1, true).is_some(), "11252 decodes");
}

/// THE GUS-VANISH LAW (scout-cast §4): after ACTN 1108 expires (the
/// plain walk's cursor is compressed — the walk-in fires at its own
/// arrival `A`, derived from a pass-1 walk) the restored STANCE draws —
/// Gus stands at (51,36) through the post-burst window where the old port
/// dropped him (the stance query missed and the recompose skipped the
/// actor). His body rect carries ink after the entrance and NONE before
/// it.
#[test]
fn the_restored_stance_persists_between_action_bursts() {
    let play = load_play("bioclass.hhi");
    // Pass 1: derive the walk-in arrival `A` (the plain walk's pacing —
    // unbound paras are zero-time, so the cursor compresses to ~626).
    let arrival = {
        let (mut host, mut cels) = rig();
        let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(
            &repo_root().join("iso_extract"),
        ));
        let mut events = EventLog::new();
        walk_play(&play, &mut cels, &mut host, &mut timeline, &mut events, &[], &mut |_, _| {})
            .expect("pass-1 walk");
        events
            .iter()
            .find_map(|e| match e {
                hwh_logic::TimelineEvent::WalkStart { tick, slot: 1, .. } => Some(*tick),
                _ => None,
            })
            .expect("Gus's walk-in")
    };
    let (mut host, mut cels) = rig();
    let mut timeline = Timeline::with_clock(hwh_assets::SoundClock::open(
        &repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    // Pre-entrance anchor + the persistence window across the END law's
    // expiry (the burst = ACTN 1108's 156 ticks; the probes straddle it).
    let surface: Vec<u16> = [
        arrival.wrapping_sub(100),
        arrival,
        arrival + 60,
        arrival + 170,
        arrival + 250,
        arrival + 400,
    ]
    .to_vec();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    walk_play(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Surface { tick } => {
                frames.insert(tick, frame.plane().to_vec());
            }
            hwh_logic::WalkProgress::Command { tick, .. } => {
                frames.insert(tick, frame.plane().to_vec());
            }
        },
    )
    .expect("bioclass walk");
    for t in &surface {
        assert!(frames.contains_key(t), "surface frame at {t} missing");
    }
    // Gus's stance rect: (51,36) + the armed X2 body anchor (law 3).
    let rect = body_rect(&mut cels, 11, 1, true, 51, 36);
    let pre = &frames[&arrival.wrapping_sub(100)];
    for t in [arrival, arrival + 60, arrival + 170, arrival + 250, arrival + 400] {
        let n = rect_diff(pre, &frames[&t], rect);
        assert!(
            n >= 200,
            "Gus stands at tick {t} (A+{}): {} ink px in his stance rect (the vanish law)",
            t.wrapping_sub(arrival),
            n
        );
    }
    // NOTE: no cross-tick stability assert here — the plain walk compresses
    // the whole play into ~[391, 626], so OTHER actors' lawful motion
    // (Susan's walk to her seat, Stella's mood/eye flips) crosses Gus's
    // rect inside the probe window. The presence probes above ARE the
    // vanish law: the old port drew 0 px in this rect at every post-burst
    // tick.
}
/// THE MOUTH GATE (scout-cast §4): the speech overlay draws on a real
/// speak window for a non-demo design. Gus (1 → design 11) — a synthetic
/// play carrying his REAL Char row (the RF identity) and one op-7 line
/// (action-free, so the window is never suppressed) walks the full law:
/// LUT bind → op-7 arm (uniform window) → the mouth box inks INSIDE the
/// window → the window-end reset leaves the body's own closed mouth.
/// (The bioclass plain walk compresses all lines into three cursor
/// clusters where consecutive op-7s overwrite each other's arms at the
/// same tick, and Stella's design-20 mouth band ships BLANK ART —
/// Im08 20130..20144 decode fully transparent — so the visual gate rides
/// Gus's real band art; the gate itself is design-generic.)
#[test]
fn mouths_fire_on_speak_windows_for_resolved_designs() {
    // Gus's REAL demo/bioclass Char row (slot 1, tuple (11, 8, 7, 9) →
    // ACTR 11 through the exact-tuple law).
    let text = "I'm not sure I like the sound of that.";
    let mut bytes = Vec::new();
    bytes.extend_from_slice(b"Header: 1 2 3 4 5 6 7 8 9 \r\n");
    bytes.extend_from_slice(b"Char: 1 1 Gus\\0 1 11 8 7 0 9\r\n");
    bytes.extend_from_slice(b"Chunk: 0 << 18 36 1 1 100 40 1 0 1 >><< 7 1 >>");
    bytes.extend_from_slice(text.as_bytes());
    bytes.extend_from_slice(b"<< 5 158 >>");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse");
    // The oracle binds her para by text identity to a window inside the
    // walk's lifetime.
    let key = hwh_logic::dispatch::para_voice_stream(&play)
        .iter()
        .find(|(_, _, dir)| !*dir)
        .map(|(key, _, _)| key.clone())
        .expect("the spoken para key");
    let lut = hwh_logic::paras::RuntimeWindows {
        segs: vec![(0, 100, 400, key)],
        provenance: "test: one-row hand-built oracle (Stella's line)".to_string(),
        injected: Vec::new(),
        errata: Vec::new(),
        open: Vec::new(),
    };
    let (mut host, mut cels) = rig();
    let mut timeline = Timeline::new();
    let mut events = EventLog::new();
    let surface: Vec<u16> = [120u16, 200, 320, 410, 450].to_vec();
    let mut frames: std::collections::BTreeMap<u16, Vec<u8>> = Default::default();
    let stats = hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| match p {
            hwh_logic::WalkProgress::Surface { tick } => {
                frames.insert(tick, frame.plane().to_vec());
            }
            hwh_logic::WalkProgress::Command { tick, .. } => {
                frames.insert(tick, frame.plane().to_vec());
            }
        },
        Some(lut),
    )
    .expect("stella lut walk");
    for t in &surface {
        assert!(frames.contains_key(t), "surface frame at {t} missing");
    }
    // The para bound the hand-built window (the mouth arm rode it).
    let line = stats
        .lines
        .iter()
        .find(|l| l.window == Some((100, 400)))
        .expect("Stella's line bound the oracle window");
    assert_eq!(line.kind, "para", "a plain LUT bind (not injected/floored)");
    assert_eq!(
        cels.misses,
        Vec::<(u32, i16)>::new(),
        "zero resolver misses (Gus's design 11 stance + mouth all decode)"
    );
    // The mouth box: the unarmed stance base 11100 + set(EXPR 11|1 w2 =
    // 1)×5 + 30 + si 2 = 11137 (18×16, real band art), at its own RF
    // anchor over the body 11102 at (100,40).
    let (bx, by, _, _) = body_rect(&mut cels, 11, 0, false, 100, 40);
    let body = cels.actor_cel(11, 0, false).expect("the stance body");
    let mouth = cels
        .actor_mouth_cel(11, 0, false, 1, 2)
        .expect("the Gus mouth cel decodes (band-30 set 1)");
    let (mox, moy) = mouth.offset;
    // OPEN inside the window: the viseme cel's OWN OPAQUE ART lands
    // pixel-exact at its law dest (index equality through the compose);
    // the reset at the window end leaves the body's own closed mouth
    // (the same positions stop carrying the cel's indexes).
    // (scout-h-face-gov §6.4) the uniform fallback keys on the arm's own
    // text: 9 words → 33-tick slots — 120 sits on slot 0 (OPEN), 200 on
    // slot 3 (law-CLOSED). The OPEN probe moves with the law.
    let open_frame = &frames[&120];
    let closed_frame = &frames[&410];
    let (mdx, mdy) = (bx + mox - body.offset.0, by + moy - body.offset.1);
    let cel = &mouth.image;
    let mut opaque = 0usize;
    let mut landed = 0usize;
    let mut gone = 0usize;
    for cy in 0..cel.height as i32 {
        for cx in 0..cel.width as i32 {
            let p = cel.pixels[(cy as usize) * cel.width as usize + cx as usize];
            if p == 255 {
                continue;
            }
            opaque += 1;
            let x = mdx + cx;
            let y = mdy + cy;
            if x < 0 || y < 0 || x >= 640 || y >= 455 {
                continue;
            }
            let i = y as usize * 640 + x as usize;
            if open_frame[i] == p {
                landed += 1;
            }
            if closed_frame[i] != p {
                gone += 1;
            }
        }
    }
    assert!(
        landed >= opaque * 8 / 10,
        "the OPEN viseme's own art lands in the box: {landed}/{opaque}"
    );
    assert!(
        gone >= opaque * 8 / 10,
        "the reset leaves the body's closed mouth: {gone}/{opaque}"
    );
    // (The mouth-never-flips-the-body law is golden-pinned on the demo by
    // actor_realization's mouth_table gate; this test's load-bearing claims
    // are the design law, the resolve, the landing + reset above.)
}
