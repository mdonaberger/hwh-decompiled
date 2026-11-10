//! The sentence contour pass — SVctl32 0x1c00f460 and the stream areas it
//! shapes. This is the pitch-contour ANCHOR SOURCE for style-0 voices: the
//! reader (0x1c203ae0, `pitch_reader`) consumes the c8/cc/d0/dc byte areas
//! it leaves behind; with the arenas flat (phase-1 fill only) every anchor
//! lands at the neutral 110 arg and styled voices render monotone.
//!
//! Law spec (every statement with its proving address, SVctl32 .text unless
//! noted). Pipeline position (driver block 0x1c0059d8-0x1c005ab5, ctx in
//! ebp): ring build 0x1c006f70 → flag passes 0x1c00ea80/0x1c00ecb0 →
//! allocator 0x1c00f200 (0x1c005a23) → the e0/dc/e4 writers 0x1c00eea0
//! (0x1c005a4d) → **this pass** (0x1c005a56) → VM dispatch 0x1c00e930 →
//! event alloc 0x1c00e970 → the fn08 record walk with the reader
//! 0x1c007d90 (0x1c005a88) → interp 0x1c00f3e0 → smoothing ×2 0x1c0104d0
//! → prep 0x1c00e390.
//!
//! Arena (allocator 0x1c00f200, law note §5): eight (n+3)-byte zeroed
//! areas at ctx+0xc4, pointers +0xc8/+0xcc/+0xd0/+0xd4/+0xd8/+0xdc/+0xe4/
//! +0xe0, `byte[area+n] = 0xff` (0x1c00f2bd-0x1c00f307), `word[ctx+0xc2]`
//! = n (the flagged-record count). State words: +0xe8 utterance index,
//! +0xea stressed-slot count, +0xec walked-byte count, +0xf0 first-stress
//! offset, +0xf2 last-stress offset, +0xf4 voiced fraction (all per
//! utterance, reset by the pre-scan 0x1c00f550). The arena BASE pointers
//! advance by +0xec per utterance (0x1c00f565-0x1c00f5c2) so a sentence's
//! utterances share one arena; the port renders one utterance per call, so
//! the advance is a no-op here and d4/d8 start at zero ([VERIFY-sentence-
//! arena-advance] for the multi-utterance WAV path).
//!
//! Stage order per utterance (0x1c00f460 body 0x1c00f47c-0x1c00f4ff):
//! pre-scan 0x1c00f550 → (stressed != 0) A 0x1c00f650, B 0x1c00f6b0,
//! C 0x1c00f8a0, D 0x1c00fa10 → E 0x1c00fd50 (unconditional) → the fill +
//! cascade 0x1c00fdf0, whose loop tail FALLS THROUGH into the tail pass
//! 0x1c010200 (no call sites — it is the fill's exit path) → the pursuit
//! pass 0x1c0102f0. The reader then eats c8/cc/d0/dc.
//!
//! Ground truth: `.omc/org/20261103-0847/evidence/engine_streams/` (the
//! winedbg A/B/C snapshots — post-allocator / post-writers / final) and
//! the captured event tables' pitch columns.

use super::record::PhonemeRecord;

/// The eight stream areas + the sentence-state words (one utterance).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ContourArena {
    /// +0xc8 area: the A-side bytes (the reader's `A = 2 × byte`).
    pub c8: Vec<u8>,
    /// +0xcc area: the B-side bytes (the shaped TARGETS the cascade splits).
    pub cc: Vec<u8>,
    /// +0xd0 area: the C-side bytes.
    pub d0: Vec<u8>,
    /// +0xd4 area: the sentence-memory A side (the cascade's `cc − d4`).
    pub d4: Vec<u8>,
    /// +0xd8 area: the sentence-memory C side (the cascade's `cc − d8`).
    pub d8: Vec<u8>,
    /// +0xdc area: the mode bits (reader `mode = (byte & 0x70) >> 1`).
    pub dc: Vec<u8>,
    /// +0xe4 area: the per-slot flag-pair bytes (stage B/E tail gates).
    pub e4: Vec<u8>,
    /// +0xe0 area: the stress/voicing ramp (reader slot bytes).
    pub e0: Vec<u8>,
    /// +0xe8 (0x1c00f5a0 `inc` per utterance).
    pub utterance: u16,
    /// +0xea stressed-slot count (0x1c00f5ee).
    pub stressed: u16,
    /// +0xec walked-byte count (0x1c00f617).
    pub walked: u16,
    /// +0xf0 first-stress offset (0x1c00f602).
    pub first_stress: u16,
    /// +0xf2 last-stress offset (0x1c00f610).
    pub last_stress: u16,
    /// +0xf4 voiced fraction, (count+4)/3 at exit (0x1c00f5e2/0x1c00f62a).
    pub voiced: u16,
}

/// The binary's `(k*v + 50) idiv 100` idiom family: the `lea/imul/neg/sub
/// 0x32; cdq; idiv [esp+K]` chains fold to a scaled, round-half-toward-+
/// division with TRUNCATED signed semantics.
#[inline]
fn idiv100(k: i32, v: i32) -> i32 {
    (k * v + 50) / 100
}

/// The binary's `cdq; sub eax,edx; sar eax,1` — signed division by 2
/// rounding toward zero.
#[inline]
fn div2(v: i32) -> i32 {
    v / 2
}

/// Byte-area load with the binary's zero-extension (`xor eax,eax; mov
/// al,[mem]`).
#[inline]
fn zx(a: &[u8], k: usize) -> i32 {
    i32::from(a[k.min(a.len() - 1)])
}

/// The allocator 0x1c00f200: eight (n+3) zero areas, `[area+n] = 0xff`
/// (0x1c00f2bd-0x1c00f307), the state words zeroed (0x1c00f30b-0x1c00f321).
#[must_use]
pub fn allocate(n: usize) -> ContourArena {
    let mut a = ContourArena {
        c8: vec![0; n + 3],
        cc: vec![0; n + 3],
        d0: vec![0; n + 3],
        d4: vec![0; n + 3],
        d8: vec![0; n + 3],
        dc: vec![0; n + 3],
        e4: vec![0; n + 3],
        e0: vec![0; n + 3],
        utterance: 0,
        stressed: 0,
        walked: 0,
        first_stress: 0,
        last_stress: 0,
        voiced: 0,
    };
    for area in [
        &mut a.c8, &mut a.cc, &mut a.d0, &mut a.d4, &mut a.d8, &mut a.dc, &mut a.e4, &mut a.e0,
    ] {
        area[n] = 0xff;
    }
    a
}

/// Walk A/B of the e0/dc ramps + the e4 seed — lifted verbatim from
/// `pitch_reader::build_contour_streams` (0x1c00eee0 / 0x1c00efa0 /
/// 0x1c00f150) so the melody pass and the reader see the same bytes, plus:
/// - 0x1c00f0b0 (driver 0x1c00eea0 third call): `e4[k] |= 1` for the n
///   slots (loop count = word[+0xc2], 0x1c00f0c6-0x1c00f0d3);
/// - 0x1c00f0e0 (fourth call): `cl = 4/8` by the utterance-class word
///   (`word[ctx+0xe]` → iface table 26·w−0x5c, 0x1c00f0e8-0x1c00f110),
///   `e4[n-1] |= cl`, then the backward walk ORs `cl` into e4[k−1] while
///   the e0 byte lacks 0x80 (0x1c00f129-0x1c00f13d). The class word is
///   plain-text inert in the captures ([VERIFY-t2-class-word] — the gate
///   words' e4 bytes carry the |1 seed only).
pub fn seed_arena(a: &mut ContourArena, records: &[PhonemeRecord], class_word: u16) {
    let n = a.c8.len() - 3;
    // ---- Walk A — 0x1c00eee0 (verbatim from pitch_reader) ----
    // the feature dwords ride the sentence-row table
    // dword[[rec+8]+0x1c][code] — CAPTURE-PINNED to 0x1c24c010 =
    // T1_FEATURES (stage banana a_head, t1rec_base; 0x1c00ef10-0x1c00ef36
    // tests byte3&4 / byte2&8 on THAT table — the 0x80 voiced ORs land
    // exactly where it says, e.g. the slots before the 0x04 marker)
    let feat_of = |r: &PhonemeRecord| -> u32 {
        super::engine_tables::t1_feature(u32::from(r.code))
    };
    let mut cur: usize = 0;
    for (i, r) in records.iter().enumerate() {
        if r.code == super::record::CODE_END {
            break;
        }
        let feat = feat_of(r);
        if feat & 0x0400_0000 != 0 {
            if cur > 0 {
                a.e0[cur - 1] |= 0x80;
                if feat & 0x0008_0000 != 0 {
                    a.e0[cur - 1] |= 0x40;
                }
            }
        } else if r.flags & 0x80 != 0 && cur < n {
            if r.flags & 0x20 != 0 {
                let mut j = i;
                let mut stress = r.stress & 0xf;
                let mut flags = r.flags;
                while stress == 0 && j + 1 < records.len() {
                    j += 1;
                    let nx = &records[j];
                    if nx.code == super::record::CODE_END {
                        break;
                    }
                    stress = nx.stress & 0xf;
                    flags = nx.flags;
                }
                let mut v = (i32::from(stress) * 13) / 9;
                if flags & 0x40 != 0 {
                    v += 2;
                }
                if v > 4 {
                    a.e0[cur] |= 0x20;
                }
                a.e0[cur] |= v as u8;
            }
            cur += 1;
        }
    }
    // ---- Walk B — 0x1c00efa0 (verbatim) ----
    let mut eb: isize = -1;
    let mut ed: isize = -1;
    let mut latch_800 = false;
    for r in records.iter() {
        if r.code == super::record::CODE_END {
            break;
        }
        if latch_800 && eb >= 0 && (eb as usize) < n {
            a.e0[eb as usize] |= 0x10;
        }
        if r.flags & 0x80 != 0 {
            eb += 1;
            ed += 1;
        }
        let ds = usize::try_from(ed.max(0)).unwrap_or(0);
        if ds < n {
            if r.code == 4 {
                a.dc[ds] |= 0x90;
            }
            if r.flags & 0x800 != 0 {
                latch_800 = true;
                a.dc[ds] |= 0x02;
            } else if r.flags & 0x1000 != 0 {
                latch_800 = false;
                a.dc[ds] |= 0x0e;
            }
        }
    }
    // ---- 0x1c00f0b0: the e4 |1 seed ----
    for k in 0..n {
        a.e4[k] |= 1;
    }
    // ---- 0x1c00f0e0 (fourth call): `cl = 4/8` by the utterance-class word
    //   (`word[ctx+0xe]` → the ring-relative table 26·w−0x5c, 0x1c00f0e8-
    //   0x1c00f110), `e4[n-1] |= cl`, THEN THE BACKWARD WALK (0x1c00f133-
    //   0x1c00f13d, MISSING from the L12-era port): OR cl into e4[k−1]
    //   while the e0 byte LACKS 0x80 — stop at the first 0x80. The class
    //   word 26 sentence pins it: e4 = 01 01 01 01 09 09 (the |8 covers
    //   e4[5] AND e4[4]; e0[3] = 0x80 stops the walk). The class word 4
    //   → cl = 0 → the walk is inert (the gate words' e4 = |1 only).
    // class_word = the MARKER record's code (see the caller): the
    // ring-relative read word[ring + 26·w − 0x5c] lands on it. The maps
    // key on the code: 1 (the '.' terminator) → cl 4, 2 (the '?') → cl 8.
    let lookup = class_word;
    let cl: u8 = match lookup {
        1 => 4,
        2 => 8,
        _ => 0,
    };
    if cl != 0 && n > 0 {
        a.e4[n - 1] |= cl;
        let mut k = n - 1;
        while k > 0 && a.e0[k - 1] & 0x80 == 0 {
            k -= 1;
            a.e4[k] |= cl;
        }
    }
    fixups_150(a, lookup);
    // THE WRITER TAIL BYTES (the final arenas, runs 20261104-1129 +
    // 20261104-1727 + the seal/lilly arena captures): e0[n+1] = 0x3b − n
    // (lilly 0x35@n+1, mhv 0x32@n+1, osama 0x30@n+1, seal 0x2b@n+1,
    // banana 0x38@n+1, hello 0x39@n+1 — six captures, one law) and
    // e4[n+2] = 0x80 (e4 = [01… ff 00 80] at [n, n+1, n+2] in the lilly,
    // mhv and seal captures — the 0x80 rides TWO past the 0xff marker).
    if a.e0.len() > n + 1 {
        a.e0[n + 1] = (0x3b_usize.saturating_sub(n)) as u8;
    }
    if a.e4.len() > n + 2 {
        a.e4[n + 2] = 0x80;
    }
}

