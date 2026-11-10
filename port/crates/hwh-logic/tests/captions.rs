//! Caption page LUT gates (ticket 003): the frame-pinned demo page table —
//! window boundaries, the ticket-003 corrected pages, atlas coverage, and
//! the op-9/op-5 surface wiring through the real dispatch path.

mod common;

use common::cmd;
use hwh_logic::{apply, page_at, CelResolver, EngineState, EventLog};
use hwh_host::HeadlessHost;

#[test]
fn lut_windows_are_half_open_and_gapped() {
    assert_eq!(page_at(0), None, "tick 0 is caption-free (the title pair)");
    assert_eq!(page_at(314), None);
    assert_eq!(
        page_at(315),
        Some("Gary's parents just left for the evening and he thought this might be the")
    );
    assert_eq!(
        page_at(449),
        Some("Gary's parents just left for the evening and he thought this might be the")
    );
    assert_eq!(
        page_at(450),
        Some("perfect time to take care of some important business.")
    );
    assert_eq!(page_at(885), None, "the 885..930 gap is bare");
    assert_eq!(page_at(929), None);
    assert_eq!(page_at(930), Some("Hello, is this Lilly?  This is Gary."));
    assert_eq!(page_at(1034), Some("Hello, is this Lilly?  This is Gary."));
    assert_eq!(page_at(1035), None, "the 1035..1095 gap is bare");
}

#[test]
fn lut_carries_the_ticket003_corrected_pages() {
    // The corrections over readout 002 §2's provisional table (frame-read
    // evidence in the captions module header + evidence/003 crops):
    assert_eq!(
        page_at(1560),
        Some("I was calling to see if you wanted to come to the dance with me on"),
        "NOT \"See you at school tomorrow.  Bye.\" (that page is at 1937)"
    );
    assert_eq!(
        page_at(1665),
        Some("Saturday."),
        "NOT \"Matt just asked me to the dance!\" and NOT faded (full brightness)"
    );
    assert_eq!(
        page_at(1710),
        Some("Matt!!?  I'd love to!"),
        "the t1710 page, with \"to\""
    );
    assert_eq!(page_at(1937), Some("See you at school tomorrow.  Bye."));
    assert_eq!(page_at(3134), Some("He makes me so mad!"));
    assert_eq!(page_at(3135), None, "the last caption clears before the school scene");
    // Ticket 005: P11 clears at 2865, not 2880 — durations "clear
    // f00097@2865"; the 95.5–96.0 s band blank is real (readout 004 §8).
    assert_eq!(
        page_at(2864),
        Some("I don't know, I don't do my homework.  Call someone else.")
    );
    assert_eq!(page_at(2865), None, "P11 clears at 2865 — the golden band blank");
    assert_eq!(page_at(2879), None, "the 2865..2880 gap is bare");
    assert_eq!(page_at(2880), Some("Bye."));
}

#[test]
fn lut_carries_the_school_pages_per_readout_002_section3() {
    // The school conversation (readout 002 §3 — 7/7 windows = the durations
    // segments exactly; texts verbatim from durations/hhi).
    assert_eq!(page_at(3674), None, "the pre-school band is bare");
    assert_eq!(page_at(3675), Some("Hey man, what's going on?"));
    assert_eq!(page_at(3764), Some("Hey man, what's going on?"));
    assert_eq!(
        page_at(3765),
        Some("You should know! You stole Lilly! You are my friend, why would you do that?")
    );
    assert_eq!(
        page_at(3945),
        Some("Hey man, I'm sorry.  I didn't know it was so important.")
    );
    assert_eq!(page_at(4095), Some("Okay, we're cool.  I just want to stay friends."));
    assert_eq!(page_at(4230), Some("Me too!"));
    // P18 = 4 pages @ 4260/4320/4380/4500 (golden px 483/664/1222/719).
    assert_eq!(page_at(4260), Some("Oh, by the way.  As long"));
    assert_eq!(page_at(4319), Some("Oh, by the way.  As long"));
    assert_eq!(page_at(4320), Some("as we're still friends, I think I"));
    assert_eq!(page_at(4380), Some("should tell you that I signed you up to clean out the rat cages"));
    assert_eq!(page_at(4500), Some("in biology class.  I'll see you later."));
    assert_eq!(page_at(4604), Some("in biology class.  I'll see you later."));
    // The Gary-exit gap and Matt's exit band are blank.
    assert_eq!(page_at(4605), None, "the Gary-exit gap [4605,4710) is bare");
    assert_eq!(page_at(4709), None);
    assert_eq!(
        page_at(4710),
        Some("Let's see how much he likes peanut butter in his track shoes.")
    );
    assert_eq!(page_at(4829), Some("Let's see how much he likes peanut butter in his track shoes."));
    assert_eq!(page_at(4830), None, "blank after Matt's 4830 exit");
}

#[test]
fn every_page_is_single_line_atlas_text() {
    for text in hwh_logic::all_pages() {
        assert!(!text.contains('\n'), "single-line law");
        for ch in text.bytes() {
            assert!((32..=126).contains(&ch), "char {:?} outside the 95-code atlas", ch as char);
        }
    }
}

