// law: THE SCRIPT EXEC BAND — src2 band 0x1130 (MAIN16.DLL gid 0x1130,
// ord 39): the script object family ST025C fns 3-5, ScriptCmdExec SX0454
// fn07 (+ its run50 compiler EH block — data, cited), ScriptArm SB0360
// fn06, ScriptOptimize SO05A8 fn08 (the atlas's "ExpressionOptimize",
// util/module_utility.cpp 1130:05a8). All functions ported from the src2
// C renders verbatim (P1 roll 3 byte evidence cited per function); same
// field offsets, same arithmetic (the u16 wraps, the jl bit-15 SIGNED
// branch laws, the ax>0 jg law are behavior). The band's far calls — the
// [0x4f0c] APIVTBL cells +0x400/+0x2d4/+0x2bc, the script-object vt
// selector slots (sel 0/3/4/5 — the band 0x1128 Script/ dispatch),
// ExpressionCompile (fn10, EC0703.CPP — band 0x1110), the shared-script
// expression accessors ([[0x4f50]]->[0x6a] + the arm/step item walk), and
// the Z1-class local ctor/stage/dispose cells — are modeled by the
// [`ScriptHost`] trait; the ported functions pin the call ORDER, argument
// literals (ds:0x2944/0x2949/0x294e/0x2956), and the selector numbers.
// The EH state cells ([bp-0x34] ladder 6/0xe in fn08) are compiler
// artifacts of the -Vf frame layout — cited, not modeled (consistent with
// the port's treatment of NON-EH/EH bands elsewhere).
#![allow(dead_code)]

use crate::textlist::Tally;

/// SCRIPT_VT — the script-object class tag 0x798 (ST025C fn04's literal
/// 0x02e0; the same word the trio's DGROUP cells reference; fn05's
/// release re-stamp 0x0332).
pub const SCRIPT_VT: u16 = 0x798;

/// ds:0x2944 — the ScriptStop api string literal (ST025C 0x026d — BYTE
/// LAW round 86: DGROUP 0x2944 carries `50 6c 61 79 00` = "Play" plain
/// ASCII in the file; the site's `push ds; push 0x2944` @0x026d-0x0270
/// is a RAW imm, no fixup touches the string bytes).
pub const STR_2944: u16 = 0x2944;
/// ds:0x2949 — the ScriptArm api string literal (SB0360 fn06 0x0386 —
/// BYTE LAW round 86: DGROUP 0x2949 = `50 6c 61 79 00` = "Play" (the
/// twin literal); the site's raw imm @0x0386-0x0389).
pub const STR_2949: u16 = 0x2949;
/// ds:0x294e — the ScriptCmdExec done-path api string literal (SX0454
/// 0x050a — BYTE LAW round 86: DGROUP 0x294e = `53 69 6c 65 6e 63 65
/// 00` = "Silence"; the site's raw imm @0x050a-0x050d).
pub const STR_294E: u16 = 0x294e;
/// ds:0x2956 — the staged-block literal string stepStage receives each
/// iteration (SO05A8 0x065b — BYTE LAW round 86: DGROUP 0x2956 = `5c
/// 00` = the single BACKSLASH "\\"; the site's raw imm @0x065b-0x065e;
/// 0x2958 = the adjacent empty-string twin the DynArray band cites).
pub const STR_2956: u16 = 0x2956;

