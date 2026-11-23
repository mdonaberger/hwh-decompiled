//! The per-record PROSODY-FLAG pass + the VM ctx-slot defaults (ticket B9).
//!
//! B8's [VERIFY-streams] resolved: the 6-byte token streams at `[B+0x00]`
//! are NULL for every record of plain text (all five engine ring captures —
//! hello/banana/cafe/cabana/fox — carry `[B+0x00] = 0`; the VM's
//! `test ebx,ebx; je` at SVENG32 .text+0x1268 takes the empty path), so the
//! vowel durations do NOT ride per-record streams. They come from the
//! fn+0x04 chain over the ring's STRESS fields and the +0x16 FLAG words,
//! and the flags are computed by the CTL's syllable pass decoded here.
//!
//! # The syllable pass (SVctl32 .text+0x1c00ecb0-0x1c00ee90)
//!
//! Walks the ring from the first phone record (ring+0x82 = 5 prefix
//! records: pad, 0, 0, 0x1b, 0x1b), classifying each record by its T1
//! feature dword (`[[rec+8]+0x1c][code]`):
//!
//! | `feat & 0x1400_0000` | class | the ring's members |
//! |---|---|---|
//! | `0x1000_0000` | vowel/syllabic (byte3 bit 0x10) | IY EH AE AA AH AX OW … + LX 0x1e / RX 0x1d (skipped as nuclei) |
//! | `0x0400_0000` | byte3 bit 0x04 class | the 0x3f/0x4a.. row family |
//! | else | unclassified (codes/punct/silence) | consonants, 0x1b, 4 … |
//!
//! and OR-ing the prosody bits into `+0x16`: the stressed-vowel 0x10/0x20
//! pair, the 0x40 nucleus spill, the sonorant 0x80, the phrase-final 0x8/0x4
//! pair, the LX/RX 0x60 carry, and the 0x100 first-trailing-silence bit.
//! The fn+0x04 chain consumes 0x4/0x8/0x40 (base laws + pct tweak) and
//! fn+0x08 consumes 0x10 (`and al,0x10`, 0x1c204a3d).
//!
//! Faithful transcription: the cursor arithmetic is the binary's own
//! (record indices, byte-scaled field offsets; `edx`/`ebx` are signed and
//! the split `sar` is arithmetic). Every VA in the comments is the
//! transcribed instruction. Verified byte-exact against ALL FIVE captured
//! engine rings (51/51 flag words — `tests/duration_parity_gate.rs`).
//!
//! # The ctx-slot defaults (SVctl32 .text+0x1c010590-0x1c010768)
//!
//! The utterance-ctx reset seeds the fn+0x04 VM slots (the only writers of
//! ctx+0xb4/b6/b8 in any shipped binary are the fn+0x04 VM handlers —
//! SVENG32 0x1c2012f4/0x1c201301/0x1c20130e; nothing else in SVENG32,
//! SVctl32, Svspan32, tieng32 or tispan32 writes those displacements):
//!
//! ```text
//! 0x1c01073d  mov word [ecx+0xb4], 0x60   ; 96  ms — code-4 pause override
//! 0x1c010746  mov word [ecx+0xb8], 0x8c   ; 140 ms — feat&1 override target
//! 0x1c01074f  mov word [ecx+0xb6], 0xc8   ; 200 ms — vowel override target
//! ```
//!
//! ctx+0x5a (the big-flag duration percent, SVENG32 .text+0x1c2019e1
//! `imul eax,[0x1c256518]; div 100`) is seeded from the preset block:
//! `0x1c01063d-0x1c010643 movzx eax, word [edx+0x22]; mov [ecx+0x5a], eax`
//! (edx = ctx+0xd0 preset state). The captured personality-0 rings pin the
//! seeded value at 100: banana AE5 = 134 ms = chain(134) × 100/100 with the
//! gate live (code 0x0f ∉ {0x17,0x18}). Other personalities
//! [VERIFY-param-5a-personality: only p00 rings are captured].

