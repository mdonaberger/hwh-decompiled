// law: the DEMO CAPTION page table (readout 002 §2 + the ticket-003
// re-measure's full frame-read) — the op-5 caption SURFACES observed in
// the golden capture, embedded as data. v0 uses the OBSERVED pages
// verbatim; the demo pages stay the ONLY demo source (the runtime paging
// law below — now the decoded chop law, PARITY-REFREEZE round 81 — never
// applies to the demo walk).
//
// Windows are half-open golden-tick windows [start, end), pinned to the
// FIRST capture frame showing each page (the capture is event-driven, so
// boundaries are frame-granular, not tick-exact). Page texts are frame-
// transcribed; the natural TNR-14 advance table reproduces every page's
// measured ink width within −0.6..+8.0 px (25/25 pages, ticket-003
// measurement) — the widths corroborate the transcriptions.
//
// CORRECTIONS this ticket made against readout 002 §2's provisional table
// (proj44.py — its own readout called it "partially wrong"; frame-read
// today over the full capture):
//   * 1560-1620 is "I was calling to see if you wanted to come to the
//     dance with me on" — NOT "See you at school tomorrow.  Bye." (that
//     page exists at 1937, from Matt's NEXT para);
//   * 1665-1710 shows "Saturday." at FULL brightness (atlas ink 143 px ≈
//     golden 134-137 px at the > 150 threshold; core luma 204 ≈ every
//     other page) — NOT "Matt just asked me to the dance!" and NOT faded;
//     the readout's half-brightness observation was an artifact of scoring
//     the wrong (long) page — the fade law has no surviving observation
//     ([VERIFY] retired for this corpus);
//   * 1710 shows "Matt!!?  I'd love to!" (with "to") — durations.json's
//     binding was CONTENT-right at 1710 after all; the readout's t1710
//     "off by one page" correction pointed at the wrong page table row;
//   * the table now runs to the demo's last caption (3135, "He makes me
//     so mad!"), which the 44-pair window never reached.
#![allow(dead_code)]

/// One observed caption page: golden-tick window [start, end) + text.
struct Page {
    start: u16,
    end: u16,
    text: &'static str,
}

/// The frame-pinned pages, in capture order (ticket-003 frame reads;
/// evidence/003 crop PNGs + the width table in the readout).
const PAGES: &[Page] = &[
    Page { start: 315, end: 450, text: "Gary's parents just left for the evening and he thought this might be the" },
    Page { start: 450, end: 585, text: "perfect time to take care of some important business." },
    Page { start: 585, end: 720, text: "The school dance was in two days and he still hadn't gotten up the nerve" },
    Page { start: 720, end: 795, text: "to ask Lilly to be his date." },
    Page { start: 795, end: 885, text: "This is the phone call he had been dreading for days." },
    Page { start: 930, end: 1035, text: "Hello, is this Lilly?  This is Gary." },
    Page { start: 1095, end: 1200, text: "Oh, hi Gary. What's up?" },
    Page { start: 1200, end: 1335, text: "I was...uh, just wondering, uh... if you would like to..." },
    Page { start: 1335, end: 1470, text: "Could you hold on for a minute  Gary, I have another call." },
    Page { start: 1470, end: 1560, text: "Hey, Lilly?  This is Matt." },
    Page { start: 1560, end: 1665, text: "I was calling to see if you wanted to come to the dance with me on" },
    Page { start: 1665, end: 1710, text: "Saturday." },
    Page { start: 1710, end: 1800, text: "Matt!!?  I'd love to!" },
    Page { start: 1800, end: 1937, text: "Great, babe.  Saturday I'll pick you up at seven." },
    Page { start: 1937, end: 2025, text: "See you at school tomorrow.  Bye." },
    Page { start: 2025, end: 2116, text: "Bye!" },
    Page { start: 2116, end: 2250, text: "Gary, you still there?  I have great  news!" },
    Page { start: 2250, end: 2325, text: "Matt just asked me to the dance!" },
    Page { start: 2325, end: 2445, text: "This is wonderful, I've liked him forever!" },
    Page { start: 2445, end: 2580, text: "Oh." },
    Page { start: 2580, end: 2715, text: "Well, I was just calling to ask for the homework in math." },
    // P11 ends at 2865, NOT 2880: durations.json "clear f00097@2865" — the
    // golden band is blank over the 95.5–96.0 s segment gap (2865–2880);
    // the 15-tick trim is the same event that pins op18-14#4's onset
    // (readout 004 §3/§8).
    Page { start: 2715, end: 2865, text: "I don't know, I don't do my homework.  Call someone else." },
    Page { start: 2880, end: 2912, text: "Bye." },
    Page { start: 2912, end: 3075, text: "Who does that Matt think he is.  He knew I was going to ask Lilly out." },
    Page { start: 3075, end: 3135, text: "He makes me so mad!" },
    // ---- the school conversation (readout 002 §3): the LUT gap closed.
    // Windows are the durations segments ×30 EXACTLY (7/7 frame-exact);
    // texts are the durations/hhi para texts verbatim. P18 wraps to 4
    // pages @ 4260/4320/4380/4500 (golden px 483/664/1222/719); the page
    // word split is the one whose per-page ink matches those measured px
    // (the same advance-table corroboration every page above carries) —
    // [VERIFY] frame transcription of the 4 pages, paging law stays
    // LUT-only. The band is blank over the Gary-exit gap [4605,4710) and
    // after Matt's 4830 exit (the exits are the para-tail op-16s).
    Page { start: 3675, end: 3765, text: "Hey man, what's going on?" },
    Page { start: 3765, end: 3945, text: "You should know! You stole Lilly! You are my friend, why would you do that?" },
    Page { start: 3945, end: 4095, text: "Hey man, I'm sorry.  I didn't know it was so important." },
    Page { start: 4095, end: 4230, text: "Okay, we're cool.  I just want to stay friends." },
    Page { start: 4230, end: 4260, text: "Me too!" },
    Page { start: 4260, end: 4320, text: "Oh, by the way.  As long" },
    Page { start: 4320, end: 4380, text: "as we're still friends, I think I" },
    Page { start: 4380, end: 4500, text: "should tell you that I signed you up to clean out the rat cages" },
    Page { start: 4500, end: 4605, text: "in biology class.  I'll see you later." },
    Page { start: 4710, end: 4830, text: "Let's see how much he likes peanut butter in his track shoes." },
];

