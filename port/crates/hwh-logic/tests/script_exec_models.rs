//! Script-exec band gates (src2 wave 3, MAIN16 gid 0x1130): the recording
//! `ScriptHost` mock pins the band's call ORDER + literal args — the 0x798
//! ctor/release stamps, the arm ladder's `api_400(ds:0x2949)` banner, the
//! `gExpr = [[0x4f50]]->[0x6a]` handle threading, `put4(0xc7, sym)` +
//! `set4(cursor)` with the 0xffff WORD wrap, the step ladder's double
//! `step_use`, `finish5(5)`, the unconditional final dispose, cmd_exec's
//! E4 gScriptIdx decrement + bit-15 SIGNED `jg`, the DONE arm's extern
//! order, E5's doneFlag routing.
//! law: script_exec.rs (ST025C fn03-05, SX0454 fn07, SB0360 fn06,
//! SO05A8 fn08 — band 0x1130; P1 roll 3 byte evidence cited per function
//! in the module headers).

use std::collections::VecDeque;

use hwh_logic::script_exec::{
    script_arm, script_cmd_exec, script_get_or_create, script_optimize, script_release,
    script_stop, ExprRef, ItemRef, Local, Script, ScriptEnv, ScriptHost, SCRIPT_VT,
};

// ---------------------------------------------------------------------------
// The recording mock of ScriptHost (the tests/core.rs MockCore convention):
// every method pushes one canonical `name(args)` record, then hands out its
// own scripted FIFO value, falling back to the type default.
// ---------------------------------------------------------------------------

fn next<T: Default>(q: &mut VecDeque<T>) -> T {
    q.pop_front().unwrap_or_default()
}

/// u16 args render 4 hexes (the C's WORD args), the far/word ret cells 8.
fn w(v: u16) -> String {
    format!("{v:#06x}")
}

#[derive(Default)]
pub struct MockScriptHost {
    /// The ordered call log — one `name(args)` entry per extern.
    pub calls: Vec<String>,
    pub ret_vt_set4: VecDeque<u16>,
    pub ret_vt_get5: VecDeque<u16>,
    pub ret_expression_compile: VecDeque<u8>,
    pub ret_arm_count: VecDeque<u16>,
    pub ret_arm_item: VecDeque<u32>,
    pub ret_arm_sym: VecDeque<u16>,
    pub ret_step_count: VecDeque<u32>,
    pub ret_step_list_len: VecDeque<u16>,
    pub ret_step_item: VecDeque<u32>,
}

impl MockScriptHost {
    /// The ordered extern NAMES (args stripped) — the sequence laws.
    pub fn names(&self) -> Vec<&str> {
        self.calls.iter().map(|c| c.split('(').next().unwrap()).collect()
    }
    pub fn hits(&self, name: &str) -> Vec<&str> {
        let head = format!("{name}(");
        self.calls
            .iter()
            .map(String::as_str)
            .filter(|c| c.starts_with(&head))
            .collect()
    }
    pub fn hit(&self, name: &str, n: usize) -> &str {
        self.hits(name)[n]
    }
    fn push(&mut self, s: &str) {
        self.calls.push(s.to_string());
    }
}

