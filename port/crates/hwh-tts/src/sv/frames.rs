//! The fn+0x04 duration expander + the frame-stream law (ticket L9 scope 2).
//!
//! fn+0x04 @SVENG32 .text+0x10d0 (VA 0x1c2010d0) is the per-phoneme
//! duration/parameter expander. This module transcribes its law exactly:
//! the 6-byte token VM, the 5-record context window, the stress/feature
//! duration-composition chain, and the hi/lo duration-table interpolation.
//! Every branch cites the instruction address it came from.
//!
//! # Window law (derived from fn+0x04 head + the CTL caller 0x1c007d90)
//!
//! With `B` = the record whose duration is computed (fn+0x04's internal
//! base = `[ctx+0x28] - 0x1a`, store target `[B+0x0e]` @.text+0x1a41), the
//! expander loads a 5-record window `B-2..B+2` into fixed globals:
//!
//! | record | code | features (T1) | stress | flags |
//! |--------|------|---------------|--------|-------|
//! | B-2 | 0x1c256550 | 0x1c256508 | 0x1c256514 | 0x1c256568 |
//! | B-1 | 0x1c25651c | 0x1c256534 | 0x1c256544 | 0x1c256528 |
//! | B   | 0x1c256530 | 0x1c256548 | 0x1c256552 | 0x1c256538 |
//! | B+1 | 0x1c256546 | 0x1c256564 | 0x1c256504 | 0x1c256554 |
//! | B+2 | 0x1c256532 | 0x1c25654c | 0x1c256558 | 0x1c256540 |
//!
//! (Stores at .text+0x10e5-0x10fa, 0x1102-0x112c, 0x1132-0x115f, 0x1164-0x1182,
//! 0x11c5-0x1245; the B+1/B+2 silence-init variants at 0x1188-0x121e.)
//! The token VM then runs on **B's own token stream** (`[B+0x00]`, VM entry
//! .text+0x1249-0x1266 after `sub ecx,0x34`), writing ctx slots
//! +0x5a/+0xb4/+0xb6/+0xb8 that the duration chain may consume.
//!
//! # What is NOT ported (the honest gap)
//!
//! The token streams themselves are runtime-built by the text→phoneme stage
//! (fn+0x0c and its sub-stages — no static token pool exists in SVENG32's
//! image; a byte-scan for 6-byte token shapes `{0x28,0x32,0x50,0x5a,0x64,
//! 0x6e,0xbe,0x136}*,0x1e` finds zero streams). The VM semantics below are
//! complete. THE STREAM GAP CLOSED (B8, `streams.rs`): every ring capture
//! of plain text carries `[B+0x00] = 0` — the VM's empty path — so the
//! corpus (all game speech) never rides token streams; the only producer
//! would be the `[\keyword]` annotation path (phonemize/commands), which
//! the game never speaks. [VERIFY-streams] stands resolved for the corpus.

use super::engine_tables::{STRESS_PERCENT, TOKEN_INDEX};
use super::record::{PhonemeRecord, RECORD_STRIDE};

/// One 6-byte token: word type, word arg, word pad (fn+0x04 VM: `cmp word
/// [ebx],0x1e` end, handlers read `word [ebx+2]`, `add ebx,6` @.text+0x131e).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Token {
    pub ty: u16,
    pub arg: i16,
}

/// Parse a token stream (6-byte records, terminated by 0x1e — .text+0x1270).
/// Returns `None` if the slice does not end with a 0x1e terminator.
#[must_use]
pub fn parse_tokens(bytes: &[u8]) -> Option<Vec<Token>> {
    if !bytes.len().is_multiple_of(6) {
        return None;
    }
    let mut out = Vec::new();
    for chunk in bytes.as_chunks::<6>().0 {
        let ty = u16::from_le_bytes([chunk[0], chunk[1]]);
        if ty == 0x1e {
            return Some(out);
        }
        let arg = i16::from_le_bytes([chunk[2], chunk[3]]);
        out.push(Token { ty, arg });
    }
    None
}

/// The five ctx slots the VM writes ([esi+0x5a/+0xb4/+0xb6/+0xb8]) and the
/// accumulator slots. Init values per .text+0x1252-0x125c (accumulator 0,
/// percent 100). Cross-call persistence [VERIFY-vm-ctx-lifetime].
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct VmCtx {
    /// ctx+0x5a: token 0x32/0x136 target (dword).
    pub param_5a: i32,
    /// ctx+0xb4: token 0x64 target (word).
    pub param_b4: i16,
    /// ctx+0xb6: token 0x5a target (word).
    pub param_b6: i16,
    /// ctx+0xb8: token 0x6e target (word).
    pub param_b8: i16,
    /// global 0x1c256560: token 0x28/0x50 nonneg-arg accumulator (ms).
    pub add_accum: i32,
    /// global 0x1c25655c: token 0x28/0x50 negative-arg percent (init 100).
    pub pct_mult: i32,
}

impl Default for VmCtx {
    /// The utterance-ctx reset (SVctl32 .text+0x1c010590-0x1c010768): the
    /// ONLY writers of ctx+0xb4/b6/b8 in any shipped binary are the fn+0x04
    /// VM handlers, so for plain text (null streams — every captured ring
    /// carries `[B+0x00] = 0`) these DEFAULTS are what the overrides read:
    ///
    /// ```text
    /// 0x1c01073d  mov word [ecx+0xb4], 0x60   ; 96  — code-4 pause
    /// 0x1c010746  mov word [ecx+0xb8], 0x8c   ; 140 — feat&1 override
    /// 0x1c01074f  mov word [ecx+0xb6], 0xc8   ; 200 — vowel override
    /// ```
    ///
    /// ctx+0x5a seeds from the preset block word +0x22 (0x1c010643); 100
    /// pinned by the p00 rings (banana AE5 = chain(134) × 100/100 with the
    /// tail gate live). See [`crate::sv::streams`] for the full decode.
    fn default() -> Self {
        use super::streams::{
            CTX_5A_DEFAULT_PCT, CTX_B4_DEFAULT_MS, CTX_B6_DEFAULT_MS, CTX_B8_DEFAULT_MS,
        };
        VmCtx {
            param_5a: CTX_5A_DEFAULT_PCT,
            param_b4: CTX_B4_DEFAULT_MS,
            param_b6: CTX_B6_DEFAULT_MS,
            param_b8: CTX_B8_DEFAULT_MS,
            add_accum: 0,
            pct_mult: 100,
        }
    }
}

/// Run the token VM over `tokens` (fn+0x04 .text+0x124c-0x133d).
///
/// - 0x1e ends the stream (0x1270-0x1274).
/// - type < 0x32, == 0x28, == 0x32, or in 0x50..=0x136 dispatch; all other
///   types are skipped (`jmp next`, 0x1289/0x1297).
/// - 0x28 & 0x50 (same handler 0x12ac): arg >= 0 adds to the accumulator
///   (0x12ce); arg < 0 multiplies the percent slot by it /100 (0x12b8-0x12c5).
/// - 0x32 (0x12d6-0x12eb): `[[B+8] + 0x20]` table, value =
///   `word[table + arg*74 + 0x24]` (37-word records) -> ctx+0x5a.
/// - 0x5a/0x64/0x6e (0x12f0/0x12fd/0x130a): word[arg] -> ctx+0xb6/+0xb4/+0xb8.
/// - 0xbe: nop (index byte 4 -> 0x1c20131e).
/// - 0x136: movsx word[arg] -> ctx+0x5a (0x1317-0x131b).
pub fn run_vm(tokens: &[Token], ctx: &mut VmCtx, t2_table: &[u16]) {
    for t in tokens {
        match t.ty {
            0x1e => break,
            0x28 | 0x50 => {
                if t.arg < 0 {
                    // .text+0x12b8: eax = arg * [0x1c25655c] / 100 (idiv -100)
                    ctx.pct_mult = i32::from(t.arg) * ctx.pct_mult / 100;
                } else {
                    // .text+0x12ce: add [0x1c256560], eax
                    ctx.add_accum += i32::from(t.arg);
                }
            }
            0x32 => {
                // .text+0x12d6: idx = movsx word[ebx+2]; ebp = idx*9; edx = idx+ebp*4
                // (= idx*37); value = movsx word[[B+8]+0x20 + edx*2 + 0x24]
                let idx = i32::from(t.arg);
                let off = (idx * 37 * 2 + 0x24) as usize / 2;
                if off < t2_table.len() {
                    ctx.param_5a = i32::from(t2_table[off] as i16);
                }
            }
            0x5a => ctx.param_b6 = t.arg,   // .text+0x12f0
            0x64 => ctx.param_b4 = t.arg,   // .text+0x12fd
            0x6e => ctx.param_b8 = t.arg,   // .text+0x130a
            0xbe => {}                      // index byte 4 -> nop
            0x136 => ctx.param_5a = i32::from(t.arg), // .text+0x1317
            _ => {
                // types >= 0x50 dispatch through TOKEN_INDEX; index 6 = nop,
                // everything we don't model lands on the nop or is out of range
                if t.ty >= 0x50 {
                    let k = (t.ty - 0x50) as usize;
                    if k < TOKEN_INDEX.len() && TOKEN_INDEX[k] == 5 {
                        ctx.param_5a = i32::from(t.arg); // handler 5 (0x1317)
                    }
                }
            }
        }
    }
}