/// The op-9 → title surface wiring: apply sets the surface, recompose draws
/// it into the host frame at slot 53, restage clears it (the golden scene-
/// change law), and the hold expires by itself.
#[test]
fn op9_sets_title_surface_and_restage_clears_it() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    // The resolver is DESIGN-keyed (the cast cutover): seed Gary's ACTR
    // row (slot 6 → design 16) so the staged actor carries the right
    // design — the law under test here is the title z-order, not cast
    // resolution.
    state.cast.insert(6, 16);
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 57,
            y: 42,
            pose: 1,
            mood: 3,
            z: 7,
        }],
    });

    let mut title = cmd(9, &[4, 0, 0]); // shape only; the raw token matters
    title.args = vec![
        "4".to_string(),
        "\\rFriends\\sForever?\\0".to_string(),
        "0".to_string(),
    ];
    apply(&title, 0, &mut state, &mut events, &mut cels, &mut host).expect("op 9");
    assert_eq!(
        state.title_active.as_ref().map(|(t, _)| t.as_str()),
        Some("Friends Forever?"),
        "the display text is the unescaped token"
    );
    // The surface PERSISTS until the next restage (ticket 002 closure —
    // the measured law: 005's title stands 0..384; THE END 25 golden
    // frames; demo T2 to the 3240 restage). This fixture's op-9 carries NO
    // text after it -> the persist arm. The demo T1 (text after) takes the
    // R3 hold 60 — the other branch. The 60-tick TITLE_HOLD_TICKS is the
    // line-COMPLETION law either way, not the visible window.
    assert_eq!(
        state.title_active.as_ref().unwrap().1,
        hwh_logic::timeline::TITLE_PERSIST_TICKS,
        "the overlay persists (until = the persist sentinel; only a restage clears it)"
    );
    assert!(events.iter().any(|e| matches!(e, hwh_logic::TimelineEvent::TitleCard { .. })));

    // The composed frame carries the ink at the law geometry (readout 002
    // §1, the 36 px centered-band atlas) — and the OWNER RULING 2026-11-05
    // (round-5 demo-sv.mp4 review) draws the title TOPMOST: nothing
    // occludes it. Every mask pixel must be realized slot 53 in the live
    // plane — Gary's body, the face piece, the mouth band, the dressing
    // and the chrome all pass UNDER the title (this REVERSES the
    // behind-actors allowance of readout 003 §Evidence #7).
    let mut fb = hwh_host::Framebuffer::new();
    let ext = hwh_host::draw_title(&mut fb, "Friends Forever?", 134);
    let plane = host.frame().plane();
    let mut mismatches = 0u32;
    for (i, &b) in fb.plane().iter().enumerate() {
        if b != hwh_host::TITLE_SLOT {
            continue; // not title ink in the mask
        }
        if plane[i] != hwh_host::TITLE_SLOT {
            mismatches += 1;
        }
    }
    assert_eq!(
        mismatches, 0,
        "the live frame carries the title ink fully visible — title TOPMOST (owner ruling 2026-11-05)"
    );
    assert!(ext.pixels > 1000);

    // The overlay is LIVE past stamp+60 (the persist law — the v0 hold
    // expiry was the visible-window/line-completion conflation)…
    let live = state
        .title_active
        .as_ref()
        .map(|(_, until)| *until == hwh_logic::timeline::TITLE_PERSIST_TICKS)
        .unwrap();
    assert!(live, "the persist sentinel holds the overlay live at 61");
    // …and a restage clears it immediately (golden: scene change replaces
    // the overlay, f00114 t3255).
    state.restage(&hwh_host::Shot {
        scene_id: 20,
        actors: vec![hwh_host::Placement {
            slot: 6,
            x: 58,
            y: 50,
            pose: 1,
            mood: 3,
            z: 2,
        }],
    });
    assert_eq!(state.title_active, None, "restage clears the title overlay");
}

/// The op-5 caption at a captioned tick: recompose draws the LUT page in
/// slot 61 (LUT only — wrong pages must never be drawn).
#[test]
fn caption_page_draws_from_the_lut_at_captioned_ticks() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut events = EventLog::new();
    let mut state = EngineState::new();
    state.restage(&hwh_host::Shot {
        scene_id: 14,
        actors: vec![],
    });
    // An op that recomposes (op 1 play action, ticket 001) at tick 930
    // redraws the frame; the LUT page 930..1035 draws.
    apply(&cmd(1, &[6, 1]), 930, &mut state, &mut events, &mut cels, &mut host).expect("action");
    let mut fb = hwh_host::Framebuffer::new();
    let ext = hwh_host::draw_caption(
        &mut fb,
        cels.font.as_ref().expect("font.bin"),
        "Hello, is this Lilly?  This is Gary.",
    );
    let plane = host.frame().plane();
    // Collision-safe ink pass: glyph boxes may overlap by a pixel (same
    // ink color), so the mask's WRITE SET — not the bit count — must all
    // be slot 61 in the live frame.
    let mut mismatches = 0u32;
    for (i, &b) in fb.plane().iter().enumerate() {
        if b == hwh_host::CAPTION_SLOT && plane[i] != hwh_host::CAPTION_SLOT {
            mismatches += 1;
        }
    }
    assert_eq!(mismatches, 0, "every caption ink pixel is slot 61 in the live frame");
    assert_eq!(ext.first_row, 313, "caps on 313 (band-top 312)");
    assert_eq!(ext.last_row, 325, "descender ink to 325");
}

// ---- ticket L3: the caption band byte gates -----------------------------
//
// The caption well band (window rows 312..=333 — band-top 312, descenders
// 326) carries the caption ink OVER the theater's own well art (the
// marquee pinks / dark seating — slots ≠ 61) and NOTHING else draws there:
// the chrome bottom line is row 271, the title band rows 128..175. The
// caption is the topmost compose stage (7 — readout 002), so the exact
// byte law is SET EQUALITY of slot-61 pixels:
//   live band slot-61 positions == the page's draw_caption mask positions
// — which pins the drawn page's glyph bytes exactly AND proves bareness
// (the pre-L3 gap/005 bands carry zero slot-61 pixels, measured on the
// baseline frames). That is the demo rows' no-regression gate and the 005
// rows' binding proof.

const BAND_ROWS: std::ops::Range<i32> = 312..334;
const PLANE_W: usize = hwh_host::STAGE_W as usize;

/// The band byte law: `expected_page`'s mask ⇔ live band slot-61 set.
fn assert_band_matches(plane: &[u8], page: Option<&str>, atlas: &hwh_assets::GlyphAtlas) {
    let mut mask = hwh_host::Framebuffer::new();
    if let Some(text) = page {
        hwh_host::draw_caption(&mut mask, atlas, text);
        assert!(
            mask.plane().contains(&hwh_host::CAPTION_SLOT),
            "the expected page {text:?} drew no ink at all"
        );
    }
    let mut missing = 0u32;
    let mut extra = 0u32;
    for y in BAND_ROWS {
        for x in 0..PLANE_W {
            let i = y as usize * PLANE_W + x;
            match (
                mask.plane()[i] == hwh_host::CAPTION_SLOT,
                plane[i] == hwh_host::CAPTION_SLOT,
            ) {
                (true, false) => missing += 1,
                (false, true) => extra += 1,
                _ => {}
            }
        }
    }
    assert_eq!(
        missing, 0,
        "band slot-61 pixels the page law requires are absent"
    );
    assert_eq!(
        extra, 0,
        "band carries caption-colored ink where the page draws none (wrong/dimmed page)"
    );
}

