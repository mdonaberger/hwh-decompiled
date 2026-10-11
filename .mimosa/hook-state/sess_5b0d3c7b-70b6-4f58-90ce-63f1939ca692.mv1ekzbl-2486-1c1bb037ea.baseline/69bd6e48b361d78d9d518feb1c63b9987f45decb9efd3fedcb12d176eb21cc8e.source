#!/usr/bin/env python3
"""Show context around each DAT_11c0_4f0c interface call in main16_raw.c."""
import re, sys
path = 'decomp/main16_raw.c'
lines = open(path, encoding='latin1').read().splitlines()
want = sys.argv[1:] or None
for i, ln in enumerate(lines):
    m = re.search(r'DAT_11c0_4f0c \+ (0x[0-9a-f]+|\d+)\)', ln)
    if not m: continue
    slot = m.group(1)
    if want and slot.lstrip('0x').lower() not in [w.lower().replace('0x','') for w in want]:
        continue
    # function header above
    hdr = None
    for j in range(i, max(0, i-300), -1):
        if lines[j].startswith('// ---- Function:'):
            hdr = lines[j] + f' (decomp line {j+1})'
            break
    print(f"--- slot {slot} @ line {i+1}  [{hdr}]")
    for k in range(max(0,i-14), min(len(lines), i+3)):
        print(f"   {k+1:6d} {lines[k]}")
    print()
