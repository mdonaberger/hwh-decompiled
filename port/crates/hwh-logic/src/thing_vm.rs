// law: THE THING-VM (AnimateIdle) — the corrected 11-op table + the ACTN
// runner's frame-op table, as decoded in readout 000 §1/§2 (org run
// 20261101-0817; HH16.EXE + MAIN16.DLL, NE fixup toolkit /tmp/slow-asm).
// This module is the LAW ANCHOR + the ACTN frame interpreter TYPES: the
// port's timeline/dispatch already model the observable ops (pose/mood/
// facing staging, the walk glide, the static action pose), so there is no
// executor here — every enum carries its seg:off cite. Corrections vs
// run-2009's §3.1 (code-order) table are recorded on the variants.
//
// The pump: `FUN_1020_1412` = "AnimateIdle" (its own DGROUP strings 0x114b
// @ `1020:1610`). Walks the thing ring at HH16 global `0x5648`; per thing:
// clock resync (+0x31 → +0x3a = now via `1110:18e5`, `1020:1546-1563`),
// consumed-record compaction (`1020:159a`, (count−consumed)×13 bytes via
// `1120:103c`), then the record walk.
//
// Record = 13 bytes (appender `1020:1a48`): `[0]`=op byte, `[+1..4]`=dword
// A, `[+5..8]`=dword B, `[+9..10]`=word C, `[+0xb]`=byte D, `[+0xc]`=byte E;
// thing+0x20 = record array far, +0x1e count, +0x1c consumed. Dispatch:
// `op = rec[0] − 1; if op > 10 → error; jmp word cs:[bx + 0x1944]`
// (`1020:163c-1650`) — the 11-word jump table @ `1020:1944` =
// [1654, 166b, 1709, 16b3, 1773, 168f, 1791, 177f, 1813, 17ad, 1801].
//
// Thing layout (ctor `1020:062a`: 0x44-byte block): tag 'ANIM'@+8,
// x@+0x18 / y@+0x1a words, sprite far@+0x14 (word[0] = current cel id),
// record array@+0x20, speed dword@+0x36 = `[0x6348]`, +0x32 = 0,
// +0x34 = 0xffff.
#![allow(dead_code)]

/// Default speed `[0x6348]` = 6 ticks per frame-unit (immediate
/// `c7 06 48 63 06 00` @ `10a0:10a0` and `10b0:020f`). The cel-set
/// primitive api+0x0c posts Wait(−1×speed) → ONE cel frame = 6 ticks.
pub const DEFAULT_SPEED_TICKS: u32 = 6;

/// The corrected 11-op table, jump-table order (`1020:1944` → handler
/// seg:off; readout 000 §1.2). Decoded from a 13-byte record by
/// [`decode_record`].
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum ThingOp {
    /// op 1 — `1020:1654` → `1020:07bc` → `083c`: SetCel(A). Fetches the
    /// sprite via `10f0:2a0f(cel)`; keeps x/y (`083c(thing, cel, y, x)` —
    /// skipped when unchanged, `1020:085c-0874`).
    SetCel { cel: u32 },
    /// op 2 — `1020:166b` → `1020:08ae`: MoveRel — y += word A.lo
    /// (thing+0x1a), x += word A.hi (thing+0x18): i.e. `A = (dx<<16)|dy`.
    /// (The readout's tail "A = (dy<<16)|dx" contradicts its own field
    /// offsets; the y+=A.lo / x+=A.hi half is the law.)
    MoveRel { dx: i16, dy: i16 },
    /// op 3 — `1020:1709`: Wait(delay) — delay = A ≥ 0 ? A : (−A)×speed
    /// (+0x36); accumulates; ADVANCES (consumes) only when thing+0x32 == 1
    /// and now − thing.clock > acc (`1020:1736-176c`); else blocks the walk
    /// on this record. The +0x32 gate's WRITERS are a runtime trace
    /// question (the only traced writer is the ctor writing 0 — readout
    /// 000 §7 #2) — VM-CAPTURE round 86.
    Wait { delay: i32 },
    /// op 4 — `1020:16b3` → `10e0:2bdf`: the timed-move/actor-command
    /// executor (run-2009 correction stands): passes (A, B.lo, B.hi, C, D,
    /// E) to the `10e0` command layer ("perform a move/flip/pose…" nil-
    /// character string family, DGROUP 0x273a-0x28d0), then accumulates
    /// elapsed ticks into the global max-elapsed (`1020:16f0-1706`).
    /// fields: (A, B.lo, B.hi, C, D, E) = (rec+1, rec+5, rec+7, rec+9,
    /// rec+0xb, rec+0xc).
    ActorCommand { a: u32, b_lo: u16, b_hi: u16, c: u16, d: u8, e: u8 },
    /// op 5 — `1020:1773`: Restart — thing+0x1c = 0xffff; the post-handler
    /// `inc +0x1c` (`1020:182f`) wraps it to 0 → replay from record 0
    /// (loop mark).
    Restart,
    /// op 6 — `1020:168f` → `1020:08e4` → `083c`: MoveAbs(A) — re-place at
    /// (x = A.hi, y = A.lo) KEEPING the current cel (`083c` with cel =
    /// `*(word*)sprite`).
    MoveAbs { x: i16, y: i16 },
    /// op 7 — `1020:1791` → `10f0:5f6a`: PostDraw — allocates a 0x1d node
    /// (`10a8:060b`), links at global-list head `0x88a2`, payload = (x,y
    /// dword@+0x18, current cel). An immediate draw/dirty request.
    /// Inner semantics are capture-readout territory (readout 000 §7 #3)
    /// — VM-CAPTURE round 86.
    PostDraw,
    /// op 8 — `1020:177f` → `1018:1c51`: VectorCall(A) —
    /// `entry = farTable[0x55ec][A×4]` → `lcall entry` (`1018:1c62-1c78` →
    /// `1080:065d` dispatch). Table contents are runtime-built — BYTE SCAN
    /// round 86: ds:0x55ec lies BEYOND MAIN16's DGROUP image (0x5196 B)
    /// and no static pointer run exists anywhere in-image — VM-CAPTURE.
    VectorCall { index: u16 },
    /// op 9 — `1020:1813`: NOT an op — the ERROR path itself:
    /// `ReportError("thing->what is bad.", "AnimateIdle.1")` (`1050:19ba`,
    /// DGROUP 0x1166/0x117a). Jump-table slot 9 IS the error arm.
    Invalid,
    /// op 10 — `1020:17ad` → `1038:0066`: Callback — sets `0x5700 = thing`,
    /// `0x5704 = 0`, builds node {1, thing, thing+0x40}, invokes the traced
    /// callback ("AppEventMessage") with (msg = word@rec+9, A =
    /// dword@rec+5, B = word@rec+7); blocks until the callback flags done
    /// via `1020:0b71` (`0x5704=1` when `0x5700 == thing`). `1020:0b71`
    /// doubles as AbortScript(thing): frees the record array, count = 0.
    Callback { msg: u16, a: u32, b: u16 },
    /// op 11 — `1020:1801`: SetSpeed(A) — thing+0x36 = A (dword).
    SetSpeed { speed: u32 },
}

