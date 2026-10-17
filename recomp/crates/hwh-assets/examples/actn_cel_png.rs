//! W35-ACTN probe: render candidate whole-body cels to luma PNGs for the
//! band park-art template match. Reads Im08 via the production decoder,
//! maps indices through the engine-realized palette (palette::realize),
//! writes grayscale PNGs under a target dir. Read-only helper, not shipped.
use hwh_assets::im08;
use hwh_assets::palette;
use hwh_assets::pngenc;
use hwh_assets::rsrc::ResourceLibrary;

fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = ResourceLibrary::load_dir(&root.join("iso_extract")).expect("load iso_extract");
    let out_dir = root.join("recomp/target/w35-actn/cels");
    std::fs::create_dir_all(&out_dir).unwrap();

    // The stage CLUT: the engine's default palette resource 999 (the same
    // loader render_scene.rs uses) — NCC is monotone under any consistent
    // luma map, so the exact play palette is not load-bearing here.
    let realized = palette::realize(&lib.clut999().expect("clut 999"));

    let mut ids: Vec<i16> = Vec::new();
    // Whole-figure candidates for bodies 6 (Chuck) and 8 (JJ): families 1-5,
    // the frame set {2, 52, 4, 54, 31, 81, 34, 84} (2/52 = base twins,
    // 4/54 = park twins, 31/81 + 34/84 = the op-12 talk-swap frames),
    // plus the ACTN stream cels (family 5) and the stare cels.
    for body in [6i64, 8] {
        for fam in 1..=5i64 {
            for fr in [2i64, 52, 4, 54, 31, 81, 34, 84] {
                ids.push((body * 1000 + fam * 100 + fr) as i16);
            }
        }
    }
    for id in [
        6500i16, 6505, 6511, 6516, 6517, 6518, 6519, 6520, 6521, 6522, 6523, 6524, 6525, 6526,
        6527, 6540, 6541, 8519, 8520, 8505, 8506, 8507, 8508, 8532, 8533, 8534, 8535, 8536, 8537,
        8538, 8546, 8547, 8549, 8550, 8551, 7541, 7542, 3564, 3565,
    ] {
        ids.push(id);
    }
    for id in ids {
        let Some(data) = lib.resource(b"Im08", id) else {
            println!("Im08 {id}: ABSENT");
            continue;
        };
        let Some(img) = im08::decode(data) else {
            println!("Im08 {id}: decode failed");
            continue;
        };
        // Raw palette indices; transparent index 255 stays in the file's
        // tRNS so the matcher can mask background exactly like the blit.
        let path = out_dir.join(format!("cel{:05}.png", id));
        let ok = pngenc::write_indexed(
            &path,
            &img.pixels,
            img.width,
            img.height,
            &realized,
            img.transparent_index,
        );
        println!(
            "Im08 {id}: {}x{} anchor=({},{}) -> {}",
            img.width,
            img.height,
            img.anchor_x,
            img.anchor_y,
            if ok { "ok" } else { "FAIL" }
        );
    }
}