/// ctx+0xb4: the duration the fn+0x04 VM override feeds `code(B) == 4`
/// records (the word-boundary pause). SVctl32 0x1c01073d.
pub const CTX_B4_DEFAULT_MS: i16 = 0x60;

/// ctx+0xb6: the override target for `feat(B)&0x0200_0000` records that are
/// neither code 4 nor `feat&1`. SVctl32 0x1c01074f.
pub const CTX_B6_DEFAULT_MS: i16 = 0xc8;

/// ctx+0xb8: the override target for `feat(B)&1` records. SVctl32 0x1c010746.
pub const CTX_B8_DEFAULT_MS: i16 = 0x8c;

/// ctx+0x5a: the big-flag percent the fn+0x04 tail gate multiplies into
/// `dur` (SVENG32 .text+0x1c2019e1-0x1c2019f2). Seeded from the preset
/// block word +0x22 (SVctl32 0x1c010643) — wired per personality in
/// [`super::frames::SvFrameExpander::expand`] (preset w16): 100 = the
/// p00 ring pin, Choir Boy (p19)/Tipsy (p18) carry 250.
/// [VERIFY-param-5a-personality] CLOSED 20261104-0116 (the p19 ring Σ
/// 171 = the engine's own w1e 0x15e8).
pub const CTX_5A_DEFAULT_PCT: i32 = 100;

use super::engine_tables::t1_feature;

/// One ring record as the pass sees it: the four fields it reads/writes.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RecView {
    pub code: u16,
    pub stress: u16,
    /// The +0x12 dword — the builder stores the record's T4 feature here
    /// (SVctl32 0x1c0074b3 `mov edx,[t4 + code*26 + 2]; mov [edi+0x12],edx`).
    pub ctx: u32,
    pub flags: u32,
}


/// Pass A (SVctl32 .text+0x1c00ea80-0x1c00eb39): the 0x10 pass. Walks
/// (prev, cur) record pairs; per record whose stress is nonzero it ORs
/// 0x10 into the PRECEDING records' flags per the backward chain (each
/// cite inline). Runs BEFORE [`syllable_flags`]; both consume the same
/// post-builder ring state.
pub fn stress_adjacent_flags(recs: &mut [RecView], phone_start: usize) {
    fn code(recs: &[RecView], i: i32) -> i32 {
        if i < 0 || i as usize >= recs.len() {
            0
        } else {
            i32::from(recs[i as usize].code)
        }
    }
    fn t1f(recs: &[RecView], i: i32) -> u32 {
        if i < 0 || i as usize >= recs.len() {
            0
        } else {
            t1_feature(u32::from(recs[i as usize].code))
        }
    }
    let mut cur: i32 = phone_start as i32;
    while cur < recs.len() as i32 && code(recs, cur) != 0xff {
        // 0x1c00eaa5: stress(cur) == 0 -> skip
        let stress_cur = recs[cur as usize].stress;
        if stress_cur != 0 {
            let prev = cur - 1;
            // 0x1c00eab5: T1[code(prev)] byte0 bit 0x02 -> flags(prev)|=0x10
            if t1f(recs, prev) & 0x02 != 0 {
                recs[prev as usize].flags |= 0x10;
            }
            // 0x1c00eac1-0x1c00eaf9: the backward 0x10 chain — the binary's
            // flow: &0x8000 → ecx = prev−1, jmp FINAL (skipping f8e2);
            // &0x30000 → ecx = prev−1, FALL INTO f8e2; neither → f8e2 with
            // ecx = prev. f8e2 itself: t1(ecx)&0x01800000 → flags(ecx)|=0x10
            // and ecx −= 1 (0x1c00eae9-0x1c00eaf9). The 1129-era port ran
            // f8e2 only when neither bit fired — the word-gap pads (t1[0]
            // carries 0x0100_0000) must receive the 0x10 on the middle arm
            // (the pangram quick|brown capture pins B's neighbouring pad).
            let mut ecx = prev;
            let eax = t1f(recs, prev);
            if eax & 0x0000_8000 != 0 {
                ecx = prev - 1; // 0x1c00ead3 (jmp 0x1c00eafc)
            } else {
                if eax & 0x0003_0000 != 0 {
                    ecx = prev - 1; // 0x1c00eadf (falls into 0x1c00eae2)
                }
                if ecx >= 0 && t1f(recs, ecx) & 0x0180_0000 != 0 {
                    // 0x1c00eae9-0x1c00eaf9
                    recs[ecx as usize].flags |= 0x10;
                    ecx -= 1;
                }
            }
            // 0x1c00eafc-0x1c00eb1e: on the FINAL ecx
            let eax3 = t1f(recs, ecx);
            if (eax3 & 0x0000_4000 != 0)
                || ((eax3 & 0x0000_1000 != 0) && (eax3 & 0x0800_0000 == 0))
                && ecx >= 0
                && (ecx as usize) < recs.len()
            {
                recs[ecx as usize].flags |= 0x10;
            }
        }
        cur += 1; // 0x1c00eb23/0x1c00eb26
    }
}

