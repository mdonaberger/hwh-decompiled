#!/usr/bin/env python3
"""VIS-5 probe 2: relocation xref for the MAIN16.DLL text band, via the
w34-corrected segment table (dis_ne.ne_segments) and the Borland reloc
block law (ne_relocs.seg_relocs_borland). Every segment's reloc records
resolved; targets matched by exact seg:off.
"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from dis_ne import ne_segments
from ne_relocs import seg_relocs_borland

DLL = "iso_extract/MAIN16.DLL"
data = open(DLL, "rb").read()
segs = ne_segments(data, DLL)
# segs: list of (num, file_off, slen, flags)? inspect
print("seg rows:", len(segs), "first:", segs[0] if segs else None)

targets = {
    (0x1138, 0x02d2): "TextEngineCtor",
    (0x1138, 0x0c72): "TE-thing-fetch(+100)",
    (0x1138, 0x0cad): "TE-narrator-fetch",
    (0x1138, 0x0db2): "TextEngineMeasure",
    (0x1138, 0x111d): "TextEngineDraw",
    (0x1138, 0x1213): "TextDrawRect",
    (0x1138, 0x1395): "TextWordWrap",
    (0x1018, 0x1bf0): "FontPreRender",
    (0x1018, 0x1c51): "FontGetGlyph",
    (0x1018, 0x2790): "1018:2790 text show",
    (0x10e0, 0x1963): "ShowMsg-raise",
    (0x1148, 0x1db5): "thing-lookup",
}

hits = collections.defaultdict(list)
for row in segs:
    idx = row[0]
    cite = 0x1000 + 8 * (idx - 1)
    try:
        recs = seg_relocs_borland(data, cite, DLL)
    except Exception:
        continue
    for roff, src, tgt in recs:
        if tgt.startswith("cite "):
            tseg, toff = tgt.split()[1].split(":")
            key = (int(tseg, 16), int(toff, 16))
            if key in targets:
                hits[targets[key]].append((cite, roff, src))

for _, nm in sorted(targets.items(), key=lambda kv: kv[1]):
    rows = hits.get(nm, [])
    print("== %s: %d xrefs" % (nm, len(rows)))
    for num, roff, src in rows:
        print("   from %04x operand@%04x %s" % (num, roff, src))
