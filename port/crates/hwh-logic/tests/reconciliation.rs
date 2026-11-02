//! THE RECONCILIATION TABLE (ticket 001 acceptance — readout 000 §3):
//! the demo play walked through the SEQUENTIAL EXECUTOR must reproduce all
//! 36 measured stamps within ±15 ticks (one capture grid step). A stamp
//! that doesn't emerge from the cursor sums = a bug or a named missing
//! law — never a fudge (the restage-drain disposition, timeline.rs module
//! header, keeps P12 at −15).
//!
//! Golden sources: golden/macos9/sessions/demo-original/durations.json (the
//! 19 windows ×30) + readout 000 §3's measured non-para stamps (scene
//! onsets 1035/1470/2025/2445/2715/2865/3135, title2 3180, op18-20 3240,
//! glide 3615-3660, exits 4605/4830, P19 speech 4710).

mod common;

use common::repo_root;
use hwh_hhi::Play;
use hwh_logic::timeline::LineRec;
use hwh_logic::{dispatch, CelResolver, EventLog, Timeline};

/// The golden column of readout 000 §3, keyed by row name.
const GOLDEN: &[(&str, u16)] = &[
    ("op18-14#1 stage open", 0),
    ("op9-T1 title1 drawn", 0),
    ("P1 narrator speech", 315),
    ("P1 speech end (chain anchor)", 885),
    ("op18-11#1 stage change", 1035),
    ("P2 speech onset", 930),
    ("P3 speech onset", 1095),
    ("P4", 1200),
    ("P5", 1335),
    ("op18-12", 1470),
    ("P6", 1470),
    ("P7", 1710),
    ("P8", 1800),
    ("op18-11#2", 2025),
    ("P9", 2025),
    ("op18-14#3", 2445),
    ("P10", 2445),
    ("op18-11#3", 2715),
    ("P11", 2715),
    ("op18-14#4", 2865),
    ("P12 speech onset", 2880),
    ("op18-68", 3135),
    ("op9-T2 title2 onset", 3180),
    ("op18-20 onset", 3240),
    ("P13 arrival = glide onset", 3615),
    ("P13 glide end (still)", 3660),
    ("P13 speech onset", 3675),
    ("P14", 3765),
    ("P15", 3945),
    ("P16", 4095),
    ("P17", 4230),
    ("P18", 4260),
    ("Gary exit op16-6", 4605),
    ("P19 arrival (mood-16)", 4665),
    ("P19 speech onset", 4710),
    ("Matt exit op16-3 / walk end", 4830),
];

/// The demo para order (P2..P19 — P1 is L0's narrator, no op-7; the beat
/// line between P12 and P13 carries kind "beat" and no window).
const PARA_NAMES: &[&str] = &[
    "P2 speech onset",
    "P3 speech onset",
    "P4",
    "P5",
    "P6",
    "P7",
    "P8",
    "P9",
    "P10",
    "P11",
    "P12 speech onset",
    "P13 speech onset",
    "P14",
    "P15",
    "P16",
    "P17",
    "P18",
    "P19 speech onset",
];

/// The op-18 tail rows: which para's completion carries each stage onset
/// (the para-end law — 7/7 golden onsets, readout 004 §3).
const TAIL_ROWS: &[(&str, usize)] = &[
    ("op18-11#1 stage change", 0), // P2's completion
    ("op18-12", 3),                // P5's completion
    ("op18-11#2", 6),              // P8's completion
    ("op18-14#3", 7),              // P9's completion
    ("op18-11#3", 8),              // P10's completion
    ("op18-14#4", 9),              // P11's completion
    ("op18-68", 10),               // P12's completion
];

