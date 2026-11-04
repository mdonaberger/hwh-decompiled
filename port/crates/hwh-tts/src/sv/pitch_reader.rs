//! The pitch-pass READER (L12): SVENG32 0x1c203ae0 + the CTL contour
//! streams it consumes. Law spec (every statement with its proving
//! address): `.omc/org/20261102-0534/notes/pitch-reader-law.md`.
//!
//! Pipeline position (the fn08 record tail, SVENG32 0x1c205e82-0x1c205ea1):
//! per rendered record, the reader walks P's 6-byte token stream (§1),
//! reads the four contour bytes for flagged records (§3.1), applies the
//! ±4/±7/±4 sweep (§3.2), and fires the anchor writers into P's event
//! block (§3.5-§3.7, §4). After ALL records, the CTL zero-fill
//! interpolator 0x1c00f3e0 linearly bridges every remaining zero-pitch
//! event between anchors (§6), then the double smoothing pass runs.
//!
//! Units law (§7): every binary pitch value is a plain-Hz "engine unit"
//! (voice-table word2, param sync, the 0xb4 clamp 10..2000, the semitone
//! table C0..B3 = 16..247 Hz); the 2^26-wrap phase law wants
//! v = F0×2^17/fs. The port keeps the reader laws verbatim in Hz units
//! and scales once at the event store: `pitch_word = v × 2^17 / core_rate`
//! [VERIFY-pitch-word-rescale — the documented HH-truth choice].

use super::fn08::Ctx;
use super::record::PhonemeRecord;

/// The contour byte streams the reader walks (allocator 0x1c00f200: 8 ×
/// (n+3) zero bytes at ctx+0xc4; the reader increments the c8/cc/d0/dc
/// cursors per flagged record, 0x1c203c33-0x1c203c76). The port carries
/// the four the reader consumes (+0xd4/+0xd8/+0xe4 are CTL-internal).
#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct ContourStreams {
    /// +0xc8 area: `0x37` base fill (0x1c00fe3c) → A = 110.
    pub c8: Vec<u8>,
    /// +0xcc area: `0x37 + 2×(e0 & 0xf)` (0x1c00fe40-0x1c00fe4d) → B.
    pub cc: Vec<u8>,
    /// +0xd0 area: `0x37` base fill (0x1c00fe52) → C = 110.
    pub d0: Vec<u8>,
    /// +0xdc area: the mode bits (0x1c00efa0 + the 0x1c00f150 fixups).
    pub dc: Vec<u8>,
    /// +0xe0 area: the stress/voiced ramp (0x1c00eee0 ∪ 0x1c00efa0).
    pub e0: Vec<u8>,
}

/// One 6-byte token (`{u16 op, u16 arg, i16 framepos}`), fn0c-stream-law §4.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Token {
    pub op: u16,
    pub arg: i16,
    pub frame_pos: i16,
}

/// Parse a record's token stream up to the 0x1e terminator.
#[must_use]
pub fn parse_tokens(raw: &[u8]) -> Vec<Token> {
    let mut out = Vec::new();
    for chunk in raw.as_chunks::<6>().0 {
        let op = u16::from_le_bytes([chunk[0], chunk[1]]);
        if op == 0x1e {
            break;
        }
        out.push(Token {
            op,
            arg: i16::from_le_bytes([chunk[2], chunk[3]]),
            frame_pos: i16::from_le_bytes([chunk[4], chunk[5]]),
        });
    }
    out
}

/// The pitch-affecting token walk (0x1c203b00-0x1c203bb0): ops 0xb4/0x8c/
/// 0xf0/0xfa mutate ctx; op 0x32 is a no-op (0x1c2046b0 bare `ret`).
pub fn apply_pitch_tokens(tokens: &[Token], ctx: &mut Ctx) {
    for t in tokens {
        match t.op {
            0xb4 => {
                // 0x1c203b3d-0x1c203b8b: arg>0 → clamp 0xa..0x7d0 → ctx+0x46;
                // arg≤0 → the key-relative fold stores nothing here
                // [VERIFY-neg-pitch-dead].
                if t.arg > 0 {
                    ctx.pitch = t.arg.clamp(0xa, 0x7d0);
                }
            }
            0x8c => ctx.transpose = t.arg, // 0x1c203b34
            0xf0 => ctx.style = t.arg,     // 0x1c203b95
            0xfa => ctx.range = t.arg,     // 0x1c203b9f
            _ => {}
        }
    }
}

