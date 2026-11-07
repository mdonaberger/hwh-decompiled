// law: the DEMO CAPTION page table (readout 002 §2 + the ticket-003
// re-measure's full frame-read) — the op-5 caption SURFACES observed in the
// golden capture, embedded as data. v0 uses the OBSERVED pages verbatim;
// the paging LAW (when a para wraps, which words per page) is audio-driven
// (SVTTS word timing) and NOT derivable from the 2 fps/event-driven capture
// — [VERIFY], an open law; per-para uniform or derived paging must never
// replace the LUT until that evidence exists.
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

use hwh_assets::GlyphAtlas;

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
// Paging is [VERIFY] (the same open law as the module header): the real
// paging is audio-driven (SVTTS word timing), not derivable from the
// measured windows. The declared fallback is a UNIFORM word split: a para
// whose single line would exceed the widest OBSERVED demo page wraps into
// as few near-equal word pages as fit the capacity, and a multi-page
// para's window is divided evenly on the integer lattice (half-open, no
// gaps, no overlaps). Never applied to the demo walk — `page_at` above is
// LUT-only there.

/// Page capacity: the natural TNR-14 advance (1/16 px) of the widest
/// OBSERVED demo page — 7068 = 441.8 px, school P14 ("You should know! You
/// stole Lilly! You are my friend, why would you do that?"; the
/// advance-table corroboration of captions.rs's LUT header). KEPT under
/// the wave-2 face swap: it is the only MEASURED band-fit bound (the
/// centered draw keeps its observed margins, (640 − 441.8)/2 ≈ 99 px),
/// while comic pages render narrower than the band allows (the 10px
/// comic advances measure ~0.77× TNR-14 on the demo corpus — seg 23:
/// 22028 vs 28769) — conservative, never overflowing. The
/// capacity math itself now sums the ATLAS-CARRIED advances
/// (`GlyphAtlas::advance_16`) — the same table the draw advances by.
/// Re-deriving the capacity from comic-ink measurements is an owner-
/// visible [VERIFY] follow-up, not part of the swap.
pub const PAGE_MAX_ADV_16: i32 = 7068;

/// One runtime caption page: half-open tick window [start, end) + the para
/// text as displayed (whitespace-normalized — `paras::normalize_para_text`,
/// the oracle's own key form).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct RuntimePage {
    pub start: u16,
    pub end: u16,
    pub text: String,
}

/// Advance sum of `text` in 1/16 px under the DRAW law — the ATLAS-CARRIED
/// hmtx table (`GlyphAtlas::advance_16`; wave-2: `hwh_host::draw_caption`
/// advances by the same table, so capacity and pen can never disagree).
fn ink_adv_16(_atlas: &GlyphAtlas, text: &str) -> i32 {
    // THE CAPTION PEN LAW (owner 2026-11-07: the caption/text face is the
    // serif font.bin, "related to Times"): the natural TNR-14 table —
    // font.bin's carved advances stay [VERIFY]-only (glyph_atlas header),
    // and `draw_caption` advances by the same table, so capacity and pen
    // can never disagree.
    text.bytes().map(hwh_assets::tnr14_adv::advance_16).sum()
}

/// Split `text` into `k` contiguous near-equal WORD chunks (the uniform
/// law: page i takes words `[i·nw/k, (i+1)·nw/k)`; word counts differ by
/// at most one, the remainder spread across the first pages).
fn split_words_uniform(text: &str, k: usize) -> Vec<String> {
    let words: Vec<&str> = text.split_whitespace().collect();
    let n = words.len();
    let mut pages = Vec::with_capacity(k);
    let mut lo = 0usize;
    for i in 0..k {
        // ceil-partition with the remainder on the earliest pages
        let hi = ((i + 1) * n).div_ceil(k);
        if lo >= n {
            pages.push(String::new());
        } else {
            pages.push(words[lo..hi.min(n)].join(" "));
        }
        lo = hi;
    }
    pages
}

