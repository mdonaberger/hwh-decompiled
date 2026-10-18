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

    // ── Scene (op 18 shot; op 9 title; op 13 beat; v100 op 8 opening) ──
    fn shot(&mut self, fields: &[i32]);
    fn title(&mut self, style: i32, text: &str);
    fn beat(&mut self, beat: i32);

    // ── Version-100 opening/slot-state (ops 8, 12; handlers UNLOCATED in
    //    the recovered decomp — seams carry the VM-verified corpus laws) ──
    /// The op-8 opening token's scene-set, fired BEFORE the token's title
    /// (stage the scene, then the cast). `scene_key` (field A) addresses
    /// the SCNE table DIRECTLY — NO +24 (that law belongs to the op-18
    /// feature field). VM-proven 2026-10-13 over the user corpus:
    /// philned A=11 → SCNE 11 'spaceship' → Im08 family 110 (NCC
    /// 0.66-0.82 across all 515 capture frames), jjfood A=17 → SCNE 17
    /// 'cafeteria / at the food counter' → Im08 170 (NCC 0.53-0.67
    /// across all 443); the (A+24) candidates score ≈ 0 and the scene
    /// names match the play titles. Backdrop = Im08 family scene*10,
    /// the same family law as the op-18 cut (hwh_logic::shot).
    fn opening_scene(&mut self, scene_key: i32);
    /// One `(slot x y)` record of the op-8 opening token, dispatched in
    /// record order after the token's title. 1170:1c97 membership law:
    /// opening-list records start on-stage.
    fn opening_place(&mut self, slot: i32, x: i32, y: i32);
    /// The op-12 per-slot two-state toggle (state ∈ {1,2} corpus-wide).
    /// The visual law is unresolved; hosts carry the state and change no art.
    fn slot_state(&mut self, slot: i32, state: i32);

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
    /// Raw-binary verified (NE data seg, file 0x8C000+0x2b06 = 11c0:2b06): the
    /// string carries SPACES; the underscore/32-char-truncated forms elsewhere
    /// in this module are Ghidra sanitization artifacts kept for surface
    /// stability. Raised by `insert_token_general` before any other effect.
    pub const ATTEMPT_TO_INSERT_A_NIL_TOKEN: &str =
        "Attempt to insert a nil token in Show::insertTokenGeneral";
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
    fn opening_scene(&mut self, scene_key: i32) {
        self.rec(format!("opening_scene {scene_key}"));
    }
    fn opening_place(&mut self, slot: i32, x: i32, y: i32) {
        self.rec(format!("opening_place {slot} {x} {y}"));
    }
    fn slot_state(&mut self, slot: i32, state: i32) {
        self.rec(format!("slot_state {slot} {state}"));
    }
}

/// Insert-record identity. The binary passes/stores/compares 16:16 far
/// pointers (`les bx,[token]`); the port only needs equality-vs-nil, so ids
/// model the pointers and `0` is nil (asm tests use `or eax,eax` / `je`,
/// 1148:0x3423-0x342b).
pub type TokenRef = u32;

/// Show-side mutable fields the insert funnel touches, with their binary
/// offsets (scene far arg = [bp+6] of FUN_1148_33a6; all cites are seg-1148
/// offsets unless noted).
#[derive(Debug, Default, Clone)]
pub struct InsertState {
    /// scene+0xbb: append-position cache valid flag (read by 3be5 @3bf9).
    pub cache_bb: bool,
    /// scene+0x9a: cached position dword #1 (3be5 cached branch @3c01-3c0d).
    pub cache_9a: i32,
    /// scene+0x9e: cached position dword #2 (3be5 cached branch @3c11-3c1d).
    pub cache_9e: i32,
    /// scene→+0x60 message object → byte +0x14, set to 1 on success
    /// (@34ef-34f6: `les bx,[scene]; les bx,es:[bx+0x60]; mov byte
    /// es:[bx+0x14],1`).
    pub dirty_14: bool,
}

