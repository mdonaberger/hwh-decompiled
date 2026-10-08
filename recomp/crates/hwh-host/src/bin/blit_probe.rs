//! blit_probe — draw Im08 9102 at scale 1 and 1.41, with/without mask.
use hwh_host::framebuf::Frame;
use hwh_assets::{ResourceLibrary, palette};

fn main() {
    let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..");
    let lib = ResourceLibrary::load_dir(&root.join("iso_extract")).expect("forks");
    let data = lib.resource(b"Im08", 9102).expect("9102");
    let mut spr = hwh_assets::im08::decode(data).expect("decode");

    let mut f = Frame::new(502, 500, 0);
    f.blit_masked(&spr, (100, 300), 150, 268);
    println!("1:1 with mask: lit={}", f.pixels.iter().filter(|&&p| p != 0).count());

    spr.mask = None;
    let mut f2 = Frame::new(502, 500, 0);
    f2.blit_masked(&spr, (100, 300), 150, 268);
    println!("1:1 no mask: lit={}", f2.pixels.iter().filter(|&&p| p != 0).count());

    let mut f3 = Frame::new(502, 500, 0);
    f3.blit_masked(&spr, (100, 300), 212, 378);
    println!("1.41x no mask: lit={}", f3.pixels.iter().filter(|&&p| p != 0).count());

    // how many 255-index pixels in the sprite?
    let t = spr.pixels.iter().filter(|&&p| p == 255).count();
    println!("255-index pixels: {}/{}", t, spr.pixels.len());
}
