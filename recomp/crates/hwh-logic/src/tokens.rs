//! Token tree — the engine's internal view of a compiled play.
//!
//! Semantic port of MAIN16.DLL segs 1148/1158 (annotated in
//! `../..//src/scene/scene_manager.cpp`; raw `decomp/main16_raw.c`):
//!
//! - **SubString = (start, end) pair of longs, end-exclusive, into the raw
//!   play buffer** (`main16_raw.c:25061-25062` builds (pos+1, pos+2) /
//!   (pos−1, pos) pairs). We keep absolute raw-buffer coordinates — the same
//!   coordinate system the Map slots use (see hwh_hhi::parse docs).
//! - **Act** = a type-2 Map slot region: one script section. demo.hhi has one
//!   act `[551..3047)`; bioclass.hhi has two (`[566..3287)`, `[3524..6254)`).
//! - **Para** = a ParaToken: one cue — speaker (from `<<7 charId>>`), the
//!   spoken text span (with the WordReplace op-17 scope), and the stage
//!   commands surrounding it.
//!
//! Porting discipline: field offsets the ctors never read are omitted and
//! noted; construction order follows the ctors where observable.

use hwh_hhi::{Command, MapSlot, Play};

/// A raw-buffer span (end-exclusive) — the decomp's SubString.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SubString {
    pub start: usize,
    pub end: usize,
}

/// One act: a type-2 Map slot region plus its compiled paragraphs.
#[derive(Clone, Debug)]
pub struct Act {
    /// The act's region — from the Map slot (absolute raw-buffer coords).
    pub region: SubString,
    pub paras: Vec<Para>,
}

/// One cue within an act (semantic ParaToken).
#[derive(Clone, Debug)]
pub struct Para {
    /// Speaker charId from the `<< 7 charId >>` cue (pre-Speak narration
    /// takes the act slot's char_id — the Narrator in the samples).
    pub speaker: Option<i32>,
    /// Spoken/narrated text span (absolute raw-buffer, end-exclusive).
    /// WordReplace (op 17) substitutions scope to this span at speak time
    /// (`main16_raw.c:29373` formats `<< %hd %s %s >>` pairs).
    pub text: SubString,
    /// Spoken text bytes: fragments joined, with embedded op-17 cues
    /// contributing their SURFACE form (the replacement applies at speak
    /// time) and all other cue bytes omitted.
    pub text_bytes: Vec<u8>,
    /// Stage commands attached to this para, in ActionSet order.
    pub actions: Vec<Command>,
}

/// The compiled play: header facts + cast + acts.
#[derive(Clone, Debug)]
pub struct SceneToken {
    pub play: Play,
    pub acts: Vec<Act>,
    /// WordReplace (op 17) table in file order — applies to subsequent speech.
    pub word_replacements: Vec<(String, String)>,
}

impl SceneToken {
    /// Compile a parsed play into the token tree.
    ///
    /// `raw` is the unmodified play file (SubString coordinates are absolute
    /// raw-buffer offsets).
    pub fn compile(play: Play, raw: &[u8]) -> Result<SceneToken, String> {
        // Act regions from type-2 Map slots, in MAP-SECTION order (verified
        // against the original: bioclass plays its narration act FIRST even
        // though that region sits LATER in the file — the playback order
        // follows the Map sections, each section's type-2 slot naming its
        // act region). The original's region-position order here would put
        // the classroom dialog first, contradicting the recording.
        let mut regions: Vec<SubString> = play
            .map
            .iter()
            .filter(|s| s.slot_type == 2 && s.offset >= 0)
            .map(|MapSlot { offset, length, .. }| SubString {
                start: *offset as usize,
                end: (*offset + *length) as usize,
            })
            .collect();
        if regions.is_empty() {
            return Err("play has no act region (no type-2 Map slot)".into());
        }
        for r in &regions {
            if r.end > raw.len() {
                return Err(format!("act region {:?} exceeds file size {}", r, raw.len()));
            }
        }

        // WordReplace table (op 17), file order.
        let mut word_replacements = Vec::new();
        for chunk in &play.chunks {
            for (cmd, _) in &chunk.commands {
                if let Command::WordReplace { surface, replacement } = cmd {
                    word_replacements.push((surface.clone(), replacement.clone()));
                }
            }
        }

        // Paragraphs: walk each act region's text, slicing speech spans.
        // Strategy (buffer-faithful): the parsed chunk commands carry the
        // same cue sequence as the act text; speech text spans are located
        // by searching the act region for each cue's text (escaped forms
        // differ — the parser unescaped `\s` — so search on the first 16
        // raw bytes of the unescaped text with `\s` re-escaped).
        let mut acts = Vec::with_capacity(regions.len());
        // Slots pair with regions in the same (map-section) order — no sort.
        let slots_in_order: Vec<&hwh_hhi::MapSlot> = play
            .map
            .iter()
            .filter(|s| s.slot_type == 2 && s.offset >= 0)
            .collect();
        for (region, slot) in regions.iter().zip(slots_in_order) {
            let paras = compile_act(&play, raw, *region, slot.char_id)?;
            acts.push(Act { region: *region, paras });
        }

        Ok(SceneToken { play, acts, word_replacements })
    }

