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
        let regions: Vec<SubString> = play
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

        // Paragraphs: each act compiles ONLY the cue records inside its own
        // dispatch span — the engine slices the raw buffer per act (the
        // Map record carries the act's stream span; FUN_1158_24f1 reads it
        // as a SubString, main16_raw.c:25061-25062). The region END is
        // structural (next section line − its 2-byte separator, else EOF
        // − trailing NUL): philned's type-2 slot still carries a stale
        // version-100 length (3959, cutting mid-sentence at byte 5393)
        // that no linear reader can obey.
        let mut acts = Vec::with_capacity(regions.len());
        // Slots pair with regions in the same (map-section) order — no sort.
        let slots_in_order: Vec<&hwh_hhi::MapSlot> = play
            .map
            .iter()
            .filter(|s| s.slot_type == 2 && s.offset >= 0)
            .collect();
        for (region, slot) in regions.iter().zip(slots_in_order) {
            let dispatch = SubString { start: region.start, end: dispatch_end(raw, region.start) };
            let paras = compile_act(raw, dispatch, slot.char_id)?;
            acts.push(Act { region: dispatch, paras });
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

/// The dispatch-stream end of an act starting at `start`. The engine's
/// per-act SubString ends where the NEXT section line begins minus its
/// 2-byte `\r\n` separator, or at EOF minus the writer's single trailing
/// NUL — the structural law every corpus region obeys byte-exactly. Line
/// heads at/below `start + 2` are the act's OWN section line (the
/// `Chunk: 0` line carrying the act, or the Map line whose inline tail the
/// act compiles) and never terminate it.
fn dispatch_end(raw: &[u8], start: usize) -> usize {
    let own = start + 2;
    let mut from = 0usize;
    while let Some(nl) = raw[from..].iter().position(|&b| b == b'\n') {
        let head = from + nl + 1;
        from = head;
        if head <= own || head >= raw.len() {
            continue;
        }
        if SECTION_HEADS.iter().any(|p| raw[head..].starts_with(p)) {
            return head.saturating_sub(2);
        }
    }
    raw.len() - usize::from(raw.last() == Some(&0))
}

/// Section-line heads that terminate an act's dispatch stream.
const SECTION_HEADS: [&[u8]; 4] = [b"Header:", b"Char:", b"Map:", b"Chunk:"];

/// Bind one between-records text fragment to the open para (the chunk
/// walk's attach law: trim, cue-debris guard, append `frag + " "`).
/// Fragments containing record delimiters are scanner spill (a region can
/// start or end mid-command), never spoken text. Prologue text (before any
/// para opens — the section line's own head) drops.
fn bind_fragment(paras: &mut Vec<Para>, frag: &str, fstart: usize) {
    if frag.contains("<<") || frag.contains(">>") {
        return;
    }
    let Some(last) = paras.last_mut() else { return };
    let t = frag.trim();
    if t.is_empty() {
        return;
    }
    last.text_bytes.extend_from_slice(t.as_bytes());
    last.text_bytes.extend_from_slice(b" ");
    let fend = fstart + frag.len();
    if last.text.start == last.text.end {
        last.text = SubString { start: fstart, end: fend };
    } else if fstart >= last.text.end {
        last.text.end = fend;
    }
}

fn compile_act(raw: &[u8], region: SubString, act_char: i32) -> Result<Vec<Para>, String> {
    let act_text = std::str::from_utf8(&raw[region.start..region.end])
        .map_err(|_| "act region is not valid UTF-8".to_string())?
        .to_string();

    // Single pass over the act's OWN raw span — the engine reads cue
    // records straight out of the region SubString (FUN_1158_24f1 slices
    // the command stream per act; main16_raw.c:25061-25062 builds the
    // SubString pairs), so an act never sees another section's cues (the
    // old chunk-flatMap walk re-dispatched the same stream once per act
    // region — philned's two acts each walked all 402 chunk commands).
    // Ordering per record (byte-faithful on demo/bioclass):
    // - the raw bytes since the previous record bind to the open para;
    // - a Speak record opens its para FIRST, then its following text binds;
    // - op-17 contributes its SURFACE form (replacement applies at speak);
    // - any other record attaches to the open para (pre-Speak paras take
    //   the act slot's char_id — the Narrator);
    // - Map section lines open with a slot-run prefix naming OTHER
    //   regions: consecutive >=4-int records from the line head are
    //   skipped; the run ends at the first inline-text record.
    let mut paras: Vec<Para> = Vec::new();
    let mut pos = 0usize;
    let mut run_line: Option<usize> = None; // Map-line slot-run state
    while let Some(rel) = act_text[pos..].find("<<") {
        let rs = pos + rel;
        bind_fragment(&mut paras, &act_text[pos..rs], region.start + pos);
        // The first `>>` closes the record (hhi-reader law — parse.rs
        // finds `>>` the same way; the writer never nests delimiters).
        let Some(end_rel) = act_text[rs + 2..].find(">>") else {
            break; // cut record at the region tail: debris, dropped
        };
        let re = rs + 2 + end_rel + 2;
        let inner = &act_text[rs + 2..rs + 2 + end_rel];

        let line = act_text[..rs].rfind('\n').map(|p| p + 1).unwrap_or(0);
        let on_map = act_text[line..].starts_with("Map:");
        let nums: Vec<i32> = inner
            .split_whitespace()
            .filter_map(|s| s.parse().ok())
            .collect();
        let is_string_op = inner.starts_with("17 ")
            || inner.starts_with("17\t")
            || inner.starts_with("9 ");
        let slot_like = !is_string_op && nums.len() >= 4;
        let in_run = on_map && run_line == Some(line);
        let opens_run = on_map && act_text[line..rs].find("<<").is_none();
        if on_map && slot_like && (in_run || opens_run) {
            // Map slot record: names another region, never dispatches here.
            run_line = Some(line);
            pos = re;
            continue;
        }
        run_line = None;

        let cmd = decode_record(inner);
        match &cmd {
            Command::Speak { char_id } => {
                paras.push(Para {
                    speaker: Some(*char_id),
                    text: SubString { start: region.start, end: region.start },
                    text_bytes: Vec::new(),
                    actions: Vec::new(),
                });
            }
            Command::WordReplace { surface, .. } => {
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
        pos = re;
    }
    // Trailing fragment (the act's closing line, e.g. "Excellent idea,
    // dude." or demo's `1111 >>`-less tail).
    bind_fragment(&mut paras, &act_text[pos..], region.start + pos);
    Ok(paras)
}

/// Decode one `<< ... >>` record body — mirrors hwh_hhi's parse_command
/// (private there) exactly, including the silent drop of non-int tokens
/// outside the string opcodes and the empty-record Unknown{-1} shape.
fn decode_record(inner: &str) -> Command {
    let inner = inner.trim();

    // Opcodes with embedded strings: 17 (word replace) and 9 (title).
    if inner.starts_with("17 ") || inner.starts_with("17\t") {
        // << 17 surface\0 replacement\0 >>
        let rest = &inner[3..];
        let parts: Vec<&str> = rest.splitn(2, "\\0").collect();
        let surface = hwh_hhi::unescape(parts[0].trim());
        let replacement = if parts.len() > 1 { hwh_hhi::unescape(parts[1].trim()) } else { String::new() };
        return Command::WordReplace { surface, replacement };
    }

    if inner.starts_with("9 ") {
        // << 9 style \rTitle\0 alignment >>
        let rest = &inner[2..];
        let parts: Vec<&str> = rest.splitn(2, ' ').collect();
        let style: i32 = parts[0].trim().parse().unwrap_or(0);
        let title_raw = parts.get(1).copied().unwrap_or("");
        let title_text = title_raw
            .trim_start_matches("\\r")
            .split("\\0")
            .next()
            .unwrap_or("");
        return Command::Title { style, text: hwh_hhi::unescape(title_text) };
    }

    // All other commands: space-separated integers.
    let nums: Vec<i32> = inner.split_whitespace().filter_map(|s| s.parse().ok()).collect();

    if nums.is_empty() {
        return Command::Unknown { opcode: -1, args: vec![] };
    }

    let opcode = nums[0];
    let args = &nums[1..];

    match opcode {
        18 => Command::Shot { fields: args.to_vec() },
        5 => Command::Sound { resource_id: args.first().copied().unwrap_or(0) },
        7 => Command::Speak { char_id: args.first().copied().unwrap_or(0) },
        1 => Command::Pose { char_id: record_arg(args, 0), pose: record_arg(args, 1) },
        2 => Command::Mood { char_id: record_arg(args, 0), mood: record_arg(args, 1) },
        3 => Command::MoveTo { char_id: record_arg(args, 0), x: record_arg(args, 1), y: record_arg(args, 2) },
        4 => Command::Facing { char_id: record_arg(args, 0), facing: record_arg(args, 1) },
        13 => Command::Beat { beat: record_arg(args, 0) },
        15 => Command::Animate { char_id: record_arg(args, 0), dx: record_arg(args, 1), dy: record_arg(args, 2), mode: record_arg(args, 3) },
        16 => Command::Visibility { char_id: record_arg(args, 0), state: record_arg(args, 1) },
        19 => Command::Action { char_id: record_arg(args, 0), count: record_arg(args, 1) },
        _ => Command::Unknown { opcode, args: args.to_vec() },
    }
}

fn record_arg(args: &[i32], i: usize) -> i32 {
    args.get(i).copied().unwrap_or(0)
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

    #[test]
    fn philned_compiles_per_act_spans_without_double_dispatch() {
        // version-100 chunk-line layout: parse needs the normalized copy
        // (same byte count — Map slot offsets stay exact).
        let raw = load("recomp/target/user-corpus-smoke/normalized/philned.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.acts.len(), 2);
        // Map-section order: section 1 (Map@495) names the chunk act, whose
        // dispatch end heals the slot's stale version-100 length (3959) to
        // the structural EOF-NUL end; section 2 (Map@1201) names the intro
        // riding Map@495's own line.
        assert_eq!(scene.acts[0].region, super::SubString { start: 1434, end: 12192 });
        assert_eq!(scene.acts[1].region, super::SubString { start: 493, end: 1199 });
        // Act 0 compiles ONLY the chunk stream: 123 Speak cues + the
        // pre-Speak narration para (op-8 title) — act 1's 11-record intro
        // no longer re-walks inside it.
        let spoken: Vec<_> = scene.acts[0]
            .paras
            .iter()
            .filter(|p| p.speaker.is_some())
            .collect();
        assert_eq!(spoken.len(), 124, "act-0 paras (123 speaks + narration)");
        // Act 1 compiles ONLY its own 11-record intro stream
        // ({2:3, 4:3, 7:3, 12:2}) with its three Speak cues — the Map
        // line's 15 slot records stay skipped.
        let intro: Vec<_> = scene.acts[1]
            .paras
            .iter()
            .filter(|p| p.speaker.is_some())
            .collect();
        assert_eq!(intro.len(), 3, "act-1 speaks");
        let texts: Vec<String> = intro
            .iter()
            .map(|p| String::from_utf8_lossy(&p.text_bytes).to_string())
            .collect();
        assert!(texts[0].starts_with("This is awesome, dude."), "{texts:?}");
        assert!(
            texts[1].starts_with("We shouldn't have come in here."),
            "{texts:?}"
        );
        assert!(texts[2].starts_with("Too late, dude."), "{texts:?}");
        // The SubString law binds EVERY stream fragment: 106 of act 0's 124
        // paras carry text (the old 16-byte probe produced 37), and all 3
        // intro speaks bind their lines.
        let a0_textful = scene.acts[0]
            .paras
            .iter()
            .filter(|p| !p.text_bytes.is_empty())
            .count();
        assert_eq!(a0_textful, 106, "act-0 textful paras (stream truth)");
        assert_eq!(
            intro.iter().filter(|p| !p.text_bytes.is_empty()).count(),
            3
        );
    }

    #[test]
    fn jjfood_binds_every_speak_record_in_its_own_span() {
        // version-100 chunk-line layout: parse needs the normalized copy
        // (same byte count — Map slot offsets stay exact).
        let raw = load("recomp/target/user-corpus-smoke/normalized/jjfood.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.acts.len(), 1);
        assert_eq!(scene.acts[0].region, super::SubString { start: 499, end: 3873 });
        // 38 op-7 cues → 38 speak paras (+ the pre-Speak narration para),
        // and the SubString law binds exactly the stream's own text runs:
        // 25 textful speaks — the 13 others are legal textless stage
        // speaks (e.g. the char-7 entrance carrying 12 pose/mood/beat
        // records before any line). The old probe also landed on 25, but
        // by ACCIDENT of matching prefixes; this pins the span law.
        let paras = &scene.acts[0].paras;
        assert_eq!(paras.len(), 39, "38 speaks + opening narration");
        let spoken: Vec<_> = paras.iter().filter(|p| p.speaker.is_some()).collect();
        assert_eq!(spoken.len(), 39);
        let textful = paras.iter().filter(|p| !p.text_bytes.is_empty()).count();
        assert_eq!(textful, 25, "stream-truth textful paras");
        // The entrance speak stays legally textless with its 12 stage ops.
        let entrance = &paras[1];
        assert_eq!(entrance.speaker, Some(7));
        assert!(entrance.text_bytes.is_empty());
        assert_eq!(entrance.actions.len(), 12);
        // Dense-handoff speaks keep every byte, CRLF breaks included.
        assert!(
            String::from_utf8_lossy(&paras[3].text_bytes)
                .contains("hamburgers, we've\rgot eyeballs"),
            "raw fragment bytes: {:?}",
            paras[3].text_bytes
        );
    }

}