/// Decode one 13-byte VM record (appender `1020:1a48` layout, module
/// header). `op` is 1-based straight from rec[0]; op > 11 decodes to
/// [`ThingOp::Invalid`] (the engine's own dispatch treats op−1 > 10 as the
/// error arm).
pub fn decode_record(rec: &[u8; 13]) -> ThingOp {
    let a = u32::from_le_bytes([rec[1], rec[2], rec[3], rec[4]]);
    let b = u32::from_le_bytes([rec[5], rec[6], rec[7], rec[8]]);
    let c = u16::from_le_bytes([rec[9], rec[10]]);
    let d = rec[11];
    let e = rec[12];
    match rec[0] {
        1 => ThingOp::SetCel { cel: a },
        2 => ThingOp::MoveRel { dx: (a >> 16) as u16 as i16, dy: a as u16 as i16 },
        3 => ThingOp::Wait { delay: a as i32 },
        4 => ThingOp::ActorCommand { a, b_lo: b as u16, b_hi: (b >> 16) as u16, c, d, e },
        5 => ThingOp::Restart,
        6 => ThingOp::MoveAbs { x: (a >> 16) as u16 as i16, y: a as u16 as i16 },
        7 => ThingOp::PostDraw,
        8 => ThingOp::VectorCall { index: a as u16 },
        9 => ThingOp::Invalid,
        10 => ThingOp::Callback { msg: c, a: b, b: (b >> 16) as u16 },
        11 => ThingOp::SetSpeed { speed: a },
        _ => ThingOp::Invalid,
    }
}

/// The api slots that feed the VM (HH16 `1078:036d` registrations; the slot
/// offsets are the imm16 fixups inside the init writes, e.g.
/// `1078:041c-0421` → +0x24; MAIN16 calls them via `les bx,[0x4f0c]`).
/// Law-doc table (readout 000 §1.3) — the port's pacing constants cite it:
///   +0x0c : `1020:1b35`  SetCel(cel) + Wait(−1) → ONE cel frame =
///                        1×speed = 6 ticks (the cel-frame duration law;
///                        the mouth arm `1050:07f8` queues through here too)
///   +0x24 : `1020:1cca`  WaitFor(n×speed) — op-3 with A = −n
///   +0x30 : `1020:1cf8`  timed-move record op-4 (the ACTN runner's
///                        frame-op 1 → actor-command path)
///   +0x34 : `1020:07bc`  SetCel proper (no auto-wait)
///   +0x78 : `1020:1dec`  frame getter = `*(word*)sprite` = the CURRENT
///                        CEL ID — `1050:2019`'s "blink gate" is the
///                        cel-id mod-10 == 3 predicate on THIS value (the
///                        run-2009 "blink period" reading is RETIRED,
///                        readout 000 §3.2)
///   +0x2c, +0xf0/f4/fc : the purge family (`1050:235e` band purge)
pub struct ApiSlots;

