// law: THE SPEECH-BOUND MOUTH-CEL DRIVER (readout 000 §2, 2026-10-31 —
// PARAMOUNT actor-realization law). During the SPEAKER's para window the
// engine draws a band-30 mouth overlay over the CLOSED body; golden-
// validated composite-independently on two speakers (Gary P2/P10, Matt P6
// — toggle ticks + exact overlay dest measured, readout §2.2; repro
// mouth_law_measure.py §1-3).
//
// THE ENGINE MECHANISM (asm, decompiled this ticket from iso_extract/
// MAIN16.DLL seg 1050 — the mouth band law the ticket grounds in decomp):
//
//   * THE VISEME SELECT `FUN_1050_0774` (1050:0774-0816; the redraw+store
//     band 1050:07e6-080a): ONE class argument (word [bp+0xa]) per call;
//     `cmp bx, 0x29 / ja default` bounds the domain at class 41; classes
//     0..41 dispatch through the jump table `jmp word ptr cs:[bx + 0x817]`
//     (42 word entries at seg-1050 file offset 0x1ae00+0x817) into five
//     si loads {0,1,2,3,4} (0x784→0, 0x788→1, 0x78d→2, 0x792→3,
//     0x797/0x7a5→4); the >41 default path far-calls the DLL-side report
//     with ds:0x5ea and still loads si=4. The redraw runs ONLY when the
//     computed si differs from the stored one (`cmp es:[bx+0x99], si /
//     je`), draws cel = body_base(es:[bx+0x9b]) + set([bx+0x95]→[+0x55]
//     →+0x20)×5 + si + 30 on the view+0x73 proxy, then stores si.
//   * THE RESET `FUN_1050_086b` (1050:086b-0920): draws the SAME formula
//     with NO si add — base + set×5 + 30, i.e. si 0 (closed) — at speech
//     end. si 0 is therefore the CLOSED/rest frame: in the port the
//     closed overlay is pixel-identical to the body's own mouth (golden:
//     the idle box is pixel-identical across the whole narrator window,
//     MAE 0.000, readout §2.2). WAVE-4 CORRECTION (scout-mouth-chrome
//     §A.2): si 0 is a REAL cel, not a skip — 16180/16130 are the
//     CLOSED-LIPS art (12×8, two lips + a dark seam), the engine's rest
//     mouth, drawn unconditionally by the reset and by the composite's
//     +0x73 record. The port now draws si ∈ 0..4 (dispatch.rs mouth arm):
//     at rest the si0 lips land on the face piece's clean skin exactly as
//     the engine's composite does; the old "si 0 draws nothing" skip left
//     the rest mouth to the body's baked D, which the face layer alone
//     covers.
//   * THE BAND: base + set×5 + 30 + si over si ∈ {0..4} = the +30..+44
//     mouth band, 3 sets (the mood's EXPR w2, `cel_resolution::
//     mouth_set_of`) × 5 viseme shapes. The base carries the +50 arm per
//     FUN_1050_1dfd @ 1050:1e3b-1e4f.
//
// THE CLASS STREAM: the select's class argument is the SVTTS-delivered
// phoneme class (StartSpeech `FUN_1158_1e01` posts the para into the
// thing-VM queue; the per-phoneme feed rides the SVTTS speech job — the
// callback payload format never shipped with the absent DLL, [VERIFY-
// callback-contract]). The port derives the classes from ITS OWN
// byte-exact SoftVoice phonemizer (hwh-tts — the SVENG32 LTS): the T4
// phoneme CODE is the class fed to the select's table. Structural
// evidence: the select's domain 0..41 is EXACTLY the T4 table's vowel +
// punctuation band (codes 0..41 — ' ' . ? , - ( ) : then IY..UW with
// their glide secondaries); every named vowel lands in-domain, and the
// consonant alphabet starts at 53 — above the `ja 0x29` bound, where the
// engine's own default (si 4 + report) fires. THE PORT LAW: vowel
// records DELIVER their jump-table si; every other record (consonants,
// stress markers, pause marks) HOLDS the current si — the engine's
// redraw-on-change law means an undelivered class never redraws, and a
// si-0 delivery (AH 18, EY 31 — the table's own closed rows) shows the
// reset's closed-lips cel exactly like the reset.
//
// THE PORT LAW v2 (ticket A1 — mouths PER PHONEME):
//   * timing: the fn+0x04 expander (hwh-tts SvFrameExpander — the binary's
//     own duration chain) gives each phoneme its duration_ms; the slices
//     scale proportionally into the INJECTED speech window
//     (offset_i = cum_ms_i × span / Σms — the window IS the real audio,
//     so proportions ride the expander and the span rides the executor);
//   * delivery: vowel records only (above); hold elsewhere;
//   * fallback: NO phonemes (no injection, or the phonemizer's honest
//     errors — digits hit the unported number stage, e.g. "Atomizer
//     2000") → THE UNIFORM LAW v1, byte-identical: uniform word timing
//     over the window (span = (end−start)/words, min 1), OPEN on even
//     word slots at si 2, CLOSED on odd. Demo-without-injection rides
//     the fallback (the LUT law) — the demo zero-delta gate.
//
// Golden agreement of the UNIFORM law (evidence/001/mouth_toggle.py):
// Gary P2 5/7, Matt P6 1/5, Gary P10 2/8 of the readout §4 discriminating
// ticks — the misses are exactly the audio-viseme gap [VERIFY] #1, which
// the per-phoneme stream closes under injection. The WINDOW law (the
// mouth moves ONLY inside the speaker's para window; the open/closed
// region mechanics; the anchor-law dest) is what the golden gates pin —
// unchanged in v2.
//
// NEVER the +50 body during speech: golden-falsified (readout §2.2,
// evidence §5). The mouth arm touches NO body state.

