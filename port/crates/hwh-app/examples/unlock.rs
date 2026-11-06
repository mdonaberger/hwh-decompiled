//! THE UNLOCK SCREEN (UNMAIN.RF): parse the BLTd dialog records and
//! assemble the screen — cels + button rects + labels, per the resource
//! laws (record = u16 size + 40 structural bytes + label; rect pair
//! before the label length).
use hwh_assets::png::write_indexed;
use hwh_host::Framebuffer;

struct BltdRecord {
    rect: (u16, u16, u16, u16),
    label: String,
}

fn parse_bltd(d: &[u8]) -> Vec<BltdRecord> {
    let mut out = Vec::new();
    let mut o = 24usize; // the header
    while o + 2 < d.len() {
        let size = u16::from_be_bytes([d[o], d[o + 1]]) as usize;
        o += 2;
        if size < 40 || o + size > d.len() {
            break;
        }
        let rec = &d[o..o + size];
        // rect pair at [24..32] of the record, label len = last u32.
        // Verified against BLTd 200 by hand-count: rect u16x4 at [26..34],
        // label length u16 at [36..38], label at [38..] (size = the whole
        // record after the size field, label included).
        let x1 = u16::from_be_bytes([rec[26], rec[27]]);
        let y1 = u16::from_be_bytes([rec[28], rec[29]]);
        let x2 = u16::from_be_bytes([rec[30], rec[31]]);
        let y2 = u16::from_be_bytes([rec[32], rec[33]]);
        let llen = u16::from_be_bytes([rec[36], rec[37]]) as usize;
        let label = if 38 + llen <= size {
            String::from_utf8_lossy(&rec[38..38 + llen]).into_owned()
        } else {
            String::new()
        };
        out.push(BltdRecord { rect: (x1, y1, x2, y2), label });
        o += size;
    }
    out
}

fn set_px(fb: &mut Framebuffer, x: i32, y: i32, v: u8) {
    let (w, h) = (fb.width() as i32, fb.height() as i32);
    if x >= 0 && y >= 0 && x < w && y < h {
        fb.plane_mut()[y as usize * w as usize + x as usize] = v;
    }
}
fn fill(fb: &mut Framebuffer, x: i32, y: i32, w: i32, h: i32, v: u8) {
    for dy in 0..h { for dx in 0..w { set_px(fb, x + dx, y + dy, v); } }
}
fn text(fb: &mut Framebuffer, a: &hwh_assets::GlyphAtlas, s: &str, x: i32, y: i32, ink: u8) {
    let mut cx = x;
    for ch in s.chars().map(|c| c as u8) {
        if let Some(g) = a.glyph(ch) {
            for row in 0..g.height {
                for col in 0..g.width {
                    if g.bit(col, row) {
                        set_px(fb, cx + col as i32, y + row as i32, ink);
                    }
                }
            }
            cx += a.advance_16(ch) / 16;
        }
    }
}

fn main() {
    let mut root = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"));
    while root.join("iso_extract/MAIN.RF").canonicalize().is_err() { root.pop(); }
    let assets = hwh_assets::Assets::open(&root).expect("assets");
    let rf = assets.rf("UNMAIN").expect("unmain");
    // The main unlock dialog (BLTd 951) + its cels, assembled on 640x480.
    let entries = assets.realized();
    let mini = hwh_assets::GlyphAtlas::decode(
        &std::fs::read(root.join("golden/macos9/sessions/original-bioclass/font/font-comicsans-10px.bin")).unwrap(),
    )
    .unwrap();
    let mut fb = Framebuffer::sized(640, 480);
    fb.plane_mut().fill(7);
    // The banner (cel 128, 527x144) centered at top; the info art (130/131) below.
    for (id, x, y) in [(128i16, 56, 10), (130, 0, 170), (131, 110, 400)] {
        if let Some(c) = assets.im08("UNMAIN", id) {
            hwh_host::blit::blit_cel(&mut fb, &c, x, y);
        }
    }
    // The BLTd 951 items (rect = top,left,bottom,right).
    let Some(r951) = rf.find("BLTd", 951) else { return };
    let d = rf.data_of(r951).unwrap();
    let black = 255u8;
    for rec in parse_bltd(&d) {
        let (t, l, b, r) = rec.rect;
        let (x, y, w, h) = (l as i32, t as i32, (r - l) as i32, (b - t) as i32);
        if rec.label == "OK" {
            // A Mac push button: white rounded fill, black frame, shadow.
            fill(&mut fb, x, y, w, h, 0u8); // frame
            fill(&mut fb, x + 1, y + 1, w - 2, h - 2, 255u8);
            text(&mut fb, &mini, "OK", x + w / 2 - 6, y + 4, black);
        } else if !rec.label.is_empty() {
            // wrap words at the rect's right edge, pitch 12
            let mut cx = x; let mut cy = y;
            for word in rec.label.split_whitespace() {
                let ww = word.chars().count() as i32 * 5 + 3;
                if cx + ww > x + w { cx = x; cy += 12; }
                if cy > y + h { break; }
                text(&mut fb, &mini, word, cx, cy, black);
                cx += ww;
            }
        }
    }
    let out = root.join(".omc/org/20261104-2119/readouts/unlock-screen.png");
    write_indexed(out.as_path(), fb.plane(), fb.width().into(), fb.height().into(), entries, None);
    println!("unlock screen at {}", out.display());
}
