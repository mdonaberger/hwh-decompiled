//! Speech-block laws — the decoded speech orchestration rules of MAIN16.DLL,
//! ported as pure logic. Unwired by design: nothing here touches playback;
//! the host consumes these in a later wave.
//!
//! Verified decodes (asm-cited; wave 33k/33l dumps in `/tmp/hh/w016/`):
//!
//! - **Voice map** — `FUN_11a0_047d` jumps through a 10-entry table at
//!   `11a0:04d4` indexed by `voiceType−1` (unsigned `cmp bx,9 / ja` at
//!   `11a0:0492`): vT 1,2,3 → channel 3; vT 4,5 → channel 0; vT 6,7 →
//!   channel 2; vT 8,9 → channel 3; vT 10 → channel 2. Out-of-range
//!   voiceType leaves DX untouched — the caller's garbage flows through. We
//!   model that as [`None`]. Read the table in INDEX order, not address
//!   order: handlers `04b5`/`04ba` (dx=3) sit after `04bf`/`04c4` (dx=2) in
//!   address space (dump `/tmp/hh/w016/11a0_047d_0500.txt`).
//! - **Duration law** — `1198:0a41` (the TokenList envelope): at
//!   `1198:0b19-0b3d`, `count > 1 && dur > 0 && dur != 0x12` rewrites the
//!   thing's duration (`+0x2d`) to `0xffffffff` (indefinite); `dur == 0x12`
//!   survives as the single-tick atomic sentinel, and every other
//!   fall-through keeps the caller's literal verbatim. `0x12` is pushed as
//!   the duration literal at token select (`1158:0392`) and finish
//!   (`1198:06fd` path); re-selection rewrites −1 at `1198:0b14`.
//! - **Speech-span chopper** — `FUN_1158_1c24` (backward scan) called by
//!   the chop loop `FUN_1158_3c10`, driven by `FUN_1158_39be`
//!   order — `'\r'`×4 (`FUN_1158_3c10` @ 31643-31703), `'.','?','!','"'`
//!   (`FUN_1158_3c10` @ 31662-31665), `',',';',':'` (`FUN_1158_3c10` @
//!   31681-31684; pushes are `2c 3a 3b 2c` → t1=`,`), `' '`×4 (`FUN_1158_3c10`
//!   @ 31700-31703) — the next tier only runs when the previous
//!   returned 0 (`FUN_1158_3c10` @ 31642/31661/31680). The scan starts at `pos−1` clamped
//!   to `base+0x4b` when `rel ≥ 0x4c` (`FUN_1158_3c10` @ 31632-31636, the 75-char
//!   lookback); the loop head re-checks `pos < limit`, `rel < 0x4c`,
//!   `rel ≥ 0` (`1158:1d71-1d87`). A tier char hits only after the
//!   `1048:0db0` punctuation gate on t1 (`1158:1d08-1d16`) — tier 1/4 lead
//!   chars (`'\r'`, `' '`) are not punct, so they hit directly — and, for
//!   punct-gated tiers, the `1048:0e98` whitespace-after probe
//!   (`1158:1d28-1d5d`). On a hit with `rel > 0` the cursor is the delimiter
//!   position (`1158:1d97`, `1dc8-1dcf`); otherwise no boundary and the
//!   cursor falls back to the clamp position (`1158:1dae-1dbe`).
//! - **Cue requests** — `FUN_1158_1e01` allocates the 27-byte START record
//!   (`push 0x1b`, `1158:1e1e`; vtable word `0x9af`; `+0x10` channel long =
//!   `voice_map(voiceType)` via cwde; `+0x14` done byte = 0; `+0x19`
//!   voiceType word) and `FUN_1158_1eba` the 33-byte STOP record
//!   (`push 0x21`, `1158:1ed7`; vtable `1198:0c8c`; `+0x1d` payload dword).
//!   Both post through `1158:0eec` onto the queue at `thing+0x6e`
//!   (`1158:0f15/0f34`), where `1020:090e` inserts at the FRONT when the
//!   queue is non-empty (newest-first) and appends when empty. The done
//!   byte is polled at `1198:03bf` (`mov al, es:[bx+0x14]`).
//!
//! Porting discipline matches the rest of hwh-logic: field offsets the
//! original never reads stay unmodeled and noted.

//! The chopper's span cap: scan-window `rel < 0x4c` with the clamp offset
//!   `base+0x4b` (`FUN_1158_3c10` @ 31632-31636, `1158:1d7b-1d80`). Spans longer than this
//! are oversize and get chopped; pass [`MAX_SPAN`] to [`chop`] for the
//! original behavior.
pub const MAX_SPAN: usize = 0x4c;