/// The 5-record context window, decoded from fn+0x04's head stores.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct WindowCtx {
    // B-2
    pub code_m2: u16,
    pub feat_m2: u32,
    pub stress_m2: u16,
    pub flags_m2: u32,
    // B-1
    pub code_m1: u16,
    pub feat_m1: u32,
    pub stress_m1: u16,
    pub flags_m1: u32,
    // B (the record whose duration is computed)
    pub code_0: u16,
    pub feat_0: u32,
    pub stress_0: u16,
    pub flags_0: u32,
    // B+1
    pub code_p1: u16,
    pub feat_p1: u32,
    pub stress_p1: u16,
    pub flags_p1: u32,
    // B+2
    pub code_p2: u16,
    pub feat_p2: u32,
    pub stress_p2: u16,
    pub flags_p2: u32,
}

impl WindowCtx {
    /// Build the window from five records `[-2, -1, B, +1, +2]`, applying
    /// fn+0x04's head law exactly:
    ///
    /// - features come from T1 (`T1_FEATURES[code]`) via the shared iface
    ///   block (`[[rec+8]+0x1c][code]`, .text+0x10f1-0x10fa);
    /// - code(B+1) == 0xff (utterance end at B+1): the full silence init
    ///   (.text+0x1188-0x1c0) zeroes codes/flags/stresses of B+1/B+2 and
    ///   sets their feats to 0x10_0000;
    /// - else code(B+2) == 0xff: the partial init (.text+0x11f9-0x121e)
    ///   zeroes code(B+2)/flags(B+2)/stress(B+2) and sets feat(B+2) to
    ///   0x10_0000 (B+1's fields stay real);
    /// - codes >= T1 len read out of the binary's table bounds — the port
    ///   treats them as feature 0. [VERIFY-out-of-range-codes]
    #[must_use]
    pub fn from_records(recs: [&PhonemeRecord; 5]) -> Self {
        let feat_of = |code: u16| -> u32 {
            if usize::from(code) < super::engine_tables::T1_FEATURES.len() {
                super::engine_tables::T1_FEATURES[usize::from(code)]
            } else {
                0
            }
        };
        let mut w = WindowCtx {
            code_m2: recs[0].code,
            feat_m2: feat_of(recs[0].code),
            stress_m2: recs[0].stress,
            flags_m2: recs[0].flags,
            code_m1: recs[1].code,
            feat_m1: feat_of(recs[1].code),
            stress_m1: recs[1].stress,
            flags_m1: recs[1].flags,
            code_0: recs[2].code,
            feat_0: feat_of(recs[2].code),
            stress_0: recs[2].stress,
            flags_0: recs[2].flags,
            code_p1: recs[3].code,
            feat_p1: feat_of(recs[3].code),
            stress_p1: recs[3].stress,
            flags_p1: recs[3].flags,
            code_p2: recs[4].code,
            feat_p2: feat_of(recs[4].code),
            stress_p2: recs[4].stress,
            flags_p2: recs[4].flags,
        };
        const SILENCE_FEAT: u32 = 0x10_0000;
        if w.code_p1 == super::record::CODE_END {
            // .text+0x1188-0x11c0 full silence init
            w.code_p1 = 0;
            w.feat_p1 = SILENCE_FEAT;
            w.code_p2 = 0;
            w.feat_p2 = SILENCE_FEAT;
            w.stress_p1 = 0;
            w.stress_p2 = 0;
            w.flags_p1 = 0;
            w.flags_p2 = 0;
        } else if w.code_p2 == super::record::CODE_END {
            // .text+0x11fb-0x121e partial init
            w.code_p2 = 0;
            w.feat_p2 = SILENCE_FEAT;
            w.stress_p2 = 0;
            w.flags_p2 = 0;
        }
        w
    }
}

/// The hi/lo duration-table law: B's class-table (rec+0x04, 26-byte
/// per-code records) entry for **code(B)** — B's OWN code — provides
/// `lo = word[+0x12]`, `hi = word[+0x14]` (.text+0x1c201920-0x1c201934;
/// the port's L9 reading used code(B-1) — B8 fixed). The class-dword for
/// the classifier lives at +0x02 (0x1c203040). Entries the port hasn't
/// pinned: [VERIFY-class-table-26B-remaining-fields].
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct DurationEntry {
    pub feature: u32,
    /// The signed words the expander movsx-es (.text+0x1934/0x194a).
    pub lo_ms: i16,
    pub hi_ms: i16,
}