impl ScriptHost for MockScriptHost {
    fn api_400(&mut self, a2: u16, a3: u16, a4: u16, str_ds: u16) {
        self.push(&format!(
            "api_400({}, {}, {}, {})",
            w(a2),
            w(a3),
            w(a4),
            w(str_ds)
        ));
    }
    fn api_2d4(&mut self, one: u16) {
        self.push(&format!("api_2d4({})", w(one)));
    }
    fn api_2bc(&mut self, one: u16, two: u16, zero: u16, ffff1: u16, ffff2: u16, cursor: u16) {
        self.push(&format!(
            "api_2bc({}, {}, {}, {}, {}, {})",
            w(one),
            w(two),
            w(zero),
            w(ffff1),
            w(ffff2),
            w(cursor)
        ));
    }
    fn vt_help6(&mut self, _p: &mut Script, key: u16, one: u16, two: u16, minus1: i16) {
        self.push(&format!(
            "vt_help6(&p, {}, {}, {}, {})",
            w(key),
            w(one),
            w(two),
            minus1
        ));
    }
    fn vt_free2(&mut self, _p: &Script, zero: u16) {
        self.push(&format!("vt_free2(&p, {})", w(zero)));
    }
    fn vt_sel0_3_0(&mut self, _p: &Script) {
        self.push("vt_sel0_3_0(&p)");
    }
    fn vt_put4(&mut self, _p: &Script, tag: u16, s: u16) {
        self.push(&format!("vt_put4(&p, {}, {})", w(tag), w(s)));
    }
    fn vt_set4(&mut self, _p: &mut Script, arg: u16) -> u16 {
        self.push(&format!("vt_set4(&p, {})", w(arg)));
        next(&mut self.ret_vt_set4)
    }
    fn vt_set3(&mut self, _p: &Script, v: u16) {
        self.push(&format!("vt_set3(&p, {})", w(v)));
    }
    fn vt_get5(&mut self, _p: &Script, one: u16) -> u16 {
        self.push(&format!("vt_get5(&p, {})", w(one)));
        next(&mut self.ret_vt_get5)
    }
    fn vt_finish5(&mut self, _p: &Script, mode: u16, _local: &Local) {
        self.push(&format!("vt_finish5(&p, {}, &local)", w(mode)));
    }
    fn expression_compile(&mut self, _p: &Script, cursor_off: u16, c: u16) -> u8 {
        self.push(&format!("expression_compile(&p, {}, {})", w(cursor_off), w(c)));
        next(&mut self.ret_expression_compile)
    }
    fn arm_count(&mut self, expr: &ExprRef) -> u16 {
        self.push(&format!("arm_count(&{:x})", expr.0));
        next(&mut self.ret_arm_count)
    }
    fn arm_item(&mut self, expr: &ExprRef, i: u16) -> ItemRef {
        self.push(&format!("arm_item(&{:x}, {})", expr.0, w(i)));
        ItemRef(next(&mut self.ret_arm_item))
    }
    fn arm_sym(&mut self, item: &ItemRef) -> u16 {
        self.push(&format!("arm_sym(&{:x})", item.0));
        next(&mut self.ret_arm_sym)
    }
    fn step_count(&mut self, expr: &ExprRef, idx: u16) -> ExprRef {
        self.push(&format!("step_count(&{:x}, {})", expr.0, w(idx)));
        ExprRef(next(&mut self.ret_step_count))
    }
    fn step_list_len(&mut self, n: &ExprRef) -> u16 {
        self.push(&format!("step_list_len(&{:x})", n.0));
        next(&mut self.ret_step_list_len)
    }
    fn step_item(&mut self, n: &ExprRef, i: u16) -> ItemRef {
        self.push(&format!("step_item(&{:x}, {})", n.0, w(i)));
        ItemRef(next(&mut self.ret_step_item))
    }
    fn step_ctor(&mut self, _local: &mut Local) {
        self.push("step_ctor(&local)");
    }
    fn step_use(&mut self, item: &ItemRef, _local: &mut Local) {
        self.push(&format!("step_use(&{:x}, &local)", item.0));
    }
    fn step_stage(&mut self, _buf: &mut Local, str_2956: u16, _local: &Local) {
        self.push(&format!("step_stage(&buf, {}, &local)", w(str_2956)));
    }
    fn step_dispose2(&mut self, two: u16, _x: &mut Local) {
        self.push(&format!("step_dispose2({}, &x)", w(two)));
    }
}

fn env_with_expr(e: u32) -> (ScriptEnv, ExprRef) {
    let gexpr = ExprRef(e);
    let env = ScriptEnv { expr: Some(gexpr), ..ScriptEnv::default() };
    (env, gexpr)
}

// ---------------------------------------------------------------------------
// Gates
// ---------------------------------------------------------------------------