    /// Apply the WordReplace table to text (speak-time behavior,
    /// `main16_raw.c:29373`). Longest-surface-first, single pass.
    pub fn apply_word_replacements(&self, text: &str) -> String {
        let mut out = text.to_string();
        let mut table = self.word_replacements.clone();
        table.sort_by_key(|(s, _)| std::cmp::Reverse(s.len()));
        for (surface, replacement) in &table {
            if surface.is_empty() {
                continue;
            }
            out = out.replace(surface.as_str(), replacement.as_str());
        }
        out
    }
}

/// Ensure a para is open (pre-Speak paras take the act's own character).
fn ensure_para(paras: &mut Vec<Para>, region: SubString, act_char: i32) {
    if paras.is_empty() {
        paras.push(Para {
            speaker: Some(act_char),
            text: SubString { start: region.start, end: region.start },
            text_bytes: Vec::new(),
            actions: Vec::new(),
        });
    }
}

/// Re-escape plain text for raw-buffer search: spaces may be stored as `\s`.
fn escape_for_search(text: &str) -> Vec<String> {
    let mut variants = vec![text.to_string()];
    // The engine stores spaces inside cues as `\s` (HHI_FORMAT); try both.
    variants.push(text.replace(' ', "\\s"));
    variants
}

fn compile_act(play: &Play, raw: &[u8], region: SubString, act_char: i32) -> Result<Vec<Para>, String> {
    let act_text = std::str::from_utf8(&raw[region.start..region.end])
        .map_err(|_| "act region is not valid UTF-8".to_string())?
        .to_string();

    // The cue sequence from the parsed chunks (hhi parsing is layout-normalized;
    // act regions index the same content in raw space).
    let cues: Vec<(Command, Option<String>)> = play
        .chunks
        .iter()
        .flat_map(|c| c.commands.iter().cloned())
        .collect();

        // Single pass, engine-faithful ordering (verified on demo/bioclass):
        // - a Speak cue opens a new para FIRST, then its attached text binds
        //   to it (`<<7 3>>\rHey, Lilly?…`);
        // - text attached to a stage cue (`<<5 804>>\rHello…` after a Speak)
        //   binds to the still-open para of the preceding Speak;
        // - op-17 (WordReplace) / op-2 cues sit EMBEDDED mid-sentence
        //   ("Could you hold on for a <<17 …>>Gary, I have another call."),
        //   so spans extend across them; op-17 contributes its SURFACE form
        //   to the spoken text (replacement applies at speak time);
        // - stage actions attach to the currently-open para; pre-Speak
        //   paras take the act slot's char_id (Narrator).
        let mut paras: Vec<Para> = Vec::new();
        let mut cursor = 0usize; // into act_text
        for (cmd, text) in &cues {
            match cmd {
                Command::Speak { char_id } => {
                    paras.push(Para {
                        speaker: Some(*char_id),
                        text: SubString { start: region.start, end: region.start },
                        text_bytes: Vec::new(),
                        actions: Vec::new(),
                    });
                }
                hwh_hhi::Command::WordReplace { surface, .. } => {
                    ensure_para(&mut paras, region, act_char);
                    let last = paras.last_mut().unwrap();
                    if !last.text_bytes.is_empty() {
                        last.text_bytes.extend_from_slice(surface.as_bytes());
                    }
                }
                c => {
                    ensure_para(&mut paras, region, act_char);
                    paras.last_mut().unwrap().actions.push(c.clone());
                }
            }
            // Bind attached text to the currently-open para.
            let Some(t) = text else { continue };
            // Cue debris: fragments that contain ">>" are scanner spill from
            // a command, not spoken text.
            if t.contains(">>") {
                continue;
            }
            if t.is_empty() || paras.is_empty() {
                continue;
            }
            if let Some(local) = locate_text(&act_text, cursor, t) {
                let end = act_text[local..]
                    .find("<<")
                    .map(|p| region.start + local + p)
                    .unwrap_or(region.end);
                let last = paras.last_mut().unwrap();
                let empty = last.text.start == last.text.end;
                let frag = &act_text[local..end - region.start];
                // Reject cue debris: act-region tails can start mid-command
                // (e.g. "2 5 11 >>" from a shot split across the boundary).
                if !frag.contains("<<") && !frag.contains(">>") {
                    last.text_bytes.extend_from_slice(frag.trim().as_bytes());
                    last.text_bytes.extend_from_slice(b" ");
                }
                if empty {
                    last.text = SubString { start: region.start + local, end };
                } else if region.start + local >= last.text.end {
                    last.text.end = end;
                }
                cursor = local + (end - (region.start + local));
            }
        }
        Ok(paras)
}

