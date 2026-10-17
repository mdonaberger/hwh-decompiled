//! Thing-VM — the HH16 seg-1020 animation-thing bytecode engine (wave 33o).
//!
//! History: this module previously held ticket 015's behavioral port of the
//! MAIN16-side op-15/op-3 record system (`Cycle`, `MovePath`, `RecordPool`,
//! `ERR_POOL_FULL`). Those types modeled a *different* system (no 13-byte
//! opcode stream, no virtual clock, no front-compaction) and none of them is
//! referenced by `player.rs`; they are DELETED here (2026-10-10, wave 33o)
//! and replaced by this port of the real HH16 thing-VM: the drain
//! `FUN_1020_1412` + the append family (`FUN_1020_1a48/1b03/195a`).
//! WIRED (wave-23 WalkVM): the walk lane builds each spread walk's
//! program here (place + per-step ABSPOS, `burst_walk`) and the
//! playback pump drains it ONE record per engine tick — the VM is the
//! per-tick walk stepper, exactly the engine's transport for the
//! MAIN16 walk job (the stride-8 op-list program reaches this stream
//! only through the api-builder transcription; see hwh-logic walk.rs
//! RECORD BINDING). The stride-8 runner itself stays MAIN16-side
//! (hwh-logic walk::OpList).
//!
//! Evidence (all asm-cited; raw dumps /tmp/hh/w016/): drain decomp
//! hh16_raw.c:7194-7596 + asm 1020:1412-1959; record writer 1020:1ac0-1af8;
//! appends 1020:1a48-1d44; anim-load helpers 1020:0779-090f; now-clock
//! 1110:1850/187d/18e5 (decomp:38551-38643); jump table bytes pinned from
//! the EXE: 1020:1944 = 54 16 6b 16 09 17 b3 16 73 17 8f 16 91 17 7f 17
//! 13 18 ad 17 01 18 (ops 1..11, op9 -> default fatal).
//! Exact-integer arithmetic only (PLAN.md: all timing is integer tick math).
//! No floats, no deps.

/// One 13-byte thing-VM instruction. Writer offsets (FUN_1020_1a48,
/// 1020:1ac0-1af8): op u8 @+0, a u32 LE @+1, b u32 LE @+5, c u16 LE @+9,
/// d i8 @+0xb, e u8 @+0xc. The dispatch reads back the same offsets
/// (1020:163c-1811).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Record {
    pub op: u8,
    /// dword @+1 — op-specific payload (op1 low word = cel id; op2/3/6/11
    /// full dword; op10 not read by the binary's dispatch).
    pub a: u32,
    /// dword @+5.
    pub b: u32,
    /// word @+9.
    pub c: u16,
    /// byte @+0xb, sign-extended by the op4 consumer (sound id).
    pub d: i8,
    /// byte @+0xc (op4: 0 = stop-previous).
    pub e: u8,
}

impl Record {
    pub fn to_bytes(self) -> [u8; 13] {
        let mut out = [0u8; 13];
        out[0] = self.op;
        out[1..5].copy_from_slice(&self.a.to_le_bytes());
        out[5..9].copy_from_slice(&self.b.to_le_bytes());
        out[9..11].copy_from_slice(&self.c.to_le_bytes());
        out[11] = self.d as u8;
        out[12] = self.e;
        out
    }

    pub fn from_bytes(bytes: [u8; 13]) -> Record {
        Record {
            op: bytes[0],
            a: u32::from_le_bytes(bytes[1..5].try_into().unwrap()),
            b: u32::from_le_bytes(bytes[5..9].try_into().unwrap()),
            c: u16::from_le_bytes(bytes[9..11].try_into().unwrap()),
            d: bytes[11] as i8,
            e: bytes[12],
        }
    }
}

/// Block growth: the first growth is +0x80 records — the binary's step
/// (`mov ax,[+0x1e]; add ax,0x80; imul ax,13` then 10a8:03b1,
/// 1020:19a5-19c3), applied via `Vec::reserve(RECORD_BLOCK_GROWTH)`.
/// Subsequent growth is Vec's amortized doubling, which is invisible to
/// record content and behavior.
pub const RECORD_BLOCK_GROWTH: usize = 0x80;

/// Host effects the VM can invoke. All anchor/clock/timescale mutations live
/// in the [`ThingVm`]; the host only sees effects. Method docs carry the
/// seg-1020/10e0/10f0/1038/1018 cites.
pub trait VmHost {
    /// op1/op6 reload path — FUN_10f0:2a0f semantics (load resource `id`,
    /// far ptr stored thing+0x14/16). `true` = the resource actually
    /// changed. The VM mirrors `id` into its anim_id regardless; the bool is
    /// informational for hosts.
    fn load_anim(&mut self, vm: &mut ThingVm, id: u16, x: i16, y: i16) -> bool;
    /// FUN_1020_0779 (decomp:6488-6505): damage-mark — the binary copies an
    /// 8-byte rect and sets dirty (+0x2e ← 1, done VM-side) plus global
    /// 0xfee (host repaint scheduling). Despite the historical name nothing
    /// is freed here; the anim resource's lifetime is host-side (10f0:2a0f).
    fn dispose_anim(&mut self, vm: &mut ThingVm);
    /// op4 — FUN_10e0:2bdf semantics with the raw record fields (word@+1,
    /// dword@+5 split, word@+9, sbyte@+0xb, byte@+0xc). `id` = d
    /// sign-extended: positive direct, negative resolved host-side
    /// (10e0:2b6d). The sound-disabled check (word[0x2022]) is host policy.
    /// `stop_previous` = `e == 0` (10e0:0db1). Wall time spent here is
    /// measured by the frame driver and charged back via [`charge_op4`].
    fn play_sound(&mut self, id: i32, stop_previous: bool, a: u32, b: u32, c: u16, e: u8);
    /// op7 — FUN_10f0:5f6a: spawn a copy of the current anim (word
    /// thing+0x14) attached at the anchor (dword +0x18), onto the global
    /// list 0x88a2/0x88a6.
    fn spawn_attached(&mut self, anim_id: u16, x: i16, y: i16);
    /// op8 — FUN_1018:1c51: invoke far callback #idx from the global table
    /// at [0x55ec].
    fn callback(&mut self, idx: u16);
    /// op10 — FUN_1038:0066 event dispatch (1020:17ad-17fb): the binary
    /// passes (word@+9, word@+5, word@+7, &locals) = (c, b.lo, b.hi)
    /// through 1000:480f + 1080:0619; rec.a (dword@+1) is NOT read by the
    /// binary's dispatch path but is exposed here for record uniformity.
    /// Return `true` to latch the cursor-skip (global 0x5704 set by a
    /// re-entrant thing reset, FUN_1020_0b71): the cursor++ for this record
    /// is suppressed exactly once.
    fn event(&mut self, a: u32, b: u32, c: u16) -> bool;
    /// default path (op 9, 0 and >11 — the jump table `ja 0xa` + absent op9
    /// entry): FUN_1050:19ba fatal. The binary prints the fixed string
    /// `s_thing_>what_is_bad__1150_1166`; the port hands the offending op
    /// to the host.
    fn fatal(&mut self, op: u8);
}

