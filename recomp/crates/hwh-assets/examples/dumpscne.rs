use hwh_assets::ResourceLibrary;
use std::io::Write;
fn main() {
    let root = std::path::Path::new("../iso_extract");
    let lib = ResourceLibrary::load_dir(root).unwrap();
    std::fs::create_dir_all("/tmp/scenes1_im08").unwrap();
    let mut n = 0;
    for (id, data) in lib.resources_of_type("Im08") {
        let fam = id / 100;
        if (110..=119).contains(&fam) {
            std::fs::write(format!("/tmp/scenes1_im08/{}.png.raw", id), data).unwrap();
            n += 1;
        }
    }
    println!("dumped {} raw im08", n);
    let _ = std::io::stdout().flush();
}
