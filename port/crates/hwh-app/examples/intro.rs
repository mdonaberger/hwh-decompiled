//! THE STARTUP SEQUENCE (the owner's "intro videos" lane): splash cel 9,
//! then the 56-frame credits animation (cels 20..75) — rendered to PNG
//! frames + an mp4 through ffmpeg. Timing [VERIFY]: the src2 player law
//! is unlocated; 6 fps for the roll (the frame deltas are one scroll
//! step) and a 2.4s splash dwell.
//!
//! Run: cargo run -p hwh-app --example intro [-- --out DIR]

use hwh_assets::png::write_indexed;
use hwh_host::Framebuffer;

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let out = root.join(
        std::env::args()
            .nth(1)
            .unwrap_or_else(|| ".omc/org/20261104-2119/readouts/wavs/intro".into()),
    );
    std::fs::create_dir_all(&out).ok();
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let entries = assets.realized();

    let mut n = 0u32;
    // The splash: cel 9, full-screen, 2.4 s dwell (24 frames @ 10fps).
    if let Some(cel) = assets.im08("MAIN", 9) {
        let mut fb = Framebuffer::sized(640, 464);
        fb.plane_mut().fill(0);
        hwh_host::blit::blit_cel(&mut fb, &cel, 0, 0);
        for _k in 0..24 {
            write_indexed(
                out.join(format!("f{n:05}.png")).as_path(),
                fb.plane(),
                fb.width().into(),
                fb.height().into(),
                entries,
                None,
            );
            n += 1;
        }
        println!("splash: 24 frames");
    }
    // The credits animation: cels 20..75 at 6 fps (10 frames each).
    for id in 20..=75 {
        let Some(cel) = assets.im08("MAIN", id) else { continue };
        let mut fb = Framebuffer::sized(640, 464);
        fb.plane_mut().fill(0);
        // Centered on the canvas (402x368 art).
        hwh_host::blit::blit_cel(&mut fb, &cel, (640 - cel.width as i32) / 2, (464 - cel.height as i32) / 2);
        for _ in 0..10 {
            write_indexed(
                out.join(format!("f{n:05}.png")).as_path(),
                fb.plane(),
                fb.width().into(),
                fb.height().into(),
                entries,
                None,
            );
            n += 1;
        }
    }
    println!("intro: {n} frames total at {}", out.display());
    // Mux to mp4 at 10 fps.
    let status = std::process::Command::new("ffmpeg")
        .args(["-y", "-loglevel", "error", "-framerate", "10", "-i"])
        .arg(out.join("f%05d.png"))
        .args(["-pix_fmt", "yuv420p"])
        .arg(out.join("intro.mp4"))
        .status();
    println!("mp4: {:?}", status.map(|s| s.success()));
}