/// The 0x1c00f150 fixups (full decode): `dl = e4[n−1] & 0xc`; the
/// class-word lookup `di`; `di == 4 → e0[n−1] |= 0x40`; then the slot
/// walk k = 0..n: a stressed e0 byte remembers `esi = &dc[k]`; an e0
/// byte with 0x40 → `dc[k] |= 0xb0` and, if a stressed slot was
/// remembered, `dc[esi] = (dc[esi] & 0xf4) | 4` (esi cleared). After the
/// walk: `dl != 0 → dc[n−1] &= 0x0f`; `dl == 4 → dc[n−1] |= 0x80`;
/// `di == 1 → dc[n−1] = 0`.
pub fn fixups_150(a: &mut ContourArena, lookup: u16) {
    let n = a.c8.len() - 3;
    if lookup == 4 && n > 0 {
        a.e0[n - 1] |= 0x40;
    }
    let dl = if n > 0 { a.e4[n - 1] & 0xc } else { 0 };
    let mut remembered: Option<usize> = None;
    for k in 0..n {
        if a.e0[k] & 0x20 != 0 {
            remembered = Some(k);
        }
        if a.e0[k] & 0x40 != 0 {
            a.dc[k] |= 0xb0;
            if let Some(rk) = remembered.take() {
                a.dc[rk] = (a.dc[rk] & 0xf4) | 4;
            }
        }
    }
    if n > 0 {
        if dl != 0 {
            a.dc[n - 1] &= 0x0f;
        }
        if dl == 4 {
            a.dc[n - 1] |= 0x80;
        }
        if lookup == 1 {
            a.dc[n - 1] = 0;
        }
    }
}

/// The pre-scan 0x1c00f550 (driver 0x1c00f466/0x1c00f4f5): advance the
/// arena pointers by word[+0xec] (the previous segment's walked count —
/// the caller passes the SUMMED cursor base; the first call runs at base 0
/// where the allocator had zeroed +0xec), reset the state words,
/// `inc word[+0xe8]` (0x1c00f5a0), then walk the e0 bytes from `base` until
/// one carries 0x40 (0x1c00f5da-0x1c00f621): 0x80 → voiced++, 0x20 →
/// stressed++ (+ first/last-stress offsets, with the +0xf0 one-shot only
/// on the FIRST stressed byte, 0x1c00f5f5-0x1c00f602), +0xec per byte
/// (0x1c00f617), and on the 0x40 byte `voiced = (voiced + 4) / 3`
/// (0x1c00f62a-0x1c00f638). Returns FALSE only when the byte AT `base` is
/// the 0xff terminator (0x1c00f5cb-0x1c00f5d4 — the driver exits); a
/// segment whose walk reaches the terminator COUNTS it (0xff carries
/// 0x40|0x20|0x80) and ends the walk, like any 0x40 byte.
pub fn prescan(a: &mut ContourArena, base: usize) -> bool {
    a.stressed = 0;
    a.walked = 0;
    a.first_stress = 0;
    a.last_stress = 0;
    a.voiced = 0;
    a.utterance += 1; // 0x1c00f5a0
    let n = a.c8.len() - 3;
    // 0x1c00f5cb: the start-of-segment terminator test — return 0.
    if a.e0[base.min(n + 2)] == 0xff {
        return false;
    }
    let mut first = true;
    let mut k = base;
    loop {
        let b = a.e0[k.min(n + 2)];
        if b & 0x80 != 0 {
            a.voiced += 1; // 0x1c00f5e2
        }
        if b & 0x20 != 0 {
            a.stressed += 1; // 0x1c00f5ee
            if first {
                a.first_stress = a.walked; // 0x1c00f5f5-0x1c00f602 (edx one-shot)
                first = false;
            }
            a.last_stress = a.walked; // 0x1c00f609-0x1c00f610
        }
        a.walked += 1; // 0x1c00f617
        if b & 0x40 != 0 {
            a.voiced = ((i32::from(a.voiced) + 4) / 3) as u16; // 0x1c00f62a-0x1c00f638
            return true;
        }
        k += 1;
        if k > n {
            return true; // belt-and-braces; the 0xff at [n] carries 0x40
        }
    }
}

/// Stage A — 0x1c00f650: the sentence-declination seed byte into
/// `cc[first_stress]` (0x1c00f68d-0x1c00f69d):
/// `v = (6 − utterance)·voiced − 4·utterance + 0x3d` (0x1c00f659-0x1c00f676),
/// clamped to [0x3e, 0x48] (0x1c00f679-0x1c00f688).
pub(crate) fn stage_a(a: &mut ContourArena) {
    let e8 = i32::from(a.utterance);
    let f4 = i32::from(a.voiced);
    let v = ((6 - e8) * f4 - 4 * e8 + 0x3d).clamp(0x3e, 0x48); // 0x1c00f679-0x1c00f688 — THE CONSTANT PINNED (round 119): the round-116 STAGED post-B capture ("a memorable misunderstanding", e8=1/f4=2) shows cc[f0] = 0x44 = A(0x43 = 5·2−4+0x3d) + the second half's +1; the 0x3e reading would give 0x45. The old lilyFILL h1 note ("0x3f with e8=1/f4=1") is superseded — its state-word reading was off by one voiced count. 0x3d is law, byte-gated by every event table's pitch column.
    let idx = usize::from(a.first_stress);
    if idx < a.cc.len() {
        a.cc[idx] = v as u8; // 0x1c00f69d
    }
}

/// Stage B — 0x1c00f6b0: the intra-word ramp across the stressed slots.
/// Tail pick (0x1c00f6bd-0x1c00f6e2): `(e4[walked−1] & 0xc) == 8 → 0x3f,
/// else 0x37` (the `sub al,8; cmp al,1; sbb eax,eax; and eax,8` form: only
/// the bare-8 residue sets CF). Runs only when stressed > 1
/// (0x1c00f6e5-0x1c00f6ec). Head: `acc = cc[f0] << 2`;
/// `step = ((cc[f0] − tail) << 2) / stressed` (0x1c00f703-0x1c00f715,
/// quarter-unit scaling); `left = stressed − 1`. left ∈ {1,2} → the
/// linear walk (0x1c00f7f4-0x1c00f80f: per stressed slot, cursor-skipping
/// unstressed slots, `acc −= step`, store `cc[slot] = acc >> 2`); left ≥ 3
/// or == 0 → the asymptotic walk (0x1c00f734-0x1c00f7f2: first and last
/// legs `acc −= drop` with `drop = (115·step + 50)/100` — round 115's
/// re-decode, the ×5 leal the old decode missed — the middle loop
/// `acc −= per` with `per = step + (−(30·step + 50)/100)/(left − 2)`;
/// the last stressed slot gets `(acc − drop) >> 2` and, after one more
/// `acc −= per`, the +0xf2 slot the final `acc >> 2` — TWO stores,
/// 0x1c00f7d0-0x1c00f7ef).
/// Second half (0x1c00f811-0x1c00f88a): per walked slot, when the e0 byte
/// is stressed:
/// `cc[k] += ((10·(cc[k]−tail) + 50)/100) · ((e0[k]&0xf) − 8)` with the
/// [0x19, 0xc8] clamp (0x1c00f841-0x1c00f882).
pub(crate) fn stage_b(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    // 0x1c00f6bd-0x1c00f6e2: `al = byte[e4 + walked − 1]` — the −1 is
    // part of the binary's read (the port carried e4[walked], which
    // hit the [n] 0xff terminator byte on single-word arenas — same
    // pick by luck — and slot walked on pass 2).
    let widx = (usize::from(a.walked)).saturating_sub(1).min(a.e4.len().saturating_sub(1));
    let tail: i32 = if a.e4[widx] & 0xc == 8 { 0x3f } else { 0x37 };
    let stressed = i32::from(a.stressed);
    let f0 = usize::from(a.first_stress);
    let f2 = usize::from(a.last_stress).min(n + 2);
    if stressed > 1 {
        let head = zx(&a.cc, f0);
        let step = ((head - tail) << 2) / stressed; // 0x1c00f70c-0x1c00f715
        let left = stressed - 1; // 0x1c00f717
        let mut acc = head << 2; // 0x1c00f709
        let mut slot = f0 + 1; // esi (cc cursor; the binary's `inc esi` at
        // 0x1c00f713 — right after the step calc — starts the cursor at
        // f0+1, so each store lands ON the stressed slot: the mhv pass-1
        // fill-entry capture pins cc[3] = 0x3d (the ramp's store), not
        // cc[2] as the f0-init transcription carried)
        let mut cur = f0 + 1; // ecx = e0 + f0 + 1 (the first test skips f0)
        if left == 1 || left == 2 {
            // ---- path C (0x1c00f7f4-0x1c00f80f) ----
            let mut edi = left;
            while edi > 0 {
                // 0x1c00f7f8-0x1c00f7fe: skip until e0 bit 0x20
                loop {
                    let b = a.e0[cur.min(n + 2)];
                    cur += 1;
                    if b & 0x20 != 0 {
                        break;
                    }
                    slot += 1; // 0x1c00f80c
                }
                acc -= step; // 0x1c00f800
                edi -= 1; // 0x1c00f804
                slot += 1;
                let si = slot - 1;
                if si < a.cc.len() {
                    a.cc[si] = (acc >> 2) as u8; // 0x1c00f80a
                }
            }
        } else {
            // ---- path B (0x1c00f734-0x1c00f7f2) ----
            // THE DROP (round 115 re-decode): the chain at 0x1c00f740 is
            // `3·step → <<3 (24·step) → −step (23·step) → leal ×5 +0x32
            // (115·step + 50)` — the old decode stopped at 23·step+50 and
            // the seal h1 capture (staged [VERIFY-seal-anchor-b]) refuted
            // it: with step 11 the legs must drop 13 (115%), not 3.
            let drop = idiv100(115, step); // 0x1c00f740-0x1c00f74d
            let per = step + (-idiv100(30, step)) / (left - 2); // 0x1c00f773-0x1c00f77f
            let mut edi = left;
            // first leg: skip-until-stressed, acc -= drop, store (edi −= 3)
            loop {
                let b = a.e0[cur.min(n + 2)];
                cur += 1;
                if b & 0x20 != 0 {
                    break;
                }
                slot += 1;
            }
            acc -= drop; // 0x1c00f796
            slot += 1;
            let si = slot - 1;
            if si < a.cc.len() {
                a.cc[si] = (acc >> 2) as u8; // 0x1c00f7a3
            }
            edi -= 3; // 0x1c00f7a0
            if edi != 0 {
                // middle walk 0x1c00f7a8-0x1c00f7bd
                loop {
                    let b = a.e0[cur.min(n + 2)];
                    cur += 1;
                    if b & 0x20 != 0 {
                        acc -= per; // 0x1c00f7b0
                        edi -= 1; // 0x1c00f7b2
                        if slot < a.cc.len() {
                            a.cc[slot] = (acc >> 2) as u8; // 0x1c00f7b8
                        }
                        slot += 1; // 0x1c00f7ba
                    } else {
                        slot += 1; // unstressed advance
                    }
                    if edi == 0 {
                        break;
                    }
                }
            }
            // tail leg 0x1c00f7bf-0x1c00f7f2 — TWO DISTINCT STORES (round
            // 115): the last stressed slot gets (acc − drop) >> 2 (0x1c00f7de,
            // the `movb %al,(%esi)`), and THEN `subl %edx,%ebx; sarl $2`
            // (0x1c00f7d6-0x1c00f7db) feeds cc[f2] = (acc − drop − per) >> 2
            // (0x1c00f7ef). The old port stored the post-drop value at BOTH.
            loop {
                let b = a.e0[cur.min(n + 2)];
                cur += 1;
                if b & 0x20 != 0 {
                    break;
                }
                slot += 1;
            }
            acc -= drop; // 0x1c00f7d0
            if slot < a.cc.len() {
                a.cc[slot] = (acc >> 2) as u8; // 0x1c00f7de
            }
            acc -= per; // 0x1c00f7d6 — BEFORE the f2 store, not after
            if f2 < a.cc.len() {
                a.cc[f2] = (acc >> 2) as u8; // 0x1c00f7ef
            }
        }
    }
    // ---- second half 0x1c00f811-0x1c00f88a ----
    // The loop counter decrements ONLY on stressed slots (the binary's
    // unstressed path jumps to 0x1c00f884, skipping the `dec edi` at
    // 0x1c00f881) — it walks forward until `stressed` stressed slots have
    // been adjusted, exactly like stage C's loop. mhv pins it: the capture
    // cc[3] = 3c at the fill entry needs the slot-3 adjustment (3d − 1,
    // nib 7) with slots 1,2 unstressed in between.
    let mut slot = f0;
    let mut cur = f0;
    let mut edi = stressed;
    while edi > 0 {
        let b = a.e0[cur.min(n + 2)];
        if b & 0x20 == 0 {
            slot += 1; // 0x1c00f884-0x1c00f886 (no dec)
            cur += 1;
            continue;
        }
        {
            let nib = i32::from(b & 0xf);
            let v = zx(&a.cc, slot);
            let raw = v + idiv100(10, v - tail) * (nib - 8);
            let out = raw.clamp(0x19, 0xc8); // 0x1c00f86b-0x1c00f87c
            if slot < a.cc.len() {
                a.cc[slot] = out as u8; // 0x1c00f882
            }
            edi -= 1; // 0x1c00f881 (the stressed path only)
        }
        slot += 1; // 0x1c00f884
        cur += 1; // 0x1c00f885
    }
}

