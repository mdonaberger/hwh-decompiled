//! THE ERRATA OVERLAY (ticket A3, run 20261102-1505): a para whose
//! WALK-SURFACE identity misses both the play's LUT oracle and the speech
//! cache binds the sidecar's MEASURED real duration instead of flooring.
//!
//! Ground truth (the census this test pins): 005's Hawaii para
//! ("Dr ? I thought you were still in Hawaii?") misses every table — the
//! golden transcription keyed its durations.json segment on the para's
//! SECOND caption page ("? I thought you were still in Hawaii?"), dropping
//! the op-17 surface word "Dr " (the page-join note in dispatch.rs). So the
//! para floors (17 ticks injected / 30 LUT-only) while its real audio runs
//! longer. The errata overlay is OPT-IN per walk: only a loaded sidecar
//! binds it; the LUT-only clock stays byte-law identical.
//!
//! The fixture WAV is crafted (22050 Hz, exactly 1 s → 30 ticks by the
//! floor(frames×30/rate) law) — the loader's measurement law is
//! hwh-play/hwh-play-audio's, replicated inline; no run-tree dependency.

use hwh_assets::{Assets, SoundClock};
use hwh_host::{HeadlessHost, Palette};
use hwh_logic::dispatch::WalkStats;

fn repo_root() -> std::path::PathBuf {
    std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..")
}

/// A minimal RIFF PCM16 mono WAV carrying `frames` samples at 22050 Hz.
fn fixture_wav(frames: usize) -> Vec<u8> {
    let mut b = Vec::with_capacity(44 + frames * 2);
    b.extend_from_slice(b"RIFF");
    b.extend_from_slice(&((36 + frames * 2) as u32).to_le_bytes());
    b.extend_from_slice(b"WAVEfmt ");
    b.extend_from_slice(&16u32.to_le_bytes());
    b.extend_from_slice(&1u16.to_le_bytes()); // PCM
    b.extend_from_slice(&1u16.to_le_bytes()); // mono
    b.extend_from_slice(&22050u32.to_le_bytes());
    b.extend_from_slice(&44100u32.to_le_bytes()); // byte rate
    b.extend_from_slice(&2u16.to_le_bytes()); // block align
    b.extend_from_slice(&16u16.to_le_bytes()); // bits
    b.extend_from_slice(b"data");
    b.extend_from_slice(&((frames * 2) as u32).to_le_bytes());
    b.resize(44 + frames * 2, 0);
    b
}

/// The loader's measurement law (hwh-play's inline WAV reader).
fn measure_ticks(bytes: &[u8]) -> u16 {
    let rate = u32::from_le_bytes([bytes[24], bytes[25], bytes[26], bytes[27]]) as u64;
    let frames = ((bytes.len() as u64).saturating_sub(44)) / 2;
    (frames * 30 / rate.max(1)) as u16
}

const HAWAII_SURFACE: &str = "Dr ? I thought you were still in Hawaii?";

fn walk_005(lut: hwh_logic::paras::RuntimeWindows) -> WalkStats {
    let root = repo_root();
    let assets = Assets::open(&root).expect("assets");
    let bytes = std::fs::read(root.join("example hhi/005.hhi")).expect("005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005");
    let mut host = HeadlessHost::new(Palette::from_realized(assets.realized()));
    let mut cels = hwh_logic::CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(SoundClock::open(&root.join("iso_extract")));
    timeline.set_duration_injections(lut.injection_map());
    timeline.set_duration_errata(lut.errata_map());
    let mut events = hwh_logic::EventLog::new();
    hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[],
        &mut |_, _| {},
        Some(lut),
    )
    .expect("walk 005")
}

#[test]
fn errata_overlay_binds_the_hawaii_para_to_its_measured_duration() {
    let root = repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
    )
    .expect("005 durations.json");

    // ---- BEFORE (no sidecar): the para floors, the miss is honest -------
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "005-lut/durations.json",
    )
    .expect("parse 005 oracle");
    let before = walk_005(lut.clone());
    let floored_before: Vec<_> = before
        .lines
        .iter()
        .filter(|l| l.kind == "para(floored)")
        .collect();
    assert_eq!(floored_before.len(), 1, "exactly the Hawaii para floors");
    assert_eq!(
        (
            floored_before[0].speech_open,
            floored_before[0].completion,
            floored_before[0].window.is_none()
        ),
        (Some(2025), 2055, true),
        "the LUT-only clock floors it to min_len 30 (open 2025, +30)"
    );

    // ---- THE SIDECAR + the measured binding -----------------------------
    let dir = std::env::temp_dir().join("hwh-a3-errata-test");
    std::fs::create_dir_all(&dir).expect("temp dir");
    let wav = fixture_wav(22050); // exactly 1 s @ 22050 → 30 ticks
    std::fs::write(dir.join("fixture.wav"), &wav).expect("write wav");
    let body = format!(
        "# test sidecar\n{}\t? I thought you were still in Hawaii?\tfixture.wav\n",
        HAWAII_SURFACE
    );
    let rows = hwh_logic::paras::parse_errata_tsv(&body).expect("parse sidecar");
    assert_eq!(rows.len(), 1);
    let ticks = measure_ticks(&wav);
    assert_eq!(ticks, 30, "1 s @ 22050 Hz = floor(22050×30/22050)");
    let errata = vec![hwh_logic::paras::ErrataDuration {
        key: rows[0].surface.clone(),
        source_key: rows[0].source.clone(),
        ticks,
        file: rows[0].file.clone(),
    }];
    let lut = lut
        .with_errata(&errata, "fixture-sidecar.tsv")
        .expect("apply errata");
    assert!(
        lut.provenance.contains("errata 1 row(s)"),
        "the provenance line prints: {}",
        lut.provenance
    );

    // ---- AFTER (sidecar loaded): the para binds its real window ---------
    let after = walk_005(lut);
    let errata_lines: Vec<_> = after
        .lines
        .iter()
        .filter(|l| l.kind == "para(errata)")
        .collect();
    assert_eq!(errata_lines.len(), 1, "exactly the Hawaii para is errata-bound");
    let rec = errata_lines[0];
    assert_eq!(
        rec.window.map(|w| w.1 - w.0),
        Some(30),
        "the para blocks its MEASURED 30-tick audio, not the floor"
    );
    assert!(
        rec.marker.unwrap().0 >= hwh_logic::paras::ERRATA_BASE,
        "the marker pair cites the errata band"
    );
    assert!(
        after.lines.iter().all(|l| l.kind != "para(floored)"),
        "no true miss remains — the sidecar covered the only one"
    );
    // Every OTHER para's window is byte-unchanged by the overlay.
    let others_before: Vec<_> = before
        .lines
        .iter()
        .filter(|l| l.kind != "para(floored)")
        .map(|l| (l.arrival, l.kind, l.window))
        .collect();
    let others_after: Vec<_> = after
        .lines
        .iter()
        .filter(|l| l.kind != "para(errata)")
        .map(|l| (l.arrival, l.kind, l.window))
        .collect();
    assert_eq!(
        others_before, others_after,
        "the overlay touches ONLY its sidecar rows (the opt-in law)"
    );
    assert!(after.ticks_monotonic);
}
