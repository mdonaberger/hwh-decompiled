//! hwh-scene — P0 window demo (ticket 004 §5).
//!
//! Opens a 640×455 client window titled "Hollywood High — port P0" and
//! paints scene cel 140 (SCENES row 14 = "mad scientist's lab" per the
//! round-42 SCNE names — NOT the demo play's scene 14, which is row 38
//! "living room"/cel 380 under the +24 law; that law path is exercised
//! by hwh-play --first-shot-check) + Gus cel 1101 at (250,72) on an
//! 8-bit index plane, presented through the realized palette via
//! softbuffer.
//!
//! Pump law: the 30 Hz redraw cadence is the WM_TIMER analogue of
//! WmTimer @ 1098:015b (FUN_1098_015b) — decomp/src/engine/
//! window_manager.cpp:163-171 (deferred rect-batch drain + palette-half
//! reload ~30 fps). Implemented as a timer thread waking the winit event
//! loop at ~30 Hz via its proxy; the loop then requests a redraw.
//!
//! Composite note: placement is ARBITRARY in P0 — the scene-placement law
//! is P1 scope (op-18/3/15 stage rects, HHI_FORMAT.md). Only the cel-decode
//! and skip-index laws are exercised here: actor pixels of index 255 are
//! transparent (Im08 law, im08.rs header), index 0 already remapped to
//! realized slot 255 (black outline).

use hwh_assets::{png, Assets, Im08Image};
use std::num::NonZeroU32;
use std::path::{Path, PathBuf};
use std::sync::Arc;
use std::time::Duration;
use winit::application::ApplicationHandler;
use winit::dpi::LogicalSize;
use winit::event::WindowEvent;
use winit::event_loop::{ActiveEventLoop, ControlFlow, EventLoop};
use winit::window::{Window, WindowId};

const STAGE_W: u32 = 640;
const STAGE_H: u32 = 455;
const BG_X: i32 = 0;
const BG_Y: i32 = 0;
const GUS_X: i32 = 250;
const GUS_Y: i32 = 72;

/// 30 Hz tick ~ 33 ms (WM_TIMER analogue, FUN_1098_015b).
const PUMP_MS: u64 = 33;

#[derive(Debug, Clone, Copy)]
struct Pump;

struct PresentState {
    /// Kept alive for the surface's display connection (softbuffer 0.4
    /// owns/clones handles internally, so the surface does not borrow it).
    #[allow(dead_code)]
    context: softbuffer::Context<Arc<Window>>,
    surface: softbuffer::Surface<Arc<Window>, Arc<Window>>,
}

struct App {
    index_plane: Vec<u8>,  // STAGE_W*STAGE_H palette indices — the truth
    lut: Vec<u32>,         // realized palette → 0x00RRGGBB (rebuilt once)
    window: Option<Arc<Window>>,
    present: Option<PresentState>,
    screenshot: Option<PathBuf>, // --screenshot <path>: write after first present
    first_present_done: bool,
}

impl App {
    fn new(assets: &Assets, screenshot: Option<PathBuf>) -> App {
        let lut = assets
            .realized()
            .iter()
            .map(|c| ((c.r as u32) << 16) | ((c.g as u32) << 8) | c.b as u32)
            .collect();
        App {
            index_plane: vec![0u8; (STAGE_W * STAGE_H) as usize],
            lut,
            window: None,
            present: None,
            screenshot,
            first_present_done: false,
        }
    }
}

/// Index-plane blit: the FUN_10f0_3e52/3ef8 blit-law analogue for P0
/// (static placement only; sprite_renderer.cpp:14-15, 99-103). `skip` is
/// the transparent index — Some(255) for actor cels (Im08 law), None for
/// opaque background cels. Source 0 is translated to the plane's black
/// slot 255 on write (engine sprite translate, 1098:0x444-0x449; the
/// decode stays raw — hwh-assets/src/im08.rs).
fn blit(dst: &mut [u8], img: &Im08Image, x0: i32, y0: i32, skip: Option<u8>) {
    for row in 0..img.height as i32 {
        let dy = y0 + row;
        if dy < 0 || dy >= STAGE_H as i32 {
            continue;
        }
        for col in 0..img.width as i32 {
            let v = img.pixels[(row as u32 * img.width + col as u32) as usize];
            if Some(v) == skip {
                continue;
            }
            let dx = x0 + col;
            if dx < 0 || dx >= STAGE_W as i32 {
                continue;
            }
            dst[dy as usize * STAGE_W as usize + dx as usize] = if v == 0 { 255 } else { v };
        }
    }
}

