#!/usr/bin/env python3
"""
NE (New Executable) Resource Extractor for Windows 3.x applications
Extracts embedded resources (bitmaps, icons, cursors, etc.) from NE format executables
"""

import struct
import os
import sys
from pathlib import Path
from typing import List, Tuple, Optional

# NE Resource Type IDs
NE_RESOURCE_TYPES = {
    0x0001: "CURSOR",      # Cursor resource
    0x0002: "BITMAP",      # Bitmap resource
    0x0003: "ICON",        # Icon resource
    0x0004: "MENU",        # Menu resource
    0x0005: "DIALOG",      # Dialog box
    0x0006: "STRING",      # String-table entry
    0x0007: "FONTDIR",     # Font directory
    0x0008: "FONT",        # Font
    0x0009: "ACCELERATOR", # Accelerator table
    0x000a: "RCDATA",      # Raw data
    0x000b: "MESSAGETABLE",# Message table
    0x000c: "GROUP_CURSOR",# Cursor group
    0x000d: "GROUP_ICON",  # Icon group
    0x000e: "NAMETABLE",   # Named resource
    0x000f: "VERSION",
    0x0010: "DLGINCLUDE",
    0x0011: "FINDREPLACE",
    0x0012: "VXD",
    0x0013: "ANICURSOR",   # Animated cursor
    0x0014: "ANIICON",     # Animated icon
    0x0015: "HTML",        # HTML resource
}