/// THE SCRIPT OBJECT (0x1c bytes; FarAlloc(0x1c) in fn04 0x02ac). Fields
/// carry the C's exact offsets. BYTE LAW round 86: the ctor's far call
/// seg7:0x025c (the 0x16-class BASE ctor — args (p, fn04's arg2, 1, 2,
/// −1), 0x029d-0x02d4) writes +2=0, +4=arg2, +6=+8=0x32, **+0x0a=1,
/// +0x0c=2, +0x0e=0xffff, +0x10=1, +0x12 dword=0** — the derived ctor
/// then over-stamps +0=0x798, +2=0, +6=0xf, +8=0xd (0x02d7-0x02f6). The
/// old "written only by the external Help6 slot" claim is void — the
/// [VERIFY] rows retire; the port leaves the base cells unmodeled
/// (nothing in-band reads them; the release re-stamp 0x0332 rides +0).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Script {
    /// +0x00 — the class tag (SCRIPT_VT after ctor/release re-stamp).
    pub vt: u16,
    /// +0x02 — zeroed by ctor (0x02da) and release (0x032c).
    pub f2: u16,
    /// +0x06 — 0xf (ctor 0x02e5).
    pub f6: u16,
    /// +0x08 — 0xd (ctor 0x02ed).
    pub f8: u16,
    /// +0x12 — the handle pair word 1 (BYTE LAW round 86: ZEROED by the
    /// base ctor `mov dword es:[bx+0x12], 0` @seg7:0x02ea; ScriptStop
    /// reads the GLOBAL [0x4f58] object's pair, not this field's writer).
    pub h12: u16,
    /// +0x14 — the handle pair word 2.
    pub h14: u16,
    /// +0x16 — the arm index (WORD; gScriptIdx shadow at arm 0x03bf; the
    /// >= 0 gate on it is the bit-15 SIGNED jl law).
    pub idx16: u16,
    /// +0x1a — the expression cursor (WORD −1 = 0xffff after arm 0x03b6;
    /// ExpressionCompile's out cursor; api_2bc's cursor arg).
    pub cursor1a: u16,
}

impl Script {
    /// the fresh FarAlloc(0x1c) object as fn04's null path produces it
    /// BEFORE the Help6 call (all cells zero; Rust allocation is
    /// infallible — the C's alloc-null return is unrepresentable).
    pub fn fresh() -> Script {
        Script { vt: 0, f2: 0, f6: 0, f8: 0, h12: 0, h14: 0, idx16: 0, cursor1a: 0 }
    }
}

/// A handle into the shared script expression ([[0x4f50]]->[0x6a]; the
/// SB0360 gExpr load 0x0379 / SO05A8 0x05dc) — the band 0x1128 Script/
/// structure the host resolves.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ExprRef(pub u32);

/// A handle into an expression item (SB0360 armItem 0x03dd / SO05A8
/// stepItem 0x062e results).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ItemRef(pub u32);

/// The Z1-class local object ([bp-0x12]; the (0, ss:&local) add-sp,8
/// ctor cell 0x05cc) and its staged buffer ([bp-0x22]). BYTE LAW round
/// 86: the ctor cell's target (lcall fixup @0x05d5) is **seg34:0x0e42 =
/// Concat34** — the local IS a seg34 concat-string object (the shared
/// string primitive the roll band's TUs import); the C declares the
/// local frame slots as 0x10 bytes; the port carries the 16 opaque
/// bytes (the layout question retires).
#[derive(Debug, Clone, PartialEq, Eq)]
#[derive(Default)]
pub struct Local {
    pub body: [u8; 0x10],
}


/// THE SCRIPT MACHINE STATE — the module globals of band 0x1130 (and the
/// shared cells they alias): gScriptStop (byte ds:0x5088), gScriptIdx
/// (word ds:0x508a), the ds:0x10 instance tally ([`Tally`] — the SAME
/// cell the text band's ctors touch), the [0x4f58] global script handle
/// (ScriptStop derefs its +0x12/+0x14 pair), and the [0x4f50]->[0x6a]
/// shared expression.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ScriptEnv {
    /// ds:0x5088 — gScriptStop (0 = run; ScriptArm/SplitStop clear it;
    /// ScriptCmdExec's done path sets 1).
    pub stop: u8,
    /// ds:0x508a — gScriptIdx (ScriptCmdExec's e == 4 decrement target;
    /// ScriptArm's p->[0x16] source).
    pub idx: u16,
    /// ds:0x10 — the shared instance tally.
    pub tally: Tally,
    /// [0x4f58] — the global script object's +0x12/+0x14 handle pair.
    /// None = the C's null dereference (a fault; the port panics with the
    /// cite).
    pub global_script: Option<(u16, u16)>,
    /// [[0x4f50]]->[0x6a] — the shared script expression. None = the C's
    /// null dereference.
    pub expr: Option<ExprRef>,
}