/// Compute the duration for record B (ms), the exact fn+0x04 chain.
///
/// `tokens` = B's own token stream (the VM runs on `[B+0x00]`, .text+0x1266);
/// `entry` = B's class-table row for code(B) (B8 — own code, not code(B-1));
/// `t2` = T2 (the iface +0x20
/// table) for the VM's 0x32 lookups; `ctx` carries the VM slots across calls
/// exactly like the engine ctx does. Returns the clamped ms value that the
/// binary stores to `word[B+0x0e]` (.text+0x1a41) and global 0x1c256518.
#[allow(clippy::too_many_lines)]
#[must_use]
pub fn expand_duration(
    w: &WindowCtx,
    entry: &DurationEntry,
    ctx: &mut VmCtx,
    t2: &[u16],
    tokens: &[Token],
) -> i32 {
    // ---- token VM (.text+0x124c-0x133d) -----------------------------------
    run_vm(tokens, ctx, t2);
    // ---- early exits -------------------------------------------------------
    // .text+0x1c20132b: feat(B) byte 2 bit 0x0010_0000 -> render-skip
    // (returns 0 via ret) — B8: the slot is B's OWN feature dword, not
    // B-1's (the port's L9 reading tested feat(B-1)).
    if w.feat_0 & 0x0010_0000 != 0 {
        return 0;
    }
    // (the stress-marker early exit is GONE: B9's records() fold emits no
    // digit/quote records — the engine ring carries none — and fn+0x04's
    // `test dword [0x1c2564fc], 0x40000080` marker-window law rides the
    // WINDOW tests below, not a duration branch. The port's L9/B8 marker
    // branch modeled records the binary never builds.)
    // .text+0x1c20133e-0x1c201389: feat(B) & 0x0200_0000 -> the direct
    // duration override from the VM slots: code(B)==0x1b falls through to
    // the composition chain; code(B)==4 -> ctx+0xb4; feat(B)&1 -> ctx+0xb8;
    // else ctx+0xb6. B8: the trigger is feat(B) byte 3 bit 0x0200_0000
    // (the port's L9 reading tested feat(B-1) & 0x0002_0000 — a different
    // slot and a different bit).
    if w.feat_0 & 0x0200_0000 != 0 && w.code_0 != 0x1b {
        let override_ms = if w.code_0 == 4 {
            i32::from(ctx.param_b4)
        } else if w.feat_0 & 1 != 0 {
            i32::from(ctx.param_b8)
        } else {
            i32::from(ctx.param_b6)
        };
        // jmp 0x1c2019f4: [0x1c256518] = eax, then the common tail.
        return finish(override_ms, ctx);
    }

    // ---- the composition chain --------------------------------------------
    // .text+0x138e: base = 100
    let mut base: i32 = 0x64;
    // .text+0x1398-0x13a3: flags(B) & 4 -> base = 130
    if w.flags_0 & 0x04 != 0 {
        base = 0x82;
    }
    // .text+0x13ad-0x13d9: feat(B)&0x18000 && flags(B)&4 -> base = (140b+50)/100
    if w.feat_0 & 0x1_8000 != 0 && w.flags_0 & 0x04 != 0 {
        base = (140 * base + 50) / 100;
    }
    // .text+0x13de-0x13e8: big_flag = feat(B) & 0x1000_0000
    let big_flag = w.feat_0 & 0x1000_0000 != 0;
    if big_flag {
        // .text+0x13f2-0x140d: flags(B)&4 == 0 -> base = (60b+50)/100
        if w.flags_0 & 0x04 == 0 {
            base = (60 * base + 50) / 100;
        }
        // .text+0x1412-0x1435: flags(B)&8 == 0 -> base = (85b+50)/100
        if w.flags_0 & 0x08 == 0 {
            base = (85 * base + 50) / 100;
        }
        // .text+0x143a-0x1459: flags(B)&0x40 -> base = (80b+50)/100
        if w.flags_0 & 0x40 != 0 {
            base = (80 * base + 50) / 100;
        }
        // .text+0x145e-0x147d: stress(B) < 3 -> base = (60b+50)/100
        if w.stress_0 < 3 {
            base = (60 * base + 50) / 100;
        }
    }
    // .text+0x1484-0x1504: stress% = STRESS_PERCENT[stress(B)] (<=9, else 100)
    let mut pct = if w.stress_0 <= 9 {
        STRESS_PERCENT[usize::from(w.stress_0)]
    } else {
        100
    };
    // .text+0x150e-0x152d: base = (pct*base + 50)/100
    base = (pct * base + 50) / 100;
    // .text+0x1525-0x154a: code(B)==0x29 && code(B-1)==0x39 -> base = (65b+50)/100
    if w.code_0 == 0x29 && w.code_m1 == 0x39 {
        base = (65 * base + 50) / 100;
    }
    // .text+0x1c20154f-0x1c20163c: stress(B)!=0 overrides of pct — every
    // test reads feat(B+1) (slot 0x1c256564..7), B8 byte-exact:
    // byte3&0x20 = 0x2000_0000; the 0x150 test = byte1&0x10 && !(byte1&0x40)
    // && byte3&0x08; the 0x120 test = byte2&0x80; the 60/85 test =
    // byte1&0x80; the last = byte3&0x01.
    pct = 100;
    if w.stress_0 != 0 {
        if w.feat_p1 & 0x2000_0000 != 0 || w.code_p1 == 0 {
            pct = 0x82; // .text+0x1c20163c -> 130
        } else if w.feat_p1 & 0x1000 != 0
            && w.feat_p1 & 0x4000 == 0
            && w.feat_p1 & 0x0800_0000 != 0
        {
            pct = 0x96; // .text+0x1c20159d -> 150
        } else if w.feat_p1 & 0x0080_0000 != 0 {
            pct = 0x78; // .text+0x1c2015b5 -> 120
        } else if w.feat_p1 & 0x8000 != 0 && w.stress_p1 == 0 {
            // .text+0x1c2015d7: T1[code(B+2)] byte 3 & 0x01 -> 60 else 85
            pct = if w.feat_p2 & 0x0100_0000 != 0 { 0x3c } else { 0x55 };
        } else if w.feat_p1 & 0x0100_0000 != 0 || w.code_p1 == 0x3f {
            // .text+0x1c201610: code(B+1)==0x54/0x55 -> 55 else 70
            pct = if w.code_p1 == 0x54 || w.code_p1 == 0x55 { 0x37 } else { 0x46 };
        }
    }
    // .text+0x1646-0x1663: flags(B)&4 == 0 -> pct = (30pct+15)/40 + 25
    if w.flags_0 & 0x04 == 0 {
        pct = (30 * pct + 15) / 40 + 25;
    }
    // .text+0x1668-0x167f: base = (pct*base + 50)/100
    base = (pct * base + 50) / 100;

    // .text+0x1684-0x181d: the feat(B)&2 context branch
    if w.feat_0 & 0x02 != 0 {
        // .text+0x1693-0x16b4: code(B-1) > 8 -> base = (85b+50)/100
        if i32::from(w.code_m1) > 8 {
            base = (85 * base + 50) / 100;
        }
        // .text+0x16bb-0x16e8: feat(B)&0x0180_0000 && code(B-1)==0x41 -> (60b+50)/100
        if w.feat_0 & 0x0180_0000 != 0 && w.code_m1 == 0x41 {
            base = (60 * base + 50) / 100;
        }
        // .text+0x1c2016ed-0x1c201722: code(B-2)==0x41 && feat(B-1)&0x0180_0000
        // && feat(B)&0x0003_0000 -> (50b+50)/100 — B8: the third test is
        // B's OWN feature byte 2 (slot 0x1c25654a), and the factor is 0.5
        // (lea 5b+5; *5; *2 = 50b+50), not the port's 0.4.
        if w.code_m2 == 0x41 && w.feat_m1 & 0x0180_0000 != 0 && w.feat_0 & 0x0003_0000 != 0 {
            base = (50 * base + 50) / 100;
        }
        // .text+0x1c201727-0x1c201751: code(B-1)==0x41 && feat(B)&0x8000
        // (B's own feature byte 1, slot 0x1c256549) -> 0.6x
        if w.code_m1 == 0x41 && w.feat_0 & 0x8000 != 0 {
            base = (60 * base + 50) / 100;
        }
        // .text+0x1c201756-0x1c201785: feat(B)&0x1000 && !(feat(B)&0x0800_0000)
        // && flags(B)&4 -> 1.5x — B8: both feature tests read B's OWN dword.
        if w.feat_0 & 0x1000 != 0 && w.feat_0 & 0x0800_0000 == 0 && w.flags_0 & 0x04 != 0 {
            base = (150 * base + 50) / 100;
        }
        // .text+0x1c20178a-0x1c2017e1: stress(B)<3: (feat(B)&0x30000 — B's
        // own byte 2 — && feat(B+1)&0x1000_0000) -> 0.2x else 0.7x
        if w.stress_0 < 3 {
            if w.feat_0 & 0x0003_0000 != 0 && w.feat_p1 & 0x1000_0000 != 0 {
                base = (20 * base + 50) / 100;
            } else {
                base = (70 * base + 50) / 100;
            }
        }
        // .text+0x17e6-0x1818: code(B)==0x39 && code(B+1)==0x29 -> 0.7x
        if w.code_0 == 0x39 && w.code_p1 == 0x29 {
            base = (70 * base + 50) / 100;
        }
    }
    // .text+0x181d-0x1905: fallback + the big_flag/feat(B)&2 tail laws
    // (0x1833: code(B-1)==0 -> feat(B-1):=feat(B-2); 0x1847: code(B+1)==0 -> feat(B+1):=feat(B+2))
    let feat_m1 = if w.code_m1 == 0 { w.feat_m2 } else { w.feat_m1 };
    let feat_p1 = if w.code_p1 == 0 { w.feat_p2 } else { w.feat_p1 };
    if big_flag {
        // .text+0x1862-0x1882: feat(B+1)&0x1000_0000 -> base = (120b+50)/100
        if feat_p1 & 0x1000_0000 != 0 {
            base = (120 * base + 50) / 100;
        }
        // .text+0x1887-0x18a5: feat(B-1)&0x1000_0000 -> base = (70b+50)/100
        if feat_m1 & 0x1000_0000 != 0 {
            base = (70 * base + 50) / 100;
        }
    } else if w.feat_0 & 0x02 != 0 {
        // .text+0x1c2018ae-0x1c2018e5: feat(B)&2 branch on the corrected neighbours
        if feat_m1 & 0x02 != 0 && feat_p1 & 0x02 != 0 {
            base = (50 * base + 50) / 100; // .text+0x1c2018c5-0x1c2018d8 (lea 5b+5; *5; *2)
        } else if feat_m1 & 0x02 != 0 || feat_p1 & 0x02 != 0 {
            base = (70 * base + 50) / 100; // .text+0x1c2018e7-0x1c201905
        }
    }

    // .text+0x1920-0x199d: the hi/lo table interpolation (B's class table,
    // row code(B-1)); stress(B)==0 halves lo rounded up.
    let mut lo = i32::from(entry.lo_ms);
    if w.stress_0 == 0 {
        lo = (lo + 1) >> 1;
    }
    base = base.min(0xaa); // .text+0x1962-0x1978: clamp base to 170
    let mut dur = lo + ((i32::from(entry.hi_ms) - lo) * base + 50) / 100;
    // .text+0x1c2019ad-0x1c2019bf: stress(B)!=0 && feat(B)&4
    // && feat(B-1) byte 3 & 0x0100_0000 -> dur += 25. The third test reads
    // byte 0x1c25650f = byte 3 of the SCRATCH slot 0x1c25650c, which
    // 0x1c201828 fills with the head-loaded feat(B-1) BEFORE the
    // code(B-1)==0 -> feat(B-1):=feat(B-2) substitution (0x1c201833-42
    // patches only the working slot 0x1c256534; the restore at
    // 0x1c20190a-1a copies the scratch back) — so the +25 sees the
    // ORIGINAL feat(B-1), unaffected by the pad substitution. B10 fix:
    // the port read feat(B-2) (slot 0x1c256508), which fires at the wrong
    // window side — engine-pinned by the pangram (W/pad at B-1: no +25,
    // 96/158) vs osama/am (P at B-1: +25, 141/126) specimens.
    if w.stress_0 != 0 && w.feat_0 & 0x04 != 0 && w.feat_m1 & 0x0100_0000 != 0 {
        dur += 0x19;
    }
    // .text+0x19c6-0x1c2019f4: big_flag (feat(B)&0x1000_0000, [esp+0x10])
    // && code(B) OWN slot (0x1c2019cd/0x1c2019d7 test 0x1c256530 = B's code,
    // NOT B-1's) ∉ {0x17,0x18} -> dur = ctx.param_5a * dur / 100.
    // The port's L9/B8 reading tested code(B-1) — the disassembly tests the
    // B-slot twice. banana AX(0x17)/AH(0x18) skip the gate (46/114 ms are
    // the raw chain values); AE(0x0f) runs it at 100% (134 ms).
    if big_flag && w.code_0 != 0x17 && w.code_0 != 0x18 {
        dur = ctx.param_5a * dur / 100;
    }
    finish(dur, ctx)
}