/// Backward-scan lookback limit: `rel < 0x4c` (`1158:1d7b-1d80`).
const LOOKBACK: i64 = 0x4c;

/// Voice-type → speech channel (`FUN_11a0_047d`).
///
/// Jump table at `11a0:04d4` (`jmp word ptr cs:[bx+0x4d4]`, `11a0:0499`),
/// indexed by `voiceType−1` with the unsigned range check `cmp bx,9 / ja`
/// (`11a0:0492-0495`): vT 1,2,3 → 3; vT 4,5 → 0; vT 6,7 → 2; vT 8,9 → 3;
/// vT 10 → 2. Out-of-range voiceType jumps straight to the exit with DX
/// untouched — the caller's register garbage becomes the "channel". That
/// path is garbage by design, so it is modeled as [`None`] instead of a
/// number.
///
/// Transcription trap: the table must be read in INDEX order, not address
/// order. The handler bodies sit out of order in the code stream — handlers
/// `04b5`/`04ba` (dx=3) come AFTER `04bf`/`04c4` (dx=2) in address space —
/// so listing the handlers by address yields the wrong interleave
/// (1,2,3,6,7→3; 4,5→0; 8,9,10→2). See the dump
/// `/tmp/hh/w016/11a0_047d_0500.txt` (table words at `11a0:04d4`).
pub fn voice_channel(voice_type: i32) -> Option<i32> {
    match voice_type {
        1 | 2 | 3 => Some(3),
        4 | 5 => Some(0),
        6 | 7 => Some(2),
        8 | 9 => Some(3),
        10 => Some(2),
        _ => None,
    }
}

/// How a speech thing paces itself once its TokenList is bound
/// (`1198:0a41`, the TokenList envelope).
///
/// Only two outcomes exist downstream (`1198:0bc6` consumes `+0x2d` against
/// its special-value table at `1198:0c62`): the indefinite −1 rewrite
/// (poll-completion path via `1188:0c38`) and everything else — the literal
/// duration kept verbatim, of which `0x12` is the one verified atomic
/// single-tick sentinel.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Pacing {
    /// The TokenList has more than one token and the requested duration is a
    /// positive non-sentinel: the original rewrites the duration to −1
    /// (`1198:0b3a`) and completion is polled, not timed.
    Indefinite,
    /// The literal duration survives untouched. `0x12` is the verified
    /// single-tick atomic sentinel (`1198:0b32-0b38` skips the rewrite;
    /// pushed as the literal at `1158:0392`). Fall-through combos —
    /// `count <= 1` (`1198:0b1c-0b22`), `dur <= 0` (`1198:0b27-0b2d`) — also
    /// keep the literal verbatim; they are unobserved in practice and are
    /// modeled here as "not indefinite", i.e. this variant.
    SingleTick,
}

/// Apply the `1198:0a41` duration law: indefinite pacing exactly when
/// `count > 1 && dur > 0 && dur != 0x12`, the kept literal otherwise.
pub fn speech_paced_duration(count: usize, dur: i32) -> Pacing {
    if count > 1 && dur > 0 && dur != 0x12 {
        Pacing::Indefinite
    } else {
        Pacing::SingleTick
    }
}