/// Stage C — 0x1c00f8a0: per walked slot from f0, when the e0 byte is
/// stressed, with `dv = cc[k] − 0x37` (0x1c00f91e-0x1c00f927) and
/// `b = dc[k] & 0xf` signed-shifted (≥7 → −16, 0x1c00f92b-0x1c00f936):
/// - `d4[k] = (40·(((20b + 50)/100 + 1)·dv) + 50)/100` (0x1c00f939-0x1c00f96e);
/// - `d8[k] = max(0, (20·((1−b)·dv) − 50)/100)` (0x1c00f970-0x1c00f996).
///
/// The tail (0x1c00f9e6-0x1c00fa03): `d4[f0] = cc[f0] − 0x37` (byte store).
pub(crate) fn stage_c(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    let f0 = usize::from(a.first_stress);
    let mut k = f0;
    let mut edi = i32::from(a.stressed);
    while edi > 0 {
        // 0x1c00f90d: the stress test; the UNSTRESSED path jumps straight to
        // 0x1c00f9d3 (the walker incs) and never executes the `dec ebp` at
        // 0x1c00f9d2 — the loop walks forward until `stressed` STRESSED
        // slots have been processed, not [f0, f0+stressed). mhv pins it:
        // slot 3 (the second anchor) gets d4[3] = (40·2·6+50)/100 = 05 in
        // the fill-entry capture (fill2_mhv.log) despite slots 1,2 sitting
        // unstressed between the two visited anchors.
        let e = a.e0[k.min(n + 2)];
        if e & 0x20 == 0 {
            k += 1; // 0x1c00f9d3-0x1c00f9dd (the unstressed incs, no dec)
            continue;
        }
        let dv = zx(&a.cc, k) - 0x37;
        let nib = i32::from(a.dc[k.min(a.dc.len() - 1)] & 0xf);
        let b = if nib >= 7 { nib - 16 } else { nib };
        let q = idiv100(20, b) + 1;
        let d4v = idiv100(40, q * dv);
        if k < a.d4.len() {
            a.d4[k] = d4v as u8; // 0x1c00f96e
        }
        // 0x1c00f970-0x1c00f996: the d8 form SUBTRACTS the rounding bias —
        // `shl 2; lea eax,[eax+4*eax-0x32]; idiv 100` = (20x−50)/100 —
        // then clamps at 0 (mhv d8[0] = (260−50)/100 = 02, captured; the
        // old +50 form gave 03).
        let d8v = ((20 * (1 - b) * dv - 50) / 100).max(0);
        if k < a.d8.len() {
            a.d8[k] = d8v as u8; // 0x1c00f996
        }
        // 0x1c00f998-0x1c00f9d0: the 0x10-and-b==0 darkening tweak (both
        // d4[k] and d8[k] take −(30·v+50)/100 when the e0 byte carries the
        // 0x10 latch and the dc nibble b is zero; mhv/lilly/seal never set
        // it on a visited slot — [VERIFY-stagec-darkening] for a capture).
        if e & 0x10 != 0 && b == 0 {
            if k < a.d4.len() {
                let v = i32::from(a.d4[k]);
                a.d4[k] = (v - (30 * v + 50) / 100) as u8;
            }
            if k < a.d8.len() {
                let v = i32::from(a.d8[k]);
                a.d8[k] = (v - (30 * v + 50) / 100) as u8;
            }
        }
        k += 1; // 0x1c00f9d4/0x1c00f9d5
        edi -= 1; // 0x1c00f9d2 (the stressed path only)
    }
    if f0 < a.d4.len() && f0 < a.cc.len() {
        a.d4[f0] = a.cc[f0].wrapping_sub(0x37); // 0x1c00fa00-0x1c00fa03
    }
}

/// Stage D part 1 — 0x1c00fa17-0x1c00fc0d: the cross-slot shape walk over
/// slots [f0+1 ..] while the stressed counter (minus one) lasts. Unstressed
/// slots bump the shape index (0x1c00fbf8); a stressed slot applies the
/// jump-table gains (table 0x1c00fd40: shape 0 → A −20/B +20/gain −40,
/// 1 → 0/0/0, 2 → +10/−15/+15, 3 → +15/−25/+25, >3 → +15/−25/+30):
/// `d4[base] += gain%·d4[base]` and `d4[cur] += gain%·d4[cur]`
/// (0x1c00fb01-0x1c00fb2a), `cc[base] += A%·(cc[base] − 0x37)`
/// (0x1c00fb2c-0x1c00fb52), `cc[base+1] += B%·(cc[base+1] − 0x37)`
/// (0x1c00fb54-0x1c00fb7e); for shape ≤ 3 with the e0 byte lacking 0x10,
/// `d4[cur] = cc[base+1] − 0x34` (0x1c00fb82-0x1c00fb8e). Shape 0 then
/// trades the four-way excess `diff = (cc[base] − cc[base+1]) − d8[base] +
/// d4[cur]` into `d8[base] += diff` or `d4[cur] −= diff`
/// (0x1c00fb94-0x1c00fbcc), and a stressed byte two slots back swaps
/// d4[base] ↔ d8[base] (0x1c00fbd2-0x1c00fbe0). The bases advance to the
/// walkers after each stressed slot (0x1c00fbe6-0x1c00fbee).
pub(crate) fn stage_d_walk(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    let f0 = usize::from(a.first_stress);
    if i32::from(a.stressed) <= 1 {
        return; // 0x1c00fa28-0x1c00fa2b
    }
    // 0x1c00fa33-0x1c00fa78: bases at f0, walkers at f0+1
    let mut cc_base = f0;
    let mut e0_cell = f0 + 1; // CELL_B (inc'd by the loop head BEFORE the test)
    let mut cc_w = f0 + 1; // CELL_C
    let mut d4_w = f0 + 1; // ecx
    let mut d8_w = f0 + 1; // CELL_D
    let mut d4_base = f0; // ebp
    let mut d8_base = f0; // esi
    let mut remaining = i32::from(a.stressed) - 1; // CELL1
    let mut shape: i32 = 0;
    loop {
        if remaining == 0 {
            break; // 0x1c00fa7c-0x1c00fa80
        }
        let tested = e0_cell.min(n + 2);
        let e = a.e0[tested];
        e0_cell += 1; // 0x1c00fa8a (the head inc)
        if e & 0x20 == 0 {
            shape += 1; // 0x1c00fbf8
            // NO decrement here — the binary decrements CELL1 only at the
            // stressed-path bottom (0x1c00fbf2) and once at the head
            // (0x1c00fa7c); an unstressed slot consumes nothing. The old
            // invented unstressed decrement dropped the segment's FINAL
            // stressed anchor whenever unstressed slots preceded it: mhv
            // "mother have five," (anchors slots 0,3, run 1,2) — the port
            // exited after slot 1 and never applied the shape-2 gains at
            // slot 3; the engine's fill-entry capture (fill2_mhv.log,
            // d4 = 0f 00 00 05, cc = 45 00 00 3c) pins the slot-3
            // application exactly (d4[0] 0d+2 = 0f, d4[3] 04+1 = 05,
            // cc[0] 44+1 = 45, cc[3] 3c+0 = 3c).
            d4_w += 1; // 0x1c00fbf9
            cc_w += 1; // 0x1c00fbfa
            d8_w += 1; // 0x1c00fbfe
            continue;
        }
        let (a_pct, b_pct, gain) = match shape {
            0 => (-20, 20, -40),
            1 => (0, 0, 0),
            2 => (10, -15, 15),
            3 => (15, -25, 25),
            _ => (15, -25, 30),
        };
        // d4[base] += gain% (0x1c00fb01-0x1c00fb11)
        if d4_base < a.d4.len() {
            let g = idiv100(gain, zx(&a.d4, d4_base));
            a.d4[d4_base] = a.d4[d4_base].wrapping_add(g as u8);
        }
        // d4[cur] += gain% (0x1c00fb14-0x1c00fb2a)
        if d4_w < a.d4.len() {
            let g = idiv100(gain, zx(&a.d4, d4_w));
            a.d4[d4_w] = a.d4[d4_w].wrapping_add(g as u8);
        }
        // cc[base] += A%·(cc[base] − 0x37) (0x1c00fb2c-0x1c00fb52)
        let v = zx(&a.cc, cc_base);
        if cc_base < a.cc.len() {
            a.cc[cc_base] = (v + idiv100(a_pct, v - 0x37)) as u8;
        }
        // cc[cur] += B%·(cc[cur] − 0x37) (0x1c00fb54-0x1c00fb7e)
        let w = zx(&a.cc, cc_w);
        let shaped2 = w + idiv100(b_pct, w - 0x37);
        if cc_w < a.cc.len() {
            a.cc[cc_w] = shaped2 as u8; // 0x1c00fb7e
        }
        if shape == 0 {
            // 0x1c00fb94-0x1c00fbcc: the four-way excess trade
            let al = zx(&a.d4, d4_w);
            let dl = zx(&a.cc, cc_base);
            let bl = zx(&a.cc, cc_w);
            let esi_v = zx(&a.d8, d8_base);
            let diff = (dl - bl) - esi_v + al;
            if diff > 0 {
                let idx = d8_base.min(a.d8.len() - 1);
                a.d8[idx] = a.d8[idx].wrapping_add(diff as u8); // 0x1c00fbc4
            } else if d4_w < a.d4.len() {
                a.d4[d4_w] = (al - diff) as u8; // 0x1c00fbca-0x1c00fbcc
            }
            // the d4[base] ↔ d8[base] swap on a stressed byte two slots
            // back (0x1c00fbd2-0x1c00fbe0: test byte[e0walker − 3]) — the
            // swap sits INSIDE the shape-0 block (the shape≠0 path jumps
            // from 0x1c00fb92 straight to the base advance at
            // 0x1c00fbe2, past both the trade and the swap): mhv pass 2's
            // walk (all shape-1 arms) must NOT swap — the captured final
            // d4[6] = 02 (stage C's own value) and d8[6] = 00 prove it.
            if e0_cell >= 3 && a.e0[(e0_cell - 3).min(n + 2)] & 0x20 != 0 {
                let bi = d4_base.min(a.d4.len() - 1);
                let si = d8_base.min(a.d8.len() - 1);
                std::mem::swap(&mut a.d4[bi], &mut a.d8[si]);
            }
        }
        // the shape ≥ 3 d4[cur] = cc[cur] − 0x34 store (0x1c00fb7b-0x1c00fb8e:
        // `cmp edi,3; jl 0x1c00fb90` SKIPS the store for shape < 3; the
        // `test byte[e0walker−1],0x10; jne` skips it under the 0x10 latch).
        // The old inverted `shape <= 3` condition wrote it on every
        // low-shape anchor (mhv pass 2's slot 8 would carry 39−34 = 05
        // where the engine keeps stage C's 02).
        if shape >= 3 && a.e0[(e0_cell - 1).min(n + 2)] & 0x10 == 0 && d4_w < a.d4.len() {
            a.d4[d4_w] = (shaped2 - 0x34) as u8; // 0x1c00fb8c-0x1c00fb8e
        }
        // the bases advance to the walkers (0x1c00fbe6-0x1c00fbee)
        cc_base = cc_w;
        d4_base = d4_w;
        d8_base = d8_w;
        remaining -= 1; // 0x1c00fbf2
        d4_w += 1; // 0x1c00fbf9
        cc_w += 1; // 0x1c00fbfa
        d8_w += 1; // 0x1c00fbfe
        shape = 0; // 0x1c00fbec
    }
}