/// The common tail (.text+0x19f9-0x1a41): accumulator override, percent
/// multiply, clamp [25, 4000].
fn finish(dur: i32, ctx: &mut VmCtx) -> i32 {
    let mut d = dur;
    if ctx.add_accum != 0 {
        d = ctx.add_accum; // .text+0x19f9-0x1a07
    }
    d = d * ctx.pct_mult / 100; // .text+0x1a0c-0x1a20 (idiv 100)
    d = d.clamp(0x19, 0xfa0); // .text+0x1a25-0x1a36 (4000 ms cap / 25 ms floor — L8 said 8000; 0xfa0 = 4000)
    d
}

/// One parameter-frame event: the phoneme it belongs to, its law-derived
/// duration, and the parameter state the frame stage carries forward.
///
/// The 17-slot values are the fn+0x08 init law (the slot table 0x1c252090 +
/// block+0x08 defaults — [`PARAM_SLOTS`]); per-phoneme block targets are the
/// fn+0x04 body's remaining decode ([VERIFY-block-targets]) and ride as the
/// T4 per-phoneme formant/amplitude words instead.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Frame {
    /// The phoneme code this frame slice belongs to (record +0x0c).
    pub code: u16,
    /// The expander's duration for this phoneme (ms, clamp 25..4000).
    pub duration_ms: u16,
    /// The fn+0x08 frame rounding: `(duration_ms + 4) >> 3` (8 ms per frame).
    pub frame_count: u16,
    /// The record's stress field (+0x10).
    pub stress: u16,
    /// The record's +0x16 prosody-flag word (the syllable/stress passes'
    /// output — the fn+0x08 window laws and `first_event_flags` consume
    /// it: bits 0x100/0x80 → event-flag bytes 2/4, 0x40040 gates the
    /// nasal hold/len law, 0x10 the +0x16 tests).
    pub flags: u32,
    /// The T4 per-phoneme targets (F1 F2 F3 + three bandwidth/amplitude
    /// words — order [VERIFY-t4-param-order]).
    pub params: [i16; 6],
    /// The 17 parameter slots (init law defaults; dynamic slots start 0).
    pub slots: [i16; 17],
}

/// T4 lookup with the out-of-range law: codes >= 110 index past the table —
/// the binary would read into T5; the port maps them onto record 0 (the
/// null/space row). [VERIFY-out-of-range-codes]
#[must_use]
pub fn t4_record(code: u16) -> &'static super::engine_tables::T4Record {
    &super::engine_tables::T4_PHONEMES[usize::from(code)
        .min(super::engine_tables::T4_PHONEMES.len() - 1)]
}

/// The frame expander: the real fn+0x04 + fn+0x08 law over a phoneme stream.
///
/// Token streams are the one undecoded input ([VERIFY-streams], module docs)
/// — the expander runs every phoneme with an EMPTY stream, exactly the
/// binary's behaviour for records whose stream pointer is null (the VM's
/// `test ebx, ebx; je` at .text+0x1268 skips to the duration chain).
#[derive(Debug, Clone, Copy, Default)]
pub struct SvFrameExpander;

impl SvFrameExpander {
    /// Expand phoneme records into frame events.
    ///
    /// # Errors
    /// Only for an interior end-marker (code 0xff before the last slot) —
    /// the stream the phonemizer emits must not contain it.
    pub fn expand(
        &self,
        phonemes: &[PhonemeRecord],
        preset: &super::presets::PersonalityPreset,
    ) -> Result<Vec<Frame>, String> {
        // The ring law: prefix pad + records + end marker (record.rs docs).
        // Window neighbours outside the ring are the pad record (code 0xff,
        // stress/flags 0) — the CTL's init gives R-2/R-1 the pad too.
        let pad = PhonemeRecord::from_raw(&[0u8; RECORD_STRIDE]);
        let mut ring: Vec<PhonemeRecord> = Vec::with_capacity(phonemes.len() + 2);
        ring.push(pad); // ring[0] (the prefix pad; code 0 == 0xff field is 0
                        // here — the pad law zeroes the slot, [VERIFY-pad-raw])
        ring.extend_from_slice(phonemes);
        ring.push(PhonemeRecord {
            code: super::record::CODE_END,
            duration_ms: 0,
            stress: 0,
            flags: 0,
            context: 0,
            raw: {
                let mut r = [0u8; RECORD_STRIDE];
                r[super::record::field::CODE] = 0xff;
                r
            },
        });

        // the CTL clamps the walk at the pad on both sides: its window init
        // points R-2 AND R-1 at ring[0], and the walk stops at the end
        // marker — so the port pads two records deep on both ends.
        ring.insert(0, ring[0]);
        ring.push(ring[ring.len() - 1]);

        // B9: the CTL's syllable pass (SVctl32 .text+0x1c00ecb0, decoded in
        // [`super::streams`]) writes the +0x16 prosody flags BEFORE the
        // duration walk. Engine geometry: the builder prefix is
        // pad,0,1b,1b,0 (0x1c007021-0x1c0070e5, count 5) and the pass
        // anchors at ring+0x82 = ring[5] = the first phone — the port's
        // two expander pads + ring()'s [0,1b,1b,0] prefix put phone0 at
        // views[6]. The views' flags copy back onto the walk's records.
        {
            let mut views: Vec<super::streams::RecView> = Vec::with_capacity(ring.len());
            for rec in &ring {
                views.push(super::streams::RecView {
                    code: rec.code,
                    stress: rec.stress,
                    ctx: rec.context,
                    flags: rec.flags,
                });
            }
            super::streams::stress_adjacent_flags(&mut views, 6);
            super::streams::syllable_flags(&mut views, 6);
            for (rec, view) in ring.iter_mut().zip(views.iter()) {
                rec.flags = view.flags;
            }
        }

        let mut out = Vec::new();
        // ctx+0x5a seeds from the PERSONALITY ROW: SVctl32 0x1c01063d-43
        // `movzx eax, word [edx+0x22]; mov [ecx+0x5a], eax` with edx =
        // the row base + 2 (the far pointer's high half — pinned by the
        // [edx+0xa] → ctx+0x5e glottal read = row byte +0xc), so the
        // seed byte +0x24 = preset w16. p00 pins 100 (the captured
        // rings); Choir Boy (p19) and Tipsy (p18) carry 250, The Fly
        // 140 — the voice-scaled big-flag ring (p19 hello Σ 171 frames
        // vs the flat-100 port's 116). [VERIFY-param-5a-personality]
        // CLOSED: the p19 hello gate now runs on the engine's own ring.
        let mut vm = VmCtx { param_5a: i32::from(preset.params[16]), ..VmCtx::default() };
        for b in 2..2 + phonemes.len() {
            let rec = &ring[b];
            if rec.is_end() {
                return Err("sv: end marker inside the phoneme stream".to_string());
            }
            // window [-2, -1, B, +1, +2] over the padded ring
            let w = WindowCtx::from_records([
                &ring[b - 2],
                &ring[b - 1],
                &ring[b],
                &ring[b + 1],
                &ring[b + 2],
            ]);
            // duration entry: the class-table row for code(B) — B8: the
            // binary interpolates [[B+4] + code(B)*26 + 0x12/0x14] (the
            // code slot 0x1c256530 = B's OWN code, 0x1c201920-0x1c201934),
            // and the engine's runtime ring carries [B+4] = the T4 table
            // for every record — the port's L9 reading used code(B-1).
            let own = t4_record(rec.code);
            let entry = DurationEntry {
                feature: own.feature,
                lo_ms: own.lo_ms,
                hi_ms: own.hi_ms,
            };
            let dur = expand_duration(&w, &entry, &mut vm, &[], &[]);
            let t4 = t4_record(rec.code);
            out.push(Frame {
                code: rec.code,
                duration_ms: dur as u16,
                frame_count: super::record::duration_to_frames(dur as u16),
                stress: rec.stress,
                flags: rec.flags,
                params: t4.params,
                slots: frame_slots(t4),
            });
        }
        Ok(out)
    }
}

