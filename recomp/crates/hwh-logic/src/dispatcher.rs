//! Opcode dispatcher — ActionSet → HostDispatch calls, in order.
//!
//! Semantic port of the ActionSet processor (`FUN_1148_24cb`) and instruction
//! dispatch (`FUN_1148_2dee`): walk each para's actions in ActionSet order
//! and issue the matching host call. Speech orchestration follows
//! `PrepareToSpeakText` (`FUN_1158_39be`, which drives the chop loop
//! `FUN_1158_3c10` over the `FUN_1158_1c24` backward scan): text is
//! WordReplace-processed at speak time and `FUN_1158_1e01` posts a 27-byte
//! START cue request onto the
//! shared queue at thing+0x6e — front-insert when non-empty, else append
//! (`1020:090e`; the 33-byte STOP counterpart is `FUN_1158_1eba`), the
//! "Silence" fallback substitutes for unpreparable text
//! (`FUN_1158_24f1`, main16_raw.c:30074), and completion is POLLED
//! downstream (voice+0x10/+0x14) — this dispatcher only issues intents.

use crate::dispatch::errors;
use crate::dispatch::HostDispatch;
use crate::tokens::SceneToken;
use crate::state_ops::StateOpKind;

/// What to do when a para's speech span is empty (textless speaker handoff).
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum EmptySpeech {
    /// Skip the speak (engine: empty cues produce no narration request).
    Skip,
    /// Speak the literal "Silence" fallback text (FUN_1158_24f1 behavior).
    Silence,
}

/// Per-action seam for [`dispatch_para`]: what to do with each action in
/// the para walk.
pub trait ParaHooks {
    /// A state op hit its caption-boundary cue (`fire_tick`): the ARM
    /// side of the seg-1160 armed-slot machinery (wave-22 SlotPort) —
    /// the hook enqueues the record into the queue surface's
    /// [`hwh_logic::jobs::SlotDrain`] (guard
    /// [`hwh_logic::jobs::SlotGuard::AtTick`]), and the FIRE is the
    /// drain at the pump re-entry that crosses that tick
    /// (FUN_1160_0324 arm → 0389 clear → 03d1 fire-once;
    /// main16_raw.c:31955-32039). The op-12/kind-3 records ride the
    /// same drain through the play-side hook (their guard is the
    /// speech-stop class — see play_hhi `dispatch_actions`).
    fn arm_state_op(&mut self, fire_tick: u64, kind: StateOpKind, char_id: i32, payload: i32);
    /// An ordinary action (or a state op with no derived boundary):
    /// issue it immediately. `offset` = the action record's arm-timing
    /// offset in the para's text stream ([`crate::tokens::Para::
    /// action_offsets`]; the wave-30 law's stream position — consumers
    /// without a speech window ignore it).
    fn immediate(&mut self, action: &hwh_hhi::Command, offset: u32);
}

/// The actions that ride as state ops (SLICE 33e): op-2 Mood and op-4
/// "Facing" (a pose in disguise). Everything else is immediate.
fn state_op(action: &hwh_hhi::Command) -> Option<(StateOpKind, i32, i32)> {
    match action {
        hwh_hhi::Command::Mood { char_id, mood } => Some((StateOpKind::Mood, *char_id, *mood)),
        hwh_hhi::Command::Facing { char_id, facing } => {
            Some((StateOpKind::Facing, *char_id, *facing))
        }
        _ => None,
    }
}

/// Walk ONE para's actions in ActionSet order — the per-para half of
/// [`dispatch_act`]'s walk. Each op-2/op-4 state op consults `gate`
/// (kind, char_id, payload, stream offset → fire tick): `Some` arms via
/// [`ParaHooks::arm_state_op`] (the arm pass — the record waits in the
/// queue surface's [`hwh_logic::jobs::SlotDrain`] for the guarded
/// boundary), `None` falls through to
/// [`ParaHooks::immediate`] like every other action. Call order is the
/// ActionSet order, each decision resolved in place.
pub fn dispatch_para(
    hooks: &mut dyn ParaHooks,
    scene: &SceneToken,
    act_index: usize,
    para_index: usize,
    gate: &dyn Fn(StateOpKind, i32, i32, u32) -> Option<u64>,
) {
    let para = &scene.acts[act_index].paras[para_index];
    for (i, action) in para.actions.iter().enumerate() {
        let offset = para.action_offsets.get(i).copied().unwrap_or(0);
        if let Some((kind, char_id, payload)) = state_op(action) {
            if let Some(fire_tick) = gate(kind, char_id, payload, offset) {
                hooks.arm_state_op(fire_tick, kind, char_id, payload);
                continue;
            }
        }
        hooks.immediate(action, offset);
    }
}

/// Host seam for [`dispatch_para`]: the act walk has no caption pages to
/// gate state ops on, so its gate is always None and every action issues
/// immediately (the arm path drains as the matching host call).
struct HostHooks<'h> {
    host: &'h mut dyn HostDispatch,
}