impl ApplicationHandler<Pump> for App {
    fn resumed(&mut self, event_loop: &ActiveEventLoop) {
        if self.window.is_some() {
            return;
        }
        let attrs = Window::default_attributes()
            .with_title("Hollywood High — port P0")
            .with_inner_size(LogicalSize::new(STAGE_W, STAGE_H));
        let window = Arc::new(
            event_loop
                .create_window(attrs)
                .expect("create winit window"),
        );
        let context =
            softbuffer::Context::new(window.clone()).expect("softbuffer context");
        let surface = softbuffer::Surface::new(&context, window.clone())
            .expect("softbuffer surface");
        self.present = Some(PresentState { context, surface });
        self.window = Some(window.clone());
        window.request_redraw();
    }

    fn user_event(&mut self, _event_loop: &ActiveEventLoop, _pump: Pump) {
        if let Some(w) = &self.window {
            w.request_redraw();
        }
    }

    fn window_event(
        &mut self,
        event_loop: &ActiveEventLoop,
        _window_id: WindowId,
        event: WindowEvent,
    ) {
        match event {
            WindowEvent::CloseRequested => event_loop.exit(),
            WindowEvent::RedrawRequested => {
                self.present_frame();
                if let (true, Some(path)) = (self.first_present_done, &self.screenshot) {
                    let _ = write_screenshot(path, &self.index_plane, &self.lut);
                    event_loop.exit();
                }
            }
            _ => {}
        }
    }

    fn about_to_wait(&mut self, _event_loop: &ActiveEventLoop) {}
}

impl App {
    fn present_frame(&mut self) {
        let (Some(state), Some(_window)) = (&mut self.present, &self.window) else {
            return;
        };
        // softbuffer receives the true-color view; the index plane stays the
        // only truth (readout 003 §1.3 — never a second scene graph).
        let size = self
            .window
            .as_ref()
            .map(|w| w.inner_size())
            .unwrap_or(winit::dpi::PhysicalSize::new(STAGE_W, STAGE_H));
        if size.width == 0 || size.height == 0 {
            return;
        }
        let (w, h) = (
            NonZeroU32::new(size.width).unwrap(),
            NonZeroU32::new(size.height).unwrap(),
        );
        if state.surface.resize(w, h).is_err() {
            return;
        }
        let Ok(mut buffer) = state.surface.buffer_mut() else {
            return;
        };
        for y in 0..size.height {
            let in_stage_y = y < STAGE_H;
            for x in 0..size.width {
                let px = if in_stage_y && x < STAGE_W {
                    self.lut[self.index_plane[(y * STAGE_W + x) as usize] as usize]
                } else {
                    0 // off-stage: black
                };
                buffer[(y * size.width + x) as usize] = px;
            }
        }
        if buffer.present().is_ok() {
            self.first_present_done = true;
        }
    }
}

fn write_screenshot(path: &Path, plane: &[u8], lut: &[u32]) -> Result<(), String> {
    let palette = std::array::from_fn(|i: usize| hwh_assets::Rgb {
        r: (lut[i] >> 16) as u8,
        g: (lut[i] >> 8) as u8,
        b: lut[i] as u8,
    });
    let tmp = path.with_extension("png.tmp");
    if !png::write_indexed(&tmp, plane, STAGE_W, STAGE_H, &palette, None) {
        return Err(format!("cannot write {}", tmp.display()));
    }
    std::fs::rename(&tmp, path).map_err(|e| format!("rename to {}: {}", path.display(), e))
}

