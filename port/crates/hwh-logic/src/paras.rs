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

/// One INJECTED speech duration (ticket L2): a para's REAL speech length in
/// ticks, measured off the synthesized WAV by the executor tick law
/// floor(frames × 30 / rate) — `SynthAudio::duration_ticks` (voice.rs), the
/// same law as every sound resource. `key` is the normalized para text (the
/// same identity law as the LUT); `file` is the cache path (provenance,
/// printed — never a silent row).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct InjectedDuration {
    /// Normalized para text (the identity key).
    pub key: String,
    /// The voice identity the WAV was synthesized with — the manifest's
    /// voice column verbatim. For the SV engine this is the character's
    /// `Char:` voiceType (the decomp personality pass-through, ticket 000:
    /// MAIN16 seg 1130:063e-0642 pushes it verbatim to SVSetPersonality).
    /// The (text, voice) PAIR is the cue identity — the same text under
    /// two voices is two distinct audios sharing one walk identity.
    pub voice: u8,
    /// REAL speech duration in ticks (> 0 — zero-time lines are a BUG,
    /// ticket 001; the manifest loader rejects 0).
    pub ticks: u16,
    /// The WAV's cache path (provenance).
    pub file: String,
}

/// One injected binding row (ticket L2 as extended by ticket 000):
/// `(marker_window, key, voice, ticks, file)` — the marker pair the walk
/// binds, the normalized text identity, the `Char:` voiceType the WAV was
/// synthesized with, the REAL duration in ticks, and the cache path.
pub type InjectedRow = ((u16, u16), String, u8, u16, String);

/// The injection marker band: synthesized marker windows live at starts
/// `MARKER_BASE + i` so a marker pair can never equal a real (capture-grid)
/// window pair — `with_injections` refuses any base window whose start
/// reaches the band (deterministic refusal, never a collision guess).
/// Capacity: entries must satisfy `MARKER_BASE + i + ticks <= u16::MAX`
/// (an error past it — split the cache).
pub const MARKER_BASE: u16 = 60_000;

/// The ERRATA sentinel band (ticket A3): errata marker windows live at
/// starts `ERRATA_BASE + i` — a band DISJOINT from the injection band so a
/// marker pair can never collide across the two overlays, and both bands
/// sit above any real (seconds×30) oracle window a corpus play can bind.
/// `with_errata` refuses any base window whose start reaches the band.
pub const ERRATA_BASE: u16 = 55_000;

/// One ERRATA row's measured binding (ticket A3): a para whose WALK-SURFACE
/// identity misses BOTH the LUT text lookup and the injection table (e.g.
/// an op-17 surface word the golden transcription dropped), bound to the
/// REAL speech duration measured off its cache WAV by the loader — the
/// tick count is never carried in the sidecar, so it cannot be invented.
/// `key` is the normalized walk-surface text; `source_key` is the
/// normalized transcription identity the measurement belongs to (the LUT /
/// manifest key — provenance, printed); `file` is the cache path.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ErrataDuration {
    /// Normalized walk-surface text (the identity that MISSES the LUT).
    pub key: String,
    /// Normalized transcription identity (the LUT/manifest key the WAV was
    /// synthesized from).
    pub source_key: String,
    /// REAL speech duration in ticks (> 0 — zero-time lines are a BUG),
    /// measured off `file` by the loader (floor(frames×30/rate)).
    pub ticks: u16,
    /// The WAV's cache path (provenance).
    pub file: String,
}

/// One row of the errata sidecar TSV as parsed (`parse_errata_tsv`): the
/// raw text columns, before WAV measurement. `surface` and `source` are
/// normalized here (the identity law); `file` stays as written (the bins
/// resolve it against their cache dir).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ErrataSidecarRow {
    pub surface: String,
    pub source: String,
    pub file: String,
}

