//! The host dispatch seam — the `_SCRIPTMAIN` function-pointer table as a
//! trait (`main16_raw.c:6687`: `_SCRIPTMAIN` stores the host table into
//! `DAT_11c0_4f0c` / `DAT_11c0_4f10`). Logic NEVER touches pixels/audio/
//! timers directly; every effect goes through this trait (ticket 009).

/// Intents the game logic sends to the engine host, in ActionSet order.
pub trait HostDispatch {
    // ── Actor staging (opcodes 1,2,3,4,15,16,19) ──
    fn pose(&mut self, char_id: i32, pose: i32);
    fn mood(&mut self, char_id: i32, mood: i32);
    fn move_to(&mut self, char_id: i32, x: i32, y: i32);
    fn face(&mut self, char_id: i32, facing: i32);
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32);
    fn visibility(&mut self, char_id: i32, state: i32);
    fn action(&mut self, char_id: i32, count: i32);

    // ── Sound (HHI-command seam; NOT FUN_1008_0ef8/100d/103c — those are
    //    thing-engine field get/set forwarders, see PROGRESS 33u) ──
    fn sound_play(&mut self, resource_id: i32);
    fn sound_stop(&mut self, resource_id: i32);
    fn sound_volume(&mut self, resource_id: i32, volume: i32);

    // ── Scene (op 18 shot; op 9 title; op 13 beat) ──
    fn shot(&mut self, fields: &[i32]);
    fn title(&mut self, style: i32, text: &str);
    fn beat(&mut self, beat: i32);

    // ── Speech orchestration (FUN_1158_1e01 start / FUN_1158_1eba stop) ──
    /// Start speaking: char speaks `text` (already WordReplace-processed).
    /// Completion is POLLED (voice+0x10 status / +0x14 done flag,
    /// `main16_raw.c:35035/35049`) — not callback-driven.
    fn speak_start(&mut self, char_id: i32, text: &str);
    fn speak_stop(&mut self, char_id: i32);
}

/// A mock host recording dispatch calls, for logic tests (order-asserted).
#[derive(Default)]
pub struct MockHost {
    pub calls: Vec<String>,
}

/// Error strings preserved verbatim from the decomp (they are behavior).
pub mod errors {
    pub const ATTEMPT_TO_SPEAK_AN_EMPTY_STRING: &str = "Attempt_to_speak_an_empty_string";
    pub const BAD_INSTRUCTION_TYPE_IN_ACTIONSET: &str = "Bad_instruction_type_in_ActionSe";
    pub const SILENCE: &str = "Silence";
}

impl MockHost {
    fn rec(&mut self, s: String) {
        self.calls.push(s);
    }
}

impl HostDispatch for MockHost {
    fn pose(&mut self, char_id: i32, pose: i32) {
        self.rec(format!("pose {char_id} {pose}"));
    }
    fn mood(&mut self, char_id: i32, mood: i32) {
        self.rec(format!("mood {char_id} {mood}"));
    }
    fn move_to(&mut self, char_id: i32, x: i32, y: i32) {
        self.rec(format!("move {char_id} {x} {y}"));
    }
    fn face(&mut self, char_id: i32, facing: i32) {
        self.rec(format!("face {char_id} {facing}"));
    }
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
        self.rec(format!("animate {char_id} {dx} {dy} {mode}"));
    }
    fn visibility(&mut self, char_id: i32, state: i32) {
        self.rec(format!("visibility {char_id} {state}"));
    }
    fn action(&mut self, char_id: i32, count: i32) {
        self.rec(format!("action {char_id} {count}"));
    }
    fn sound_play(&mut self, resource_id: i32) {
        self.rec(format!("sound_play {resource_id}"));
    }
    fn sound_stop(&mut self, resource_id: i32) {
        self.rec(format!("sound_stop {resource_id}"));
    }
    fn sound_volume(&mut self, resource_id: i32, volume: i32) {
        self.rec(format!("sound_volume {resource_id} {volume}"));
    }
    fn shot(&mut self, fields: &[i32]) {
        self.rec(format!("shot {fields:?}"));
    }
    fn title(&mut self, style: i32, text: &str) {
        self.rec(format!("title {style} {text:?}"));
    }
    fn beat(&mut self, beat: i32) {
        self.rec(format!("beat {beat}"));
    }
    fn speak_start(&mut self, char_id: i32, text: &str) {
        self.rec(format!("speak_start {char_id} {text:?}"));
    }
    fn speak_stop(&mut self, char_id: i32) {
        self.rec(format!("speak_stop {char_id}"));
    }
}