/// One animation thing: an ordered 13-byte-record program with its own
/// virtual clock, drained by [`ThingVm::tick`]. Field offsets in comments
/// are the binary's thing layout.
pub struct ThingVm {
    /// Record block (thing+0x20/22 far ptr; count +0x1e always == len).
    records: Vec<Record>,
    /// Record cursor (word +0x1c; op5 relies on 16-bit wrap).
    cursor: u16,
    /// Anchor (x @+0x1a, y @+0x18; op2 adds, op6 sets, op1 keeps).
    anchor: (i16 /*x*/, i16 /*y*/),
    /// Mirrored anim resource id (block word0, compared by the op1/op6
    /// idempotence check, 1020:085c-0874). 0 = none loaded yet.
    anim_id: u16,
    /// op3 negative-wait multiplier (dword +0x36; op11 sets it).
    timescale: i32,
    /// Virtual clock (dword +0x3a): waits accumulate ahead of wall time.
    clock: i64,
    /// Sync-arm (byte +0x31): forces the drain and re-bases clock=now once.
    sync_arm: bool,
    /// Sync-mode (word +0x32): op3 flush-eligible, op4 charge recipient,
    /// excluded from the catch-up pre-pass rebase.
    sync_mode: bool,
    /// Freeze-compaction flag (byte +0x2f, 0 = front-consume mode).
    no_compact: bool,
    /// Dirty (byte +0x2e): set by the 0779 damage-mark; cleared by the
    /// renderer, never by the tick.
    dirty: bool,
    /// Thing speed (word +0x2b): the walk cadence divisor. ONLY writer =
    /// SetSpeed 1058:088b (`[thing+0x2b] = arg`; entry 1058:0874, sole
    /// script caller 1138:1d50 ← 1040:1634); the MAIN16 queue post copies
    /// it into walk-job+0x2b where the 1178:0624 cadence reads it once
    /// (:06ef → job+0x2d @0705). Init 8 = the engine default the corpus
    /// pins indirectly (hwh-logic walk::DEFAULT_THING_SPEED).
    speed: i16,
    /// Reentrancy skip-latch (global 0x5704): set by op10 when the host
    /// handler touched this thing; suppresses one cursor++; cleared at tick
    /// start like 142c-1435 clears 0x5700/0x5704.
    dispatch_latched: bool,
}

impl Default for ThingVm {
    fn default() -> Self {
        Self::new()
    }
}

impl ThingVm {
    /// A zeroed thing block (the malloc-zero state every field converges to
    /// across creation and the FUN_1020_0b71 reset: cursor/count 0, anchor
    /// (0,0), no anim, timescale 0, clock 0, all flags clear). The first
    /// append arms sync per 1020:1a67-1a96.
    pub fn new() -> ThingVm {
        ThingVm {
            records: Vec::new(),
            cursor: 0,
            anchor: (0, 0),
            anim_id: 0,
            timescale: 0,
            clock: 0,
            sync_arm: false,
            sync_mode: false,
            no_compact: false,
            dirty: false,
            speed: hwh_logic::walk::DEFAULT_THING_SPEED,
            dispatch_latched: false,
        }
    }

    /// Thing-config setters mirroring the binary's field setters (+0x32
    /// word setter at 0bf6, +0x2f flag setter at 098d-09d1).
    pub fn set_sync_mode(&mut self, on: bool) {
        self.sync_mode = on;
    }

    pub fn set_no_compact(&mut self, on: bool) {
        self.no_compact = on;
    }

    /// SetSpeed 1058:088b: `[thing+0x2b] = arg` (entry 1058:0874; the
    /// push of [thing+0x2b] → 1100:0af5, r1058_0500_1d00.txt:357-361).
    /// The walk cadence reads it once at queue-post (job+0x2b).
    pub fn set_speed(&mut self, speed: i16) {
        self.speed = speed;
    }

    /// The thing timescale dword +0x36. Provenance (wave-33 op-0b author
    /// census, `target/w33-tau/READOUT-Op0bDump2.md`): the engine's ONLY
    /// +0x36 writer is api+0x20 = 1020:1dc1 (op-0b), called from exactly
    /// 1178:0832 (payload 10, the walk-art arm) and 1178:0933 (payload
    /// 0, the instant arm); the ctor seeds 6 from ds:[0x6348]
    /// (1020:0744-0751). No path authors 2 — this setter is the port's
    /// MEASURED-RATE STAND-IN, not an op-0b parity claim: the walk arm
    /// pins it from the play's [`hwh_logic::walk::WalkProfile`] (τ=2 =
    /// the golden 4.07px/t half-rate, duration ≈ 2N; τ=0 = the frozen
    /// instant drain, the ChargeLawASM law). The exact pacing
    /// composition of a payload-10 arm is the open decode
    /// (`WALK_OPEN_36` family).
    pub fn set_timescale(&mut self, timescale: i32) {
        self.timescale = timescale;
    }

    /// Thing speed (word +0x2b).
    pub fn speed(&self) -> i16 {
        self.speed
    }

    /// The renderer-side +0x2e clear: dirty is sticky until a renderer
    /// repaints the thing (the drain gate's third disjunct — line-845
    /// law). The playback's walk pump IS the walk thing's renderer (the
    /// abspos land paints the new anchor), so the walk host clears it as
    /// it consumes each load; without the clear the sticky flag would
    /// hold the gate open every tick and defeat the τ≥1 pacing (the
    /// ChargeLawASM half-rate).
    pub fn clear_dirty(&mut self) {
        self.dirty = false;
    }

    /// Force the +0x31 sync-arm byte (1020:1a67-1a96): the first drain
    /// rebases clock = wall now exactly once. The append-time arm needs
    /// `now > clock`; a walk armed AT tick 0 (B7@0) appends with
    /// now == clock == 0 and would never arm — its τ-scaled waits would
    /// accumulate on a clock pinned ~0 ticks behind the wall and the
    /// gate would never close (one step per tick). The walk arm calls
    /// this after baking the program: the dispatch tick IS the host
    /// clock. No-op for every arm whose now > 0 already armed it.
    pub fn arm_sync(&mut self) {
        self.sync_arm = true;
    }