/// The demo band byte gate through the REAL walk (no oracle → the demo
/// LUT behind `captions_enabled`): captioned ticks carry exactly the LUT
/// page's ink — the school windows included (the readout-002 §3 pages) —
/// and the between-window gaps stay bare. Nothing in the demo path moved
/// in ticket L3: these rows must be byte-identical to the pre-L3 band.
#[test]
fn demo_band_bytes_match_the_lut_pages_through_the_walk() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let atlas = cels_font(&assets);
    let bytes = std::fs::read(common::repo_root().join("demo.hhi")).expect("demo.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse demo");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(hwh_assets::SoundClock::open(
        &common::repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    // Captioned: P6 (phone), school P13, P18 page 1 + page 3 (the 4-page
    // wrap); bare: the 885..930 gap and the 3135..3675 gap.
    let surface = [980, 3720, 4260, 4400, 900, 3300];
    let seen = std::cell::RefCell::new(Vec::new());
    hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            if let hwh_logic::WalkProgress::Surface { tick, .. } = p {
                seen.borrow_mut().push((tick, frame.plane().to_vec()));
            }
        },
        None,
    )
    .expect("walk demo");
    // The walk may surface EXTRA probe ticks (the armed-glide start/mid/end
    // probes ride the surface — ticket 001); every REQUESTED tick must
    // surface (last write wins on duplicates).
    let mut by_tick: std::collections::HashMap<u16, Vec<u8>> = std::collections::HashMap::new();
    for (tick, plane) in seen.into_inner() {
        by_tick.insert(tick, plane);
    }
    for &tick in &surface {
        let plane = by_tick
            .get(&tick)
            .unwrap_or_else(|| panic!("tick {tick} never surfaced"));
        let page = hwh_logic::page_at(tick);
        assert_band_matches(plane, page, &atlas);
        if [980, 3720, 4260, 4400].contains(&tick) {
            assert!(page.is_some(), "t={tick} must be a captioned LUT tick");
        } else {
            assert!(page.is_none(), "t={tick} must be an LUT gap");
        }
    }
}

/// The 005 corpus captions (ticket L3): walked WITH its durations.json
/// oracle, the band now carries the play's OWN para text over the oracle's
/// windows — page-exact at a 1-page para, both a first and a LAST page of
/// the 5-page long para — and stays bare in the oracle's gaps (the pre-L3
/// band was bare everywhere: the regression the owner reported).
#[test]
fn corpus_005_band_carries_its_own_pages_over_the_lut_windows() {
    let root = common::repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
    )
    .expect("005 durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "005-lut/durations.json",
    )
    .expect("parse 005 oracle");
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let atlas = cels_font(&assets);
    let bytes = std::fs::read(root.join("example hhi/005.hhi")).expect("005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(hwh_assets::SoundClock::open(
        &root.join("iso_extract"),
    ));
    let mut events = EventLog::new();
    // Windowed: 500 = seg 25's single page; 800 + 1400 = the long seg 23
    // (first + last page of its 5-page split); 4000 = seg 1's first page.
    // Bare: 380 (pre-first-window, the title card era), 2050 (the 67.5–70 s
    // gap), 4300 (past the last window).
    let surface = [500, 800, 1400, 4000, 380, 2050, 4300];
    let seen = std::cell::RefCell::new(Vec::new());
    hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            if let hwh_logic::WalkProgress::Surface { tick, .. } = p {
                seen.borrow_mut().push((tick, frame.plane().to_vec()));
            }
        },
        Some(lut.clone()),
    )
    .expect("walk 005");
    // The walk may surface EXTRA probe ticks (the armed-glide probes —
    // ticket 001); every REQUESTED tick must surface (last write wins).
    let mut by_tick: std::collections::HashMap<u16, Vec<u8>> = std::collections::HashMap::new();
    for (tick, plane) in seen.into_inner() {
        by_tick.insert(tick, plane);
    }
    for &tick in &surface {
        let plane = by_tick
            .get(&tick)
            .unwrap_or_else(|| panic!("tick {tick} never surfaced"));
        let page = hwh_logic::captions::runtime_page_at(&lut, &[], tick);
        assert_band_matches(plane, page.as_deref(), &atlas);
        match tick {
            500 | 800 | 1400 | 4000 => {
                assert!(
                    page.is_some(),
                    "t={tick} inside an oracle window must be captioned"
                );
            }
            380 | 2050 | 4300 => {
                assert!(
                    page.is_none(),
                    "t={tick} is an oracle gap — the band stays bare"
                );
            }
            _ => unreachable!(),
        }
    }
}

/// THE PAGE JOIN BINDING LAW (ticket 000 item 2, golden frames
/// f00148/f00150): a mid-para command starts a new caption page and the
/// durations.json transcription joins pages with a space — so the
/// extraction must leave one space at every dropped mid-para command.
/// Before the fix, four 005 paras missed text identity ("System.The",
/// "peice!I'm", "Dr ?I", "YesDouble" glues) and floored to 17 ticks; now
/// exactly ONE floors — the Hawaii para, whose LUT transcription provably
/// dropped the "Dr" word of its short first page (the lossy read the walk
/// reports openly, never guesses).
#[test]
fn corpus_005_lut_binds_every_para_but_the_lossy_hawaii_transcription() {
    let root = common::repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
    )
    .expect("005 durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "005-lut/durations.json",
    )
    .expect("parse 005 oracle");
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let bytes = std::fs::read(root.join("example hhi/005.hhi")).expect("005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(hwh_assets::SoundClock::open(
        &root.join("iso_extract"),
    ));
    let mut events = EventLog::new();
    let stats = hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &[],
        &mut |_, _| {},
        Some(lut),
    )
    .expect("walk 005");
    let paras: Vec<_> = stats
        .lines
        .iter()
        .filter(|l| l.kind.starts_with("para"))
        .collect();
    assert_eq!(paras.len(), 25, "005 walks 25 para lines");
    let floored: Vec<_> = paras
        .iter()
        .filter(|l| l.kind == "para(floored)")
        .collect();
    assert_eq!(floored.len(), 1, "every para but one binds its LUT window");
    assert_eq!(paras.iter().filter(|l| l.kind == "para").count(), 24);
    let notes = &stats.para_unbound;
    assert_eq!(notes.len(), 1, "the one identity miss is reported openly");
    assert!(
        notes[0].contains("Hawaii"),
        "the miss is the lossy Hawaii transcription: {notes:?}"
    );
}