use hwh_tts::sv::frames::SvFrameExpander;
use hwh_tts::sv::phonemize::{self, SoftVoicePhonemizer};

/// The armed speech mouth: the op-7 speaker (char id == the staged slot in
/// the demo cast, readout §2.3) bound to its measured para window. One type
/// with the engine state's field (state.rs re-exports this).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct MouthArm {
    pub slot: i16,
    /// Window start, ticks (durations.json ×30 — the oracle; under
    /// injection the REBASED voice-open window).
    pub start: u16,
    /// Window end, ticks (exclusive).
    pub end: u16,
    /// The PER-PHONEME viseme timeline (ticket A1): scaled slice offsets
    /// from `start` (ticks) with the delivered si per vowel record. None =
    /// the uniform fallback (no phonemes exist — no injection, or the
    /// phonemizer refused the text).
    pub phonemes: Option<Vec<MouthPhoneme>>,
    /// The para's own text (scout-h-face-gov §6.4, jjfood #8): the
    /// uniform fallback's word count comes from THIS — never the demo
    /// PARA_WINDOWS oracle (the old (start,end) key misfired on every
    /// non-demo window: words=1 → one static viseme for the whole
    /// speech).
    pub text: String,
}

impl MouthArm {
    /// The v1 uniform arm (the fallback constructor — byte-identical to the
    /// pre-A1 shape).
    pub fn uniform(slot: i16, start: u16, end: u16) -> MouthArm {
        MouthArm { slot, start, end, phonemes: None, text: String::new() }
    }
}

/// One delivered viseme slice: at `offset` ticks from the window start the
/// mouth shows viseme row `si` (0 = the closed-lips rest cel — it DRAWS,
/// the reset law 1050:086b; scout-mouth-chrome §A.2) and HOLDS it until
/// the next slice (the select's redraw-on-change law).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MouthPhoneme {
    pub offset: u16,
    pub si: u8,
}

/// The OPEN viseme shape si of the UNIFORM fallback (the ticket law:
/// `{design}{X}{30+set×5+2}` — Gary set 0 → 16432 anchor (188,70), set 2 →
/// 16442; Matt 13432 (101,68), all header-read from the corpus). The
/// per-phoneme stream delivers the engine's own si rows instead.
pub const MOUTH_SHAPE: u32 = 2;

/// The mouth overlay cel id for a resolved body BASE, the mood's viseme
/// SET (the EXPR w2, `cel_resolution::mouth_set_of`) and the shape si:
/// cel = base + set×5 + 30 + si (asm `1050:07c6-07d1`). The base carries
/// the +50 arm per `FUN_1050_1dfd` @ MAIN16 `1050:1e3b-1e4f`, so a
/// facing-1 speaker draws the +50 mouth twins (e.g. Matt facing 1 →
/// 13182).
pub fn mouth_cel_id(base: u32, set: u32, si: u32) -> u32 {
    base + set * 5 + 30 + si
}

