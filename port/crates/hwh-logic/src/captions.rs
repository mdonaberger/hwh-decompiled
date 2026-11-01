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