/// THE ERRATA SIDECAR CONTRACT (ticket A3): one corrected para per line,
/// `surface<TAB>source<TAB>file` — `#` comments and blank lines skipped
/// (the manifest convention). `surface` is the walk-surface text (what the
/// walk accumulates, op-17 words interpolated); `source` is the
/// transcription identity the measurement belongs to (the durations.json /
/// manifest key — usually the truncated page text the golden transcriber
/// keyed the segment on); `file` is the cache WAV the loader measures
/// (resolved against `--tts-dir`). A pure string law: no fs, no WAV — the
/// bins own the measurement (ticks are NEVER carried in the sidecar).
pub fn parse_errata_tsv(body: &str) -> Result<Vec<ErrataSidecarRow>, String> {
    let mut rows = Vec::new();
    for (n, raw) in body.lines().enumerate() {
        let line = raw.trim_end_matches(['\r']);
        if line.trim().is_empty() || line.trim_start().starts_with('#') {
            continue;
        }
        let f: Vec<&str> = line.split('\t').collect();
        if f.len() != 3 {
            return Err(format!(
                "errata row {}: expected surface<TAB>source<TAB>file ({} field(s) got)",
                n + 1,
                f.len()
            ));
        }
        if f[0].trim().is_empty() {
            return Err(format!("errata row {}: empty surface text", n + 1));
        }
        if f[1].trim().is_empty() {
            return Err(format!("errata row {}: empty source identity", n + 1));
        }
        if f[2].trim().is_empty() {
            return Err(format!("errata row {}: empty cache file", n + 1));
        }
        rows.push(ErrataSidecarRow {
            surface: normalize_para_text(f[0]),
            source: normalize_para_text(f[1]),
            file: f[2].trim().to_string(),
        });
    }
    Ok(rows)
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
    /// The injected bindings (ticket L2): (marker_window, key, voice,
    /// ticks, file) in injection order. `marker_window` is the
    /// sentinel-band pair the walk binds for that para (`find` returns
    /// it); the executor's `Timeline::set_duration_injections` map
    /// consumes it via [`RuntimeWindows::injection_map`] and rebases the
    /// window onto the line's arrival. Empty = pure LUT replay
    pub injected: Vec<InjectedRow>,
    /// The ERRATA overlay (ticket A3): sidecar-measured bindings for paras
    /// whose walk-surface identity misses both the LUT lookup and the
    /// injection table. Rows carry their own sentinel band
    /// ([`ERRATA_BASE`]); `find` reaches them through `segs` (appended
    /// after the oracle's own rows), the rebase map flows through
    /// [`RuntimeWindows::errata_map`]. Empty unless a sidecar was loaded.
    pub errata: Vec<ErrataRow>,
    /// OPEN rows (`"end": null` in a durations.json — the bioclass law):
    /// `(seg_index, measured_start_tick, normalized_key)`. A start-only
    /// measurement: NEVER in `segs` (no window invented); the voicing
    /// pre-pass counts an open row as measured-spoken and the injection
    /// path gives the line its real length at the sequential arrival.
    pub open: Vec<(usize, u16, String)>,
}

/// One bound ERRATA row (ticket A3): the marker pair `find` returns, the
/// measured ticks, and the provenance pair (the walk-surface key + the
/// transcription identity the measurement belongs to).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ErrataRow {
    pub marker: (u16, u16),
    pub key: String,
    pub ticks: u16,
    pub file: String,
    pub source_key: String,
}