/// Composite the P0 scene; run the oracle self-check. Returns Err on check fail.
fn composite_and_self_check(assets: &Assets) -> Result<(Vec<u8>, Im08Image), String> {
    let bg = assets
        .im08("SCENES1", 140)
        .ok_or("cannot decode Im08 SCENES1#140")?;
    let gus = assets
        .im08("ACTORS1", 1101)
        .ok_or("cannot decode Im08 ACTORS1#1101")?;

    let mut plane = vec![0u8; (STAGE_W * STAGE_H) as usize];
    // Placement is ARBITRARY in P0 (scene placement law is P1). The bg is
    // blitted opaquely; the skip-index law (255 = transparent) is honored
    // for the actor cel only.
    blit(&mut plane, &bg, BG_X, BG_Y, None);
    blit(&mut plane, &gus, GUS_X, GUS_Y, Some(255));

    // Self-check: composite regions must equal the oracle index planes.
    let root = assets_root();
    let oracle_bg = png::read_indexed(&std::fs::read(
        root.join("extracted/SCENES1/images/140_140.png"),
    )
    .map_err(|e| format!("read oracle scene 140: {}", e))?)
    .map_err(|e| format!("decode oracle scene 140: {}", e))?;
    let oracle_gus = png::read_indexed(&std::fs::read(
        root.join("extracted/ACTORS1/images/1101_1101.png"),
    )
    .map_err(|e| format!("read oracle Gus 1101: {}", e))?)
    .map_err(|e| format!("decode oracle Gus 1101: {}", e))?;

    // Background region [0..500)×[0..250) == oracle 140 plane, EXCLUDING the
    // actor rect (those pixels are asserted against the Gus plane below;
    // both assertions compose only under this exclusion).
    let gus_right = (GUS_X + gus.width as i32) as usize;
    let gus_bottom = (GUS_Y + gus.height as i32) as usize;
    for y in 0..oracle_bg.height as usize {
        for x in 0..oracle_bg.width as usize {
            if x >= GUS_X as usize && x < gus_right && y >= GUS_Y as usize && y < gus_bottom {
                continue;
            }
            let ours = plane[y * STAGE_W as usize + x];
            let want = oracle_bg.pixels[y * oracle_bg.width as usize + x];
            if ours != want {
                return Err(format!(
                    "self-check FAIL at bg ({},{}): composite {} != oracle {}",
                    x, y, ours, want
                ));
            }
        }
    }

    // Actor rect [250..380)×[72..378) == oracle 1101 where index != 255.
    for py in 0..oracle_gus.height as usize {
        for px in 0..oracle_gus.width as usize {
            let want = oracle_gus.pixels[py * oracle_gus.width as usize + px];
            if want == 255 {
                continue; // skip-index law: transparent
            }
            let x = GUS_X as usize + px;
            let y = GUS_Y as usize + py;
            let ours = plane[y * STAGE_W as usize + x];
            if ours != want {
                return Err(format!(
                    "self-check FAIL at actor ({},{}): composite {} != oracle {}",
                    px, py, ours, want
                ));
            }
        }
    }

    Ok((plane, gus))
}

/// Recover the repo root (for oracle reads in the self-check).
fn assets_root() -> PathBuf {
    resolve_root().expect("repo root")
}

fn resolve_root() -> Result<PathBuf, String> {
    let mut args = std::env::args().skip(1);
    let mut root: Option<PathBuf> = None;
    while let Some(a) = args.next() {
        match a.as_str() {
            "--root" => root = Some(PathBuf::from(args.next().ok_or("--root needs a value")?)),
            "--screenshot" => {
                // consumed by main(); skip its value here
                let _ = args.next().ok_or("--screenshot needs a value")?;
            }
            "--self-check" => {} // handled by main()
            other => {
                return Err(format!(
                    "unknown argument: {}\nusage: hwh-scene [--self-check] [--screenshot <path>] [--root <repo>]",
                    other
                ));
            }
        }
    }
    if let Some(r) = root {
        return Ok(r);
    }
    if let Ok(env) = std::env::var("HWH_ROOT") {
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
    let self_check_only = args.iter().any(|a| a == "--self-check");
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
    let assets = match Assets::open(&root) {
        Ok(a) => a,
        Err(msg) => {
            eprintln!("error: {}", msg);
            std::process::exit(2);
        }
    };

    // The self-check always runs at startup, before the event loop.
    let (plane, _gus) = match composite_and_self_check(&assets) {
        Ok(p) => p,
        Err(msg) => {
            eprintln!("{}", msg);
            std::process::exit(1);
        }
    };
    println!("P0 SELF-CHECK PASS");

    if self_check_only {
        return;
    }

    // Screenshot mode: present one frame, write the exact presented plane, exit.
    // (The window flashes briefly; the PNG is the artifact the readout cites.)
    let event_loop = EventLoop::<Pump>::with_user_event().build().expect("event loop");
    // law: WM_TIMER pump analogue (FUN_1098_015b) — wait for wakeups,
    // never poll.
    event_loop.set_control_flow(ControlFlow::Wait);

    // law: FUN_1098_015b (WmTimer @ 1098:015b, ~30 fps) — decomp/src/engine/
    // window_manager.cpp:163-171. Timer thread → proxy → request_redraw.
    let proxy = event_loop.create_proxy();
    std::thread::spawn(move || loop {
        std::thread::sleep(Duration::from_millis(PUMP_MS));
        if proxy.send_event(Pump).is_err() {
            break; // loop closed
        }
    });

    let mut app = App::new(&assets, screenshot);
    app.index_plane = plane;

    if let Err(e) = event_loop.run_app(&mut app) {
        eprintln!("error: event loop: {}", e);
        std::process::exit(1);
    }
}