impl Default for ScriptEnv {
    fn default() -> Self {
        ScriptEnv { stop: 0, idx: 0, tally: Tally(0), global_script: None, expr: None }
    }
}

impl ScriptEnv {
    fn expr_or_fault(&self) -> ExprRef {
        // the C derefs [[0x4f50]]->[0x6a] unchecked.
        self.expr
            .expect("null [[0x4f50]]->[0x6a] (the C would fault)")
    }
}

/// The band-external calls of band 0x1130 (the [0x4f0c] APIVTBL cells,
/// the script-object vt selector slots, ExpressionCompile, the shared-
/// expression accessors, the Z1-class local cells). Selector numbers and
/// literal args are the pinned law; the callees' bodies live in their own
/// bands.
pub trait ScriptHost {
    /// the [0x4f0c]+0x400 cell (ST025C 0x026d add sp,0xa; SB0360 0x0386;
    /// SX0454 0x050a): (a2, a3, a4, ds-string).
    fn api_400(&mut self, a2: u16, a3: u16, a4: u16, str_ds: u16);
    /// the [0x4f0c]+0x2d4 cell (SX0454 0x0495; add sp,2).
    fn api_2d4(&mut self, one: u16);
    /// the [0x4f0c]+0x2bc cell (SX0454 0x0522; add sp,0xc): the two ffff
    /// words are LITERALS at 0x0528/0x052b (the (0xffff,0xffff) cursor
    /// pair), the last arg is p->[0x1a].
    fn api_2bc(&mut self, one: u16, two: u16, zero: u16, ffff1: u16, ffff2: u16, cursor: u16);
    /// the script-object Help6 slot (ST025C 0x02c0; add sp,0xc — pushes
    /// −1, 2, 1, key, p-hi, p-lo).
    fn vt_help6(&mut self, p: &mut Script, key: u16, one: u16, two: u16, minus1: i16);
    /// the script-object free slot (ST025C 0x0337; the (p, 0) lcall).
    fn vt_free2(&mut self, p: &Script, zero: u16);
    /// selector 0 with (3, 0) — SB0360's armHelp4 (0x03a4; add sp,8).
    fn vt_sel0_3_0(&mut self, p: &Script);
    /// selector 4 put: armPut(p, 4, 0xc7, s) (SB0360 0x0400; add sp,0xc).
    fn vt_put4(&mut self, p: &Script, tag: u16, s: u16);
    /// selector 4 with a word arg (SB0360 armSet 0x0423 add sp,8; SX0454
    /// cmdHelp4 0x04d7 add sp,8 — returns the ax the C decrements).
    fn vt_set4(&mut self, p: &mut Script, arg: u16) -> u16;
    /// selector 3 with a word value (SX0454 cmdSet3 0x055d; add sp,8).
    fn vt_set3(&mut self, p: &Script, v: u16);
    /// selector 5 with (1) — SX0454 cmdSet5 (0x0541; add sp,8 → ax).
    fn vt_get5(&mut self, p: &Script, one: u16) -> u16;
    /// selector 5 finish with the (5, &local) pair — SO05A8 stepFinish(p,
    /// 5, &local) (0x0699; add sp,0xa — the word slot `5` carried).
    fn vt_finish5(&mut self, p: &Script, mode: u16, local: &Local);
    /// ExpressionCompile (fn10, src2/app/EC0703.CPP — band 0x1110
    /// external; SX0454 0x04b1; add sp,0xc = three far-param slots: p,
    /// p+0x1a (the out cursor — the port passes the +0x1a offset), the c
    /// pair) → the al doneFlag.
    fn expression_compile(&mut self, p: &Script, cursor_off: u16, c: u16) -> u8;
    /// armCount (SB0360 0x03c9; add sp,4) — the expression's item count.
    fn arm_count(&mut self, expr: &ExprRef) -> u16;
    /// armItem (SB0360 0x03dd; add sp,6).
    fn arm_item(&mut self, expr: &ExprRef, i: u16) -> ItemRef;
    /// armSym (SB0360 0x03f2; add sp,4) — the item's symbol word.
    fn arm_sym(&mut self, item: &ItemRef) -> u16;
    /// stepCount (SO05A8 0x05ff; add sp,6) — the arm idx's sub-list.
    fn step_count(&mut self, expr: &ExprRef, idx: u16) -> ExprRef;
    /// stepListLen (SO05A8 0x061a; add sp,4).
    fn step_list_len(&mut self, n: &ExprRef) -> u16;
    /// stepItem (SO05A8 0x062e; add sp,6).
    fn step_item(&mut self, n: &ExprRef, i: u16) -> ItemRef;
    /// the Z1-class local ctor cell (0, &local) (SO05A8 0x05cc; add sp,8).
    fn step_ctor(&mut self, local: &mut Local);
    /// stepUse (item, &local) (SO05A8 0x0643/0x0672; add sp,8 — the
    /// DOUBLE use per iteration is pinned).
    fn step_use(&mut self, item: &ItemRef, local: &mut Local);
    /// the staged triple (ss:&buf, ds:0x2956, ss:&local) (SO05A8 0x065b;
    /// add sp,8 — the twin-lcall staged-block family, p1-roll2's PL0FF3
    /// FLAG-b class).
    fn step_stage(&mut self, buf: &mut Local, str_2956: u16, local: &Local);
    /// stepDispose2 (2, &x) (SO05A8 0x0685/0x06ae; add sp,6).
    fn step_dispose2(&mut self, two: u16, x: &mut Local);
}

