// The CAPTION-FACE evidence (FONT-LAW.md §5 v3): render the port's
// caption law — the SERIF font.bin (Times-class, extracted from the
// original's own session) under the natural tnr14 pen — for the three
// observed page texts, and stack each against the original's own capline
// strip (downsampled 2x→1x) in readouts/caption-face-ab.png — pairing
// capline_00/_04/_05 (vision-transcribed 2026-11-07). The
// comic/markerfelt single renders stay beside them as the TITLE and
// TEXT-OVERLAY faces (never caption candidates — owner rulings
// 2026-11-05/07).
use hwh_assets::{faces::Face, png, Assets, GlyphAtlas};
use hwh_host::{text, Framebuffer};
use std::path::PathBuf;

const TEXTS: [&str; 3] = [
    "Today was the day that Susan had been dreading all year.",
    "However,",
    "Susan is an animal lover and believes that she should not have to",
];

fn render(root: &std::path::Path, outdir: &std::path::Path, name: &str, atlas: &GlyphAtlas, i: usize, t: &str, entries: &[hwh_assets::Rgb; 256]) -> Framebuffer {
    let mut fb = Framebuffer::sized(640, 340);
    // a dark stage-like background so the pale caption ink reads
    let pal = entries;
    let dark = (0..256)
        .min_by_key(|&k| {
            let c = pal[k];
            i32::from(c.r) + i32::from(c.g) + i32::from(c.b)
        })
        .unwrap_or(0) as u8;
    fb.plane_mut().fill(dark);
    text::draw_caption(&mut fb, atlas, t);
    let plane = &fb.plane()[305 * 640..340 * 640];
    let p = outdir.join(format!("caption-{name}-{i}.png"));
    png::write_indexed(p.as_path(), plane, 640, 35, entries, None);
    let _ = root;
    fb
}

fn main() {
    let mut root = PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() {
        root.pop();
    }
    let assets = Assets::open(&root).expect("assets");
    let entries = assets.realized();
    let serif = assets.font_atlas().expect("the serif caption atlas");
    let comic: &GlyphAtlas = Face::Mini.atlas();
    let marker: &GlyphAtlas = Face::MarkerFelt.atlas();
    let outdir = root.join(".omc/org/20261104-2119/readouts");

    for (i, t) in TEXTS.iter().enumerate() {
        render(&root, &outdir, "serif", &serif, i, t, entries);
        render(&root, &outdir, "comic", comic, i, t, entries);
        render(&root, &outdir, "marker", marker, i, t, entries);
    }
    println!("wrote caption-serif/comic/marker-0..2.png");

    // The face A/B: original strip (2x → 1x) above the port's serif
    // caption render, per page — PIL composes the stack (authoring-time
    // tooling; the crate stays zero-dep).
    let status = std::process::Command::new("python3")
        .arg(root.join(".omc/org/20261104-2119/evidence/compose_caption_ab.py"))
        .status();
    println!("face-ab: {:?}", status.map(|s| s.success()));
}
