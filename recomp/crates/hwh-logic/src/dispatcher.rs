//! Opcode dispatcher — ActionSet → HostDispatch calls, in order.
//!
//! Semantic port of the ActionSet processor (`FUN_1148_24cb`) and instruction
//! dispatch (`FUN_1148_2dee`): walk each para's actions in ActionSet order
//! and issue the matching host call. Speech orchestration follows
//! `PrepareToSpeakText` (`FUN_1158_1c24`): text is WordReplace-processed at
//! speak time (`FUN_1158_1e01` formats `<< %hd %s %s >>` pairs), the
//! "Silence" fallback substitutes for unpreparable text
//! (`FUN_1158_24f1`, main16_raw.c:30074), and completion is POLLED
//! downstream (voice+0x10/+0x14) — this dispatcher only issues intents.

use crate::dispatch::errors;
use crate::dispatch::HostDispatch;
use crate::tokens::SceneToken;

/// What to do when a para's speech span is empty (textless speaker handoff).
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum EmptySpeech {
    /// Skip the speak (engine: empty cues produce no narration request).
    Skip,
    /// Speak the literal "Silence" fallback text (FUN_1158_24f1 behavior).
    Silence,
}

/// Dispatch one act's paragraphs to the host, in order.
pub fn dispatch_act(
    host: &mut dyn HostDispatch,
    scene: &SceneToken,
    act_index: usize,
    empty_speech: EmptySpeech,
) {
    let act = &scene.acts[act_index];
    for para in &act.paras {
        for action in &para.actions {
            match action {
                hwh_hhi::Command::Pose { char_id, pose } => host.pose(*char_id, *pose),
                hwh_hhi::Command::Mood { char_id, mood } => host.mood(*char_id, *mood),
                hwh_hhi::Command::MoveTo { char_id, x, y } => host.move_to(*char_id, *x, *y),
                hwh_hhi::Command::Facing { char_id, facing } => host.face(*char_id, *facing),
                hwh_hhi::Command::Animate { char_id, dx, dy, mode } => {
                    host.animate(*char_id, *dx, *dy, *mode)
                }
                hwh_hhi::Command::Visibility { char_id, state } => {
                    host.visibility(*char_id, *state)
                }
                hwh_hhi::Command::Action { char_id, count } => host.action(*char_id, *count),
                hwh_hhi::Command::Sound { resource_id } => host.sound_play(*resource_id),
                hwh_hhi::Command::Shot { fields } => host.shot(fields),
                hwh_hhi::Command::Title { style, text } => host.title(*style, text),
                hwh_hhi::Command::Beat { beat } => host.beat(*beat),
                hwh_hhi::Command::WordReplace { .. } => {
                    // Table entry, applied at speak time (see below).
                }
                hwh_hhi::Command::Speak { .. } => {
                    // Handled by the para speaker below, not an action.
                }
                hwh_hhi::Command::Unknown { opcode, args } => {
                    // Unknown instruction = the decomp's bad-instruction path;
                    // surface it through the host rather than silently skipping.
                    host.title(-1, &format!(
                        "{}: opcode {opcode} args {args:?}",
                        errors::BAD_INSTRUCTION_TYPE_IN_ACTIONSET
                    ));
                }
            }
        }
        if let Some(char_id) = para.speaker {
            // Spoken text bytes were assembled at compile time (fragments +
            // op-17 surfaces). Empty-guard follows FUN_1158_24f1.
            let text = para.raw_text();
            if text.trim().is_empty() {
                match empty_speech {
                    EmptySpeech::Skip => {}
                    EmptySpeech::Silence => host.speak_start(char_id, errors::SILENCE),
                }
            } else {
                let processed = scene.apply_word_replacements(&text);
                if std::env::var("HWH_DEBUG").is_ok() {
                    eprintln!("speak {char_id}: {processed:?}");
                }
                host.speak_start(char_id, &processed);
            }
        }
    }
}

impl crate::tokens::Para {
    /// The para's assembled spoken text.
    pub fn raw_text(&self) -> String {
        String::from_utf8_lossy(&self.text_bytes).into_owned()
    }
}

#[cfg(test)]
mod tests {
    use super::{dispatch_act, EmptySpeech};
    use crate::dispatch::MockHost;
    use crate::tokens::SceneToken;
    use hwh_hhi::parse;