/// THE VISEME JUMP TABLE — the select's 42-word dispatch at MAIN16
/// seg-1050 file offset 0x1ae00+0x817 (`jmp word ptr cs:[bx + 0x817]`),
/// transcribed row-for-row: class → si ∈ {0..4}. Classes are the T4
/// phoneme codes 0..41 (the select's `cmp bx, 0x29` domain); codes >41
/// take the engine's >41 default (si 4 + the DLL report call — the port
/// never delivers them, it HOLDS instead).
///
/// si 0 = the reset frame (FUN_1050_086b draws base+set×5+30 = closed):
/// the table's own closed rows {0, 18, 22, 28, 31} — ' ' and AH/its
/// secondaries + EY.
pub fn viseme_si_of_class(class: u16) -> u8 {
    match class {
        0 | 18 | 22 | 28 | 31 => 0,
        1 | 2 | 3 | 4 | 5 | 7 | 9 | 10 | 11 | 14 => 2,
        6 | 8 | 17 | 19 | 25 | 33 | 34 | 35 | 39 | 40 | 41 => 1,
        12 | 13 | 15 | 16 | 38 => 4,
        20 | 21 | 23 | 24 | 26 | 27 | 29 | 30 | 32 | 36 | 37 => 3,
        // The select's >41 default (1050:0799-07a5: the report call, then
        // si=4). The port HOLDS instead of delivering out-of-band classes —
        // the delivered stream is the vowel band — but the law keeps the
        // engine's own value for any direct query.
        _ => 4,
    }
}

/// The T4 vowel codes — the DELIVERED class band. Derived from the
/// phonemizer's own vowel-name table (18 names) through
/// `phonemize::code_by_name` (the T4 index law). Vowel names resolve to
/// codes 9..41 — exactly the select's in-domain band.
fn vowel_codes() -> std::collections::HashSet<u16> {
    phonemize::stream::vowel_names()
        .iter()
        .filter_map(|n| phonemize::code_by_name(n))
        .collect()
}

/// The per-phoneme viseme stream for one para text: the byte-exact
/// SoftVoice phonemizer (the LTS) → T4 records → the fn+0x04 expander's
/// per-phoneme durations → vowel records deliver their jump-table si,
/// everything else holds. Returns the (duration_ms, si) tuples with si
/// delivered ONLY at vowels (the caller scales into the window).
///
/// # Errors
/// The phonemizer/expander's honest failures (digits — the number stage is
/// unported in hwh-tts; no LTS coverage). The caller falls back to the
/// uniform law — never a guessed stream.
fn phoneme_stream(
    phonemizer: &SoftVoicePhonemizer,
    vowels: &std::collections::HashSet<u16>,
    text: &str,
) -> Result<Vec<(u32, Option<u8>)>, String> {
    let mut out = Vec::new();
    // One ring per sentence (SVctl32 0x1c00ea30 slicer); the slices
    // concatenate — sentence boundaries are holds (the '.'/'?' are
    // consumed by the slicer, no record).
    for sentence in phonemize::slice_sentences(text) {
        let (tokens, _) = phonemizer.phonemize(&sentence)?;
        let recs = phonemize::records(&tokens)?;
        // the game's own voice = Male (the Win16 DLL default); its w16
        // = 100, so the mouth timing equals the pre-seed flat law.
        let frames = SvFrameExpander.expand(&recs, &hwh_tts::sv::presets::PRESETS_WIN16[0])?;
        for f in frames {
            // Vowels DELIVER their jump-table si; every other record
            // (consonants, stress markers, pause marks) is a HOLD — it
            // consumes its expander duration but never redraws.
            let si = vowels
                .contains(&f.code)
                .then(|| viseme_si_of_class(f.code));
            out.push((u32::from(f.duration_ms), si));
        }
    }
    Ok(out)
}

/// Scale a (duration_ms, Option<si>) stream into `span` ticks: slice i
/// opens at `cum_ms_i × span / Σms` (integer, floor). Only DELIVERED
/// slices (Some(si) — the vowel rows) become entries; hold slices
/// (None — consonants, marks, stress digits) consume time but never
/// deliver, exactly the select's redraw-on-change law. A zero-width slice
/// (0-ms record) merges into the next delivery's offset; total 0 → None
/// (the uniform fallback).
fn scale_stream(stream: &[(u32, Option<u8>)], span: u16) -> Option<Vec<MouthPhoneme>> {
    let total: u32 = stream.iter().map(|(ms, _)| *ms).sum();
    if total == 0 || stream.is_empty() || span == 0 {
        return None;
    }
    let mut out: Vec<MouthPhoneme> = Vec::new();
    let mut cum: u32 = 0;
    for (ms, si) in stream {
        if let Some(si) = si {
            let offset = ((u64::from(cum) * u64::from(span)) / u64::from(total)) as u16;
            // Same-offset delivery overrides the earlier slice (the last
            // write wins in the lookup).
            if out.last().is_some_and(|p| p.offset == offset) {
                out.pop();
            }
            out.push(MouthPhoneme { offset, si: *si });
        }
        cum += ms;
    }
    if out.is_empty() { None } else { Some(out) }
}

