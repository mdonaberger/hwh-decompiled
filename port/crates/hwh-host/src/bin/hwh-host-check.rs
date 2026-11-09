//! hwh-host-check — P1 host self-check (ticket 006).
//!
//! Parses `demo.hhi` (HWH_ROOT convention), takes its FIRST op-18 command
//! (`<< 18 14  1  6  57  42  1  3  7 >>` — HHI_FORMAT.md:144 worked
//! example), and composes through the real host path: backdrop cel at the
//! [VERIFY] stage origin + the staged actor at the op-18 stage coordinates
//! through the placement law, z-order, skip-255 blit, realized palette,
//! `HeadlessHost` + `Pump` ticks and frame sink.
//!
//! Oracle gate (ticket 006 acceptance criteria): the composite index plane
//! must equal the oracle planes region-for-region —
//!   * backdrop region (stage origin + 500×250) vs
//!     `extracted/SCENES1/images/140_140.png`, EXCLUDING the actor rect
//!     (those pixels are asserted against the actor oracle below; the two
//!     assertions compose only under this exclusion), and
//!   * actor rect vs `extracted/ACTORS1/images/1101_1101.png` where the
//!     oracle index != 255 (skip-index law).
//!
//! These two cels are the ticket-named oracle stand-ins for "backdrop cel"
//! and "actor cel" — they exercise the identical placement/composition path
//! the dispatcher will drive with real scene/actor cels. (Frame evidence
//! gathered this ticket: demo scene 14's true backdrop is SCENES2#380 and
//! demo slot 6 is Gary/bodyType 8 — see placement::scene_backdrop_cel and
//! readout 006; the scene→cel and character→cel wiring is ticket 007.)
//!
//! law: composition through FUN_10f0 blit family (sprite_renderer.cpp:
//! 14-15, 79-97), placement per HHI_FORMAT.md §4, palette = realized clut
//! 999 (hwh-assets), ticks per FUN_1098_015b — no wall clock anywhere.

use hwh_assets::{png, Assets};
use hwh_hhi::Play;
use hwh_host::{
    compose, stage_to_window, CANVAS_FILL, ActorLayer, HeadlessHost, Palette,
    STAGE_H, STAGE_ORIGIN, STAGE_W,
};
use std::path::{Path, PathBuf};

const BACKDROP_STEM: &str = "SCENES1";
const BACKDROP_ID: i16 = 140;
const ACTOR_STEM: &str = "ACTORS1";
const ACTOR_ID: i16 = 1101;

fn resolve_root() -> Result<PathBuf, String> {
    let mut args = std::env::args().skip(1);
    let mut root: Option<PathBuf> = None;
    while let Some(a) = args.next() {
        match a.as_str() {
            "--root" => root = Some(PathBuf::from(args.next().ok_or("--root needs a value")?)),
            "--screenshot" => {
                let _ = args.next().ok_or("--screenshot needs a value")?;
            }
            other => {
                return Err(format!(
                    "unknown argument: {}\nusage: hwh-host-check [--root <repo>] [--screenshot <path>]",
                    other
                ));
            }
        }
    }
    if let Some(r) = root {
        return Ok(r);
    }
    if let Some(env) = std::env::var_os("HWH_ROOT") {
        return Ok(PathBuf::from(env));
    }
    let exe = std::env::current_exe().map_err(|e| format!("cannot locate exe: {}", e))?;
    // ancestors(): [exe, release, target, port, repo]
    exe.ancestors()
        .nth(4)
        .map(PathBuf::from)
        .ok_or_else(|| "cannot determine repo root — pass --root or set HWH_ROOT".into())
}

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let screenshot = args
        .iter()
        .position(|a| a == "--screenshot")
        .and_then(|i| args.get(i + 1))
        .map(PathBuf::from);

    let root = match resolve_root() {
        Ok(r) => r,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };

    if let Err(msg) = run(&root, screenshot.as_deref()) {
        eprintln!("{}", msg);
        std::process::exit(1);
    }
    println!("P1 HOST SELF-CHECK PASS");
}