impl ParaHooks for HostHooks<'_> {
    fn arm_state_op(&mut self, _fire_tick: u64, kind: StateOpKind, char_id: i32, payload: i32) {
        match kind {
            StateOpKind::Mood => self.host.mood(char_id, payload),
            StateOpKind::Facing => self.host.face(char_id, payload),
        }
    }

    fn immediate(&mut self, action: &hwh_hhi::Command, _offset: u32) {
        match action {
            hwh_hhi::Command::Pose { char_id, pose } => self.host.pose(*char_id, *pose),
            hwh_hhi::Command::Mood { char_id, mood } => self.host.mood(*char_id, *mood),
            hwh_hhi::Command::MoveTo { char_id, x, y } => self.host.move_to(*char_id, *x, *y),
            hwh_hhi::Command::Facing { char_id, facing } => self.host.face(*char_id, *facing),
            hwh_hhi::Command::Animate { char_id, dx, dy, mode } => {
                self.host.animate(*char_id, *dx, *dy, *mode)
            }
            hwh_hhi::Command::Visibility { char_id, state } => {
                self.host.visibility(*char_id, *state)
            }
            hwh_hhi::Command::Action { char_id, count } => self.host.action(*char_id, *count),
            hwh_hhi::Command::Sound { resource_id } => self.host.sound_play(*resource_id),
            hwh_hhi::Command::Shot { fields } => self.host.shot(fields),
            hwh_hhi::Command::Title { style, text, .. } => self.host.title(*style, text),
            hwh_hhi::Command::Opening { scene_key, open, title, placements, .. } => {
                // The v100 opening token, in engine order: the scene-set
                // FIRST (field A IS the scene key — direct SCNE address,
                // VM-proven 2026-10-13, see dispatch.rs `opening_scene`),
                // then the card title through the title seam (op-8
                // carries no op-9 style, so `open` ∈ {0,1} rides the
                // style channel), then the placement records in file
                // order. The token's full runtime consumer is UNLOCATED
                // in the recovered decomp — the port applies the
                // VM-verified visual law.
                self.host.opening_scene(*scene_key);
                self.host.title(*open, title);
                for p in placements {
                    self.host.opening_place(p.slot, p.x, p.y);
                }
            }
            hwh_hhi::Command::SlotState { slot, state } => {
                // The v100 per-slot toggle: log-only until the visual
                // law is resolved (no art change).
                self.host.slot_state(*slot, *state);
            }
            hwh_hhi::Command::Beat { beat } => self.host.beat(*beat),
            hwh_hhi::Command::WordReplace { .. } => {
                // Table entry, applied at speak time (see dispatch_act).
            }
            hwh_hhi::Command::Speak { .. } => {
                // Handled by the para speaker, not an action.
            }
            hwh_hhi::Command::Unknown { opcode, args } => {
                // Unknown instruction = the decomp's bad-instruction path;
                // surface it through the host rather than silently skipping.
                self.host.title(-1, &format!(
                    "{}: opcode {opcode} args {args:?}",
                    errors::BAD_INSTRUCTION_TYPE_IN_ACTIONSET
                ));
            }
        }
    }
}

/// Dispatch one act's paragraphs to the host, in order.
pub fn dispatch_act(
    host: &mut dyn HostDispatch,
    scene: &SceneToken,
    act_index: usize,
    empty_speech: EmptySpeech,
) {
    let no_gate = |_: StateOpKind, _: i32, _: i32, _: u32| -> Option<u64> { None };
    let act = &scene.acts[act_index];
    for pi in 0..act.paras.len() {
        {
            let mut hooks = HostHooks { host: &mut *host };
            dispatch_para(&mut hooks, scene, act_index, pi, &no_gate);
        }
        let para = &act.paras[pi];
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
        // makes the walk invisible in the original recording. It fires
        // once: the play has ONE act (the old per-act doubling was the
        // verse-repeat artifact of the multi-act law).
        let pairs: Vec<_> = host
            .calls
            .iter()
            .enumerate()
            .filter(|(_, c)| c.starts_with("animate "))
            .collect();
        assert_eq!(pairs.len(), 1, "bioclass animates once");
        for (i, (_, c)) in pairs.iter().enumerate() {
            assert_eq!(c.as_str(), "animate 1 -88 50 1", "pair {i}");
            let (ni, nc) = pairs[i];
            assert_eq!(host.calls[ni + 1], "move 1 51 36", "op-3 anchor after {nc:?}");
        }
        // Susan's placements fire once each: `<< 3 5 247 9 >>` and
        // `<< 3 5 323 26 >>`.
        assert_eq!(host.calls.iter().filter(|c| c.as_str() == "move 5 247 9").count(), 1);
        assert_eq!(host.calls.iter().filter(|c| c.as_str() == "move 5 323 26").count(), 1);
    }

    #[test]
    fn v100_opening_and_slot_state_dispatch() {
        // Brndead (v100): the chunk opens with the op-8 opening token —
        // the scene-set FIRST (A=26 → SCNE 26 'operating room'), the
        // card title through the title seam, then the two placement
        // records in file order — and carries 7 op-12 slot toggles.
        let raw = std::fs::read(repo_root().join("example hhi/Brndead.hhi")).unwrap();
        let play = parse(&raw).unwrap();
        let scene = SceneToken::compile(play, &raw).unwrap();
        let mut host = MockHost::default();
        dispatch_act(&mut host, &scene, 0, EmptySpeech::Skip);

        assert_eq!(host.calls[0], "opening_scene 26", "calls[0]");
        assert_eq!(host.calls[1], r#"title 1 "Braindead in the O.R.""#, "calls[1]");
        assert_eq!(host.calls[2], "opening_place 9 120 34", "calls[2]");
        assert_eq!(host.calls[3], "opening_place 4 317 46", "calls[3]");
        let states: Vec<_> = host
            .calls
            .iter()
            .filter(|c| c.starts_with("slot_state "))
            .collect();
        assert_eq!(states.len(), 7, "7 op-12 toggles: {states:?}");
        assert!(host
            .calls
            .iter()
            .all(|c| !c.contains("Bad_instruction_type_in_ActionSe: opcode 8")
                && !c.contains("Bad_instruction_type_in_ActionSe: opcode 12")));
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
