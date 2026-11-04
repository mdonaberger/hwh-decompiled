//! THE AMPLITUDE/NOISE SLOT CAPTURE GATE (org run 20261103-2023, the
//! AV/AH endpoint + AK/K1/Q1 burst ticket).
//!
//! Byte-diffs the port's per-record slot records + buffers for slots
//! 7-16 (AV AF AH AK K1 Q1 TL DI MH MW) against the engine's OWN dumps —
//! the same winedbg captures the F/B gate uses (bp 0x1c204cf7,
//! post-fill-loop, `.omc/org/20261103-1717/evidence/slot_records/`,
//! banana p00, 10 records × 10 slots = 1400 record fields + 4000 buffer
//! values, plus slots 0-6 held by `fb_endpoint_capture_gate.rs` = the
//! full 17-slot ring at 2380 fields + 6800 buffer values).
//!
//! Ground truth laws this gate pins (all instruction-cited in fn08.rs):
//! the AV/AH start/target + blend/selector chain (0x1c2030e0,
//! 0x1c203120-0x1c2031dd), the 0x1c24d460 endpoint-k table readers, the
//! TL/DI arms + blends, and the AF/K1/Q1/AK head (0x1c249a50) with the
//! burst pick chain (bit 1 → bit 16 → bit 26 → bit 3 → bit 10), the
//! F3+F2 recompute, the sel_b law (R+1.ctx bit 6 → 2 : 5) and the
//! P.ctx bit-18 gate (blend_k + sel_b → 0).
//!
//! The captured buffers for slots 7/8/9 (AV/AF/AH) are PRE-conditioning
//! (the capture breakpoint is the T20661E pass's first instruction), so
//! the gate diffs `amp_raw` there and `buf_v` everywhere else.

use hwh_tts::sv::engine::SvEngine;
use hwh_tts::sv::record::{duration_to_frames, PhonemeRecord};
use hwh_tts::sv::fn08;

include!("data/amp_capture_tables.rs");

#[test]
fn amplitude_slot_records_match_the_1717_capture() {
    let mut eng = SvEngine::new();
    eng.set_reference_generation(true);
    eng.set_param(hwh_tts::sv::param::ParamId::Personality, 0).expect("pid");
    let ctx = eng.render_config();
    let frames = eng.frames_text("banana").expect("frames");
    let rendered: Vec<&_> = frames
        .iter()
        .enumerate()
        .filter(|(i, f)| *i >= 2 && f.code != 0)
        .map(|(_, f)| f)
        .collect();
    assert_eq!(rendered.len(), 10, "ring layout");
    let recs: Vec<PhonemeRecord> = frames
        .iter()
        .map(|f| PhonemeRecord {
            code: f.code,
            duration_ms: f.duration_ms,
            stress: f.stress,
            flags: f.flags,
            context: hwh_tts::sv::engine_tables::t4_feature(f.code),
            raw: [0; hwh_tts::sv::record::RECORD_STRIDE],
        })
        .collect();
    let mut em = fn08::Fn08Emitter::new();
    em.arm_slew_seeds(&ctx);
    let mut fi = 0usize;
    let which = [
        "start", "target", "shadow10", "shadow14", "tgt_new", "tgt_new2", "glide_a", "glide_b",
        "blend_k", "sel_a", "sel_b", "seed", "hold", "len",
    ];
    for (ri, rec) in recs.iter().enumerate().skip(2) {
        if rec.code == hwh_tts::sv::record::CODE_END {
            break;
        }
        if rec.code == 0 {
            continue; // the builder's staging record — never in the engine's ring
        }
        let t4feat = hwh_tts::sv::engine_tables::t4_feature(rec.code);
        if t4feat & 0x0010_0000 != 0 {
            continue; // the no-render class
        }
        em.reset_phoneme();
        em.apply_seeds(&ctx);
        em.begin_phoneme(rec.context, false, None);
        let w = hwh_tts::sv::pitch_reader::Window::at(&recs, ri);
        em.load_targets(&w);
        em.setup_amplitudes(&w, ctx.family_male, &ctx);
        let frames_n = usize::from(duration_to_frames(rec.duration_ms));
        em.fill_buffers(frames_n, &ctx);
        for s in 7..=16usize {
            let cap = &CAPTURE_FIELDS[fi];
            let got = em.rec_fields(s);
            for (k, name) in which.iter().enumerate() {
                assert_eq!(got[k], cap[k], "rec {ri} slot {s} {name}");
            }
            let bufs = &CAPTURE_BUFS[fi];
            for (k, want) in bufs.iter().enumerate().take(frames_n) {
                // slots 7/8/9 = the pre-conditioning view (see the header)
                let got_v = match s {
                    7 => i32::from(em.amp_raw[0][k]),
                    8 => i32::from(em.amp_raw[1][k]),
                    9 => i32::from(em.amp_raw[2][k]),
                    _ => i32::from(em.buf_v(s, k)),
                };
                assert_eq!(got_v, i32::from(*want), "rec {ri} slot {s} buf[{k}]");
            }
            fi += 1;
        }
    }
    assert_eq!(fi, 100, "all captured records walked");
}