class NEParser:
    """Parser for New Executable (NE) format files"""

    def __init__(self, filename: str):
        self.filename = filename
        with open(filename, 'rb') as f:
            self.data = f.read()
        self.ne_offset = self._find_ne_header()
        self.resources = []

    def _find_ne_header(self) -> int:
        """Find the NE header offset (typically at 0x3c in MZ stub)"""
        # NE offset is stored at offset 0x3c in the MZ header
        if len(self.data) < 0x40:
            raise ValueError("File too small to be a valid NE executable")

        # Read NE offset from MZ header
        ne_offset = struct.unpack('<H', self.data[0x3c:0x3e])[0]

        # Verify NE signature
        if ne_offset + 2 > len(self.data):
            raise ValueError("NE offset out of bounds")

        signature = self.data[ne_offset:ne_offset+2]
        if signature != b'NE':
            raise ValueError(f"Invalid NE signature: {signature}")

        print(f"Found NE header at offset 0x{ne_offset:x}")
        return ne_offset

    def parse_ne_header(self) -> dict:
        """Parse the NE header structure"""
        offset = self.ne_offset

        # Parse NE header (64 bytes)
        header = struct.unpack('<HHHHHHHHHHHHHHHH',
            self.data[offset:offset+32])

        # Get important offsets
        res_table_offset = self.ne_offset + header[4]  # Resource table offset
        res_table_size = header[12]  # Resource table size in bytes

        print(f"NE Header at 0x{offset:x}")
        print(f"Resource table offset: 0x{res_table_offset:x}, size: {res_table_size} bytes")

        return {
            'offset': offset,
            'res_table_offset': res_table_offset,
            'res_table_size': res_table_size,
        }

    def parse_resources(self) -> List[dict]:
        """Parse all resources from the resource table"""
        header = self.parse_ne_header()
        res_offset = header['res_table_offset']

        if res_offset + 2 > len(self.data):
            print("No resource table found")
            return []

        # First 2 bytes is the alignment shift count
        align_shift = struct.unpack('<H', self.data[res_offset:res_offset+2])[0]
        res_offset += 2

        print(f"Resource alignment shift: {align_shift}")

        resources = []
        offset = res_offset

        # Parse resource type entries
        while True:
            if offset + 12 > len(self.data):
                break

            # Resource type ID (2 bytes, 0xFFFF end marker)
            type_id = struct.unpack('<H', self.data[offset:offset+2])[0]

            if type_id == 0xFFFF:  # End marker
                break

            # Number of resources of this type (2 bytes)
            count = struct.unpack('<H', self.data[offset+4:offset+6])[0]

            # Parse resources of this type
            for i in range(count):
                if offset + i*12 + 12 > len(self.data):
                    break

                # Each resource entry is 12 bytes
                res_data = struct.unpack('<HHHHI',
                    self.data[offset + i*12:offset + i*12 + 12])

                resource = {
                    'type_id': type_id,
                    'type_name': NE_RESOURCE_TYPES.get(type_id, f"TYPE_{type_id:04x}"),
                    'id': res_data[0],        # Resource identifier
                    'flags': res_data[1],     # Resource flags
                    'handle': res_data[2],    # Resource handle
                    'usage': res_data[3],     # Resource usage count
                    'offset': res_data[4],    # Offset in file (shifted by align_shift)
                }

                # Calculate actual file offset
                actual_offset = resource['offset'] << align_shift
                resource['file_offset'] = actual_offset

                resources.append(resource)

            offset += (count * 12) + 8  # Skip to next type

        self.resources = resources
        return resources

    def extract_resource(self, resource: dict, output_path: str) -> bool:
        """Extract a single resource to a file"""
        try:
            # Find resource size (look for next resource or end of file)
            start_offset = resource['file_offset']

            # Try to find resource size
            size = self._find_resource_size(start_offset, resource)

            if size <= 0:
                print(f"Warning: Could not determine size for resource at 0x{start_offset:x}")
                return False

            # Extract the resource data
            resource_data = self.data[start_offset:start_offset + size]

            # Write to output file
            os.makedirs(os.path.dirname(output_path), exist_ok=True)
            with open(output_path, 'wb') as f:
                f.write(resource_data)

            print(f"Extracted: {output_path} ({size} bytes)")
            return True

        except Exception as e:
            print(f"Error extracting resource: {e}")
            return False

    def _find_resource_size(self, offset: int, resource: dict) -> int:
        """Determine resource size by looking for patterns or next resource"""
        # For bitmap resources, look for BMP header
        if resource['type_id'] == 0x0002:  # BITMAP
            # Check for DIB header starting at offset
            if offset + 14 <= len(self.data):
                # Try to read BITMAPINFOHEADER size
                dib_size = struct.unpack('<I', self.data[offset+14:offset+18])[0]
                if dib_size > 0 and dib_size < 0x10000:
                    # Estimate bitmap size based on header info
                    return dib_size + 14 + 1000  # Rough estimate

        # For icons and cursors, they have specific headers
        if resource['type_id'] in [0x0001, 0x0003, 0x000c, 0x000d]:
            return self._find_icon_cursor_size(offset)

        # Default: search for next resource or reasonable max size
        return self._find_size_by_next_resource(offset)

    def _find_icon_cursor_size(self, offset: int) -> int:
        """Find size of icon or cursor resource"""
        # Icon/cursor directory structure
        if offset + 6 > len(self.data):
            return 0

        # Read count
        count = struct.unpack('<H', self.data[offset+4:offset+6])[0]

        # Each entry is 16 bytes, calculate expected size
        expected_size = 6 + (count * 16)

        if offset + expected_size + 8 <= len(self.data):
            # Check for data following
            return expected_size + 512  # Add approximate image data size

        return expected_size

    def _find_size_by_next_resource(self, offset: int) -> int:
        """Find resource size by looking for next resource or patterns"""
        # Look for next resource offset
        other_offsets = [r['file_offset'] for r in self.resources if r['file_offset'] > offset]

        if other_offsets:
            next_offset = min(other_offsets)
            max_size = next_offset - offset
        else:
            # Use end of file
            max_size = len(self.data) - offset

        # Limit to reasonable size
        return min(max_size, 65536)  # 64KB max for now

    def extract_all_resources(self, output_dir: str):
        """Extract all resources to organized subdirectories"""
        if not self.resources:
            self.parse_resources()

        # Create output directories
        base_dir = Path(output_dir)
        for type_name in set(r['type_name'] for r in self.resources):
            (base_dir / type_name.lower()).mkdir(parents=True, exist_ok=True)

        # Group and extract resources
        stats = {}
        for i, resource in enumerate(self.resources):
            type_dir = resource['type_name'].lower()

            # Create filename
            if resource['type_name'] in ['BITMAP', 'ICON', 'CURSOR']:
                ext = '.bmp' if resource['type_name'] == 'BITMAP' else '.ico'
                ext = '.cur' if resource['type_name'] == 'CURSOR' else ext
            else:
                ext = '.bin'

            filename = f"{resource['type_name']}_{resource['id']:04d}{ext}"
            output_path = base_dir / type_dir / filename

            if self.extract_resource(resource, str(output_path)):
                stats[resource['type_name']] = stats.get(resource['type_name'], 0) + 1

        # Print statistics
        print("\nExtraction Summary:")
        for type_name, count in sorted(stats.items()):
            print(f"  {type_name}: {count} resources")

        return stats


def main():
    if len(sys.argv) < 2:
        print("Usage: python3 extract_ne_resources.py <executable> [output_dir]")
        print("Example: python3 extract_ne_resources.py HH16.exe resources/")
        sys.exit(1)

    exe_file = sys.argv[1]
    output_dir = sys.argv[2] if len(sys.argv) > 2 else "extracted_resources"

    if not os.path.exists(exe_file):
        print(f"Error: File not found: {exe_file}")
        sys.exit(1)

    try:
        print(f"Parsing NE executable: {exe_file}")
        parser = NEParser(exe_file)
        resources = parser.parse_resources()

        print(f"\nFound {len(resources)} resources:")
        for res in resources[:20]:  # Show first 20
            print(f"  {res['type_name']:15} ID={res['id']:4d} @ 0x{res['file_offset']:06x}")

        if len(resources) > 20:
            print(f"  ... and {len(resources) - 20} more")

        print(f"\nExtracting resources to: {output_dir}/")
        stats = parser.extract_all_resources(output_dir)

        print(f"\nTotal resources extracted: {sum(stats.values())}")

    except Exception as e:
        print(f"Error: {e}")
        import traceback
        traceback.print_exc()
        sys.exit(1)


if __name__ == "__main__":
    main()