    /// The program completed: the drain's cursor==count free ran
    /// (1020:1865-18b5) and the block is empty. The walk pump drops the
    /// per-actor walk state on this transition (the api+0x2c completion
    /// notify has no further host effect in the playback).
    pub fn is_idle(&self) -> bool {
        self.records.is_empty()
    }

    /// FUN_1020_1a48: append one record (fields written 1020:1ac0-1af8).
    ///
    /// Growth: FUN_1020_195a runs on every append; the binary's first
    /// growth adds 0x80 records (1020:19a5-19c3), applied via
    /// `Vec::reserve(RECORD_BLOCK_GROWTH)`. Subsequent growth is Vec's
    /// amortized doubling — invisible to record content and behavior.
    ///
    /// First-append sync-arm (1020:1a67-1a96): if count==0 && !sync_arm &&
    /// now > clock (signed) then sync_arm ← 1. The `now > clock` half needs
    /// the host clock, hence `append_at`; [`ThingVm::append`] keeps the
    /// pre-existing convenience with now=0 (host-unsupported: it can only
    /// arm when clock < 0 — real hosts must use `append_at`).
    pub fn append_at(&mut self, rec: Record, now: i64) {
        if self.records.len() == self.records.capacity() {
            self.records.reserve(RECORD_BLOCK_GROWTH);
        }
        if self.records.is_empty() && !self.sync_arm && now > self.clock {
            self.sync_arm = true;
        }
        self.records.push(rec);
    }

    /// `append_at` with now=0 — see [`ThingVm::append_at`] for why real
    /// hosts should prefer `append_at`.
    pub fn append(&mut self, rec: Record) {
        self.append_at(rec, 0);
    }

    /// FUN_1020_1b03: raw single-payload append (b=c=0, d=0, e=0; the
    /// builder family's core, 1020:1b03-1b32).
    pub fn append_op(&mut self, op: u8, a: u32, now: i64) {
        self.append_at(Record { op, a, b: 0, c: 0, d: 0, e: 0 }, now);
    }

    // ---- builder family (each = payload append + trailing wait) ----

    /// op3 wait with the API's negative convention: payload = -count
    /// computed in 16 bits (`imul ax,ax,-1; cwde`, 1020:1cca-1cf6) —
    /// negative payloads multiply by the thing's timescale at drain time.
    pub fn wait(&mut self, count: i16, now: i64) {
        let payload = count.wrapping_neg() as i32;
        self.append_op(3, payload as u32, now);
    }

    /// SETCEL (api +0x0c): op1(cel) + trailing wait(-1) (1020:1b35-1b70).
    pub fn setcel(&mut self, cel: i16, now: i64) {
        self.append_op(1, cel as i32 as u32, now);
        self.wait(1, now);
    }

    /// Initial placement (api +0x14): op1(cel) + op6(pos) + trailing
    /// wait(-1) (1020:1bd3-1c32). Packing: `movsx y << 16 | movzx x`.
    pub fn place(&mut self, cel: i16, x: i16, y: i16, now: i64) {
        self.append_op(1, cel as i32 as u32, now);
        self.append_op(6, pack_xy(x, y), now);
        self.wait(1, now);
    }

    /// DELTA (api +0x18): op2(delta) + trailing wait(-1) (1020:1c34-1c7d;
    /// the cel-first variant FUN_1020_1b72 prepends op1).
    pub fn delta(&mut self, x: i16, y: i16, now: i64) {
        self.append_op(2, pack_xy(x, y), now);
        self.wait(1, now);
    }

    /// ABSPOS (api +0x1c): op6(pos) + trailing wait(-1) (1020:1c7f-1cc8).
    pub fn abspos(&mut self, x: i16, y: i16, now: i64) {
        self.append_op(6, pack_xy(x, y), now);
        self.wait(1, now);
    }

    /// Burst-compile one walk job into the thing-VM program — the
    /// engine's transport for the MAIN16 walk stepper (hwh-logic
    /// `walk::WalkJob`): the api+0x14 initial placement (op1 payload +
    /// op6 (x0,y0) + trailing wait, 1020:1bd3) followed by one api+0x1c
    /// ABSPOS append per interpolated step (1020:1c7f → op6 pos +
    /// trailing wait(-1), appended through FUN_1020_1b03; the walk loop
    /// 1178:0624 applies x_i/y_i each engine tick). `cel` is the op1
    /// payload: the walk arm passes the job's mult (+0x12=0 → 1, the
    /// 1178:072b-0741 law) — the play-side host treats op1 payloads as
    /// log-only for walk programs (the corpus pose-cel streams are the
    /// bounded-open program content). The VM then paces ONE payload
    /// group per drain pass: op6 sets the anchor and the trailing op3
    /// wait(-1) defers the next pass (with the zeroed thing's timescale
    /// 0 the wait contributes acc 0 but still defers one wall tick per
    /// pass; timescale ≥ 1 scales it — same one-step-per-tick shape).
    /// The program completes (records freed) when step N's trailing
    /// wait lands the cursor on count as it defers — the drain's
    /// completion check (1020:1865-18b5).
    pub fn burst_walk(&mut self, cel: i16, x0: i16, y0: i16, steps: &[(i16, i16)], now: i64) {
        self.place(cel, x0, y0, now);
        for &(x, y) in steps {
            self.abspos(x, y, now);
        }
    }

    /// Full-field op4 append via the FUN_1020_1a48 form (1020:1cf8-1d44):
    /// A = movsx(word param), B = (hi << 16) | lo (raw words), C, D (low
    /// byte), E.
    #[allow(clippy::too_many_arguments)]
    pub fn sound(&mut self, a: i16, b_lo: i16, b_hi: i16, c: i16, d: u8, e: u8, now: i64) {
        self.append_at(
            Record {
                op: 4,
                a: a as i32 as u32,
                b: ((b_hi as u16 as u32) << 16) | b_lo as u16 as u32,
                c: c as u16,
                d: d as i8,
                e,
            },
            now,
        );
    }

