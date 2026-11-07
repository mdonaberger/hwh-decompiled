//! THE STARTUP SEQUENCE (the owner's "intro videos" lane): splash cel 9,
//! then the 56-frame credits animation (cels 20..75) — rendered to PNG
//! frames + an mp4 through ffmpeg. (Intro QA round 43: the tagline
//! "IT'S YOUR LIFE…" lives on the FIRST CREDITS CARD — cel 20 — not the
//! splash cel, which carries only the logo art.)
//!
//! Evidence state (INTRO-LANE.md, round 37): MAIN16.DLL IS the "main"
//! activity (prefs.ini `Main Activity=main`; `_SCRIPTMAIN` MAIN16 ord 2 →
//! seg2:1e00), MAIN.RF is its resource file, and scene 9 "nowhere"
//! (MAIN.RF's lone SCNE) is the splash — cel 9 = its backdrop. The credits
//! cels 20..75 are MAIN.RF's Im08 row-decades 2..7, inside the Narrator's
//! design-0 band; NO shipped data walks them (no ACTN, no code immediate,
//! no id table — exhaustive scans) and the high `snd` bands the boot
//! preloads (10999..15999, 19000/1, 22999/23000) are absent from every
//! SOUND RF.
//!
//! Timing (owner ruling 2026-11-07): trust the 6 fps reading — the roll
//! advances every 5 ticks under the 30 Hz law (56 cels × 5 = 280 ticks =
//! 9.33 s); the splash dwell stays 2.4 s [VERIFY]. Rendered one frame
//! per tick, muxed at 30 fps.
//!
//! Run: cargo run -p hwh-app --example intro [-- --out DIR]

use hwh_assets::png::write_indexed;
use hwh_host::Framebuffer;

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let args: Vec<String> = std::env::args().skip(1).collect();
    let out_arg = args
        .iter()
        .position(|a| a == "--out")
        .and_then(|i| args.get(i + 1))
        .cloned()
        .unwrap_or_else(|| ".omc/org/20261104-2119/readouts/wavs/intro".into());
    let out = root.join(out_arg);
    std::fs::create_dir_all(&out).ok();
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let entries = assets.realized();

    // THE PACING LAW (owner ruling 2026-11-07: trust the 6 fps reading):
    // the 30 Hz engine tick advances the roll every 5 ticks (6 cel
    // changes/sec). One output frame = one tick; the mux runs at 30 fps.
    const TICKS_PER_SECOND: u32 = 30;
    const ROLL_TICKS_PER_CEL: u32 = 5;
    const SPLASH_TICKS: u32 = 72; // 2.4 s dwell [VERIFY — unpinned]

    let mut n = 0u32;
    let emit = |n: &mut u32, fb: &Framebuffer, out: &std::path::Path, entries: &[hwh_assets::Rgb; 256]| {
        write_indexed(
            out.join(format!("f{:05}.png", n)).as_path(),
            fb.plane(),
            fb.width().into(),
            fb.height().into(),
            entries,
            None,
        );
        *n += 1;
    };
    // The splash: cel 9, full-screen, SPLASH_TICKS dwell.
    if let Some(cel) = assets.im08("MAIN", 9) {
        let mut fb = Framebuffer::sized(640, 464);
        fb.plane_mut().fill(0);
        hwh_host::blit::blit_cel(&mut fb, &cel, 0, 0);
        for _ in 0..SPLASH_TICKS {
            emit(&mut n, &fb, &out, entries);
        }
        println!("splash: {SPLASH_TICKS} ticks");
    }
    // The credits animation: cels 20..75, ROLL_TICKS_PER_CEL each
    // (56 cels × 5 ticks = 280 ticks = 9.33 s at 6 fps).
    for id in 20..=75 {
        let Some(cel) = assets.im08("MAIN", id) else { continue };
        let mut fb = Framebuffer::sized(640, 464);
        fb.plane_mut().fill(0);
        // Centered on the canvas (402x368 art).
        hwh_host::blit::blit_cel(&mut fb, &cel, (640 - cel.width as i32) / 2, (464 - cel.height as i32) / 2);
        for _ in 0..ROLL_TICKS_PER_CEL {
            emit(&mut n, &fb, &out, entries);
        }
    }
    println!("intro: {n} ticks total at {}", out.display());
    // Mux to mp4 at the 30 Hz tick rate.
    let status = std::process::Command::new("ffmpeg")
        .args(["-y", "-loglevel", "error", "-framerate"])
        .arg(TICKS_PER_SECOND.to_string())
        .arg("-i")
        .arg(out.join("f%05d.png"))
        .args(["-pix_fmt", "yuv420p"])
        .arg(out.join("intro.mp4"))
        .status();
    println!("mp4: {:?}", status.map(|s| s.success()));
}