/// The paging law itself ([VERIFY]-flagged uniform fallback — captions.rs):
/// short paras stay one page spanning the whole window; the long para
/// wraps to exactly ceil(adv/CAPACITY) pages, every page within the
/// observed capacity, the word split uniform (page 1 pinned exactly), and
/// each row's pages tile its window contiguously on the integer lattice.
/// (WAVE-2 re-baseline: the comic advances measure ~0.77× TNR-14 on the
/// TNR-14 law (the caption face stays the frozen bioclass atlas;
/// the comic face serves the TITLE).)
#[test]
fn runtime_paging_is_the_chop_pagination_law() {
    let root = common::repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
    )
    .expect("005 durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "005-lut/durations.json",
    )
    .expect("parse 005 oracle");

    let pages = hwh_logic::captions::runtime_pages(&lut, &[]);
    assert!(!pages.is_empty());

    // Every derived page is one chopped speech span — within the chopper's
    // 76-byte span cap (`speech::MAX_SPAN`) — and the pages are the play's
    // own text (a demo LUT string must never appear).
    for p in &pages {
        assert!(
            p.text.len() <= hwh_logic::speech::MAX_SPAN,
            "page {:?} exceeds the chopper's span cap",
            p.text
        );
        assert!(
            !hwh_logic::all_pages().any(|demo| demo == p.text),
            "a demo LUT page leaked into the runtime table"
        );
    }
    // Pages tile each row's display window: contiguous, half-open, no gaps
    // or overlaps. The window is the row's own [start, end + lag) EXTENDED
    // to the next STORED row's onset when that lies past end (the freeze
    // law's `lut.get(i + 1)` — 005's transcription is stored
    // reverse-chronologically, so no row extends and every window closes at
    // its own end + the clear lag).
    let real: Vec<_> = lut
        .segs
        .iter()
        .filter(|&&(_, s, _, _)| s < hwh_logic::paras::ERRATA_BASE)
        .collect();
    for (i, &&(_, start, end, _)) in real.iter().enumerate() {
        let window_end = real
            .get(i + 1)
            .map(|&&(_, s, _, _)| s)
            .filter(|&n| n > end)
            .unwrap_or(end + hwh_logic::captions::CAPTION_CLEAR_LAG);
        let mut row: Vec<_> = pages
            .iter()
            .filter(|p| p.start >= start && p.end <= window_end)
            .collect();
        row.sort_by_key(|p| p.start);
        assert!(!row.is_empty(), "window [{start},{window_end}) has no pages");
        let mut cursor = start;
        for p in row {
            assert_eq!(p.start, cursor, "pages must tile contiguously");
            cursor = p.end;
        }
        assert_eq!(cursor, window_end, "pages must cover the whole window");
    }

    // Short para: one page, the whole window, the display form (normalized
    // single spaces — "double O 5" verbatim).
    let single = pages
        .iter()
        .find(|p| p.text == "Freeze double O 5")
        .expect("seg 7 page");
    assert_eq!(
        (single.start, single.end),
        (3180, 3227),
        "seg 7 = 106.0–107.5 s ×30, closed at end + the clear lag (2)"
    );

    // The long para (seg 23, [780,1410), 347 bytes): 7 chop pages —
    // sentence/clause tier boundaries inside the 76-byte windows — tiled
    // byte-proportionally (round-half-up) across the window. The first,
    // a mid page and the last pinned exactly (the restored freeze law's
    // own spans; the former uniform word split produced 5 different
    // pages).
    let long: Vec<_> = pages
        .iter()
        .filter(|p| p.start >= 780 && p.end <= 1412)
        .collect();
    assert_eq!(long.len(), 7, "seg 23 chops into 7 speech spans");
    assert_eq!(
        long[0].text,
        "We got word that some crazy doctor is making a new gun,",
        "the chopper's first span (sentence tier at the comma-space)"
    );
    assert_eq!((long[0].start, long[0].end), (780, 889), "byte-proportional tile");
    assert_eq!(
        long[3].text,
        "System.",
        "the transcription's page-join 'System.' glue is its own short span"
    );
    assert_eq!(
        (long[6].start, long[6].end),
        (1350, 1412),
        "the last page closes the window + the clear lag (2); the grown
         window shifts the byte-proportional tile by one tick"
    );
    // The lazy per-tick lookup agrees with the table view.
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, &[], 800).as_deref(),
        Some(long[0].text.as_str())
    );
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, &[], 1400).as_deref(),
        Some(long[6].text.as_str()),
        "the last page shows through its window (half-open)"
    );
    // 1410 closes seg 23 and opens seg 24's window [1410,1560) — the next
    // para's page, never a stale one (no extension: the next STORED row is
    // earlier in time, the freeze law's filter rejects it).
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, &[], 1410).as_deref(),
        Some("Oh my, that is some powerful peice! I'm sure I could handel it.")
    );
    // The true gaps stay bare: [0,390), [2025,2100), past the last window
    // (005 never extends — reverse-stored rows).
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, &[], 380), None);
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, &[], 2050), None);
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, &[], 4300), None);
}

/// The resolver's caption atlas — the same instance the draw law consumes.
fn cels_font(assets: &hwh_assets::Assets) -> hwh_assets::GlyphAtlas {
    CelResolver::new(assets)
        .font
        .expect("the caption atlas resolves")
        .clone()
}

