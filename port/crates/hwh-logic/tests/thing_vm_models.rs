//! Thing-VM gates (wave-1-era band; pilot evidence, not a src2 C render —
//! the band's law carrier is the readout-000 decode + the NE fixup toolkit,
//! cited per gate): the 13-byte record decode (`1020:1a48` appender
//! layout), the corrected 11-op table in JUMP-TABLE ORDER (`1020:1944` = [
//! 1654, 166b, 1709, 16b3, 1773, 168f, 1791, 177f, 1813, 17ad, 1801]), the
//! ApiSlots pacing law (ONE cel frame = 1×speed = 6 ticks, `10a0:10a0` /
//! `10b0:020f`), and the ACTN runner's 5-way frame-op decode (`1178:0564`).
//! The seam is pure decode — the ORDER gate is the table's slot law itself
//! (slot N == the Nth handler), and the counter gate is the speed law.

use hwh_logic::thing_vm::{decode_record, decode_run_stage_frame, RunStageFrameOp, ThingOp,
    ApiSlots, DEFAULT_SPEED_TICKS};

/// One 13-byte record: [0]=op, [1..4]=dword A (LE), [5..8]=dword B,
/// [9..10]=word C, [0xb]=byte D, [0xc]=byte E (`1020:1a48` appender law).
fn rec(op: u8, a: u32, b: u32, c: u16, d: u8, e: u8) -> [u8; 13] {
    let mut r = [0u8; 13];
    r[0] = op;
    r[1..5].copy_from_slice(&a.to_le_bytes());
    r[5..9].copy_from_slice(&b.to_le_bytes());
    r[9..11].copy_from_slice(&c.to_le_bytes());
    r[11] = d;
    r[12] = e;
    r
}

/// op 1 → SetCel: cel = dword A (`1020:1654` → `1020:07bc` → `083c`); the
/// remaining fields are ignored by this handler.
#[test]
fn op1_setcel_takes_dword_a() {
    let op = decode_record(&rec(1, 0x1234_5678, 0xdead_beef, 0x0102, 3, 4));
    assert_eq!(op, ThingOp::SetCel { cel: 0x1234_5678 }, "cel = A (rec+1, dword LE)");
}

/// op 2 → MoveRel: y += A.lo (thing+0x1a), x += A.hi (thing+0x18) — so
/// A = (dx<<16)|dy (readout 000 §1.2; the readout's tail "A = (dy<<16)|dx"
/// contradicts its own field offsets and is RETIRED). i16 reinterpretation
/// is the law (the signed moves wrap).
#[test]
fn op2_moverel_dy_lo_dx_hi() {
    let op = decode_record(&rec(2, 0xfffc_0003, 0, 0, 0, 0));
    match op {
        ThingOp::MoveRel { dx, dy } => {
            assert_eq!(dx, -4, "dx = A.hi reinterpreted i16 (0xfffc)");
            assert_eq!(dy, 3, "dy = A.lo (0x0003)");
        }
        other => panic!("wrong op: {other:?}"),
    }
}

/// op 3 → Wait: delay = A ≥ 0 ? A : (−A)×speed (thing+0x36) (`1020:1709`);
/// the decode carries the SIGNED dword.
#[test]
fn op3_wait_signed_delay() {
    assert_eq!(
        decode_record(&rec(3, 100, 0, 0, 0, 0)),
        ThingOp::Wait { delay: 100 },
        "positive A decodes verbatim"
    );
    assert_eq!(
        decode_record(&rec(3, (-5i32) as u32, 0, 0, 0, 0)),
        ThingOp::Wait { delay: -5 },
        "negative A (the api+0x24 WaitFor(n×speed) encodes −n) keeps its sign"
    );
}

/// op 4 → ActorCommand: (A, B.lo, B.hi, C, D, E) at (rec+1, rec+5, rec+7,
/// rec+9, rec+0xb, rec+0xc) → the `10e0` command layer (`1020:16b3` →
/// `10e0:2bdf`). This gate pins EVERY field split — the appender layout.
#[test]
fn op4_actorcommand_full_field_split() {
    let op = decode_record(&rec(4, 0x1122_3344, 0x5566_7788, 0x99aa, 0xbb, 0xcc));
    match op {
        ThingOp::ActorCommand { a, b_lo, b_hi, c, d, e } => {
            assert_eq!(a, 0x1122_3344, "A = rec+1..+5");
            assert_eq!(b_lo, 0x7788, "B.lo = rec+5..+7");
            assert_eq!(b_hi, 0x5566, "B.hi = rec+7..+9");
            assert_eq!(c, 0x99aa, "C = rec+9..+0xb");
            assert_eq!(d, 0xbb, "D = rec+0xb");
            assert_eq!(e, 0xcc, "E = rec+0xc");
        }
        other => panic!("wrong op: {other:?}"),
    }
}

/// op 5 → Restart: the loop mark (thing+0x1c = 0xffff; the post-handler
/// `inc +0x1c` at `1020:182f` wraps it to 0). Payload ignored.
#[test]
fn op5_restart_ignores_payload() {
    assert_eq!(decode_record(&rec(5, 0xffff_ffff, 0xffff_ffff, 0xffff, 0xff, 0xff)),
        ThingOp::Restart, "Restart carries no fields (1020:1773)");
}

/// op 6 → MoveAbs: x = A.hi, y = A.lo (`1020:168f` → `083c` keeping the
/// current cel).
#[test]
fn op6_moveabs_xy_split() {
    let op = decode_record(&rec(6, 0x0020_0100, 0, 0, 0, 0));
    assert_eq!(op, ThingOp::MoveAbs { x: 0x20, y: 0x100 }, "x = A.hi, y = A.lo");
}

