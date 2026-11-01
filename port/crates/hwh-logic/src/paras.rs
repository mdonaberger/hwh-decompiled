// law: the DEMO PARA-WINDOW table (readout 004 §2, 2026-10-31) — the
// measured caption/speech window of every para, embedded as data. The
// playback clock paces off the ParaToken speech APIs in MAIN16 seg 1158
// (`GetSpeechDuration @ 1158:2f79`, `UpdateSpeech @ 1158:3080`, playback
// pump `PumpTick @ 1158:2daa`); the duration SOURCE behind it is the SV
// soft-voice layer (SVTTS.dll — 5 unnamed exports, PLAN.md:282), which
// NEVER SHIPPED in the ISO (PLAN.md:235). The standing absent-DLL
// doctrine (PLAN.md Phase 3) rules the port's move exactly:
//
//   "carry measured data openly, print its provenance, validate on
//    reproduction %, never fit row-by-row."
//
// The measured data IS durations.json's 19 frame-windowed segments (the
// 2026-10-12 re-bind); windows here are `start_seconds × 30`, `end_seconds
// × 30` (the "tick = 30 x seconds" note), copied verbatim from readout 004
// §2 — not re-derived. This table's reproduction validation (readout 004
// §2/§3, measured against the golden capture):
//   * 12/12 paras with caption-LUT pages: first page start == window start
//     EXACTLY;
//   * 8/8 stage-op onsets: every golden op-18 scene change lands at the
//     preceding para's window END exactly (1035/1470/2025/2445/2715/2865/
//     3135), the decisive case 2865 = P11.end landing 15 ticks BEFORE
//     P12.start — the law is "para end", not "next para start".
// The open laws stay open, verbatim from captions.rs/readout 004:
//   [VERIFY] the paging law (when a para wraps, which words per page) is
//   audio-driven (SVTTS word timing) and NOT derivable from the
//   event-driven capture — per-para uniform or derived paging must never
//   replace the caption page LUT.
//   [VERIFY] op-5 channel semantics (readout 003 §2.7 NOT-grounded #4):
//   sound 1122 = 45 ticks reproduces the one gated title; 1123 clearly
//   does not serialize (45+39 ≠ 45), so sounds pace nothing else.
#![allow(dead_code)]

/// One para's measured replay window [start, end) in ticks, bound to the
/// para by text identity (`key`, whitespace-normalized — `normalize_para_text`).
pub struct ParaWindow {
    /// durations.json segment index (1-based, its own numbering).
    pub seg: u16,
    /// Window start, seconds × 30 (frozen oracle).
    pub start: u16,
    /// Window end, seconds × 30 (frozen oracle).
    pub end: u16,
    /// The para's normalized text (the identity key).
    pub key: &'static str,
}

/// The 19 demo windows in stream order (P1 = the narrator, which has NO
/// op-7 — its text rides the op-9 title line and binds nothing; the entry
/// documents segment 1). P13–P19 are the school conversation — their
/// caption pages are not transcribed in the port page LUT (zero G2.1
/// impact, readout 004 §8), but their op-7s DO bind these windows.
pub const PARA_WINDOWS: &[ParaWindow] = &[
    ParaWindow { seg: 19, start: 315, end: 885, key: "Gary's parents just left for the evening and he thought this might be the perfect time to take care of some important business. The school dance was in two days and he still hadn't gotten up the nerve to ask Lilly to be his date. This is the phone call he had been dreading for days." },
    ParaWindow { seg: 18, start: 930, end: 1035, key: "Hello, is this Lilly? This is Gary." },
    ParaWindow { seg: 17, start: 1095, end: 1200, key: "Oh, hi Gary. What's up?" },
    ParaWindow { seg: 16, start: 1200, end: 1335, key: "I was...uh, just wondering, uh... if you would like to..." },
    ParaWindow { seg: 15, start: 1335, end: 1470, key: "Could you hold on for a minute Gary, I have another call." },
    ParaWindow { seg: 14, start: 1470, end: 1710, key: "Hey, Lilly? This is Matt. I was calling to see if you wanted to come to the dance with me on Saturday." },
    ParaWindow { seg: 13, start: 1710, end: 1800, key: "Matt!!? I'd love to!" },
    ParaWindow { seg: 12, start: 1800, end: 2025, key: "Great, babe. Saturday I'll pick you up at seven. See you at school tomorrow. Bye." },
    ParaWindow { seg: 11, start: 2025, end: 2445, key: "Bye! Gary, you still there? I have great news! Matt just asked me to the dance! This is wonderful, I've liked him forever!" },
    ParaWindow { seg: 10, start: 2445, end: 2715, key: "Oh. Well, I was just calling to ask for the homework in math." },
    ParaWindow { seg: 9, start: 2715, end: 2865, key: "I don't know, I don't do my homework. Call someone else." },
    ParaWindow { seg: 8, start: 2880, end: 3135, key: "Bye. Who does that Matt think he is. He knew I was going to ask Lilly out. He makes me so mad!" },
    ParaWindow { seg: 7, start: 3675, end: 3765, key: "Hey man, what's going on?" },
    ParaWindow { seg: 6, start: 3765, end: 3945, key: "You should know! You stole Lilly! You are my friend, why would you do that?" },
    ParaWindow { seg: 5, start: 3945, end: 4095, key: "Hey man, I'm sorry. I didn't know it was so important." },
    ParaWindow { seg: 4, start: 4095, end: 4230, key: "Okay, we're cool. I just want to stay friends." },
    ParaWindow { seg: 3, start: 4230, end: 4260, key: "Me too!" },
    ParaWindow { seg: 2, start: 4260, end: 4605, key: "Oh, by the way. As long as we're still friends, I think I should tell you that I signed you up to clean out the rat cages in biology class. I'll see you later." },
    ParaWindow { seg: 1, start: 4710, end: 4830, key: "Let's see how much he likes peanut butter in his track shoes." },
];

