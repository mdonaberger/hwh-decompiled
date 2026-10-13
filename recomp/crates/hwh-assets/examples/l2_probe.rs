//! L2 probe: school-scene cel truth for the actor-placement lever (read-only
//! helper, not shipped). For each cel: header anchor/dims, the OPAQUE pixel
//! bbox (any pixel != 255) relative to the bitmap top-left, and masked luma
//! PGM dumps for template matching against VM frames.
//!
//! Run: cargo run --release -p hwh-assets --example l2_probe -- <out_dir>
fn main() {
    let out_dir = std::env::args().nth(1).unwrap_or_else(|| "/tmp/l2".into());
    std::fs::create_dir_all(&out_dir).expect("out dir");
    let lib = hwh_assets::ResourceLibrary::load_dir(std::path::Path::new("../iso_extract"))
        .expect("load iso_extract");
    let pal = hwh_assets::palette::realize(&lib.clut999().expect("clut 999"));
    for id in [13102i16, 13103, 13152, 13153, 13202, 13252, 13302, 13352,
               16102, 16103, 16152, 16153, 16202, 16252] {
        let data = lib
            .resource(b"Im08", id)
            .unwrap_or_else(|| panic!("Im08 {id} missing"));
        let img = hwh_assets::im08::decode(data).unwrap_or_else(|| panic!("Im08 {id} decode"));
        let (w, h) = (img.width as usize, img.height as usize);
        let mut col_any = vec![false; w];
        let mut row_any = vec![false; h];
        let mut opaque = 0usize;
        for y in 0..h {
            for x in 0..w {
                if img.pixels[y * w + x] != 255 {
                    col_any[x] = true;
                    row_any[y] = true;
                    opaque += 1;
                }
            }
        }
        let x0 = col_any.iter().position(|&b| b).unwrap_or(0);
        let x1 = col_any.iter().rposition(|&b| b).map(|i| i + 1).unwrap_or(0);
        let y0 = row_any.iter().position(|&b| b).unwrap_or(0);
        let y1 = row_any.iter().rposition(|&b| b).map(|i| i + 1).unwrap_or(0);
        println!(
            "Im08 {id}: bitmap {w}x{h} anchor=({},{}) opaque_bbox=({x0},{y0})..({x1},{y1}) opaque_w={} opaque_h={} opaque_px={opaque} ({:.1}% of bitmap)",
            img.anchor_x, img.anchor_y, x1 - x0, y1 - y0,
            100.0 * opaque as f32 / (w * h) as f32
        );
        // Per-column occupancy in 8-px buckets at the edges (margin profile).
        let mut prof = String::new();
        for x in (0..w).step_by(8) {
            let n: usize = (x..(x + 8).min(w)).filter(|&xx| col_any[xx]).count();
            prof.push_str(&format!("{n:02x}"));
        }
        println!("  col_occupancy/8px: {prof}");
        // Luma PGM (realized palette; transparent 255->0 so it never
        // masquerades as white) + mask PGM (255 = opaque).
        let mut luma = Vec::with_capacity(w * h);
        let mut mask = Vec::with_capacity(w * h);
        for y in 0..h {
            for x in 0..w {
                let p = img.pixels[y * w + x];
                if p == 255 {
                    luma.push(0u8);
                    mask.push(0u8);
                } else {
                    let c = pal.iter().nth(p as usize).unwrap();
                    luma.push(((c.r as u16 * 2 + c.g as u16 * 3 + c.b as u16) / 6) as u8);
                    mask.push(255u8);
                }
            }
        }
        for (suffix, body) in [("_luma.pgm", &luma), ("_mask.pgm", &mask)] {
            let path = format!("{out_dir}/{id}{suffix}");
            let hdr = format!("P5\n{w} {h}\n255\n");
            let mut bytes = hdr.into_bytes();
            bytes.extend_from_slice(body);
            std::fs::write(&path, bytes).expect("write pgm");
        }
    }
}