fn run(root: &Path, screenshot: Option<&Path>) -> Result<(), String> {
    let assets = Assets::open(root)?;

    // 1. Parse the play and take the first op-18 command in file order.
    let demo = std::fs::read(root.join("demo.hhi"))
        .map_err(|e| format!("read demo.hhi: {}", e))?;
    let play = Play::parse(&demo).map_err(|e| format!("parse demo.hhi: {}", e))?;
    let cmd = play
        .chunks()
        .flat_map(|c| c.commands())
        .find(|c| c.op == 18)
        .ok_or("demo.hhi contains no op-18 command")?;
    let shot = hwh_host::shot_of(cmd)
        .ok_or_else(|| format!("first op-18 does not decode: {:?}", cmd.raw))?;
    let actor = *shot
        .actors
        .first()
        .ok_or("first op-18 stages no actors (short form) — need the demo anchor record")?;
    println!(
        "op-18: scene {} count {} — slot {} at stage ({}, {}) pose {} mood {} z {}",
        shot.scene_id,
        shot.actors.len(),
        actor.slot,
        actor.x,
        actor.y,
        actor.pose,
        actor.mood,
        actor.z
    );

    // 2. Decode the ticket-named oracle cels through the asset law.
    let backdrop = assets
        .im08(BACKDROP_STEM, BACKDROP_ID)
        .ok_or(format!("cannot decode Im08 {}#{}", BACKDROP_STEM, BACKDROP_ID))?;
    let actor_cel = assets
        .im08(ACTOR_STEM, ACTOR_ID)
        .ok_or(format!("cannot decode Im08 {}#{}", ACTOR_STEM, ACTOR_ID))?;
    let actor_w = actor_cel.width;
    let actor_h = actor_cel.height;

    // 3. Compose through the host: palette in, placement law applied.
    let palette = Palette::from_realized(assets.realized());
    let mut host = HeadlessHost::new(palette);
    {
        let frame = host.frame_mut();
        let layers = vec![ActorLayer::new(
            actor.slot,
            actor_cel,
            actor.x as i32,
            actor.y as i32,
            actor.z.max(0) as u64,
        )];
        compose(
            frame,
            CANVAS_FILL,
            Some(&backdrop),
            &layers,
            None, // no dressing: the P0 oracle stand-in composes the stage band only
            None, // no chrome: same — the theater law is gated by hwh-play --first-shot-check
            None, // no text: the P0 oracle stand-in has no op-5/op-9 surfaces
        );
    }

    // 4. Drive the integer pump: three WM_TIMER ticks through the host,
    //    sink captures what a presenter would receive.
    let presented = std::rc::Rc::new(std::cell::RefCell::new(Vec::new()));
    let sink_ticks = presented.clone();
    host.set_frame_sink(Box::new(move |fb, _pal, tick| {
        sink_ticks.borrow_mut().push((tick, fb.plane().to_vec()));
    }));
    let drained_total: Vec<_> = (0..3).map(|_| host.tick_once()).collect();
    assert!(drained_total.iter().all(|d| d.is_empty()));
    let frames: Vec<u16> = presented.borrow().iter().map(|(t, _)| *t).collect();
    if frames != [1, 2, 3] {
        return Err(format!("pump/sink ticks wrong: {:?} != [1, 2, 3]", frames));
    }
    println!(
        "host: 3 ticks driven, sink fired at ticks {:?} (integer counter, no wall clock)",
        frames
    );

    // 5. Oracle assertions, region-for-region (P0 composition law, now at
    //    the op-18 placement coordinates).
    let oracle_bg = png::read_indexed(&std::fs::read(
        root.join(format!(
            "extracted/{}/images/{}_{}.png",
            BACKDROP_STEM, BACKDROP_ID, BACKDROP_ID
        )),
    )
    .map_err(|e| format!("read oracle backdrop: {}", e))?)
    .map_err(|e| format!("decode oracle backdrop: {}", e))?;
    let oracle_actor = png::read_indexed(&std::fs::read(root.join(format!(
        "extracted/{}/images/{}_{}.png",
        ACTOR_STEM, ACTOR_ID, ACTOR_ID
    )))
    .map_err(|e| format!("read oracle actor: {}", e))?)
    .map_err(|e| format!("decode oracle actor: {}", e))?;

    // The oracle PLTE must be exactly the realized palette the host used.
    // (hwh_assets::Rgb carries no PartialEq; compare fieldwise — the PLTE
    // byte order is r,g,b per entry, so this is the byte comparison.)
    let pal = host.palette().entries();
    let pal_eq = |a: &hwh_assets::Rgb, b: &hwh_assets::Rgb| a.r == b.r && a.g == b.g && a.b == b.b;
    if !oracle_bg.palette.iter().zip(pal).all(|(a, b)| pal_eq(a, b)) {
        return Err("oracle backdrop PLTE != realized palette".into());
    }
    if !oracle_actor.palette.iter().zip(pal).all(|(a, b)| pal_eq(a, b)) {
        return Err("oracle actor PLTE != realized palette".into());
    }

    let frame = host.frame();
    let (wx, wy) = stage_to_window(actor.x as i32, actor.y as i32);
    let actor_right = wx + actor_w as i32;
    let actor_bottom = wy + actor_h as i32;

    // 5a. Backdrop region == oracle 140, excluding the actor rect.
    if oracle_bg.width != 500 || oracle_bg.height != 250 {
        return Err(format!(
            "oracle backdrop is {}x{}, expected 500x250",
            oracle_bg.width, oracle_bg.height
        ));
    }
    let plane = frame.plane();
    for oy in 0..oracle_bg.height as i32 {
        for ox in 0..oracle_bg.width as i32 {
            let x = STAGE_ORIGIN.0 + ox;
            let y = STAGE_ORIGIN.1 + oy;
            if x >= wx && x < actor_right && y >= wy && y < actor_bottom {
                continue; // actor rect: asserted against the actor oracle below
            }
            let ours = plane[y as usize * STAGE_W as usize + x as usize];
            let want = oracle_bg.pixels[(oy as u32 * oracle_bg.width + ox as u32) as usize];
            if ours != want {
                return Err(format!(
                    "self-check FAIL at backdrop ({},{}): composite {} != oracle {}",
                    ox, oy, ours, want
                ));
            }
        }
    }

    // 5b. Actor rect == oracle 1101 where the oracle index != 255.
    for py in 0..actor_h as i32 {
        for px in 0..actor_w as i32 {
            let want =
                oracle_actor.pixels[(py as u32 * oracle_actor.width + px as u32) as usize];
            if want == 255 {
                continue; // skip-index law: transparent
            }
            let x = wx + px;
            let y = wy + py;
            if x < 0 || y < 0 || x >= STAGE_W as i32 || y >= STAGE_H as i32 {
                return Err(format!(
                    "actor pixel ({},{}) landed off-plane at ({},{})",
                    px, py, x, y
                ));
            }
            let ours = plane[y as usize * STAGE_W as usize + x as usize];
            if ours != want {
                return Err(format!(
                    "self-check FAIL at actor ({},{}): composite {} != oracle {}",
                    px, py, ours, want
                ));
            }
        }
    }
    println!(
        "composite: backdrop cel {}#{} at window origin ({},{}); actor cel {}#{} at window ({},{}) \
         = stage ({},{}) + origin; regions match the oracle planes",
        BACKDROP_STEM, BACKDROP_ID, STAGE_ORIGIN.0, STAGE_ORIGIN.1, ACTOR_STEM, ACTOR_ID, wx, wy,
        actor.x, actor.y
    );

    // 6. Optional artifact: the composed frame as an oracle-dialect PNG.
    if let Some(path) = screenshot {
        if !host.write_frame_png(path) {
            return Err(format!("cannot write {}", path.display()));
        }
        println!("screenshot: {}", path.display());
    }
    Ok(())
}