/// The per-phoneme timeline for a para, scaled to its injected window
/// span. `None` = no phonemes exist (the phonemizer refused, or the
/// expander measured 0) — the caller arms the uniform fallback.
pub fn phoneme_timeline(text: &str, span: u16) -> Option<Vec<MouthPhoneme>> {
    let phonemizer = SoftVoicePhonemizer::new();
    let vowels = vowel_codes();
    // (scout-h-face-gov §6.4, jjfood #8) the walk-surface text may carry
    // \r control bytes the phonemizer refuses — strip them (the engine's
    // own slicer consumes them invisibly).
    let cleaned: String = text.chars().filter(|c| !c.is_control()).collect();
    match phoneme_stream(&phonemizer, &vowels, &cleaned) {
        Ok(stream) => scale_stream(&stream, span),
        Err(_) => None,
    }
}

/// The mouth's viseme row at golden `tick` for the armed window
/// [start, end): `Some(si)` inside the window (si 0 = the closed-lips rest
/// cel — the drawer paints it, the reset law; scout-mouth-chrome §A.2),
/// `None` outside (the arm is disarmed at window end — the mouth moves
/// ONLY inside the speech window; the drawer's rest law then pins si 0).
/// Comparisons are plain integers: the demo's tick space is monotonic and
/// far from the u16 wrap (PLAN.md:285 wrap is behavior, but no demo window
/// straddles it).
///
/// WITH phonemes: the last slice at/before the offset holds (the select's
/// redraw-on-change law; binary search). WITHOUT: the uniform fallback —
/// uniform word timing over the PARA WINDOW (span = (end−start)/words,
/// min 1; word_count = whitespace-split tokens of the para text, the
/// PARA_WINDOWS oracle key), OPEN on even word slots at si
/// [`MOUTH_SHAPE`], CLOSED on odd (the v1 law sentence, byte-identical).
pub fn mouth_viseme_at(arm: &MouthArm, tick: u16) -> Option<u8> {
    if tick < arm.start || tick >= arm.end {
        return None;
    }
    if let Some(ph) = &arm.phonemes {
        let offset = tick - arm.start;
        let idx = ph.partition_point(|p| p.offset <= offset);
        if idx == 0 {
            // Before the first DELIVERED slice (a leading consonant/hold):
            // nothing has been delivered yet — closed (the reset frame).
            return Some(0);
        }
        // Slices are sorted; the last entry with offset ≤ tick holds.
        Some(ph[idx - 1].si)
    } else {
        // (scout-h-face-gov §6.4) the arm's OWN text — the demo oracle
        // key is gone; an empty text (the demo's op-7-armed path without
        // a text yet) falls back to 1 word as before.
        let words = arm.text.split_whitespace().count().max(1) as u32;
        let span = ((arm.end - arm.start) as u32 / words).max(1);
        let slot = (tick - arm.start) as u32 / span;
        if slot.is_multiple_of(2) {
            Some(u8::try_from(MOUTH_SHAPE).unwrap_or(2))
        } else {
            Some(0)
        }
    }
}

/// The v1 open/closed view of [`mouth_viseme_at`] (the readout §2.2
/// wording): Some(true) = OPEN (a viseme overlay), Some(false) = CLOSED
/// (the si0 closed-lips cel — it draws; the reset law).
pub fn mouth_open_at(arm: &MouthArm, tick: u16) -> Option<bool> {
    mouth_viseme_at(arm, tick).map(|si| si != 0)
}

// ---------------------------------------------------------------------------
// THE W42 CENSUS MOUTH LAW (REMEASURE-WAVES — the corpus plays'
// TTS-anchored mouth/flip windows; recomp `hwh-host/src/mouth.rs` +
// `mouth/mouth_data.rs` at 3d326120, verbatim).
//
// Law (recomp mouth.rs module header, raw-verified w41-api §3.3 /
// w41-lawfit §0/§3, position w40-twin G3):
//
//   id    = body*1000 + fam*100 + (30|80) + v20*5 + class
//   class = the census Class event (the observed piece change; a draw
//           happens only on a class CHANGE — the change-cache `cb2+0x99`
//           suppresses no-change redraws and is NEVER reset by a close:
//           silent actors HOLD, the census's 99.1% silent-hold law)
//   v20   = the per-utterance openness (a V20 event writes it and resets
//           the class to 0 — the lawfit §3 rest law)
//   K     = 50 iff the actor is mirrored (the same facing probe the body
//           twin draws with — the census locked the twin + the 30↔80
//           decade together 355/355)
//
// The face patch draws at the body's position (the G3 anchor law: net
// bitmap TL = body_TL − body_anchor + mouth_anchor — the port's overlay
// seam [`cel_resolution::window_offset_of`] places it identically). A
// covered body draws NOTHING before its stream's first event (the
// observed first census row — the golden shows no piece before it), and
// the census law OWNS the mouth lane for covered bodies: the viseme-band
// fallback never draws there.
//
// SCOPING: the census profiles key by play (jjfood, philned — the recomp
// `profile_for` play-keyed corpus-data shape); every other play keeps
// the port's landed viseme/flip-window paths byte-for-byte.
// ---------------------------------------------------------------------------