/// The token object's virtual slot 13 (`*token` vtable, offset +0x34): called
/// cdecl with the object alone, return value in AX discarded — 33ce-33de
/// (token), 344b-3455 (fetched record), 3487-3491 (token again).
///
/// Slot identity is UNRESOLVED: the 1148:02a2 "vtable" candidate next to the
/// SceneToken ctor (row 67, FUN_1148_02f8) disassembles as data, not code
/// pointers — slot names stay unmodeled and the walk stays a notification.
pub trait InsertTokenVt {
    fn walk_vt_34(&mut self, obj: TokenRef);
}

/// Engine-side seam of the insert funnel: the MAIN16 wrapper funnels it
/// calls, in call order. The HH16 handlers behind api slots +0x58/+0x8c/+0x90
/// are NOT recovered (shape-level ports; slots cite the `DAT_11c0_4f10`
/// vtable, `lcall es:[bx+off]` per wrapper).
pub trait InsertEngine {
    /// FUN_1148_1796(scene, token, index, 0) @33f4 — predecessor-position
    /// lookup. Identity is [INFERENCE]: shape = EventToken ctor (row 69,
    /// 0x1b16) + event creation (row 68, 0x196e) + consults 3be5 (call at
    /// 0x19b2); the `getPreceedingToken` assert string (11c0:2a6e) is pushed
    /// at 1148:0f0f (a sibling lookup), not inside 1796.
    fn predecessor_1796(&mut self, token: TokenRef, index: i32);

    /// FUN_1008_1165(thing = *(scene+0x66/0x68), -1, index+1, &out) — thin
    /// forwarder to api+0x90 (`les bx,[0x4f10]; lcall es:[bx+0x90]`,
    /// 1008:0x118e-0x1192), args (inner_thing = *(thing+0xa), -1, index+1,
    /// &out). Returns (record far ptr from DX:AX, out dword filled by the
    /// handler). Handler HH16 1020:013b NOT recovered (residual).
    fn api_90_fetch(&mut self, index_plus_1: i32) -> (Option<TokenRef>, i32);

    /// FUN_1190_1be4(-1, obj) — fixups 0x343e/0x347a → 1190:0x1be4; shape
    /// only (8-byte call, each site sits 12 bytes above a vt+0x34 walk).
    fn unlink_1be4(&mut self, obj: TokenRef);

    /// FUN_1190_1e56(obj) — byte predicate whose AL result gates the
    /// api+0x8c apply inside 3b4b (`or al,al; je` @3b6a; fixup 0x3b63).
    fn pred_1e56(&mut self, obj: TokenRef) -> bool;

    /// FUN_1008_112f(inner_thing, obj, pos) — api+0x8c
    /// (`lcall es:[bx+0x8c]`, 1008:0x1159). W43-RING byte decode (SPEC
    /// §1.4): the api tables are `[0x4f0c]` = obj+0, `[0x4f10]` = obj+4
    /// (proven by the ACTN Face op's `[0x4f0c]+0x30` and the `FUN_1078_036d`
    /// ctor store order matching the HH16 entry-16 fixup block 1:1), so
    /// +0x8c on `[0x4f10]` = **obj+0x90 = HH16 1020:13b = HIT TEST** —
    /// `hit_test(thing, x, y) -> bool` (1020:0153-0190: thing sprite
    /// presence, arg minus thing xy, masked pixel probe via 10f0:3cfe).
    /// `pos` here is really the (x, y) pair's dword. The shape-level port
    /// below stays faithful; only the "apply to the thing" READING was
    /// wrong — 33a6 is the interactive "insert the token at the index of
    /// the thing hit at (x,y)" funnel, NOT the actor stacking mechanism
    /// (the stack is the 0x5648 ring: ctor tail-append + restage re-stamp,
    /// w43-ring SPEC §1.2/§1.5).
    fn api_8c_apply(&mut self, obj: TokenRef, pos: i32);