/// The window-copy globals (0x1c204a26-0x1c204bc7) the reader gates on.
#[derive(Debug, Clone, Copy, Default)]
pub struct Window {
    /// P.flags dword `[0x1c252078]`.
    pub p_flags: u32,
    /// P ctx dword `[0x1c252070]`.
    pub p_ctx: u32,
    /// R-1 ctx dword `[0x1c252064]`.
    pub prev_ctx: u32,
    /// R+1 ctx dword `[0x1c2564fc]`.
    pub next_ctx: u32,
    /// R+2 ctx dword `[0x1c25205c]`.
    pub next2_ctx: u32,
    /// R-2 ctx dword `[0x1c2520d8]` (0x1c204a31-0x1c204a34) — the
    /// sibilant −1 gate reads its bit 27 (byte[0x1c2520db] & 8,
    /// 0x1c2033b3).
    pub prev2_ctx: u32,
    /// R+1 flags dword `[0x1c251754]`.
    pub next_flags: u32,
    /// R-1 flags dword `[0x1c2564f0]` (0x1c204aa3-0x1c204aa6).
    pub prev_flags: u32,
    /// R-2 flags dword `[0x1c2564f8]` (0x1c204a4d-0x1c204a50) — the F/B
    /// endpoint law's AM gate reads its bit 4 byte (0x1c2520dc,
    /// 0x1c202d32).
    pub prev2_flags: u32,
    /// P code `byte[0x1c25207e]` (0x1c204ad9-0x1c204adc).
    pub p_code: u8,
    /// R+1 code `byte[0x1c251a10]` — 0xff reads as the 0x1b pad
    /// (0x1c204b30-0x1c204b41).
    pub next_code: u8,
    /// R-1 code `byte[0x1c256503]` (0x1c204a7c-0x1c204a82, raw).
    pub prev_code: u8,
    /// R-2 code `byte[0x1c256501]` (0x1c204a29-0x1c204a34, raw).
    pub prev2_code: u8,
    /// R+2 code `byte[0x1c251bb4]` (0x1c204b99-0x1c204ba1, raw).
    pub next2_code: u8,
    /// P frames `word[0x1c251766]` = `(dur+4+fix)>>3` (0x1c204b05-0x1c204b1c).
    pub frames: u16,
    /// R+1 frames `word[0x1c252060]` (0x1c204b6d-0x1c204b7e).
    pub next_frames: u16,
}

impl Window {
    /// Derive from the ring (indices i-1/i/i+1/i+2). The context dword =
    /// the T4 feature dword (the class tables' 26-byte rows carry it at
    /// +2; both voice families identical — see eng_data.rs NOTE).
    /// Out-of-window neighbours read 0 (the globals' initial state).
    ///
    /// **The final-ring view** (0x1c007d90 walk geometry): the fn08 walk
    /// and its window copy see the COMPACTED ring — the staging prefix's
    /// code-0 records are absent (ring dump 20261103-1538, banana/hello:
    /// `[seed 0x1b(80), pad 0x1b(120), phones..., 4, 0x1b, 0x1b]`, no
    /// code-0 records; walk bp 0x1c007da8). R±1/R±2 therefore resolve
    /// over the code≠0 view, clamped to view[0] on the left — the walk
    /// seeds R-2 = R-1 = ring[0] (0x1c007da3-a8) — and to absent (0) on
    /// the right. Without this, the first phone's R-1 is the staging
    /// trailing-0 (ctx row(0) = 0) instead of the pad (ctx row(0x1b),
    /// bit 8 SET) and the reader takes LAST(A) where the engine takes
    /// the A-alternate + FIRST(A)/MID((A+B)>>1) — captured at the
    /// writers (banana 0x4d: FIRST arg 100 = the 0x64 alternate, MID
    /// arg 105).
    #[must_use]
    pub fn at(records: &[PhonemeRecord], i: usize) -> Self {
        let view: Vec<usize> = (0..records.len())
            .filter(|&j| records[j].code != 0)
            .collect();
        let pos = view.iter().position(|&j| j == i);
        // view-space neighbour: k steps from i's position, clamped to the
        // view head (the walk's seed clamp); None past the view tail.
        let neigh = |k: i32| -> Option<usize> {
            let p = pos? as i32 + k;
            if p < 0 {
                Some(view[0]) // the walk seeds R-2 = R-1 = ring[0]
            } else {
                view.get(usize::try_from(p).ok()?).copied()
            }
        };
        let ctx_of = |j: usize| -> u32 {
            super::engine_tables::t4_feature(records[j].code)
        };
        let flags_of = |j: usize| -> u32 { records[j].flags };
        let frames_of = |j: usize| -> u16 {
            ((i32::from(records[j].duration_ms) + 4) >> 3).max(0) as u16
        };
        let neighbour = |k: i32| -> (u32, u32, u16, u8) {
            match neigh(k) {
                Some(j) => (ctx_of(j), flags_of(j), frames_of(j), records[j].code as u8),
                None if k > 0 => {
                    // The ring tail past the builder's records: R+1 = the
                    // END record (code word 0xff → the window's 0x1b code
                    // byte at 0x1c204b3c-0x1c204b41, ctx 0x20800100), R+2 =
                    // the builder's pad padding (0x1b, same ctx) — the
                    // 1538 ring dump's slots past the walked records
                    // (ring_banana_0_h1: rec10 = ff/0x20800100, rec11/12 =
                    // 1b/0x20800100). The reader's tail tests are value-
                    // identical to the old zeros (checked: 0x20800100
                    // clears bit15/25/28 and sets 27/29/24 — all_set stays
                    // false, sel stays 0).
                    if k == 1 {
                        (0x2080_0100, 0, 12, 0xff)
                    } else {
                        (0x2080_0100, 0, 15, 0x1b)
                    }
                }
                None => (0, 0, 0, 0),
            }
        };
        let (p_ctx, p_flags, frames, p_code) = (ctx_of(i), flags_of(i), frames_of(i), records[i].code as u8);
        let (prev_ctx, prev_flags, _, prev_code) = neighbour(-1);
        let (prev2_ctx, prev2_flags, _, prev2_code) = neighbour(-2);
        let (next_ctx, next_flags, next_frames, next_code_raw) = neighbour(1);
        // the R+1 code write substitutes 0x1b for the 0xff terminator
        // (0x1c204b3c-0x1c204b41); the R±2/R-1 copies stay raw.
        let next_code = if next_code_raw == 0xff { 0x1b } else { next_code_raw };
        let (next2_ctx, _, _, next2_code) = neighbour(2);
        Window {
            p_flags,
            p_ctx,
            prev_ctx,
            prev2_ctx,
            next_ctx,
            next2_ctx,
            next_flags,
            prev_flags,
            prev2_flags,
            p_code,
            next_code,
            prev_code,
            prev2_code,
            next2_code,
            frames,
            next_frames,
        }
    }
}