    /// One drain pass — FUN_1020_1412 (arg=0) reduced to a single thing.
    /// Returns the did-work byte (AL): set iff at least one record was
    /// dispatched (decomp 7357; a gated thing with zero records does not
    /// count).
    ///
    /// Order per the binary: clear the dispatch guard/latch (142c-1435) →
    /// gate (1500-1546) → first-sync (1546-1562) → record loop `while
    /// cursor < count && !deferred` (183a-184e) with front-compaction at
    /// each loop head (1589-15f8) and per-record cursor++ unless latched
    /// (1825-1838) → completion free (1865-18b5) → end-of-tick
    /// `clock += acc` (18bb-18c2).
    pub fn tick(&mut self, now: i64, host: &mut impl VmHost) -> bool {
        // 142c-1435 / decomp 7256-7257: 0x5700 = 0, 0x5704 = 0.
        self.dispatch_latched = false;

        // Gate (1020:1500-1546, decomp 7294-7297): sync_arm != 0 ||
        // (clock - now <= 0 && count != 0) || dirty != 0 (all signed).
        if !(self.sync_arm
            || (self.clock - now <= 0 && !self.records.is_empty())
            || self.dirty)
        {
            return false;
        }

        // First sync (1020:1546-1562): clock = now, sync-arm consumed.
        if self.sync_arm {
            self.clock = now;
            self.sync_arm = false;
        }

        let mut acc: i64 = 0; // per-tick wait accumulator ([bp-0x10])
        let mut deferred = false; // per-tick defer flag ([bp-0xd] byte)
        let mut did_work = false;

        // Drain loop (1020:183a-184e).
        while (self.cursor as usize) < self.records.len() && !deferred {
            // Front compaction (1020:1589-15f8): consume the executed
            // prefix so records are always read from the front. op5's
            // 16-bit wrap lands the cursor back at 0, which suppresses the
            // next compaction and replays the block.
            // In normal mode that consequence is concrete: cursor 0 keeps
            // the executed prefix in place, so the front record is
            // re-executed every pass — and when the front record is the
            // rewind itself, the same tick spins forever (cursor 0 → op5 →
            // wrap back to 0).
            if !self.no_compact && self.cursor != 0 {
                self.records.drain(..self.cursor as usize);
                self.cursor = 0;
            }
            did_work = true; // decomp 7357 — before the switch, every record
            let rec = self.records[self.cursor as usize];
            match rec.op {
                // op1 SETCEL — FUN_1020_07bc -> 083c with the current
                // anchor as (x, y): skip iff same id && same anchor
                // (reduces to id equality); else damage-mark + reload,
                // anchor kept (1020:1654-1665, 07bc, 083c).
                1 => self.load_anim_idempotent(rec.a as u16, self.anchor.0, self.anchor.1, host),
                // op2 RELATIVE MOVE — FUN_1020_08ae: damage-mark, then
                // anchor += (lo=x, hi=y) as wrapping 16-bit adds
                // (1020:166b-1689, 08ae-08dc). No reload.
                2 => {
                    self.mark_dirty(host);
                    self.anchor.0 = self.anchor.0.wrapping_add(rec.a as u16 as i16);
                    self.anchor.1 = self.anchor.1.wrapping_add((rec.a >> 16) as u16 as i16);
                }
                // op3 WAIT (1020:1709-1770, decomp 7384-7405): ticks =
                // w >= 0 ? w : -w * timescale; acc += ticks; sync-mode
                // things flush when the wall clock has already run past
                // the wait (now - clock > acc), burning acc into the
                // clock and continuing; everything else defers, which
                // ends this thing's tick.
                3 => {
                    let w = rec.a as i32 as i64;
                    let ticks = if w < 0 { -w * self.timescale as i64 } else { w };
                    acc += ticks;
                    if self.sync_mode && (now - self.clock) > acc {
                        deferred = false;
                        self.clock += acc;
                        acc = 0;
                    } else {
                        deferred = true;
                    }
                }
                // op4 SOUND (1020:16b3-1706 -> 10e0:2bdf): fields passed
                // raw; the host measures elapsed and the frame driver
                // charges the op4 total (decomp 7410-7434) via charge_op4.
                4 => {
                    host.play_sound(rec.d as i32, rec.e == 0, rec.a, rec.b, rec.c, rec.e);
                }
                // op5 REWIND (1020:1773-1776): cursor = 0xFFFF; the
                // per-record ++ wraps it to 0, restarting the list.
                // Completion (cursor == count) can then never fire — the
                // program loops until reset or replacement.
                5 => self.cursor = 0xFFFF,
                // op6 ABSPOS — FUN_1020_08e4 -> 083c(current id, x, y):
                // skip iff the anchor already matches; else damage-mark +
                // reload at the new anchor (1020:168f-16ad, 08e4).
                6 => self.load_anim_idempotent(self.anim_id, rec.a as u16 as i16, (rec.a >> 16) as u16 as i16, host),
                // op7 SPAWN ATTACHED (1020:1791-17a8 -> 10f0:5f6a).
                7 => host.spawn_attached(self.anim_id, self.anchor.0, self.anchor.1),
                // op8 CALLBACK (1020:177f-178b -> 1018:1c51(word@+1)).
                8 => host.callback(rec.a as u16),
                // op10 EVENT (1020:17ad-17fb -> 1038:0066): dispatch,
                // then always defer; a latching handler suppresses the
                // cursor++ below (0x5704, decomp 7487-7510).
                10 => {
                    if host.event(rec.a, rec.b, rec.c) {
                        self.dispatch_latched = true;
                    }
                    deferred = true;
                }
                // op11 TIMESCALE (1020:1801-1811): +0x36 = dword@+1.
                11 => self.timescale = rec.a as i32,
                // op9 / op0 / op>11: the absent and out-of-range table
                // entries hit the default fatal (1020:1813-1822).
                _ => host.fatal(rec.op),
            }
            // Per-record cursor++ unless latched (1020:1825-1838, decomp
            // 7515-7521): the latch is one-shot — it suppresses exactly
            // one increment and self-clears.
            if self.dispatch_latched {
                self.dispatch_latched = false;
            } else {
                self.cursor = self.cursor.wrapping_add(1);
            }
        }

        // Completion (1020:1865-18b5, decomp 7533-7563): cursor == count
        // frees the program — records cleared, cursor = count = 0. Checked
        // even when the loop exited via defer (a trailing wait lands the
        // cursor on count exactly as it defers).
        if self.cursor as usize == self.records.len() {
            self.records.clear();
            self.cursor = 0;
        }

        // End of tick (1020:18bb-18c2): the virtual clock jumps ahead by
        // this tick's unflushed waits; wall time then catches up.
        self.clock += acc;

        did_work
    }

    /// FUN_1020_083c (1020:083c-08a8): idempotent anim load — skip iff the
    /// loaded id == `id` && anchor == (x, y); else damage-mark (0779),
    /// reload (10f0:2a0f), mirror the id, and SET the anchor (mov, not add;
    /// 1020:089a-08a4). op1 passes the current anchor (no-op write, anchor
    /// kept); op6 passes the new absolute position.
    fn load_anim_idempotent(&mut self, id: u16, x: i16, y: i16, host: &mut impl VmHost) {
        if self.anim_id == id && self.anchor == (x, y) {
            return; // 1020:085c-0874
        }
        self.mark_dirty(host); // 0779 prelude (decomp 6545)
        let _changed = host.load_anim(self, id, x, y); // 10f0:2a0f
        self.anim_id = id; // block word0 — the skip-check key
        self.anchor = (x, y); // 089a-08a4
    }

