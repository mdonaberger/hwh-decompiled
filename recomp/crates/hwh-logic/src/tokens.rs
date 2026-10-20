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

use hwh_hhi::{Command, Play};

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
    /// The arm-timing offsets (wave-30 law) parallel to `actions`: for each
    /// action record, its byte distance from the para's TEXT-STREAM START
    /// (the first byte after the para-opening `<< 7 charId >>` record) to
    /// the record's own `<<`, counting EVERY byte in between — text
    /// fragments verbatim AND the intervening record bytes. The para's
    /// assembled text length is `text_bytes.len()` (the speech clock the
    /// offsets divide into). The engine walks the para byte stream and
    /// records each state/act op when the stream reaches it; the speech
    /// clock maps that stream position onto the para's window
    /// (fire = window_start + round_hu(window_len · offset / text_len),
    /// FINDINGS.md ArmAtText: reproduces jjfood S=3151 exactly and all five
    /// 33e-RE bioclass fire boundaries). Records before the first Speak
    /// (act-head debris paras) carry offset 0.
    pub action_offsets: Vec<u32>,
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
        // THE ACT LAW (2026-10-13 redecode): the engine plays ONE act —
        // the FIRST type-2 Map slot in the file, its (offset, length)
        // span EXACTLY as written. Later Map sections and appended chunk
        // copies hold stale editor indexes naming OLDER story versions;
        // the VM captures prove none of that ever plays:
        //   - philned (v100): Map A `<<1434 3959 0 2>>` → [1434,5393) is
        //     the whole play (ends mid-command after the final
        //     `<< 1 1 2 >>` cue); the capture is pixel-static from 222.5s
        //     (per-frame MAE 0.0 across f00456..f00514) — Map B's backward
        //     slot `<<493 706 0 2>>` (Map A's own line, an older draft)
        //     and the appended story copies at [5393,12192) never show;
        //   - bioclass (v110): Map#1 `<<3524 2730 0 2>>` → [3524,6254);
        //     Map#2's backward slot `<<566 2721 0 2>>` (the older story
        //     version riding Map line 1 — the old "verse-repeat act")
        //     never plays and was never VM-observed;
        //   - demo `<<551 2496 0 2>>` → [551,3047) and jjfood
        //     `<<499 3374 0 2>>` → [499,3873): single type-2 slots each.
        // The old law (one act per type-2 slot in Map-section order, the
        // dispatch span stretched to the next section line) compiled the
        // stale regions as extra acts: philned's render replayed draft
        // captions and re-fired state ops deep into the golden window the
        // VM spends idle (our acts: 124+3 paras to tick 12192; VM story
        // ends inside byte 5393).
        let slot = play
            .map
            .iter()
            .find(|s| s.slot_type == 2 && s.offset >= 0)
            .ok_or("play has no act region (no type-2 Map slot)")?;
        let region = SubString {
            start: slot.offset as usize,
            end: (slot.offset + slot.length) as usize,
        };
        if region.end > raw.len() {
            return Err(format!(
                "act region [{},{}) exceeds file size {}",
                region.start, region.end, raw.len()
            ));
        }

        // WordReplace table (op 17), file order, over the FLAT chunk list
        // — deliberately not scoped to the act span: the byte-exact
        // demo/bioclass gates were produced with this table, and no
        // corpus play repeats an op-17 across edit copies (philned
        // carries none).
        let mut word_replacements = Vec::new();
        for chunk in &play.chunks {
            for (cmd, ..) in &chunk.commands {
                if let Command::WordReplace { surface, replacement } = cmd {
                    word_replacements.push((surface.clone(), replacement.clone()));
                }
            }
        }

        // The act compiles ONLY the cue records inside its own raw span —
        // the engine slices the command stream per act (FUN_1158_24f1
        // reads the slot as a SubString, main16_raw.c:25061-25062), so it
        // never sees another section's cues. The region end is the slot's
        // own length; no structural dispatch-end stretch exists.
        let paras = compile_act(raw, region, slot.char_id)?;
        Ok(SceneToken {
            play,
            acts: vec![Act { region, paras }],
            word_replacements,
        })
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
            action_offsets: Vec::new(),
        });
    }
}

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
    // region — philned's acts each walked all 402 chunk commands).
    // Ordering per record (byte-faithful on demo/bioclass):
    // - the raw bytes since the previous record bind to the open para;
    // - a Speak record opens its para FIRST, then its following text binds;
    // - op-17 contributes its SURFACE form (replacement applies at speak);
    // - any other record attaches to the open para (pre-Speak paras take
    //   the act slot's char_id — the Narrator).
    // The first type-2 span never covers a Map line in the corpus
    // (philned [1434,5393), bioclass [3524,6254), demo [551,3047),
    // jjfood [499,3873)), so no slot-record skip exists here — a region
    // naming slot records was a stale index and never plays.
    let mut paras: Vec<Para> = Vec::new();
    let mut pos = 0usize;
    // The para text-stream start (wave-30 arm-timing offsets): the first
    // byte after the para-opening Speak record. `None` before any Speak —
    // act-head debris records (pre-Speak) carry offset 0.
    let mut stream_start: Option<usize> = None;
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

        let cmd = decode_record(inner);
        match &cmd {
            Command::Speak { char_id } => {
                stream_start = Some(region.start + re);
                paras.push(Para {
                    speaker: Some(*char_id),
                    text: SubString { start: region.start, end: region.start },
                    text_bytes: Vec::new(),
                    actions: Vec::new(),
                    action_offsets: Vec::new(),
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
                let para = paras.last_mut().unwrap();
                // The offset = the byte distance from the para's
                // text-stream start to this record's `<<` — text fragments
                // AND intervening record bytes, verbatim (the engine walks
                // the para byte stream; FINDINGS.md ArmAtText). The offset
                // is meaningless until a Speak opened the stream; those
                // act-head records carry 0.
                para.action_offsets.push(
                    stream_start.map_or(0, |ss| (region.start + rs).saturating_sub(ss) as u32),
                );
                para.actions.push(c.clone());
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
        // << 9 style \rTitle\0 alignment >> — `post` captures the raw tail
        // VERBATIM (the leading `\r` escape, the `\s` escapes, the `\0`
        // terminator and the trailing bytes), mirroring hwh_hhi's op-9
        // parse (parse.rs:537-556). The w56-title lane's placement law
        // rides the escape (leading `\r` = ONE blank first line — demo's
        // two cards sit one 45-raw-px pitch below the band, census
        // target/w55-title FINDINGS §2); the unescaped `text` field strips
        // it, so the escape must reach the renderer through `post`.
        let rest = &inner[2..];
        let style_end = rest.find(' ').unwrap_or(rest.len());
        let style: i32 = rest[..style_end].trim().parse().unwrap_or(0);
        let post = rest[style_end..].to_string();
        let title_text = post
            .trim_start_matches(' ')
            .trim_start_matches("\\r")
            .split("\\0")
            .next()
            .unwrap_or("");
        return Command::Title { style, text: hwh_hhi::unescape(title_text), post };
    }

    if inner.starts_with("8 ") || inner.starts_with("8\t") {
        // << 8 sceneKey open Title\0 count (slot x y)×count >> — the
        // version-100 opening token (mirrors hwh_hhi's parse_opening).
        // Without the `\0` terminator the record falls through to the
        // integer path.
        if let Some(cmd) = decode_opening(&inner[1..]) {
            return cmd;
        }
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
        12 => Command::SlotState { slot: record_arg(args, 0), state: record_arg(args, 1) },
        _ => Command::Unknown { opcode, args: args.to_vec() },
    }
}

/// The version-100 opening token after the opcode char — mirrors
/// hwh_hhi's parse_opening (`None` → integer fallback).
fn decode_opening(rest: &str) -> Option<Command> {
    // Mirrors parse_opening: split twice at the first whitespace of
    // each run (scanf `%s` heads — separator runs are legal).
    let mut it = rest.trim_start().splitn(2, char::is_whitespace);
    let scene_key = it.next().unwrap_or("").trim().parse::<i32>().ok()?;
    let mut it = it
        .next()?
        .trim_start()
        .splitn(2, char::is_whitespace);
    let open = it.next().unwrap_or("").trim().parse::<i32>().ok()?;
    let tail = it.next()?.trim_start();
    let term = tail.find("\\0")?;
    let title = hwh_hhi::unescape(tail[..term].trim());
    let nums: Vec<i32> = tail[term + 2..]
        .split_whitespace()
        .filter_map(|s| s.parse().ok())
        .collect();
    let count = usize::try_from(nums.first().copied().unwrap_or(0)).ok()?;
    let mut placements = Vec::with_capacity(count);
    let mut idx = 1;
    while placements.len() < count && idx + 3 <= nums.len() {
        placements.push(hwh_hhi::OpeningPlacement {
            slot: nums[idx],
            x: nums[idx + 1],
            y: nums[idx + 2],
        });
        idx += 3;
    }
    Some(Command::Opening { scene_key, open, title, placements })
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
    fn bioclass_compiles_one_act_first_type2_span() {
        let raw = load("bioclass.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        // The FIRST type-2 slot in the file: Map#1's `<<3524 2730 0 2>>` —
        // the chunk body (narration + classroom dialog, the only version
        // the VM capture shows). Map#2's backward slot `<<566 2721 0 2>>`
        // names the OLDER story version riding Map line 1; it never plays
        // (the old "verse-repeat act" sat beyond every measured window).
        assert_eq!(scene.acts.len(), 1);
        assert_eq!(scene.acts[0].region, super::SubString { start: 3524, end: 6254 });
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
    fn philned_compiles_one_act_first_type2_span() {
        // Raw v100 file: parse is layout-identical to the old length-spliced
        // normalized copy (pinned by hwh-hhi parser test
        // v100_raw_parse_matches_length_spliced_normalized) — Map slot
        // offsets stay exact, so SubString assertions are unchanged.
        let raw = load("example hhi/philned.hhi");
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        assert_eq!(scene.acts.len(), 1);
        // The FIRST type-2 slot in the file, span as written: Map A's
        // `<<1434 3959 0 2>>` — copy 1 of the story, ending mid-command
        // after the final `<< 1 1 2 >>` cue. The VM capture plays exactly
        // this span and idles static from 222.5s; Map B's backward slot
        // `<<493 706 0 2>>` (Map A's own line, an older draft) and the
        // appended edit copies at [5393,12192) never play.
        assert_eq!(scene.acts[0].region, super::SubString { start: 1434, end: 5393 });
        // 45 Speak cues + the pre-Speak narration para (op-8 title).
        let spoken: Vec<_> = scene.acts[0]
            .paras
            .iter()
            .filter(|p| p.speaker.is_some())
            .collect();
        assert_eq!(spoken.len(), 46, "act paras (45 speaks + narration)");
        // The SubString law binds every stream fragment inside the span:
        // 37 of the 45 speaks carry text — the 7 others are textless
        // pose/sound handoffs (`<< 7 n >>` followed directly by action
        // records) — matching the 37 golden caption segments exactly.
        let textful = scene.acts[0]
            .paras
            .iter()
            .filter(|p| !p.text_bytes.is_empty())
            .count();
        assert_eq!(textful, 37, "textful paras == golden caption segments");
        // The act ends with the story's final cue; the trailing ", doofus."
        // fragment lies beyond the slot length and must not be spoken.
        let last = scene.acts[0].paras.last().unwrap();
        assert_eq!(last.speaker, Some(1));
        assert!(last.text_bytes.is_empty());
        assert_eq!(last.actions.len(), 2, "sound 1128 + pose");
        // The measurement-wave invariant: philned's golden post-timeskip
        // captions (evidence: recomp/target/philact/textdump.txt,
        // regenerate: cargo +stable run -p hwh-logic --example
        // dump_philned_text) live INSIDE the compiled act [1434,5393) —
        // the timeskip beat is para #023 and the final caption is
        // para #044. Compile materializes only this slot, so paras exist
        // only inside [1434,5393).
        let region = scene.acts[0].region;
        let final_caption = scene.acts[0]
            .paras
            .iter()
            .filter(|p| !p.text_bytes.is_empty())
            .last()
            .expect("act carries at least one caption");
        assert_eq!(final_caption.speaker, Some(4), "Phil's char id");
        let final_text = String::from_utf8_lossy(&final_caption.text_bytes);
        assert!(
            final_text.trim().ends_with("excellent space adventure."),
            "final caption text: {final_text:?}"
        );
        assert!(
            final_caption.text.start >= region.start && final_caption.text.end <= region.end,
            "final caption span {:?} not inside act {:?}",
            final_caption.text,
            region
        );
        let timeskip = scene.acts[0]
            .paras
            .iter()
            .find(|p| String::from_utf8_lossy(&p.text_bytes).contains("Two hours pass."))
            .expect("timeskip beat 'Two hours pass.' present in the act");
        assert!(
            timeskip.text.start >= region.start && timeskip.text.end <= region.end,
            "timeskip span {:?} not inside act {:?}",
            timeskip.text,
            region
        );
    }

    #[test]
    fn jjfood_binds_every_speak_record_in_its_own_span() {
        // Raw v100 file: parse is layout-identical to the old length-spliced
        // normalized copy (pinned by hwh-hhi parser test
        // v100_raw_parse_matches_length_spliced_normalized) — Map slot
        // offsets stay exact, so SubString assertions are unchanged.
        let raw = load("example hhi/jjfood.hhi");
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