impl RuntimeWindows {
    /// Parse a durations.json (schema: top object with a `segments` array
    /// of `{text, start, end, ...}` objects; times in seconds). Ticks =
    /// `round((seconds − playback_start_s) × 30)` (the readout-004 tick
    /// law with the PARITY-1 click offset restored: the golden capture's
    /// `playback_start_s` is the VIDEO time of the click — play tick 0 —
    /// so the oracle's video-anchored seconds shift onto the walk's
    /// play-anchored clock; the freeze law's `sec_to_tick` minus its
    /// capture-start constant. Every session file except bioclass carries
    /// `playback_start_s: 0`, so this is a no-op for the whole corpus and
    /// the demo zero-delta gate). Refuses anything off-schema — an oracle
    /// is data, never a guess.
    ///
    /// OPEN rows (bioclass law, 2026-11-05): the measurement may carry
    /// `"end": null` — the session's own statement that the line's start
    /// was measured but its end was not (the bioclass capture's final
    /// caption never left the screen before the recording ended). An open
    /// row binds its START only: it lands in [`RuntimeWindows::open`]
    /// (consulted by [`RuntimeWindows::find_open`]) and NEVER in `segs`
    /// (no window is invented); when a live engine voices the line, the
    /// injection path gives it its real length at the sequential arrival.
    pub fn from_durations_json(input: &str, source_path: &str) -> Result<RuntimeWindows, String> {
        let v = crate::json::parse(input)?;
        let playback_start_s = match v.get("playback_start_s") {
            None => 0.0,
            Some(n) => n
                .as_f64()
                .ok_or("durations.json: \"playback_start_s\" is not a number")?,
        };
        let segs_json = v
            .get("segments")
            .and_then(|s| s.as_arr())
            .ok_or("durations.json: missing \"segments\" array")?;
        let mut segs = Vec::with_capacity(segs_json.len());
        let mut open = Vec::new();
        for (i, seg) in segs_json.iter().enumerate() {
            let text = seg
                .get("text")
                .and_then(|t| t.as_str())
                .ok_or_else(|| format!("durations.json: segment {} missing \"text\"", i + 1))?;
            let start = seg
                .get("start")
                .and_then(|n| n.as_f64())
                .ok_or_else(|| format!("durations.json: segment {} missing \"start\"", i + 1))?;
            let end_field = seg
                .get("end")
                .ok_or_else(|| format!("durations.json: segment {} missing \"end\"", i + 1))?;
            let start_ticks = ((start - playback_start_s) * 30.0).round();
            if !(0.0..=65535.0).contains(&start_ticks) {
                return Err(format!(
                    "durations.json: segment {} window out of u16 tick range",
                    i + 1
                ));
            }
            let end_ticks = match end_field.as_f64() {
                Some(end) => Some(((end - playback_start_s) * 30.0).round()),
                None if matches!(end_field, crate::json::Value::Null) => None,
                None => {
                    return Err(format!(
                        "durations.json: segment {} \"end\" is neither a number nor null",
                        i + 1
                    ));
                }
            };
            match end_ticks {
                Some(end) => {
                    if !(0.0..=65535.0).contains(&end) {
                        return Err(format!(
                            "durations.json: segment {} window out of u16 tick range",
                            i + 1
                        ));
                    }
                    segs.push((i + 1, start_ticks as u16, end as u16, normalize_para_text(text)));
                }
                None => open.push((i + 1, start_ticks as u16, normalize_para_text(text))),
            }
        }
        let mut provenance = format!(
            "{} windows ×30 from {} (absent-SVTTS LUT replay — SVTTS.dll never shipped; measured data carried openly per PLAN.md Phase 3)",
            segs.len(),
            source_path
        );
        if !open.is_empty() {
            provenance.push_str(&format!(
                "; {} OPEN row(s) (\"end\": null — start measured, length from the voiced engine at the sequential arrival)",
                open.len()
            ));
        }
        Ok(RuntimeWindows {
            segs,
            provenance,
            injected: Vec::new(),
            errata: Vec::new(),
            open,
        })
    }

    /// The baked demo table as a runtime table (the LUT-remains-default
    /// base for [`RuntimeWindows::with_injections`]: an injection on the
    /// demo keeps every non-injected para on its measured golden window —
    /// the same windows the executor's baked fallback resolves).
    pub fn baked() -> RuntimeWindows {
        let segs = PARA_WINDOWS
            .iter()
            .map(|w| (w.seg as usize, w.start, w.end, w.key.to_string()))
            .collect();
        RuntimeWindows {
            segs,
            provenance: format!(
                "{} baked demo windows (readout 004 §2 — absent-SVTTS LUT replay)",
                PARA_WINDOWS.len()
            ),
            injected: Vec::new(),
            errata: Vec::new(),
            open: Vec::new(),
        }
    }

    /// An open row's measured start (ticks), by text identity. An open row
    /// binds a START only — see [`RuntimeWindows::open`]. `None` = the
    /// para has no start-only measurement either (fully unmeasured).
    pub fn find_open(&self, para_text: &str) -> Option<u16> {
        let key = normalize_para_text(para_text);
        self.open
            .iter()
            .find(|(_, _, k)| *k == key)
            .map(|&(_, s, _)| s)
    }

