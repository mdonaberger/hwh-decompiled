//! The speech-span chopper — the decoded MAIN16.DLL span law
//! (`FUN_1158_3c10` + `FUN_1158_1c24`), restored from the freeze engine's
//! `hwh-logic::speech` (recomp @ 2b0987ef, deleted by the cutover) for the
//! caption pager (PARITY-REFREEZE, round 81): the golden caption pages are
//! ONE PAGE PER CHOPPED SPEECH SPAN, so the paging law cannot be derived
//! without the chopper that produces the spans.
//!
//! Only the chopper is restored here. The freeze module's synth-side laws
//! (voice map, duration pacing, `normalize_for_speech`, cue queue) stay
//! unrestored — the port's synth bridge carries its own, and nothing in
//! the caption channel reads them.
//!
//! Verified decode (asm-cited; wave 33k/33l dumps in `/tmp/hh/w016/`):
//!
//! - **Speech-span chopper** — `FUN_1158_1c24` (backward scan) called by
//!   the chop loop `FUN_1158_3c10`, driven by `FUN_1158_39be`
//!   order — `'\r'`×4 (`FUN_1158_3c10` @ 31643-31703), `'.','?','!','"'`
//!   (`FUN_1158_3c10` @ 31662-31665), `',',';',':'` (`FUN_1158_3c10` @
//!   31681-31684; pushes are `2c 3a 3b 2c` → t1=`,`), `' '`×4
//!   (`FUN_1158_3c10` @ 31700-31703) — the next tier only runs when the
//!   previous returned 0 (`FUN_1158_3c10` @ 31642/31661/31680). The scan
//!   starts at `pos−1` clamped to `base+0x4b` when `rel ≥ 0x4c`
//!   (`FUN_1158_3c10` @ 31632-31636, the 75-char lookback); the loop head
//!   re-checks `pos < limit`, `rel < 0x4c`, `rel ≥ 0` (`1158:1d71-1d87`).
//!   A tier char hits only after the `1048:0db0` punctuation gate on t1
//!   (`1158:1d08-1d16`) — tier 1/4 lead chars (`'\r'`, `' '`) are not
//!   punct, so they hit directly — and, for punct-gated tiers, the
//!   `1048:0e98` whitespace-after probe (`1158:1d28-1d5d`). On a hit with
//!   `rel > 0` the cursor is the delimiter position (`1158:1d97`,
//!   `1dc8-1dcf`); otherwise no boundary and the cursor falls back to the
//!   clamp position (`1158:1dae-1dbe`).

/// The chopper's span cap: scan-window `rel < 0x4c` with the clamp offset
/// `base+0x4b` (`FUN_1158_3c10` @ 31632-31636, `1158:1d7b-1d80`). Spans
/// longer than this are oversize and get chopped; pass [`MAX_SPAN`] to
/// [`chop`] for the original behavior.
pub const MAX_SPAN: usize = 0x4c;

/// Backward-scan lookback limit: `rel < 0x4c` (`1158:1d7b-1d80`).
const LOOKBACK: i64 = 0x4c;

/// One delimiter tier of the speech-span chopper (`FUN_1158_1c24` callers,
/// `FUN_1158_3c10` anchors, in try order.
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
        if !(0..LOOKBACK).contains(&rel) {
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
                        .is_some_and(|&next| is_whitespace_class(next))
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
/// (driven by `FUN_1158_39be`, PrepareToSpeakText): spans longer than
/// `max_span` are oversize and get chopped; the backward scan starts at
/// `min(end-1, start + max_span - 1)` (the `base+0x4b` clamp,
/// `FUN_1158_3c10` @ main16_raw.c:31632-36), and the tiers run in order —
/// CR, sentence, clause, word — with the next tier tried only when the
/// previous found nothing (`FUN_1158_3c10` @ 31643/31662/31681/31700).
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

#[cfg(test)]
mod tests {
    use super::{chop, find_boundary, is_punct_class, is_whitespace_class, Tier, MAX_SPAN};

    fn spans<'a>(text: &'a [u8], max_span: usize, pieces: &'a [(usize, usize)]) -> Vec<&'a str> {
        assert_eq!(chop(text, max_span), pieces.to_vec());
        pieces
            .iter()
            .map(|&(s, e)| std::str::from_utf8(&text[s..e]).unwrap())
            .collect()
    }

    #[test]
    fn punct_and_whitespace_classes() {
        for c in b"!\"'(),.:;?[]{}" {
            assert!(is_punct_class(*c), "{} should be punct", *c as char);
        }
        for c in b"abcXYZ \n\r\t0" {
            assert!(!is_punct_class(*c), "byte {:#x}", c);
        }
        assert!(is_whitespace_class(b'\n'));
        assert!(is_whitespace_class(b'\r'));
        assert!(is_whitespace_class(b' '));
        assert!(!is_whitespace_class(b'\t'));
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
        // window (3c10 @ 31642), so the clause tier runs (3c10 @ 31681) and
        // the split lands on the comma even though the space is closer to
        // the clamp — the word tier never runs (3c10 @ 31700). 40 a's +
        // ", " + 20 b's + ' ' + 40 c's.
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
    fn chop_splits_the_bioclass_seg11_two_pager() {
        // The golden-verified two-pager (PARITY-REFREEZE pixel probes):
        // seg 11 is 113 bytes, chops 75 + 38, page 1 ending "…just so I can"
        // and page 2 "get a real-live look at their insides," — the golden
        // flip at tick 1308 (recomp-proportional 1305, freeze doc).
        let text = "Not only do I think its wrong to kill these innocent animals just so I can get a real-live look at their insides,";
        assert_eq!(text.len(), 113);
        assert_eq!(chop(text.as_bytes(), MAX_SPAN), vec![(0, 75), (75, 113)]);
        // The span ends just past the word-tier space; the pager trims.
        assert_eq!(text[..75].trim_end(), "Not only do I think its wrong to kill these innocent animals just so I can");
        assert_eq!(text[75..], "get a real-live look at their insides,".to_string());
    }
}