/// The speech-text normalizer `FUN_1158_3080`
/// (decomp/main16_raw.c:30417-30790), applied between WordReplace and the
/// chop: `FUN_1158_39be` calls it at 31332, between the WordReplace call
/// (31327) and the chop loop (31346), so the chopped text IS the
/// normalized text. The synth bridge (hwh-host `espeak` module) runs this
/// at the synth boundary only — captions, `speak_pages`/`speak_start`
/// log lines, and events.jsonl keep the un-normalized template text.
///
/// Byte-level law, mutations in place (the original writes through the
/// SubString object's `CharAt` slot), in this per-byte order:
///
/// 1. **Empty → no synth.** `length == 0` early-outs with the trace
///    "Attempt to speak an empty string!" (30493-30496, string
///    `11c0:0x30c1`); empty input yields no spans downstream, so the
///    caller must not synthesize an empty result.
/// 2. **Dash rule:** `charAt(i) == '-'` and `i+1 < len-1` and
///    `charAt(i+1) == ' '` → write `','` (0x2c) at i. Binary: `mov byte
///    [bx], 0x2c` @ 1158:0x316e (file 0x6c76e). The `i+1 < len-1` bound
///    means a dash-space at the very end of the text is NOT rewritten.
/// 3. **Ellipsis rule** (flag `prev_period` init 0): flag 0 + `'.'` →
///    flag 1; flag 1 + `'.'` → write `' '` (0x20) at i, flag stays 1
///    (`mov byte [bx], 0x20` @ 1158:0x31bb, file 0x6c7bb); flag 1 + any
///    other byte → flag 0. Net law: the second dot of a run becomes a
///    space, and so do third+ dots while the run lasts.
/// 4. **Sentence-gap tracker:** if the (possibly mutated) `charAt(i)` is
///    `.` `!` `?` → `last_sentence = i`; then `if (500 < i -
///    last_sentence)` → trace + reset (`cmp ax, 500` @ 1158:0x326c, file
///    0x6c86c). TRACE-ONLY in the binary: no rejection, no truncation,
///    no text change — deliberately not modeled beyond this comment
///    (implementing it as a cap would invent behavior).
///
/// Operates on bytes, matching the original's per-index `CharAt`: every
/// rule byte (`-`, ` `, `,`, `.`, `!`, `?`) is ASCII, UTF-8 continuation
/// bytes (≥ 0x80) never match, and only ASCII bytes are ever written, so
/// the result is always valid UTF-8.
pub fn normalize_for_speech(text: &str) -> String {
    let mut bytes = text.as_bytes().to_vec();
    let len = bytes.len();
    if len == 0 {
        return text.to_string(); // law 1: empty → no synth downstream
    }
    let mut prev_period = false; // flag init 0
    // `_last_sentence` feeds ONLY the trace-only 500-char check in the
    // binary (law 4) — no observable effect, so the port keeps the
    // tracking assignments but never reads the value.
    let mut _last_sentence: usize = 0;
    for i in 0..len {
        // Dash rule (1158:0x316e).
        if bytes[i] == b'-' && i + 1 < len - 1 && bytes[i + 1] == b' ' {
            bytes[i] = b',';
        }
        // Ellipsis rule (1158:0x31bb).
        if !prev_period {
            if bytes[i] == b'.' {
                prev_period = true;
            }
        } else if bytes[i] == b'.' {
            bytes[i] = b' '; // second dot of a run → space; flag stays 1
        } else {
            prev_period = false;
        }
        // Sentence tracker on the mutated byte; the `500 < i -
        // _last_sentence` check (1158:0x326c) is trace-only in the binary.
        if matches!(bytes[i], b'.' | b'!' | b'?') {
            _last_sentence = i;
        }
    }
    // Only ASCII bytes were rewritten in place (dash rule and ellipsis
    // rule both fire on ASCII and write ASCII), so validity is preserved.
    String::from_utf8(bytes).expect("normalize_for_speech preserves UTF-8")
}

/// One delimiter tier of the speech-span chopper (`FUN_1158_1c24` callers,
///   `FUN_1158_3c10` anchors, in try order.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Tier {
    /// `'\r'`×4 — hard breaks; lead char not punct-classified, hits directly.
    HardBreak,
    /// `.`,`?`,`!`,`"` (pushed `2e 3f 21 22` → t1=`.`) — sentence enders;
    /// punct-gated, need whitespace after.
    Sentence,
    /// `,`,`;`,`:` (pushed `2c 3a 3b 2c` → t1=`,`) — clause punctuation;
    /// punct-gated, need whitespace after.
    Clause,
    /// `' '`×4 — word gaps; lead char not punct-classified, hits directly.
    Word,
}

impl Tier {
    /// The tier's t1 — the first delimiter argument, which is the only char
    /// run through the `1048:0db0` gate (`1158:1d08-1d0c` loads `[bp+0x1a]`,
    /// t1, regardless of which tier char matched).
    fn lead_char(self) -> u8 {
        match self {
            Tier::HardBreak => b'\r',
            Tier::Sentence => b'.',
            Tier::Clause => b',',
            Tier::Word => b' ',
        }
    }

    /// The full tier set pushed for this call.
    fn chars(self) -> &'static [u8] {
        match self {
            Tier::HardBreak => b"\r\r\r\r",
            Tier::Sentence => b".?!\"",
            Tier::Clause => b",;:,",
            Tier::Word => b"    ",
        }
    }

    /// True when t1 is punctuation (`1048:0db0` gate at `1158:1d0b-1d16`):
    /// sentence/clause tiers then demand the whitespace-after probe; hard
    /// breaks and word gaps hit directly.
    fn punct_gated(self) -> bool {
        is_punct_class(self.lead_char())
    }
}

/// `1048:0db0` punctuation classification: `! " ' ( ) , . : ; ? [ ] { }`.
fn is_punct_class(c: u8) -> bool {
    matches!(
        c,
        b'!' | b'"' | b'\'' | b'(' | b')' | b',' | b'.' | b':' | b';' | b'?' | b'[' | b']'
            | b'{' | b'}'
    )
}

/// `1048:0e98` whitespace classification: `\n`, `\r`, space.
fn is_whitespace_class(c: u8) -> bool {
    matches!(c, b'\n' | b'\r' | b' ')
}