impl super::engine::FrameSource for SvFrameExpander {
    fn frames(
        &self,
        phonemes: &[PhonemeRecord],
        preset: &super::presets::PersonalityPreset,
        _params: &super::param::EngineParams,
    ) -> Result<Vec<Frame>, String> {
        // The preset's w16 seed (ctx+0x5a, the big-flag duration percent)
        // is the personality coupling the frame stage carries — the rest
        // of the preset/param interaction (rate/tempo scaling, the fn+0x08
        // ctx fields) still rides the block-target decode
        // [VERIFY-block-targets]; the duration/frame law itself is
        // complete.
        self.expand(phonemes, preset)
    }
}

// ======================================================================
// The duration→time law (ticket B4): how the fn+0x04 millisecond values
// become PLAYED time. This is the law behind the ENGINE's
// GetSpeechDuration cell (MAIN16 seg 1158 fn44 @0x2f79 — a plain reader
// of the ParaToken +0x88 cell; the SV layer filled it), i.e. how a
// HH-shaped player self-paces a clone-voiced play.
// ======================================================================

/// fn+0x08's per-event duration byte (the WRITE law, SVENG32
/// 0x1c205ca0-0x1c205cb8, disasm-verified 2026-11-02):
///
/// ```text
/// ax = word[ctx+0x44]         ; the rate word (SVSetRate / preset w2)
/// shr ax, 1                   ; halve
/// cmp ax, 1 / ja / mov ax, 1  ; max(1, ·)  (unsigned)
/// mov byte[ev+0xa], al        ; BYTE store — rate ≥ 512 wraps like
///                             ; the binary
/// ```
///
/// The engine's own per-frame timing wobbles the byte around this seed
/// (the fn+0x08 frame law writes the byte per frame — see the rendered
/// streams: 72..84 at rate word 150); this function is the seed, not
/// the per-frame value. Rate word 150 → 75; 300 (2×) → 150.
#[must_use]
pub fn event_dur_byte(rate_word: i16) -> u8 {
    let half = ((u16::try_from(rate_word).unwrap_or(0) >> 1) & 0xff) as u8;
    half.max(1)
}

/// The per-event segment length N in CORE samples (SVctl32
/// .text+0x69f0-0x6a12, disasm-verified 2026-11-02) — the READ law the
/// sample loop applies to each event's own +0x0a byte:
///
/// ```text
/// eax = dword[WORK+0x48]      ; the core rate — 8000 or 11025 only
///                             ; (SV-param sync 0x1c0105cc-0x1c0105e3;
///                             ; 22050 doubles the OUTPUT units, the
///                             ; core stays 11025)
/// mul word[0x1c01512c]        ; ×150  (word @ file 0x1352c)
/// div word[0x1c01512e]        ; ÷60   (word @ file 0x1352e)
/// cx = max(1, byte[ev+0xa]) << 1
/// div cx                      ; dx zeroed first (0x1c006a01) — unsigned
/// N = q2 >> 1                 ; shr ax,1 (0x1c006a0f)
/// ```
///
/// Every division truncates; this helper keeps the same order and
/// truncation. Byte 75 (rate 150) → N 91 @11025; byte 150 (rate 300,
/// 2×) → N 45.
#[must_use]
pub fn event_sample_count(core_rate: u32, dur_byte: u8) -> usize {
    let dur = u32::from(dur_byte.max(1)); // the CTL's `cmp ax,1 / ja` floor
    let q1 = (u64::from(core_rate) * 150) / 60;
    let q2 = q1 / u64::from(dur * 2);
    (q2 >> 1) as usize
}

/// The played (audible) 16-bit WORD count of one rendered utterance —
/// `CtlRenderer::render_events`' walk law without the sampling:
///
/// - the utterance init parks the cursor at `[WORK+0xfa]+0x80` (index 4,
///   SVctl32 0x1c0063a9-0x1c0063b4) and the per-event fetch PRE-ADVANCES
///   (`esi = [0xfe]+0x20` … `[0xfe] = esi`, 0x1c0069c4-0x1c0069ea), so
///   the first candidate is event index 5 — the first five written
///   events never play;
/// - each played event contributes `N = event_sample_count(core_rate,
///   ev.dur)` words — the event's OWN +0x0a byte (`movzx cx,
///   byte[esi+0xa]`, 0x1c006a04; fn+0x08 writes it per frame, so N
///   varies within an utterance); 16-bit output is one word per core
///   sample (.text+0x685b+);
/// - exits: `byte[ev] == 0xff` (the driver's terminator written at
///   fn+0x08's final cursor, SVctl32 0x1c007e0f-0x1c007e25 / fetch test
///   0x1c0069cd-0x1c0069d0) or the PREVIOUS event's code in {1, 2}
///   (byte[ev-0x35], 0x1c0069d6-0x1c0069e4 — an end-silence code stops
///   playback before the next event).
#[must_use]
pub fn played_words(events: &[super::ctl::CtlEvent], core_rate: u32) -> u64 {
    let mut prev_code: Option<u8> = None;
    let mut words = 0u64;
    for ev in events.iter().skip(5) {
        if ev.row_f1 == 0xff {
            break;
        }
        if matches!(prev_code, Some(1 | 2)) {
            break;
        }
        words += event_sample_count(core_rate, ev.dur) as u64;
        prev_code = Some(ev.code);
    }
    words
}

/// The pump-buffer pad law (SVctl32 0x1c006e65-0x1c006eaa): the played
/// stream lives in 0x2000-byte timer-pump buffers (buffer_bytes()
/// 0x1c0124f9 pushes 0x2000); on exit the final buffer's tail is padded
/// with silence and the buffer is what a downstream pacer measures.
/// `words` = the played 16-bit words of the FINAL sentence; returns the
/// words after rounding the byte count up to the 0x2000 boundary.
#[must_use]
pub fn pump_padded_words(words: u64) -> u64 {
    const PUMP_BYTES: u64 = 0x2000;
    let bytes = words * 2;
    let rem = bytes % PUMP_BYTES;
    (bytes + (PUMP_BYTES - rem) % PUMP_BYTES) / 2
}