/// Stage D part 2 — 0x1c00fc0d-0x1c00fd3f: the phrase-final tail. First
/// the max-cc scan over exactly `stressed` slots from f0 (cursor advances
/// on every slot; only stressed slots update the max,
/// 0x1c00fc3e-0x1c00fc5c). Then from the LAST-stress slot, while
/// `e4[k] & 0xc != 0` (0x1c00fc97-0x1c00fd32), descending per slot:
/// - stressed slot with pair == 8: `k8 = (80·d8[k] + 50)/100`;
///   `d4[k] += k8; d8[k] −= k8` (0x1c00fcac-0x1c00fccd);
/// - slot whose e0 byte carries 0x80: `dl = tract ∈ {1,2} ? 0x2a : 0x25`
///   (word[ctx+0x56], 0x1c00fcd3-0x1c00fcf0); pair == 4 →
///   `d8[k] = cc[k] − dl` (0x1c00fcf1-0x1c00fcfa); otherwise
///   `d8[k] = cc[k] − (120·maxcc + 50)/100` (0x1c00fcfe-0x1c00fd1c).
pub(crate) fn stage_d_tail(a: &mut ContourArena, tract: i16) {
    let n = a.c8.len() - 3;
    let stressed = usize::from(a.stressed);
    if stressed == 0 {
        return; // 0x1c00fc18-0x1c00fc1b
    }
    let f0 = usize::from(a.first_stress);
    // the max-cc scan (0x1c00fc3e-0x1c00fc5c)
    let mut max_cc: i32 = 0;
    let mut e0k = f0;
    let mut cck = f0;
    let mut left = stressed;
    while left > 0 {
        let e = a.e0[e0k.min(n + 2)];
        e0k += 1;
        if e & 0x20 != 0 {
            let v = zx(&a.cc, cck);
            if v > max_cc {
                max_cc = v;
            }
        }
        cck += 1;
        left -= 1;
    }
    // the descending walk from f2 (0x1c00fc5e-0x1c00fd32)
    let mut k = usize::from(a.last_stress).min(n + 2);
    if a.e4[k.min(a.e4.len() - 1)] & 0xc == 0 {
        return; // 0x1c00fc97-0x1c00fc9c
    }
    loop {
        let e = a.e0[k.min(n + 2)];
        let pair = a.e4[k.min(a.e4.len() - 1)] & 0xc;
        // THE 0x20 GATE (round 115): the engine's `testb $0x20; je
        // 0x1c00fd1e` (0x1c00fca2-0x1c00fca5) skips BOTH the pair-8
        // transfer AND the 0x80 block for a not-stressed slot — the old
        // port ran the 0x80 block unguarded. The seal capture pins it.
        if e & 0x20 != 0 {
            if pair == 8 {
                let k8 = idiv100(80, zx(&a.d8, k));
                let di = k.min(a.d4.len() - 1);
                a.d4[di] = a.d4[di].wrapping_add(k8 as u8); // 0x1c00fcca
                let gi = k.min(a.d8.len() - 1);
                a.d8[gi] = a.d8[gi].wrapping_sub(k8 as u8); // 0x1c00fccc
            }
            if e & 0x80 != 0 {
                let dl: i32 = if tract == 1 || tract == 2 { 0x2a } else { 0x25 };
                if pair == 4 {
                    let gi = k.min(a.d8.len() - 1);
                    a.d8[gi] = (zx(&a.cc, k) - dl) as u8; // 0x1c00fcf6-0x1c00fcfa
                } else {
                    let gi = k.min(a.d8.len() - 1);
                    a.d8[gi] = (zx(&a.cc, k) - idiv100(120, max_cc)) as u8; // 0x1c00fcfe-0x1c00fd1c
                }
            }
        }
        if k == 0 {
            break;
        }
        k -= 1; // 0x1c00fd1e-0x1c00fd2c
        if a.e4[k.min(a.e4.len() - 1)] & 0xc == 0 {
            break; // 0x1c00fd2d-0x1c00fd32
        }
    }
}

/// Stage E — 0x1c00fd50: the d8 mode adjustment walk over `walked` slots:
/// a stressed e0 byte latches `last = &d8[k]` (0x1c00fd85-0x1c00fd8a); if
/// `dc[k] & 0xf0 != 0` and latched: the 0x80 mode byte adds
/// `(6·d8[last] + 50)/100`, any other high nibble subtracts
/// `(80·d8[last] + 50)/100` (0x1c00fd8e-0x1c00fdca); an e0 byte with 0x80
/// clears the latch (0x1c00fdcc-0x1c00fdd1).
pub(crate) fn stage_e(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    let mut last: Option<usize> = None;
    let mut k = 0usize;
    let mut left = i32::from(a.walked);
    while left > 0 {
        let e = a.e0[k.min(n + 2)];
        if e & 0x20 != 0 {
            last = Some(k);
        }
        let dc = a.dc[k.min(a.dc.len() - 1)];
        if dc & 0xf0 != 0 {
            if let Some(idx) = last {
                let cur = zx(&a.d8, idx);
                let delta = if dc & 0x80 != 0 {
                    idiv100(6, cur) // 0x1c00fda6-0x1c00fdb1
                } else {
                    -idiv100(80, cur) // 0x1c00fdba-0x1c00fdc4
                };
                a.d8[idx] = a.d8[idx].wrapping_add(delta as u8); // 0x1c00fdca
            }
        }
        if e & 0x80 != 0 {
            last = None; // 0x1c00fdd1
        }
        k += 1;
        left -= 1;
    }
}