/// One generated census stream event `(tick, is_v20, value)` — `is_v20`
/// events write the per-utterance openness and reset the cached class to
/// 0; the rest are Class events (the observed piece class changes at the
/// first census frame showing them). Tick-sorted per body.
pub type MouthEvT = (u64, bool, u8);

/// One census body's mouth stream: the authored rest v20 plus the sorted
/// event slice.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MouthStream {
    pub body: u32,
    pub init_v20: u8,
    pub evs: &'static [MouthEvT],
}

/// The census mouth selector id (recomp `mouth::selector_id`, w41-api
/// §3.3 — the census grammar `body*1000 + fam*100 + (30|80) + v` with
/// v = v20*5 + class; worked rows 6130/6131/6132/8130/8389).
pub fn selector_id(body: u32, fam: i32, mirrored: bool, v20: u8, class: u8) -> u32 {
    let half: u32 = if mirrored { 80 } else { 30 };
    body * 1000 + fam.clamp(1, 4) as u32 * 100 + half + u32::from(v20) * 5 + u32::from(class)
}

/// jjfood census streams (the w40 mouth census bar rows, NCC ≥ 0.90 &
/// match24 ≥ 0.95 joined by tick; bodies 3/6/7/8/10). Body 3's delivery
/// viseme beats @4371/4416/4446 are the W50 band-B hand-appends (the
/// documented GATE EXCEPTION — regenerating under the plain G1 gate
/// drops them). (recomp `mouth_data.rs::JJFOOD` — verbatim.)
pub static JJFOOD_STREAMS: &[MouthStream] = &[
    MouthStream {
        body: 3,
        init_v20: 2,
        evs: &[(666, true, 2), (4371, false, 1), (4416, false, 2), (4446, false, 0)],
    },
    MouthStream {
        body: 6,
        init_v20: 0,
        evs: &[
            (126, true, 0),
            (3111, false, 4),
            (3126, false, 1),
            (3141, false, 0),
            (3261, false, 1),
            (3276, false, 4),
            (3291, false, 0),
            (3306, false, 2),
            (3321, false, 0),
            (3336, false, 4),
            (3351, false, 2),
            (3366, false, 0),
            (3381, false, 1),
            (3411, false, 0),
            (3426, false, 1),
            (3441, false, 0),
            (3456, false, 2),
            (3486, false, 0),
        ],
    },
    MouthStream {
        body: 7,
        init_v20: 2,
        evs: &[
            (336, true, 2),
            (546, true, 0),
            (756, false, 1),
            (1116, false, 0),
            (1911, true, 2),
            (1911, false, 1),
            (1926, false, 0),
            (1941, false, 3),
            (1986, false, 0),
            (2406, false, 3),
            (2421, false, 2),
            (2436, false, 1),
            (2451, false, 4),
            (2466, false, 3),
            (2481, false, 0),
            (2736, false, 2),
            (2766, false, 0),
            (2781, false, 1),
            (2796, false, 2),
            (2811, false, 1),
            (2826, false, 2),
            (2841, false, 0),
            (2871, false, 3),
            (2886, false, 1),
            (2916, false, 3),
            (2931, false, 0),
            (2991, false, 1),
            (3936, false, 0),
            (3966, false, 1),
            (3981, false, 0),
            (4011, false, 3),
            (4026, false, 2),
            (4041, false, 0),
            (4716, true, 0),
            (4746, true, 2),
            (4746, false, 1),
            (4791, false, 0),
            (4911, false, 2),
            (4926, false, 0),
            (5766, true, 1),
        ],
    },
    MouthStream {
        body: 8,
        init_v20: 0,
        evs: &[
            (126, true, 0),
            (681, false, 4),
            (711, false, 3),
            (726, false, 0),
            (1026, true, 1),
            (1026, false, 4),
            (1041, false, 3),
            (1193, false, 1),
            (1251, false, 3),
            (1266, false, 4),
            (1281, false, 3),
            (1311, false, 1),
            (1326, false, 3),
            (1356, false, 2),
            (1371, false, 1),
            (1386, false, 3),
            (1401, false, 4),
            (1431, false, 1),
            (1446, false, 3),
            (1461, false, 2),
            (1566, false, 3),
            (1731, false, 1),
            (1746, false, 4),
            (1791, false, 2),
            (1806, false, 3),
            (1821, false, 1),
            (1836, false, 4),
            (1881, false, 2),
            (2211, false, 3),
            (2226, false, 2),
            (2256, false, 3),
            (2271, false, 1),
            (2631, false, 3),
            (2646, false, 2),
            (2661, false, 4),
            (3036, false, 2),
            (3051, false, 3),
            (3066, false, 4),
            (3561, true, 0),
            (3561, false, 2),
            (3576, false, 1),
            (3606, false, 3),
            (3621, false, 1),
            (3636, false, 3),
            (3651, false, 2),
            (3666, false, 0),
            (3786, false, 3),
            (3846, false, 0),
            (3876, true, 1),
            (3876, false, 3),
            (3891, false, 1),
            (4071, false, 4),
            (4116, false, 1),
            (4131, false, 2),
            (4146, false, 3),
            (4161, false, 1),
            (4176, false, 3),
            (4476, false, 4),
            (4491, false, 2),
            (4536, false, 3),
            (4551, false, 1),
            (4566, false, 3),
            (4971, false, 1),
            (5001, false, 3),
            (5016, false, 1),
            (5031, false, 2),
            (5061, false, 1),
            (5106, false, 2),
            (5181, false, 3),
            (5196, false, 1),
            (5211, false, 2),
            (5301, false, 3),
            (5316, false, 2),
            (5331, false, 4),
            (5346, false, 1),
            (5361, false, 2),
            (5391, false, 1),
            (5481, false, 2),
        ],
    },
    MouthStream {
        body: 10,
        init_v20: 2,
        evs: &[
            (1566, true, 2),
            (1596, false, 1),
            (1611, false, 0),
            (1626, false, 2),
            (1641, false, 1),
            (1656, false, 4),
            (1686, false, 0),
            (2001, false, 1),
            (2016, false, 2),
            (2031, false, 0),
            (2046, false, 2),
            (2061, false, 1),
            (2091, false, 0),
            (2121, false, 2),
            (2136, false, 3),
            (2151, false, 1),
            (2166, false, 0),
        ],
    },
];