/// The caption page active at golden `tick`, if any — the ONLY page source
/// (wrong-page rows must never be drawn; LUT only). Windows do not overlap
/// and are half-open; between windows (885..930, 1035..1095, 3135..3675,
/// the Gary-exit gap 4605..4710, 4830..) the well band is bare.
pub fn page_at(tick: u16) -> Option<&'static str> {
    PAGES
        .iter()
        .find(|p| tick >= p.start && tick < p.end)
        .map(|p| p.text)
}

/// Every page text (test fixture: coverage of the demo atlas + widths).
pub fn all_pages() -> impl Iterator<Item = &'static str> {
    PAGES.iter().map(|p| p.text)
}

// ---- runtime caption pages (ticket L3 — corpus captions) ----------------
//
// The demo LUT above is frame-transcribed OBSERVED data and stays the ONLY
// demo page source. Non-demo plays carry no transcription, but they DO
// carry their own para text: the runtime oracle (`paras::RuntimeWindows`,
// the play's durations.json) keys every measured window by the para's
// normalized text. These functions bind caption pages for such plays —
// the play's OWN text over its OWN windows — so the viewer shows which
// line is spoken (owner report 2026-11-01: no dialogue text at the bottom
// of the 005 video; the surface was gated off because no page source
// existed for non-demo plays).
//
// Paging law (PARITY-REFREEZE round 81 — decoded, no longer [VERIFY]): the
// real paging is the MAIN16 speech-span chopper, not audio word timing at
// the page level. The freeze engine (recomp play_hhi @ 2b0987ef,
// `paginate_segment`) displayed ONE PAGE PER CHOPPED SPEECH SPAN
// (`FUN_1158_39be` → WordReplace → chop `FUN_1158_3c10`, 76-byte span cap,
// tier order \r / sentence / clause / word) and posted one cue per span;
// golden pixel probes confirm it (PARITY-REFREEZE readout): bioclass seg 11
// (113 bytes) shows BOTH pages with a direct flip at golden tick 1308
// (page 1 = "…just so I can", page 2 = "get a real-live look at their
// insides,"), and the golden never blanks between consecutive segment
// pages — a segment's display window extends to the NEXT segment's onset
// (the transcriber's `end` is that onset minus the quantization; the
// "marquee" the oracle notes describe is these successive chop pages
// flipping directly, no horizontal scroll, no fade — pixel-verified).
// Multi-span rows tile the extended window proportionally by span byte
// length, round-half-up (`2*window*cum + total) / (2*total)`) — the
// measured flip lands within the 1–3-tick capture-quantization band
// (golden 1308 ↔ law 1304–1305). The hold is RESTRICTED TO THE BOUND RUN
// (the walk's `bind_run_rows` ranges, `state.lut_runs`): the golden
// CLEARS the band at every caption-stream end — para tails (pixel-probed
// ×3: 826, 1062, 1516, each end+2) — and holds only across a stream's own
// transcription slack (528..557 probed held); the freeze engine extended
// across the flat LUT instead and carried the stale-gap residual in its
// pins. The one residual this law still carries: the op-13 BEAT inside
// bioclass para 4 (the golden clears at 1634 between Gary's and Mr.
// Sternwell's sentences) — a stream break the flat rows cannot see; the
// freeze pin carries it too.