    /// THE ERRATA OVERLAY (ticket A3): bind paras whose WALK-SURFACE
    /// identity misses both the LUT text lookup and the injection table to
    /// their REAL cache-measured durations. Consulted AFTER the LUT
    /// text-identity lookup (each row appends a `segs` entry whose key is
    /// the surface identity — `find` can only reach it on a miss) and
    /// BEFORE the floor (a bound row never floors). The row's marker pair
    /// lives in the [`ERRATA_BASE`] band — disjoint from the injection
    /// band — so the executor's rebase law treats it exactly like an
    /// injection marker: window = (voice open, voice open + ticks), the
    /// para's blocking IS its real audio.
    ///
    /// Every tick arrives MEASURED (the loader floors frames×30/rate off
    /// the cited WAV); a row is never invented. Errors (never guess): a
    /// zero-tick row, an empty identity, a row whose surface key ALREADY
    /// binds (the LUT or an earlier row covers it — redundant), a row
    /// whose identity equals its own source identity (the injection path
    /// covers that para), a duplicate surface key, a base window inside
    /// the errata band, or the band exhausted.
    pub fn with_errata(
        mut self,
        rows: &[ErrataDuration],
        source: &str,
    ) -> Result<RuntimeWindows, String> {
        if self.segs.iter().any(|&(_, s, _, _)| s >= ERRATA_BASE) {
            return Err(format!(
                "errata refused: a base window starts at/above the errata band {}",
                ERRATA_BASE
            ));
        }
        for (i, d) in rows.iter().enumerate() {
            if d.ticks == 0 {
                return Err(format!(
                    "errata refused: row {} has a 0-tick duration (zero-time lines are a BUG): {}",
                    i + 1,
                    d.file
                ));
            }
            if d.key.is_empty() {
                return Err(format!("errata refused: row {} has empty surface identity: {}", i + 1, d.file));
            }
            if d.key == d.source_key {
                return Err(format!(
                    "errata refused: row {} surface == source identity (the cache manifest already binds this para through the injection path): {}",
                    i + 1,
                    d.file
                ));
            }
            if self.segs.iter().any(|(_, _, _, k)| *k == d.key) {
                return Err(format!(
                    "errata refused: row {} surface identity already binds (LUT or an earlier errata row covers it): {}",
                    i + 1,
                    d.file
                ));
            }
            let start = ERRATA_BASE.wrapping_add(i as u16);
            let end = start.wrapping_add(d.ticks);
            if end < start || end >= MARKER_BASE {
                return Err(format!(
                    "errata refused: band exhausted/intruded at row {} ({} ticks) — split the sidecar",
                    i + 1,
                    d.ticks
                ));
            }
            self.segs.push((i + 1, start, end, d.key.clone()));
            self.errata.push(ErrataRow {
                marker: (start, end),
                key: d.key.clone(),
                ticks: d.ticks,
                file: d.file.clone(),
                source_key: d.source_key.clone(),
            });
        }
        if !rows.is_empty() {
            self.provenance = format!(
                "{}; errata {} row(s) from {} (surface identities the oracle transcription misses — durations measured off the cache, never invented)",
                self.provenance,
                rows.len(),
                source
            );
        }
        Ok(self)
    }

    /// The executor's errata map: errata marker window → REAL duration
    /// ticks (`Timeline::set_duration_errata`). Empty = no sidecar.
    pub fn errata_map(&self) -> std::collections::BTreeMap<(u16, u16), u16> {
        self.errata
            .iter()
            .map(|r| (r.marker, r.ticks))
            .collect()
    }

    /// The duration-INJECTION table (ticket L2): REAL speech durations
    /// (synthesized WAVs) replace the LUT window length for their paras.
    /// Returns a new table where each injected para resolves (`find`) to a
    /// sentinel-band MARKER window `(MARKER_BASE + i, MARKER_BASE + i +
    /// ticks)` — the pair is unique per entry and can never equal a real
    /// window — and every other para resolves to its base window UNCHANGED
    /// (the LUT remains the default). The executor rebases a marker onto
    /// the line's sequential arrival: window = (arrival, arrival + ticks)
    /// — mouths, caption windows and blocking follow the real audio.
    ///
    /// `base` = the play's LUT (a runtime oracle or None = the baked demo
    /// table). Errors (never guess): duplicate keys, a zero-tick entry, a
    /// base window inside the marker band, or the band exhausted.
    pub fn with_injections(
        base: Option<&RuntimeWindows>,
        inj: &[InjectedDuration],
        source: &str,
    ) -> Result<RuntimeWindows, String> {
        let mut out = match base {
            Some(b) => b.clone(),
            None => RuntimeWindows::baked(),
        };
        if out.segs.iter().any(|&(_, s, _, _)| s >= MARKER_BASE) {
            return Err(format!(
                "injection refused: a base window starts at/above the marker band {}",
                MARKER_BASE
            ));
        }
        let provenance_head = format!(
            "injection {} real-speech durations from {} (tick law floor(frames×30/rate)) over {}",
            inj.len(),
            source,
            out.provenance
        );
        for (i, d) in inj.iter().enumerate() {
            if d.ticks == 0 {
                return Err(format!(
                    "injection refused: para {} has a 0-tick duration (zero-time lines are a BUG): {}",
                    i + 1,
                    d.file
                ));
            }
            if d.key.is_empty() {
                return Err(format!(
                    "injection refused: para {} has empty text identity: {}",
                    i + 1,
                    d.file
                ));
            }
            if out
                .injected
                .iter()
                .any(|(_, k, _, _, _)| *k == d.key)
            {
                return Err(format!(
                    "injection refused: duplicate para text identity (entry {}): {}",
                    i + 1,
                    d.file
                ));
            }
            let start = MARKER_BASE.wrapping_add(i as u16);
            let end = start.wrapping_add(d.ticks);
            if end < start {
                return Err(format!(
                    "injection refused: marker band exhausted at entry {} ({} ticks) — split the cache",
                    i + 1,
                    d.ticks
                ));
            }
            // An injected para that HAS a base window REPLACES it (the LUT
            // length yields to the real audio); one without gets a fresh
            // marker entry (the walk would otherwise floor it).
            let marker = (start, end);
            match out.segs.iter().position(|(_, _, _, k)| *k == d.key) {
                Some(pos) => out.segs[pos] = (i + 1, start, end, d.key.clone()),
                None => out.segs.push((i + 1, start, end, d.key.clone())),
            }
            out.injected
                .push((marker, d.key.clone(), d.voice, d.ticks, d.file.clone()));
        }
        out.provenance = format!(
            "{}; {} base windows, {} injected",
            provenance_head,
            out.segs.len() - out.injected.len(),
            out.injected.len()
        );
        Ok(out)
    }