/// `ScriptStop` (src2/app/ST025C.CPP 0x1130:0x025c fn03, 56 B; decomp
/// FUN_1130_025c): CHK(0); the [0x4f0c]+0x400 dispatch — script =
/// [0x4f58]; push script->[0x14], script->[0x12], 3, ds:0x2944 (the push
/// order is right-to-left: a2 = the +0x12 word, a3 = the +0x14 word);
/// add sp,0xa; byte [0x5088] = 0.
pub fn script_stop(env: &mut ScriptEnv, host: &mut dyn ScriptHost) {
    let (h12, h14) = env
        .global_script
        .expect("null [0x4f58] script handle (the C would fault)"); // 0x026d
    host.api_400(h12, h14, 3, STR_2944);
    env.stop = 0; // 0x028b
}

/// `ScriptGetOrCreate` (src2/app/ST025C.CPP 0x1130:0x0294 fn04, 115 B):
/// CHK(0); if !p: p = FarAlloc(0x1c) (null → return 0 — unrepresentable,
/// see [`Script::fresh`]); Help6(p, key, 1, 2, −1); tag cells +2 = 0 /
/// +0 = 0x798; +6 = 0xf; +8 = 0xd; tally += 1; return p.
pub fn script_get_or_create(
    p: Option<Script>,
    key: u16,
    env: &mut ScriptEnv,
    host: &mut dyn ScriptHost,
) -> Script {
    let mut p = p.unwrap_or_else(Script::fresh); // 0x02ac
    host.vt_help6(&mut p, key, 1, 2, -1); // 0x02c0 add sp,0xc
    p.f2 = 0; // 0x02da
    p.vt = SCRIPT_VT; // 0x02e0
    p.f6 = 0xf; // 0x02e5
    p.f8 = 0xd; // 0x02ed
    env.tally.0 += 1; // 0x02f7
    p
}