/// The fill + cascade — 0x1c00fdf0. Phase 1 (0x1c00fe13-0x1c00fe59): with
/// `word[+0xea] == 0` the count is word[+0xec], else word[+0xf0]; fill
/// `c8[k] = 0x37`, `cc[k] = 0x37 + 2·(e0[k] & 0xf)`, `d0[k] = 0x37` over
/// [0..count). Phase 2 (0x1c00fe5b-0x1c0101ff): from the offset f0 the
/// entry blend `c8[k] = cc[k] − d4[k]`, `d0[k] = cc[k] − d8[k]` (byte
/// arithmetic, 0x1c00feb5-0x1c00fec7); then per iteration (outer = the
/// remaining stressed count, inner = the unstressed run length since the
/// last stressed slot): a stressed slot re-blends and, when inner != 0,
/// computes `diff = d0[k] − c8[k]` (0x1c00ff43-0x1c00ff6f), halves a
/// NEGATIVE gap into the pair (0x1c00ff75-0x1c00ff8d), and on the e0 0x10
/// latch walks the linear fill `c8[j] = d0[j−1]; cc[j] = d0[j−1] − step/2;
/// d0[j] = d0[j−1] − step` for `step = diff/inner` iterations
/// (0x1c00ff8f-0x1c00ffd2); without the latch the inner-sized shapes run
/// (0x1c00ffd7-0x1c0101bf, driven by `D = d0[k] − 0x34`). Unstressed slots
/// bump inner. All walkers advance +1 per iteration, the e0 walker +2
/// (the head inc + the advance inc).
pub(crate) fn fill_and_cascade(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    // ---- phase 1 ----
    let count = usize::from(if a.stressed != 0 { a.first_stress } else { a.walked });
    for k in 0..count.min(n) {
        a.c8[k] = 0x37; // 0x1c00fe3c
        a.cc[k] = 0x37 + 2 * (a.e0[k] & 0x0f); // 0x1c00fe40-0x1c00fe4d
        a.d0[k] = 0x37; // 0x1c00fe52
    }
    // ---- phase 2 entry (0x1c00fe5b-0x1c00fec8) ----
    let f0 = usize::from(a.first_stress);
    let mut outer = i32::from(a.stressed); // 0x1c00feaa (ebx)
    let store = |a: &mut ContourArena, area: usize, k: usize, v: u8| {
        let buf = match area {
            0 => &mut a.c8,
            1 => &mut a.cc,
            2 => &mut a.d0,
            3 => &mut a.d4,
            _ => &mut a.d8,
        };
        let i = k.min(buf.len() - 1);
        buf[i] = v;
    };
    if f0 < n {
        let c8v = a.cc[f0].wrapping_sub(a.d4[f0]); // 0x1c00feb5-0x1c00febe
        store(a, 0, f0, c8v);
        let d0v = a.cc[f0].wrapping_sub(a.d8[f0]); // 0x1c00fec0-0x1c00fec7
        store(a, 2, f0, d0v);
    }
    outer -= 1; // 0x1c00feb7
    if outer <= 0 {
        outer = 0; // 0x1c00feca
    }
    let mut k = f0 + 1; // the walkers (e0/c8/cc/d0/d4/d8 cells all +1/iter)
    // THE REGISTER WALKERS (round 115): ecx/esi/edi are NOT the cells —
    // they load from the cells ONLY at each stressed anchor's exit
    // (0x1c0101c2-0x1c0101ce) and the entry sets them at f0
    // (0x1c00fe70-0x1c00fe86), so through a run they point at the LEFT
    // anchor p. The diff and the arms below read/write through them.
    let mut p = f0; // edi/&d0 register (also ecx/&c8, esi/&cc)
    let mut inner: i32 = 0; // ebx
    loop {
        if outer == 0 {
            break; // 0x1c00fefc-0x1c00ff04
        }
        // THE WALK LAW (the disassembly 0x1c00fefc-0x1c00ff04, run
        // 20261104-1727): the loop head tests ONLY the outer counter —
        // the walk runs until stressed−1 MORE stressed slots have been
        // processed, with NO walked bound. The old `k+1 >= walked` bound
        // was an invented guard and it DROPPED the segment's last slot
        // when that slot is stressed: mhv's "five," AY5 (slot 3 of 4,
        // e0 = e7) is stressed and the engine's cascade re-blends it
        // (c8[3] = cc[3]−d4[3], d0[3] = cc[3]−d8[3]) before the shape —
        // the bound skipped it and left the unstressed run cc[1..3] at
        // 0x00 (the reader's zero-width anchors = the owner's "di"
        // mute; the mhv fill2_mhv.log fill-entry + mhvPRES h2 captures
        // pin cc = 45 00 00 3c → 45 3f 3a 3c across that loop). The
        // reads past walked are faithful: the binary's cells are one
        // continuous block, so a run past the segment's end reads the
        // next segment's bytes and the pass-2 writes overwrite them.
        let e = a.e0[k.min(n + 2)]; // the head test (0x1c00ff0a-0x1c00ff11)
        if e & 0x20 == 0 {
            inner += 1; // 0x1c0101da
            k += 1; // 0x1c0101db-0x1c0101ef (all cells +1)
            continue;
        }
        // re-blend at the stressed slot (0x1c00ff17-0x1c00ff3b)
        let c8v = a.cc[k.min(a.cc.len() - 1)].wrapping_sub(a.d4[k.min(a.d4.len() - 1)]);
        store(a, 0, k, c8v);
        let d0v = a.cc[k.min(a.cc.len() - 1)].wrapping_sub(a.d8[k.min(a.d8.len() - 1)]);
        store(a, 2, k, d0v);
        if inner == 0 {
            p = k; // the registers reload at EVERY stressed exit
            k += 1; // 0x1c0101db-0x1c0101ef (all cells +1)
            outer -= 1; // 0x1c0101d4
            continue;
        }
        // THE MIXED GAP (round 115 re-decode, 0x1c00ff43-0x1c00ff6f):
        // `al = [edi]` (the REGISTER d0 at the LEFT anchor p) minus the
        // CELL c8 at this anchor — the old port diffed d0[k]−c8[k] (both
        // at the right anchor) and every downstream constant was fitted
        // to that wrong diff. Negative: halve into d0[p] and c8[k]
        // (0x1c00ff77-0x1c00ff8d — the d0 target is the REGISTER slot p),
        // diff := 0.
        let mut diff = zx(&a.d0, p) - zx(&a.c8, k);
        if diff < 0 {
            let half = div2(diff);
            let di = p.min(a.d0.len() - 1);
            a.d0[di] = a.d0[di].wrapping_sub(half as u8);
            let ci = k.min(a.c8.len() - 1);
            a.c8[ci] = a.c8[ci].wrapping_add(half as u8);
            diff = 0; // [esp+0x14] = 0 (0x1c00ff7a)
        }
        let kk = k;
        if e & 0x10 != 0 {
            // 0x1c00ff8f-0x1c00ffd2: the linear fill walk — chained from
            // the REGISTER d0 at p (0x1c00ffb8 `movb (%edi),%dl`), not
            // from the anchor: c8[j+1] = d0[j], cc[j+1] = d0[j] − step/2,
            // d0[j+1] = c8[j+1] − step, j walking the run p..p+inner−1.
            let step = diff / inner; // 0x1c00ff98-0x1c00ff9d
            let half = div2(step); // 0x1c00ffae-0x1c00ffb5
            let mut j = p;
            for _ in 0..inner {
                let old_d0 = a.d0[j.min(a.d0.len() - 1)]; // 0x1c00ffb8
                j += 1;
                if j < a.c8.len() {
                    a.c8[j] = old_d0; // 0x1c00ffbf
                }
                if j < a.cc.len() {
                    a.cc[j] = old_d0.wrapping_sub(half as u8); // 0x1c00ffc4
                }
                if j < a.d0.len() {
                    let c8_new = a.c8[j.min(a.c8.len() - 1)];
                    a.d0[j] = c8_new.wrapping_sub(step as u8); // 0x1c00ffc6-0x1c00ffce
                }
            }
        } else {
            // THE SHAPE ARMS (round 115, LITERAL 0x1c01011d/0x1c010141 —
            // the capture-fitted run-fill law RETIRED): without the 0x10
            // latch the arms key on inner and chain through the register
            // slots. Byte-exact on the seal capture's three runs (inner 2
            // → cc 43 3e; inner 1 → cc 3f/3b — with the pursuit's 50% d0
            // lift landing the d0 rows exactly).
            match inner {
                1 => {
                    // 0x1c01011d-0x1c01013c
                    let dp = zx(&a.d0, p) as u8;
                    if p + 1 < a.c8.len() {
                        a.c8[p + 1] = dp;
                    }
                    if p + 1 < a.cc.len() {
                        a.cc[p + 1] = dp.wrapping_sub(div2(diff) as u8);
                    }
                    if p + 1 < a.d0.len() {
                        let c8_new = a.c8[(p + 1).min(a.c8.len() - 1)];
                        a.d0[p + 1] = c8_new.wrapping_sub(diff as u8);
                    }
                }
                2 => {
                    // 0x1c010141-0x1c0101c1: c8[p+1] = d0[p];
                    // cc[p+1] = d0[p] − (30·diff+50)/100;
                    // d0[p+1] = c8[p+1] − (60·diff+50)/100;
                    // c8[p+2] = d0[p+1]; cc[p+2] = d0[p+1] −
                    // (20·diff+50)/100; d0[p+2] = c8[p+2] −
                    // (40·diff+50)/100.
                    let dp = zx(&a.d0, p) as u8;
                    let q1 = idiv100(30, diff) as u8;
                    let q2 = idiv100(60, diff) as u8;
                    let q3 = idiv100(20, diff) as u8;
                    let q4 = idiv100(40, diff) as u8;
                    if p + 1 < a.c8.len() {
                        a.c8[p + 1] = dp;
                    }
                    if p + 1 < a.cc.len() {
                        a.cc[p + 1] = dp.wrapping_sub(q1);
                    }
                    if p + 1 < a.d0.len() {
                        let c8_new = a.c8[(p + 1).min(a.c8.len() - 1)];
                        a.d0[p + 1] = c8_new.wrapping_sub(q2);
                    }
                    let d1 = a.d0[(p + 1).min(a.d0.len() - 1)];
                    if p + 2 < a.c8.len() {
                        a.c8[p + 2] = d1;
                    }
                    if p + 2 < a.cc.len() {
                        a.cc[p + 2] = d1.wrapping_sub(q3);
                    }
                    if p + 2 < a.d0.len() {
                        let c8_new = a.c8[(p + 2).min(a.c8.len() - 1)];
                        a.d0[p + 2] = c8_new.wrapping_sub(q4);
                    }
                }
                _ => {
                    // THE INNER≥3 FAMILY (0x1c00ffe9-0x1c01011c, round
                    // 116 literal decode): D = d0[p] − 0x34 drives three
                    // unrolled slots with (22|45|18|35|20)·D percent
                    // chains — the p+3 cc step is the ONE without the +50
                    // rounding (a bare idiv of −10·(D+5)) — then a FLAT
                    // tail for the remaining inner−3 slots keyed on the
                    // run's own e0 nibbles:
                    //   c8[j] = d0[j−1]; d0[j] = d0[j−1];
                    //   cc[j] = d0[j−1] + 2·(e0[j] & 0xf).
                    // Validated against the fresh engine probe "a
                    // memorable misunderstanding" (inner 6, p 1 — the
                    // head on slots 2-4, the tail on 5-7).
                    let dp = zx(&a.d0, p);
                    let d = dp - 0x34;
                    let put = |a: &mut ContourArena, area: usize, k: usize, v: u8| {
                        let buf = match area {
                            0 => &mut a.c8,
                            1 => &mut a.cc,
                            _ => &mut a.d0,
                        };
                        if k < buf.len() {
                            buf[k] = v;
                        }
                    };
                    let c8_1 = dp as u8;
                    let cc_1 = (dp - idiv100(22, d)) as u8;
                    let d0_1 = (i32::from(c8_1) - idiv100(45, d)) as u8;
                    put(a, 0, p + 1, c8_1);
                    put(a, 1, p + 1, cc_1);
                    put(a, 2, p + 1, d0_1);
                    let cc_2 = (i32::from(d0_1) - idiv100(18, d)) as u8;
                    let d0_2 = (i32::from(d0_1) - idiv100(35, d)) as u8;
                    put(a, 0, p + 2, d0_1);
                    put(a, 1, p + 2, cc_2);
                    put(a, 2, p + 2, d0_2);
                    let cc_3 = (i32::from(d0_2) + (-10 * (d + 5)) / 100) as u8;
                    let d0_3 = (i32::from(d0_2) - idiv100(20, d)) as u8;
                    put(a, 0, p + 3, d0_2);
                    put(a, 1, p + 3, cc_3);
                    put(a, 2, p + 3, d0_3);
                    for j in (p + 4)..=(p + inner as usize) {
                        let prev = a.d0[(j - 1).min(a.d0.len() - 1)];
                        put(a, 0, j, prev);
                        put(a, 2, j, prev);
                        put(a, 1, j, prev.wrapping_add(2 * (a.e0[j.min(n + 2)] & 0xf)));
                    }
                }
            }
        }
        // THE INNER RESET (0x1c0101c2 `xor ebx,ebx`) + the register
        // reload — both at the arm exit.
        inner = 0;
        p = kk;
        k += 1; // 0x1c0101db-0x1c0101ef (all cells +1)
        outer -= 1; // 0x1c0101d4
    }
}