/// THE CLEAR LAW (wave-2, scout-captionfont §1.3/§1.4): under real-speech
/// injection the ARMED PAGES are the sole caption source — the dispatch
/// gates the runtime-LUT arm on `para_lut.injected.is_empty()`, so a base
/// LUT row can never paint an armed gap. The defect this pins (probed on
/// bioclass): the tick-keyed arm filled every armed gap with the golden
/// SENTENCE grid — band inked 397..4510 with only four bare gaps, showing
/// text nobody was speaking (e.g. sentence 7 across the [1099,1221) true
/// silence), so the caption effectively never disappeared.
///
/// Fixture: the 005 play + its oracle + ONE synthetic injection on the
/// Hawaii para — exactly bioclass's shape (the walk-surface identity
/// misses the table, so the injection adds a FRESH marker row and every
/// base window is retained). A 100-tick fixture WAV arms its caption
/// pages over [2025, 2125); the lossy base row [2100, 2160)
/// ("? I thought you were still in Hawaii?" — the transcription the para's
/// walk surface misses) covers ticks the armed pages do not. Pre-wave-2,
/// the band painted that row from 2125 — the para's own wrong text after
/// its real audio ended. Under the clear law it stays bare.
#[test]
fn injected_walks_leave_the_armed_gaps_bare() {
    use hwh_assets::{Assets, SoundClock};
    use hwh_host::{HeadlessHost, Palette, CAPTION_SLOT};

    fn band_inked(plane: &[u8], w: usize) -> bool {
        (312..=333).any(|y| (0..w).any(|x| plane[y * w + x] == CAPTION_SLOT))
    }

    let root = common::repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
    )
    .expect("005 durations.json");
    let base = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "005-lut/durations.json",
    )
    .expect("parse 005 oracle");

    // The fixture WAV (the errata test's law): 22050 Hz × 1 s = 30 ticks;
    // ×3⅓ s of silence ≈ 100 ticks via frames = rate × 100/30.
    let dir = std::env::temp_dir().join("hwh-wave2-clear-law");
    std::fs::create_dir_all(&dir).expect("temp dir");
    let frames = 22050 * 10 / 3; // 100 ticks at the floor(frames×30/rate) law
    let mut wav = Vec::with_capacity(44 + frames as usize * 2);
    wav.extend_from_slice(b"RIFF");
    wav.extend_from_slice(&((36 + frames as usize * 2) as u32).to_le_bytes());
    wav.extend_from_slice(b"WAVEfmt ");
    wav.extend_from_slice(&16u32.to_le_bytes());
    wav.extend_from_slice(&1u16.to_le_bytes()); // PCM mono
    wav.extend_from_slice(&22050u32.to_le_bytes());
    wav.extend_from_slice(&88200u32.to_le_bytes());
    wav.extend_from_slice(&2u16.to_le_bytes());
    wav.extend_from_slice(&16u16.to_le_bytes());
    wav.extend_from_slice(b"data");
    wav.extend_from_slice(&((frames as usize * 2) as u32).to_le_bytes());
    wav.resize(44 + frames as usize * 2, 0);
    std::fs::write(dir.join("hawaii.wav"), &wav).expect("write wav");
    let durs = vec![hwh_logic::paras::InjectedDuration {
        key: hwh_logic::paras::normalize_para_text("Dr ? I thought you were still in Hawaii?"),
        voice: b'?',
        ticks: (frames * 30 / 22050) as u16,
        file: dir.join("hawaii.wav").display().to_string(),
    }];
    assert_eq!(durs[0].ticks, 100, "the fixture measures 100 ticks");
    let lut = hwh_logic::paras::RuntimeWindows::with_injections(
        Some(&base),
        &durs,
        "wave2-clear-law-cache",
    )
    .expect("table");
    // The base rows are RETAINED (the Hawaii surface misses them — a fresh
    // marker row was appended): the lossy row still answers at 2140, in
    // both tables — only the dispatch GATE keeps it off the band.
    assert_eq!(
        hwh_logic::paras::normalize_para_text("? I thought you were still in Hawaii?"),
        "? I thought you were still in Hawaii?",
        "the lossy key needs no normalization"
    );
    let atlas = cels_font(&Assets::open(&root).expect("assets"));
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&base, &[], 2140).as_deref(),
        Some("? I thought you were still in Hawaii?"),
        "the base row [2100,2160) covers the armed gap"
    );
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, &[], 2140).as_deref(),
        Some("? I thought you were still in Hawaii?"),
        "the row survives the injection — the clear-law gate is what bares it"
    );

    let bytes = std::fs::read(root.join("example hhi/005.hhi")).expect("005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005");
    let mut host = HeadlessHost::new(Palette::from_realized(Assets::open(&root).expect("assets").realized()));
    let assets = Assets::open(&root).expect("assets");
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(SoundClock::open(&root.join("iso_extract")));
    timeline.set_duration_injections(lut.injection_map());
    let mut events = EventLog::new();
    let surface: Vec<u16> = (1900..2600).collect();
    let ink = std::cell::RefCell::new(std::collections::HashMap::<u16, bool>::new());
    let band = std::cell::RefCell::new(std::collections::HashMap::<u16, Vec<u8>>::new());
    let stats = hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            if let hwh_logic::WalkProgress::Surface { tick, .. } = p {
                ink.borrow_mut().insert(
                    tick,
                    band_inked(frame.plane(), frame.width() as usize),
                );
                if tick == 2050 || tick == 2140 {
                    band.borrow_mut().insert(tick, frame.plane().to_vec());
                }
            }
        },
        Some(lut.clone()),
    )
    .expect("walk 005");

    // The injected para arms its caption pages over the EXECUTED window.
    let injected: Vec<_> = stats
        .lines
        .iter()
        .filter(|l| l.kind == "para(injected)")
        .collect();
    assert_eq!(injected.len(), 1, "exactly the Hawaii para is injected");
    assert_eq!(
        injected[0].window,
        Some((2025, 2125)),
        "the executed window = voice open 2025 + the REAL 100 ticks"
    );
    assert!(
        stats
            .lines
            .iter()
            .all(|l| matches!(l.kind, "para" | "para(injected)" | "stage" | "title")),
        "fixture shape: LUT paras + the one injection + non-text stage/title lines — got {:?}",
        stats
            .lines
            .iter()
            .filter(|l| !matches!(l.kind, "para" | "para(injected)" | "stage" | "title"))
            .map(|l| (l.kind, l.window))
            .collect::<Vec<_>>()
    );

    // THE LAW: band inked exactly over the armed window (the armed pages
    // are the sole source), bare in every armed gap — including 2140,
    // where the base row would have painted pre-wave-2. The ±1 boundary
    // ticks ride the surface-frame law (the frame at an op-7 stamp
    // recomposes BEFORE the command applies) — measured, not assumed.
    let mut mismatches = Vec::new();
    for &tick in &surface {
        let inked = ink.borrow().get(&tick).copied();
        let want = (2025..2125).contains(&tick);
        if inked != Some(want) {
            mismatches.push((tick, inked, want));
        }
    }
    assert!(
        mismatches.iter().all(|&(t, _, _)| t == 2025 || t == 2124 || t == 2125 || t == 2126),
        "only the ±1 armed-window boundary ticks may deviate (the surface-frame law): got {mismatches:?}"
    );

    // The armed window's band bytes are the armed page's own draw; the
    // armed gap is byte-bare (set equality — the assert_band_matches law).
    let pages = hwh_logic::captions::pages_over_window(&durs[0].key, 2025, 2125);
    assert_eq!(pages.len(), 1, "the short para is a single page");
    assert_band_matches(
        band.borrow().get(&2050).expect("2050 surfaced"),
        Some(pages[0].text.as_str()),
        &atlas,
    );
    assert_band_matches(band.borrow().get(&2140).expect("2140 surfaced"), None, &atlas);
    assert!(stats.ticks_monotonic, "the injected walk stays monotonic");
}