/// The shared reader state (`[0x1c251c00]` A, `[0x1c252080]` B,
/// `[0x1c252084]` C, `word[0x1c25206a]` mode, `[0x1c251348]` armed,
/// `[0x1c2564f4]` latch, and the stream cursor).
#[derive(Debug, Clone, Default)]
pub struct ReaderState {
    pub a: i32,
    pub b: i32,
    pub c: i32,
    pub mode: i32,
    pub armed: bool,
    pub latch: bool,
    pub cursor: usize,
}

/// The anchor-pitch law (0x1c204535-0x1c20456a and twins): k =
/// range-scaled arg (arg > 0x6e → `range×(arg−0x6e)/0x64 + 0x6e`, signed
/// idiv truncation), v = `pitch × k / 0x6e` — in the binary's Hz domain.
#[must_use]
pub fn anchor_pitch(arg: i32, range: i16, pitch: i16) -> i32 {
    let k = if arg > 0x6e {
        (i32::from(range) * (arg - 0x6e)) / 0x64 + 0x6e
    } else {
        arg
    };
    (i32::from(pitch) * k) / 0x6e
}

/// The event-store scaling (law §7): the binary's Hz-domain anchor value
/// becomes the period word `v × 2^17 / core_rate` so the rendered F0 is
/// v Hz [VERIFY-pitch-word-rescale]. Saturates at u16::MAX like the
/// binary's word store.
#[must_use]
pub fn pitch_word(v_hz: i32, core_rate: i32) -> u16 {
    if v_hz <= 0 {
        return 0;
    }
    let rate = if core_rate <= 0 { 11025 } else { core_rate };
    let w = i64::from(v_hz) * (1 << 17) / i64::from(rate);
    u16::try_from(w).unwrap_or(u16::MAX)
}

/// Where an anchor write lands (§4). `block` = P's first event index in
/// the flat event vec.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Target {
    /// 0x1c204530: `block + 0`.
    First,
    /// 0x1c204580: `block + frames/2` (the (F&~1)<<4 event).
    Mid,
    /// 0x1c2045e0: `block + frames − 1`.
    Last,
    /// 0x1c204640: `block + frames + next_frames/2` — the NEXT record's
    /// mid event.
    NextMid,
}

impl Target {
    /// The flat event index (bounded by `len`).
    #[must_use]
    pub fn index(self, block: usize, frames: usize, next_frames: usize, len: usize) -> usize {
        if len == 0 {
            return 0;
        }
        let raw = match self {
            Target::First => block,
            Target::Mid => block + frames / 2,
            Target::Last => block + frames.saturating_sub(1),
            Target::NextMid => block + frames + next_frames / 2,
        };
        raw.min(len - 1)
    }
}

/// Write the anchor arg into the target event: the anchor writers compute
/// `v = anchor_pitch(arg, range, pitch)` (0x1c204535-0x1c20456a) then
/// store `word[..+0x18] = v` with the §7 rescale. (The eight arguments
/// mirror the binary's own push order — the law reads address-by-address.)
#[allow(clippy::too_many_arguments)]
fn write_anchor(
    events: &mut [super::ctl::CtlEvent],
    t: Target,
    block: usize,
    w: &Window,
    arg: i32,
    range: i16,
    pitch: i16,
    core_rate: i32,
) {
    let idx = t.index(
        block,
        usize::from(w.frames),
        usize::from(w.next_frames),
        events.len(),
    );
    let v = anchor_pitch(arg, range, pitch);
    // raw Hz word — the ×2^17/fs rescale happens later in prep_events
    // (0x1c00e552), matching the binary's store order
    events[idx].pitch = u16::try_from(v.max(0)).unwrap_or(u16::MAX);
    let _ = core_rate;
}