/// ST025C 0x1130:0x025c fn03 (56 B): the [0x4f0c]+0x400 dispatch reads the
/// GLOBAL [0x4f58] object's +0x12/+0x14 pair (a2 = +0x12, a3 = +0x14 — the
/// right-to-left push law), the banner string is ds:0x2944, and byte
/// ds:0x5088 clears AFTER the call (0x028b).
#[test]
fn script_stop_dispatches_api400_then_clears_stop() {
    let mut env = ScriptEnv { global_script: Some((0x0111, 0x0222)), stop: 1, ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    script_stop(&mut env, &mut h);
    assert_eq!(
        h.calls,
        vec!["api_400(0x0111, 0x0222, 0x0003, 0x2944)".to_string()],
        "the [0x4f0c]+0x400 dispatch: (script->[0x12], script->[0x14], 3, ds:0x2944) (ST025C 0x026d)"
    );
    assert_eq!(env.stop, 0, "byte [0x5088] = 0 AFTER the dispatch (ST025C 0x028b)");
}

/// ST025C 0x1130:0x0294 fn04 (115 B): Help6(p, key, 1, 2, −1) fires BEFORE
/// the stamp cells (0x02c0 vs 0x02da..0x02ed); the ctor stamps f2=0,
/// vt=0x798 (0x02e0), f6=0xf (0x02e5), f8=0xd (0x02ed); the ds:0x10 tally
/// += 1 LAST (0x02f7).
#[test]
fn script_get_or_create_help6_then_stamps_then_tally() {
    let mut env = ScriptEnv { tally: hwh_logic::textlist::Tally(3), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    let p = script_get_or_create(None, 0xabcd, &mut env, &mut h);
    assert_eq!(
        h.calls,
        vec!["vt_help6(&p, 0xabcd, 0x0001, 0x0002, -1)".to_string()],
        "Help6(p, key, 1, 2, −1) is the ctor's ONLY extern, before the stamps (ST025C 0x02c0)"
    );
    assert_eq!(p.vt, SCRIPT_VT, "the 0x798 class tag (ST025C 0x02e0)");
    assert_eq!((p.f2, p.f6, p.f8), (0, 0xf, 0xd), "the ctor cell words (0x02da/0x02e5/0x02ed)");
    assert_eq!(env.tally.0, 4, "ds:0x10 += 1 on the ctor path (ST025C 0x02f7)");
}

/// ST025C 0x1130:0x0307 fn05 (89 B): tally −= 1 at 0x031c — BEFORE the null
/// check (0x0322 jz), like PropFree; the non-null path re-stamps +0x02 = 0 /
/// +0x00 = 0x798 (0x032c/0x0332), calls Free2(p, 0) (0x0337), and the
/// flag&1 arm documents the C's free (the port's value drop).
#[test]
fn script_release_decrements_tally_before_null_check() {
    // The NULL path: the decrement still lands, nothing else fires.
    let mut env = ScriptEnv { tally: hwh_logic::textlist::Tally(5), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    script_release(None, 1, &mut env, &mut h);
    assert_eq!(env.tally.0, 4, "0x031c decrement BEFORE the 0x0322 jz");
    assert!(h.calls.is_empty(), "the null arm releases nothing (ST025C 0x0322)");

    // The NON-null path: re-stamp, Free2(p, 0).
    let mut env = ScriptEnv { tally: hwh_logic::textlist::Tally(5), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    script_release(Some(Script::fresh()), 0, &mut env, &mut h);
    assert_eq!(h.names(), vec!["vt_free2"], "the release ladder's one extern (ST025C 0x0337)");
    assert_eq!(h.hit("vt_free2", 0), "vt_free2(&p, 0x0000)", "Free2(p, 0) — literal 0");
    assert_eq!(env.tally.0, 4, "one decrement per release");
}

/// SX0454 0x1130:0x0454 fn07 (290 B) tail arms: e == 0x63 → the 0x056d tail
/// with NO externs; kind != 1 && kind != 2 → the same tail (0x0479-0x0481).
#[test]
fn script_cmd_exec_tail_arms_fire_no_externs() {
    let mut env = ScriptEnv::default();
    let mut h = MockScriptHost::default();
    let mut p = Script::fresh();
    script_cmd_exec(&mut p, 0x30, 0x63, 1, &mut env, &mut h);
    assert!(h.calls.is_empty(), "e == 0x63 returns at the tail (SX0454 0x0472)");

    let mut h = MockScriptHost::default();
    script_cmd_exec(&mut p, 0x30, 1, 5, &mut env, &mut h);
    assert!(h.calls.is_empty(), "kind ∉ {{1,2}} returns at the tail (SX0454 0x0479-0x0481)");
}

/// SX0454 fn07 the e == 3 arm + the unconditional externs + the DONE arm's
/// order: e == 3 && [0x5088] == 0 → doneFlag = 1 (0x0485-0x0494);
/// api_2d4(1) at 0x0495; ScriptStop at 0x04a3; the DONE block sets
/// [0x5088] = 1 (0x0505), api_400(c, c, 3, ds:0x294e) (0x050a),
/// api_2bc(1, 1, 0, 0xffff, 0xffff, p->[0x1a]) (0x0522 — the two ffff words
/// are LITERALS); then sel5 → the SIGNED jg (0x0553) → sel3(ax > 0 ? 1 : 0).
#[test]
fn script_cmd_exec_done_arm_extern_order() {
    // stop = 0 → the e==3 arm arms doneFlag
    let mut env = ScriptEnv { global_script: Some((0, 0)), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    let mut p = Script::fresh();
    p.cursor1a = 0x1234;
    script_cmd_exec(&mut p, 0x30, 3, 1, &mut env, &mut h);
    assert_eq!(
        h.names(),
        vec!["api_2d4", "api_400", "api_400", "api_2bc", "vt_get5", "vt_set3"],
        "the e==3 arm's extern ORDER (SX0454 0x0495..0x055d)"
    );
    assert_eq!(h.hit("api_2d4", 0), "api_2d4(0x0001)", "+0x2d4(1) (SX0454 0x0495)");
    assert_eq!(
        h.hit("api_400", 0),
        "api_400(0x0000, 0x0000, 0x0003, 0x2944)",
        "ScriptStop's banner rides inside cmd_exec (ST025C 0x026d)"
    );
    assert_eq!(
        h.hit("api_400", 1),
        "api_400(0x0030, 0x0030, 0x0003, 0x294e)",
        "the DONE arm's banner (c, c, 3, ds:0x294e) (SX0454 0x050a)"
    );
    assert_eq!(
        h.hit("api_2bc", 0),
        "api_2bc(0x0001, 0x0001, 0x0000, 0xffff, 0xffff, 0x1234)",
        "+0x2bc(1, 1, 0, ffff, ffff, p->[0x1a]) — literals (SX0454 0x0522/0x0528/0x052b)"
    );
    assert_eq!(h.hit("vt_get5", 0), "vt_get5(&p, 0x0001)", "sel 5 with (1) (SX0454 0x0541)");
    assert_eq!(h.hit("vt_set3", 0), "vt_set3(&p, 0x0000)", "ret 0 → jg false → sel3(p, 3, 0)");
    assert_eq!(env.stop, 1, "[0x5088] = 1 in the DONE arm (SX0454 0x0505)");
}

/// SX0454 fn07 the SIGNED jg law (0x0553-0x055d): the sel-5 ax is tested
/// SIGNED (ax > 0), so 0x8000 (top bit set) → sel3(p, 3, 0) and 1 → 1.
#[test]
fn script_cmd_exec_sel3_signed_jg_polarity() {
    let mut env = ScriptEnv { global_script: Some((0, 0)), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    h.ret_vt_get5.push_back(0x8000);
    let mut p = Script::fresh();
    script_cmd_exec(&mut p, 1, 1, 2, &mut env, &mut h);
    assert_eq!(h.hit("vt_set3", 0), "vt_set3(&p, 0x0000)", "0x8000 as i16 = −32768 ≤ 0 → 0 (the jg)");

    let mut h = MockScriptHost::default();
    h.ret_vt_get5.push_back(1);
    script_cmd_exec(&mut p, 1, 1, 2, &mut env, &mut h);
    assert_eq!(h.hit("vt_set3", 0), "vt_set3(&p, 0x0001)", "ax 1 > 0 → 1");
}

/// SX0454 fn07 the e == 4 arm (0x04d7-0x04ed): ax = sel4(p, 4, 1); ax−−;
/// [0x508a] = ax; ScriptOptimize(p, [0x508a]) — the optimizer runs with the
/// DECREMENTED cell, and the sel-4 record precedes it.
#[test]
fn script_cmd_exec_e4_decrements_gscriptidx_then_optimizes() {
    let (mut env, gexpr) = env_with_expr(7);
    env.global_script = Some((0, 0));
    let mut h = MockScriptHost::default();
    h.ret_vt_set4.push_back(3); // sel-4 ax
    h.ret_step_count.push_back(gexpr.0); // the optimizer's stepCount ret
    let mut p = Script::fresh();
    script_cmd_exec(&mut p, 1, 4, 1, &mut env, &mut h);
    assert_eq!(env.idx, 2, "[0x508a] = ax − 1 (SX0454 0x04e9-0x04ea)");
    assert_eq!(p.idx16, 2, "the optimizer stores the decremented cell into p->[0x16] (SO05A8 0x05e9)");
    assert_eq!(h.hit("vt_set4", 0), "vt_set4(&p, 0x0001)", "sel 4 with (1) (SX0454 0x04d7)");
    let names = h.names();
    let set4 = names.iter().position(|n| *n == "vt_set4").unwrap();
    let step_count = names.iter().position(|n| *n == "step_count").unwrap();
    assert!(
        set4 < step_count,
        "sel-4 precedes the optimizer's stepCount (SX0454 0x04d7 vs SO05A8 0x05ff)"
    );
    assert_eq!(h.hit("step_count", 0), format!("step_count(&{:x}, 0x0002)", gexpr.0),
        "the gExpr handle threads through [[0x4f50]]->[0x6a] into the optimizer (SB0360 0x0379 law)");
}

/// SX0454 fn07 the e == 5 arm (0x04b1): doneFlag = ExpressionCompile(p,
/// p+0x1a, c) — the out-cursor OFFSET 0x1a is the pinned arg; ret 0 keeps
/// the DONE block off (no ds:0x294e banner, [0x5088] untouched).
#[test]
fn script_cmd_exec_e5_doneflag_routes_expression_compile() {
    let mut env = ScriptEnv { global_script: Some((0, 0)), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    h.ret_expression_compile.push_back(0);
    let mut p = Script::fresh();
    script_cmd_exec(&mut p, 0x40, 5, 1, &mut env, &mut h);
    assert_eq!(
        h.hit("expression_compile", 0),
        "expression_compile(&p, 0x001a, 0x0040)",
        "ExpressionCompile(p, p+0x1a, c) (SX0454 0x04b1, add sp,0xc)"
    );
    assert_eq!(env.stop, 0, "doneFlag == 0 → no DONE arm (SX0454 0x04ff jne)");
    assert!(!h.names().contains(&"api_400") || h.hits("api_400").len() == 1,
        "only ScriptStop's banner fired — the ds:0x294e pair is skipped");
}

/// SB0360 0x1130:0x0360 fn06 (244 B; NOT in the decomp — byte-walked): the
/// arm ladder's full ORDER — [0x5088] = 0 (0x0374); gExpr = [[0x4f50]] ->
/// [0x6a] (0x0379); api_400(0, 0, 3, ds:0x2949) (0x0386); sel0(p, 3, 0)
/// (0x03a4); p->[0x1a] = 0xffff (0x03b6); p->[0x16] = [0x508a] (0x03bf);
/// armCount(gExpr) (0x03c9); per item armItem/armSym/put4(p, 4, 0xc7, sym)
/// (0x03dd/0x03f2/0x0400); set4(p, 4, p->[0x16] + 1) (0x0423); then
/// ScriptOptimize(p, p->[0x16]) (0x0433); return 1.
#[test]
fn script_arm_ladder_order_and_gexpr_threading() {
    let (mut env, gexpr) = env_with_expr(0x5150);
    env.idx = 5;
    let mut h = MockScriptHost::default();
    h.ret_arm_count.push_back(2);
    h.ret_arm_item.push_back(0xa1);
    h.ret_arm_sym.push_back(0x11);
    h.ret_arm_item.push_back(0xa2);
    h.ret_arm_sym.push_back(0x22);
    h.ret_step_count.push_back(gexpr.0);
    h.ret_step_list_len.push_back(1);
    h.ret_step_item.push_back(0x77);
    let mut p = Script::fresh();
    let r = script_arm(&mut p, &mut env, &mut h);
    assert_eq!(r, 1, "mov ax,1 (SB0360 0x0448)");
    assert_eq!(env.stop, 0, "[0x5088] = 0 (SB0360 0x0374)");
    assert_eq!(p.cursor1a, 0xffff, "p->[0x1a] = −1 as a WORD (SB0360 0x03b6)");
    assert_eq!(p.idx16, 5, "p->[0x16] = [0x508a] (SB0360 0x03bf)");
    assert_eq!(
        h.names(),
        vec![
            "api_400", "vt_sel0_3_0", "arm_count", "arm_item", "arm_sym", "vt_put4", "arm_item",
            "arm_sym", "vt_put4", "vt_set4", "step_ctor", "step_count", "step_list_len",
            "step_item", "step_use", "step_stage", "step_use", "step_dispose2", "vt_finish5",
            "step_dispose2",
        ],
        "the arm ladder + the nested optimizer walk (SB0360 0x0386..0x0433, SO05A8 0x05cc..0x06ae)"
    );
    assert_eq!(h.hit("api_400", 0), "api_400(0x0000, 0x0000, 0x0003, 0x2949)",
        "the arm banner (0, 0, 3, ds:0x2949) (SB0360 0x0386)");
    assert_eq!(h.hit("arm_count", 0), format!("arm_count(&{:x})", gexpr.0),
        "armCount reads THE SHARED EXPRESSION handle (SB0360 0x03c9)");
    assert_eq!(h.hit("vt_put4", 0), "vt_put4(&p, 0x00c7, 0x0011)",
        "armPut(p, 4, 0xc7, armSym(item)) — the 0xc7 tag literal (SB0360 0x0400)");
    assert_eq!(h.hit("vt_put4", 1), "vt_put4(&p, 0x00c7, 0x0022)", "the second item's symbol");
    assert_eq!(h.hit("vt_set4", 0), "vt_set4(&p, 0x0006)",
        "armSet(p, 4, p->[0x16] + 1) = 5 + 1 (SB0360 0x0423)");
    assert_eq!(h.hit("step_count", 0), format!("step_count(&{:x}, 0x0005)", gexpr.0),
        "the optimizer runs with p->[0x16] read FRESH after the sel-4 call (SB0360 0x0433)");
}

/// SB0360 0x041a-0x0422 the WORD wrap: p->[0x16] + 1 wraps at 16 bits, so
/// [0x508a] = 0xffff arms set4 with 0.
#[test]
fn script_arm_set4_word_wrap() {
    let (mut env, gexpr) = env_with_expr(1);
    env.idx = 0xffff;
    let mut h = MockScriptHost::default();
    h.ret_arm_count.push_back(0);
    h.ret_step_count.push_back(gexpr.0);
    let mut p = Script::fresh();
    script_arm(&mut p, &mut env, &mut h);
    assert_eq!(h.hit("vt_set4", 0), "vt_set4(&p, 0x0000)", "0xffff + 1 wraps to 0 (SB0360 0x041a)");
    // armCount == 0 → the item loop never ran.
    assert!(h.hits("arm_item").is_empty(), "si < n with n = 0 skips the walk (SB0360 0x03db)");
}

/// The [[0x4f50]]->[0x6a] deref is UNCHECKED in the C (SB0360 0x0379): a
/// null shared expression faults.
#[test]
#[should_panic(expected = "null [[0x4f50]]->[0x6a]")]
fn script_arm_faults_on_null_shared_expression() {
    let mut env = ScriptEnv::default();
    let mut h = MockScriptHost::default();
    let mut p = Script::fresh();
    let _ = script_arm(&mut p, &mut env, &mut h);
}

/// SO05A8 0x1130:0x05a8 fn08 (293 B) the step ladder: ctor(local) (0x05cc);
/// p->[0x16] = idx (0x05e9); the bit-15 SIGNED jl gate (0x05f3); n =
/// stepCount(gExpr, idx) (0x05ff); cnt = stepListLen(n) (0x061a); per item
/// stepItem/stepUse/stepStage(&buf, ds:0x2956)/stepUse AGAIN (0x062e..0x0672
/// — the DOUBLE use is the pinned law)/stepDispose2(2, &buf) (0x0685);
/// finish5(p, 5) (0x0699); then stepDispose2(2, &local) UNCONDITIONALLY
/// (0x06ae — outside the gate).
#[test]
fn script_optimize_double_use_and_unconditional_dispose() {
    let (mut env, gexpr) = env_with_expr(0x900d);
    let mut h = MockScriptHost::default();
    h.ret_step_count.push_back(0xbeef); // n — the sub-list handle
    h.ret_step_list_len.push_back(2);
    h.ret_step_item.push_back(0x11);
    h.ret_step_item.push_back(0x22);
    let mut p = Script::fresh();
    script_optimize(&mut p, 4, &mut env, &mut h);
    assert_eq!(p.idx16, 4, "p->[0x16] = idx (SO05A8 0x05e9)");
    assert_eq!(
        h.names(),
        vec![
            "step_ctor", "step_count", "step_list_len", "step_item", "step_use", "step_stage",
            "step_use", "step_dispose2", "step_item", "step_use", "step_stage", "step_use",
            "step_dispose2", "vt_finish5", "step_dispose2",
        ],
        "the step ladder's full ORDER — the SECOND step_use per item is the law (SO05A8 0x0672)"
    );
    assert_eq!(h.hit("step_count", 0), format!("step_count(&{:x}, 0x0004)", gexpr.0),
        "stepCount(gExpr, p->[0x16]) (SO05A8 0x05ff)");
    assert_eq!(h.hit("step_stage", 0), "step_stage(&buf, 0x2956, &local)",
        "the staged triple (ss:&buf, ds:0x2956, ss:&local) (SO05A8 0x065b)");
    assert_eq!(h.hit("vt_finish5", 0), "vt_finish5(&p, 0x0005, &local)",
        "stepFinish(p, 5, &local) — the word slot 5 (SO05A8 0x0699)");
    let names = h.names();
    assert_eq!(names.last().copied(), Some("step_dispose2"),
        "the FINAL dispose is the last call (SO05A8 0x06ae)");
    assert_eq!(h.hits("step_dispose2").len(), 3, "2× buf + 1× local (0x0685/0x0685/0x06ae)");
    assert_eq!(h.hit("step_dispose2", 2), "step_dispose2(0x0002, &x)", "dispose2's literal 2");
}

/// SO05A8 0x05f3 the bit-15 SIGNED jl: idx 0x8000 fails `>= 0` as a signed
/// WORD → the whole body (stepCount..finish5) is skipped, but the 0x06ae
/// dispose still runs UNCONDITIONALLY.
#[test]
fn script_optimize_negative_idx_skips_body_not_the_dispose() {
    let mut env = ScriptEnv { expr: Some(ExprRef(1)), ..ScriptEnv::default() };
    let mut h = MockScriptHost::default();
    let mut p = Script::fresh();
    script_optimize(&mut p, 0x8000, &mut env, &mut h);
    assert_eq!(p.idx16, 0x8000, "p->[0x16] = idx BEFORE the gate (SO05A8 0x05e9)");
    assert_eq!(
        h.names(),
        vec!["step_ctor", "step_dispose2"],
        "ctor, the skipped body (jl), and the unconditional local dispose (SO05A8 0x05cc/0x05f3/0x06ae)"
    );
    assert!(h.hits("step_count").is_empty() && h.hits("vt_finish5").is_empty(),
        "the gate keeps stepCount/stepListLen/finish5 off (SO05A8 0x05f3)");
}