/// Backward boundary scan over one span (`FUN_1158_1c24`).
///
/// Walks `text` backward from `cursor` while `pos < limit` and
/// `0 <= pos - base < 0x4c` (loop head `1158:1d71-1d87`). At each position
/// the byte is compared against `tier`'s delimiter set (`1158:1c64-1d06`);
/// on a match, a punct-gated tier probes the NEXT byte and only whitespace
/// (`1048:0e98`) confirms the boundary — a match whose probe would read at/
/// past `limit` is itself a boundary (`1158:1d22-1d26` guard); non-gated
/// tiers (hard break, word gap) confirm immediately (`1158:1d5d`).
///
/// Returns the boundary position (the delimiter byte, cursor written back at
/// `1158:1dc8-1dcf`) only when `rel > 0` (`1158:1da7-1dc4`); a hit at `base`
/// or no hit at all yields [`None`] — the original then leaves the cursor at
/// the clamp position (`1158:1dae-1dbe`) and the caller decides.
pub fn find_boundary(
    text: &[u8],
    cursor: usize,
    base: usize,
    limit: usize,
    tier: Tier,
) -> Option<usize> {
    let base = base as i64;
    let limit = limit as i64;
    let mut pos: i64 = cursor as i64;
    let mut boundary = false;
    while pos < limit {
        // Loop head: 1158:1d71-1d8d.
        let rel = pos - base; // 1158:1d65-1d6d (init at 1c4d-1c51)
        if rel >= LOOKBACK || rel < 0 {
            break; // 1158:1d7b-1d87
        }
        if boundary {
            break; // 1158:1d89-1d8d
        }
        // Body: 1158:1c64-1d61.
        if let Some(&c) = text.get(pos as usize) {
            if tier.chars().contains(&c) {
                if tier.punct_gated() {
                    if pos + 1 >= limit {
                        // Probe would read past the span end: boundary
                        // without the whitespace check (1158:1d22-1d26).
                        boundary = true;
                    } else if text
                        .get(pos as usize + 1)
                        .map_or(false, |&next| is_whitespace_class(next))
                    {
                        // Whitespace after the delimiter: boundary
                        // (1158:1d28-1d5d).
                        boundary = true;
                    }
                    // Otherwise keep scanning (1158:1d5b -> 1d61).
                } else {
                    // t1 is not punct (hard break / word gap): direct hit
                    // (1158:1d14-1d16 -> 1d5d).
                    boundary = true;
                }
            }
        }
        pos -= 1; // 1158:1d61
    }
    if boundary {
        pos += 1; // restore the delimiter position (1158:1d97)
    }
    if boundary && pos - base > 0 {
        Some(pos as usize)
    } else {
        None
    }
}

/// Top-level speech-span splitter, mirroring the chop loop `FUN_1158_3c10`
/// (driven by `FUN_1158_39be`, PrepareToSpeakText):
/// spans longer than `max_span` are oversize and get chopped; the backward
/// scan starts at `min(end-1, start + max_span - 1)` (the `base+0x4b` clamp,
/// `FUN_1158_3c10` @ main16_raw.c:31632-36), and the tiers run in order — CR,
/// sentence, clause, word — with the next tier tried only when the previous
/// found nothing (`FUN_1158_3c10` @ main16_raw.c:31643/31662/31681/31700).
///
/// Each emitted span is `(start, end)` end-exclusive over `text`. A tier hit
/// ends the span just past the delimiter byte (the cursor is written back AT
/// the delimiter, `1158:1dc8-1dcf`; the next span resumes after it). When no
/// tier finds a boundary in the window, the original leaves the cursor at
/// the clamp position (`1158:1dae-1dbe`) and the split lands there — as does
/// ours. `max_span <= 1` is degenerate (the window collapses); a progress
/// guard advances one byte at a time so `chop` always terminates. Spans
/// within `max_span` are emitted whole — the chopper path only fires on
/// oversize spans (`FUN_1158_3c10` @ 31606-08 skips the tiers otherwise).
pub fn chop(text: &[u8], max_span: usize) -> Vec<(usize, usize)> {
    let end = text.len();
    let mut spans = Vec::new();
    let mut start = 0;
    while start < end {
        let mut pos = end;
        if end - start > max_span {
            let scan = (start + max_span.saturating_sub(1)).min(end - 1);
            let hit = [
                Tier::HardBreak,
                Tier::Sentence,
                Tier::Clause,
                Tier::Word,
            ]
            .iter()
            .find_map(|&tier| find_boundary(text, scan, start, end, tier));
            pos = match hit {
                Some(p) => p + 1,
                None => scan.max(start + 1),
            };
        }
        spans.push((start, pos));
        start = pos;
    }
    spans
}