/// The 17-slot state for one frame: the static defaults from the init law,
/// zero for the dynamic slots (AV AF AH AK DI MH MW — the fn+0x08 init
/// leaves those to the per-phoneme computation [VERIFY-block-targets]).
#[must_use]
pub fn frame_slots(t4: &super::engine_tables::T4Record) -> [i16; 17] {
    let mut slots = [0i16; 17];
    for (i, (_, _, _, def)) in super::engine_tables::PARAM_SLOTS.iter().enumerate() {
        slots[i] = def.map_or(0, |v| v as i16);
    }
    // The T4 words land in the formant slots F1..F3 + the three bandwidth
    // words B1..B3 (slots 1-3, 4-6) — the value magnitudes prove the first
    // three are formants (IY: 300/2300/2850 Hz); the B-slot mapping is
    // [VERIFY-t4-param-order].
    slots[1] = t4.params[0];
    slots[2] = t4.params[1];
    slots[3] = t4.params[2];
    slots[4] = t4.params[3];
    slots[5] = t4.params[4];
    slots[6] = t4.params[5];
    slots
}

#[cfg(test)]
mod tests {
    use super::*;

    fn ctx() -> VmCtx {
        VmCtx::default()
    }

    fn window() -> WindowCtx {
        WindowCtx {
            code_m2: 0, feat_m2: 0, stress_m2: 0, flags_m2: 0,
            code_m1: 0, feat_m1: 0, stress_m1: 0, flags_m1: 0,
            code_0: 0x17, feat_0: 0, stress_0: 4, flags_0: 0,
            code_p1: 0x3c, feat_p1: 0, stress_p1: 4, flags_p1: 0,
            code_p2: 0x3d, feat_p2: 0, stress_p2: 4, flags_p2: 0,
        }
    }

    #[test]
    fn vm_duration_percent_and_accumulator() {
        // token 0x28 arg 50 -> accumulator 50; tail override makes dur 50.
        let mut c = ctx();
        run_vm(&[Token { ty: 0x28, arg: 50 }], &mut c, &[]);
        assert_eq!(c.add_accum, 50);
        // token 0x28 arg -50 halves the percent: 100 * -50/100 = -50?? The
        // binary's imul is eax=arg*old: (-50)*100/100 = -50 — then the tail
        // multiplies dur by pct... the binary's pct slot holds the NEGATIVE
        // product; `dur * pct / 100` with negative pct would negate dur and
        // the clamp floor 25 lifts it. Transcribe faithfully:
        let mut c2 = ctx();
        run_vm(&[Token { ty: 0x28, arg: -50 }], &mut c2, &[]);
        assert_eq!(c2.pct_mult, -50);
        // 0x1e terminates; unknown types skipped.
        run_vm(&[Token { ty: 0x777, arg: 9 }, Token { ty: 0x1e, arg: 0 }], &mut c, &[]);
        assert_eq!(c.add_accum, 50);
    }

    #[test]
    fn vm_token_0x32_reads_t2_37word_records() {
        // record layout: value at word index (arg*37 + 0x24/2)
        let mut t2 = vec![0u16; 128];
        t2[0x24 / 2 + 37 * 2] = 0x1234; // arg=2
        let mut c = ctx();
        run_vm(&[Token { ty: 0x32, arg: 2 }], &mut c, &t2);
        assert_eq!(c.param_5a, 0x1234);
    }

    #[test]
    fn duration_law_neutral_window_uses_the_table_interpolation() {
        // neutral stress 4 (100%), no flags: base = (100*100+50)/100 = 100
        // clamped <=170; dur = lo + (hi-lo)*100/100 = hi.
        let w = window();
        let e = DurationEntry { feature: 0, lo_ms: 60, hi_ms: 140 };
        let mut c = ctx();
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[]), 140);
        // unstressed (stress 0) halves lo: lo=60 -> 30; pct path: 100 then
        // (30*100+15)/40+25 = 100; dur = 30 + (140-30)*100/100 = 140.
        let w0 = WindowCtx { stress_0: 0, ..window() };
        let mut c0 = ctx();
        assert_eq!(expand_duration(&w0, &e, &mut c0, &[], &[]), 140);
        // stress 6 (110%): base = (110*100+50)/100 = 110
        let w6 = WindowCtx { stress_0: 6, ..window() };
        let mut c6 = ctx();
        assert_eq!(expand_duration(&w6, &e, &mut c6, &[], &[]), 60 + ((140 - 60) * 110 + 50) / 100);
    }

    #[test]
    fn duration_flags4_starts_at_130_percent() {
        // flags(B)&4 -> base=130; stress 4 pct 100 -> base 130 <=170;
        // dur = lo + (hi-lo)*130/100
        let w = WindowCtx { flags_0: 0x04, ..window() };
        let e = DurationEntry { feature: 0, lo_ms: 60, hi_ms: 140 };
        let mut c = ctx();
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[]), 60 + ((140 - 60) * 130 + 50) / 100);
    }

    #[test]
    fn tail_clamps_to_25_8000_and_applies_pct_mult() {
        // hi huge -> clamp 8000
        let w = window();
        let e = DurationEntry { feature: 0, lo_ms: 0, hi_ms: i16::MAX };
        let mut c = ctx();
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[]), 4000); // 0xfa0 = 4000 ms
        // tiny hi -> clamp floor 25
        let e2 = DurationEntry { feature: 0, lo_ms: 10, hi_ms: 11 };
        let mut c2 = ctx();
        assert_eq!(expand_duration(&w, &e2, &mut c2, &[], &[]), 25);
        // pct_mult path: token 0x28 arg -50 -> pct -50 -> dur*(-50)/100 -> floor 25
        let mut c3 = ctx();
        let e3 = DurationEntry { feature: 0, lo_ms: 100, hi_ms: 200 };
        assert_eq!(expand_duration(&w, &e3, &mut c3, &[], &[Token { ty: 0x28, arg: -50 }]), 25);
    }

    #[test]
    fn accumulator_overrides_table_duration() {
        let w = window();
        let e = DurationEntry { feature: 0, lo_ms: 100, hi_ms: 200 };
        let mut c = ctx();
        // the accumulator override rides the tail clamp: 77 stays 77
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[Token { ty: 0x50, arg: 77 }]), 77);
    }

    #[test]
    fn feat_bit20_short_circuits_to_zero() {
        // .text+0x1c20132b: feat(B) byte 2 bit 0x0010_0000 -> raw 0 (B8:
        // the slot is B's OWN feature, not B-1's)
        let w = WindowCtx { feat_0: 0x0010_0000, ..window() };
        let e = DurationEntry { feature: 0, lo_ms: 100, hi_ms: 200 };
        let mut c = ctx();
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[]), 0);
    }

    #[test]
    fn phrase_final_lengthening_is_the_pct130_law() {
        // code(B+1)==0 (utterance end after the head's 0xff transform) ->
        // pct = 130 (.text+0x1574-0x163c); flags(B)&4==0 -> pct =
        // (30*130+15)/40+25 = 97+25 = 122; base = (122*100+50)/100 = 122.
        let w = WindowCtx { code_p1: 0, ..window() };
        let e = DurationEntry { feature: 0, lo_ms: 60, hi_ms: 140 };
        let mut c = ctx();
        let d = expand_duration(&w, &e, &mut c, &[], &[]);
        assert_eq!(d, 60 + ((140 - 60) * 122 + 50) / 100);
    }

    #[test]
    fn vm_override_path_gates_on_code_b_and_feat_b() {
        // feat(B)&0x0200_0000 (byte 3 bit 1, .text+0x1c20133e) with
        // code(B)==4 -> duration := ctx.param_b4 (25 floor applies:
        // param_b4=0 -> floor 25)
        let w = WindowCtx { feat_0: 0x0200_0000, code_0: 4, ..window() };
        let e = DurationEntry { feature: 0, lo_ms: 100, hi_ms: 200 };
        let mut c = ctx();
        c.param_b4 = 9;
        // the override passes the common tail: 9 hits the 25 ms floor
        assert_eq!(expand_duration(&w, &e, &mut c, &[], &[]), 25);
        // code(B)==0x1b falls through to the chain (hi wins)
        let w2 = WindowCtx { feat_0: 0x0200_0000, code_0: 0x1b, ..window() };
        let mut c2 = ctx();
        c2.param_b4 = 9;
        assert_eq!(expand_duration(&w2, &e, &mut c2, &[], &[]), 200);
    }

    #[test]
    fn token_parse_shape() {
        let mut bytes = Vec::new();
        bytes.extend_from_slice(&0x28u16.to_le_bytes());
        bytes.extend_from_slice(&30i16.to_le_bytes());
        bytes.extend_from_slice(&[0, 0]);
        bytes.extend_from_slice(&0x1eu16.to_le_bytes());
        bytes.extend_from_slice(&[0, 0, 0, 0]);
        let toks = parse_tokens(&bytes).unwrap();
        assert_eq!(toks, vec![Token { ty: 0x28, arg: 30 }]);
        assert!(parse_tokens(&[0u8; 3]).is_none());
        let unterminated = {
            let mut b = vec![0u8; 6];
            b[0..2].copy_from_slice(&0x28u16.to_le_bytes());
            b
        };
        assert!(parse_tokens(&unterminated).is_none());
    }

    #[test]
    fn stress_percent_table_is_the_binary_mapping() {
        // jump targets: s0 100, s1 90, s2 93, s3 96, s4 100, s5 100, s6 110,
        // s7 120, s8 130, s9 140 (stores @0x1c2014a4..0x1c201504)
        assert_eq!(STRESS_PERCENT, [100, 90, 93, 96, 100, 100, 110, 120, 130, 140]);
    }

    #[test]
    fn record_stride_constant_is_the_walking_law() {
        assert_eq!(RECORD_STRIDE, 0x1a);
        let _ = std::mem::size_of::<PhonemeRecord>();
    }
}