    /// The executor's injection map: marker window → REAL duration ticks
    /// (`Timeline::set_duration_injections`). Empty = LUT default.
    pub fn injection_map(&self) -> std::collections::BTreeMap<(u16, u16), u16> {
        self.injected
            .iter()
            .map(|&(m, _, _, ticks, _)| (m, ticks))
            .collect()
    }

    /// Text-identity lookup: the window whose normalized key equals the
    /// normalized para text. A miss falls to [`RuntimeWindows::bind_run`]
    /// (the freeze law) at the caller — the walk reports a full miss, it
    /// never silently reorders.
    pub fn find(&self, para_text: &str) -> Option<(u16, u16)> {
        let key = normalize_para_text(para_text);
        self.segs
            .iter()
            .find(|(_, _, _, k)| *k == key)
            .map(|&(_, s, e, _)| (s, e))
    }

    /// THE RUN BINDING (PARITY-1 — the freeze's `bind_para_segments` law,
    /// recomp play_hhi @ 2b0987ef, restored): bind a para to its RUN of
    /// consecutive golden segments. Golden paginates per SENTENCE, so one
    /// whole para binds 1..n consecutive segments (bioclass: narrator 0–6,
    /// Gary 7–8, Susan 9–11, Stella 12–14) — exact single-segment identity
    /// ([`RuntimeWindows::find`]) can never reach those paras, and before
    /// this law they floored to 22-tick minimums (the round-76 regression).
    ///
    /// Law (verbatim from the freeze): the ANCHOR is the first UNUSED real
    /// segment whose normalized text is a PREFIX of the para's normalized
    /// text; the run then extends while each following unused segment's
    /// normalized text is CONTAINED in the para. `used` marks consumed
    /// segments (walk order = consumption order — the caller owns it per
    /// walk so replays re-bind). The window is `anchor.start .. run.end`
    /// — absolute golden ticks (the inter-para gaps are the original's
    /// on-screen action + op-5 audio). Errata/injection marker rows (the
    /// sentinel bands) never anchor or extend: `find` reaches them by
    /// exact identity before this law fires.
    ///
    /// Returns None (the caller floors) when no anchor matches or the run
    /// window is empty. `used` must be `segs.len()` long (debug-checked).
    pub fn bind_run(&self, para_text: &str, used: &mut [bool]) -> Option<(u16, u16)> {
        self.bind_run_rows(para_text, used).map(|(w, _)| w)
    }

