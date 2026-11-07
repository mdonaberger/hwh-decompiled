// The caption FACE evidence, part 1: render the port's current caption law
// (the owner-ruled Comic Sans atlas) for three observed page texts, each to
// a strip PNG. Part 2 (composition vs the original's capline strips) runs
// host-side in Python — see readouts/caption-face-ab.png.
use hwh_assets::{faces::Face, png, Assets, GlyphAtlas};
use hwh_host::{text, Framebuffer};

const TEXTS: [&str; 3] = [
    "Gary's parents just left for the evening and he thought this might be the",
    "Hello, is this Lilly?  This is Gary.",
    "Saturday.",
];

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let assets = Assets::open(&root).expect("assets");
    let comic: &GlyphAtlas = Face::Mini.atlas();
    let outdir = root.join(".omc/org/20261104-2119/readouts");
    for (i, t) in TEXTS.iter().enumerate() {
        // the caption law draws at band-top row 312 — the fb must be tall
        let mut fb = Framebuffer::sized(640, 340);
        // a dark stage-like background so the pale caption ink reads
        let pal = assets.realized();
        let dark = (0..256)
            .min_by_key(|&i| {
                let c = pal[i];
                i32::from(c.r) + i32::from(c.g) + i32::from(c.b)
            })
            .unwrap_or(0) as u8;
        fb.plane_mut().fill(dark);
        text::draw_caption(&mut fb, comic, t);
        let plane = &fb.plane()[305 * 640..340 * 640];
        let p = outdir.join(format!("caption-mine-{i}.png"));
        png::write_indexed(p.as_path(), plane, 640, 35, assets.realized(), None);
        println!("wrote {}", p.display());
    }
}