/// The pursuit pass — 0x1c0102f0 (fully transcribed from the disassembly
/// AND register-captured at 0x1c010385, banana+hello). Head
/// (0x1c01033e-0x1c010350): the record walker (= word[arena+0xf6], the
/// pass-loop-persistent pointer) advances to the utterance's first
/// flagged record. Classification (0x1c010351-0x1c010385): `feat =
/// T1_FEATURES[code]` — the capture pinned the live table
/// `dword[[rec+8]+0x1c]` to 0x1c24c010, byte-identical to the port's
/// `T1_FEATURES` — with `t1 = feat&2 && !(feat&0x0800_0000)` (ebx),
/// `t2 = feat&2 && (feat&0x0800_0000)` (ecx). Per walked slot k:
/// - unstressed (0x1c01038e-0x1c0103af): `d0[k] += (50·(cc[k]−d0[k])+50)/100`
///   (the `lea ×5; lea ×5; add` /100 chain, round-half-up);
/// - stressed (0x1c0103b4-0x1c010413): t1 pulls
///   `cc[k] += (20·cc[k]−1050)/100`; `W = t1 ? 0x50 : (t2 ? 0x14 : 0)`
///   (0x1c0103d0-0x1c0103e2: `cmp ecx,1; adc ebp,−1; and ebp,0x14` —
///   t2 → CF=0 → −1 → 0x14, t2 clear → CF=1 → 0; ebx → 0x50);
///   `c8[k] += W%·(cc[k]−c8[k])`;
/// - the d0 gain (0x1c010415-0x1c01047e): the lookahead re-walks from the
///   record AFTER the aligned one (0x1c010407 `lea ebx,[esi+0x1a]`),
///   classifying each record with the same predicates until — AFTER
///   classifying it — a record's flags carry 0x88 (0x1c010461). or_t2 is
///   seeded 1 (0x1c01040e) as a STICKY-AND (the first record lacking
///   feat&2&bit27 kills it, 0x1c010446-0x1c01045a); or_t1 is the
///   sticky-OR of t1 (0x1c010424-0x1c010441); the next-slot-stressed
///   path keeps the seed (ecx=0, edx=1 → 0x14);
///   `gain = or_t1 ? 0x42 : or_t2 ? 0x14 : 0x32` (0x1c010467-0x1c01047b,
///   ALL THREE ARMS LIVE — hello slot 0 walks {EH,L,OW}, all bit1-clear
///   → 0x32);
///   `d0[k] += gain%·(cc[k]−d0[k])` (0x1c010480-0x1c0104b1).
pub(crate) fn pursuit_pass(a: &mut ContourArena, records: &[PhonemeRecord]) {
    let n = a.c8.len() - 3;
    let count = i32::from(a.walked);
    if count == 0 {
        return; // 0x1c010336-0x1c010338
    }
    // the head alignment (0x1c01033e-0x1c01034f): the first flagged record
    let first_flagged_idx = records
        .iter()
        .position(|r| r.flags & 0x80 != 0 && r.code != super::record::CODE_END);
    let (t1, t2) = first_flagged_idx.map_or((false, false), |i| {
        classify_sentence(records[i].code)
    });
    let k_max = usize::from(a.walked).min(n + 2);
    for k in 0..k_max {
        let e = a.e0[k];
        if e & 0x20 != 0 {
            // 0x1c0103b4-0x1c0103ce: the t1 pull
            if t1 {
                let v = zx(&a.cc, k);
                let add = (20 * v - 1050) / 100; // 0x1c0103c4-0x1c0103cb
                a.cc[k] = (v + add) as u8;
            }
            // 0x1c0103d0-0x1c0103e2: W = t1 ? 0x50 : (t2 ? 0x14 : 0).
            // The `cmp ecx,1; adc ebp,-1; and ebp,0x14` idiom: t2 → CF=0
            // → ebp = −1 → 0x14; t2 clear → CF=1 → ebp = 0; t1 → 0x50.
            // mhv confirms 0x14 post-fix: c8[0] = 36 + idiv100(20, 0x45−
            // 0x36 = 15) = 39 (captured), c8[3] = 37 + idiv100(20,5) = 38
            // (captured), pass 2's c8[4] = 37 + idiv100(20,6) = 38
            // (mhvPRES h3) — banana's register capture (+2 over a gap of
            // 8..12) agrees.
            let w: i32 = if t1 {
                0x50
            } else if t2 {
                0x14
            } else {
                0
            };
            let ccv = zx(&a.cc, k);
            let c8v = zx(&a.c8, k);
            let nv = c8v + idiv100(w, ccv - c8v); // 0x1c0103f2-0x1c010403
            a.c8[k] = nv as u8; // 0x1c010413
            // 0x1c010415-0x1c01047e: the d0 gain. or_t2 is SEEDED 1
            // (0x1c01040e) but DIES at the first lookahead record whose
            // feat lacks bit1&bit27 (the f446-f45a sticky-AND: `test
            // edx,edx; je → 0; test al,2 → 0; bit27 clear → 0`) — and
            // or_t1 is the sticky-OR of t1 over the walked records
            // (0x1c010424-0x1c010441). ALL THREE ARMS ARE LIVE
            // (REGISTER-CAPTURED: hello slot 0 walks {EH,L,OW}, all
            // bit1-clear → or_t2 dies → gain 0x32 → d0[0] 3f→40 = +1
            // (postpass capture); or_t1 → 0x42; or_t2 → 0x14).
            let mut or_t1 = false;
            let mut or_t2 = true; // the 0x1c01040e seed
            if a.e0[(k + 1).min(n + 2)] & 0x20 == 0 {
                // the lookahead (0x1c010421-0x1c010465): from the record
                // AFTER the aligned one; classify-then-test flags 0x88
                if let Some(start) = first_flagged_idx {
                    for r in records.iter().skip(start + 1) {
                        if r.code == super::record::CODE_END {
                            break;
                        }
                        let (t1r, t2r) = classify_sentence(r.code);
                        if t1r {
                            or_t1 = true; // sticky-OR (0x1c010424-0x1c010441)
                        }
                        if or_t2 && !t2r {
                            or_t2 = false; // the f446-f45a sticky-AND
                        }
                        if r.flags & 0x88 != 0 {
                            break; // 0x1c010461-0x1c010465 (after classifying)
                        }
                    }
                }
            }
            let gain: i32 = if or_t1 {
                0x42
            } else if or_t2 {
                0x14
            } else {
                0x32
            };
            let d0v = zx(&a.d0, k);
            let nv = d0v + idiv100(gain, ccv - d0v); // 0x1c01048e-0x1c01049e
            a.d0[k] = nv as u8; // 0x1c0104b1
        } else {
            // 0x1c01038e-0x1c0103af: (50·(cc−d0)+50)/100
            let ccv = zx(&a.cc, k);
            let d0v = zx(&a.d0, k);
            let delta = idiv100(50, ccv - d0v);
            a.d0[k] = (d0v + delta) as u8; // 0x1c01049e/0x1c0104b1
        }
    }
}

/// The sentence-row classification (0x1c010351-0x1c010385): `feat =
/// T1_FEATURES[code]` — the capture pinned the pursuit's live table
/// `dword[[rec+8]+0x1c]` to 0x1c24c010, byte-identical to the port's
/// `T1_FEATURES` (stage banana a_head/b_head, t1rec_base + head dwords);
/// returns `(t1, t2)` with `t1 = feat&2 && !(feat&0x0800_0000)`,
/// `t2 = feat&2 && (feat&0x0800_0000)`.
#[inline]
fn classify_sentence(code: u16) -> (bool, bool) {
    let feat = super::engine_tables::t1_feature(u32::from(code));
    let bit1 = feat & 2 != 0;
    let bit27 = feat & 0x0800_0000 != 0;
    (bit1 && !bit27, bit1 && bit27)
}

/// The tail pass — 0x1c010200: THE FILL'S FALL-THROUGH EXIT (no call
/// sites in SVctl32 — the fill's loop tail at 0x1c0101f8 falls into it;
/// the pass body reaches it at the end of every fill_and_cascade call,
/// BEFORE the pursuit, 0x1c00f4b4→0x1c00f4bd). Exits immediately when the
/// LAST walked e0 byte is stressed (0x1c010211-0x1c010216 — the 0xff
/// terminator always is, so plain single-utterance words skip it; it runs
/// only when a mid-utterance 0x40 byte ended the pre-scan on an
/// unstressed slot). `left = walked − 1` (no stresses) or
/// `walked − last_stress − 1` (0x1c01021e-0x1c010235); `step =
/// (d0[f2] − (e4[walked−1]&0xc == 4 ? 0x25 : 0x37)) / left`
/// (0x1c010256-0x1c010275); then `left` iterations of
/// `c8[k+1] = d0[k]; d0[k+1] = d0[k] − step; cc[k+1] = d0[k+1] + 2`
/// (0x1c01027e-0x1c010293); and on pair == 8 the running max of cc over
/// ALL walked slots seeds `d0[walked−1] = (120·max + 50)/100`
/// (0x1c010295-0x1c0102e1).
pub(crate) fn tail_pass(a: &mut ContourArena) {
    let n = a.c8.len() - 3;
    let walked = usize::from(a.walked);
    if walked == 0 {
        return;
    }
    if a.e0[walked - 1] & 0x20 != 0 {
        return; // 0x1c010211-0x1c010216
    }
    let f2 = usize::from(a.last_stress).min(n + 2);
    let mut left: i32 = if a.stressed != 0 {
        i32::from(a.walked) - i32::from(a.last_stress) - 1
    } else {
        i32::from(a.walked)
    };
    if left < 0 {
        left = 0;
    }
    let wpair = a.e4[walked.min(a.e4.len() - 1) - 1] & 0xc;
    let floor: i32 = if wpair == 4 { 0x25 } else { 0x37 }; // 0x1c010260-0x1c010271
    let step = (zx(&a.d0, f2) - floor) / left.max(1); // 0x1c010274-0x1c010275
    let mut k = f2;
    let mut i = left;
    while i > 0 {
        let cur = a.d0[k.min(a.d0.len() - 1)];
        k += 1;
        if k < a.c8.len() {
            a.c8[k] = cur; // 0x1c010283
        }
        if k < a.d0.len() {
            a.d0[k] = cur.wrapping_sub(step as u8); // 0x1c010287
        }
        if k < a.cc.len() {
            a.cc[k] = cur.wrapping_sub(step as u8).wrapping_add(2); // 0x1c010289-0x1c01028c
        }
        i -= 1;
    }
    if wpair == 8 {
        // 0x1c010295-0x1c0102e1
        let mut mx: i32 = 0;
        for j in 0..walked.min(a.cc.len()) {
            let v = zx(&a.cc, j);
            if v > mx {
                mx = v;
            }
        }
        let v = idiv100(120, mx); // 0x1c0102bc-0x1c0102ce
        let di = walked.min(a.d0.len() - 1);
        a.d0[di - 1] = v as u8; // 0x1c0102e1
    }
}

