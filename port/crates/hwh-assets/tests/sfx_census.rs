//! The SFX dialog's data-model gates (round 223): the decoded category
//! tables (MAIN.RF sndF 0..13) — the dropdown's rows + each list.

mod common;

use common::repo_root;
use hwh_assets::{sfx, Assets};

#[test]
fn the_sfx_categories_are_the_sndf_tables() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let cats = sfx::sfx_categories(&assets);
    // The probe census: fourteen tables, Animals first (58 sounds),
    // Weather last (6).
    assert_eq!(cats.len(), 14, "the fourteen sndF tables");
    assert_eq!(cats[0].name, "Animals");
    assert_eq!(cats[0].sounds.len(), 58);
    assert_eq!(cats[0].sounds[0], "bluebird", "the editor-04 golden's row 1");
    assert_eq!(cats.last().unwrap().name, "Weather");
    assert_eq!(cats.last().unwrap().sounds.len(), 6);
    // The names are the dropdown's rows, in table order — spot rows.
    assert_eq!(cats[2].name, "Cartoons and Sci-Fi");
    assert_eq!(cats[9].name, "Musical Themes");
    assert_eq!(cats[11].name, "Setting Sounds");
}
