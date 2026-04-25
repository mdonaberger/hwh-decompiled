#!/usr/bin/env python3
import sys, struct
from typing import List, Dict, Optional

def parse_resource_fork(path: str):
    with open(path, "rb") as f:
        data = f.read()
    if len(data) < 16:
        raise SystemExit("File too small to be a resource fork header")
    ofs_data, ofs_map, len_data, len_map = struct.unpack(">LLLL", data[0:16])
    map_start = ofs_map
    if map_start + 20 > len(data):
        print("Warning: map region may be truncated; continuing with available data.")
    # Read map header fields (as per typical Resource Map structure)
    if map_start + 20 <= len(data):
        next_resource_map = int.from_bytes(data[map_start+4:map_start+8], big, signed=False)
        file_attributes = int.from_bytes(data[map_start+8:map_start+10], big, signed=False)
        if len(data) >= map_start+14:
            ofs_type_list = int.from_bytes(data[map_start+10:map_start+12], big, signed=False)
        else:
            ofs_type_list = 0
        if len(data) >= map_start+16:
            ofs_name_list = int.from_bytes(data[map_start+12:map_start+14], big, signed=False)
        else:
            ofs_name_list = 0
    else:
        print("Map header too small; aborting.")
        return []
    type_list_start = map_start + ofs_type_list
    name_list_start = map_start + ofs_name_list
    if type_list_start + 2 > len(data):
        print("Type list out of bounds")
        return []
    type_count_field = int.from_bytes(data[type_list_start:type_list_start+2], big, signed=False)
    num_types = type_count_field + 1
    results = []
    unique_types = set()
    type_entry_size = 8
    for i in range(num_types):
        entry_off = type_list_start + i * type_entry_size
        if entry_off + 8 > len(data):
            break
        type_sig = data[entry_off:entry_off+4].decode(ascii, errors=replace)
        res_count_minus1 = int.from_bytes(data[entry_off+4:entry_off+6], big, signed=False)
        ref_list_offset = int.from_bytes(data[entry_off+6:entry_off+8], big, signed=False)
        num_resources = res_count_minus1 + 1
        unique_types.add(type_sig)
        ref_list_start = type_list_start + ref_list_offset
        for j in range(num_resources):
            ref_off = ref_list_start + j * 12
            if ref_off + 12 > len(data):
                break
            res_id = int.from_bytes(data[ref_off:ref_off+2], big, signed=False)
            name_off = int.from_bytes(data[ref_off+2:ref_off+4], big, signed=False)
            data_off = int.from_bytes(data[ref_off+4:ref_off+8], big, signed=False)
            res_len = int.from_bytes(data[ref_off+8:ref_off+12], big, signed=False)
            name = None
            if name_off != 0 and name_off != 0xffff:
                name_pos = name_list_start + name_off
                if name_pos < len(data):
                    name_len = data[name_pos]
                    if name_pos + 1 + name_len <= len(data):
                        name = data[name_pos+1:name_pos+1+name_len].decode(ascii, ignore)
            absolute_data_off = ofs_data + data_off
            results.append({
                type: type_sig,
                id: res_id,
                name: name,
                data_offset: absolute_data_off,
                data_length: res_len,
            })
    return results, sorted(list(unique_types))

if __name__ == __main__:
    if len(sys.argv) < 2:
        print("Usage: parse_rsrc.py path/to/UNMAIN.RF")
        sys.exit(1)
    path = sys.argv[1]
    parsed = parse_resource_fork(path)
    if not parsed:
        print("No resources parsed.")
        sys.exit(0)
    resources, types = parsed
    seen = set()
    for r in resources:
        key = (r[type], r[id], r[name], r[data_offset], r[data_length])
        if key in seen:
            continue
        seen.add(key)
        print("TYPE: {type}  ID: {id}  NAME: {name}  DATA_OFF: {data_offset}  SIZE: {data_length}".format(**r))
    print("\nUnique resource types:")
    for t in types:
        print("  - {}".format(t))
