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
    // §1) — EXCEPT where Gary's opaque cel occludes it: the CEO z ruling
    // draws the title BEHIND the actors (readout 003 §Evidence #7), so
    // each mask pixel is lawful as title ink or as Gary's own cel ink.
    let mut fb = hwh_host::Framebuffer::new();
    let ext = hwh_host::draw_title(&mut fb, "Friends Forever?", 134, None);
    let plane = host.frame().plane();
    let actor = state.actors.values().next().expect("Gary staged");
    let resolved = cels
        .actor_cel(actor.slot, actor.resolved_pose(), actor.armed())
        .expect("Gary staged cel resolves");
    let (ox, oy) = resolved.offset;
    let (gx, gy) = hwh_host::stage_to_window(actor.x as i32, actor.y as i32);
    let (gx, gy) = (gx + ox, gy + oy);
    let mut mismatches = 0u32;
    for (i, &b) in fb.plane().iter().enumerate() {
        if b != hwh_host::TITLE_SLOT {
            continue; // not title ink in the mask
        }
        let x = (i % (hwh_host::STAGE_W as usize)) as i32;
        let y = (i / (hwh_host::STAGE_W as usize)) as i32;
        let in_actor =
            x >= gx && x < gx + resolved.image.width as i32 && y >= gy && y < gy + resolved.image.height as i32;
        let cel_at = |x: i32, y: i32| {
            resolved.image.pixels
                [((y - gy) as u32 * resolved.image.width + (x - gx) as u32) as usize]
        };
        if in_actor && cel_at(x, y) != 255 && plane[i] == cel_at(x, y) {
            continue; // Gary lawfully occludes the title here
        }
        if plane[i] != hwh_host::TITLE_SLOT {
            mismatches += 1;
        }
    }
    assert_eq!(mismatches, 0, "the live frame carries the title ink (actor-occluded pixels aside)");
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
            if let hwh_logic::WalkProgress::Surface { tick } = p {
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
            if let hwh_logic::WalkProgress::Surface { tick } = p {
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
        let page = hwh_logic::captions::runtime_page_at(&lut, tick);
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
/// wraps to exactly ceil(adv/CAPACITY) = 5 pages, every page within the
/// observed capacity, the word split uniform (page 1 pinned exactly), and
/// each row's pages tile its window contiguously on the integer lattice.
#[test]
fn runtime_paging_is_the_uniform_capacity_law() {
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

    let adv = |t: &str| t.bytes().map(hwh_assets::tnr14_adv::advance_16).sum::<i32>();
    let pages = hwh_logic::captions::runtime_pages(&lut);
    assert!(!pages.is_empty());

    // Every derived page fits the observed single-line capacity — and the
    // pages are the play's own text (a demo LUT string must never appear).
    for p in &pages {
        assert!(
            adv(&p.text) <= hwh_logic::captions::PAGE_MAX_ADV_16,
            "page {:?} exceeds the observed capacity",
            p.text
        );
        assert!(
            !hwh_logic::all_pages().any(|demo| demo == p.text),
            "a demo LUT page leaked into the runtime table"
        );
    }
    // Pages tile each window: contiguous, half-open, no gaps or overlaps,
    // every window covered from its start to its end (windows are
    // disjoint, so a range filter selects exactly one row's pages).
    for &(_, start, end, _) in &lut.segs {
        let mut row: Vec<_> = pages
            .iter()
            .filter(|p| p.start >= start && p.end <= end)
            .collect();
        row.sort_by_key(|p| p.start);
        assert!(!row.is_empty(), "window [{start},{end}) has no pages");
        let mut cursor = start;
        for p in row {
            assert_eq!(p.start, cursor, "pages must tile contiguously");
            cursor = p.end;
        }
        assert_eq!(cursor, end, "pages must cover the whole window");
    }

    // Short para: one page, the whole window, the display form (normalized
    // single spaces — "double O 4" verbatim).
    let single = pages
        .iter()
        .find(|p| p.text == "Freeze double O 5")
        .expect("seg 7 page");
    assert_eq!(
        (single.start, single.end),
        (3180, 3225),
        "seg 7 = 106.0–107.5 s ×30"
    );

    // The long para (seg 23, [780,1410), adv 28769): 5 uniform pages, the
    // first pinned exactly (10 of its words — the ceil-partition law),
    // the window dividing evenly (630/5 = 126 ticks per page).
    let long: Vec<_> = pages
        .iter()
        .filter(|p| p.start >= 780 && p.end <= 1410)
        .collect();
    assert_eq!(long.len(), 5, "seg 23 wraps to 5 pages");
    assert_eq!(
        long[0].text,
        "We got word that some crazy doctor is making a new",
        "the uniform word split's first page"
    );
    assert_eq!(
        (long[0].start, long[0].end),
        (780, 906),
        "the window divides evenly (126 ticks per page)"
    );
    // The lazy per-tick lookup agrees with the table view.
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, 800).as_deref(),
        Some(long[0].text.as_str())
    );
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, 1400).as_deref(),
        Some(long[4].text.as_str()),
        "the last page shows through its window (half-open)"
    );
    // 1410 closes seg 23 and opens seg 24's window [1410,1560) — the next
    // para's page, never a stale one.
    assert_eq!(
        hwh_logic::captions::runtime_page_at(&lut, 1410).as_deref(),
        Some("Oh my, that is some powerful peice! I'm sure I could handel it.")
    );
    // The true gaps stay bare: [0,390), [2025,2100), past the last window.
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, 380), None);
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, 2050), None);
    assert_eq!(hwh_logic::captions::runtime_page_at(&lut, 4300), None);
}

/// The resolver's caption atlas (font.bin) — the same instance the draw
/// law consumes.
fn cels_font(assets: &hwh_assets::Assets) -> hwh_assets::GlyphAtlas {
    CelResolver::new(assets)
        .font
        .expect("font.bin resolves")
        .clone()
}