#[cfg(test)]
mod g2_hand_trace {
    //! G2 — the decomp-annotation fallback gate (ticket scope 4): three
    //! phonemes hand-traced through the fn+0x04 law, every arithmetic step
    //! against the disasm. The token streams are runtime-built by the
    //! text→phoneme stage ([VERIFY-streams], module docs), so each trace
    //! runs the EMPTY stream — the binary's own path when `[B+0x00]` is
    //! null (VM entry `test ebx,ebx; je`, .text+0x1268-0x1274). The
    //! [VERIFY-pending-oracle] item is the stream construction, NOT this law.
    use super::*;
    use crate::sv::engine_tables::{T1_FEATURES, T4_PHONEMES};

    fn rec(code: u16, stress: u16) -> PhonemeRecord {
        crate::sv::phonemize::record_with(code, stress)
    }

    fn end_rec() -> PhonemeRecord {
        let mut raw = [0u8; RECORD_STRIDE];
        raw[crate::sv::record::field::CODE] = 0xff;
        PhonemeRecord::from_raw(&raw)
    }

    fn pad() -> PhonemeRecord {
        rec(0, 0)
    }

    fn entry_for(code: u16) -> DurationEntry {
        // B8: the interpolation row = the record's OWN code
        // (.text+0x1c201920-0x1c201934)
        let t = t4_record(code);
        DurationEntry { feature: t.feature, lo_ms: t.lo_ms, hi_ms: t.hi_ms }
    }

    /// Traces one record B through the law, returning (duration, final pct,
    /// base before the hi/lo interpolation) for the assertions.
    fn trace(ring: &[PhonemeRecord], b: usize) -> (i32, i32, i32) {
        let w = WindowCtx::from_records([&ring[b - 2], &ring[b - 1], &ring[b], &ring[b + 1], &ring[b + 2]]);
        let entry = entry_for(ring[b].code);
        let mut vm = VmCtx::default();
        let d = expand_duration(&w, &entry, &mut vm, &[], &[]);
        (d, vm.pct_mult, entry.hi_ms as i32)
    }

    #[test]
    fn g2_hand_traced_three_phonemes() {
        // "cafe" = K AE F EY4 over the padded ring [pad, pad, K, AE, F, EY, end, end].
        // B8/B10 re-trace: every value re-derived from the instruction-level
        // disassembly of fn+0x04 (SVENG32 .text+0x1c2010d0..0x1c201a4d) —
        // own-row interpolation, feat(B) early exits/override trigger, the
        // feat(B+1) override slots, the 0.5 factors, the feat(B-1) +25.
        let ring = [
            pad(), pad(), rec(0x54, 4), rec(0x0f, 4), rec(0x43, 4), rec(0x1f, 4), end_rec(), end_rec(),
        ];

        // ---- trace 1: B = K (0x54), b=2.
        // - exits: feat_0 = T1[K] = 0x0140_0802: & 0x0010_0000 = 0,
        //   & 0x0200_0000 = 0 → the chain runs (the port's old K=0 law
        //   rode the feat(B-1) pad test — the binary has no such test).
        // - base: pct STRESS[4]=100 → 100; stress 4 ≠ 0 → the override
        //   block on feat(B+1) = T1[AE] = 0x1800_0004: none of the B8
        //   slots (0x2000_0000/0x1000&!0x4000&0x0800_0000/0x0080_0000/
        //   0x8000/0x0100_0000) fire → pct 100; flags&4=0 → pct = 100 →
        //   base = 100.
        // - feat_0 & 2 = 2 → the 0x1684 branch: code(B-1) = 0 (pad) not
        //   > 8; the 0x41 laws skip; feat_0 & 0x1000 = 0; stress ≥ 3 →
        //   base = 100.
        // - interpolation: entry = T4[0x54] = K (lo 40, hi 80), stress ≠ 0
        //   → dur = 40 + ((80-40)×100+50)/100 = 80.
        // - +25: feat_0 & 4 = 0 → skip. big_flag = 0 → the 0x5a gate skips.
        //   finish: 80.
        let (d, _, _) = trace(&ring, 2);
        assert_eq!(d, 80, "K: own-row interpolation 40..80 at base 100 (the engine ring: K 62 ms — the delta is the +0x16 flag law, see the B8 readout)");

        // ---- trace 2: B = AE (0x0f), b=3.
        // - big_flag = T1[AE] & 0x1000_0000 ≠ 0 → base 60 → 51 (0.85).
        // - override block (feat(B+1) = T1[F] = 0x1402): byte1&0x1000 set
        //   but byte3&0x0800_0000 clear → no 150; others miss → pct 100.
        // - entry = T4[0x0f] = AE (lo 80, hi 230): dur = 80 + ((150)×51+50)/100
        //   = 80 + 77 = 157.
        // - +25 (B10): feat(B-1) = T1[K(0x54)] = 0x0140_0802 — byte 3 bit
        //   SET (the scratch slot 0x1c25650c holds the head-loaded
        //   feat(B-1); .text+0x1c2019b6) → 157 + 25 = 182.
        // - B9: the tail gate multiplies by param_5a = the ctx default 100
        //   (SVctl32 0x1c010643; code(B)-slot test 0x1c2019cd) → 182 ×
        //   100/100 = 182. The B8 "floor 25" reading rode param_5a = 0.
        let (d, _, _) = trace(&ring, 3);
        assert_eq!(d, 182, "AE: 157 law + 25 (feat(B-1) = K, byte-3 bit) = 182, gate x100/100");

        // ---- trace 3: B = F (0x43), b=4 — the positive path:
        // - big_flag = 0; base = 100; stress 4 → override block on
        //   feat(B+1) = T1[EY] = 0x1804_0004 → no slot fires → pct 100.
        // - feat_0 & 2 = 2 → code(B-1) = 0x0f > 8 → base = 85.
        //   (the other 0x1684 laws: feat_0 & 0x1000 = 0x1402 & 0x1000 set
        //   but flags&4 = 0 → the 1.5× law skips.)
        // - interpolation: entry = T4[0x43] = F (lo 80, hi 100) →
        //   dur = 80 + ((20)×85+50)/100 = 80 + 17 = 97.
        // - +25: feat_0 & 4 = 0 → skip. finish: 97.
        let (d, _, _) = trace(&ring, 4);
        assert_eq!(d, 97, "F: 0.85 law (code(B-1)>8) then own-row 80..100 at 85% = 97 ms");
        assert_eq!((97 + 4) >> 3, 12, "frames = (dur+4)>>3 (fn+0x08 .text+0x4a5c)");

        // ---- trace 4: B = EY (0x1f, stress 4), b=5, the phrase-final path:
        // - from_records: code_p1 = 0xff → the FULL silence init
        //   (.text+0x1188): code_p1 := 0, feat_p1 := 0x10_0000, feat_p2 := 0x10_0000.
        // - big_flag = T1[0x1f] & 0x1000_0000 ≠ 0 → TRUE → base 60 → 51.
        // - override chain: feat_p1 = 0x10_0000, code_p1 = 0 → pct = 130.
        // - flags&4 == 0 → pct = (30×130+15)/40 + 25 = 122. base = 62.
        // - interpolation: entry = T4[0x1f] = EY (lo 100, hi 190) →
        //   dur = 100 + ((90)×62+50)/100 = 100 + 56 = 156.
        // - +25: feat_m2 = T1[AE] = 0x1800_0004 bit24 = 0 → skip.
        // - big && code(B) = 0x1f ∉ {0x17,0x18} → the 0x5a gate ×
        //   param_5a (the ctx default 100) = 156. (B8's "floor 25" rode
        //   param_5a = 0.)
        let (d, _, _) = trace(&ring, 5);
        assert_eq!(d, 156, "EY: 130% phrase-final + 62% base = 156 ms, gate x100/100 = 156");

        // sanity on the extracted rows the traces rely on:
        assert_eq!(T4_PHONEMES[0x43].lo_ms, 80);
        assert_eq!(T4_PHONEMES[0x43].hi_ms, 100);
        assert_eq!(T4_PHONEMES[0x0f].lo_ms, 80);
        assert_eq!(T4_PHONEMES[0x0f].hi_ms, 230);
        assert_eq!(T4_PHONEMES[0x54].lo_ms, 40);
        assert_eq!(T4_PHONEMES[0x1f].lo_ms, 100);
        assert_eq!(T4_PHONEMES[0x1f].hi_ms, 190);
        assert_eq!(T1_FEATURES[0], 0x0410_0000);
        assert_eq!(T1_FEATURES[0x43], 0x1402);
        assert_eq!(T1_FEATURES[0x54], 0x0140_0802);
    }
}