/// LAW #1 (scout-fseriallaws) through the REAL demo walk: a title's
/// overlay lives exactly its line — T1 (inline text, the R3 arm) clears at
/// stamp+60, T2 (a tail title with later content) clears at its line's
/// completion 3240 (the restage lands on the same tick — the readings
/// coincide), and THE END — the last line's title, followed only by bare
/// async riders — PERSISTS to the walk's end (25 golden frames).
#[test]
fn title_overlay_lives_its_line_and_the_end_persists() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let bytes = std::fs::read(common::repo_root().join("demo.hhi")).expect("demo.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse demo");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(hwh_assets::SoundClock::open(
        &common::repo_root().join("iso_extract"),
    ));
    let mut events = EventLog::new();
    let surface: Vec<u16> = [30u16, 61, 3239, 3241].iter().copied().chain((4640..=4830u16).step_by(30)).collect();
    let seen = std::cell::RefCell::new(std::collections::BTreeMap::<u16, Vec<u8>>::new());
    hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            // The post-apply Command frame overwrites the pre-apply Surface
            // frame at a shared tick (the applied state IS the tick's video).
            let tick = match p {
                hwh_logic::WalkProgress::Command { tick, .. }
                | hwh_logic::WalkProgress::Surface { tick, .. } => tick,
            };
            seen.borrow_mut().insert(tick, frame.plane().to_vec());
        },
        None,
    )
    .expect("walk demo");
    // Title-band ink census (the band origin 134 + the 36 px comic ink
    // cols 108..519; the caption band sits at 313+ — outside this box).
    let title_ink = |map: &std::collections::BTreeMap<u16, Vec<u8>>, t: u16| -> usize {
        let f = map.get(&t).unwrap_or_else(|| panic!("surface frame at {t}"));
        let sw = hwh_host::STAGE_W as usize;
        let mut n = 0usize;
        for y in 130..180usize {
            for x in 30..610usize {
                if f[y * sw + x] == hwh_host::TITLE_SLOT {
                    n += 1;
                }
            }
        }
        n
    };
    let frames = seen.into_inner();
    // T1 (the R3 inline-text arm — the L0 chunk-head line's title, text
    // after it in the same line): visible at 30, cleared at its hold end
    // 60 (the landed R3 law: stamp+60).
    assert!(title_ink(&frames, 30) > 500, "T1 ink up at 30");
    assert!(title_ink(&frames, 61) < 50, "T1 cleared at its R3 hold 60");
    // T2 (a tail title, later content exists): visible at 3239, gone at
    // its line's completion 3240 (golden title2 3180..3240 EXACT).
    assert!(title_ink(&frames, 3239) > 500, "T2 ink up at 3239");
    assert!(title_ink(&frames, 3241) < 50, "T2 cleared at its line completion 3240");
}

/// LAW #1's final-leg on 005 (the scout's THE END case lives there, not in
/// the demo): Dr X's last para line carries the THE END title with NO text
/// after it and NO later content line — the sentinel survives and the
/// overlay stands from its stamp to the walk's end ("band static to
/// natural end ... with THE END on stage", durations.json).
#[test]
fn the_end_title_persists_through_the_005_tail() {
    let assets = hwh_assets::Assets::open(&common::repo_root()).expect("assets");
    let bytes = std::fs::read(common::repo_root().join("example hhi/005.hhi")).expect("005.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse 005");
    let mut host = HeadlessHost::new(hwh_host::Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(hwh_assets::SoundClock::open(
        &common::repo_root().join("iso_extract"),
    ));
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &std::fs::read_to_string(
            common::repo_root()
                .join("golden/macos9/sessions/user-corpus-captures/005-lut/durations.json"),
        )
        .expect("005 lut"),
        "golden/macos9/sessions/user-corpus-captures/005-lut/durations.json",
    )
    .expect("lut parse");
    let mut events = EventLog::new();
    let surface: Vec<u16> = (3960u16..=5320u16).step_by(30).collect();
    let seen = std::cell::RefCell::new(std::collections::BTreeMap::<u16, Vec<u8>>::new());
    hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            let tick = match p {
                hwh_logic::WalkProgress::Command { tick, .. }
                | hwh_logic::WalkProgress::Surface { tick, .. } => tick,
            };
            seen.borrow_mut().insert(tick, frame.plane().to_vec());
        },
        Some(lut),
    )
    .expect("walk 005");
    let frames = seen.into_inner();
    let title_ink = |map: &std::collections::BTreeMap<u16, Vec<u8>>, t: u16| -> usize {
        let f = map.get(&t).unwrap_or_else(|| panic!("surface frame at {t}"));
        let sw = hwh_host::STAGE_W as usize;
        let mut n = 0usize;
        for y in 130..180usize {
            for x in 30..610usize {
                if f[y * sw + x] == hwh_host::TITLE_SLOT {
                    n += 1;
                }
            }
        }
        n
    };
    // THE END stamps right after Dr X's para wraps (the ink onset between
    // 4020 and 4080) and the sentinel is never bound — the overlay stands
    // UNCHANGED to the walk's natural end (the golden "band static to
    // natural end ... with THE END on stage", durations.json).
    assert!(title_ink(&frames, 4020) < 50, "no THE END ink before its stamp");
    assert!(title_ink(&frames, 4080) > 500, "THE END ink up at 4080");
    assert!(title_ink(&frames, 5280) > 500, "THE END persists at the walk's end");
}