    fn repo_root() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .unwrap()
    }

    #[test]
    fn demo_dispatch_call_order() {
        let raw = std::fs::read(repo_root().join("demo.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let mut host = MockHost::default();
        dispatch_act(&mut host, &scene, 0, EmptySpeech::Skip);

        // First calls: the opening shot + sound precede the title cue.
        assert!(host.calls[0].starts_with("shot "), "calls[0] = {:?}", host.calls[0]);
        assert_eq!(host.calls[1], "sound_play 1538");
        // The title carries the opening narration text, spoken by the
        // Narrator (char 0) — the first speak_start follows the title.
        let first_speak = host.calls.iter().position(|c| c.starts_with("speak_start")).unwrap();
        assert!(host.calls[first_speak].starts_with("speak_start 0 "));
        assert!(host.calls[first_speak - 1].starts_with("title "), "{:?}", host.calls[first_speak - 1]);

        // WordReplace: Gary's "minute " → "menete" line.
        let menete = host.calls.iter().find(|c| c.contains("menete")).expect("menete spoken");
        assert!(!menete.contains("minute "), "surface replaced: {menete:?}");

        // 19 speaks issued: of the 20 speaker-carrying paras, only speak
        // #12 (cue 36) is textless (Skip). No speak_stop from the dispatcher
        // (speech completion is POLLED downstream, FUN_1198_03bf).
        let speaks = host.calls.iter().filter(|c| c.starts_with("speak_start")).count();
        assert_eq!(speaks, 19, "speaks: {speaks}");
        assert!(host.calls.iter().all(|c| !c.starts_with("speak_stop")));

        // op-15 Animate rides the shipped parse/dispatch path: demo's only
        // one is `<< 15 3 237 54 0 >>` for char 3 (Matt), immediately
        // followed by `<< 3 3 115 50 >>` — assert exact fields, adjacency.
        let ai = host.calls.iter().position(|c| c.starts_with("animate ")).expect("demo animates once");
        assert_eq!(host.calls[ai], "animate 3 237 54 0");
        assert_eq!(host.calls[ai + 1], "move 3 115 50", "op-3 follows op-15 same tick");
        assert_eq!(host.calls.iter().filter(|c| c.starts_with("animate ")).count(), 1);
    }

    #[test]
    fn bioclass_dispatch_moves_exact() {
        let raw = std::fs::read(repo_root().join("bioclass.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let mut host = MockHost::default();
        for act in 0..scene.acts.len() {
            dispatch_act(&mut host, &scene, act, EmptySpeech::Skip);
        }

        // bioclass's only op-15: `<< 15 1 -88 50 1 >>` (Gus), each time
        // followed by the op-3 anchor `<< 3 1 51 36 >>` — the pairing that
        // makes the walk invisible in the original recording. It appears
        // once per act (the verse repeats).
        let pairs: Vec<_> = host
            .calls
            .iter()
            .enumerate()
            .filter(|(_, c)| c.starts_with("animate "))
            .collect();
        assert_eq!(pairs.len(), 2, "bioclass animates once per act");
        for (i, (_, c)) in pairs.iter().enumerate() {
            assert_eq!(c.as_str(), "animate 1 -88 50 1", "pair {i}");
            let (ni, nc) = pairs[i];
            assert_eq!(host.calls[ni + 1], "move 1 51 36", "op-3 anchor after {nc:?}");
        }
        // Susan's placements repeat with the verse: `<< 3 5 247 9 >>` and
        // `<< 3 5 323 26 >>` each fire once per act.
        assert_eq!(host.calls.iter().filter(|c| c.as_str() == "move 5 247 9").count(), 2);
        assert_eq!(host.calls.iter().filter(|c| c.as_str() == "move 5 323 26").count(), 2);
    }

    #[test]
    fn empty_speech_silence_fallback() {
        let raw = std::fs::read(repo_root().join("demo.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let mut host = MockHost::default();
        dispatch_act(&mut host, &scene, 0, EmptySpeech::Silence);
        let silences = host
            .calls
            .iter()
            .filter(|c| c.contains("Silence"))
            .count();
        assert_eq!(silences, 1, "textless paras speak 'Silence': {silences}");
    }
}