    /// FUN_1020_0779 (decomp:6488-6505): the VM half of the damage-mark —
    /// dirty (+0x2e) ← 1, then the host's repaint hook. The global 0xfee
    /// and the rect copy are host-side concerns behind dispose_anim.
    fn mark_dirty(&mut self, host: &mut impl VmHost) {
        self.dirty = true;
        host.dispose_anim(self);
    }
}

/// Builder packing: `movsx y << 16 | movzx x` (1020:1c03-1c0a and twins).
fn pack_xy(x: i16, y: i16) -> u32 {
    ((y as u16 as u32) << 16) | (x as u16 as u32)
}

/// Remainder-carried rate integrator — FUN_1110:187d (decomp:38566-38584),
/// the scaler behind the drain's `now` (FUN_1110:18e5). Globals 0x3782
/// (out) / 0x3786 (last) / 0x378a (rem).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct RateClock {
    last: i64,
    rem: i64,
    out: i64,
}

impl RateClock {
    /// `delta = t - last; last = t; rem += delta * num; q = rem / den
    /// (truncating C division); out += q; rem -= q * den; return out.`
    /// The binary returns dx:ax (the full dword); the decomp's 16-bit
    /// `undefined2` return is a decompiler artifact.
    pub fn step(&mut self, t: i64, num: i64, den: i64) -> i64 {
        let delta = t - self.last;
        self.last = t;
        self.rem += delta * num;
        let q = self.rem / den;
        self.out += q;
        self.rem -= q * den;
        self.out
    }
}

/// Hardware-timer path: 1110:1850 = 187d(GETTICKCOUNT(), 0xbbd, 50000)
/// (decomp:38551-38562) ≈ 60.1 ticks/s. Raw units: GETTICKCOUNT returns
/// milliseconds, making 1 ms the only clean fit ([INFERENCE] — the binary
/// never states the timer resolution; units are pinned only as "outputs of
/// 1110:18e5").
pub const RATE_HW: (i64, i64) = (3005, 50000);
/// MIDI song-position path: 187d(10e0:27fc(...), 3, 50) (music branch of
/// 1110:18e5, decomp:38617-38631) = 0.06 ticks per unit.
pub const RATE_MIDI: (i64, i64) = (3, 50);

/// Catch-up pre-pass (1020:145d-14cc, decomp 7270-7291): find the largest
/// wall-clock lag among eligible things (sync_mode==0 && !sync_arm &&
/// count!=0); if positive, rebase `clock += max_lag` on the same
/// eligibility class — second walk WITHOUT the count check — so nobody
/// accumulates debt from a slow frame.
pub fn catchup_pre_pass(vms: &mut [ThingVm], now: i64) {
    let mut max_lag: i64 = 0;
    for vm in vms.iter() {
        if !vm.sync_mode && !vm.sync_arm && !vm.records.is_empty() {
            let lag = now - vm.clock;
            if lag > max_lag {
                max_lag = lag;
            }
        }
    }
    if max_lag > 0 {
        for vm in vms.iter_mut() {
            if !vm.sync_mode && !vm.sync_arm {
                vm.clock += max_lag;
            }
        }
    }
}