/// PARITY-1 acceptance through the REAL bioclass oracle + walk: the golden
/// LUT binds the play's paras at ABSOLUTE golden ticks — the four covered
/// paras carry their run windows (narrator segs 1-7 = 0..824, Gary 8-9 =
/// 968..1060, Susan 10-12 = 1122..1514, Susan 13-14 = 1536..1780; the
/// `"end": null` tail is an OPEN row and invents no window), the
/// uncovered remainder floors, the click offset (`playback_start_s`
/// 13.23) puts the caption grid on the play clock (probe ticks 0/50/1503
/// captioned, gaps 900/1520 bare), and the band bytes are the pages' own
/// draw. The freeze law (recomp play_hhi @ 2b0987ef `bind_para_segments`
/// + `sec_to_tick`), restored.
#[test]
fn corpus_bioclass_paras_bind_golden_runs_over_the_click_anchored_lut() {
    use hwh_assets::{Assets, SoundClock};
    use hwh_host::Palette;
    let root = common::repo_root();
    let lut_text = std::fs::read_to_string(
        root.join("golden/macos9/sessions/original-bioclass/durations.json"),
    )
    .expect("bioclass durations.json");
    let lut = hwh_logic::paras::RuntimeWindows::from_durations_json(
        &lut_text,
        "original-bioclass/durations.json",
    )
    .expect("parse bioclass oracle");
    assert_eq!(lut.segs.len(), 14, "14 closed rows (the null-end row is open)");
    assert_eq!(lut.open.len(), 1, "the display-freeze tail row");
    // The click offset: seg 1 starts AT the click (13.23 s = tick 0) and
    // the run windows land on golden ticks, not video-absolute ticks.
    let narrator = "Today was the day that Susan had been dreading all year.  They were supposed to dissect frogs in her biology class. However, Susan is an animal lover and believes that she should not have to participate.  Not only that, but she faints at the first sight of blood!  Unfortunately for her, this counted as 20% of their final grade, and with a C minus in the class, she cannot afford to take a zero.";
    let gary = "So Susan, are you ready to cut up Mr. Froggie?";
    let susan = "Very funny Gary.  Not only do I think its wrong to kill these innocent animals just so I can get a real-live look at their insides, but I'm probably going to pass out or throw up before I make the first cut.";
    let stella = "I hate to say I told you so, but.... if you had worked a little harder in this class up until now, you could stand by your beliefs and take the F.";
    let mut used = vec![false; lut.segs.len()];
    assert_eq!(lut.bind_run(narrator, &mut used), Some((0, 824)), "narrator run 0..824");
    assert_eq!(lut.bind_run(gary, &mut used), Some((968, 1060)), "Gary run 968..1060");
    assert_eq!(lut.bind_run(susan, &mut used), Some((1122, 1514)), "Susan run 1122..1514");
    assert_eq!(lut.bind_run(stella, &mut used), Some((1536, 1780)), "Stella run 1536..1780");
    // The caption stream's runs (the same rows the walk records into
    // `state.lut_runs`), in walk order.
    let mut used = vec![false; lut.segs.len()];
    let runs: Vec<(usize, usize)> = [narrator, gary, susan, stella]
        .iter()
        .filter_map(|t| lut.bind_run_rows(t, &mut used).map(|(_, rows)| rows))
        .collect();
    assert_eq!(runs, vec![(0, 6), (7, 8), (9, 11), (12, 13)], "the four run row ranges");

    let assets = Assets::open(&root).expect("assets");
    let atlas = cels_font(&assets);
    let bytes = std::fs::read(root.join("bioclass.hhi")).expect("bioclass.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("parse bioclass");
    let mut host = HeadlessHost::new(Palette::from_realized(assets.realized()));
    let mut cels = CelResolver::new(&assets);
    let mut timeline = hwh_logic::Timeline::with_clock(SoundClock::open(&root.join("iso_extract")));
    let mut events = EventLog::new();
    // The acceptance probes: 50/1503 captioned (golden idx 446/1900 — tick
    // 0's first-command stamp surfaces as Command progress, never a
    // Surface frame, so its band is asserted at 50 after the identical
    // page identity below), 544 (golden idx 940 — the transcription-slack
    // hold probe), 900 (the on-screen-action gap 824..968) and
    // 1520 (1514..1536).
    let surface = [50u16, 544, 900, 1503, 1520];
    let frames = std::cell::RefCell::new(std::collections::HashMap::<u16, Vec<u8>>::new());
    let stats = hwh_logic::dispatch::walk_play_opt(
        &play,
        &mut cels,
        &mut host,
        &mut timeline,
        &mut events,
        &surface,
        &mut |p, frame| {
            if let hwh_logic::WalkProgress::Surface { tick, .. } = p {
                frames.borrow_mut().insert(tick, frame.plane().to_vec());
            }
        },
        Some(lut.clone()),
    )
    .expect("walk bioclass");

    // THE RUN WINDOWS on the executed line units (the walk-log law): the
    // four covered paras at their golden windows; everything after the LUT
    // (the null-end tail begins line 5's region) floors — the derived
    // cadence legitimately owns only what the measurement does not cover.
    let windows: Vec<Option<(u16, u16)>> =
        stats.lines.iter().map(|l| l.window).collect();
    assert_eq!(
        &windows[1..5],
        &[
            Some((0, 824)),
            Some((968, 1060)),
            Some((1122, 1514)),
            Some((1536, 1780)),
        ],
        "the four LUT-covered paras at absolute golden ticks: {windows:?}"
    );
    // THE ABSOLUTE-TICK WALK: run-bound paras advance the cursor to their
    // window start before the line begins — the arrivals (and therefore
    // the speech opens and inline stage ops) sit on the golden ticks, not
    // on the previous line's completion.
    let arrivals: Vec<u16> = stats.lines.iter().map(|l| l.arrival).collect();
    assert_eq!(
        &arrivals[2..5],
        &[968, 1122, 1536],
        "Gary/Susan/Susan lines begin at their golden window starts: {arrivals:?}"
    );
    assert!(
        stats.lines[5..].iter().all(|l| l.window.is_none()),
        "the LUT-uncovered remainder floors (no invented windows)"
    );
    // Gus's entrance staging must not appear before the golden-observable
    // bound (golden idx ≤ 2084 = tick 1688): the "What's up dudes?" line
    // region arrives only after the derived cascade from 1780.
    let gus_line = stats
        .lines
        .iter()
        .find(|l| {
            l.key
                .as_deref()
                .is_some_and(|k| k.to_lowercase().contains("what's up dudes"))
        })
        .expect("the Gus entrance line walked");
    assert!(
        gus_line.arrival >= 1780,
        "Gus enters after the LUT's last bound window, got arrival {}",
        gus_line.arrival
    );

    // THE CAPTION GRID: the play's own sentences over the golden windows
    // (tick-keyed — the click offset puts them on the play clock), paged
    // by the restored freeze law (chop spans, byte-proportional tiles)
    // with the hold RESTRICTED to the caption stream (the bound run): the
    // golden holds across a stream's transcription slack (528..557,
    // golden idx 940 probed) and CLEARS at every stream end (para tails —
    // golden clears at 826/1062/1516, each end+2).
    let p0 = hwh_logic::captions::runtime_page_at(&lut, &runs, 0)
        .expect("tick 0 inside seg 1's window");
    assert!(
        normalize_starts(&p0, "Today was the day that Susan had been dreading"),
        "tick 0 carries seg 1's sentence, got {p0:?}"
    );
    let p50 = hwh_logic::captions::runtime_page_at(&lut, &runs, 50).expect("tick 50 captioned");
    assert_eq!(p50, p0, "tick 50 stays on seg 1's page");
    let p544 = hwh_logic::captions::runtime_page_at(&lut, &runs, 544)
        .expect("tick 544 captioned (golden idx 940 — the transcription-slack hold)");
    assert!(
        normalize_starts(&p544, "participate. Not only that, but she faints"),
        "tick 544 carries seg 5's page through the 528..559 slack (the golden holds it), got {p544:?}"
    );
    let p1503 = hwh_logic::captions::runtime_page_at(&lut, &runs, 1503)
        .expect("tick 1503 inside seg 12's window (golden idx 1900)");
    assert!(
        normalize_starts(&p1503, "I'm probably going to pass out or throw up"),
        "tick 1503 carries Susan's line, got {p1503:?}"
    );
    // THE MARQUEE DECODE (PARITY-REFREEZE pixel probes): seg 11's 113-byte
    // line chops into TWO pages flipping directly at the byte-proportional
    // tick 1304 (golden 1308 — the 1–3-tick capture-quantization band);
    // the golden shows both texts verbatim.
    let p1300 = hwh_logic::captions::runtime_page_at(&lut, &runs, 1300)
        .expect("tick 1300 inside seg 11's first chop page");
    assert_eq!(
        p1300, "Not only do I think its wrong to kill these innocent animals just so I can",
        "seg 11 page 1 is the chopper's 75-byte span (golden page verbatim)"
    );
    let p1310 = hwh_logic::captions::runtime_page_at(&lut, &runs, 1310)
        .expect("tick 1310 inside seg 11's second chop page");
    assert_eq!(
        p1310, "get a real-live look at their insides,",
        "seg 11 page 2 (golden flip 1308, law 1304)"
    );
    // THE STREAM-END CLEARS: a run's last row ends the caption stream —
    // no invented extension past it (the golden band is bare in
    // 824..968, 1060..1122, 1514..1536).
    assert!(
        hwh_logic::captions::runtime_page_at(&lut, &runs, 900).is_none(),
        "tick 900: seg 7 ends its stream at 824 — the golden action gap stays bare"
    );
    assert!(
        hwh_logic::captions::runtime_page_at(&lut, &runs, 1520).is_none(),
        "tick 1520: seg 12 ends its stream at 1514 — the golden gap stays bare"
    );
    assert!(
        hwh_logic::captions::runtime_page_at(&lut, &runs, 1790).is_none(),
        "past the last run's end the band is bare (no invented windows)"
    );
    // The band bytes on the surfaced frames are the pages' own draws.
    let band = |t: u16| frames.borrow().get(&t).cloned();
    assert_band_matches(&band(50).expect("tick 50 surfaced"), Some(p50.as_str()), &atlas);
    assert_band_matches(&band(544).expect("tick 544 surfaced"), Some(p544.as_str()), &atlas);
    assert_band_matches(&band(1503).expect("tick 1503 surfaced"), Some(p1503.as_str()), &atlas);
    assert_band_matches(&band(900).expect("tick 900 surfaced"), None, &atlas);
    assert!(stats.ticks_monotonic, "the walk stays monotonic");
}

/// Page-text identity probe: the uniform paging chops the row key in
/// order, so a page is an in-order slice of the sentence — the normalized
/// page must start with the normalized prefix.
fn normalize_starts(page: &str, prefix: &str) -> bool {
    let norm = |s: &str| s.split_whitespace().collect::<Vec<_>>().join(" ").to_lowercase();
    norm(page).starts_with(&norm(prefix))
}
