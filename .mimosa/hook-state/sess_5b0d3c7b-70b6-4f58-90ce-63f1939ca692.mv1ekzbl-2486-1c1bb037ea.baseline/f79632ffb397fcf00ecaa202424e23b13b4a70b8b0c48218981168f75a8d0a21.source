#!/usr/bin/env python3
import struct
import glob
import os
import wave
import array
from PIL import Image


def decompress_packbits(data, max_pixels):
    """Decompress PackBits stream into exactly max_pixels bytes.

    Im08 resources store pixel data as a single continuous PackBits stream,
    NOT row-by-row. PackBits repeat operations can span row boundaries —
    decompressing row-by-row truncates these spans, causing progressive
    wave distortion down the image. After w*h pixels, the remaining
    compressed data is a mask/alpha channel (discarded).
    """
    out = bytearray()
    i = 0
    while i < len(data) and len(out) < max_pixels:
        flag = data[i]
        i += 1
        if flag < 128:
            length = flag + 1
            if i + length > len(data):
                break
            out.extend(data[i : i + length])
            i += length
        elif flag > 128:
            length = 257 - flag
            if i >= len(data):
                break
            out.extend([data[i]] * length)
            i += 1
        else:
            break
    return bytes(out[:max_pixels])


def get_palette(rf_path):
    with open(rf_path, "rb") as f:
        header = f.read(256)
        if len(header) < 256:
            return None
        data_offset, map_offset, data_length, map_length = struct.unpack_from(
            ">IIII", header, 0
        )
        if map_offset == 0:
            return None
        f.seek(map_offset)
        res_map = f.read(map_length)
        if len(res_map) < 28:
            return None
        type_list_offset, name_list_offset = struct.unpack_from(">HH", res_map, 24)
        num_types = struct.unpack_from(">H", res_map, type_list_offset)[0] + 1
        type_start = type_list_offset + 2
        for i in range(num_types):
            t_code, num_res_minus_1, ref_list_offset = struct.unpack_from(
                ">4sHH", res_map, type_start + i * 8
            )
            if t_code == b"clut":
                ref_start = type_list_offset + ref_list_offset
                for r in range(num_res_minus_1 + 1):
                    res_id, name_offset, attrs, dhi, dlo = struct.unpack_from(
                        ">hHBBH", res_map, ref_start + r * 12
                    )
                    if res_id == 999:
                        res_data_offset = (dhi << 16) | dlo
                        f.seek(data_offset + res_data_offset)
                        res_len = struct.unpack(">I", f.read(4))[0]
                        clut_data = f.read(res_len)

                        seed, flags, count_minus_1 = struct.unpack(
                            ">IHH", clut_data[:8]
                        )
                        palette = []
                        for c in range(count_minus_1 + 1):
                            idx, red, green, blue = struct.unpack(
                                ">HHHH", clut_data[8 + c * 8 : 16 + c * 8]
                            )
                            palette.extend((red >> 8, green >> 8, blue >> 8))
                        return palette
    return None


def sanitize_filename(name):
    name = "".join([c if c.isalnum() or c in " _-()[]" else "_" for c in name])
    return name.strip() or "unnamed"