/// `ScriptRelease` (src2/app/ST025C.CPP 0x1130:0x0307 fn05, 89 B): CHK(0);
/// si = flag; tally −= 1 (0x031c — BEFORE the null check, like
/// PropFree); if p: tag cells +2 = 0 / +0 = 0x798 (the release re-stamp,
/// 0x0329-0x0336); Free2(p, 0); flag & 1 → free(p). The flag&1 law is
/// modeled by drop/forget (forget = the C leaves the caller's handle
/// live).
pub fn script_release(p: Option<Script>, flag: u16, env: &mut ScriptEnv, host: &mut dyn ScriptHost) {
    env.tally.0 -= 1; // 0x031c
    let mut p = match p {
        Some(p) => p,
        None => return, // 0x0322 jz
    };
    p.f2 = 0; // 0x032c
    p.vt = SCRIPT_VT; // 0x0332
    host.vt_free2(&p, 0); // 0x0337 add sp,6
    if flag & 1 != 0 {
        // 0x034d free(p) — the port's Script is a value; the free is a
        // no-op, the arm documents the C's ownership split.
        let _ = p;
    }
}

/// `ScriptCmdExec` (src2/app/SX0454.CPP 0x1130:0x0454 fn07, 290 B; its
/// EH-table slot = run50 [0x0576,0x05a8), the trio-head compiler block —
/// data, cited): doneFlag = 0; e == 0x63 → tail; type != 1 && type != 2
/// → tail; e == 3 && [0x5088] == 0 → doneFlag = 1; APIVTBL+0x2d4(1);
/// ScriptStop; e == 5 → doneFlag = ExpressionCompile(p, p+0x1a, c);
/// e == 4 → ax = sel4(p, 4, 1); ax−−; [0x508a] = ax; ScriptOptimize(p,
/// [0x508a]); if doneFlag: [0x5088] = 1; +0x400(c, c, 3, ds:0x294e);
/// +0x2bc(1, 1, 0, ffff, ffff, p->[0x1a]); then ax = sel5(p, 5, 1);
/// sel3(p, 3, ax > 0 ? 1 : 0) — the ax>0 test is the SIGNED jg law.
/// (The C's `type` arg is the port's `kind`.)
pub fn script_cmd_exec(
    p: &mut Script,
    c: u16,
    e: u16,
    kind: u16,
    env: &mut ScriptEnv,
    host: &mut dyn ScriptHost,
) {
    let mut done_flag: u8 = 0; // 0x046e [bp-3]
    if e == 0x63 {
        return; // 0x0472 → 0x056d tail
    }
    if kind != 1 && kind != 2 {
        return; // 0x0479-0x0481 → tail
    }
    if e == 3 && env.stop == 0 {
        done_flag = 1; // 0x0485-0x0494
    }
    host.api_2d4(1); // 0x0495
    script_stop(env, host); // 0x04a3 push-cs call
    if e == 5 {
        // 0x04b1 add sp,0xc — doneFlag = al
        done_flag = host.expression_compile(p, 0x1a, c);
    }
    if e == 4 {
        // 0x04d7-0x04e6
        let mut ax = host.vt_set4(p, 1); // sel 4, arg 1
        ax = ax.wrapping_sub(1); // 0x04e9 ax--
        env.idx = ax; // 0x04ea [0x508a] = ax
        script_optimize(p, env.idx, env, host); // 0x04ed add sp,6
    }
    if done_flag != 0 {
        // 0x04ff
        env.stop = 1; // 0x0505
        host.api_400(c, c, 3, STR_294E); // 0x050a add sp,0xa
        host.api_2bc(1, 1, 0, 0xffff, 0xffff, p.cursor1a); // 0x0522 add sp,0xc
    }
    let ax = host.vt_get5(p, 1); // 0x0541 sel 5, arg 1
    let v = if (ax as i16) > 0 { 1 } else { 0 }; // 0x0553-0x055d jg
    host.vt_set3(p, v); // 0x055d add sp,8
}