    /// FUN_1008_0ec1(inner_thing, &out1, &out2) — api+0x58
    /// (`lcall es:[bx+0x58]`, 1008:0x0eed). Handler NOT recovered (residual;
    /// note the WALK_STEPPER_SPEC "+0x58 = SetThingU16(-1)" mapping does not
    /// match this (thing, ptr, ptr) 12-byte call shape).
    fn api_58_positions(&mut self) -> (i32, i32);

    /// FUN_1148_3d8d(scene, -1, -1) @34e9 — the both-args-minus-1 branch
    /// (@3d9e-3dac); per PROGRESS rows 65/66 it reaches api+0x74
    /// (thing+0x32 word write) and api+0x78 (cel getter).
    fn reset_3d8d(&mut self);
}

/// FUN_1148_3b4b(scene, obj, pos) @346d/34d5: if the 1190:1e56 byte predicate
/// holds, funnel (obj, pos) through api+0x8c (@3b6a-3b88) — which is the
/// HH16 HIT TEST (obj+0x90 = 1020:13b), not an apply: `pos` = the clicked
/// (x, y) dword (w43-ring SPEC §1.4; the shape-level port stays faithful).
fn apply_3b4b(engine: &mut dyn InsertEngine, obj: TokenRef, pos: i32) {
    if engine.pred_1e56(obj) {
        engine.api_8c_apply(obj, pos);
    }
}

/// FUN_1148_3be5(scene, &out1, &out2) @34ad: cached path returns
/// scene+0x9a/+0x9e verbatim when scene+0xbb is set; otherwise computes both
/// through api+0x58 (funnel @3bf9-3c3f).
fn resolve_3be5(engine: &mut dyn InsertEngine, state: &InsertState) -> (i32, i32) {
    if state.cache_bb {
        (state.cache_9a, state.cache_9e)
    } else {
        engine.api_58_positions()
    }
}

/// `Show::insertTokenGeneral(scene, token, index)` — MAIN16 1148:33a6..3501.
///
/// The ledger row's "get-instruction" label is misleading: this is the
/// show-side token-INSERT funnel that the record funnel (row 73,
/// FUN_1148_2dee) and 14 near-call sites (seg1148 0x1a0e, 0x1a92, 0x1f46,
/// 0x213e, 0x21df, 0x227b, 0x28d3, 0x29df, 0x2ae9, 0x300b, 0x30e5, 0x31bf,
/// 0x32a1, 0x3384) drive. Body recovered from the raw NE bytes
/// (iso_extract/MAIN16.DLL seg 1148, file 0x63600+0x33a6..0x3502; the decomp
/// at main16_raw.c:26506-26689 is stack-garbled — see the 26504 WARNING — so
/// every offset below is from disassembly, not the decomp text).
///
/// Far args [bp+6]=scene, [bp+0xa]=token, [bp+0xe]=index (12 arg bytes,
/// prologue stack check `mov ax,0xc` @33b0). Returns VOID (`retf` @3501, no
/// AX/DX set — every caller site adds exactly 12 bytes).
///
/// Body law, in binary order:
/// 1. `token == nil` → raise [`errors::ATTEMPT_TO_INSERT_A_NIL_TOKEN`] via
///    `push ds; push 0x2b06; lcall 10e0:1a6d` (@33b8-33cb; push site 0x33bf)
///    and bail — no other effect.
/// 2. vt walk on token (33ce-33de).
/// 3. [`InsertEngine::predecessor_1796`] (@33f4).
/// 4. [`InsertEngine::api_90_fetch`] with `index+1` (dword `inc eax` @3412;
///    call @3415, fixup 0x3416 → 1008:0x1165); record → [bp-0xa], out dword
///    → [bp-6].
/// 5. record branch (@3423-3432 `or eax,eax; je` / `cmp eax,token; je`):
///    skip entirely when record is nil or IS the token; otherwise
///    [`InsertEngine::unlink_1be4`] (@343d), vt walk (@344b-3455),
///    [`apply_3b4b`] with the out dword (@346d).
/// 6. token tail: [`InsertEngine::unlink_1be4`] (@347a) + vt walk
///    (@3487-3491) — unconditional.
/// 7. position: `index == -1` (@3494) → [`resolve_3be5`] then `pos = out1-1`
///    (`dec dword [bp-6]` @34b3); else `pos = index` (@34bb-34bf).
/// 8. [`apply_3b4b`] with token (@34c3-34d5).
/// 9. [`InsertEngine::reset_3d8d`] (@34e9).
/// 10. dirty flag (see [`InsertState::dirty_14`]), epilogue, `retf`.
pub fn insert_token_general(
    vt: &mut dyn InsertTokenVt,
    engine: &mut dyn InsertEngine,
    state: &mut InsertState,
    token: TokenRef,
    index: i32,
) -> Result<(), &'static str> {
    // 1. nil guard (33b8-33cb). The binary raise exits through the same
    // epilogue — success and failure both return void; the port marks the
    // failure with the raised string.
    if token == 0 {
        return Err(errors::ATTEMPT_TO_INSERT_A_NIL_TOKEN);
    }
    // 2.
    vt.walk_vt_34(token);
    // 3.
    engine.predecessor_1796(token, index);
    // 4.
    let (rec, out) = engine.api_90_fetch(index.wrapping_add(1));
    // 5.
    if let Some(rec) = rec {
        if rec != token {
            engine.unlink_1be4(rec);
            vt.walk_vt_34(rec);
            apply_3b4b(engine, rec, out);
        }
    }
    // 6.
    engine.unlink_1be4(token);
    vt.walk_vt_34(token);
    // 7.
    let pos = if index == -1 {
        resolve_3be5(engine, state).0.wrapping_sub(1)
    } else {
        index
    };
    // 8.
    apply_3b4b(engine, token, pos);
    // 9.
    engine.reset_3d8d();
    // 10.
    state.dirty_14 = true;
    Ok(())
}

