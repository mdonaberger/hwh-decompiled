// hollywood-asset-dumper — Resource extractor for Hollywood High (1996), Theatrix Interactive.
//
// Extracts all resources from Mac HFS .RF resource forks (images, audio, text)
// and Windows app/document icons from the NE executable. Replaces the Python
// scripts (unpack_rf.py + dump_images.py) with a single compiled binary.
//
// All image algorithms are verified against the running game. The palette
// realization (Windows reserved-color swapping) is the key fix that makes
// actor sprites render with correct colors.

mod byter;
mod mac_roman;
mod rsrc;
mod palette;
mod packbits;
mod png;
mod wav;
mod im08;
mod snd;
mod text;
mod pict;
mod icons;

use std::path::{Path, PathBuf};
use std::fs;

fn main() {
    let args: Vec<String> = std::env::args().collect();
    let in_dir = PathBuf::from(if args.len() > 1 { &args[1] } else { "iso_extract" });
    let out_dir = PathBuf::from(if args.len() > 2 { &args[2] } else { "extracted" });

    // Sanity: the input dir must exist and contain MAIN.RF (palette source).
    let main_rf = in_dir.join("MAIN.RF");
    if !main_rf.exists() {
        eprintln!("error: MAIN.RF not found in {}", in_dir.display());
        eprintln!("usage: hollywood-asset-dumper [INPUT_DIR] [OUTPUT_DIR]");
        eprintln!("       defaults: iso_extract → extracted");
        std::process::exit(1);
    }

    // Load + realize the master palette once (shared across all .RF files).
    let master_clut = rsrc::get_clut(&main_rf, 999);
    let realized = match &master_clut {
        Some(c) => {
            println!("Loaded master palette from MAIN.RF (256 colors). Realizing...");
            palette::realize(c)
        }
        None => {
            eprintln!("WARNING: could not load clut 999 from MAIN.RF; using grayscale fallback");
            palette::grayscale_fallback()
        }
    };

    // Process every .RF file in the input directory.
    let mut total_images = 0u32;
    let mut total_sounds = 0u32;
    let mut total_text = 0u32;

    let mut rf_files: Vec<PathBuf> = fs::read_dir(&in_dir)
        .expect("cannot read input dir")
        .filter_map(|e| e.ok())
        .map(|e| e.path())
        .filter(|p| p.extension().map_or(false, |e| e.eq_ignore_ascii_case("rf")))
        .collect();
    rf_files.sort();

    for rf in &rf_files {
        let (img, snd, txt) = process_rf(rf, &in_dir, &out_dir, &realized);
        total_images += img;
        total_sounds += snd;
        total_text += txt;
    }

    // Extract Windows app/document icons + cursors from HH16.EXE.
    let exe = in_dir.join("HH16.EXE");
    if exe.exists() {
        println!("\nProcessing HH16.EXE (icons + cursors)...");
        match icons::extract_exe_icons(&exe, &out_dir.join("ICONS")) {
            Ok(n) => println!("  Extracted {} icon/cursor files", n),
            Err(e) => eprintln!("  WARNING: icon extraction failed: {}", e),
        }
    }

    println!("\nDone!");
    println!("  Images: {}", total_images);
    println!("  Sounds: {}", total_sounds);
    println!("  Text:   {}", total_text);
}

/// Process a single .RF resource fork file, dispatching each resource by type.
fn process_rf(
    rf_path: &Path,
    _in_dir: &Path,
    out_dir: &Path,
    palette: &[palette::Rgb; 256],
) -> (u32, u32, u32) {
    let base = rf_path
        .file_stem()
        .map(|s| s.to_string_lossy().into_owned())
        .unwrap_or_default();
    println!("Processing {}...", rf_path.file_name().unwrap().to_string_lossy());

    let file_out = out_dir.join(&base);
    for sub in &["images", "sounds", "text", "pict"] {
        let _ = fs::create_dir_all(file_out.join(sub));
    }

    let data = match fs::read(rf_path) {
        Ok(d) => d,
        Err(e) => {
            eprintln!("  cannot read {}: {}", rf_path.display(), e);
            return (0, 0, 0);
        }
    };

    let resources = match rsrc::parse_resource_map(&data) {
        Ok(r) => r,
        Err(e) => {
            eprintln!("  resource map parse error: {}", e);
            return (0, 0, 0);
        }
    };

    let mut counts = (0u32, 0u32, 0u32);
    for res in &resources {
        let res_data = match rsrc::read_resource_data(&data, res) {
            Some(d) => d,
            None => continue,
        };
        let name = sanitize_filename(&res.name);
        let stem = format!("{}_{}", name, res.id);

        match res.type_code.as_str() {
            "Im08" => {
                if let Some(img) = im08::decode(&res_data, palette) {
                    let path = file_out.join("images").join(format!("{}.png", stem));
                    if png::write_indexed(&path, &img.pixels, img.width, img.height, palette, img.transparent_index) {
                        counts.0 += 1;
                    }
                }
            }
            "snd " => {
                if let Some(wav_data) = snd::decode(&res_data) {
                    let path = file_out.join("sounds").join(format!("{}.wav", stem));
                    if wav::write(&path, &wav_data) {
                        counts.1 += 1;
                    }
                }
            }
            "TEXT" => {
                let path = file_out.join("text").join(format!("{}.txt", stem));
                if text::write_text(&path, &mac_roman::decode(&res_data)) {
                    counts.2 += 1;
                }
            }
            "STR#" => {
                if let Some(s) = text::decode_str_array(&res_data) {
                    let path = file_out.join("text").join(format!("{}.txt", stem));
                    if text::write_text(&path, &s) {
                        counts.2 += 1;
                    }
                }
            }
            "STR " => {
                if let Some(s) = text::decode_pascal_string(&res_data) {
                    let path = file_out.join("text").join(format!("{}.txt", stem));
                    if text::write_text(&path, &s) {
                        counts.2 += 1;
                    }
                }
            }
            "PICT" => {
                // Write raw .pct; best-effort PNG conversion is not attempted
                // (QuickDraw PICT parsing is complex and low-value here).
                let path = file_out.join("pict").join(format!("{}.pct", stem));
                let _ = fs::write(&path, &res_data);
            }
            _ => {} // skip unhandled types (icons live in HOLLYWD.RF but are not requested)
        }
    }

    counts
}

/// Sanitize a resource name for use as a filename (matches Python's sanitize_filename).
fn sanitize_filename(name: &str) -> String {
    let clean: String = name
        .chars()
        .map(|c| {
            if c.is_alphanumeric() || matches!(c, ' ' | '_' | '-' | '(' | ')' | '[' | ']') {
                c
            } else {
                '_'
            }
        })
        .collect();
    let trimmed = clean.trim();
    if trimmed.is_empty() {
        "unnamed".to_string()
    } else {
        trimmed.to_string()
    }
}