/// The full per-utterance contour driver (0x1c00f460-0x1c00f4ff): the
/// phrase-pass loop runs [pre-scan → (stressed != 0) stages A/B/C/D →
/// stage E → the fill + cascade — which FALLS THROUGH into the tail pass
/// (0x1c010200 has no call sites; it is the fill's exit path) → THEN the
/// pursuit pass (0x1c00f4bd)] once per COMMA SEGMENT — twice per plain
/// utterance (the second pass sees the ring tail; the terminator-ending
/// third pre-scan returns 0 and exits), +1 per comma record. The
/// segments live in ONE arena: each pre-scan ADVANCES the eight area
/// pointers by the previous segment's walked count (0x1c00f55f-0x1c00f5c2)
/// and every sub-pass reads/writes through the advanced pointers (pass 2's
/// stage A seeds `cc[base + f0]`, the fill fills `cc[base..base+f0)` — the
/// captured helloLily pass-2 bytes `cc[2..6] = 37 37 3e 39` sit exactly
/// there, stages2.log h3). The port models the advanced pointers with a
/// slice view: each pass runs the byte-exact single-utterance stages over
/// `areas[base..]` and pastes back. The driver's record pointer
/// (word[+0xf6], the allocator's ring+0x68 anchor) skips forward to just
/// past the next comma-class record (0x1c00f4c5-0x1c00f4eb: `while code
/// != 0xff && !(t1[code] byte2 & 8) advance; then +1`) — the pursuit's
/// head alignment (0x1c01033e) and its lookahead read the ring FROM that
/// anchor, so the port hands each pass the record slice from it. At exit
/// the driver subtracts word[+0xc2] (= n) from every pointer
/// (0x1c00f505-0x1c00f539) — restoring the bases the port's flat vecs
/// already model.
#[must_use]
pub fn sentence_pass(records: &[PhonemeRecord], tract: i16) -> ContourArena {
    // THE DRIVER BODY (0x1c00f47c-0x1c00f4ff) — THE MULTIPASS LOOP, live
    // as of run 20261104-1727 (the owner silence bugs): pre-scan, then
    // (stressed != 0) stages A-D, stage E, the fill + cascade (falling
    // through the tail pass), then the pursuit — ONCE PER COMMA SEGMENT,
    // with the loop-back pre-scan (0x1c00f4f5) advancing the arena
    // pointers by the previous segment's walked count. THE SILENCE LAW
    // this closes: pass 1 fills only segment 1's slots; the single-pass
    // port left slots [Σwalked..n) at 0x00, the reader walked zero-width
    // anchors and every record after the first phrase rendered sub-audio
    // (the owner's "Lil"/"di"/"shit" mutes; osama — one segment — was
    // the only GOOD sentence). Each pass runs the byte-exact
    // single-utterance stages over the areas sliced at [base..] and
    // pastes back; the prescans are ABSOLUTE (they walk e0[base..] until
    // the 0x40 byte and return false at the 0xff terminator, which also
    // increments the e8 counter — helloLily's 3 prescans = 2 segments +
    // the terminator scan, osama's 2 = 1 segment + the terminator, per
    // the utt-init captures). A no-comma WORD therefore still renders
    // single-pass: its second pre-scan returns false at the terminator
    // and the engine's own heap-past-the-block pass ([VERIFY-single-word-
    // heap-pass2], run 20261104-1314 §5) stays unmodeled — the b10 floor
    // verifies the single-pass tail values. Arena byte-gates: the
    // 20261104-1727 captures (lilly cc 41 39 37 37 3e 39 = pass 1's
    // [41 39] + pass 2's [37 37 3e 39] through the +2 pointers).
    let n = records
        .iter()
        .filter(|r| r.flags & 0x80 != 0 && r.code != super::record::CODE_END)
        .count();
    let mut a = allocate(n);
    // THE CLASS-WORD LOOKUP (ctx+0xe): the marker record's code — see the
    // seed_arena comment (the ring-relative read word[ring + 26·w − 0x5c]
    // lands on this record).
    let class_word = records
        .get(records.len().saturating_sub(3))
        .map(|r| r.code)
        .unwrap_or(0);
    seed_arena(&mut a, records, class_word);
    // the segment record-slice starts: 0, then just past each comma
    // record (the driver's record pointer 0x1c00f4c5-0x1c00f4eb skips to
    // just past the comma-class record) — the pursuit's head alignment
    // and its 0x88-stop lookahead read the ring FROM that anchor.
    let mut seg_starts: Vec<usize> = vec![0];
    for (i, r) in records.iter().enumerate() {
        if r.code == 3 {
            seg_starts.push(i + 1);
        }
    }
    let mut base = 0usize;
    let mut seg = 0usize;
    loop {
        if !prescan(&mut a, base) {
            break; // the terminator pre-scan (e8 already incremented)
        }
        if seg >= seg_starts.len() {
            // THE HEAP-WALK PRE-SCAN (no segment left — [VERIFY-single-word-
            // heap-pass2], run 20261104-1314 §5): the engine drives ONE more
            // pass through the advanced pointers over raw heap past the
            // block; its writes are junk-derived and unrecoverable, and the
            // b10 floor verifies the single-pass tail values. The port ends
            // deterministically here — e8 still counts the scan (hello = 2,
            // the utt-init capture).
            break;
        }
        let slice = records.get(seg_starts[seg].min(records.len())..).unwrap_or(&[]);
        // THE WINDOW: each area sliced at [base..] — the stage laws'
        // stores/reads are pass-local ([0..walked) bounds everywhere), so
        // the slice view lands the writes at the advanced pointers
        // exactly as the binary does (pass 2's stage-A seed at
        // cc[base + f0], the fill at cc[base..base+f0)).
        let mut w = {
            let mut w = a.clone();
            for area in [
                &mut w.c8,
                &mut w.cc,
                &mut w.d0,
                &mut w.d4,
                &mut w.d8,
                &mut w.dc,
                &mut w.e4,
                &mut w.e0,
            ] {
                area.drain(0..base.min(area.len()));
            }
            w
        };
        if w.stressed != 0 {
            stage_a(&mut w); // 0x1c00f650
            stage_b(&mut w); // 0x1c00f6b0
            stage_c(&mut w); // 0x1c00f8a0
            stage_d_walk(&mut w); // 0x1c00fa10 part 1
            stage_d_tail(&mut w, tract); // 0x1c00fa10 part 2
        }
        stage_e(&mut w); // 0x1c00fd50
        fill_and_cascade(&mut w); // 0x1c00fdf0 (0x1c00f4b4)
        tail_pass(&mut w); // 0x1c010200 — the fill's fall-through exit
        pursuit_pass(&mut w, slice); // 0x1c0102f0 (0x1c00f4bd)
        for (dst, src) in [
            (&mut a.c8, &w.c8),
            (&mut a.cc, &w.cc),
            (&mut a.d0, &w.d0),
            (&mut a.d4, &w.d4),
            (&mut a.d8, &w.d8),
            (&mut a.dc, &w.dc),
            (&mut a.e4, &w.e4),
            (&mut a.e0, &w.e0),
        ] {
            let end = (base + src.len()).min(dst.len());
            dst[base..end].copy_from_slice(&src[..end - base]);
        }
        base += usize::from(a.walked);
        seg += 1;
    }
    a
}