/// The reader for ONE record (0x1c203bb6-0x1c203f72), verbatim. `tokens`
/// = P's parsed stream (empty = the null-stream path, the common case);
/// `events` = the flat utterance event vec with `block` = P's first event.
/// (The eight arguments mirror the binary's stack frame, address by
/// address.)
#[allow(clippy::too_many_arguments)]
pub fn read_record(
    state: &mut ReaderState,
    streams: &ContourStreams,
    w: &Window,
    tokens: &[Token],
    ctx: &mut Ctx,
    events: &mut [super::ctl::CtlEvent],
    block: usize,
    core_rate: i32,
) {
    apply_pitch_tokens(tokens, ctx);
    // head flags (0x1c203bb6-0x1c203bef): ebx = P.flags bit 2; ebp = 1
    // unless (R+1.ctx bit 29 clear AND bit 27 set AND bit 24 set AND
    // byte[0x1c2564fd]&0x80 set = R+1.ctx BIT 15 — 0x1c203bdd; the L12
    // note's "P.flags bit 7" was a mistranscription of the test byte).
    let ebx = (w.p_flags >> 2) & 1;
    let all_set = w.next_ctx & 0x2000_0000 == 0
        && w.next_ctx & 0x0800_0000 != 0
        && w.next_ctx & 0x0100_0000 != 0
        && w.next_ctx & 0x0000_8000 != 0;
    let ebp = u32::from(!all_set);
    let flagged = w.p_flags & 0x80 != 0;
    if flagged {
        // §3.1 anchor reads (0x1c203bfc-0x1c203c7c). The alternate-branch
        // gate is byte[0x1c252065]&1 = R-1.ctx BIT 8 (0x1c203bfc) and
        // byte[0x1c252073]&8 = P.ctx bit 27 — the L12 note's "bit 16"
        // label mistranscribed the byte offset (byte+1 & 1 = dword bit 8);
        // register-captured at the writers (banana 0x4d: pv 0x20800100,
        // A = 0x64).
        state.a = if w.prev_ctx & 0x0000_0100 != 0 && w.p_ctx & 0x0800_0000 != 0 {
            0x64 // the alternate branch (0x1c203c0e)
        } else {
            i32::from(*streams.c8.get(state.cursor).unwrap_or(&0)) * 2
        };
        state.b = i32::from(*streams.cc.get(state.cursor).unwrap_or(&0)) * 2;
        state.c = i32::from(*streams.d0.get(state.cursor).unwrap_or(&0)) * 2;
        state.mode = i32::from((*streams.dc.get(state.cursor).unwrap_or(&0) & 0x70) >> 1);
        state.armed = true; // 0x1c203c7c
        state.latch = false; // 0x1c203c86
        state.cursor += 1;
        // §3.2 the sweep (0x1c203c90-0x1c203cf9)
        let sel = if w.p_ctx & 0x0200_0000 != 0 {
            w.p_ctx
        } else if w.next_ctx & 0x0200_0000 != 0 {
            w.next_ctx
        } else if w.next2_ctx & 0x0200_0000 != 0 {
            w.next2_ctx
        } else {
            0
        };
        if sel & 0x0040_0000 == 0 {
            if sel & 0x0000_0200 != 0 {
                state.a += 4;
                state.b += 7;
                state.c += 4;
            } else if sel & 0x0000_4000 != 0 {
                state.a -= 4;
                state.b -= 7;
                state.c -= 4;
            }
        }
    }
    if ctx.style != 0 {
        return; // §3.3 (0x1c203d00-0x1c203d05)
    }
    // §3.4 unflagged lead-in (0x1c203d0b-0x1c203d46): byte[0x1c252066]
    // &0x80 = R-1.ctx BIT 23 (0x1c203d14).
    if w.p_ctx & 0x0000_2000 != 0
        && w.prev_ctx & 0x0080_0000 != 0
        && w.next_ctx & 0x1000_0000 != 0
        && w.next_flags & 0x10 != 0
    {
        write_anchor(events, Target::Mid, block, w, state.a - 0xa, ctx.range, ctx.pitch, core_rate);
    }
    // §3.4 the latch carry (0x1c203d4c-0x1c203d90): a latched flagged
    // predecessor extends LAST(C/C+mode) into THIS block and returns.
    if state.latch {
        let arg = if state.mode != 0 { state.c + state.mode } else { state.c };
        write_anchor(events, Target::Last, block, w, arg, ctx.range, ctx.pitch, core_rate);
        return;
    }
    if state.armed {
        // 0x1c203d93-0x1c203dab: the latch clears whenever ARMED
        // (0x1c203da6); armed itself clears only when P.ctx bit 27 is set
        // (0x1c203db4) — otherwise it carries to the next record.
        state.latch = false;
        if w.p_ctx & 0x0800_0000 != 0 {
            state.armed = false;
            // §3.5 the A cascade (0x1c203dad-0x1c203e26)
            if w.p_ctx & 0x0200_0000 != 0 {
                write_anchor(events, Target::First, block, w, state.a, ctx.range, ctx.pitch, core_rate);
            } else if w.prev_ctx & 0x0000_0100 != 0 {
                // 0x1c203dca-0x1c203df4: byte[0x1c252065]&1 = R-1.ctx bit 8
                write_anchor(events, Target::First, block, w, state.a, ctx.range, ctx.pitch, core_rate);
                write_anchor(events, Target::Mid, block, w, (state.a + state.b) >> 1, ctx.range, ctx.pitch, core_rate);
            } else if ebx != 0 && w.next_ctx & 0x0200_0000 != 0 {
                write_anchor(events, Target::Mid, block, w, state.a, ctx.range, ctx.pitch, core_rate);
            } else {
                write_anchor(events, Target::Last, block, w, state.a, ctx.range, ctx.pitch, core_rate);
            }
        }
    }
    if w.p_ctx & 0x0200_0000 != 0 {
        // §3.6 the B cascade (0x1c203e27-0x1c203ebd)
        if w.prev_ctx & 0x0004_0000 != 0 && w.prev_ctx & 0x0800_0000 == 0 {
            write_anchor(events, Target::First, block, w, state.b + 8, ctx.range, ctx.pitch, core_rate);
        } else if w.p_flags & 0x10 != 0 {
            if ebx != 0 {
                write_anchor(events, Target::First, block, w, state.b, ctx.range, ctx.pitch, core_rate);
            } else if w.next_flags & 0x80 == 0 {
                if w.next_ctx & 0x1000_2000 != 0 {
                    write_anchor(events, Target::NextMid, block, w, state.b, ctx.range, ctx.pitch, core_rate);
                } else {
                    write_anchor(events, Target::Last, block, w, state.b, ctx.range, ctx.pitch, core_rate);
                }
            } else {
                // R+1.flags bit 7 set → MID(B) (0x1c203e74 jne 0x1c203eb2)
                write_anchor(events, Target::Mid, block, w, state.b, ctx.range, ctx.pitch, core_rate);
            }
        } else {
            // 0x1c203e58 je 0x1c203e9f: P.flags&0x10 CLEAR has its OWN arm —
            // ebx != 0 → FIRST(B) (0x1c203eab), ebx == 0 → MID(B)
            // (0x1c203eb2). The L12 reading folded this into the
            // stress arm and called the second FIRST dead; the writer
            // captures hit it (banana 0x12: FIRST(B=114) @ ev61, 0x0f:
            // MID(B=119) @ ev45-side arm).
            if ebx != 0 {
                write_anchor(events, Target::First, block, w, state.b, ctx.range, ctx.pitch, core_rate);
            } else {
                write_anchor(events, Target::Mid, block, w, state.b, ctx.range, ctx.pitch, core_rate);
            }
        }
    }
    // §3.7 the C writes (0x1c203ebf-0x1c203f6d). The ebx==0 branch lives
    // INSIDE the bit25 region: 0x1c203e27 `je 0x1c203ef0` routes
    // bit25-clear records to ef0, whose `test ebx,ebx; je 0x1c203f6e`
    // (0x1c203ef0-2) exits with NO writes. Engine post-reader columns
    // (dump_at3 stage captures, 20261103-1538) confirm: NO anchors at
    // hello 0x4b (block 15-21) or 0x1e (block 38-43), cafe 0x54 — where
    // the L12 reading wrote NEXT-MID/LAST(C). The ebx != 0 tail (ef4) is
    // shared by both entries (0x1c203ec2 `jne` under bit25, the ef0
    // fall-through otherwise; 0x1c203f36's bit25 test then gates MID(C)).
    if ebx == 0 {
        if w.p_ctx & 0x0200_0000 != 0 && state.mode == 0 {
            if w.next_flags & 0x80 != 0 {
                write_anchor(events, Target::Last, block, w, state.c, ctx.range, ctx.pitch, core_rate);
            } else {
                write_anchor(events, Target::NextMid, block, w, state.c, ctx.range, ctx.pitch, core_rate);
            }
        }
        // ebx == 0 with mode != 0 exits at 0x1c203ef0-0x1c203ef2 — no write.
    } else if ebp != 0 && state.mode == 0 {
        // 0x1c203ef4-0x1c203f12
        write_anchor(events, Target::Last, block, w, state.c, ctx.range, ctx.pitch, core_rate);
        state.latch = true;
    } else if state.mode != 0 {
        // 0x1c203f21-0x1c203f6b: the MID here reads [0x1c252084] = C
        // (0x1c203f38 — the L12 note's "MID(B)" mistranscribed the
        // global; register-captured: banana 0x12 MID(C=112) @ ev61).
        if w.p_ctx & 0x0200_0000 != 0 {
            write_anchor(events, Target::Mid, block, w, state.c, ctx.range, ctx.pitch, core_rate);
        }
        if ebp != 0 {
            write_anchor(events, Target::Last, block, w, state.c + state.mode, ctx.range, ctx.pitch, core_rate);
            state.latch = true;
        }
    }
}