/// The para-text identity normalization: control characters draw nothing
/// (the single-line display law — `\r`, `\0`); whitespace runs collapse to
/// one space; leading/trailing whitespace drops. The op-17 surface words
/// are interpolated BEFORE this runs (readout 004 §1: the surface form is
/// the displayed form; 18/18 exact identity verified against durations.json).
pub fn normalize_para_text(text: &str) -> String {
    let mut out = String::with_capacity(text.len());
    let mut pending_space = false;
    for c in text.chars() {
        if c.is_control() {
            continue;
        }
        if c.is_whitespace() {
            pending_space = !out.is_empty();
        } else {
            if pending_space {
                out.push(' ');
                pending_space = false;
            }
            out.push(c);
        }
    }
    out
}

/// Text-identity lookup: the window whose key equals the normalized para
/// text, if any. A miss is lawful (the demo's empty beat para `<< 7 6 >>
/// << 5 822 >>` carries no text) and must be reported by the caller —
/// never silently ordered-fallback.
pub fn para_window(para_text: &str) -> Option<&'static ParaWindow> {
    let key = normalize_para_text(para_text);
    PARA_WINDOWS.iter().find(|w| w.key == key)
}

/// Every baked window (test fixtures + the executor's anchors).
pub fn all_windows() -> impl Iterator<Item = &'static ParaWindow> {
    PARA_WINDOWS.iter()
}

/// The shortest baked window (the demo's own pace floor — the fallback
/// duration law for a para that misses text identity).
pub fn min_window_len() -> u16 {
    PARA_WINDOWS
        .iter()
        .map(|w| w.end - w.start)
        .min()
        .unwrap_or(0)
}

/// A runtime para-window table parsed from a durations.json oracle (any
/// play). Same law as the baked demo table: windows are the oracle's
/// `start`/`end` seconds × 30, bound by text identity through the same
/// `normalize_para_text`. Built only via `from_durations_json`; the
/// provenance string is carried so every consumer can print the
/// absent-SVTTS doctrine line (PLAN.md Phase 3).
#[derive(Debug, Clone, Default)]
pub struct RuntimeWindows {
    /// (seg_index_for_printing, start_tick, end_tick, normalized_key)
    pub segs: Vec<(usize, u16, u16, String)>,
    /// Provenance: the oracle path + segment count, for the doctrine print.
    pub provenance: String,
}

