//! THE MIXER'S STRICT QUEUE GATE (ticket 002, scope 2): the render is a
//! strict sequential queue — the schedule is asserted tick-disjoint (an
//! overlap is a schedule bug surfaced, never mixed around), each cue owns
//! its output range exclusively (no concurrent sum, no clamp), and the only
//! legal re-placement is the sub-tick sample tail (the executor's frontier
//! is whole ticks; decoded lengths are exact samples).

use hwh_app::mix::{self, MASTER_RATE, SAMPLES_PER_TICK, speech_cue_from_wav_bytes};
use hwh_assets::{Assets, SoundClock};
use hwh_logic::timeline::AudioCue;

fn root() -> std::path::PathBuf {
    std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../..")
}

fn iso() -> std::path::PathBuf {
    std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../../iso_extract")
}

/// AN OVERLAP IS A SCHEDULE BUG SURFACED: two cues whose tick spans
/// intersect are a hard Err naming both — the old sum-then-clamp construct
/// would have mixed them (the design-level violation the owner flagged).
#[test]
fn render_errors_on_overlapping_schedule() {
    let assets = Assets::open(&root()).expect("assets");
    let clock = SoundClock::open(&iso());
    // 804 = 33 file-law ticks, 822 = 21: starting 110 inside 804's run.
    let cues = vec![
        AudioCue { tick: 100, sound_id: 804, ticks: 33 },
        AudioCue { tick: 110, sound_id: 822, ticks: 21 },
    ];
    let err = mix::render(&cues, &assets, &clock, 300).expect_err("overlap must error");
    assert!(err.contains("strict-queue gate FAIL"), "{err}");
    assert!(err.contains("804") && err.contains("822"), "names both cues: {err}");
    // An equal onset (RF × voice) is the same bug through the merge.
    let dir = std::env::temp_dir().join(format!("hwh-sq-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let data: Vec<u8> = (0..MASTER_RATE as usize / 30).flat_map(|_| 1000i16.to_le_bytes()).collect();
    let wav = hwh_assets::wav::WavData {
        sample_rate: MASTER_RATE,
        channels: 1,
        bits_per_sample: 16,
        samples: data,
    };
    let p = dir.join("v.wav");
    assert!(hwh_assets::wav::write(&p, &wav));
    let bytes = std::fs::read(&p).unwrap();
    let voice = speech_cue_from_wav_bytes(100, "v", "v.wav", &bytes).expect("cue");
    let cues = vec![AudioCue { tick: 100, sound_id: 804, ticks: 33 }];
    let err = mix::render_with_speech(&cues, &[voice], &assets, &clock, 300)
        .expect_err("equal onsets are a schedule bug");
    assert!(err.contains("strict-queue gate FAIL"), "{err}");
    let _ = std::fs::remove_dir_all(&dir);
}

/// THE DEMO'S OWN SERIALIZED SCHEDULE renders through the queue: 14 cues,
/// every placed interval sample-disjoint, and the demo's two parallel
/// starts (1122+1123 @3135; 857+1111 @4830) land back-to-back. The old
/// demo mix CLAMPED (63 samples at i16::MIN from concurrent sums); the
/// strict queue's exclusive writes make clamp artifacts impossible by
/// construction — the mixdown here is the sum of one active cue.
#[test]
fn demo_schedule_renders_sample_disjoint() {
    let assets = Assets::open(&root()).expect("assets");
    let clock = SoundClock::open(&iso());
    let bytes = std::fs::read(root().join("demo.hhi")).expect("demo.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse demo");
    let mut host = hwh_host::HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut timeline = hwh_logic::Timeline::with_clock(clock.clone());
    let mut events = Vec::new();
    let mut cels = hwh_logic::CelResolver::new(&assets);
    hwh_logic::dispatch::walk_play_opt(
        &play, &mut cels, &mut host, &mut timeline, &mut events, &[], &mut |_, _| {}, None,
    )
    .expect("walk demo");
    let md = mix::render(timeline.audio_cues(), &assets, &clock, 5059).expect("render");
    assert_eq!(md.placements.len(), 14, "14 cues, none dropped");
    let mut ivs: Vec<(u64, u64)> = md
        .placements
        .iter()
        .filter(|p| p.samples > 0)
        .map(|p| (p.start_sample as u64, p.start_sample as u64 + p.samples as u64))
        .collect();
    ivs.sort_unstable();
    for w in ivs.windows(2) {
        assert!(w[1].0 >= w[0].1, "sample-disjoint: {w:?}");
    }
    // The serialized parallel starts: 1122 [3135,3180), 1123 [3180,3219).
    let at = |id: i16| md.placements.iter().find(|p| p.sound_id == id).unwrap();
    assert_eq!(at(1122).tick, 3135);
    assert_eq!(at(1123).tick, 3180, "1123 back-to-back after 1122 (was parallel @3135)");
    assert_eq!(at(857).tick, 3614, "the walk line's 857 keeps its serialized onset");
    let at_857_end = md.placements.iter().filter(|p| p.sound_id == 857).last().unwrap();
    assert_eq!(at_857_end.tick, 4830, "the trailing rider 857 keeps its serialized onset");
    // The sub-tick tail: the 1544 bed (3240 + 303 engine ticks + a 510-sample
    // tail) pushes 822's write past its tick onset — noted, still disjoint.
    let p822 = at(822);
    assert_eq!(p822.tick, 3543);
    assert!(
        p822.start_sample >= (3240 + 303) * SAMPLES_PER_TICK as usize,
        "822 writes after the bed's last sample"
    );
    assert!(
        p822.notes.iter().any(|n| n.contains("queue: onset pushed")),
        "the push is noted on the placement: {:?}",
        p822.notes
    );
    // The ±1-tick onset gate still passes end-to-end (masked 822 verdict).
    let detected = mix::detect_onset_ticks(&mix::wav_samples_i16(&md.wav), SAMPLES_PER_TICK);
    let gate = mix::onset_gate(&md, &detected);
    assert!(gate.pass, "onset gate rows: {:?}", gate.rows.iter().filter(|r| r.matched.is_none()));
}

/// THE NO-SUM LAW, positively proven: the strict queue's output in each
/// cue's range is EXACTLY that cue's resampled body (exclusive ownership),
/// so where the old concurrent sum clamped, the queue law cannot.
#[test]
fn each_range_is_exactly_its_own_cue() {
    let assets = Assets::open(&root()).expect("assets");
    let clock = SoundClock::open(&iso());
    let cues = vec![
        AudioCue { tick: 0, sound_id: 1538, ticks: 297 },  // the bed (engine-rate stretch)
        AudioCue { tick: 297, sound_id: 804, ticks: 33 },  // abuts exactly
    ];
    let md = mix::render(&cues, &assets, &clock, 400).expect("render");
    let bed = &md.placements[0];
    let shot = &md.placements[1];
    assert_eq!(bed.start_sample, 0);
    assert_eq!(shot.start_sample, bed.start_sample + bed.samples, "abutting, not overlapping");
    // The samples IN each range came from exactly one decode each (spot
    // proof: re-decode 804 and compare the placed range byte-for-byte).
    let res = clock.get(804).unwrap();
    let (mono, rate, _) = mix::decode_cue(&assets, res.stem, 804, false).unwrap();
    let body = mix::resample_lin(&mono, rate, MASTER_RATE);
    assert_eq!(
        &md.wav.samples[shot.start_sample * 2..shot.start_sample * 2 + shot.samples * 2],
        &body[..shot.samples].iter().flat_map(|&s| s.to_le_bytes()).collect::<Vec<u8>>()[..],
        "the one-shot's range is exactly its own body"
    );
}