    /// [`bind_run`] with the bound ROW range `(lo_row, hi_row)` — the
    /// caption pager's run membership (holds run INSIDE a bound run; the
    /// run's last row ends the caption stream — the golden clears at every
    /// caption-stream end, PARITY-REFREEZE pixel probes).
    pub fn bind_run_rows(
        &self,
        para_text: &str,
        used: &mut [bool],
    ) -> Option<((u16, u16), (usize, usize))> {
        debug_assert_eq!(used.len(), self.segs.len(), "run-binding used[] size");
        let para_norm = normalize_para_text(para_text);
        if para_norm.is_empty() {
            return None;
        }
        let anchor = self
            .segs
            .iter()
            .zip(used.iter())
            .position(|(&(_, s, _, ref k), &u)| {
                !u && s < ERRATA_BASE && para_norm.starts_with(k.as_str())
            })?;
        used[anchor] = true;
        let mut last = anchor;
        for (i, (&(_, s, _, ref k), &u)) in self.segs[anchor + 1..]
            .iter()
            .zip(used[anchor + 1..].iter())
            .enumerate()
        {
            if u || s >= ERRATA_BASE || !para_norm.contains(k.as_str()) {
                break;
            }
            last = anchor + 1 + i;
        }
        used[anchor..=last].fill(true);
        let (lo, hi) = (self.segs[anchor].1, self.segs[last].2);
        (hi > lo).then_some(((lo, hi), (anchor, last)))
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

    // ---- the duration-injection table (ticket L2) ------------------------

    fn inj(key: &str, ticks: u16, file: &str) -> InjectedDuration {
        InjectedDuration { key: key.to_string(), voice: 2, ticks, file: file.to_string() }
    }

    fn err(key: &str, source: &str, ticks: u16, file: &str) -> ErrataDuration {
        ErrataDuration {
            key: key.to_string(),
            source_key: source.to_string(),
            ticks,
            file: file.to_string(),
        }
    }

    #[test]
    fn errata_binds_after_the_lut_miss_and_before_the_floor() {
        let rw = RuntimeWindows::from_durations_json(
            r#"{"play":"x","segments":[{"text":"transcribed text ","start":10.0,"end":20.0,"dur":10.0}]}"#,
            "x.json",
        )
        .unwrap();
        // The walk surface carries the op-17 word the transcription dropped.
        let surface = "Dr transcribed text";
        assert!(rw.find(surface).is_none(), "the surface misses the LUT identity");
        let rw = rw
            .with_errata(&[err(surface, "transcribed text", 49, "para017.wav")], "005-errata.tsv")
            .unwrap();
        let w = rw.find(surface).expect("the errata row binds the surface identity");
        assert_eq!(w, (ERRATA_BASE, ERRATA_BASE + 49), "the errata marker band");
        assert!(rw.provenance.contains("errata 1 row(s) from 005-errata.tsv"), "provenance printed: {}", rw.provenance);
        let m = rw.errata_map();
        assert_eq!(m.get(&w), Some(&49), "the executor's rebase map");
        assert_eq!(
            rw.errata[0].source_key, "transcribed text",
            "the transcription identity rides the row (provenance)"
        );
    }

    #[test]
    fn errata_refuses_redundant_zero_duplicate_and_band_rows() {
        let rw = RuntimeWindows::from_durations_json(
            r#"{"play":"x","segments":[{"text":"transcribed text ","start":10.0,"end":20.0,"dur":10.0}]}"#,
            "x.json",
        )
        .unwrap();
        // A row the LUT already binds is redundant.
        assert!(rw.clone().with_errata(&[err("transcribed text", "other", 5, "a.wav")], "c").is_err());
        // Surface == source: the injection path covers it.
        assert!(rw.clone().with_errata(&[err("some surface", "some surface", 5, "a.wav")], "c").is_err());
        // Zero ticks / empty identity.
        assert!(rw.clone().with_errata(&[err("s", "t", 0, "z.wav")], "c").is_err(), "zero-time lines are a BUG");
        assert!(rw.clone().with_errata(&[err("", "t", 5, "z.wav")], "c").is_err());
        // Duplicate surface identity across rows.
        let dup = [err("s one", "t1", 5, "a.wav"), err("s one", "t2", 6, "b.wav")];
        assert!(rw.clone().with_errata(&dup, "c").is_err());
        // Band law: a base window at/above ERRATA_BASE is refused; a row
        // reaching the injection band is refused.
        let mut crash = rw.clone();
        crash.segs.push((9, ERRATA_BASE, ERRATA_BASE + 5, "odd".into()));
        assert!(crash.with_errata(&[err("s", "t", 5, "a.wav")], "c").is_err());
        let big = [err("s", "t", MARKER_BASE - ERRATA_BASE, "big.wav")];
        assert!(rw.with_errata(&big, "c").is_err(), "the errata band stays below the injection band");
    }

    #[test]
    fn errata_sidecar_rows_parse_by_the_manifest_convention() {
        let body = "# provenance line\n\nDr ? I thought you were still in Hawaii?\t? I thought you were still in Hawaii?\tpara017.wav\r\nsecond\tsrc\tb.wav\n";
        let rows = parse_errata_tsv(body).unwrap();
        assert_eq!(rows.len(), 2);
        assert_eq!(rows[0].surface, "Dr ? I thought you were still in Hawaii?");
        assert_eq!(rows[0].source, "? I thought you were still in Hawaii?");
        assert_eq!(rows[0].file, "para017.wav");
        assert!(parse_errata_tsv("a\tb\n").is_err(), "3 columns required");
        assert!(parse_errata_tsv("\tb\tc\n").is_err(), "empty surface refused");
        assert!(parse_errata_tsv("a\tb\t\n").is_err(), "empty file refused");
    }

    #[test]
    fn injection_replaces_base_windows_with_sentinel_markers() {
        let p2 = normalize_para_text("Hello, is this Lilly? This is Gary.");
        let rw = RuntimeWindows::with_injections(
            None,
            &[inj(&p2, 200, "cache/p2.wav")],
            "test-cache",
        )
        .expect("table");
        // The injected para resolves to its SENTINEL marker, never a
        // capture-grid pair (the marker band starts at MARKER_BASE).
        let marker = rw.find(p2_str()).expect("injected para resolves");
        assert_eq!(marker, (MARKER_BASE, MARKER_BASE + 200));
        assert_eq!(rw.injection_map(), [(marker, 200u16)].into_iter().collect());
        // A NON-injected para keeps its measured golden window EXACTLY
        // (the LUT remains the default — ticket scope 1).
        let p5 = "Could you hold on for a minute  Gary, I have another call.";
        assert_eq!(rw.find(p5), Some((1335, 1470)), "P5 keeps its LUT window");
        assert!(rw.injected.len() == 1 && rw.segs.len() == 19);
        assert_eq!(rw.min_len(), 30, "the union floor stays the play's own minimum");
    }

    fn p2_str() -> &'static str {
        "Hello, is this Lilly? This is Gary."
    }