#[cfg(test)]
mod insert_tests {
    use super::{errors, insert_token_general, InsertEngine, InsertState,
                InsertTokenVt, TokenRef};

    #[derive(Default)]
    struct RecVt {
        calls: Vec<String>,
    }
    impl InsertTokenVt for RecVt {
        fn walk_vt_34(&mut self, obj: TokenRef) {
            self.calls.push(format!("vt34 {obj}"));
        }
    }

    #[derive(Default)]
    struct RecEngine {
        calls: Vec<String>,
        /// api_90_fetch → (record, out)
        fetch: (Option<TokenRef>, i32),
        /// api_58_positions → (out1, out2)
        positions: (i32, i32),
        /// pred_1e56 →
        pred: bool,
    }
    impl InsertEngine for RecEngine {
        fn predecessor_1796(&mut self, token: TokenRef, index: i32) {
            self.calls.push(format!("pred1796 t{token} i{index}"));
        }
        fn api_90_fetch(&mut self, index_plus_1: i32) -> (Option<TokenRef>, i32) {
            self.calls.push(format!("fetch idx+1={index_plus_1}"));
            self.fetch
        }
        fn unlink_1be4(&mut self, obj: TokenRef) {
            self.calls.push(format!("unlink {obj}"));
        }
        fn pred_1e56(&mut self, obj: TokenRef) -> bool {
            self.calls.push(format!("pred {obj}"));
            self.pred
        }
        fn api_8c_apply(&mut self, obj: TokenRef, pos: i32) {
            self.calls.push(format!("apply8c {obj} pos {pos}"));
        }
        fn api_58_positions(&mut self) -> (i32, i32) {
            self.calls.push("api58".into());
            self.positions
        }
        fn reset_3d8d(&mut self) {
            self.calls.push("reset".into());
        }
    }