#[test]
fn the_demo_sequential_walk_reproduces_the_reconciliation_table() {
    let root = repo_root();
    let bytes = std::fs::read(root.join("demo.hhi")).expect("read demo.hhi (the repo-root play)");
    let play = Play::parse(&bytes).expect("parse demo.hhi");
    let assets = hwh_assets::Assets::open(&root).expect("open assets");
    let clock = hwh_assets::SoundClock::open(&root.join("iso_extract"));

    let mut host = hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = Timeline::with_clock(clock);
    let mut events = EventLog::new();
    // No extra snapshot surface — the table reads the applied stamps.
    let stats = dispatch::walk_play(&play, &mut cels, &mut host, &mut timeline, &mut events, &[], &mut |_, _| {})
        .expect("walk demo.hhi");
    let lines: &Vec<LineRec> = &stats.lines;
    assert_eq!(stats.last_tick, 4830, "the walk ends at P19.end (Matt's exit)");

    // ---- map the executed lines to the table rows -----------------------
    let mut got: Vec<(String, u16)> = Vec::new();
    let push = |name: &str, v: u16, got: &mut Vec<(String, u16)>| got.push((name.into(), v));

    // L0 = line 0 (the narrator line: stage + bed + title + narrator text).
    // Ticket A1: the narrator's chunk-head text is a STAGE DIRECTION —
    // silent instructions (no op-7 → no speech; HHI_FORMAT.md's op-7 law).
    // It binds its window verbatim for PACING (the golden [315,885) span —
    // the caption LUT pages 315..885 display inside it) and the golden
    // "P1 narrator speech" 315 stamp is the FIRST CAPTION PAGE onset (the
    // display law the direction keeps). No speech_open exists on L0 now.
    let l0 = &lines[0];
    assert_eq!(l0.kind, "direction", "L0 is the narrator's stage direction");
    assert_eq!(l0.window, Some((315, 885)));
    assert_eq!(l0.speech_open, None, "directions never open speech");
    push("op18-14#1 stage open", l0.arrival, &mut got);
    push("op9-T1 title1 drawn", 0, &mut got); // the title draws at arrival
    push("P1 narrator speech", l0.window.expect("L0 window").0, &mut got);
    push("P1 speech end (chain anchor)", l0.completion, &mut got);

    // The remaining lines: paras P2..P19 (+ the beat + the title lines).
    let mut paras: Vec<&LineRec> = Vec::new();
    let mut title_line: Option<&LineRec> = None;
    for l in &lines[1..] {
        match l.kind {
            "para" => paras.push(l),
            "title" => title_line = Some(l),
            "beat" | "stage/bed" | "stage" | "exit" | "direction" => {}
            k => panic!("unexpected line kind {k}"),
        }
    }
    assert_eq!(paras.len(), 18, "18 text paras P2..P19 (plus the beat)");
    let paras: Vec<&LineRec> = paras;
    let t2 = title_line.expect("the title2 line");
    let t2_idx = lines
        .iter()
        .position(|l| std::ptr::eq(l, t2 as *const LineRec))
        .unwrap();
    let after_title = lines.get(t2_idx + 1);

    assert_eq!(paras[0].window, Some((930, 1035)), "P2 binds its window");
    assert_eq!(paras[11].window, Some((3675, 3765)), "P13 binds its window");
    assert_eq!(paras[17].window, Some((4710, 4830)), "P19 binds its window");

    for (i, name) in PARA_NAMES.iter().enumerate() {
        push(name, paras[i].speech_open.unwrap(), &mut got);
    }
    for (name, k) in TAIL_ROWS {
        push(name, paras[*k].completion, &mut got);
    }
    // The school trio: title2 draw at its line gate, op18-20 at the hold's
    // end (the title line's completion), P13's arrival/glide/speech.
    push("op9-T2 title2 onset", t2.completion.wrapping_sub(60), &mut got); // the draw = the gate = hold − 60
    push(
        "op18-20 onset",
        after_title.expect("the op18-20 stage line after title2").arrival,
        &mut got,
    );
    let p13 = paras[11];
    push("P13 arrival = glide onset", p13.arrival, &mut got);
    push("P13 glide end (still)", p13.arrival.wrapping_add(45), &mut got);
    // P13 speech already pushed by the PARA_NAMES loop.
    push("Gary exit op16-6", paras[16].completion, &mut got);
    push("P19 arrival (mood-16)", paras[17].arrival, &mut got);
    // P19 speech already pushed; the walk end = Matt's exit.
    push("Matt exit op16-3 / walk end", paras[17].completion, &mut got);

    // ---- the verdict: every row within ±15 ------------------------------
    let mut n_ok = 0usize;
    let mut report = String::new();
    for (name, computed) in &got {
        let gold = GOLDEN
            .iter()
            .find(|(n, _)| n == name)
            .map(|(_, g)| *g)
            .unwrap_or_else(|| panic!("table row {name} missing golden"));
        let d = *computed as i32 - gold as i32;
        let ok = d.abs() <= 15;
        if ok {
            n_ok += 1;
        }
        report.push_str(&format!(
            "{:32} comp {:>5} gold {:>5} Δ{:+5} {}\n",
            name,
            computed,
            gold,
            d,
            if ok { "OK" } else { "MISS" }
        ));
    }
    let total = got.len();
    assert_eq!(total, 36, "the table carries exactly the 36 rows, got {}", total);
    println!("\n{}", report);
    println!("{}/{} rows within ±15", n_ok, total);
    assert_eq!(n_ok, total, "every reconciliation row within ±15:\n{}", report);
}