/// Page one para's text: a single page when it fits the observed capacity,
/// else the fewest near-equal word pages where EVERY page fits
/// (`PAGE_MAX_ADV_16`; one extra page per round until the split fits —
/// terminates because k = word count puts at most one word per page).
fn page_texts(atlas: &GlyphAtlas, text: &str) -> Vec<String> {
    if ink_adv_16(atlas, text) <= PAGE_MAX_ADV_16 {
        return vec![text.to_string()];
    }
    let words = text.split_whitespace().count();
    let mut k = ((ink_adv_16(atlas, text) as i64 + PAGE_MAX_ADV_16 as i64 - 1)
        / PAGE_MAX_ADV_16 as i64) as usize;
    loop {
        let pages = split_words_uniform(text, k);
        if pages.iter().all(|p| ink_adv_16(atlas, p) <= PAGE_MAX_ADV_16) || k >= words {
            return pages;
        }
        k += 1;
    }
}

/// Page one LUT row: the row's para text paged, its window [start, end)
/// divided EVENLY across the pages on the integer lattice (page i of k
/// owns `[start + total·i/k, start + total·(i+1)/k)` — contiguous,
/// half-open; [VERIFY] the uniform-window fallback, audio-driven in the
/// real engine).
fn pages_of_row(atlas: &GlyphAtlas, text: &str, start: u16, end: u16) -> Vec<RuntimePage> {
    // An empty row (a durations segment with no text) binds NO caption —
    // `Some("")` would draw nothing anyway; None is the honest state.
    if text.is_empty() {
        return Vec::new();
    }
    let pages = page_texts(atlas, text);
    let k = pages.len() as i64;
    let total = (end as i64) - (start as i64);
    pages
        .into_iter()
        .enumerate()
        .map(|(i, text)| RuntimePage {
            start: (start as i64 + total * i as i64 / k) as u16,
            end: (start as i64 + total * (i as i64 + 1) / k) as u16,
            text,
        })
        .collect()
}

/// Page one para over an EXECUTED window (ticket A1): the walk arms this
/// for the paras the runtime-LUT page paths cannot draw — INJECTED paras
/// (marker rows never match real ticks), FLOORED paras (no row at all)
/// and STAGE DIRECTIONS (markered rows that never speak). The law is the
/// LUT-row law verbatim ([`pages_of_row`]): the para text paged by the
/// uniform split, the window divided evenly on the integer lattice.
pub fn pages_over_window(atlas: &GlyphAtlas, text: &str, start: u16, end: u16) -> Vec<RuntimePage> {
    pages_of_row(atlas, text, start, end)
}

/// The play's own caption pages over the oracle's windows (each row's key
/// IS the para text, `paras::normalize_para_text` form; empty rows page to
/// nothing). Test/verification view of exactly what [`runtime_page_at`]
/// draws. Sentinel-band rows (the injection/errata markers, paras.rs) are
/// skipped — they are never caption rows (the [`runtime_page_at`] law).
pub fn runtime_pages(atlas: &GlyphAtlas, lut: &crate::paras::RuntimeWindows) -> Vec<RuntimePage> {
    let mut out = Vec::new();
    for &(_, start, end, ref key) in lut
        .segs
        .iter()
        .filter(|&&(_, s, _, _)| s < crate::paras::ERRATA_BASE)
    {
        out.extend(pages_of_row(atlas, key, start, end));
    }
    out
}

/// The runtime caption page active at `tick` — computed lazily (only the
/// covering LUT row is paged; the draw runs per frame). The page is FOUND
/// on the same lattice [`pages_of_row`] lays down, so this and
/// [`runtime_pages`] can never disagree. Gaps between windows draw no
/// caption, exactly like the demo LUT law. Sentinel-band rows (starts at
/// or above [`ERRATA_BASE`] — the injection markers at MARKER_BASE sit
/// above even that) are structurally unmatchable: a marker window is a
/// binding identity for the walk, never a caption source (wave-2).
pub fn runtime_page_at(
    atlas: &GlyphAtlas,
    lut: &crate::paras::RuntimeWindows,
    tick: u16,
) -> Option<String> {
    let &(_, start, end, ref key) = lut
        .segs
        .iter()
        .find(|&&(_, s, e, _)| tick >= s && tick < e && s < crate::paras::ERRATA_BASE)?;
    pages_of_row(atlas, key, start, end)
        .into_iter()
        .find(|p| tick >= p.start && tick < p.end)
        .map(|p| p.text)
}