    #[test]
    fn nil_token_rejects_verbatim_before_any_effect() {
        let mut vt = RecVt::default();
        let mut eng = RecEngine::default();
        let mut st = InsertState::default();
        let err = insert_token_general(&mut vt, &mut eng, &mut st, 0, -1).unwrap_err();
        assert_eq!(err, errors::ATTEMPT_TO_INSERT_A_NIL_TOKEN);
        assert!(vt.calls.is_empty() && eng.calls.is_empty());
        assert!(!st.dirty_14);
    }

    #[test]
    fn append_minus_one_walks_record_and_token_in_binary_order() {
        let mut vt = RecVt::default();
        let mut eng =
            RecEngine { fetch: (Some(9), 2), pred: false, ..Default::default() };
        let mut st =
            InsertState { cache_bb: true, cache_9a: 5, ..Default::default() };
        insert_token_general(&mut vt, &mut eng, &mut st, 7, -1).unwrap();
        // 3be5 cached: pos = cache_9a - 1 = 4; record 9's pred false → no
        // api+0x8c call for it; no api58 (cached path); token 7's pred is
        // false too so apply8c never fires.
        assert_eq!(
            eng.calls,
            [
                "pred1796 t7 i-1",
                "fetch idx+1=0",
                "unlink 9",
                "pred 9",
                "unlink 7",
                "pred 7",
                "reset"
            ]
        );
        assert_eq!(vt.calls, ["vt34 7", "vt34 9", "vt34 7"]);
        assert!(st.dirty_14);
    }

    #[test]
    fn token_pred_gates_apply_and_cached_append_positions_at_9a_minus_1() {
        let mut vt = RecVt::default();
        let mut eng = RecEngine { fetch: (None, 0), pred: true, ..Default::default() };
        let mut st =
            InsertState { cache_bb: true, cache_9a: 5, ..Default::default() };
        insert_token_general(&mut vt, &mut eng, &mut st, 7, -1).unwrap();
        assert_eq!(
            eng.calls,
            [
                "pred1796 t7 i-1",
                "fetch idx+1=0",
                "unlink 7",
                "pred 7",
                "apply8c 7 pos 4",
                "reset"
            ]
        );
        assert_eq!(vt.calls, ["vt34 7", "vt34 7"]);
        assert!(st.dirty_14);
    }

    #[test]
    fn uncached_append_resolves_through_api_58_then_decrements() {
        let mut vt = RecVt::default();
        let mut eng = RecEngine {
            fetch: (None, 0),
            pred: true,
            positions: (11, 3),
            ..Default::default()
        };
        let mut st = InsertState::default();
        insert_token_general(&mut vt, &mut eng, &mut st, 7, -1).unwrap();
        assert!(eng.calls.contains(&"api58".to_string()));
        assert!(eng.calls.contains(&"apply8c 7 pos 10".to_string()));
    }

    #[test]
    fn explicit_index_bypasses_position_resolution() {
        let mut vt = RecVt::default();
        let mut eng = RecEngine { fetch: (None, 0), pred: true, ..Default::default() };
        let mut st = InsertState::default();
        insert_token_general(&mut vt, &mut eng, &mut st, 7, 6).unwrap();
        assert!(!eng.calls.contains(&"api58".to_string()));
        assert!(eng.calls.contains(&"apply8c 7 pos 6".to_string()));
        assert!(eng.calls.contains(&"fetch idx+1=7".to_string()));
    }

    #[test]
    fn record_equal_to_token_skips_record_branch() {
        let mut vt = RecVt::default();
        let mut eng = RecEngine { fetch: (Some(7), 9), pred: true, ..Default::default() };
        let mut st = InsertState::default();
        insert_token_general(&mut vt, &mut eng, &mut st, 7, 6).unwrap();
        // No `vt34 9`, and exactly one unlink (the token's own tail).
        assert_eq!(vt.calls, ["vt34 7", "vt34 7"]);
        assert_eq!(eng.calls.iter().filter(|c| c.starts_with("unlink")).count(), 1);
    }
}