/// The CTL zero-fill interpolator (0x1c00f3e0, byte-exact §6): walk the
/// flat events; linearly bridge every zero-pitch run between the nonzero
/// anchors around it; trailing zeros stay 0 (the 0x1c00f413 terminator
/// exit). Word-domain values, post-store like the binary.
pub fn interpolate_zero_pitch(events: &mut [super::ctl::CtlEvent]) {
    let n = events
        .iter()
        .position(|e| e.row_f1 == 0xff)
        .unwrap_or(events.len());
    if n <= 1 {
        return;
    }
    let mut prev = i32::from(events[0].pitch) << 8;
    let mut i = 1usize;
    while i < n {
        if events[i].pitch != 0 {
            prev = i32::from(events[i].pitch) << 8;
            i += 1;
            continue;
        }
        let start = i;
        while i < n && events[i].pitch == 0 {
            i += 1;
        }
        if i >= n {
            break; // trailing zeros stay 0
        }
        let count = i - start;
        let step = ((i32::from(events[i].pitch) << 8) - prev) / (count as i32 + 1);
        for ev in &mut events[start..i] {
            prev += step;
            ev.pitch = (prev >> 8) as u16;
        }
        prev = i32::from(events[i].pitch) << 8;
        i += 1;
    }
}

/// The CTL event-prep pass (SVctl32 0x1c00e390, driver step 0x1c005aac —
/// runs AFTER the double smoothing, BEFORE the synth). Per event, up to the
/// terminator:
///
/// 1. **The pitch-clock rescale** (0x1c00e552-0x1c00e563): `word[+0x18] =
///    (pitch << 17) / fs` with fs = `word[ctx+0x48]` — the binary's own
///    Hz→period-word conversion (law §7: the L10/L11 sub-audio verdict was
///    the MISSING rescale, not wrong pitch math).
/// 2. **The jitter law** (0x1c00e6d3-0x1c00e6f5, when ctx+0x66 ≠ 0):
///    `pitch += (signed byte T3470[walk]) × jitter × pre-rescale-pitch >> 13`
///    — the noise pointer starts at 0x1c003470 and advances per event,
///    resetting every 0x100 events (0x1c00e6f9-0x1c00e70f).
/// 3. `byte[+0x0f] = 0xff` (0x1c00e716) — FULL voiced excitation gain
///    (this byte is written NOWHERE else in either DLL; without this pass
///    the excitation is pure unvoiced noise).
/// 4. The glottal wavetable rows (0x1c00e71a-0x1c00e7ac): (+0x0d,+0x0e) =
///    the case table {0: tract-check/0, 1:4, 2:5, 3:6, 4:7, 5:0xa, 6:8,
///    7:9, 8:0xb}; param > 8 → (0,0).
///
/// NOT ported here: the vibrato/tremolo/rate-drift pitch mods
/// (0x1c00e567-0x1c00e6c5, ops 0xa0/0xa2/0xaa/0xac/0xae) — their ctx
/// params (0x7c/0x7e/0x80/0x72) are 0 unless those commands fire, and the
/// port builds no token streams [VERIFY-prep-mods-unported].
pub fn prep_events(
    events: &mut [super::ctl::CtlEvent],
    glottal: i16,
    jitter: i16,
    core_rate: i32,
) {
    let rate = if core_rate <= 0 { 11025 } else { core_rate };
    // The glottal dispatch (.text+0x1c00e71c-0x1c00e7dd, jump table
    // 0x1c00e908): +0x0f defaults to 0xff for EVERY event (0x1c00e716),
    // then per glottal value — 0: the walk behind the ctx+0x56 gate
    // (0x1c00e739); 1: the walk unconditionally (0x1c00e744 jumps straight
    // to the pitch compare); 2..8: fixed (5,5)/(6,6)/(7,7)/(a,a)/(8,8)/
    // (9,9)/(b,b) pairs; >8: (0,0) (0x1c00e72c). The walk itself
    // (0x1c00e7ae-0x1c00e7da): pitch word >= 0x10e → wave_a = wave_b = 4;
    // else scan T15F80[pitch_word*5 + k] for k = 0..4, first NONZERO byte
    // → wave_a = k, wave_b = k+1 (4 when k = 4), mix = that byte; all zero
    // → wave_a = 5, wave_b = 6, mix = the k = 4 byte. The B6-era fixed
    // (4,4) mapping was the >=270 Hz branch mistaken for the whole case —
    // the engine's own event tables (the winedbg dump) show (1,2)/(0,1)/
    // (2,3) pairs with per-event mixes for the gate words.
    let walk = |ev: &mut super::ctl::CtlEvent, hz: i32| {
        ev.wave_mix = 0xff;
        if hz >= 0x10e {
            ev.wave_a = 4;
            ev.wave_b = 4;
        } else {
            let base = usize::try_from(hz.max(0)).unwrap_or(0).min(269) * 5;
            let mut chosen = None;
            for (k, &b) in super::ctl_tables::T15F80[base..base + 5]
                .iter()
                .enumerate()
            {
                if b != 0 {
                    chosen = Some((k, b));
                    break;
                }
            }
            match chosen {
                Some((4, b)) => {
                    ev.wave_a = 4;
                    ev.wave_b = 4;
                    ev.wave_mix = b;
                }
                Some((k, b)) => {
                    ev.wave_a = k as u8;
                    ev.wave_b = k as u8 + 1;
                    ev.wave_mix = b;
                }
                None => {
                    ev.wave_a = 5;
                    ev.wave_b = 6;
                    ev.wave_mix = super::ctl_tables::T15F80[base + 4];
                }
            }
        }
    };
    let row = match glottal {
        // glottal 0 is the walk behind the ctx+0x56 gate (0x1c00e739: a
        // nonzero gate word skips the walk, leaving +0x0d/+0x0e unwritten);
        // the port has no identity for ctx+0x56 and no preset row reaches
        // this path with the gate set (the 1998 rows use 1..2), so 0 walks
        // unconditionally here. [VERIFY-glottal0-gate]
        0 | 1 => None, // the walk — handled per event below
        2 => Some((5u8, 5u8)),
        3 => Some((6, 6)),
        4 => Some((7, 7)),
        5 => Some((0xa, 0xa)),
        6 => Some((8, 8)),
        7 => Some((9, 9)),
        8 => Some((0xb, 0xb)),
        _ => Some((0, 0)), // ja 0x1c00e72c default
    };
    let noise = &super::eng_data::T3470_NOISE;
    for (i, ev) in events.iter_mut().enumerate() {
        if ev.row_f1 == 0xff {
            break; // the terminator (the record loop exits on it, 0x1c00e7f8)
        }
        let hz = ev.pitch;
        match row {
            None => walk(ev, i32::from(hz)),
            Some((a, b)) => {
                ev.wave_a = a;
                ev.wave_b = b;
                ev.wave_mix = 0xff;
            }
        }
        // the rescale (0x1c00e55c-0x1c00e563: 32-bit div)
        ev.pitch = pitch_word(i32::from(hz), rate);
        // the jitter (0x1c00e6dd-0x1c00e6f5): noise byte × jitter × Hz >> 13
        if jitter != 0 && hz != 0 {
            let n = noise[i % 256] as i8 as i32;
            let d = (n * i32::from(jitter) * i32::from(hz)) >> 13;
            ev.pitch = (i32::from(ev.pitch) + d).clamp(0, u16::MAX as i32) as u16;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::super::ctl::CtlEvent;
    use super::*;

    #[test]
    fn anchor_pitch_matches_the_signed_idiv_law() {
        assert_eq!(anchor_pitch(0x6e, 170, 90), 90);
        assert_eq!(anchor_pitch(110 + 100, 170, 90), 90 * (170 + 110) / 110);
        // byte 255 → arg 510 → k = 170×400/100 + 110 = 790 → v = 646 (Hz)
        assert_eq!(anchor_pitch(510, 170, 90), 90 * 790 / 110);
        assert_eq!(anchor_pitch(-20, 170, 90), -20 * 90 / 110);
    }

    #[test]
    fn pitch_word_applies_the_2p17_over_fs_rescale() {
        // 90 Hz at 11025 → 90 × 131072 / 11025 = 1069 → F0 = 90 on the WAV
        assert_eq!(pitch_word(90, 11025), (90i64 * (1 << 17) / 11025) as u16);
        assert_eq!(pitch_word(0, 11025), 0);
        assert_eq!(pitch_word(-5, 11025), 0);
        assert_eq!(pitch_word(400, 11025), (400i64 * (1 << 17) / 11025) as u16);
    }

    #[test]
    fn sweep_walks_up_down_and_skips_by_the_context_bits() {
        // bit 9 (0x200) → +4/+7/+4; bit 14 (0x4000) → −4/−7/−4;
        // bit 22 (0x400000) → skip (notes §3.2). The sweep source needs
        // P.ctx bit 25 set to select P.ctx.
        let streams = ContourStreams {
            c8: vec![0x37; 3],
            cc: vec![0x37; 3],
            d0: vec![0x37; 3],
            dc: vec![0; 3],
            e0: vec![0; 3],
        };
        let mut evs = vec![CtlEvent::default(); 8];
        for (bits, want) in [(0x200u32, (114, 117, 114)), (0x4000, (106, 103, 106)), (0x0040_0000, (110, 110, 110))] {
            let mut st = ReaderState::default();
            let w = Window {
                p_flags: 0x80,
                p_ctx: 0x0200_0000 | bits,
                frames: 4,
                ..Window::default()
            };
            let mut ctx = Ctx { pitch: 90, range: 170, ..Ctx::default() };
            read_record(&mut st, &streams, &w, &[], &mut ctx, &mut evs, 0, 11025);
            assert_eq!((st.a, st.b, st.c), want, "bits {bits:#x}");
        }
    }

    #[test]
    fn mode_byte_latches_the_c_tail_into_unflagged_blocks() {
        // flagged vowel with dc mode 8 and flags bit 2 (0x30 stress law
        // leaves bit 0x10; bit 2 comes from the flag pass) → LAST(C+8) +
        // latch; a following unflagged record inherits LAST(C+mode)
        // (notes §3.4/§3.7).
        let streams = ContourStreams {
            c8: vec![0x37],
            cc: vec![0x37],
            d0: vec![0x37],
            dc: vec![0x90], // (0x90 & 0x70) >> 1 = 8
            e0: vec![0],
        };
        let mut st = ReaderState::default();
        let w = Window {
            p_flags: 0x80 | 0x04, // bit 2 = the reader's ebx
            p_ctx: 0x0800_0042,   // bit 27: the A cascade + the C tail
            prev_ctx: 0,
            prev2_ctx: 0,
            next_ctx: 0,
            next2_ctx: 0,
            next_flags: 0,
            prev_flags: 0,
            prev2_flags: 0,
            p_code: 0x27,
            next_code: 0x1b,
            prev_code: 0,
            prev2_code: 0,
            next2_code: 0,
            frames: 4,
            next_frames: 4,
        };
        let mut ctx = Ctx { pitch: 90, range: 170, ..Ctx::default() };
        let mut evs = vec![CtlEvent::default(); 12];
        read_record(&mut st, &streams, &w, &[], &mut ctx, &mut evs, 0, 11025);
        assert_eq!(st.mode, 8);
        // A cascade writes LAST(A=110 → 90 Hz) at block+3; then the C tail
        // (ebx!=0, ebp!=0, mode!=0) OVERWRITES the same slot with
        // LAST(C+mode) — the binary does the same double write through
        // 0x1c2045e0. C+mode = 118 → k = 170×8/100 + 110 = 123 → v = 100.
        assert!(st.latch);
        assert_eq!(
            i32::from(evs[3].pitch),
            anchor_pitch(118, 170, 90) // raw Hz; prep_events rescales
        );
        // the unflagged L record: latch → LAST(C+mode) into ITS last event
        let w2 = Window {
            p_flags: 0,
            p_ctx: 0,
            prev_ctx: 0x0800_0042,
            frames: 4,
            next_frames: 4,
            ..Window::default()
        };
        read_record(&mut st, &streams, &w2, &[], &mut ctx, &mut evs, 4, 11025);
        assert_eq!(
            i32::from(evs[7].pitch),
            anchor_pitch(118, 170, 90) // raw Hz
        );
    }

    #[test]
    fn armed_carries_when_bit27_is_clear() {
        // a flagged vowel with bit 27 CLEAR leaves armed set; the next
        // record with bit 27 set consumes it (notes §3.5 order proof
        // 0x1c203d99-0x1c203db4).
        let streams = ContourStreams {
            c8: vec![0x37, 0x37],
            cc: vec![0x37, 0x37],
            d0: vec![0x37, 0x37],
            dc: vec![0, 0],
            e0: vec![0, 0],
        };
        let mut st = ReaderState::default();
        let mut ctx = Ctx { pitch: 90, range: 170, ..Ctx::default() };
        let mut evs = vec![CtlEvent::default(); 16];
        let w1 = Window {
            p_flags: 0x80,
            p_ctx: 0x01cc_0880, // EH: bits 18,22 — bit 27 CLEAR
            frames: 4,
            next_frames: 4,
            ..Window::default()
        };
        read_record(&mut st, &streams, &w1, &[], &mut ctx, &mut evs, 0, 11025);
        assert!(st.armed); // carried
        // bit 25 CLEAR + ebx == 0 → the e27 `je 0x1c203ef0` / ef0
        // `test ebx` exit: NO C writes (the engine's post-reader column
        // carries no anchors for bit25-clear ebx==0 records — the
        // 20261103-1538 stage captures).
        assert_eq!(evs.iter().filter(|e| e.pitch != 0).count(), 0, "no writes");
        let w2 = Window {
            p_flags: 0x80,
            p_ctx: 0x0800_0042, // OW: bit 27 SET
            prev_ctx: 0x01cc_0880,
            frames: 4,
            next_frames: 4,
            ..Window::default()
        };
        read_record(&mut st, &streams, &w2, &[], &mut ctx, &mut evs, 4, 11025);
        assert!(!st.armed);
        assert_eq!(i32::from(evs[7].pitch), 90); // LAST(A=110) raw Hz
    }

    #[test]
    fn interpolator_bridges_zero_runs_and_keeps_trailing_zeros() {
        let mut evs = vec![
            CtlEvent { pitch: 100, ..CtlEvent::default() },
            CtlEvent { pitch: 0, ..CtlEvent::default() },
            CtlEvent { pitch: 0, ..CtlEvent::default() },
            CtlEvent { pitch: 140, ..CtlEvent::default() },
            CtlEvent { pitch: 0, ..CtlEvent::default() },
            CtlEvent { row_f1: 0xff, pitch: 0xff, ..CtlEvent::default() },
        ];
        interpolate_zero_pitch(&mut evs);
        // step = ((140<<8) − (100<<8))/3 = 10240/3 = 3413 (0x1c00f42c-0x1c00f42f)
        assert_eq!(i32::from(evs[1].pitch), (25600 + 3413) >> 8);
        assert_eq!(i32::from(evs[2].pitch), (25600 + 6826) >> 8);
        assert_eq!(i32::from(evs[3].pitch), 140);
        assert_eq!(i32::from(evs[4].pitch), 0); // trailing zero stays 0
        assert_eq!(evs[5].row_f1, 0xff);
    }

    #[test]
    fn token_walk_applies_pitch_transpose_range_and_style() {
        let mut ctx = Ctx { pitch: 90, transpose: 0, range: 170, style: 0, ..Ctx::default() };
        let raw = [
            0xb4, 0, 0xa8, 0x02, 0, 0, // pitch 680 (within 10..2000)
            0x8c, 0, 0x03, 0, 0, 0, // transpose +3
            0xfa, 0, 0xaa, 0, 0, 0, // f0range 170
            0xf0, 0, 0x02, 0, 0, 0, // f0style 2
            0x1e, 0, 0, 0, 0, 0,
        ];
        apply_pitch_tokens(&parse_tokens(&raw), &mut ctx);
        assert_eq!(i32::from(ctx.pitch), 680);
        assert_eq!(i32::from(ctx.transpose), 3);
        assert_eq!(i32::from(ctx.range), 170);
        assert_eq!(i32::from(ctx.style), 2);
    }

    #[test]
    fn anchor_targets_map_to_first_mid_last_and_next_mid() {
        // (F&~1)<<4 = 5 events; F<<5 − 1; next (7&~1)<<4 = 3 events
        assert_eq!(Target::First.index(100, 10, 7, 200), 100);
        assert_eq!(Target::Mid.index(100, 10, 7, 200), 105);
        assert_eq!(Target::Last.index(100, 10, 7, 200), 109);
        assert_eq!(Target::NextMid.index(100, 10, 7, 200), 113);
        // odd frames: 7 → mid 3 ((7&~1)>>1 = 3)
        assert_eq!(Target::Mid.index(0, 7, 0, 20), 3);
    }
}