/// The syllable pass over one ring's records (the fn+0x04 walk's window
/// neighbourhood, WITHOUT the port's two expander pad records: the caller
/// passes the builder ring whose first five slots are pad,0,0,0x1b,0x1b and
/// whose phones start at slot 5 — the port's `phonemize::ring` output has
/// the same records one slot earlier because the expander owns the pads).
///
/// `phone_start` = the index of the first phone record (the binary's
/// ring+0x82 anchor over the five prefix records pad,0,1b,1b,0).
/// Mutates `recs[i].flags` in place.
///
/// This is a direct transcription of 0x1c00ecb0-0x1c00ee90: `w` = the walk
/// cursor (`[esp+0x14] - 1`), `esi`/`edi` = the write cursors (record
/// indices; the binary scales by 0x1a bytes), `edx` the 1-based walk
/// counter, `ebx`/`ecx` the spill bookkeeping, `m12`/`m18` the stack slots.
#[allow(clippy::too_many_lines)]
pub fn syllable_flags(recs: &mut [RecView], phone_start: usize) {
    // All cursors are i32 record indices (the binary scales by 0x1a bytes);
    // reads/writes out of range are the port's documented no-ops (the
    // binary's ring is one allocation; the walk cannot leave it).
    fn code(recs: &[RecView], i: i32) -> i32 {
        if i < 0 || i as usize >= recs.len() {
            0
        } else {
            i32::from(recs[i as usize].code)
        }
    }
    fn flags_of(recs: &[RecView], i: i32) -> u32 {
        if i < 0 || i as usize >= recs.len() {
            0
        } else {
            recs[i as usize].flags
        }
    }
    fn or_flags(recs: &mut [RecView], i: i32, bits: u32) {
        if i >= 0 && (i as usize) < recs.len() {
            recs[i as usize].flags |= bits;
        }
    }
    let mut esi: i32 = phone_start as i32; // 0x1c00ecbe ring+0x82
    let mut edi: i32 = esi; // 0x1c00ecc8 mov edi,esi
    let mut ecx: i32 = 0; // 0x1c00eccf
    let mut edx: i32 = 0; // 0x1c00ecd1
    let mut ebx: i32 = -1; // 0x1c00ecd3
    let mut m18: u32 = 0; // 0x1c00ecdf [esp+0x18]
    let mut m12: i32 = code(recs, esi); // 0x1c00ecc4 [esp+0x12]
    let mut m14: i32 = esi + 1; // 0x1c00ecdc/0x1c00ece3 [esp+0x14]
    if m12 == 0xff {
        return;
    }
    loop {
        // ---- head 0x1c00eced-0x1c00ed1e
        edx += 1; // inc edx
        let walk = m14 - 1; // eax=[esp+0x14]; the -0xe/-0x12 reads = walk's
        let feat = t1_feature(u32::try_from(code(recs, walk)).unwrap_or(0));
        let cls = feat & 0x1400_0000;
        if cls == 0x0400_0000 {
            // ---- sonorant branch 0x1c00ed23
            // 0x1c00ed32 mov ax,[ebp+eax+0xc]: code(m14 - edx)
            let ax = code(recs, m14 - edx);
            if ax == 0x1e || ax == 0x1d {
                // 0x1c00ed43 mov eax,[esi-4] = flags(esi-1)
                let mut eax = flags_of(recs, esi - 1);
                edx -= 1; // 0x1c00ed46
                ebx -= 1; // 0x1c00ed47
                edi += 1; // 0x1c00ed48
                eax &= 0x60; // 0x1c00ed4b
                or_flags(recs, esi, eax); // 0x1c00ed4e or [esi+0x16]
                esi += 1; // 0x1c00ed51
            }
            edx -= 1; // 0x1c00ed54
            if ebx > 0 {
                edi += ebx; // 0x1c00ed55-0x1c00ed61: edi += 26*ebx bytes
            }
            let eax: i32 = edx - ebx; // 0x1c00ed63-0x1c00ed65
            or_flags(recs, edi, 0x8); // 0x1c00ed67 or [edi+0x16],8
            if m12 != 0 {
                // 0x1c00ed6b jne 0x1c00ed88
                let mut ebp: i32 = eax; // 0x1c00ed88
                let mut eax2: i32 = eax - 1; // 0x1c00ed8a
                if ebp > 0 {
                    loop {
                        // 0x1c00ed8f-0x1c00ed95
                        edi += 1;
                        ebp = eax2;
                        eax2 -= 1;
                        or_flags(recs, edi - 1, 0x4); // or [edi-0x4],4
                        if ebp <= 0 {
                            break;
                        }
                    }
                }
            } else {
                // 0x1c00ed73-0x1c00ed86: test byte [ebp-3],0x10 with
                // ebp = 26*eax + edi bytes = flags byte 1 of record
                // (edi + eax - 1) — the flags&0x1000 probe.
                let probe = flags_of(recs, edi + eax - 1);
                if probe & 0x1000 == 0 {
                    edi += eax; // 0x1c00ed84 mov edi,ebp; jmp 0x1c00ed9d
                } else {
                    let mut ebp2: i32 = eax; // 0x1c00ed88 path
                    let mut eax3: i32 = eax - 1;
                    if ebp2 > 0 {
                        loop {
                            edi += 1;
                            ebp2 = eax3;
                            eax3 -= 1;
                            or_flags(recs, edi - 1, 0x4);
                            if ebp2 <= 0 {
                                break;
                            }
                        }
                    }
                }
            }
            or_flags(recs, esi, 0x80); // 0x1c00ed9d or [esi+0x16],0x80
            let mut eax4: i32 = edx; // 0x1c00eda4
            edx -= 1; // 0x1c00eda6
            if eax4 != 0 {
                // 0x1c00edab-0x1c00edb6: while: flags(esi)|=ecx; esi+=1
                loop {
                    or_flags(recs, esi, ecx as u32); // 09 4e 16
                    esi += 1;
                    eax4 = edx;
                    edx -= 1;
                    if eax4 == 0 {
                        break;
                    }
                }
            }
            ecx = 0; // 0x1c00edb8 xor ecx,ecx
            edx = 0; // 0x1c00edba xor edx,edx
            esi += 1; // 0x1c00edbc
            edi += 1; // 0x1c00edbf
            m18 = ecx as u32; // 0x1c00edc2 [esp+0x18]=ecx(0)
            // jmp 0x1c00ee6d (tail)
        } else if cls == 0x1000_0000 {
            // ---- vowel branch 0x1c00edcb
            if m12 != 0x1e && m12 != 0x1d {
                if m18 == 0 {
                    // 0x1c00ede8 je 0x1c00ee51
                    m18 = 1; // 0x1c00ee51
                    // 0x1c00ee59: ebx = edx-1; harvest flags(esi+ebx)&0x20
                    ebx = edx - 1;
                    let eax = flags_of(recs, esi + ebx) & 0x20;
                    ecx |= eax as i32; // 0x1c00ee6b or ecx,eax
                    // → tail
                } else {
                    ecx |= 0x40; // 0x1c00edea or ecx,0x40
                    let ax = code(recs, m14 - edx); // 0x1c00edfc
                    if ax == 0x1e || ax == 0x1d {
                        let mut eax = flags_of(recs, esi - 1); // 0x1c00ee0d
                        edx -= 1;
                        ebx -= 1;
                        edi += 1;
                        eax &= 0x60;
                        or_flags(recs, esi, eax);
                        esi += 1;
                    }
                    or_flags(recs, esi, 0x80); // 0x1c00ee1e
                    ebx = (ebx + edx) >> 1; // 0x1c00ee25-0x1c00ee27 (sar)
                    // 0x1c00ee2a eax = 5*ebx (byte lea); 0x1c00ee2d sub edx,ebx
                    let five_ebx = ebx.wrapping_mul(5);
                    edx -= ebx;
                    let ebp: i32 = ebx; // 0x1c00ee2f
                    // 0x1c00ee31-0x1c00ee37: eax = 26*ebx BYTES; ebx -= 1;
                    // edi += 26*ebx bytes = +ebx RECORDS (the cursors are
                    // 0x1a-stride record indices in the port; the binary's
                    // `add edi, eax` is byte-addressed — the port's record
                    // units must take ebx, NOT the byte total; the 1129
                    // transcription carried 26×, which landed every
                    // second-vowel edi write out of range — inert on the
                    // single-word rings, the mid-sentence 0x40/0x04
                    // divergence's second root)
                    let _byte_total: i32 = five_ebx * 5 + ebx; // 26*ebx
                    let step: i32 = ebx; // the record count
                    ebx -= 1;
                    edi += step;
                    if ebp != 0 {
                        // 0x1c00ee3d loop: flags(esi)|=ecx; esi+=1;
                        // eax=ebx; ebx-=1; while eax!=0
                        loop {
                            or_flags(recs, esi, ecx as u32);
                            esi += 1;
                            let t = ebx;
                            ebx -= 1;
                            if t == 0 {
                                break;
                            }
                        }
                    }
                    ecx = 0x40; // 0x1c00ee4a
                    ebx = edx - 1; // 0x1c00ee59
                    let eax = flags_of(recs, esi + ebx) & 0x20; // 0x1c00ee64-0x1c00ee68
                    ecx |= eax as i32;
                }
            }
            // → tail
        }
        // ---- tail 0x1c00ee6d-0x1c00ee83
        m12 = code(recs, m14);
        m14 += 1;
        if m12 == 0xff {
            return;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rec(code: u16, stress: u16, ctx: u32, flags: u32) -> RecView {
        RecView { code, stress, ctx, flags }
    }

    /// The captured engine rings (B8 §1 + this ticket's decode): codes,
    /// stresses and the T4-feature ctx dwords of banana, with the flag
    /// words the binary's ring carried. phone_start = 5 (pad,0,0,1b,1b).
    fn banana_ring() -> (Vec<RecView>, Vec<u32>) {
        let t4 = |code: u16| -> u32 {
            use crate::sv::engine_tables::t4_feature;
            t4_feature(code)
        };
        // prefix: the builder's five prefill records 0x1c007021-0x1c0070e5:
        // pad(0), 0, 1b(0x50 prefill), 1b(0x50), 0 — phones start at ring[5]
        let mut recs = vec![
            rec(0, 0, 0, 0),
            rec(0, 0, 0, 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0, 0, 0, 0),
        ];
        let want = vec![0x0000_0000, 0x0000_0000, 0x0000_0000, 0x0000_0000, 0x0000_0000];
        // phones: B AX N AE5 N AH, marker 4, two trailing silences
        let phones = [
            (77u16, 0u16, 0x0000_0000u32),
            (23, 0, 0x0000_0000),
            (61, 0, 0x0000_0000),
            (15, 5, 0x0000_0000),
            (61, 0, 0x0000_0000),
            (18, 0, 0x0000_0000),
            (4, 0, 0x0000_0000),
            (0x1b, 0, 0x0000_0000),
            (0x1b, 0, 0x0000_0000),
        ];
        for (c, s, f) in phones {
            recs.push(rec(c, s, t4(c) | f, 0));
        }
        builder_seed(&mut recs, 5);
        if let Some(m4) = recs.iter().position(|r| r.code == 4) {
            if let Some(k) = recs[m4..].iter().position(|r| r.code == 0x1b) {
                recs[m4 + k].flags |= 0x100;
            }
        }
        recs.push(rec(0xff, 0, 0, 0)); // the ring's 0xff terminator
        let want_phones = [
            0x0000_01c0u32, 0x0000_0040, 0x0000_00f0, 0x0000_0070, 0x0000_00c0,
            0x0000_004c, 0x0000_0000, 0x0000_0100, 0x0000_0000,
        ];
        (recs, want.into_iter().chain(want_phones).collect())
    }


    /// The builder pre-state the passes run on: the word-start 0x100, the
    /// fold 0x30 on stressed vowels, the phrase-final 0x8|0x4 on the
    /// word-final vowel, and the 0x100 on the first closing silence
    /// (records()/ring() produce exactly this; the tests mirror it).
    fn builder_seed(recs: &mut [RecView], phone_start: usize) {
        let mut last_vowel: Option<usize> = None;
        for (k, r) in recs.iter_mut().enumerate().skip(phone_start) {
            if k == phone_start {
                r.flags |= 0x100; // the word-start bit
            }
            if r.stress != 0 {
                r.flags |= 0x30; // the fold
            }
            // the nucleus test mirrors the vowel branch's own LX/RX skip
            // (0x1c00edcb-0x1c00edda): LX/RX are vowel-class but never the
            // phrase-final nucleus.
            let feat = t1_feature(u32::from(r.code));
            if feat & 0x1000_0000 != 0 && r.code != 0x1b && r.code != 0x1e && r.code != 0x1d {
                last_vowel = Some(k);
            }
        }
        if let Some(k) = last_vowel {
            recs[k].flags |= 0x08 | 0x04;
        }
    }

    #[test]
    fn banana_flags_match_the_engine_ring() {
        let (mut recs, want) = banana_ring();
        stress_adjacent_flags(&mut recs, 5);
        syllable_flags(&mut recs, 5);
        for (i, w) in want.iter().enumerate() {
            assert_eq!(recs[i].flags, *w, "rec[{i}] code {} want {w:#x} got {:#x}", recs[i].code, recs[i].flags);
        }
    }

    #[test]
    fn hello_flags_match_the_engine_ring() {
        let t4 = crate::sv::engine_tables::t4_feature;
        let mut recs = vec![
            rec(0, 0, 0, 0),
            rec(0, 0, 0, 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0, 0, 0, 0),
        ];
        let phones = [
            (75u16, 0u16), // /H
            (13, 5),       // EH5
            (30, 0),       // LX
            (39, 0),       // OW
            (4, 0),
            (0x1b, 0),
            (0x1b, 0),
        ];
        for (c, s) in phones {
            recs.push(rec(c, s, t4(c), 0));
        }
        builder_seed(&mut recs, 5);
        // the first closing silence carries the builder 0x100 bit
        if let Some(m4) = recs.iter().position(|r| r.code == 4) {
            if let Some(k) = recs[m4..].iter().position(|r| r.code == 0x1b) {
                recs[m4 + k].flags |= 0x100;
            }
        }
        recs.push(rec(0xff, 0, 0, 0)); // terminator
        let want: [(usize, u32); 7] = [
            (5, 0x01f0),
            (6, 0x0070),
            (7, 0x0060),
            (8, 0x00cc),
            (9, 0x0000),
            (10, 0x0100),
            (11, 0x0000),
        ];
        stress_adjacent_flags(&mut recs, 5);
        syllable_flags(&mut recs, 5);
        for (i, w) in want {
            assert_eq!(recs[i].flags, w, "record {i} code {}", recs[i].code);
        }
    }

    #[test]
    fn fox_flags_match_the_engine_ring() {
        let t4 = crate::sv::engine_tables::t4_feature;
        let mut recs = vec![
            rec(0, 0, 0, 0),
            rec(0, 0, 0, 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0, 0, 0, 0),
        ];
        let phones = [(67u16, 0u16), (17, 5), (85, 0), (65, 0), (28, 0), (4, 0), (0x1b, 0), (0x1b, 0)];
        for (k, (c, s)) in phones.iter().enumerate() {
            let mut seed = if k == 0 { 0x100 } else { 0 };
            if *s != 0 {
                seed |= 0x30; // the stress fold
            }
            recs.push(rec(*c, *s, t4(*c), seed));
        }
        if let Some(m4) = recs.iter().position(|r| r.code == 4) {
            if let Some(k) = recs[m4..].iter().position(|r| r.code == 0x1b) {
                recs[m4 + k].flags |= 0x100;
            }
        }
        recs.push(rec(0xff, 0, 0, 0)); // terminator
        let want: [(usize, u32); 8] = [
            (5, 0x01b0),
            (6, 0x003c),
            (7, 0x0024),
            (8, 0x0024),
            (9, 0x0024),
            (10, 0x0000),
            (11, 0x0100),
            (12, 0x0000),
        ];
        stress_adjacent_flags(&mut recs, 5);
        syllable_flags(&mut recs, 5);
        for (i, w) in want {
            assert_eq!(recs[i].flags, w, "record {i} code {}", recs[i].code);
        }
    }

    #[test]
    fn cafe_and_cabana_flags_match_the_engine_rings() {
        let t4 = crate::sv::engine_tables::t4_feature;
        // cafe: K AE F EY4
        let mut recs = vec![
            rec(0, 0, 0, 0),
            rec(0, 0, 0, 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0, 0, 0, 0),
        ];
        for (c, s) in [(84u16, 0u16), (15, 0), (67, 0), (31, 4), (4, 0), (0x1b, 0), (0x1b, 0)] {
            recs.push(rec(c, s, t4(c), 0));
        }
        builder_seed(&mut recs, 5);
        if let Some(m4) = recs.iter().position(|r| r.code == 4) {
            if let Some(k) = recs[m4..].iter().position(|r| r.code == 0x1b) {
                recs[m4 + k].flags |= 0x100;
            }
        }
        recs.push(rec(0xff, 0, 0, 0)); // terminator
        let want_cafe = [0x01c0u32, 0x0040, 0x00f0, 0x007c, 0x0000, 0x0100, 0x0000];
        stress_adjacent_flags(&mut recs, 5);
        syllable_flags(&mut recs, 5);
        for (k, w) in want_cafe.iter().enumerate() {
            assert_eq!(recs[5 + k].flags, *w, "cafe rec[{k}] code {} want {w:#x} got {:#x}", recs[5 + k].code, recs[5 + k].flags);
        }
        // cabana: KX AX B AE5 N AH
        let mut recs = vec![
            rec(0, 0, 0, 0),
            rec(0, 0, 0, 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0x1b, 0, t4(0x1b), 0),
            rec(0, 0, 0, 0),
        ];
        for (c, s) in [
            (85u16, 0u16),
            (23, 0),
            (77, 0),
            (15, 5),
            (61, 0),
            (18, 0),
            (4, 0),
            (0x1b, 0),
            (0x1b, 0),
        ] {
            recs.push(rec(c, s, t4(c), 0));
        }
        builder_seed(&mut recs, 5);
        if let Some(m4) = recs.iter().position(|r| r.code == 4) {
            if let Some(k) = recs[m4..].iter().position(|r| r.code == 0x1b) {
                recs[m4 + k].flags |= 0x100;
            }
        }
        recs.push(rec(0xff, 0, 0, 0)); // terminator
        let want_cabana = [0x01c0u32, 0x0040, 0x00f0, 0x0070, 0x00c0, 0x004c, 0x0000, 0x0100, 0x0000];
        stress_adjacent_flags(&mut recs, 5);
        syllable_flags(&mut recs, 5);
        for (k, w) in want_cabana.iter().enumerate() {
            assert_eq!(recs[5 + k].flags, *w, "cabana rec[{k}] code {} want {w:#x} got {:#x}", recs[5 + k].code, recs[5 + k].flags);
        }
    }
}