/// One decoded cue-request record as posted to the shared queue.
///
/// START is the 27-byte record `FUN_1158_1e01` allocates (`push 0x1b`,
/// `1158:1e1e`; vtable word `0x9af`; field writes in builder
/// `FUN_11a0_025c`, ~main16_raw.c:35705-35743): channel long at `+0x10` =
/// `voice_map(voiceType)` via cwde, done byte at `+0x14` cleared to 0,
/// voiceType word at `+0x19`. STOP is the 33-byte counterpart
/// (`FUN_1158_1eba`, `push 0x21` at `1158:1ed7`; vtable `1198:0c8c`) with
/// the payload dword at `+0x1d`. Completion is polled through the done byte
/// (`1198:03bf`, `mov al, es:[bx+0x14]`) — nothing here waits.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SpeechCue {
    /// The `+0x19` word of the START record.
    pub voice_type: i16,
    /// The `+0x10` channel long; [`None`] models the original's out-of-range
    /// voiceType passthrough (`FUN_11a0_047d` caller-DX garbage).
    pub channel: Option<i32>,
    /// The `+0x14` done byte, polled via `1198:03bf`.
    pub done: bool,
}

/// The shared cue queue at `thing+0x6e` (`1158:0f15/0f34`), posted through
/// `1158:0eec` → `1020:090e`.
///
/// Posting semantics are the verified `1020:090e` shape: when the queue is
/// non-empty the new record goes to the FRONT (newest-first), and when empty
/// it is appended (which is then also the front). Draining takes from the
/// front — the same end posts land on, so the most recent post is the next
/// thing seen.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct CueQueue {
    cues: Vec<SpeechCue>,
}

impl CueQueue {
    /// An empty queue.
    pub fn new() -> Self {
        CueQueue { cues: Vec::new() }
    }

    /// Post one cue (`1020:090e` semantics): front-insert when non-empty,
    /// append when empty.
    pub fn post(&mut self, cue: SpeechCue) {
        if self.cues.is_empty() {
            self.cues.push(cue);
        } else {
            self.cues.insert(0, cue);
        }
    }

    /// Take the front cue, if any.
    pub fn drain_next(&mut self) -> Option<SpeechCue> {
        if self.cues.is_empty() {
            None
        } else {
            Some(self.cues.remove(0))
        }
    }

    /// True when no cue is pending.
    pub fn is_empty(&self) -> bool {
        self.cues.is_empty()
    }

    /// Number of pending cues.
    pub fn len(&self) -> usize {
        self.cues.len()
    }
}

/// Per-voiceType speech-rate scale: original speech ≈ k_vt × sidecar PCM
/// (W35-SPEECHRATE, 109 bound paras; recomp/target/w35-rate/READOUT.md).
/// Engine truth: the per-personality rate was SVTTS.dll data (absent from
/// the iso); FUN_1198_1147 special-cases only vt 1/2/3; the DGROUP 0x3c5c
/// table (HH16.EXE 0x7405c) correlates r=+0.24 — not the rate.
/// Stage 1 (W38-RATELAND): act-anchored entries only. Full measured table
/// (voice_rates.csv): k1 1.054, k2 1.115, k5 0.816, k7 0.421, k8 0.952,
/// k10 1.316, k11 0.549, k12 0.415, k14 0.539, k17 0.421, k18 0.550,
/// k21 0.876 — stage 2, gated on the mid-para word-sync question.
pub const VOICE_RATE: [f64; 27] = [
    1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, // [0..9]
    1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, // [10..19]
    1.254, // [20] Chuck (jjfood pi21 laugh): 390/311 act anchor
    1.0,   // [21]
    1.0,   // [22]
    0.897, // [23] Ned (philned pi27 go-bonkers): act bracket, centers fire 4213
    1.0, 1.0, 1.0, // [24..26] unobserved
];

/// k for a voiceType; 1.0 for vt ≤ 0, ≥ table len, or unobserved.
pub fn voice_rate_for(vt: i32) -> f64 {
    VOICE_RATE.get(vt as usize).copied().unwrap_or(1.0)
}

#[cfg(test)]
mod tests {
    use super::{chop, find_boundary, is_punct_class, normalize_for_speech,
                speech_paced_duration, voice_channel,
                CueQueue, MAX_SPAN, Pacing, SpeechCue, Tier};

