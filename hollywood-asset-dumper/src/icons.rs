//! Windows NE-executable icon/cursor extraction.
//!
//! Ports dump_images.py: finds the known DIB structures at hardcoded offsets in
//! HH16.EXE and writes them as BMP files, plus assembles the two icon groups
//! (PROGICON, ZDOCICON) into standard .ico files.

use std::fs;
use std::io::Write;
use std::path::Path;

struct DibResource {
    name: &'static str,
    kind: &'static str, // "icon" or "cursor"
    offset: usize,
    width: u32,
    height: u32,
    bpp: u16,
    colors: u32,
}

/// The known icon/cursor DIB offsets in HH16.EXE (discovered via binary analysis).
fn known_dibs() -> Vec<DibResource> {
    vec![
        DibResource { name: "progicon_32x32",    kind: "icon",   offset: 0x07A000, width: 32, height: 32, bpp: 4, colors: 16 },
        DibResource { name: "progicon_16x16",    kind: "icon",   offset: 0x07A400, width: 16, height: 16, bpp: 4, colors: 16 },
        DibResource { name: "zdocicon_32x32",    kind: "icon",   offset: 0x07A600, width: 32, height: 32, bpp: 4, colors: 16 },
        DibResource { name: "zdocicon_16x16",    kind: "icon",   offset: 0x07AA00, width: 16, height: 16, bpp: 4, colors: 16 },
        DibResource { name: "dragcursor_32x32",  kind: "cursor", offset: 0x079C04, width: 32, height: 32, bpp: 1, colors: 2 },
        DibResource { name: "rotatecursor_32x32",kind: "cursor", offset: 0x079E04, width: 32, height: 32, bpp: 1, colors: 2 },
        DibResource { name: "cursor_mask_32x32", kind: "cursor", offset: 0x07AC00, width: 32, height: 32, bpp: 1, colors: 2 },
    ]
}

/// Extract all known icons/cursors from HH16.EXE into `out_dir`.
/// Returns the number of files written.
pub fn extract_exe_icons(exe_path: &Path, out_dir: &Path) -> Result<usize, String> {
    let data = fs::read(exe_path).map_err(|e| format!("read {}: {}", exe_path.display(), e))?;
    fs::create_dir_all(out_dir).map_err(|e| e.to_string())?;

    let mut count = 0;
    for res in known_dibs() {
        if let Some(bmp) = dib_to_bmp(&data, &res) {
            let fname = format!("{}_{}bpp.bmp", res.name, res.bpp);
            let path = out_dir.join(&fname);
            if fs::write(&path, &bmp).is_ok() {
                println!("  {} ({} bytes)", fname, bmp.len());
                count += 1;
            }
        }
    }

    // Assemble the two icon groups as .ico files.
    for (ico_name, group_off) in [("progicon.ico", 0x07BC00usize), ("zdocicon.ico", 0x07BE00)] {
        if let Some(ico) = build_ico(&data, group_off) {
            let path = out_dir.join(ico_name);
            if fs::write(&path, &ico).is_ok() {
                println!("  {} ({} bytes)", ico_name, ico.len());
                count += 1;
            }
        }
    }

    Ok(count)
}

/// Convert a NE icon/cursor DIB (doubled height: color plane + AND mask) into a
/// standalone BMP containing only the color plane.
fn dib_to_bmp(data: &[u8], res: &DibResource) -> Option<Vec<u8>> {
    let w = res.width as i32;
    let h = res.height as i32;
    let bpp = res.bpp;
    let is_icon = res.kind == "icon";

    let row_size = (((w * bpp as i32 + 31) / 32) * 4) as usize;
    let palette_size = (res.colors * 4) as usize;
    let color_data_size = row_size * h as usize;
    let mask_data_size = if is_icon {
        (((w + 31) / 32) * 4) as usize * h as usize
    } else {
        0
    };
    let dib_total = 40 + palette_size + color_data_size + mask_data_size;

    if res.offset + dib_total > data.len() {
        return None;
    }
    let dib = &data[res.offset..res.offset + dib_total];

    let bmp_header_size = 14;
    let pixel_offset = bmp_header_size + 40 + palette_size;
    let file_size = pixel_offset + color_data_size;

    let mut bmp = Vec::with_capacity(file_size);
    // BMP file header
    bmp.extend_from_slice(b"BM");
    bmp.extend_from_slice(&(file_size as u32).to_le_bytes());
    bmp.extend_from_slice(&[0, 0, 0, 0]); // reserved
    bmp.extend_from_slice(&(pixel_offset as u32).to_le_bytes());
    // BITMAPINFOHEADER (single-height output)
    bmp.extend_from_slice(&40u32.to_le_bytes());
    bmp.extend_from_slice(&w.to_le_bytes());
    bmp.extend_from_slice(&h.to_le_bytes());
    bmp.extend_from_slice(&1u16.to_le_bytes()); // planes
    bmp.extend_from_slice(&bpp.to_le_bytes());
    bmp.extend_from_slice(&0u32.to_le_bytes()); // compression BI_RGB
    bmp.extend_from_slice(&(color_data_size as u32).to_le_bytes());
    bmp.extend_from_slice(&0i32.to_le_bytes()); // x ppi
    bmp.extend_from_slice(&0i32.to_le_bytes()); // y ppi
    bmp.extend_from_slice(&(res.colors).to_le_bytes());
    bmp.extend_from_slice(&0u32.to_le_bytes()); // important colors
    // Palette (starts at offset 40 in the DIB)
    bmp.extend_from_slice(&dib[40..40 + palette_size]);
    // Color pixel data (after palette)
    let pix_start = 40 + palette_size;
    bmp.extend_from_slice(&dib[pix_start..pix_start + color_data_size]);

    Some(bmp)
}