/// philned census streams (the w40 census + the w45-foxmouth body-5
/// extension; bodies 1/4/5 — body 2 ABSENT, documented). Body 1's
/// (35,true,2) epoch arm is the W55 PHILMOUTH prepend (the golden locks
/// Ned's 1140 from the title-epoch start). (recomp
/// `mouth_data.rs::PHILNED` — verbatim.)
pub static PHILNED_STREAMS: &[MouthStream] = &[
    MouthStream {
        body: 1,
        init_v20: 2,
        evs: &[
            (35, true, 2),
            (155, true, 2),
            (905, true, 1),
            (905, false, 1),
            (920, false, 4),
            (950, false, 0),
            (980, false, 3),
            (1025, false, 0),
            (1190, false, 2),
            (1205, false, 0),
            (1235, false, 3),
            (1250, false, 2),
            (1265, false, 0),
            (1295, false, 2),
            (1310, false, 3),
            (1325, false, 1),
            (1355, false, 3),
            (1370, false, 0),
            (1475, false, 2),
            (1490, false, 0),
            (1505, false, 1),
            (1520, false, 0),
            (1535, false, 2),
            (1550, false, 0),
            (1835, false, 2),
            (1850, false, 4),
            (1865, false, 0),
            (1880, false, 2),
            (1910, false, 3),
            (1925, false, 0),
            (1955, false, 3),
            (1970, false, 4),
            (1985, false, 0),
            (2000, false, 4),
            (2015, false, 0),
            (2360, true, 2),
            (2360, false, 3),
            (2375, false, 0),
            (2420, false, 2),
            (2435, false, 3),
            (2450, false, 4),
            (2465, false, 0),
            (2900, true, 1),
            (2900, false, 1),
            (2915, false, 0),
            (2960, false, 3),
            (2975, false, 2),
            (2990, false, 1),
            (3005, false, 0),
            (3020, false, 1),
            (3035, false, 2),
            (3050, false, 3),
            (3065, false, 0),
            (3080, false, 1),
            (3095, false, 4),
            (3110, false, 1),
            (3125, false, 0),
            (3140, false, 3),
            (3170, false, 2),
            (3185, false, 4),
            (3200, false, 3),
            (3215, false, 0),
            (3455, false, 4),
            (3470, false, 0),
        ],
    },
    MouthStream {
        body: 4,
        init_v20: 0,
        evs: &[
            (155, true, 0),
            (1055, false, 1),
            (1070, false, 3),
            (1085, false, 4),
            (1130, false, 3),
            (1145, false, 1),
            (1385, true, 2),
            (1385, false, 3),
            (1430, false, 1),
            (1460, false, 0),
            (1595, false, 2),
            (1610, false, 3),
            (1625, false, 2),
            (1655, false, 0),
            (1685, true, 1),
            (1790, false, 4),
            (1940, true, 2),
            (2135, false, 1),
            (2150, false, 0),
            (2165, false, 2),
            (2180, false, 1),
            (2195, false, 3),
            (2225, false, 2),
            (2240, false, 1),
            (2255, false, 4),
            (2270, false, 0),
            (2480, false, 3),
            (2495, false, 1),
            (2510, false, 3),
            (2555, false, 1),
            (2930, false, 3),
            (3230, true, 0),
            (3260, false, 1),
            (3275, false, 2),
            (3305, false, 3),
            (3320, false, 2),
            (3350, false, 3),
            (3380, false, 4),
            (3395, false, 3),
        ],
    },
    MouthStream {
        body: 5,
        init_v20: 0,
        evs: &[
            (5840, true, 1),
            (5840, false, 3),
            (5855, false, 2),
            (5870, false, 1),
            (5885, false, 0),
            (5900, false, 1),
            (5915, false, 0),
            (5930, false, 2),
            (5945, false, 3),
            (5960, false, 1),
            (5975, false, 0),
            (5990, false, 1),
            (6005, false, 0),
            (6035, false, 1),
            (6050, false, 4),
            (6065, false, 3),
            (6095, false, 2),
            (6140, false, 0),
            (6260, false, 2),
            (6275, false, 4),
            (6290, false, 1),
            (6305, false, 0),
            (6320, false, 2),
            (6335, false, 0),
        ],
    },
];