    #[test]
    fn injection_without_a_base_row_gets_a_fresh_marker() {
        // A non-demo para (no base window): the marker PREVENTS the floor
        // path — the para paces by its real duration, not the LUT floor.
        let rw = RuntimeWindows::with_injections(
            None,
            &[inj("a play text that is not in the demo", 90, "x.wav")],
            "c",
        )
        .unwrap();
        assert_eq!(rw.find("a play text that is not in the demo"), Some((MARKER_BASE, MARKER_BASE + 90)));
        assert_eq!(rw.injection_map().len(), 1);
    }

    #[test]
    fn injection_rejects_zero_ticks_duplicates_and_band_crash() {
        assert!(RuntimeWindows::with_injections(None, &[inj("text", 0, "z.wav")], "c")
            .is_err(), "0 ticks = the zero-time-line BUG");
        let d = [inj("same text", 30, "a.wav"), inj("same text", 40, "b.wav")];
        assert!(RuntimeWindows::with_injections(None, &d, "c").is_err(), "duplicate identity");
        // Band crash: an entry whose marker end would wrap u16.
        let big = inj("huge", u16::MAX - MARKER_BASE + 1, "big.wav");
        assert!(RuntimeWindows::with_injections(None, &[big], "c").is_err());
        // And a base table with a window inside the band is refused.
        let mut base = RuntimeWindows::baked();
        base.segs.push((99, MARKER_BASE, MARKER_BASE + 5, "odd".into()));
        assert!(RuntimeWindows::with_injections(Some(&base), &[inj("t", 5, "t.wav")], "c").is_err());
    }

    // ---- PARITY-1: the click offset + the run binding --------------------