/// Build a standard .ico file from an NE icon-group resource at `group_off`.
fn build_ico(data: &[u8], group_off: usize) -> Option<Vec<u8>> {
    if group_off + 6 > data.len() {
        return None;
    }
    let reserved = u16::from_le_bytes([data[group_off], data[group_off + 1]]);
    let itype = u16::from_le_bytes([data[group_off + 2], data[group_off + 3]]);
    let count = u16::from_le_bytes([data[group_off + 4], data[group_off + 5]]) as usize;
    if reserved != 0 || itype != 1 || count < 1 || count > 20 {
        return None;
    }

    // Each group entry is 16 bytes: w(1), h(1), colors(1), reserved(1), planes(2), bpp(2), size(4), id(2).
    let entries_end = group_off + 6 + count * 16;
    if entries_end > data.len() {
        return None;
    }

    // Gather image data for each entry by matching against the known DIB offsets.
    let known = known_dibs();
    let mut image_blobs: Vec<(u16, u16, u8, u16, u16, Vec<u8>)> = Vec::new(); // w, h, colors, planes, bpp, data

    for i in 0..count {
        let ep = group_off + 6 + i * 16;
        let w_raw = data[ep];
        let h_raw = data[ep + 1];
        let colors = data[ep + 2];
        let planes = u16::from_le_bytes([data[ep + 4], data[ep + 5]]);
        let bpp = u16::from_le_bytes([data[ep + 6], data[ep + 7]]);
        let rid = u16::from_le_bytes([data[ep + 12], data[ep + 13]]);

        let w: u16 = if w_raw == 0 { 256 } else { w_raw as u16 };
        let h: u16 = if h_raw == 0 { 256 } else { h_raw as u16 };

        // Find the matching DIB from the known offsets.
        let dim_match = known.iter().find(|d| {
            d.width == w as u32
                && d.height == h as u32
                && d.bpp == bpp
                // The group entry ID often indexes into the NE resource table;
                // match by dimensions + bpp instead.
        });

        if let Some(dib_res) = dim_match {
            // Reconstruct the full DIB (color + mask) for the .ico entry.
            let row_size = ((dib_res.width as usize * dib_res.bpp as usize + 31) / 32) * 4;
            let palette_size = (dib_res.colors * 4) as usize;
            let color_data_size = row_size * dib_res.height as usize;
            let mask_row = ((dib_res.width as usize + 31) / 32) * 4;
            let mask_data_size = mask_row * dib_res.height as usize;
            let full_dib_size = 40 + palette_size + color_data_size + mask_data_size;
            if dib_res.offset + full_dib_size <= data.len() {
                let blob = data[dib_res.offset..dib_res.offset + full_dib_size].to_vec();
                image_blobs.push((w, h, colors, planes, bpp, blob));
            }
        }
        let _ = rid;
    }

    if image_blobs.is_empty() {
        return None;
    }

    // ICONDIR (6 bytes) + ICONDIRENTRY (16 bytes each) + image data.
    let header_size = 6 + image_blobs.len() * 16;
    let mut offset = header_size as u32;
    let mut ico = Vec::new();
    // ICONDIR
    ico.extend_from_slice(&0u16.to_le_bytes()); // reserved
    ico.extend_from_slice(&1u16.to_le_bytes()); // type = icon
    ico.extend_from_slice(&(image_blobs.len() as u16).to_le_bytes()); // count
    // ICONDIRENTRYs
    for (w, h, colors, planes, bpp, blob) in &image_blobs {
        ico.push(if *w == 256 { 0 } else { *w as u8 });
        ico.push(if *h == 256 { 0 } else { *h as u8 });
        ico.push(*colors);
        ico.push(0); // reserved
        ico.extend_from_slice(&planes.to_le_bytes());
        ico.extend_from_slice(&bpp.to_le_bytes());
        ico.extend_from_slice(&(blob.len() as u32).to_le_bytes());
        ico.extend_from_slice(&offset.to_le_bytes());
        offset += blob.len() as u32;
    }
    // Image data
    for (_, _, _, _, _, blob) in image_blobs {
        let _ = ico.write_all(&blob);
    }

    Some(ico)
}