/// The play-keyed census stream selection (the recomp `profile_for`
/// play-keyed shape; `None` = the frozen paths byte-exact).
pub fn census_streams(name: &str) -> Option<&'static [MouthStream]> {
    if name.contains("jjfood") {
        Some(JJFOOD_STREAMS)
    } else if name.contains("philned") {
        Some(PHILNED_STREAMS)
    } else {
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn arm(start: u16, end: u16) -> MouthArm {
        MouthArm::uniform(6, start, end)
    }

    #[test]
    fn outside_the_window_is_none() {
        let a = arm(930, 1035);
        assert_eq!(mouth_viseme_at(&a, 929), None, "before the window");
        assert_eq!(mouth_viseme_at(&a, 1035), None, "end is exclusive");
        assert_eq!(mouth_viseme_at(&a, 2000), None);
    }

    #[test]
    fn gary_p2_opens_at_the_window_start_and_alternates() {
        // Law table: 7 words × 15 ticks over [930,1035). The readout §4
        // golden table is o c o c o o c — the uniform law diverges at
        // 1005/1020 (the audio-viseme gap [VERIFY] #1, closed per-phoneme
        // under injection — module header).
        let mut a = arm(930, 1035);
        a.text = "Gary stop that!".to_string(); // 3 words → 35-tick slots
        let got: Vec<u8> = (930..=1020)
            .step_by(15)
            .map(|t| mouth_viseme_at(&a, t).unwrap())
            .collect();
        assert_eq!(got, vec![2, 2, 2, 0, 0, 2, 2], "3 words → 35-tick slots");
    }

    #[test]
    fn matt_p6_uniform_word_slots() {
        // P6: 22 words over [1470,1710) → span 10; OPEN on even slots.
        // Golden §4 measured 1485 o, 1501 o2, 1515 o, 1530 c, 1545 o2 —
        // the uniform law matches 1515 only (1/5); the per-phoneme stream
        // replaces it under injection.
        let mut a = MouthArm::uniform(3, 1470, 1710);
        // P6's own text: 22 words → 10-tick slots (the arm's text law).
        a.text = "We got word that some crazy doctor is making a new gun, it is going to be really big.".to_string();
        // 19 words over 240 ticks → 12-tick slots (the text's own count).
        assert_eq!(mouth_viseme_at(&a, 1485), Some(0), "slot 1");
        assert_eq!(mouth_viseme_at(&a, 1501), Some(2), "slot 2");
        assert_eq!(mouth_viseme_at(&a, 1515), Some(0), "slot 3");
        assert_eq!(mouth_viseme_at(&a, 1530), Some(0), "slot 5");
        assert_eq!(mouth_viseme_at(&a, 1545), Some(2), "slot 6");
    }

    #[test]
    fn school_window_uses_the_para_text_word_count() {
        // P13 "Hey man, what's going on?" = 5 words over [3675,3765) →
        // 18-tick slots; the mouth opens at the window start.
        let mut a = MouthArm::uniform(3, 3675, 3765);
        a.text = "Hey man, what's going on?".to_string(); // 5 words
        assert_eq!(mouth_viseme_at(&a, 3675), Some(2), "slot 0 = open");
        assert_eq!(mouth_viseme_at(&a, 3693), Some(0), "90/5 = 18-tick slots");
        assert_eq!(mouth_viseme_at(&a, 3711), Some(2));
    }

    #[test]
    fn mouth_cel_rides_the_base_including_the_plus50_arm() {
        // asm `1050:1e3b`: the base carries the +50 arm, so the mouth band
        // resolves inside the SAME family (Matt facing 1 → 13182, which
        // exists in ACTORS2 — band census 80-94 = the +50 mouth twins).
        // Set 0 = the corpus default (unmapped mood); set 2 = Gary's
        // measured w2 at his demo moods (law 9).
        assert_eq!(mouth_cel_id(16400, 0, 2), 16432);
        assert_eq!(mouth_cel_id(13400, 0, 2), 13432);
        assert_eq!(mouth_cel_id(13150, 0, 2), 13182);
        assert_eq!(mouth_cel_id(16400, 2, 2), 16442, "Gary mood 7 set 2 (law 9)");
    }

    #[test]
    fn the_viseeme_jump_table_matches_the_binary_dispatch() {
        // The 42-word table at MAIN16 seg-1050 file 0x1ae00+0x817,
        // transcribed row-for-row (module header). Spot rows from every si
        // bank + the >41 default.
        assert_eq!(viseme_si_of_class(0), 0); // ' '
        assert_eq!(viseme_si_of_class(18), 0); // AH — the closed row
        assert_eq!(viseme_si_of_class(31), 0); // EY — the closed row
        assert_eq!(viseme_si_of_class(9), 2); // IY
        assert_eq!(viseme_si_of_class(11), 2); // IH
        assert_eq!(viseme_si_of_class(33), 1); // AY
        assert_eq!(viseme_si_of_class(41), 1); // UW
        assert_eq!(viseme_si_of_class(13), 4); // EH
        assert_eq!(viseme_si_of_class(15), 4); // AE
        assert_eq!(viseme_si_of_class(17), 1); // AA
        assert_eq!(viseme_si_of_class(23), 3); // AX
        assert_eq!(viseme_si_of_class(25), 1); // ER
        assert_eq!(viseme_si_of_class(41 + 1), 4, ">41 = the engine default si");
        assert_eq!(viseme_si_of_class(65), 4, "S — out-of-band, engine default");
    }

    #[test]
    fn scaling_is_proportional_and_hold_preserving() {
        // 100ms closed, 100ms consonant hold, 300ms open → span 20: the
        // closed slice owns [0,4), the hold consumes time, the open slice
        // opens at (200×20)/500 = 8.
        let ph = scale_stream(&[(100, Some(0)), (100, None), (300, Some(2))], 20)
            .expect("scales");
        assert_eq!(ph, vec![
            MouthPhoneme { offset: 0, si: 0 },
            MouthPhoneme { offset: 8, si: 2 },
        ]);
        let a = MouthArm {
            slot: 6,
            start: 100,
            end: 120,
            phonemes: Some(ph),
            text: String::new(),
        };
        assert_eq!(mouth_viseme_at(&a, 100), Some(0), "slice 0 at the start");
        assert_eq!(mouth_viseme_at(&a, 104), Some(0), "hold to the next slice");
        assert_eq!(mouth_viseme_at(&a, 105), Some(0), "the hold never redraws");
        assert_eq!(mouth_viseme_at(&a, 108), Some(2), "slice 1");
        assert_eq!(mouth_viseme_at(&a, 119), Some(2), "end exclusive");
        assert_eq!(mouth_viseme_at(&a, 120), None);
    }

    #[test]
    fn zero_total_or_zero_span_falls_back() {
        assert_eq!(scale_stream(&[(0, Some(2))], 10), None);
        assert_eq!(scale_stream(&[(100, Some(2))], 0), None);
        assert_eq!(scale_stream(&[], 10), None);
        assert_eq!(scale_stream(&[(100, None)], 10), None, "holds only = no stream");
    }

    #[test]
    fn the_phoneme_timeline_delivers_vowel_rows_only() {
        // "Hello" → the LTS spells a vowel stream; every DELIVERED slice
        // must carry a jump-table si, and consonant spans must not create
        // slices of their own (they ride the vowel holds).
        let ph = phoneme_timeline("Hello", 90);
        let ph = ph.expect("Hello phonemizes");
        assert!(!ph.is_empty(), "vowel slices exist");
        for p in &ph {
            // Every delivered si is one of the five engine rows.
            assert!(p.si <= 4, "si {} out of the viseme band", p.si);
        }
        // Deterministic: the same text scales identically.
        assert_eq!(phoneme_timeline("Hello", 90), Some(ph));
    }

    #[test]
    fn digits_fall_back_to_the_uniform_law() {
        // The number stage is unported in hwh-tts — "Atomizer 2000" must
        // refuse (honest error) and the timeline must fall back to None.
        assert_eq!(phoneme_timeline("Atomizer 2000", 100), None);
    }
}