/// `ScriptArm` (src2/app/SB0360.CPP 0x1130:0x0360 fn06, 244 B; NOT in the
/// decomp — byte-walked): [0x5088] = 0; gExpr = [[0x4f50]]->[0x6a];
/// +0x400(0, 0, 3, ds:0x2949); sel0(p, 3, 0) (the armHelp4 cell);
/// p->[0x1a] = −1 (0xffff); p->[0x16] = [0x508a]; n = armCount(gExpr);
/// loop si < n: item = armItem(gExpr, si); armPut(p, 4, 0xc7,
/// armSym(item)); then armSet(p, 4, p->[0x16] + 1) — the WORD wrap; and
/// ScriptOptimize(p, p->[0x16]) — reads the cell FRESH after the sel-4
/// call (the callee may advance it); return 1.
pub fn script_arm(p: &mut Script, env: &mut ScriptEnv, host: &mut dyn ScriptHost) -> u16 {
    env.stop = 0; // 0x0374
    let gexpr = env.expr_or_fault(); // 0x0379 the dword load
    host.api_400(0, 0, 3, STR_2949); // 0x0386 add sp,0xa
    host.vt_sel0_3_0(p); // 0x03a4 add sp,8
    p.cursor1a = 0xffff; // 0x03b6 (WORD −1)
    p.idx16 = env.idx; // 0x03bf [0x508a]
    let n = host.arm_count(&gexpr); // 0x03c9 add sp,4
    let mut si: u16 = 0; // 0x03d9
    while si < n {
        // 0x03db-0x0418
        let item = host.arm_item(&gexpr, si); // 0x03dd add sp,6
        let s = host.arm_sym(&item); // 0x03f2 add sp,4
        host.vt_put4(p, 0xc7, s); // 0x0400 add sp,0xc
        si += 1;
    }
    let n2 = p.idx16.wrapping_add(1); // 0x041a-0x0422
    host.vt_set4(p, n2); // 0x0423 add sp,8
    script_optimize(p, p.idx16, env, host); // 0x0433 push-cs near 0x5a8
    1 // 0x0448 mov ax,1
}

/// `ScriptOptimize` / `ExpressionOptimize` (src2/app/SO05A8.CPP
/// 0x1130:0x05a8 fn08, 293 B; EH band −Vf: the [bp-0x34] state ladder
/// 6/0xe — compiler artifact, cited not modeled): ctor(local); gExpr =
/// [[0x4f50]]->[0x6a]; p->[0x16] = idx; if p->[0x16] >= 0 (the bit-15
/// SIGNED jl — a WORD is ≥ 0 unsigned iff its top bit is clear): n =
/// stepCount(gExpr, p->[0x16]); cnt = stepListLen(n); loop si < cnt:
/// item = stepItem(n, si); stepUse(item, &local); stepStage(&buf,
/// ds:0x2956, &local); stepUse(item, &local) (the SECOND use);
/// stepDispose2(2, &buf); end: stepFinish(p, 5, &local); then
/// stepDispose2(2, &local) UNCONDITIONALLY (0x06ae — outside the gate).
pub fn script_optimize(p: &mut Script, idx: u16, env: &mut ScriptEnv, host: &mut dyn ScriptHost) {
    let mut local = Local::default(); // [bp-0x12]
    host.step_ctor(&mut local); // 0x05cc add sp,8
    let gexpr = env.expr_or_fault(); // 0x05dc
    p.idx16 = idx; // 0x05e9
    if (p.idx16 as i16) >= 0 {
        // 0x05f3 jl — the bit-15 signed law
        let n = host.step_count(&gexpr, p.idx16); // 0x05ff add sp,6
        let cnt = host.step_list_len(&n); // 0x061a add sp,4
        let mut buf = Local::default(); // [bp-0x22]
        let mut si: u16 = 0;
        while si < cnt {
            // 0x062c-0x0697
            let item = host.step_item(&n, si); // 0x062e add sp,6
            host.step_use(&item, &mut local); // 0x0643 add sp,8
            host.step_stage(&mut buf, STR_2956, &local); // 0x065b add sp,8
            host.step_use(&item, &mut local); // 0x0672 the SECOND use
            host.step_dispose2(2, &mut buf); // 0x0685 add sp,6
            si += 1;
        }
        host.vt_finish5(p, 5, &local); // 0x0699 add sp,0xa
    }
    host.step_dispose2(2, &mut local); // 0x06ae — unconditional
}
