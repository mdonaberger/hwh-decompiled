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

/// Wrap-aware "strictly after" used by the surface-expiry check above —
/// same rule as timeline/dispatch.
fn wrap_after(candidate: u16, base: u16) -> bool {
    candidate != base && candidate.wrapping_sub(base) < 0x8000
}
