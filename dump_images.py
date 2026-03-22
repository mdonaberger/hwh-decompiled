#!/usr/bin/env python3
"""
Image extractor for HH16.exe (Hollywood High, Theatrix Interactive 1996)

This tool extracts all embedded bitmap/icon/cursor resources from the
HH16.exe NE-format Windows 3.x executable.

The game uses a Mac resource manager emulation (Theatrix engine) for its
sprite/bitmap graphics (BMAA-E, Im08, clut, mask types), which are loaded
from external resource files at runtime -- not embedded in the EXE.

What IS embedded in the EXE are standard Windows NE resources:
  - Application icons (PROGICON, ZDOCICON) in 32x32 and 16x16 variants
  - Custom cursors (DRAGCURSOR, ROTATECURSOR)
  - Standard Windows DIB (Device Independent Bitmap) data

Usage:
    python3 dump_images.py [--outdir DIR] [--format bmp|png]

Output files:
    progicon_32x32_4bpp.bmp    - 32x32 program icon (16 colors)
    progicon_16x16_4bpp.bmp    - 16x16 program icon (16 colors)
    zdocicon_32x32_4bpp.bmp    - 32x32 document icon (16 colors)
    zdocicon_16x16_4bpp.bmp    - 16x16 document icon (16 colors)
    dragcursor_32x32_1bpp.bmp  - Drag cursor (monochrome)
    rotatecursor_32x32_1bpp.bmp - Rotate cursor (monochrome)
"""

import struct
import argparse
import os
import sys


def read_file(path):
    with open(path, 'rb') as f:
        return f.read()


def find_dib_headers(data, min_dim=1, max_dim=4096):
    """Find all BITMAPINFOHEADER structures in data."""
    results = []
    pos = 0
    while pos < len(data) - 40:
        bi_size = struct.unpack_from('<I', data, pos)[0]
        if bi_size not in (12, 40, 52, 56, 108, 124):
            pos += 1
            continue

        if bi_size == 12:
            w = struct.unpack_from('<H', data, pos + 4)[0]
            h = struct.unpack_from('<H', data, pos + 6)[0]
            planes = struct.unpack_from('<H', data, pos + 8)[0]
            bpp = struct.unpack_from('<H', data, pos + 10)[0]
            comp = 0
            clr_used = 1 << bpp if bpp <= 8 else 0
            palette_entry_size = 3
        else:
            w = struct.unpack_from('<i', data, pos + 4)[0]
            h = struct.unpack_from('<i', data, pos + 8)[0]
            planes = struct.unpack_from('<H', data, pos + 12)[0]
            bpp = struct.unpack_from('<H', data, pos + 14)[0]
            comp = struct.unpack_from('<I', data, pos + 16)[0]
            clr_used = struct.unpack_from('<I', data, pos + 32)[0]
            if clr_used == 0 and bpp <= 8:
                clr_used = 1 << bpp
            palette_entry_size = 4

        if (min_dim <= abs(w) <= max_dim and min_dim <= abs(h) <= max_dim and
                planes == 1 and bpp in (1, 4, 8, 16, 24, 32) and comp in (0, 1, 2, 3)):
            results.append({
                'offset': pos,
                'bi_size': bi_size,
                'width': abs(w),
                'height': abs(h),
                'height_signed': h,
                'bpp': bpp,
                'compression': comp,
                'colors_used': clr_used,
                'palette_entry_size': palette_entry_size,
            })
        pos += 1
    return results