#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[ignore]
    fn trace_hello_arena() {
        use crate::sv::engine::SvEngine;
        for word in ["banana", "cabana", "cafe", "hello"] {
            let mut eng = SvEngine::new();
            eng.set_reference_generation(true);
            eng.set_param(crate::sv::param::ParamId::Personality, 0).expect("pid");
            let frames = eng.frames_text(word).expect("frames");
            let records: Vec<PhonemeRecord> = frames.iter().map(|f| PhonemeRecord {
                code: f.code, duration_ms: f.duration_ms, stress: f.stress, flags: f.flags,
                context: super::super::engine_tables::t4_feature(f.code),
                raw: [0; super::super::record::RECORD_STRIDE],
            }).collect();
            println!("== {word} ==");
            for (i, r) in records.iter().enumerate() {
                println!("[{i:2}] code {:#04x} dur {:3} stress {} flags {:#08x}", r.code, r.duration_ms, r.stress, r.flags);
            }
        let n = records.iter().filter(|r| r.flags & 0x80 != 0 && r.code != crate::sv::record::CODE_END).count();
        let mut a = allocate(n);
        seed_arena(&mut a, &records, super::super::eng_data::CLASS_WORD_PLAIN);
        let hex = |v: &[u8]| v.iter().map(|b| format!("{b:02x}")).collect::<String>();
        println!("seed:  e0 {} dc {} e4 {}", hex(&a.e0), hex(&a.dc), hex(&a.e4));
        if !prescan(&mut a, 0) {
            panic!("prescan found no segment");
        }
        println!("scan:  ea {} ec {} f0 {} f2 {} f4 {} e8 {}", a.stressed, a.walked, a.first_stress, a.last_stress, a.voiced, a.utterance);
        stage_a(&mut a);
        stage_b(&mut a);
        println!("a+b:   cc {}", hex(&a.cc));
        stage_c(&mut a);
        println!("c:     d4 {} d8 {}", hex(&a.d4), hex(&a.d8));
        stage_d_walk(&mut a);
        stage_d_tail(&mut a, 0);
        stage_e(&mut a);
        fill_and_cascade(&mut a);
        println!("fill:  c8 {} cc {} d0 {}", hex(&a.c8), hex(&a.cc), hex(&a.d0));
        tail_pass(&mut a);
        pursuit_pass(&mut a, &records);
        println!("final: c8 {} cc {} d0 {} d4 {} d8 {}", hex(&a.c8), hex(&a.cc), hex(&a.d0), hex(&a.d4), hex(&a.d8));
        }
    }

    /// THE SEAL STAGE TRACE (round 115, the [VERIFY-seal-anchor-b] lane):
    /// per-PASS per-STAGE arena rows for the seal sentence, aligned to the
    /// vendored captures — `provenance/stageD_exit_seal.txt` (bp 0x1c00fd50,
    /// stage-E ENTRY = post-D state, two hits = two segments) and
    /// `provenance/engine_arena_seal_u1.txt` (the final, at utterance init).
    /// The divergent rows name their stage: the staged gate's cc[3..] is
    /// pass 1's run-fill + the shape-0 walk arms on ADJACENT stressed
    /// anchors (stage B path-B, never capture-pinned until those files).
    #[test]
    #[ignore = "diagnostic trace — run with --ignored --nocapture"]
    fn seal_stage_trace() {
        use crate::sv::engine::SvEngine;
        let text = "What the fuck did you just fucking say about me, you little shit?";
        let mut eng = SvEngine::new();
        eng.set_reference_generation(true);
        let frames = eng.frames_text(text).expect("frames");
        let records: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| PhonemeRecord {
                code: f.code,
                duration_ms: f.duration_ms,
                stress: f.stress,
                flags: f.flags,
                context: super::super::engine_tables::t4_feature(f.code),
                raw: [0; super::super::record::RECORD_STRIDE],
            })
            .collect();
        let n = records
            .iter()
            .filter(|r| r.flags & 0x80 != 0 && r.code != crate::sv::record::CODE_END)
            .count();
        let mut a = allocate(n);
        let class_word = records
            .get(records.len().saturating_sub(3))
            .map(|r| r.code)
            .unwrap_or(0);
        seed_arena(&mut a, &records, class_word);
        let hex = |v: &[u8]| v.iter().map(|b| format!("{b:02x}")).collect::<String>();
        println!("n {n} class {class_word}");
        println!("seed: e0 {} e4 {}", hex(&a.e0), hex(&a.e4));
        let mut seg_starts: Vec<usize> = vec![0];
        for (i, r) in records.iter().enumerate() {
            if r.code == 3 {
                seg_starts.push(i + 1);
            }
        }
        let mut base = 0usize;
        let mut seg = 0usize;
        loop {
            if !prescan(&mut a, base) {
                break;
            }
            if seg >= seg_starts.len() {
                break;
            }
            let slice = records
                .get(seg_starts[seg].min(records.len())..)
                .unwrap_or(&[]);
            let mut w = {
                let mut w = a.clone();
                for area in [
                    &mut w.c8, &mut w.cc, &mut w.d0, &mut w.d4, &mut w.d8,
                    &mut w.dc, &mut w.e4, &mut w.e0,
                ] {
                    area.drain(0..base.min(area.len()));
                }
                w
            };
            println!(
                "== pass {} (base {base}) scan: ea {} ec {} f0 {} f2 {} f4 {} e8 {}",
                seg + 1, w.stressed, w.walked, w.first_stress, w.last_stress,
                w.voiced, w.utterance
            );
            if w.stressed != 0 {
                stage_a(&mut w);
                println!("  A:    cc {}", hex(&w.cc));
                stage_b(&mut w);
                println!("  B:    cc {}", hex(&w.cc));
                stage_c(&mut w);
                println!("  C:    d4 {} d8 {}", hex(&w.d4), hex(&w.d8));
                stage_d_walk(&mut w);
                stage_d_tail(&mut w, 0);
                println!("  D:    c8 {} cc {} d0 {} d4 {} d8 {}",
                    hex(&w.c8), hex(&w.cc), hex(&w.d0), hex(&w.d4), hex(&w.d8));
            }
            stage_e(&mut w);
            println!("  E:    c8 {} cc {} d0 {}", hex(&w.c8), hex(&w.cc), hex(&w.d0));
            fill_and_cascade(&mut w);
            tail_pass(&mut w);
            pursuit_pass(&mut w, slice);
            println!("  fill: c8 {} cc {} d0 {} d4 {} d8 {}",
                hex(&w.c8), hex(&w.cc), hex(&w.d0), hex(&w.d4), hex(&w.d8));
            for (dst, src) in [
                (&mut a.c8, &w.c8), (&mut a.cc, &w.cc), (&mut a.d0, &w.d0),
                (&mut a.d4, &w.d4), (&mut a.d8, &w.d8), (&mut a.dc, &w.dc),
                (&mut a.e4, &w.e4), (&mut a.e0, &w.e0),
            ] {
                let end = (base + src.len()).min(dst.len());
                dst[base..end].copy_from_slice(&src[..end - base]);
            }
            base += usize::from(a.walked);
            seg += 1;
        }
        println!("final: cc {} d0 {} d4 {} d8 {}",
            hex(&a.cc), hex(&a.d0), hex(&a.d4), hex(&a.d8));
        println!("engine final cc 373748433e41453f3c3b3a3b373e3b3e");
        println!("        d0     373747423d40453d3c3a393b373e3a49");
        println!("        d4     00001100000505000200010200070006");
        println!("        d8     00000200000101000000010000000000");
    }

    #[test]
    fn hello_arena_class4_tail_and_mode_bits() {
        // The contour pass on the port's hello ring, now WITH the LTS
        // E-pool pick landed (hello = /HEH5LOW — the assigner's digit
        // rides the EH). The cascade's stressed stages are LIVE; the
        // capture (streams_hello_C_0.json) pins dc/d4/d8/e4/e0-seed
        // byte-exact and the prescan counts; the pursuit's slot-0 +2
        // ([VERIFY-sentence-row-feature-table]) and the walk-A 0x80
        // voiced-marker OR at the OW slot remain the named deltas.
        use crate::sv::engine::SvEngine;
        let mut eng = SvEngine::new();
        eng.set_reference_generation(true);
        eng.set_param(crate::sv::param::ParamId::Personality, 0)
            .expect("pid");
        let frames = eng.frames_text("hello").expect("frames");
        let records: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| PhonemeRecord {
                code: f.code,
                duration_ms: f.duration_ms,
                stress: f.stress,
                flags: f.flags,
                context: super::super::engine_tables::t4_feature(f.code),
                raw: [0; super::super::record::RECORD_STRIDE],
            })
            .collect();
        let a = sentence_pass(&records, 0);
        assert_eq!(a.c8.len(), 5); // n + 3
        // THE SINGLE-PASS STATE (the driver's loop-back pass is staged —
        // [VERIFY-single-word-heap-pass2], run 20261104-1314 readout §5):
        // the pre-scan finds EH5's flag (stressed = 1, walked = 2) and the
        // class-4 tail keeps the fixups' tail bit live.
        assert_eq!(a.utterance, 2);
        // e8 = 2 = the multipass driver's TWO pre-scans (the segment scan
        // + the loop-back scan, which walks past the block on a no-comma
        // word — [VERIFY-single-word-heap-pass2]); the hello capture at
        // utt-init carries e8 = 2 (run 20261104-1609 provenance arena).
        // THE FINAL STATE = post-loop-back-pre-scan (the capture's own
        // state words: e8 2, stressed 0, walked 0, f0/f2/f4 0 — the
        // second pre-scan resets them; the mid-pass values 1/2 live only
        // inside pass 1)
        assert_eq!(a.stressed, 0);
        assert_eq!(a.walked, 0);
        assert_eq!(a.first_stress, 0);
        assert_eq!(a.last_stress, 0);
        assert_eq!(a.voiced, 0);
        // the class-4 tail bit + the walk-A 0x80 voiced OR on the OW slot
        // (the capture's e0 = 29 c0 — the 0x80 rides walk A's live-table
        // test: T1[the 0x04 marker] byte3 & 4, byte-exact now)
        assert_eq!(a.e0[0], 0x29);
        assert_eq!(a.e0[1], 0xc0);
        // the f150 fixups: the remembered-slot 0x04 + the 0xb0 mode byte
        // (capture dc = 04 b0, byte-exact)
        assert_eq!(a.dc[0], 0x04);
        assert_eq!(a.dc[1], 0xb0);
        // the |1 e4 seed (capture e4 = 01 01, byte-exact)
        assert_eq!(a.e4[0], 0x01);
        assert_eq!(a.e4[1], 0x01);
        // stage C on the flagged slot: d4[0] = cc[0] - 0x37 = 0x08
        // (capture d4 = 08 00, byte-exact)
        assert_eq!(a.d4[0], 0x08);
        assert_eq!(a.d8[0], 0x00);
        // THE CAPTURE FINAL (streams_hello_C_0.json), BYTE-EXACT on all
        // six stream bytes: c8 3f 3f / cc 41 39 / d0 40 38 — the
        // HH-classed pull (t1 via T1[HH] bit1) lifts cc[0] 3f→41, W =
        // 0x50 lands c8[0] 3f, the tail (the fill's fall-through) writes
        // slot 1, the pursuit's unstressed (50·d+50)/100 walk lifts
        // d0[1] 37→38, and the d0 gain's 0x32 arm (or_t1 false, or_t2
        // dead over the bit1-clear {EH,L,OW} walk) lifts d0[0] 3f→40.
        assert_eq!(a.c8[0], 0x3f);
        assert_eq!(a.c8[1], 0x3f);
        assert_eq!(a.cc[0], 0x41);
        assert_eq!(a.cc[1], 0x39);
        assert_eq!(a.d0[0], 0x40);
        assert_eq!(a.d0[1], 0x38);
    }

    #[test]
    fn arena_pass_is_deterministic() {
        // style 2 (Robotoid) never reads the arena, but the builder must
        // stay deterministic for every caller.
        let records = vec![
            PhonemeRecord {
                code: 0x0f,
                duration_ms: 134,
                stress: 5,
                flags: 0x30 | 0x80,
                context: super::super::engine_tables::t4_feature(0x0f),
                raw: [0; super::super::record::RECORD_STRIDE],
            },
        ];
        let a1 = sentence_pass(&records, 0);
        let a2 = sentence_pass(&records, 0);
        assert_eq!(a1, a2);
    }

    /// THE MEMORIAL STAGE TRACE (round 116, the inner≥3 lane): per-stage
    /// rows for "a memorable misunderstanding" (stressed {1,8}, inner 6)
    /// against the fresh probe capture (arena_inner3_probe.txt).
    #[test]
    #[ignore = "diagnostic trace — run with --ignored --nocapture"]
    fn memorial_stage_trace() {
        use crate::sv::engine::SvEngine;
        let text = "a memorable misunderstanding";
        let mut eng = SvEngine::new();
        eng.set_reference_generation(true);
        let frames = eng.frames_text(text).expect("frames");
        let records: Vec<PhonemeRecord> = frames
            .iter()
            .map(|f| PhonemeRecord {
                code: f.code,
                duration_ms: f.duration_ms,
                stress: f.stress,
                flags: f.flags,
                context: super::super::engine_tables::t4_feature(f.code),
                raw: [0; super::super::record::RECORD_STRIDE],
            })
            .collect();
        let n = records
            .iter()
            .filter(|r| r.flags & 0x80 != 0 && r.code != crate::sv::record::CODE_END)
            .count();
        let mut a = allocate(n);
        let class_word = records
            .get(records.len().saturating_sub(3))
            .map(|r| r.code)
            .unwrap_or(0);
        seed_arena(&mut a, &records, class_word);
        let hex = |v: &[u8]| v.iter().map(|b| format!("{b:02x}")).collect::<String>();
        println!("n {n} class {class_word}");
        println!("seed: e0 {} e4 {}", hex(&a.e0), hex(&a.e4));
        if !prescan(&mut a, 0) {
            panic!("prescan found no segment");
        }
        println!("scan: ea {} ec {} f0 {} f2 {} f4 {} e8 {}",
            a.stressed, a.walked, a.first_stress, a.last_stress, a.voiced, a.utterance);
        stage_a(&mut a);
        println!("A:    cc {}", hex(&a.cc));
        stage_b(&mut a);
        println!("B:    cc {}", hex(&a.cc));
        stage_c(&mut a);
        println!("C:    d4 {} d8 {}", hex(&a.d4), hex(&a.d8));
        stage_d_walk(&mut a);
        stage_d_tail(&mut a, 0);
        println!("D:    cc {} d4 {} d8 {}", hex(&a.cc), hex(&a.d4), hex(&a.d8));
        stage_e(&mut a);
        fill_and_cascade(&mut a);
        tail_pass(&mut a);
        pursuit_pass(&mut a, &records);
        println!("final: cc {} d0 {} d4 {} d8 {}",
            hex(&a.cc), hex(&a.d0), hex(&a.d4), hex(&a.d8));
        // round-117 correction: the true engine cc (the C8-cursor row)
        // equals the port exactly; round-116's 37453f39 was the d0 row.
        println!("engine cc 3746403a353434343d39");
        println!("       d0 37453f39353434343d38");
        println!("       d4 00110000000000000900");
        println!("       d8 00020000000000000000");
    }
}

