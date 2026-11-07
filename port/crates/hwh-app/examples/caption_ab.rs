// The caption FACE evidence: render the port's caption law under BOTH
// candidate faces — the owner-ruled Comic Sans atlas (current law) and the
// original's felt-pen MarkerFeltThin carve (FONT-LAW.md §5) — for three
// observed page texts. Composition vs the original strips is host-side;
// see readouts/caption-face-ab.png.
use hwh_assets::{faces::Face, png, Assets, GlyphAtlas};
use hwh_host::{text, Framebuffer};

const TEXTS: [&str; 3] = [
    "Today was the day that Susan had been dreading all year.",
    "So Susan,",
    "are you ready to cut up Mr. Froggie?",
];

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let assets = Assets::open(&root).expect("assets");
    let comic: &GlyphAtlas = Face::Mini.atlas();
    let marker: &GlyphAtlas = Face::MarkerFelt.atlas();
    let outdir = root.join(".omc/org/20261104-2119/readouts");
    for (i, t) in TEXTS.iter().enumerate() {
        for (name, face) in [("comic", comic), ("marker", marker)] {
            // the caption law draws at band-top row 312 — the fb must be tall
            let mut fb = Framebuffer::sized(640, 340);
            // a dark stage-like background so the pale caption ink reads
            let pal = assets.realized();
            let dark = (0..256)
                .min_by_key(|&k| {
                    let c = pal[k];
                    i32::from(c.r) + i32::from(c.g) + i32::from(c.b)
                })
                .unwrap_or(0) as u8;
            fb.plane_mut().fill(dark);
            text::draw_caption(&mut fb, face, t);
            let plane = &fb.plane()[305 * 640..340 * 640];
            let p = outdir.join(format!("caption-{name}-{i}.png"));
            png::write_indexed(p.as_path(), plane, 640, 35, assets.realized(), None);
            println!("wrote {}", p.display());
        }
    }
}