/// Find `text` in `act_text` at/after `from`, trying escaped variants.
/// Short probes ("Bye!") rely on the monotonic cursor to avoid false hits.
fn locate_text(act_text: &str, from: usize, text: &str) -> Option<usize> {
    for variant in escape_for_search(text) {
        // Try the first line of multi-line text (parser normalized CRLF),
        // then the whole text.
        let probe = variant.lines().next().unwrap_or(&variant).to_string();
        if probe.is_empty() {
            continue;
        }
        if let Some(pos) = act_text[from..].find(&probe) {
            return Some(from + pos);
        }
    }
    None
}

#[cfg(test)]
mod tests {
    use super::SceneToken;
    use hwh_hhi::parse;

    fn repo_root() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .unwrap()
    }

    fn load(name: &str) -> Vec<u8> {
        std::fs::read(repo_root().join(name)).unwrap()
    }

    #[test]
    fn demo_compiles_one_act_with_speech_paras() {
        let raw = load("demo.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.acts.len(), 1);
        let act = &scene.acts[0];
        assert_eq!(act.region.start, 551);
        assert_eq!(act.region.end, 3047);
        // 19 Speak cues + 1 opening narration para (Narrator, from the act
        // slot's char_id) = 20 speaker-carrying paras.
        let spoken: Vec<_> = act.paras.iter().filter(|p| p.speaker.is_some()).collect();
        assert_eq!(spoken.len(), 20);
        // 20 speaker-carrying paras; 19 bind text (18 of 19 Speak cues + the
        // opening narration). Speak #12 (cue 36) is a textless speaker
        // handoff (`<<7>><<5>><<7>><<15>>`) — the legal empty-span shape
        // (engine's empty-string guard covers speak time; see dispatch.rs).
        // Exact SubString pinning lands in ticket 017.
        let non_empty: Vec<_> = spoken
            .iter()
            .filter(|p| {
                let s = std::str::from_utf8(&raw[p.text.start..p.text.end]).unwrap_or("");
                !s.trim().is_empty()
            })
            .collect();
        assert_eq!(non_empty.len(), 19, "textful paras; got {}", non_empty.len());
        // Narrator speaks first (char 0) — the act opens with narration.
        assert_eq!(spoken[0].speaker, Some(0));
    }

    #[test]
    fn bioclass_compiles_two_acts() {
        let raw = load("bioclass.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.acts.len(), 2);
        // Map-section order: the FIRST Map names the narration act (3524,
        // later in the file) — verified against the original's playback
        // order (narration opens, classroom second).
        assert_eq!(scene.acts[0].region, super::SubString { start: 3524, end: 6254 });
        assert_eq!(scene.acts[1].region, super::SubString { start: 566, end: 3287 });
    }

    #[test]
    fn word_replacements_apply() {
        let raw = load("demo.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.word_replacements.len(), 2);
        // The escaped-space surface ("minute " from `minute\s`) must replace.
        let out = scene.apply_word_replacements("one minute please");
        assert!(!out.contains("minute "), "surface with trailing space: {out:?}");
    }
}