    fn spans<'a>(
        text: &'a [u8],
        max_span: usize,
        pieces: &'a [(usize, usize)],
    ) -> Vec<&'a str> {
        assert_eq!(chop(text, max_span), pieces.to_vec());
        pieces
            .iter()
            .map(|&(s, e)| std::str::from_utf8(&text[s..e]).unwrap())
            .collect()
    }

    #[test]
    fn voice_channel_table() {
        // The ten jump-table entries at 11a0:04d4, read in index order
        // (dump /tmp/hh/w016/11a0_047d_0500.txt): handlers 04b5/04ba (dx=3)
        // sit after 04bf/04c4 (dx=2) in address space — address order
        // interleaves wrong.
        assert_eq!(voice_channel(1), Some(3));
        assert_eq!(voice_channel(2), Some(3));
        assert_eq!(voice_channel(3), Some(3));
        assert_eq!(voice_channel(4), Some(0));
        assert_eq!(voice_channel(5), Some(0));
        assert_eq!(voice_channel(6), Some(2));
        assert_eq!(voice_channel(7), Some(2));
        assert_eq!(voice_channel(8), Some(3));
        assert_eq!(voice_channel(9), Some(3));
        assert_eq!(voice_channel(10), Some(2));
        // Out of range: caller-DX garbage in the original, None here
        // (11a0:0492-0495 unsigned range check).
        assert_eq!(voice_channel(0), None);
        assert_eq!(voice_channel(11), None);
    }

    #[test]
    fn paced_duration_law() {
        // count>1, dur>0, dur!=0x12: the -1 rewrite (1198:0b3a).
        assert_eq!(speech_paced_duration(2, 1), Pacing::Indefinite);
        assert_eq!(speech_paced_duration(2, 0x14), Pacing::Indefinite);
        assert_eq!(speech_paced_duration(9, 60), Pacing::Indefinite);
        // dur==0x12 survives as the single-tick sentinel (1198:0b32-0b38).
        assert_eq!(speech_paced_duration(2, 0x12), Pacing::SingleTick);
        assert_eq!(speech_paced_duration(9, 0x12), Pacing::SingleTick);
        // count<=1 keeps the literal (1198:0b1c-0b22).
        assert_eq!(speech_paced_duration(1, 0x14), Pacing::SingleTick);
        assert_eq!(speech_paced_duration(0, 0x14), Pacing::SingleTick);
        // dur==0 keeps the literal (1198:0b27-0b2d).
        assert_eq!(speech_paced_duration(2, 0), Pacing::SingleTick);
        // dur<0 keeps the literal (jle fall-through).
        assert_eq!(speech_paced_duration(2, -3), Pacing::SingleTick);
        // count<=1 beats the sentinel check ordering-wise but lands in the
        // same kept-literal class either way.
        assert_eq!(speech_paced_duration(1, 0x12), Pacing::SingleTick);
    }

    #[test]
    fn punct_and_whitespace_classes() {
        for c in b"!\"'(),.:;?[]{}" {
            assert!(is_punct_class(*c), "{} should be punct", *c as char);
        }
        for c in b"abcXYZ \n\r\t0" {
            assert_eq!(is_punct_class(*c), false, "byte {:#x}", c);
        }
        assert!(super::is_whitespace_class(b'\n'));
        assert!(super::is_whitespace_class(b'\r'));
        assert!(super::is_whitespace_class(b' '));
        assert!(!super::is_whitespace_class(b'\t'));
    }

    #[test]
    fn find_boundary_hard_break_hits_directly() {
        // '\r' is the tier-1 lead char, not punct: no whitespace-after
        // requirement — even \r\r hits.
        assert_eq!(find_boundary(b"ab\r\rcd", 5, 0, 6, Tier::HardBreak), Some(3));
        assert_eq!(find_boundary(b"ab\rcd", 4, 0, 5, Tier::HardBreak), Some(2));
    }

    #[test]
    fn find_boundary_sentence_needs_whitespace_after() {
        // ". " confirms; ".b" does not (scan keeps going, finds nothing).
        assert_eq!(find_boundary(b"a. b", 3, 0, 4, Tier::Sentence), Some(1));
        assert_eq!(find_boundary(b"a.b", 2, 0, 3, Tier::Sentence), None);
        // '?' '!' '"' all gate the same way.
        assert_eq!(find_boundary(b"x? y", 3, 0, 4, Tier::Sentence), Some(1));
        assert_eq!(find_boundary(b"x! y", 3, 0, 4, Tier::Sentence), Some(1));
        assert_eq!(find_boundary(b"x\" y", 3, 0, 4, Tier::Sentence), Some(1));
        // Match at the last span byte: the probe would read past limit, so
        // the guard itself confirms (1158:1d22-1d26).
        assert_eq!(find_boundary(b"ab.", 2, 0, 3, Tier::Sentence), Some(2));
    }

    #[test]
    fn find_boundary_respects_base_and_limit() {
        // Hit exactly at base: rel==0 is not a boundary (1158:1da7-1dac).
        assert_eq!(find_boundary(b"\rabc", 3, 0, 4, Tier::HardBreak), None);
        // Nothing before base is scanned (rel<0 exits the loop head).
        assert_eq!(find_boundary(b"xy\rz", 3, 2, 4, Tier::HardBreak), None);
        // Word tier matches its space directly.
        assert_eq!(find_boundary(b"ab cd", 4, 0, 5, Tier::Word), Some(2));
        // cursor >= limit: the head exits before any body run (1158:1d79).
        // The asm's exit path would report found with the untouched entry
        // cursor (1d91-1dac) — an artifact the chopper can never reach (it
        // always passes scan < limit); the port models no-scan as None.
        assert_eq!(find_boundary(b"abc", 3, 0, 3, Tier::Word), None);
    }

    #[test]
    fn chop_splits_at_hard_breaks() {
        let text = b"Line one\rLine two\rLine three";
        assert_eq!(
            spans(text, 12, &[(0, 9), (9, 18), (18, 28)]),
            vec!["Line one\r", "Line two\r", "Line three"]
        );
    }

    #[test]
    fn chop_splits_sentences_at_punct_space() {
        let text = b"Hello world. How are you? Great! Wow";
        assert_eq!(
            spans(text, 20, &[(0, 12), (12, 32), (32, 36)]),
            vec!["Hello world.", " How are you? Great!", " Wow"]
        );
    }

    #[test]
    fn chop_splits_at_abbreviations_like_the_original() {
        // "Mr." is punct+whitespace, so it splits — the original does too
        // (the gate checks the class pair, not whether the dot ends a word).
        // max_span=16 keeps the 16-byte remainder whole so exactly one
        // chop fires.
        let text = b"Mr. Smith went home";
        assert_eq!(
            spans(text, 16, &[(0, 3), (3, 19)]),
            vec!["Mr.", " Smith went home"]
        );
    }

    #[test]
    fn chop_falls_back_to_clause_tier() {
        // No sentence ender inside the 14-byte window: the comma tier runs
        // only because the sentence tier returned 0 (3c10 @ 31681).
        let text = b"One two three, four five";
        assert_eq!(
            spans(text, 14, &[(0, 14), (14, 24)]),
            vec!["One two three,", " four five"]
        );
    }

    #[test]
    fn chop_falls_back_to_word_tier() {
        // No punctuation at all: the space tier runs last (3c10 @ 31700).
        let text = b"abcdefghij klmnopqrst uvwxyz";
        assert_eq!(
            spans(text, 12, &[(0, 11), (11, 22), (22, 28)]),
            vec!["abcdefghij ", "klmnopqrst ", "uvwxyz"]
        );
    }

    #[test]
    fn chop_prefers_the_hard_break_tier_over_a_closer_sentence_hit() {
        // A '\r' and a closer ". " both sit inside the window: the CR tier
        // runs first and wins even though the sentence hit is nearer the
        // clamp (3c10 @ 31642 — the next tier only runs when the previous
        // returned 0). 30 a's + \r + 29 b's + ". " + 40 c's.
        let mut text = b"a".repeat(30);
        text.push(b'\r');
        text.extend_from_slice(&b"b".repeat(29));
        text.extend_from_slice(b". ");
        text.extend_from_slice(&b"c".repeat(40));
        assert_eq!(text.len(), 102);
        // Clamp scan = 75; the '.' sits at 60 (inside the window) but the
        // tier order puts the '\r' at 30 first: the span ends just past it.
        assert_eq!(chop(&text, MAX_SPAN), vec![(0, 31), (31, 102)]);
    }

    #[test]
    fn chop_prefers_the_clause_tier_over_a_closer_word_gap() {
        // ", " at 40 with a nearer space at 62: no sentence ender in the
        // window (3c10 @ 31642), so the clause tier runs (3c10 @ 31681) and the
        // split lands on the comma even though the space is closer to the
        // clamp — the word tier never runs (3c10 @ 31700). 40 a's + ", " +
        // 20 b's + ' ' + 40 c's.
        let mut text = b"a".repeat(40);
        text.extend_from_slice(b", ");
        text.extend_from_slice(&b"b".repeat(20));
        text.push(b' ');
        text.extend_from_slice(&b"c".repeat(40));
        assert_eq!(text.len(), 103);
        assert_eq!(chop(&text, MAX_SPAN), vec![(0, 41), (41, 103)]);
    }

    #[test]
    fn chop_clamps_lookback_to_75_chars() {
        // The '.' sits at rel 80 — past the 0x4c window — so the first span
        // gets no tier hit and splits at the clamp position (base+75).
        let mut text = b"a".repeat(80);
        text.extend_from_slice(b". ");
        text.extend_from_slice(&b"b".repeat(100));
        assert_eq!(text.len(), 182);
        assert_eq!(
            chop(&text, MAX_SPAN),
            vec![(0, 75), (75, 81), (81, 156), (156, 182)]
        );
        // The second span's window does reach the '.': rel = 80-75 = 5.
        assert_eq!(&text[75..81], b"aaaaa.");
    }

    #[test]
    fn chop_handles_empty_and_short_spans() {
        assert!(chop(b"", MAX_SPAN).is_empty());
        // Within max_span: emitted whole, tiers never run.
        assert_eq!(chop(b"hi", MAX_SPAN), vec![(0, 2)]);
        assert_eq!(chop(b"one line only", MAX_SPAN), vec![(0, 13)]);
    }

    #[test]
    fn cue_queue_is_newest_first() {
        let mut q = CueQueue::new();
        assert!(q.is_empty());
        assert_eq!(q.drain_next(), None);
        // Empty: append (which is also the front).
        q.post(SpeechCue { voice_type: 4, channel: Some(0), done: false });
        // Non-empty: front-insert — newest-first (1020:090e).
        q.post(SpeechCue { voice_type: 1, channel: Some(3), done: false });
        q.post(SpeechCue { voice_type: 8, channel: Some(2), done: true });
        assert_eq!(q.len(), 3);
        assert_eq!(
            q.drain_next(),
            Some(SpeechCue { voice_type: 8, channel: Some(2), done: true })
        );
        assert_eq!(
            q.drain_next(),
            Some(SpeechCue { voice_type: 1, channel: Some(3), done: false })
        );
        assert_eq!(
            q.drain_next(),
            Some(SpeechCue { voice_type: 4, channel: Some(0), done: false })
        );
        assert!(q.is_empty());
    }

    // ── normalize_for_speech (FUN_1158_3080, run 20261011-1045) ──

    #[test]
    fn normalize_empty_yields_no_synth_input() {
        // Law 1: empty → early-out; the caller must not synthesize.
        assert_eq!(normalize_for_speech(""), "");
    }

    #[test]
    fn normalize_dash_space_becomes_comma() {
        // Law 2 (write 0x2c @ 1158:0x316e).
        assert_eq!(normalize_for_speech("foo - bar"), "foo , bar");
        // No following space: untouched.
        assert_eq!(normalize_for_speech("a-b"), "a-b");
        assert_eq!(normalize_for_speech("a -b"), "a -b");
        // Dash-space at the very end: `i+1 < len-1` fails — untouched.
        assert_eq!(normalize_for_speech("a - "), "a - ");
        assert_eq!(normalize_for_speech("a -"), "a -");
    }

    #[test]
    fn normalize_second_dot_of_a_run_becomes_space() {
        // Law 3 (write 0x20 @ 1158:0x31bb): ".." → ". "; third+ dots keep
        // writing while the flag stays set ("..." → ".  ").
        assert_eq!(normalize_for_speech("a..b"), "a. b");
        assert_eq!(normalize_for_speech("..."), ".  ");
        assert_eq!(normalize_for_speech("I was...uh"), "I was.  uh");
        // A single dot is never touched; a dot after a non-dot starts a
        // new run (flag reset).
        assert_eq!(normalize_for_speech("a.b"), "a.b");
        assert_eq!(normalize_for_speech("a.b.c"), "a.b.c");
        // Flag reset through a non-dot: the last dot survives a new run…
        assert_eq!(normalize_for_speech("a...b a.b"), "a.  b a.b");
        // …and '?'/'!' also reset it (any non-dot byte).
        assert_eq!(normalize_for_speech("a..? b..c"), "a. ? b. c");
    }

    #[test]
    fn normalize_does_not_truncate_at_500_chars() {
        // Law 4: the `cmp ax,500` sentence-gap check (1158:0x326c) is
        // TRACE-ONLY — no rejection, no truncation, no text change.
        let long = "word ".repeat(200); // 1000 bytes, no sentence terminator
        assert_eq!(normalize_for_speech(&long), long);
    }

    #[test]
    fn normalize_combined_laws_in_place() {
        // WordReplace output shape: dash rule first (0x316e), ellipsis
        // second (0x31bb), tracker reads the mutated byte. "Hello - "
        // world. End.." → comma, then the run's second dot becomes a
        // space; the ' ' between the sentences resets the flag so "End."
        // keeps its single dot.
        assert_eq!(normalize_for_speech("Hello - world. End.."), "Hello , world. End. ");
    }

    #[test]
    fn voice_rate_table_stage1() {
        use super::voice_rate_for;
        assert_eq!(voice_rate_for(20), 1.254);
        assert_eq!(voice_rate_for(23), 0.897);
        for vt in [0, 1, 2, 5, 7, 11, 14, 21, 27, -3] {
            assert_eq!(voice_rate_for(vt), 1.0, "vt {vt} stays 1.0 in stage 1");
        }
    }
}
