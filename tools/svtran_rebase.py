#!/usr/bin/env python3
"""svtran_rebase.py — put a lone svtran.dll lift on its own selectors.

The app's lift (work/recomp) numbers its segments 1..103 and cannot be
regenerated without losing the probes its tree carries, so the translator is
lifted on its own and loaded beside it as a second image. The NE lift bakes a
segment's selector into four places — the image's far pointers, the SEG_n
macros the lifted C reads, the dispatch table's case constants, and the
segment literal of every indirect near call — and all four must move together
into a range nothing else uses.

Run after tools/ne/ne_link.py on the DLL alone (tools/svtran_lift.sh):

  * the image is written again with gen_image.sel_value shifted: every baked
    selector becomes --sel-base + segment;
  * segments.h's SEG_n, mem_layout.h's module row and entry/data macros,
    _dispatch.c's cases and the lifted sources' dispatch_near(cpu, N, ...) take
    the same shift;
  * every lifted function is renamed segNNN_XXXX -> svt_segNNN_XXXX and the
    dispatch lookup -> svtran_dispatch_lookup, so the tree links beside the
    game's;
  * the image is embedded as src/_image.c, so no second file is loaded at run
    time.

recomp/hal/svtran_lift.h holds the same --sel-base; keep them equal.
"""
import argparse
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PC = os.path.join(os.path.dirname(ROOT), "pcrecomp")
sys.path.insert(0, os.path.join(PC, "tools"))
sys.path.insert(0, os.path.join(PC, "tools", "ne"))
import gen_image  # noqa: E402  (pcrecomp tools/ne/gen_image.py)


def rebase(work, base):
    src = os.path.join(work, "src")
    rt = os.path.join(work, "runtime")

    # 1. the image again, every baked selector moved
    gen_image.sel_value = lambda n: base + n
    nes = gen_image.renumber_all([gen_image.parse_ne("svtran.dll")])
    gen_image.write(nes, os.path.join(work, "mem_image.bin"),
                    os.path.join(rt, "mem_layout.h"))

    # 2a. SEG_n
    p = os.path.join(rt, "segments.h")
    text = open(p).read()
    text, n = re.subn(r"#define SEG_(\d+) \(\(uint16_t\)\1\)",
                      lambda m: "#define SEG_%s ((uint16_t)0x%04X)" % (m.group(1), base + int(m.group(1))),
                      text)
    if n != 31:
        sys.exit("svtran_rebase: expected 31 SEG_n macros, rewrote %d" % n)
    text, n = re.subn(r"\bseg(\d{3})_([0-9A-Fa-f]{4})\b", r"svt_seg\1_\2", text)
    open(p, "w").write(text)

    # 2b. mem_layout.h: the module row and the entry / data segment macros
    p = os.path.join(rt, "mem_layout.h")
    text = open(p).read()
    row = re.compile(r'(\{ "SVTRAN", "[^"]*", )(\d+), (\d+), (\d+), (0x[0-9A-Fa-f]+u?), (\d+),')
    m = row.search(text)
    if not m:
        sys.exit("svtran_rebase: no SVTRAN module row in mem_layout.h")
    first, last, cs, ip, dgroup = m.group(2, 3, 4, 5, 6)
    text = row.sub(lambda _: "%s0x%04X, 0x%04X, 0x%04X, %s, 0x%04X," % (
        m.group(1), base + int(first), base + int(last), base + int(cs), ip, base + int(dgroup)), text, count=1)
    text, n1 = re.subn(r"#define RECOMP_ENTRY_SEG (\d+)",
                       lambda k: "#define RECOMP_ENTRY_SEG 0x%04X" % (base + int(k.group(1))), text)
    text, n2 = re.subn(r"#define RECOMP_AUTO_DATA_SEG (\d+)",
                       lambda k: "#define RECOMP_AUTO_DATA_SEG 0x%04X" % (base + int(k.group(1))), text)
    if n1 != 1 or n2 != 1:
        sys.exit("svtran_rebase: entry/data macros not found (%d, %d)" % (n1, n2))
    text += "\n/* tools/svtran_rebase.py: this lift's selectors start here */\n#define RECOMP_SEL_BASE 0x%04X\n" % base
    open(p, "w").write(text)

    # 2c. the dispatch table and the lifted sources
    cases = nears = renames = 0
    for name in sorted(os.listdir(src)):
        if not name.endswith(".c") or name == "_image.c":
            continue
        p = os.path.join(src, name)
        text = open(p).read()
        if name == "_dispatch.c":
            text, k = re.subn(r"\bint recomp_dispatch_lookup\(", "int svtran_dispatch_lookup(", text)
            if k != 1:
                sys.exit("svtran_rebase: no recomp_dispatch_lookup in _dispatch.c")
            text, cases = re.subn(r"case 0x0001([0-9A-Fa-f]{4})u:",
                                  lambda m: "case 0x%04X%su:" % (base + 1, m.group(1)), text)
            if cases == 0:
                sys.exit("svtran_rebase: no dispatch cases rewritten")
        # an indirect near call names its own segment as a literal
        text, k = re.subn(r"\bdispatch_near\(cpu, (\d+),",
                          lambda m: "dispatch_near(cpu, %d," % (base + int(m.group(1))), text)
        nears += k
        text, k = re.subn(r"\bseg(\d{3})_([0-9A-Fa-f]{4})\b", r"svt_seg\1_\2", text)
        renames += k
        open(p, "w").write(text)
    # 3. the image as C
    image = open(os.path.join(work, "mem_image.bin"), "rb").read()
    with open(os.path.join(src, "_image.c"), "w") as f:
        f.write("/* _image.c — tools/svtran_rebase.py: mem_image.bin as data. Do not edit. */\n")
        f.write("#include <stdint.h>\n")
        f.write("const uint8_t svtran_image[%d] = {\n" % len(image))
        for i in range(0, len(image), 24):
            f.write("    " + ",".join(str(b) for b in image[i:i + 24]) + ",\n")
        f.write("};\n")
    print("svtran_rebase: selectors from 0x%04X, %d dispatch cases, %d indirect near calls, "
          "%d function references renamed, %d image bytes embedded"
          % (base, cases, nears, renames, len(image)))

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", required=True)
    ap.add_argument("--sel-base", type=lambda s: int(s, 0), default=0x2000)
    a = ap.parse_args()
    if not 0 < a.sel_base < 0x4000 - 32:
        sys.exit("svtran_rebase: --sel-base must leave the game's 1..103 and the heap's 0x4000+ alone")
    os.chdir(ROOT)
    rebase(a.work, a.sel_base)


if __name__ == "__main__":
    main()