/// One runtime caption page: half-open tick window [start, end) + the para
/// text as displayed (whitespace-normalized — `paras::normalize_para_text`,
/// the oracle's own key form).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct RuntimePage {
    pub start: u16,
    pub end: u16,
    pub text: String,
}

/// Page capacity datum: the natural TNR-14 advance (1/16 px) of the widest
/// OBSERVED demo page — 7068 = 441.8 px, school P14 ("You should know! You
/// stole Lilly! You are my friend, why would you do that?"). KEPT as the
/// measured band-fit reference (the LUT header cites it); the runtime
/// paging no longer derives from it — the chopper's 76-byte span cap
/// (`speech::MAX_SPAN`) is the band-fit mechanism, the same spans the
/// original's own caption pages carry (the golden renders them in-band by
/// construction).
pub const PAGE_MAX_ADV_16: i32 = 7068;

/// The clear-quantization lag: the golden's caption stream closes TWO
/// ticks after the LUT's inclusive `end` — pixel-probed ×4 on bioclass
/// (826, 1062, 1516, 1634 = window end + 2; the LUT `end_tick` is
/// inclusive per 005.meta's floor decomposition). The tail page's half-open
/// window therefore runs `end` and `end + 1` inked, first blank at `end + 2`.
pub const CAPTION_CLEAR_LAG: u16 = 2;

/// Page one LUT row (the freeze `paginate_segment` law): the row text
/// chopped into speech spans (`speech::chop`, [`speech::MAX_SPAN`]), the
/// display window extending to `next_onset` when it lies past `end` (the
/// hold law — the golden never blanks between consecutive segment pages),
/// multi-span rows tiling that window proportionally by span byte length
/// (round-half-up), the last page closing the window. A degenerate row
/// (`end <= start`) binds no pages — the freeze's
/// `end_tick > start_tick` filter. `next_onset` = the following row's
/// visual onset (`None` for the last row: its page closes at `end` + the
/// [`CAPTION_CLEAR_LAG`]).
pub fn pages_of_row(text: &str, start: u16, end: u16, next_onset: Option<u16>) -> Vec<RuntimePage> {
    // An empty row (a durations segment with no text) binds NO caption —
    // `Some("")` would draw nothing anyway; None is the honest state.
    if text.is_empty() || end <= start {
        return Vec::new();
    }
    let window_end = next_onset
        .filter(|&n| n > end)
        .unwrap_or(end + CAPTION_CLEAR_LAG) as i64;
    let start_i = start as i64;
    let spans = crate::speech::chop(text.as_bytes(), crate::speech::MAX_SPAN);
    if spans.len() <= 1 {
        return vec![RuntimePage {
            start,
            end: window_end as u16,
            text: text.to_string(),
        }];
    }
    // round-half-up(window · cum / total); the last page closes the window.
    let window = window_end.max(start_i) - start_i;
    let total: i64 = spans.iter().map(|&(s, e)| (e - s) as i64).sum();
    let bytes = text.as_bytes();
    let mut pages = Vec::with_capacity(spans.len());
    let mut cum = 0i64;
    let mut prev = start;
    for (k, &(s, e)) in spans.iter().enumerate() {
        cum += (e - s) as i64;
        let b = if k + 1 == spans.len() {
            window_end as u16
        } else {
            (start_i + (2 * window * cum + total) / (2 * total)) as u16
        };
        pages.push(RuntimePage {
            start: prev,
            end: b,
            text: String::from_utf8_lossy(&bytes[s..e]).trim().to_string(),
        });
        prev = b;
    }
    pages
}