#[cfg(test)]
mod duration_law_tests {
    //! B4 — the duration→time law against the binary's arithmetic (the
    //! disassembly each assertion cites is reproduced in the helper docs).

    use super::{event_dur_byte, event_sample_count, played_words, pump_padded_words};
    use crate::sv::ctl::CtlEvent;

    /// (11025·150/60) = 27562 is the q1 the binary's DIV chain runs.
    #[test]
    fn event_sample_count_is_the_ctl_div_chain() {
        // dur = max(1, byte[ev+0xa]); N = ((fs·150/60)/(dur·2))>>1.
        assert_eq!(event_sample_count(11025, 75), 91, "27562/150=183, 183>>1");
        assert_eq!(event_sample_count(11025, 77), 89, "rate word 155 → byte 77: 27562/154=179, 179>>1");
        assert_eq!(event_sample_count(11025, 150), 45, "2× rate halves N");
        assert_eq!(event_sample_count(8000, 75), 66, "20000/150=133, 133>>1");
        assert_eq!(event_sample_count(11025, 10), 689, "27562/20=1378, >>1");
        assert_eq!(event_sample_count(11025, 250), 27, "27562/500=55, 55>>1");
        assert_eq!(event_sample_count(11025, 1), 6890, "27562/2=13781, >>1");
        assert_eq!(event_sample_count(11025, 0), 6890, "the CTL floors byte 0 to dur 1");
    }

    /// The fn+0x08 WRITE law: al = max(1, (u16)rate >> 1), byte store.
    #[test]
    fn event_dur_byte_is_the_rate_halving_store() {
        assert_eq!(event_dur_byte(150), 75);
        assert_eq!(event_dur_byte(155), 77, "the Win16 Male row w2");
        assert_eq!(event_dur_byte(300), 150, "2× rate doubles the seed");
        assert_eq!(event_dur_byte(20), 10);
        assert_eq!(event_dur_byte(500), 250);
        assert_eq!(event_dur_byte(1), 1, "1>>1 = 0 → the max(1) floor");
        assert_eq!(event_dur_byte(1024), 1, "512&0xff = 0 → the byte-store wrap");
        assert_eq!(event_dur_byte(-3), 1, "negative → u16 0 → floor 1");
    }

    fn ev(code: u8, dur: u8) -> CtlEvent {
        CtlEvent { code, dur, ..CtlEvent::default() }
    }

    #[test]
    fn played_words_walks_from_index_five() {
        // 5 written events: the playhead's first candidate (index 5) is
        // the terminator — nothing plays (0x1c0063a9 + 0x1c0069c4).
        let five: Vec<CtlEvent> = (0..5).map(|_| ev(0x0f, 75)).collect();
        assert_eq!(played_words(&five, 11025), 0);
        // 5 events + terminator at index 5 → 0; 10 + terminator → 5 × N.
        let with_term_6: Vec<CtlEvent> = five
            .iter()
            .copied()
            .chain(std::iter::once(CtlEvent { row_f1: 0xff, ..CtlEvent::default() }))
            .collect();
        assert_eq!(played_words(&with_term_6, 11025), 0);
        let ten: Vec<CtlEvent> = (0..10)
            .map(|_| ev(0x0f, 75))
            .chain(std::iter::once(CtlEvent { row_f1: 0xff, ..CtlEvent::default() }))
            .collect();
        assert_eq!(played_words(&ten, 11025), 5 * 91);
        // the per-event byte rides through: durs 150 → 5 × 45.
        let ten_fast: Vec<CtlEvent> = (0..10)
            .map(|_| ev(0x0f, 150))
            .chain(std::iter::once(CtlEvent { row_f1: 0xff, ..CtlEvent::default() }))
            .collect();
        assert_eq!(played_words(&ten_fast, 11025), 5 * 45);
        // mixed bytes: the walk sums each event's OWN N (0x1c006a04).
        // 11 events cycling durs [75,77,150] → played idx 5..10 =
        // [150,75,77,150,75,77] → 45+91+89+45+91+89.
        let mixed: Vec<CtlEvent> = [75u8, 77, 150]
            .iter()
            .cycle()
            .take(11)
            .map(|&d| ev(0x0f, d))
            .chain(std::iter::once(CtlEvent { row_f1: 0xff, ..CtlEvent::default() }))
            .collect();
        assert_eq!(played_words(&mixed, 11025), 45 + 91 + 89 + 45 + 91 + 89);
    }

    #[test]
    fn played_words_stops_on_prev_end_silence_code() {
        // byte[ev-0x35] (the PREVIOUS event's +0x0b code) in {1,2} ends
        // playback AFTER that previous event renders (0x1c0069d6-0x1c0069e4).
        let mut events: Vec<CtlEvent> = (0..6).map(|_| ev(0x0f, 75)).collect();
        events.push(ev(2, 75)); // index 6 renders, then stops the walk
        events.extend((0..4).map(|_| ev(0x0f, 75)));
        events.push(CtlEvent { row_f1: 0xff, ..CtlEvent::default() });
        // candidates: index 5 plays (prev None), index 6 (code 2) plays,
        // index 7 exits on prev code 2 → 2 × N (0x1c0069d6-0x1c0069e4).
        assert_eq!(played_words(&events, 11025), 2 * 91);
    }

    #[test]
    fn pump_pad_rounds_words_to_the_0x2000_byte_buffer() {
        assert_eq!(pump_padded_words(1), 4096);
        assert_eq!(pump_padded_words(4096), 4096, "exact fit pads nothing");
        assert_eq!(pump_padded_words(4097), 8192);
        // the cafe hand trace: 27 played events × 91 = 2457 words = 4914 B
        // → one full pump buffer (SVctl32 0x1c006e65-0x1c006eaa).
        assert_eq!(pump_padded_words(2457), 4096);
    }
}