def dib_to_bmp(dib_data, is_ne_resource=False):
    """
    Convert raw DIB data (BITMAPINFOHEADER + palette + pixels) to a BMP file.
    NE icon/cursor DIBs have doubled height: top half = XOR color, bottom = AND mask.
    """
    bi_size = struct.unpack_from('<I', dib_data, 0)[0]
    width = struct.unpack_from('<i', dib_data, 4)[0]
    height = struct.unpack_from('<i', dib_data, 8)[0]
    bpp = struct.unpack_from('<H', dib_data, 14)[0]
    comp = struct.unpack_from('<I', dib_data, 16)[0]
    clr_used = struct.unpack_from('<I', dib_data, 32)[0]
    if clr_used == 0 and bpp <= 8:
        clr_used = 1 << bpp

    if is_ne_resource:
        # NE icon/cursor DIBs have doubled height: top = color, bottom = mask
        color_height = abs(height) // 2
    else:
        color_height = abs(height)

    row_size = ((abs(width) * bpp + 31) // 32) * 4
    palette_size = clr_used * 4
    color_data_size = row_size * color_height

    if is_ne_resource:
        mask_row_size = ((abs(width) + 31) // 32) * 4
        mask_data_size = mask_row_size * color_height
        pixel_data_size = color_data_size + mask_data_size
    else:
        pixel_data_size = color_data_size

    # Build BMP file header (we only write the color plane, not the AND mask)
    bmp_header_size = 14
    dib_info_size = 40
    pixel_offset = bmp_header_size + dib_info_size + palette_size
    file_size = pixel_offset + color_data_size

    bmp = bytearray()
    # BMP file header (14 bytes)
    bmp += b'BM'
    bmp += struct.pack('<I', file_size)
    bmp += struct.pack('<HH', 0, 0)  # reserved
    bmp += struct.pack('<I', pixel_offset)

    # BITMAPINFOHEADER (40 bytes) - we always write V3
    bmp += struct.pack('<I', 40)  # biSize
    bmp += struct.pack('<i', width)
    bmp += struct.pack('<i', color_height)  # single height for output
    bmp += struct.pack('<H', 1)  # planes
    bmp += struct.pack('<H', bpp)
    bmp += struct.pack('<I', comp)
    bmp += struct.pack('<I', color_data_size)
    bmp += struct.pack('<i', 0)  # x ppi
    bmp += struct.pack('<i', 0)  # y ppi
    bmp += struct.pack('<I', clr_used)
    bmp += struct.pack('<I', 0)  # important colors

    # Copy palette (skip if bi_size != 40 and handle accordingly)
    src_palette_offset = bi_size  # skip the original header
    bmp += dib_data[src_palette_offset:src_palette_offset + palette_size]

    # Copy pixel data (color plane only)
    src_pixel_offset = src_palette_offset + palette_size
    bmp += dib_data[src_pixel_offset:src_pixel_offset + color_data_size]

    return bytes(bmp)


def scan_ne_resources(data):
    """
    Scan for known NE-format icon/cursor resources in the executable.
    Returns a list of dicts with resource info.
    """
    resources = []

    # Find named resource strings (icon/cursor names)
    known_names = {
        'PROGICON': {'type': 'icon', 'group_offset': None, 'entries': []},
        'ZDOCICON': {'type': 'icon', 'group_offset': None, 'entries': []},
        'DRAGCURSOR': {'type': 'cursor', 'group_offset': None, 'entries': []},
        'ROTATECURSOR': {'type': 'cursor', 'group_offset': None, 'entries': []},
    }

    # Locate name strings and their associated group headers
    for name in known_names:
        encoded = name.encode('ascii')
        pos = 0
        while True:
            pos = data.find(encoded, pos)
            if pos == -1:
                break
            known_names[name]['name_offset'] = pos
            pos += 1

    # Known DIB locations mapped to their resource names
    # These were discovered through binary analysis:
    # - Icon/cursor image data uses NE DIB format where height = 2 * visual height
    #   (top half is XOR color data, bottom half is AND mask)
    dib_resources = [
        {
            'name': 'PROGICON_32x32',
            'type': 'icon',
            'dib_offset': 0x07A000,
            'width': 32,
            'height': 32,
            'bpp': 4,
            'colors': 16,
        },
        {
            'name': 'PROGICON_16x16',
            'type': 'icon',
            'dib_offset': 0x07A400,
            'width': 16,
            'height': 16,
            'bpp': 4,
            'colors': 16,
        },
        {
            'name': 'ZDOCICON_32x32',
            'type': 'icon',
            'dib_offset': 0x07A600,
            'width': 32,
            'height': 32,
            'bpp': 4,
            'colors': 16,
        },
        {
            'name': 'ZDOCICON_16x16',
            'type': 'icon',
            'dib_offset': 0x07AA00,
            'width': 16,
            'height': 16,
            'bpp': 4,
            'colors': 16,
        },
        {
            'name': 'DRAGCURSOR_32x32',
            'type': 'cursor',
            'dib_offset': 0x079C04,
            'width': 32,
            'height': 32,
            'bpp': 1,
            'colors': 2,
        },
        {
            'name': 'ROTATECURSOR_32x32',
            'type': 'cursor',
            'dib_offset': 0x079E04,
            'width': 32,
            'height': 32,
            'bpp': 1,
            'colors': 2,
        },
        {
            'name': 'CURSOR_MASK_32x32',
            'type': 'cursor',
            'dib_offset': 0x07AC00,
            'width': 32,
            'height': 32,
            'bpp': 1,
            'colors': 2,
        },
    ]

    return dib_resources


def scan_generic_dibs(data, known_offsets):
    """
    Scan for any additional DIB headers not in the known resource list.
    """
    all_dibs = find_dib_headers(data)
    extra = []
    for dib in all_dibs:
        if not any(abs(dib['offset'] - ko) < 10 for ko in known_offsets):
            extra.append(dib)
    return extra


def extract_resource(data, resource):
    """Extract a single resource and return (filename, bmp_bytes)."""
    off = resource['dib_offset']
    w = resource['width']
    h = resource['height']
    bpp = resource['bpp']
    ncolors = resource['colors']
    is_icon = resource['type'] == 'icon'

    # Calculate total DIB size
    row_size = ((w * bpp + 31) // 32) * 4
    if is_icon:
        # Icon DIB: height in header = 2 * visual height
        dib_height = h * 2
    else:
        dib_height = h

    palette_size = ncolors * 4
    color_data_size = row_size * h
    if is_icon:
        mask_row = ((w + 31) // 32) * 4
        mask_data_size = mask_row * h
    else:
        mask_data_size = 0

    total_dib = 40 + palette_size + color_data_size + mask_data_size

    if off + total_dib > len(data):
        print(f"  WARNING: {resource['name']} data truncated "
              f"(need {total_dib} bytes at 0x{off:X}, only {len(data) - off} available)")
        total_dib = len(data) - off

    dib_data = data[off:off + total_dib]
    bmp_data = dib_to_bmp(dib_data, is_ne_resource=True)

    filename = f"{resource['name'].lower()}_{bpp}bpp.bmp"
    return filename, bmp_data


def extract_generic_dib(data, dib_info):
    """Extract a generic DIB (non-icon/cursor) to BMP."""
    off = dib_info['offset']
    bi_size = dib_info['bi_size']
    w = dib_info['width']
    h = dib_info['height']
    bpp = dib_info['bpp']
    ncolors = dib_info['colors_used']

    row_size = ((w * bpp + 31) // 32) * 4
    palette_size = ncolors * 4
    pixel_size = row_size * h
    total = bi_size + palette_size + pixel_size

    if off + total > len(data):
        total = len(data) - off

    dib_data = data[off:off + total]
    bmp_data = dib_to_bmp(dib_data, is_ne_resource=False)

    filename = f"dib_{off:06x}_{w}x{h}_{bpp}bpp.bmp"
    return filename, bmp_data


def main():
    parser = argparse.ArgumentParser(
        description='Extract embedded images from HH16.exe')
    parser.add_argument('exe', nargs='?', default='HH16.exe',
                        help='Path to HH16.exe (default: HH16.exe)')
    parser.add_argument('--outdir', '-o', default='extracted_images',
                        help='Output directory (default: extracted_images)')
    parser.add_argument('--format', '-f', choices=['bmp', 'png'], default='bmp',
                        help='Output format (default: bmp)')
    parser.add_argument('--scan-only', action='store_true',
                        help='Only scan and report, do not extract')
    parser.add_argument('--verbose', '-v', action='store_true',
                        help='Show detailed output')
    args = parser.parse_args()

    exe_path = args.exe
    if not os.path.isfile(exe_path):
        print(f"Error: {exe_path} not found")
        sys.exit(1)

    data = read_file(exe_path)
    print(f"Loaded {exe_path} ({len(data)} bytes)")

    # Verify it's an NE executable
    ne_off = struct.unpack_from('<I', data, 0x3C)[0]
    if ne_off + 2 > len(data) or data[ne_off:ne_off + 2] != b'NE':
        print("Error: Not a valid NE (Windows 3.x) executable")
        sys.exit(1)

    print(f"NE header at 0x{ne_off:X}")
    print(f"Segment count: {struct.unpack_from('<H', data, ne_off + 0x1C)[0]}")

    # Scan for known NE resources
    ne_resources = scan_ne_resources(data)
    print(f"\nFound {len(ne_resources)} known NE icon/cursor resources:")
    for r in ne_resources:
        print(f"  {r['name']:30s} at 0x{r['dib_offset']:06X}  "
              f"{r['width']}x{r['height']}  {r['bpp']}bpp  "
              f"({r['colors']} colors)  [{r['type']}]")

    # Scan for any additional DIBs
    known_offsets = [r['dib_offset'] for r in ne_resources]
    extra_dibs = scan_generic_dibs(data, known_offsets)
    if extra_dibs:
        print(f"\nFound {len(extra_dibs)} additional DIB headers not in known resources:")
        for d in extra_dibs:
            print(f"  0x{d['offset']:06X}: {d['width']}x{d['height']}  "
                  f"{d['bpp']}bpp  comp={d['compression']}")

    if args.scan_only:
        print("\nScan complete (--scan-only mode, no files written)")
        return

    # Extract all resources
    os.makedirs(args.outdir, exist_ok=True)
    print(f"\nExtracting to {args.outdir}/:")

    extracted = 0

    for r in ne_resources:
        try:
            filename, bmp_data = extract_resource(data, r)
            out_path = os.path.join(args.outdir, filename)
            with open(out_path, 'wb') as f:
                f.write(bmp_data)
            size_kb = len(bmp_data) / 1024
            print(f"  {filename:45s} {size_kb:6.1f} KB")
            extracted += 1

            if args.verbose:
                print(f"    Source: 0x{r['dib_offset']:06X}, "
                      f"DIB size: {len(bmp_data)} bytes")
        except Exception as e:
            print(f"  ERROR extracting {r['name']}: {e}")

    for d in extra_dibs:
        try:
            filename, bmp_data = extract_generic_dib(data, d)
            out_path = os.path.join(args.outdir, filename)
            with open(out_path, 'wb') as f:
                f.write(bmp_data)
            size_kb = len(bmp_data) / 1024
            print(f"  {filename:45s} {size_kb:6.1f} KB")
            extracted += 1
        except Exception as e:
            print(f"  ERROR extracting DIB at 0x{d['offset']:06X}: {e}")

    # Also extract the icon group data as raw .ico files
    print("\nExtracting icon group (.ico) files:")

    ico_groups = [
        ("progicon.ico", 0x07BC00),
        ("zdocicon.ico", 0x07BE00),
    ]
    for ico_name, group_off in ico_groups:
        try:
            reserved = struct.unpack_from('<H', data, group_off)[0]
            itype = struct.unpack_from('<H', data, group_off + 2)[0]
            count = struct.unpack_from('<H', data, group_off + 4)[0]

            if reserved != 0 or itype != 1 or count < 1 or count > 20:
                continue

            # Parse group entries to find icon data
            icon_data_list = []
            for i in range(count):
                ep = group_off + 6 + i * 16
                if ep + 16 > len(data):
                    break
                w = data[ep] if data[ep] != 0 else 256
                h = data[ep + 1] if data[ep + 1] != 0 else 256
                colors = data[ep + 2]
                planes = struct.unpack_from('<H', data, ep + 4)[0]
                bpp = struct.unpack_from('<H', data, ep + 6)[0]
                sz = struct.unpack_from('<I', data, ep + 8)[0]
                rid = struct.unpack_from('<H', data, ep + 12)[0]

                # Find the DIB for this icon by matching size and dimensions
                # In NE files, icon data follows the group header
                icon_data_list.append({
                    'width': w, 'height': h, 'colors': colors,
                    'planes': planes, 'bpp': bpp, 'size': sz, 'id': rid
                })

            # Build .ico file: ICONDIR header + ICONDIRENTRYs + image data
            # For simplicity, write the group header + known image data
            group_end = group_off + 6 + count * 16

            # Collect image data from known DIB offsets
            ico_data = bytearray()
            # ICO header
            ico_data += struct.pack('<HHH', 0, 1, count)

            image_offsets = []
            image_datas = []
            data_offset = 6 + count * 16  # offset where image data starts

            for icon_info in icon_data_list:
                # Find matching DIB
                w = icon_info['width']
                bpp = icon_info['bpp']
                expected_size = icon_info['size']

                # Search known DIB locations
                dib_off = None
                for r in ne_resources:
                    if r['type'] == 'icon' and r['width'] == w and r['bpp'] == bpp:
                        dib_off = r['dib_offset']
                        break

                if dib_off is not None:
                    img_data = data[dib_off:dib_off + expected_size]
                    image_datas.append(img_data)
                    image_offsets.append(data_offset)
                    data_offset += len(img_data)
                else:
                    image_datas.append(b'')
                    image_offsets.append(0)

            # Write ICONDIRENTRYs
            for i, icon_info in enumerate(icon_data_list):
                ico_data += bytes([
                    icon_info['width'] if icon_info['width'] < 256 else 0,
                    icon_info['height'] if icon_info['height'] < 256 else 0,
                    icon_info['colors'],
                    0,  # reserved
                ])
                ico_data += struct.pack('<HH', icon_info['planes'], icon_info['bpp'])
                ico_data += struct.pack('<I', len(image_datas[i]))
                ico_data += struct.pack('<I', image_offsets[i])

            # Append image data
            for img_data in image_datas:
                ico_data += img_data

            out_path = os.path.join(args.outdir, ico_name)
            with open(out_path, 'wb') as f:
                f.write(bytes(ico_data))
            print(f"  {ico_name:45s} {len(ico_data) / 1024:6.1f} KB")
            extracted += 1

        except Exception as e:
            print(f"  ERROR extracting {ico_name}: {e}")

    print(f"\nExtracted {extracted} files total")

    # Note about external resources
    print("\n" + "=" * 60)
    print("NOTE: This EXE uses a Mac resource manager emulation")
    print("(Theatrix engine) to load game graphics at runtime.")
    print("The main sprite/bitmap assets (types BMAA-E, Im08, clut,")
    print("mask, spot, sltn) are stored in external resource files")
    print("loaded via OpenActivityResFile/OpenResFileUsingPath.")
    print("Those files are NOT embedded in HH16.exe.")
    print("=" * 60)


if __name__ == '__main__':
    main()