/// op 7 → PostDraw (`1020:1791` → `10f0:5f6a`); payload ignored.
#[test]
fn op7_postdraw_ignores_payload() {
    assert_eq!(decode_record(&rec(7, 0xdead_beef, 1, 2, 3, 4)), ThingOp::PostDraw);
}

/// op 8 → VectorCall: index = A truncated to WORD (`1020:177f` →
/// `1018:1c51`, `farTable[0x55ec][A×4]`).
#[test]
fn op8_vectorcall_word_index() {
    let op = decode_record(&rec(8, 0x0012_0034, 0, 0, 0, 0));
    assert_eq!(op, ThingOp::VectorCall { index: 0x0034 }, "index = (WORD)A");
}

/// op 9 is NOT an op — jump-table slot 9 IS the error arm (`1020:1813` →
/// ReportError "thing->what is bad." / "AnimateIdle.1", `1050:19ba`).
#[test]
fn op9_slot_is_the_error_arm() {
    assert_eq!(decode_record(&rec(9, 0, 0, 0, 0, 0)), ThingOp::Invalid,
        "slot 9 = the error handler (1020:1944[9] = 0x1813)");
}

/// op 10 → Callback: msg = word C, A = dword B, B = B.hi (`1020:17ad` →
/// `1038:0066`, the "AppEventMessage" node {1, thing, thing+0x40}).
#[test]
fn op10_callback_b_c_split() {
    let op = decode_record(&rec(10, 0x1122_3344, 0x5566_7788, 0x99aa, 0xbb, 0xcc));
    assert_eq!(op, ThingOp::Callback { msg: 0x99aa, a: 0x5566_7788, b: 0x5566 },
        "msg = C, a = B, b = B.hi (1020:17ad)");
}

/// op 11 → SetSpeed: thing+0x36 = dword A (`1020:1801`).
#[test]
fn op11_setspeed_dword_a() {
    assert_eq!(decode_record(&rec(11, 12, 0, 0, 0, 0)), ThingOp::SetSpeed { speed: 12 });
}

/// The dispatch guard: op 0 and op > 11 fall OFF the 11-word table → the
/// error arm (`1020:163c-1650`: `op = rec[0] − 1; if op > 10 → error`).
#[test]
fn out_of_table_ops_decode_invalid() {
    assert_eq!(decode_record(&rec(0, 0, 0, 0, 0, 0)), ThingOp::Invalid, "op 0 is off-table");
    assert_eq!(decode_record(&rec(12, 0, 0, 0, 0, 0)), ThingOp::Invalid, "op 12 is off-table");
    assert_eq!(decode_record(&rec(255, 0, 0, 0, 0, 0)), ThingOp::Invalid, "op 255 is off-table");
}

/// THE API SLOTS LAW (readout 000 §1.3): ONE cel frame = 1×speed = 6 ticks
/// (`10a0:10a0` / `10b0:020f` immediates; api+0x0c posts Wait(−1×speed)).
/// The counter gate pins the constant the whole pacing model rides on.
#[test]
fn api_speed_law_six_ticks_per_frame_unit() {
    let _ = ApiSlots; // the law-doc table type (module doc, §1.3)
    assert_eq!(DEFAULT_SPEED_TICKS, 6,
        "[0x6348] = 6 — ONE cel frame = 6 ticks (api+0x0c's Wait(−1×6))");
}

/// THE ACTN RUNNER frame-op decode (`1178:0564` table = [0420, 0484, 04ad,
/// 04b3, 04d8]) — the 5 slots in table ORDER:
/// 0 → SetCel(cel = arg via api+0x0c; the +250 mirror arm is cited, not
///     modeled — no runtime selector law, readout 000 §7 #7),
/// 1 → ActorCommand(arg posts {op 4, A = arg, +0xc = 1} via api+0x30),
/// 2 → Stop (no corpus ACTN carries it),
/// 3 → Wait(api+0x24(arg) = arg×speed ticks),
/// 4 → ChildSpan (no corpus ACTN carries it),
/// > 4 → the error trace (`1178:04e8`).
#[test]
fn run_stage_frame_table_order() {
    assert_eq!(decode_run_stage_frame(0, 7), RunStageFrameOp::SetCel { cel: 7 },
        "slot 0 → SetCel (1178:0420)");
    assert_eq!(decode_run_stage_frame(1, 0x30), RunStageFrameOp::ActorCommand { arg: 0x30 },
        "slot 1 → thing-record op 4 (1178:0484)");
    assert_eq!(decode_run_stage_frame(2, 9), RunStageFrameOp::Stop,
        "slot 2 → stop, payload ignored (1178:04ad)");
    assert_eq!(decode_run_stage_frame(3, 4), RunStageFrameOp::Wait { arg: 4 },
        "slot 3 → Wait(arg×speed) (1178:04b3)");
    assert_eq!(decode_run_stage_frame(4, 1), RunStageFrameOp::ChildSpan,
        "slot 4 → child span (1178:04d8)");
    assert_eq!(decode_run_stage_frame(5, 0), RunStageFrameOp::Invalid,
        "op 5 > 4 → the error trace (1178:04e8)");
    assert_eq!(decode_run_stage_frame(0xffff, 0), RunStageFrameOp::Invalid,
        "any op beyond the table is the error arm");
}