/// Page one para over an EXECUTED window (ticket A1): the walk arms this
/// for the paras the runtime-LUT page paths cannot draw — INJECTED paras
/// (marker rows never match real ticks), FLOORED paras (no row at all)
/// and STAGE DIRECTIONS (markered rows that never speak). The split law is
/// the LUT-row law verbatim ([`pages_of_row`]) — chop spans tiled
/// proportionally across the executed window; no onset extension (the
/// armed window is the para's own executed ticks, the wave-2 clear law
/// keeps inter-para gaps bare under injection).
pub fn pages_over_window(text: &str, start: u16, end: u16) -> Vec<RuntimePage> {
    pages_of_row(text, start, end, None)
}

/// The play's own caption pages over the oracle's windows (each row's key
/// IS the para text, `paras::normalize_para_text` form; empty rows page to
/// nothing). Test/verification view of exactly what [`runtime_page_at`]
/// draws. Sentinel-band rows (the injection/errata markers, paras.rs) are
/// skipped — they are never caption rows (the [`runtime_page_at`] law).
/// Each row's display window extends to the NEXT stored row's onset while
/// the row has a successor INSIDE ITS BOUND RUN (`runs` — the walk's
/// `bind_run_rows` ranges, `state.lut_runs`); a run's last row (and any
/// run-less row) ends at its own `end` — the golden clears at every
/// caption-stream end.
pub fn runtime_pages(lut: &crate::paras::RuntimeWindows, runs: &[(usize, usize)]) -> Vec<RuntimePage> {
    let real: Vec<&(usize, u16, u16, String)> = lut
        .segs
        .iter()
        .filter(|&&(_, s, _, _)| s < crate::paras::ERRATA_BASE)
        .collect();
    let mut out = Vec::new();
    for (i, &&(_, start, end, ref key)) in real.iter().enumerate() {
        let next_onset = real.get(i + 1).map(|&&(_, s, _, _)| s);
        let extends = in_run(runs, i).is_some_and(|(_, hi)| i < hi);
        out.extend(pages_of_row(
            key,
            start,
            end,
            if extends { next_onset } else { None },
        ));
    }
    out
}

/// The run `(lo, hi)` containing row `i`, if any (`runs` is walk-order
/// `(lo_row, hi_row)` pairs, non-overlapping).
fn in_run(runs: &[(usize, usize)], i: usize) -> Option<(usize, usize)> {
    runs.iter().copied().find(|&(lo, hi)| lo <= i && i <= hi)
}

/// The runtime caption page active at `tick` — computed lazily (the draw
/// runs per frame). The lookup walks `segs` in STORED order — exactly
/// [`runtime_pages`]' iteration — paging each row with its next stored
/// row's onset when the row continues INSIDE its bound run (`runs`, the
/// walk's `state.lut_runs`; the freeze law's `lut.get(i + 1)` restricted
/// to the caption stream — a reverse-ordered transcription never extends,
/// and a run's last row never extends) and returning the first page whose
/// window covers `tick`. Intra-run slack ticks carry the previous row's
/// held page (the golden holds them — probed at golden idx 940); a stream
/// end — every run tail — clears (the golden clears at para tails ×3,
/// pixel-probed; the op-13 beat inside bioclass para 4 stays the pin's
/// carried residual). Sentinel-band rows (starts at or above
/// [`ERRATA_BASE`] — the injection markers at MARKER_BASE sit above even
/// that) are structurally unmatchable: a marker window is a binding
/// identity for the walk, never a caption source (wave-2).
pub fn runtime_page_at(
    lut: &crate::paras::RuntimeWindows,
    runs: &[(usize, usize)],
    tick: u16,
) -> Option<String> {
    let real: Vec<&(usize, u16, u16, String)> = lut
        .segs
        .iter()
        .filter(|&&(_, s, _, _)| s < crate::paras::ERRATA_BASE)
        .collect();
    for (i, &&(_, start, end, ref key)) in real.iter().enumerate() {
        let extends = in_run(runs, i).is_some_and(|(_, hi)| i < hi);
        let next_onset = if extends {
            real.get(i + 1).map(|&&(_, s, _, _)| s)
        } else {
            None
        };
        if let Some(page) = pages_of_row(key, start, end, next_onset)
            .into_iter()
            .find(|p| tick >= p.start && tick < p.end)
        {
            return Some(page.text);
        }
    }
    None
}