impl RuntimeWindows {
    /// Parse a durations.json (schema: top object with a `segments` array
    /// of `{text, start, end, ...}` objects; times in seconds). Ticks =
    /// `round(seconds × 30)` (the readout-004 tick law). Refuses anything
    /// off-schema — an oracle is data, never a guess.
    pub fn from_durations_json(input: &str, source_path: &str) -> Result<RuntimeWindows, String> {
        let v = crate::json::parse(input)?;
        let segs_json = v
            .get("segments")
            .and_then(|s| s.as_arr())
            .ok_or("durations.json: missing \"segments\" array")?;
        let mut segs = Vec::with_capacity(segs_json.len());
        for (i, seg) in segs_json.iter().enumerate() {
            let text = seg
                .get("text")
                .and_then(|t| t.as_str())
                .ok_or_else(|| format!("durations.json: segment {} missing \"text\"", i + 1))?;
            let start = seg
                .get("start")
                .and_then(|n| n.as_f64())
                .ok_or_else(|| format!("durations.json: segment {} missing \"start\"", i + 1))?;
            let end = seg
                .get("end")
                .and_then(|n| n.as_f64())
                .ok_or_else(|| format!("durations.json: segment {} missing \"end\"", i + 1))?;
            let (start, end) = ((start * 30.0).round(), (end * 30.0).round());
            if !(0.0..=65535.0).contains(&start) || !(0.0..=65535.0).contains(&end) {
                return Err(format!(
                    "durations.json: segment {} window out of u16 tick range",
                    i + 1
                ));
            }
            segs.push((i + 1, start as u16, end as u16, normalize_para_text(text)));
        }
        let provenance = format!(
            "{} windows ×30 from {} (absent-SVTTS LUT replay — SVTTS.dll never shipped; measured data carried openly per PLAN.md Phase 3)",
            segs.len(),
            source_path
        );
        Ok(RuntimeWindows { segs, provenance })
    }

    /// Text-identity lookup: the window whose normalized key equals the
    /// normalized para text. A miss is lawful (report, never fallback).
    pub fn find(&self, para_text: &str) -> Option<(u16, u16)> {
        let key = normalize_para_text(para_text);
        self.segs
            .iter()
            .find(|(_, _, _, k)| *k == key)
            .map(|&(_, s, e, _)| (s, e))
    }

    /// The shortest window length in this oracle — the play's own pace
    /// floor, the fallback duration for a para that missed text identity
    /// (ticket 001: zero-time lines are a BUG; the floor is the play's own
    /// measured shortest window, never a constant).
    pub fn min_len(&self) -> u16 {
        self.segs
            .iter()
            .map(|&(_, s, e, _)| e.wrapping_sub(s))
            .filter(|&d| d > 0)
            .min()
            .unwrap_or(0)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn keys_are_normalized_by_the_same_law() {
        // A key that is not a fixpoint of the normalization would silently
        // unbind its para.
        for w in PARA_WINDOWS {
            assert_eq!(
                normalize_para_text(w.key),
                w.key,
                "seg {} key is not normalized",
                w.seg
            );
        }
    }

    #[test]
    fn op17_surface_interpolation_binds_the_para() {
        // The raw para text as the walk accumulates it: Text spans around
        // the op-17 command, surface word ("minute\s\0" → "minute ")
        // interpolated at the command position — demo P5. The trailing
        // space of the surface plus the next span's leading space leaves
        // the double space the normalization collapses.
        let accumulated = "Could you hold on for a minute  Gary, I have another call.\r\r";
        assert_eq!(
            para_window(accumulated).map(|w| (w.seg, w.start, w.end)),
            Some((15, 1335, 1470)),
            "P5 binds through the op-17 seam (whitespace collapse)"
        );
    }

    #[test]
    fn empty_and_unknown_texts_miss() {
        assert!(para_window("").is_none(), "the empty beat para is unbound");
        assert!(para_window("   \r\n ").is_none());
        assert!(para_window("not a demo para").is_none());
    }

    #[test]
    fn windows_match_the_readout004_frozen_table() {
        // The ×30 arithmetic spot-checked against durations.json seconds
        // (the table itself is copied, not re-derived — module header).
        let p11 = PARA_WINDOWS.iter().find(|w| w.seg == 9).unwrap();
        assert_eq!((p11.start, p11.end), (2715, 2865), "90.5–95.5 s");
        let p12 = PARA_WINDOWS.iter().find(|w| w.seg == 8).unwrap();
        assert_eq!((p12.start, p12.end), (2880, 3135), "96.0–104.5 s");
        let p19 = PARA_WINDOWS.iter().find(|w| w.seg == 1).unwrap();
        assert_eq!((p19.start, p19.end), (4710, 4830), "157.0–161.0 s");
        assert_eq!(PARA_WINDOWS.len(), 19);
    }
}