    /// The bioclass oracle shape (original-bioclass/durations.json,
    /// abridged — real seconds): playback_start_s 13.23 = the click; the
    /// narrator para spans sentence segments 1-5, Gary's spans 6-7, and
    /// the last segment carries `"end": null`.
    const BIO_JSON: &str = r#"{
        "play": "bioclass.hhi", "playback_start_s": 13.23,
        "segments": [
            {"text": "Today was the day that Susan had been dreading all year.", "start": 13.23, "end": 16.97},
            {"text": "They were supposed to dissect frogs in her biology class.", "start": 17.03, "end": 21.17},
            {"text": "However,", "start": 21.27, "end": 22.0},
            {"text": "So Susan,", "start": 45.5, "end": 46.43},
            {"text": "are you ready to cut up Mr. Froggie?", "start": 46.43, "end": 48.57},
            {"text": "you could stand by your beliefs and take the F.", "start": 72.57, "end": null}
        ],
        "notes": ["abridged fixture"]
    }"#;

    #[test]
    fn oracle_ticks_anchor_at_the_click_not_the_video() {
        let rw = RuntimeWindows::from_durations_json(BIO_JSON, "bio.json").unwrap();
        // seg 1 starts AT the click: round((13.23−13.23)×30) = 0 (the
        // freeze law's sec_to_tick minus the capture-start constant).
        assert_eq!(rw.find("Today was the day that Susan had been dreading all year."), Some((0, 112)));
        // seg 5 ("end": null) is an OPEN row — start-only, never a window.
        assert!(rw.find("you could stand by your beliefs and take the F.").is_none());
        assert_eq!(rw.find_open("you could stand by your beliefs and take the F."), Some(1780));
        // A click-anchored oracle (playback_start_s 0 / absent — demo,
        // 005, the corpus) keeps the readout-004 law verbatim: zero-delta.
        let demo = RuntimeWindows::from_durations_json(
            r#"{"playback_start_s": 0, "segments": [{"text": "Hello, is this Lilly? This is Gary.", "start": 31.0, "end": 34.5}]}"#,
            "d.json",
        )
        .unwrap();
        assert_eq!(demo.find("Hello, is this Lilly? This is Gary."), Some((930, 1035)));
        let absent = RuntimeWindows::from_durations_json(
            r#"{"segments": [{"text": "x", "start": 10.0, "end": 20.0}]}"#,
            "a.json",
        )
        .unwrap();
        assert_eq!(absent.find("x"), Some((300, 600)));
    }

    #[test]
    fn run_binding_binds_sentence_runs_in_walk_order() {
        let rw = RuntimeWindows::from_durations_json(BIO_JSON, "bio.json").unwrap();
        let mut used = vec![false; rw.segs.len()];
        // The narrator para spans sentence segments 1-3 (golden paginates
        // per sentence; exact single-segment identity can never reach it):
        let narrator = "Today was the day that Susan had been dreading all year.  They were supposed to dissect frogs in her biology class. However, Susan faints at blood.";
        // seg 3 ("So Susan,") is NOT contained → the run stops at seg 2.
        let w = rw.bind_run(narrator, &mut used).expect("narrator run");
        assert_eq!(w, (0, 263), "anchor seg 1 start 0 .. seg 3 end 263");
        assert_eq!(&used, &[true, true, true, false, false], "run consumed segs 1-3 (the open row is not in segs)");
        // Gary's para: the next unused row anchors (walk order), extends
        // through its second sentence.
        let gary = "So Susan, are you ready to cut up Mr. Froggie?";
        let w = rw.bind_run(gary, &mut used).expect("gary run");
        assert_eq!(w, (968, 1060), "seg 4 start .. seg 5 end, click-anchored");
        assert_eq!(&used, &[true, true, true, true, true]);
        // Consumption is final: a replayed para cannot re-anchor (the
        // walk's later lines keep their own bindings).
        assert!(rw.bind_run(gary, &mut used).is_none());
        // A para the oracle doesn't cover misses entirely (the floor law).
        assert!(rw.bind_run("Gee, thanks for trying to make me feel better.", &mut used).is_none());
    }

    #[test]
    fn run_binding_stops_at_open_rows_and_never_touches_marker_bands() {
        let rw = RuntimeWindows::from_durations_json(BIO_JSON, "bio.json").unwrap();
        let mut used = vec![false; rw.segs.len()];
        // The final para's text contains the open row's sentence, but the
        // open row is not in `segs` — the run binds the CLOSED rows only
        // and no window is invented for the null end.
        let susan2 = "I hate to say I told you so, but.... you could stand by your beliefs and take the F.";
        // No anchor: "I hate to say..." is not in the abridged fixture —
        // the para MISSES (floors). The open row's text alone must never
        // become an anchor either.
        assert!(rw.bind_run(susan2, &mut used).is_none());
        assert!(used.iter().all(|&u| !u), "nothing consumed");
        // Marker-band rows (errata/injection) never anchor: a table whose
        // segs carry a sentinel row ignores it in the run scan — the REAL
        // row anchors (968) and the 55k-band row stays unconsumed.
        let mut marked = rw.clone();
        marked.segs.push((9, ERRATA_BASE, ERRATA_BASE + 49, "so susan,".into()));
        let mut used = vec![false; marked.segs.len()];
        let w = marked.bind_run("So Susan, are you ready to cut up Mr. Froggie?", &mut used);
        assert_eq!(w, Some((968, 1060)), "real row anchored, marker row ignored");
        assert_eq!(&used[..5], &[false, false, false, true, true], "marker row never consumed");
    }
}