/// The ACTN runner (`ActionSequence::runStage @ MAIN16 1178:03c8`, named by
/// its own error string DGROUP 0x2cc8 @ `1178:04ec`) frame-op table
/// @ `1178:0564` = [0420, 0484, 04ad, 04b3, 04d8] — the ACTN frame
/// interpreter. Span/runner struct: thing@+8, ACTN proxy@+0x13, frame
/// index@+0x17. The walk posts ALL frames in one pass (`1178:0501-0519`),
/// then the tail re-queues via api+0x2c (`1178:053d-0558`); the hide/purge
/// path (`1178:080e`/`090f`) drops every op-0 cel through api+0xf0/f4/fc.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum RunStageFrameOp {
    /// Frame op 0 → SetCel (`1178:0420`): if visible, cel = arg via
    /// api+0x0c (SetCel + Wait 6 ticks); if not visible, api+0x24(1) =
    /// WaitFor(1×speed) without drawing. THE +250 MIRROR ARM: when
    /// runner+0x11/+0x12 are set, cel += 250 — X=5 → X=7, the mirrored
    /// action-torso band. BYTE LAW round 86: the setter fn `1178:05bf` is
    /// DECODED — it stamps the record's +0xf (word arg4), +0x11 (byte
    /// arg2), +0x12 (byte arg5), +0x13 (dword arg1), +0x17 = 0
    /// (0x05d0-0x0601) — the +0x11/+0x12 mirror-arm flags' writer is
    /// byte-pinned; the flags' RUNTIME values when the arm fires stay a
    /// readout-000 §7 #7 capture fact. The port does NOT model the +250
    /// arm (no runtime selector law).
    SetCel { cel: u32 },
    /// Frame op 1 → thing-record op-4 (`1178:0484`): posts
    /// {op 4, A = arg, +0xc = 1} via api+0x30 — the timed-move/actor-
    /// command frame.
    ActorCommand { arg: u16 },
    /// Frame op 2 → stop (`1178:04ad`). No corpus ACTN carries it.
    Stop,
    /// Frame op 3 → Wait (`1178:04b3`): api+0x24(arg) = arg×speed ticks.
    Wait { arg: u16 },
    /// Frame op 4 → child span (`1178:04d8` → `1178:056e`). No corpus ACTN
    /// carries it.
    ChildSpan,
    /// Frame op > 4 → the error trace (`1178:04e8`).
    Invalid,
}

/// The runner's 5-way frame-op decode (`1178:0564` table order).
pub fn decode_run_stage_frame(op: u16, arg: u16) -> RunStageFrameOp {
    match op {
        0 => RunStageFrameOp::SetCel { cel: arg as u32 },
        1 => RunStageFrameOp::ActorCommand { arg },
        2 => RunStageFrameOp::Stop,
        3 => RunStageFrameOp::Wait { arg },
        4 => RunStageFrameOp::ChildSpan,
        _ => RunStageFrameOp::Invalid,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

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

    #[test]
    fn the_corrected_jump_table_order_decodes() {
        // op 1 SetCel / op 5 Restart / op 6 MoveAbs — the run-2009 code-
        // order table swapped 3/5/6; the jump-table order is the law
        // (readout 000 §1.2).
        assert_eq!(decode_record(&rec(1, 16402, 0, 0, 0, 0)), ThingOp::SetCel { cel: 16402 });
        assert_eq!(decode_record(&rec(5, 0, 0, 0, 0, 0)), ThingOp::Restart);
        assert_eq!(
            decode_record(&rec(6, (57 << 16) | 42, 0, 0, 0, 0)),
            ThingOp::MoveAbs { x: 57, y: 42 }
        );
        assert_eq!(
            // y += word A.lo (thing+0x1a), x += word A.hi (thing+0x18)
            // (readout 000 §1.2) → A = (dx<<16)|dy. (The readout's tail
            // "i.e. A = (dy<<16)|dx" contradicts its own field offsets —
            // the y+=A.lo / x+=A.hi half is the decoded law and wins.)
            decode_record(&rec(2, (7u32 << 16) | (0xFFFD), 0, 0, 0, 0)),
            ThingOp::MoveRel { dx: 7, dy: -3 }
        );
    }

    #[test]
    fn the_error_arm_is_slot_9_and_the_runner_table_is_5way() {
        assert_eq!(decode_record(&rec(9, 0, 0, 0, 0, 0)), ThingOp::Invalid);
        assert_eq!(decode_record(&rec(200, 0, 0, 0, 0, 0)), ThingOp::Invalid);
        assert_eq!(
            decode_run_stage_frame(0, 13500),
            RunStageFrameOp::SetCel { cel: 13500 }
        );
        assert_eq!(decode_run_stage_frame(2, 0), RunStageFrameOp::Stop);
        assert_eq!(decode_run_stage_frame(3, 2), RunStageFrameOp::Wait { arg: 2 });
        assert_eq!(decode_run_stage_frame(9, 0), RunStageFrameOp::Invalid);
    }
}