/// Post-drain sound charge (1020:18df-192a, decomp 7569-7580): if the
/// frame's op4 dispatches cost more than one tick of wall time, push every
/// sync_mode thing that is running AHEAD of `now` forward by the same
/// amount — the sound-dispatch wall time is charged only to synced things
/// with future clocks.
pub fn charge_op4(vms: &mut [ThingVm], now: i64, op4_total: i64) {
    if op4_total > 1 {
        for vm in vms.iter_mut() {
            if vm.sync_mode && vm.clock - now > 0 {
                vm.clock += op4_total;
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Recording host; `event_latch` is consumed per event call.
    struct RecHost {
        loads: Vec<(u16, i16, i16)>,
        load_changed: bool,
        disposes: usize,
        sounds: Vec<(i32, bool, u32, u32, u16, u8)>,
        spawns: Vec<(u16, i16, i16)>,
        callbacks: Vec<u16>,
        events: Vec<(u32, u32, u16)>,
        event_latch: Vec<bool>,
        fatals: Vec<u8>,
    }

    impl RecHost {
        fn new() -> RecHost {
            RecHost {
                loads: Vec::new(),
                load_changed: true,
                disposes: 0,
                sounds: Vec::new(),
                spawns: Vec::new(),
                callbacks: Vec::new(),
                events: Vec::new(),
                event_latch: Vec::new(),
                fatals: Vec::new(),
            }
        }
        fn next_latch(&mut self) -> bool {
            if self.event_latch.len() > 1 {
                self.event_latch.remove(0)
            } else {
                self.event_latch.first().copied().unwrap_or(false)
            }
        }
    }

    impl VmHost for RecHost {
        fn load_anim(&mut self, _vm: &mut ThingVm, id: u16, x: i16, y: i16) -> bool {
            self.loads.push((id, x, y));
            self.load_changed
        }
        fn dispose_anim(&mut self, _vm: &mut ThingVm) {
            self.disposes += 1;
        }
        fn play_sound(&mut self, id: i32, stop_previous: bool, a: u32, b: u32, c: u16, e: u8) {
            self.sounds.push((id, stop_previous, a, b, c, e));
        }
        fn spawn_attached(&mut self, anim_id: u16, x: i16, y: i16) {
            self.spawns.push((anim_id, x, y));
        }
        fn callback(&mut self, idx: u16) {
            self.callbacks.push(idx);
        }
        fn event(&mut self, a: u32, b: u32, c: u16) -> bool {
            self.events.push((a, b, c));
            self.next_latch()
        }
        fn fatal(&mut self, op: u8) {
            self.fatals.push(op);
        }
    }

    fn rec(op: u8, a: u32) -> Record {
        Record { op, a, b: 0, c: 0, d: 0, e: 0 }
    }

    #[test]
    fn record_roundtrip_pins_13_byte_offsets() {
        let r = Record {
            op: 4,
            a: 0xAABB_CCDD,
            b: 0x1122_3344,
            c: 0x5566,
            d: -3,
            e: 7,
        };
        let b = r.to_bytes();
        // exact offsets per the writer (1020:1ac0-1af8), little-endian
        assert_eq!(b[0], 0x04, "op @+0");
        assert_eq!(&b[1..5], &[0xDD, 0xCC, 0xBB, 0xAA], "a u32 LE @+1");
        assert_eq!(&b[5..9], &[0x44, 0x33, 0x22, 0x11], "b u32 LE @+5");
        assert_eq!(&b[9..11], &[0x66, 0x55], "c u16 LE @+9");
        assert_eq!(b[11], 0xFD, "d i8 @+0xb (two's complement of -3)");
        assert_eq!(b[12], 0x07, "e u8 @+0xc");
        assert_eq!(b.len(), 13);
        assert_eq!(Record::from_bytes(b), r);
    }

    #[test]
    fn first_append_arms_sync_only_when_now_ahead() {
        let mut vm = ThingVm::new();
        // now(0) > clock(0) is false -> no arm; the later tick leaves the
        // clock untouched (no first-sync) even though the record ran.
        vm.append(rec(8, 0));
        assert!(!vm.sync_arm);
        let mut host = RecHost::new();
        assert!(vm.tick(100, &mut host));
        assert_eq!(host.callbacks, vec![0]);
        assert_eq!(vm.clock, 0, "unarmed: no clock re-base");
        // armed append: now(100) > clock(0) -> sync-arm...
        let mut vm = ThingVm::new();
        vm.append_at(rec(8, 0), 100);
        assert!(vm.sync_arm, "count==0 && !arm && now(100) > clock(0)");
        // ...consumed at tick time by first-sync (clock = now exactly once).
        let mut host = RecHost::new();
        assert!(vm.tick(100, &mut host));
        assert_eq!(vm.clock, 100);
        assert!(!vm.sync_arm);
        // after consumption only an empty program with now > clock re-arms;
        // now(100) == clock(100) stays unarmed.
        vm.append_at(rec(8, 1), 100);
        assert!(!vm.sync_arm);
    }

    #[test]
    fn op2_and_op6_anchor_math() {
        // builder program [op1(9) w][op6(10,20) w][op2(-3,+4) w]: each
        // trailing wait(-1) ends a tick (normal mode), so one tick per
        // builder group.
        let mut vm = ThingVm::new();
        vm.setcel(9, 0);
        vm.abspos(10, 20, 0); // op6 absolute set
        vm.delta(-3, 4, 0); // op2 relative add
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host), "tick 1: op1 loads from the zero mirror");
        assert!(vm.tick(0, &mut host), "tick 2: op6 reloads at the new anchor");
        assert!(vm.tick(0, &mut host), "tick 3: op2 moves, completion frees");
        assert_eq!(vm.anchor, (7, 24));
        // op6 reloads the current id at the new position (damage + reload);
        // tick 1's load starts from the zeroed mirror (id 0).
        assert_eq!(host.loads, vec![(9, 0, 0), (9, 10, 20)]);
        assert_eq!(host.disposes, 3, "0779 damage-mark: two reloads + the op2 move");
        assert!(vm.records.is_empty(), "trailing wait deferred exactly at count -> freed");
        // op2 wrapping 16-bit adds
        let mut vm = ThingVm::new();
        vm.anchor = (32767, -32768);
        vm.append(rec(2, pack_xy(1, -1)));
        vm.tick(0, &mut RecHost::new());
        assert_eq!(vm.anchor, (-32768, 32767), "wrapping i16 adds (+0x1a/+0x18)");
    }

    #[test]
    fn op3_positive_and_negative_timescaled() {
        // positive: literal ticks
        let mut vm = ThingVm::new();
        vm.append(rec(3, 5));
        vm.append(rec(11, 1)); // timescale := 1 (no-op, keeps the program non-empty)
        vm.tick(0, &mut RecHost::new());
        assert_eq!(vm.clock, 5);
        // negative: |w| * timescale, here 2 * 3 = 6
        let mut vm = ThingVm::new();
        vm.append(rec(11, 3));
        vm.wait(2, 0); // payload -2
        vm.append(rec(11, 1));
        vm.tick(0, &mut RecHost::new());
        assert_eq!(vm.clock, 6);
        // and the builder's trailing wait(-1) with timescale 4 costs 4
        let mut vm = ThingVm::new();
        vm.append(rec(11, 4));
        vm.setcel(2, 0); // op1 + wait(-1)
        vm.append(rec(11, 1));
        vm.tick(0, &mut RecHost::new());
        assert_eq!(vm.clock, 4);
    }

    #[test]
    fn op3_flush_vs_defer_boundary() {
        // sync_mode && (now - clock) > acc -> flush: the NEXT record still
        // runs this tick. clock=100, now=103, wait=2: 3 > 2 -> flush.
        let mut vm = ThingVm::new();
        vm.set_sync_mode(true);
        vm.append(rec(3, 2));
        vm.append(rec(2, pack_xy(1, 1))); // proof record: must execute this tick
        vm.append(rec(11, 1));
        let mut host = RecHost::new();
        vm.clock = 100;
        assert!(vm.tick(103, &mut host));
        assert_eq!(vm.anchor, (1, 1), "op2 ran in the same tick as the flush");
        assert_eq!(vm.clock, 102, "flush burned acc(2) into the clock, end-of-tick adds 0");
        // boundary: (now - clock) == acc is NOT > -> defer: loop ends, the
        // proof record waits, end-of-tick adds acc instead.
        let mut vm = ThingVm::new();
        vm.set_sync_mode(true);
        vm.append(rec(3, 2));
        vm.append(rec(2, pack_xy(1, 1)));
        let mut host = RecHost::new();
        vm.clock = 100;
        assert!(vm.tick(102, &mut host));
        assert_eq!(vm.anchor, (0, 0), "op2 must NOT run when the wait defers");
        assert_eq!(vm.cursor, 1);
        assert_eq!(vm.records.len(), 2, "cursor(1) != count(2): no completion");
        assert_eq!(vm.clock, 102, "defer path: clock += acc at loop end");
    }

    #[test]
    fn op5_rewind_loops_without_completing() {
        // 2-record program [wait(5), op5] under freeze-compaction: the wrap
        // re-enters the block from 0 every pass; completion never fires.
        let mut vm = ThingVm::new();
        vm.set_no_compact(true);
        vm.append(rec(3, 5));
        vm.append(rec(5, 0));
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host), "tick 1: wait defers");
        assert!(vm.tick(5, &mut host), "tick 2: op5 wraps, wait defers again");
        assert!(vm.tick(10, &mut host), "tick 3: op5 wraps again");
        assert_eq!(vm.records.len(), 2, "never completed");
        assert_eq!(vm.clock, 15, "one 5-tick wait per tick");
        assert_eq!(vm.cursor, 1);
    }

    #[test]
    fn op5_wrap_replays_block_front_each_pass_without_completing() {
        // Freeze-compaction + [wait(2), op5, callback]: tick 1 runs the
        // wait; every later tick the op5 wraps cursor 0xFFFF -> 0 and the
        // replayed front wait defers again. The program never completes
        // and the callback (behind the op5) is never reached — literal
        // binary behavior. (In normal mode the same wrap spins in-tick:
        // cursor 0 suppresses the front-compaction and re-executes the
        // front record forever when it is the rewind itself — see the op5
        // note in tick.)
        let mut vm = ThingVm::new();
        vm.set_no_compact(true);
        vm.append(rec(3, 2));
        vm.append(rec(5, 0));
        vm.append(rec(8, 9));
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host), "tick 1: front wait defers");
        assert!(vm.tick(2, &mut host), "tick 2: op5 wraps, wait replays, defers");
        assert!(vm.tick(4, &mut host), "tick 3: same");
        assert_eq!(vm.records.len(), 3, "never completed");
        assert_eq!(vm.clock, 6, "one 2-tick wait per pass");
        assert!(host.callbacks.is_empty(), "op8 sits behind the rewind forever");
        assert_eq!(host.loads.len(), 0);
    }

    #[test]
    fn completion_frees_the_program_and_empty_things_do_no_work() {
        let mut vm = ThingVm::new();
        vm.abspos(3, 4, 0); // op6 + wait(-1): tick 1 loads then defers
        vm.append(rec(3, 1)); // literal 1-tick tail
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host), "tick 1: op6 loads, wait(-1) defers");
        assert_eq!(vm.records.len(), 2, "op6 group compacted at the next loop head");
        assert_eq!(host.loads, vec![(0, 3, 4)]);
        assert!(vm.tick(0, &mut host), "tick 2: tail wait runs, cursor lands on count");
        assert!(vm.records.is_empty(), "cursor==count -> records cleared");
        assert_eq!(vm.cursor, 0);
        assert_eq!(vm.clock, 1, "tail wait charged to the virtual clock");
        // dirty is sticky until a renderer clears it, so the gate passes,
        // but with no records the loop dispatches nothing: no work.
        assert!(!vm.tick(2, &mut host));
    }

    #[test]
    fn op10_latch_suppresses_cursor_advance_once() {
        let mut vm = ThingVm::new();
        vm.append(rec(10, 0xAA)); // event with fields (a, b, c) below
        vm.append(rec(2, pack_xy(5, 0))); // proof record
        vm.append(rec(3, 1));
        let mut host = RecHost::new();
        host.event_latch = vec![true, false];
        // tick 1: event latches -> cursor++ suppressed (cursor stays 0),
        // deferred ends the tick.
        assert!(vm.tick(0, &mut host));
        assert_eq!(vm.cursor, 0, "latched tick does not advance the cursor");
        assert_eq!(host.events, vec![(0xAA, 0, 0)]);
        // tick 2: latch cleared at tick start (142c-1435); the event
        // returns false this time, the cursor advances, op10 defers again,
        // and op2 runs on the NEXT tick (compaction at the loop head).
        assert!(vm.tick(0, &mut host));
        assert_eq!(vm.cursor, 1, "unlatched event advances the cursor, then defers");
        assert_eq!(host.events.len(), 2);
        assert_eq!(vm.anchor, (0, 0), "op10 defers the tick before op2 can run");
        assert!(vm.tick(0, &mut host));
        assert_eq!(vm.anchor, (5, 0), "op2 executed after the latched pass");
        assert_eq!(vm.records.len(), 0, "program completed after the deferred tail");
        assert_eq!(vm.cursor, 0);
    }

    #[test]
    fn front_compaction_consumes_from_the_front_in_order() {
        let mut vm = ThingVm::new();
        vm.append(rec(2, pack_xy(1, 0)));
        vm.append(rec(3, 1));
        vm.append(rec(2, pack_xy(1, 0)));
        vm.append(rec(3, 1));
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host), "tick 1: first delta, first wait defers");
        assert_eq!(vm.anchor, (1, 0));
        assert_eq!(vm.records.len(), 3, "mid-tick compaction: cursor(1) != 0 at the second loop head");
        assert_eq!(vm.records[0], rec(3, 1), "consumed prefix drained in order");
        assert!(vm.tick(1, &mut host), "tick 2: second delta, then completion");
        assert_eq!(vm.anchor, (2, 0));
        assert!(vm.records.is_empty(), "trailing wait deferred exactly at count -> freed");
    }

    #[test]
    fn rate_clock_hw_series_matches_expected_quotients() {
        // 187d(t, 3005, 50000) over a synthetic GETTICKCOUNT-style series;
        // expected sequence computed by hand (remainder-carried):
        //   t=0:     rem 0           q 0    out 0
        //   t=16:    rem 48080       q 0    out 0
        //   t=33:    rem 99165       q 1    out 1   (rem 49165)
        //   t=100:   rem 250500      q 5    out 6   (rem 500)
        //   t=1000:  rem 2705000     q 54   out 60  (rem 5000)
        //   t=65536: rem 193935680   q 3878 out 3938 (rem 35680)
        let mut c = RateClock::default();
        let seq = [0i64, 16, 33, 100, 1000, 65536];
        let outs: Vec<i64> = seq.iter().map(|&t| c.step(t, RATE_HW.0, RATE_HW.1)).collect();
        assert_eq!(outs, vec![0, 0, 1, 6, 60, 3938]);
        // 65536 * 3005 / 50000 = 3938.7 -> integer floor 3938 via carried remainder
    }

    #[test]
    fn catchup_rebase_touches_only_eligible_things() {
        let mut a = ThingVm::new(); // eligible: no sync mode, no arm, has records
        a.append(rec(3, 1));
        a.clock = 100;
        let mut b = ThingVm::new(); // ineligible: sync_mode
        b.set_sync_mode(true);
        b.append(rec(3, 1));
        b.clock = 90;
        let mut c = ThingVm::new(); // ineligible: sync-armed
        c.append_at(rec(3, 1), 200);
        c.clock = 80;
        let mut empty = ThingVm::new(); // eligible class but count == 0:
        empty.clock = 50; // lag measured only with count != 0...
        let mut vms = vec![a, b, c, empty];
        catchup_pre_pass(&mut vms, 150);
        assert_eq!(vms[0].clock, 150, "eligible: rebased by max lag (50)");
        assert_eq!(vms[1].clock, 90, "sync_mode excluded from both walks");
        assert_eq!(vms[2].clock, 80, "sync-armed excluded from both walks");
        assert_eq!(vms[3].clock, 100, "no records: lag not measured, but the rebase walk has no count check");
        for vm in vms.iter_mut() {
            vm.clock += 1000; // all ahead of now(150): every lag negative
        }
        let before: Vec<i64> = vms.iter().map(|v| v.clock).collect();
        catchup_pre_pass(&mut vms, 150);
        let after: Vec<i64> = vms.iter().map(|v| v.clock).collect();
        assert_eq!(before, after);
    }

    #[test]
    fn charge_op4_only_pushes_synced_things_running_ahead() {
        let mut synced_ahead = ThingVm::new();
        synced_ahead.set_sync_mode(true);
        synced_ahead.clock = 200;
        let mut synced_behind = ThingVm::new();
        synced_behind.set_sync_mode(true);
        synced_behind.clock = 50;
        let mut plain = ThingVm::new();
        plain.clock = 200;
        let mut vms = vec![synced_ahead, synced_behind, plain];
        charge_op4(&mut vms, 100, 1); // op4_total == 1: boundary, no charge
        assert_eq!(vms[0].clock, 200);
        charge_op4(&mut vms, 100, 7);
        assert_eq!(vms[0].clock, 207, "sync_mode && clock > now: charged");
        assert_eq!(vms[1].clock, 50, "sync_mode but behind: untouched");
        assert_eq!(vms[2].clock, 200, "no sync_mode: untouched");
    }

    #[test]
    fn sound_op4_passes_raw_fields_and_stop_previous_flag() {
        let mut vm = ThingVm::new();
        vm.sound(5, -1, 0, 300, 42, 0, 0); // d=42, e=0 -> stop-previous
        vm.sound(-2, 0, 0, 0, 7, 1, 0); // dwordA=-2, id d=7, no stop
        let mut host = RecHost::new();
        vm.tick(0, &mut host);
        assert_eq!(
            host.sounds,
            vec![
                (42, true, 5, 0x0000_FFFFu32, 300, 0),
                (7, false, 0xFFFF_FFFEu32, 0, 0, 1),
            ]
        );
    }

    #[test]
    fn ops_7_8_and_fatal_reach_the_host() {
        let mut vm = ThingVm::new();
        vm.append(rec(1, 7)); // op1 loads anim 7 for op7's mirror read
        vm.append(rec(7, 0));
        vm.append(rec(8, 3));
        vm.append(rec(9, 0)); // absent op -> fatal
        vm.append(rec(12, 0)); // > 11 -> fatal
        let mut host = RecHost::new();
        assert!(vm.tick(0, &mut host));
        assert_eq!(host.loads, vec![(7, 0, 0)]);
        assert_eq!(host.spawns, vec![(7, 0, 0)], "op7 passes current anim + anchor");
        assert_eq!(host.callbacks, vec![3]);
        assert_eq!(host.fatals, vec![9, 12]);
    }

    #[test]
    fn record_block_grows_in_0x80_steps() {
        let mut vm = ThingVm::new();
        vm.append(rec(3, 1));
        assert_eq!(vm.records.capacity(), RECORD_BLOCK_GROWTH);
        for i in 0..RECORD_BLOCK_GROWTH {
            vm.append(rec(3, i as u32));
        }
        assert_eq!(vm.records.capacity(), 2 * RECORD_BLOCK_GROWTH);
    }

    /// burst_walk paces ONE interpolated step per engine tick: tick 1
    /// runs place (anchor lands on (x0,y0), its trailing wait defers),
    /// ticks 2..N+1 run one abspos each, and the step-N wait defers the
    /// cursor onto count — the completion frees the program at that
    /// tick's completion check. Timescale 0 (the zeroed thing): the
    /// wait(-1) contributes acc 0 but still defers one wall tick per
    /// pass, so the one-step-per-tick shape holds unchanged.
    #[test]
    fn burst_walk_paces_one_step_per_tick_to_completion() {
        let mut vm = ThingVm::new();
        let mut host = RecHost::new();
        // 3-step walk (e.g. hwh_logic::walk::WalkJob::steps output).
        let steps = [(10, 0), (20, 1), (30, 2)];
        vm.burst_walk(7, 0, 0, &steps, 100);
        // place = op1(cel) + op6(pos) + wait; steps = 3 × (op6 + wait).
        assert_eq!(vm.records.len(), 2 + 1 + 3 * 2);
        // Tick 1: placement — op1(cel 7) loads at the anchor (0,0), op6
        // keeps it there (cel 0 -> 7 reload), wait defers.
        assert!(vm.tick(101, &mut host));
        assert_eq!(vm.anchor, (0, 0));
        assert_eq!(vm.anim_id, 7);
        // Tick 2: step 1 (10,0) — op6 reload at the new anchor.
        assert!(vm.tick(102, &mut host));
        assert_eq!(vm.anchor, (10, 0));
        // Tick 3: step 2 (20,1).
        assert!(vm.tick(103, &mut host));
        assert_eq!(vm.anchor, (20, 1));
        // Tick 4: step 3 (30,2); its trailing wait defers the cursor onto
        // count — the completion check frees the program this tick.
        assert!(vm.tick(104, &mut host));
        assert_eq!(vm.anchor, (30, 2));
        assert!(vm.records.is_empty(), "completion freed the program");
        assert_eq!(vm.cursor, 0);
        // The idle thing does no further work.
        assert!(!vm.tick(105, &mut host));
    }

    #[test]
    fn burst_walk_records_carry_op6_abspos_payloads() {
        let mut vm = ThingVm::new();
        vm.burst_walk(3, -47, 22, &[(-39, 22), (348, 17)], 0);
        // place: op1(3), op6((y<<16)|x), wait(-1); two steps: op6, wait ×2.
        assert_eq!(vm.records[0].op, 1);
        assert_eq!(vm.records[0].a, 3);
        assert_eq!(vm.records[1].op, 6);
        assert_eq!(vm.records[1].a, pack_xy(-47, 22));
        assert_eq!(vm.records[3].op, 6);
        assert_eq!(vm.records[3].a, pack_xy(-39, 22));
        assert_eq!(vm.records[5].op, 6);
        assert_eq!(vm.records[5].a, pack_xy(348, 17));
    }

    /// Thing speed (word +0x2b): init 8 (the engine default the corpus
    /// pins indirectly), only writer SetSpeed 1058:088b
    /// (`[thing+0x2b]=arg`, entry 1058:0874; sole script caller
    /// 1138:1d50 SetThingSpeed ← 1040:1634). The walk cadence consumes
    /// it once at queue-post (job+0x2b → :06ef → job+0x2d @0705).
    #[test]
    fn thing_speed_is_thing_data_with_set_speed_as_only_writer() {
        let mut vm = ThingVm::new();
        assert_eq!(vm.speed(), 8, "the zeroed thing carries the init 8");
        vm.set_speed(16);
        assert_eq!(vm.speed(), 16);
        // The field is VM state only — the drain never reads it (the
        // MAIN16-side job does, at arm; hwh-logic walk::WalkJob).
        let mut host = RecHost::new();
        vm.tick(0, &mut host);
        assert_eq!(vm.speed(), 16);
    }
}
