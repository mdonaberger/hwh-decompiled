//! Ticket 004 verification:
//! 1. Exhaustive: decode every Im08 in every fork; width/height must equal the
//!    PNG IHDR dims of the dumper's output (`extracted/<SRC>/images/<id>_<id>.png`),
//!    resolved through the OWNING fork (ids collide across forks).
//!    Runs only when both `iso_extract/` and `extracted/` exist (they're gitignored).
//! 2. Fixture: decode Im08 1101 and byte-compare against a committed oracle
//!    (generated once, cross-validated against the dumper's PNG pixel data).
//! 3. Masks: every NON-EMPTY mask section in a sample range must parse
//!    (masks are optional — some sprites ship c2_size == 0).

use hwh_assets::rsrc::ResourceLibrary;
use std::path::{Path, PathBuf};

fn repo_root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("../../..")
        .canonicalize()
        .expect("repo root")
}

fn load_library() -> Option<ResourceLibrary> {
    let dir = repo_root().join("iso_extract");
    if !dir.exists() {
        eprintln!("skipping: iso_extract/ not present (gitignored)");
        return None;
    }
    Some(ResourceLibrary::load_dir(&dir).expect("load forks"))
}

fn png_dims(path: &Path) -> Option<(u32, u32)> {
    let d = std::fs::read(path).ok()?;
    if d.len() < 24 || &d[12..16] != b"IHDR" {
        return None;
    }
    Some((
        u32::from_be_bytes([d[16], d[17], d[18], d[19]]),
        u32::from_be_bytes([d[20], d[21], d[22], d[23]]),
    ))
}

#[test]
fn exhaustive_decode_matches_extracted_dims() {
    let lib = match load_library() {
        Some(l) => l,
        None => return,
    };
    let extracted = repo_root().join("extracted");
    if !extracted.exists() {
        eprintln!("skipping: extracted/ not present");
        return;
    }

    let images = lib.resources_of_type("Im08");
    assert!(images.len() > 10_000, "expected ~10,972 Im08, got {}", images.len());

    let mut checked = 0usize;
    let mut missing_png = 0usize;
    for (id, _) in &images {
        let (fork_path, data) = lib.lookup(b"Im08", *id).unwrap_or_else(|| panic!("Im08 {id} vanished"));
        let img = hwh_assets::im08::decode(data).unwrap_or_else(|| panic!("Im08 id {id} failed to decode"));
        let fork_stem = fork_path
            .file_stem()
            .expect("fork has stem")
            .to_string_lossy()
            .into_owned();
        let png = extracted.join(&fork_stem).join("images").join(format!("{id}_{id}.png"));
        if png.exists() {
            let (w, h) = png_dims(&png).unwrap_or_else(|| panic!("bad PNG {}", png.display()));
            assert_eq!((img.width, img.height), (w, h), "Im08 {id} dims vs {}", png.display());
            checked += 1;
        } else {
            missing_png += 1;
        }
    }
    eprintln!("exhaustive: {checked} dims verified, {missing_png} without extracted PNG");
    assert!(checked > 10_000, "only {checked} verified");
    // Collisions aside, nearly every resource should have a dumper output file.
    assert!(missing_png * 20 < checked, "too many resources without extracted PNG ({missing_png})");
}

#[test]
fn fixture_sprite_1101_byte_exact() {
    let lib = match load_library() {
        Some(l) => l,
        None => return,
    };
    let data = lib
        .resource(b"Im08", 1101)
        .expect("Im08 1101 in ACTORS1.RF");
    let img = hwh_assets::im08::decode(data).expect("decode 1101");

    // Structural facts (header ground truth).
    assert_eq!((img.width, img.height), (130, 306));
    assert_eq!(img.row_bytes, 132);
    assert_eq!((img.anchor_x, img.anchor_y), (76, 15));

    // Byte-exact against the committed oracle (39,780 bytes = 130*306).
    let fixture = include_bytes!("fixtures/im08_1101_pixels.bin");
    assert_eq!(img.pixels.len(), (img.width * img.height) as usize);
    assert_eq!(img.pixels.len(), fixture.len(), "pixel count vs fixture");
    if img.pixels.as_slice() != fixture {
        // Find first divergence for the fixer.
        let diff = img
            .pixels
            .iter()
            .zip(fixture.iter())
            .position(|(a, b)| a != b)
            .expect("lengths equal but no diff?");
        panic!("pixel mismatch at index {diff}: got {} want {}", img.pixels[diff], fixture[diff]);
    }
}

#[test]
fn mask_region_parses_for_actor_sprites() {
    let lib = match load_library() {
        Some(l) => l,
        None => return,
    };
    // Masks are optional (c2_size == 0 happens); every NON-EMPTY one must parse.
    let mut parsed = 0;
    let mut empty = 0;
    for (id, data) in lib.resources_of_type("Im08") {
        if id < 1101 || id > 1120 {
            continue;
        }
        if let Some(img) = hwh_assets::im08::decode(data) {
            match &img.mask {
                Some(_) => parsed += 1,
                None => {
                    // Distinguish "no mask section" (c2_size == 0) from "failed to parse".
                    let c2_size = hwh_assets::byter::u32le_at(data, 40).unwrap_or(0);
                    if c2_size == 0 {
                        empty += 1;
                    } else {
                        panic!("Im08 {id} has a {c2_size}-byte mask that failed to parse");
                    }
                }
            }
        }
    }
    eprintln!("masks: {parsed} parsed, {empty} empty in 1101..1120");
    assert!(parsed > 0, "sample range had no parseable masks");
}

#[test]
fn actr_roster_ids_are_sprite_families() {
    // Ticket 016 slice 31 (roster census) + wave-35 CASTLAW correction:
    // the ACTR resource id IS the sprite family, but the engine keys it
    // by SLOT ARITHMETIC `base(9) + slot + 1` (FUN_1170_2010, decomp
    // main16_raw.c:33278; family = *(ACTR_rec+8)×1000 at :33213 where +8
    // is the record's own id) — the NAME is never consulted. The
    // name→id table below is the shipped roster layout the slot law
    // indexes (slot 1 → 11 "Gus" … slot 12 → 22 "Ed").
    let lib = match load_library() {
        Some(l) => l,
        None => return,
    };
    let expect = [
        (11, "Gus"),
        (12, "Lilly"),
        (13, "Matt"),
        (14, "Jenny"),
        (15, "Susan"),
        (16, "Gary"),
        (17, "Ruth"),
        (18, "Glenn"),
        (19, "Baby"),
        (20, "Stella"),
        (21, "Anna"),
        (22, "Ed"),
    ];
    for (family, name) in expect {
        assert!(
            lib.resource(b"ACTR", family).is_some(),
            "ACTR {family} must exist in the roster"
        );
        assert_eq!(
            lib.resource_name(b"ACTR", family).as_deref(),
            Some(name),
            "ACTR {family} must be the {name} record"
        );
    }
    // Roster census (w34 recon, RF maps all four banks + MAIN): 23
    // records, ids 0-22, contiguous — every slot key 10..=22 lands.
    let ids = lib.ids(b"ACTR");
    assert_eq!(
        ids,
        (0..=22).collect::<Vec<i16>>(),
        "roster = 23 records (0 Narrator + 1-10 ACTORS1 + 11-15 ACTORS2 + 16-18 ACTORS3 + 19-22 ACTORS4)"
    );
}