def process_file(rf_path, out_dir, master_palette):
    """Extract all resources from a single .RF file.

    Uses master_palette (from MAIN.RF clut ID 999) for all Im08 images,
    ensuring consistent color across all resource files. Many .RF files
    (e.g. SCENES*.RF, SOUND*.RF) have no palette at all and rely on the
    master palette from MAIN.RF.
    """
    print(f"Processing {os.path.basename(rf_path)}...")
    base_name = os.path.basename(rf_path).replace(".RF", "")
    file_out_dir = os.path.join(out_dir, base_name)
    os.makedirs(file_out_dir, exist_ok=True)

    for sub in ("images", "sounds", "text", "pict"):
        os.makedirs(os.path.join(file_out_dir, sub), exist_ok=True)

    # Always use the master palette from MAIN.RF for all images.
    # Per-file palettes (clut/pltt) were found to be either identical
    # to the master or incorrectly parsed (pltt has a different format).
    # SCENES*.RF and SOUND*.RF have NO palette at all.
    palette = master_palette

    with open(rf_path, "rb") as f:
        header = f.read(256)
        if len(header) < 256:
            return
        data_offset, map_offset, data_length, map_length = struct.unpack_from(
            ">IIII", header, 0
        )
        if map_offset == 0:
            return
        f.seek(map_offset)
        res_map = f.read(map_length)
        if len(res_map) < 28:
            return
        type_list_offset, name_list_offset = struct.unpack_from(">HH", res_map, 24)
        num_types = struct.unpack_from(">H", res_map, type_list_offset)[0] + 1
        type_start = type_list_offset + 2

        for i in range(num_types):
            t_code, num_res_minus_1, ref_list_offset = struct.unpack_from(
                ">4sHH", res_map, type_start + i * 8
            )
            t_name = t_code.decode("ascii", "ignore")
            ref_start = type_list_offset + ref_list_offset

            for r in range(num_res_minus_1 + 1):
                res_id, name_off, attrs, dhi, dlo = struct.unpack_from(
                    ">hHBBH", res_map, ref_start + r * 12
                )

                # Get name
                res_name = f"{res_id}"
                if name_off != 0xFFFF:
                    off = name_list_offset + name_off
                    length = res_map[off]
                    try:
                        res_name = res_map[off + 1 : off + 1 + length].decode(
                            "mac_roman"
                        )
                    except:
                        pass

                s_name = sanitize_filename(res_name)
                res_data_offset = (dhi << 16) | dlo
                f.seek(data_offset + res_data_offset)
                try:
                    res_len = struct.unpack(">I", f.read(4))[0]
                    data = f.read(res_len)
                except:
                    continue

                if t_name == "Im08":
                    # Im08 resource format (44-byte header):
                    #   [0x00] int16 BE  anchor_y  (Y-offset for screen positioning)
                    #   [0x02] int16 BE  anchor_x  (X-offset for screen positioning)
                    #   [0x04] int16 BE  height    (number of pixel rows)
                    #   [0x06] int16 BE  width     (pixels per row)
                    #   [0x08] uint32    constant 0x00000101 (version/depth?)
                    #   [0x0C] uint32 LE c1_offset (usually 44)
                    #   [0x10] uint32 LE unknown
                    #   [0x14] uint16 LE 0
                    #   [0x16] uint16 LE height (repeated)
                    #   [0x18] uint16 LE width (repeated)
                    #   [0x1A] uint16 LE unknown
                    #   [0x1C] uint32 LE c1_offset (repeated)
                    #   [0x20] uint32 LE c1_size (compressed pixel data)
                    #   [0x24] uint32 LE c2_offset (mask/region data offset)
                    #   [0x28] uint32 LE c2_size (mask/region data size)
                    #
                    # CRITICAL: bytes 0-7 are NOT a Mac Rect (top,left,bottom,right).
                    # They are (anchor_y, anchor_x, height, width) — the image
                    # dimensions are stored directly, not as a bounding rectangle.
                    #
                    # Pixel data is PackBits compressed with rows padded to 4-byte
                    # boundaries: rowBytes = (width + 3) & ~3. Each decompressed
                    # row has rowBytes bytes; only the first 'width' are pixels.
                    if len(data) < 44:
                        continue
                    anchor_y, anchor_x, height, width = struct.unpack(">hhhh", data[:8])
                    if width <= 0 or height <= 0:
                        continue

                    c1_offset = struct.unpack("<I", data[12:16])[0]
                    c1_size = struct.unpack("<I", data[32:36])[0]
                    pix_data = data[c1_offset : c1_offset + c1_size]

                    # Rows are padded to 4-byte boundaries (standard Mac QuickDraw)
                    row_bytes = (width + 3) & ~3

                    try:
                        # Decompress full padded buffer
                        raw_pixels = decompress_packbits(pix_data, height * row_bytes)
                        # Strip padding from each row — only keep 'width' bytes
                        clean_pixels = bytearray()
                        for y in range(height):
                            start = y * row_bytes
                            clean_pixels.extend(raw_pixels[start : start + width])
                        img = Image.frombytes("P", (width, height), bytes(clean_pixels))
                        img.putpalette(palette)
                        out_path = os.path.join(
                            file_out_dir, "images", f"{s_name}_{res_id}.png"
                        )
                        img.save(out_path)
                    except Exception as e:
                        print(f"Failed to process Im08 {res_id}: {e}")

                elif t_name == "snd ":
                    if len(data) < 20:
                        continue
                    fmt = struct.unpack(">H", data[:2])[0]
                    if fmt != 1:
                        continue
                    num_mods = struct.unpack(">H", data[2:4])[0]
                    offset = 4 + num_mods * 6
                    if offset + 2 > len(data):
                        continue
                    num_cmds = struct.unpack(">H", data[offset : offset + 2])[0]
                    offset += 2

                    for _ in range(num_cmds):
                        if offset + 8 > len(data):
                            break
                        cmd, p1, p2 = struct.unpack(">HHI", data[offset : offset + 8])
                        offset += 8
                        if cmd & 0x8000:
                            header_off = p2
                            if header_off + 26 > len(data):
                                continue
                            try:
                                p, numChan, rate, ls, le, enc, bf = struct.unpack(
                                    ">IIIIIBB", data[header_off : header_off + 22]
                                )
                                r_rate = rate >> 16
                                if enc in (254, 255):
                                    frames = struct.unpack(
                                        ">I", data[header_off + 22 : header_off + 26]
                                    )[0]
                                    sampleSize = struct.unpack(
                                        ">H", data[header_off + 48 : header_off + 50]
                                    )[0]
                                    if sampleSize == 0:
                                        sampleSize = 8
                                    data_start = header_off + 64
                                else:
                                    frames = struct.unpack(
                                        ">I", data[header_off + 4 : header_off + 8]
                                    )[0]
                                    numChan = 1
                                    sampleSize = 8
                                    data_start = header_off + 22

                                size = frames * numChan * (sampleSize // 8)
                                audio_data = data[data_start : data_start + size]

                                if sampleSize == 16:
                                    a = array.array("h", audio_data)
                                    a.byteswap()
                                    audio_data = a.tobytes()

                                out_path = os.path.join(
                                    file_out_dir, "sounds", f"{s_name}_{res_id}.wav"
                                )
                                with wave.open(out_path, "wb") as wav:
                                    wav.setnchannels(numChan)
                                    wav.setsampwidth(sampleSize // 8)
                                    wav.setframerate(r_rate)
                                    wav.writeframes(audio_data)
                            except Exception as e:
                                print(f"Failed to process snd {res_id}: {e}")
                            break

                elif t_name == "TEXT":
                    out_path = os.path.join(
                        file_out_dir, "text", f"{s_name}_{res_id}.txt"
                    )
                    with open(out_path, "w", encoding="mac_roman") as f_out:
                        f_out.write(data.decode("mac_roman", errors="replace"))

                elif t_name == "STR#":
                    if len(data) >= 2:
                        num_strings = struct.unpack(">H", data[:2])[0]
                        out_path = os.path.join(
                            file_out_dir, "text", f"{s_name}_{res_id}.txt"
                        )
                        with open(out_path, "w", encoding="mac_roman") as f_out:
                            off = 2
                            for _ in range(num_strings):
                                if off >= len(data):
                                    break
                                slen = data[off]
                                sdata = data[off + 1 : off + 1 + slen].decode(
                                    "mac_roman", errors="replace"
                                )
                                f_out.write(sdata + "\n")
                                off += 1 + slen

                elif t_name == "STR ":
                    if len(data) >= 1:
                        slen = data[0]
                        sdata = data[1 : 1 + slen].decode("mac_roman", errors="replace")
                        out_path = os.path.join(
                            file_out_dir, "text", f"{s_name}_{res_id}.txt"
                        )
                        with open(out_path, "w", encoding="mac_roman") as f_out:
                            f_out.write(sdata)

                elif t_name == "PICT":
                    out_path = os.path.join(
                        file_out_dir, "pict", f"{s_name}_{res_id}.pct"
                    )
                    with open(out_path, "wb") as f_out:
                        f_out.write(data)
                    # Try to convert with Pillow if possible
                    try:
                        img = Image.open(out_path)
                        img.save(
                            os.path.join(file_out_dir, "pict", f"{s_name}_{res_id}.png")
                        )
                    except:
                        pass


if __name__ == "__main__":
    in_dir = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/iso_extract/"
    out_dir = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/extracted/"

    # Load master palette from MAIN.RF — this is the authoritative 256-color
    # palette used by ALL Im08 images across every .RF file.
    master_palette = get_palette(os.path.join(in_dir, "MAIN.RF"))
    if not master_palette:
        print(
            "WARNING: Could not load master palette from MAIN.RF, using grayscale fallback"
        )
        master_palette = []
        for i in range(256):
            master_palette.extend((i, i, i))

    rf_files = sorted(glob.glob(os.path.join(in_dir, "*.RF")))
    for rf in rf_files:
        process_file(rf, out_dir, master_palette)
    print("Done!")
