#!/usr/bin/env python3
"""measure_fp_fixups.py - the 002-s1-fpprobe NE measurer (throwaway).

Walks one or more NE images and reports, per the seg1-spine-manifest
§4 fixup conventions (fixdiff.py) and the ne_cmp.py §3 parsers:

  1. R1  - every WIN87EM dynamic-80x87 dispatch-patch fixup record:
           st = f1&7 == 5 (PTR32), alg = f2&3 == 3, add = f2&4
           (target truth: f2 = 0x07 on all 123+20 records), with the
           image bytes at each site so the BCC/TASM source and the
           ESC shape are visible;
  2. R6  - the module-reference table render + the imported-names
           table raw bytes (TLINK reserves a leading EMPTY imported
           name entry that NO modref points at - see README).

Site shapes (grounded in the RTL8 EMU sources, EMUVARS.ASI
"The Use of Interrupt Vectors"):
  {WAIT ESC n}     = 9b d8..df   (plain class; target t1=5, x97)
  {WAIT ES: ESC n} = 9b 26 d8..  (ninth int; target t1=4, x10)
  {NOP, FWAIT}     = 90 9b ...   (tenth int; target t1=6, x16)
  9b 9b            = parked in the probe to test the manifest §4 claim

Usage:
  measure_fp_fixups.py PROBE.DLL [MORE.NE ...] [--raw]
  measure_fp_fixups.py TARGET.DLL --expect-total 143
  measure_fp_fixups.py --selftest          # synthetic NE, host-side dry path

Exit 0 = walk fine (and expectations, if given, held); 1 = mismatch.
"""
import struct, sys
from collections import Counter

STYPES = {0: "LOBYTE", 2: "OFFSET", 3: "POINTER", 4: "SELECTOR",
          5: "PTR32", 6: "OFF32"}


class NE(object):
    def __init__(self, path, data):
        self.path = path
        d = self.d = data
        ne = self.ne = struct.unpack_from("<I", d, 0x3C)[0]
        assert d[ne:ne + 2] == b"NE", f"{path}: not NE at 0x{ne:x}"
        w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
        self.cseg = w(0x1C)
        self.cmod = w(0x1E)
        self.segtab = ne + w(0x22)
        self.restab = ne + w(0x26)
        self.modtab = ne + w(0x28)
        self.imptab = ne + w(0x2A)
        self.align = 1 << (d[ne + 0x32] or 9)      # fixdiff.py convention

    # --- tables (ne_cmp.py §3 conventions) -----------------------------
    def resident_names(self):
        p, out, d = self.restab, [], self.d
        while p < len(d) and d[p] != 0:
            ln = d[p]
            nm = d[p + 1:p + 1 + ln].decode("latin1")
            out.append((nm, struct.unpack_from("<H", d, p + 1 + ln)[0]))
            p += 3 + ln
        return out

    def modrefs(self):
        d, out = self.d, []
        for i in range(self.cmod):
            o = struct.unpack_from("<H", d, self.modtab + 2 * i)[0]
            q = self.imptab + o
            ln = d[q]
            out.append(d[q + 1:q + 1 + ln].decode("latin1"))
        return out

    def imptab_raw(self, cap=40):
        end = min(self.imptab + cap, len(self.d))
        return self.d[self.imptab:end]

    # --- segments + fixups (fixdiff.py conventions) --------------------
    def segments(self):
        d = self.d
        for ordn in range(1, self.cseg + 1):
            sfo, slen = struct.unpack_from("<HH", d, self.segtab + (ordn - 1) * 8)
            soff = sfo * self.align
            seg = d[soff:soff + slen]
            e = soff + slen
            # 002-r1 guard: a fixup page at/past EOF (or a table whose
            # records run past EOF) means a truncated image - yield no
            # table instead of struct.error on the count/records.
            if e + 2 > len(d):
                yield ordn, seg, None
                continue
            cnt = struct.unpack_from("<H", d, e)[0]
            if e + 2 + cnt * 8 > len(d):
                yield ordn, seg, None
                continue
            recs = []
            for j in range(cnt):
                f1, f2, off, t1, t2 = struct.unpack_from("<BBHHH", d, e + 2 + j * 8)
                recs.append({"idx": j, "f1": f1, "f2": f2,
                             "st": f1 & 7, "alg": f2 & 3, "add": bool(f2 & 4),
                             "soff": off, "t1": t1, "t2": t2})
            yield ordn, seg, recs


def site_shape(seg, off):
    """Classify the bytes under a fixup site (see module docstring)."""
    b = lambda k: seg[off + k] if 0 <= off + k < len(seg) else None
    b0, b1 = b(0), b(1)
    if b0 == 0x9B and b1 == 0x26:
        return "fwait+ES:"
    if b0 == 0x9B and b1 is not None and 0xD8 <= b1 <= 0xDF:
        return "fwait+ESC"
    if b0 == 0x9B and b1 == 0x9B:
        return "fwait+fwait"
    if b0 == 0x90 and b1 == 0x9B:
        return "nop+fwait"
    if b0 == 0x9B:
        return "fwait?%02x" % b1
    return "other:%02x%02x" % (b0 or 0, b1 or 0)


def ctx(seg, off, back=1, fwd=4):
    lo = max(0, off - back)
    return seg[lo:off + fwd].hex(" ")


def report(path, raw=False, expect_total=None):
    d = open(path, "rb").read()
    ne = NE(path, d)
    print(f"=== {path} ===")
    print(f"  cseg={ne.cseg} cmod={ne.cmod} align/512={ne.align // 512} "
          f"resident={[n for n, _ in ne.resident_names()]}")
    print(f"  modrefs (R6 render): {ne.modrefs()}")
    print(f"  imptab raw: {ne.imptab_raw().hex(' ')}")
    tot = 0
    corr = Counter()
    for ordn, seg, recs in ne.segments():
        if recs is None:
            print(f"  ord {ordn:2d}: len={len(seg):5d} recs=no table "
                  f"(fixup page at/past EOF - truncated image)")
            continue
        a3 = [r for r in recs if r["st"] == 5 and r["alg"] == 3]
        if recs:
            print(f"  ord {ordn:2d}: len={len(seg):5d} recs={len(recs):3d} "
                  f"alg3+st5={len(a3)}")
        tot += len(a3)
        for r in a3:
            sh = site_shape(seg, r["soff"])
            corr[(r["t1"], sh)] += 1
            print(f"    [idx {r['idx']:3d}] f1={r['f1']:#04x} f2={r['f2']:#04x} "
                  f"soff=0x{r['soff']:04x} t1={r['t1']} t2={r['t2']} "
                  f"bytes[-1..+3]={ctx(seg, r['soff'])} shape={sh}")
        if raw:
            for r in recs:
                if r["st"] == 5 and r["alg"] == 3:
                    continue
                print(f"    raw [idx {r['idx']:3d}] f1={r['f1']:#04x} "
                      f"f2={r['f2']:#04x} st={STYPES.get(r['st'], r['st'])} "
                      f"alg={r['alg']} add={int(r['add'])} "
                      f"soff=0x{r['soff']:04x} tgt={r['t1']}:{r['t2']:04x} "
                      f"img={ctx(seg, r['soff'], 0, 4)}")
    print(f"  TOTAL alg3+st5 (st=5 PTR32, f2 alg=3, add): {tot}")
    if corr:
        print("  t1 <-> site-shape correlation:")
        for (t1, sh), n in sorted(corr.items()):
            print(f"    t1={t1} {sh:12s} x{n}")
    ok = True
    if expect_total is not None and tot != expect_total:
        print(f"  MISMATCH: expected {expect_total} alg3+st5 records, measured {tot}")
        ok = False
    return ok


# ---------------------------------------------------------------- selftest
def synth_ne():
    """Minimal in-memory NE: 1 code seg carrying the three parked shapes
    + a 9a __FPMATH import; modrefs [KERNEL, WIN87EM]; imptab with the
    reserved empty first entry.  Proves the walker's dry path."""
    ne_off = 0x40
    hdr = bytearray(0x40)
    hdr[0:2] = b"NE"
    segtab, restab, modtab, imptab = 0x40, 0x50, 0x59, 0x5D
    struct.pack_into("<H", hdr, 0x04, 0)      # entry table (unread here)
    struct.pack_into("<H", hdr, 0x1C, 2)      # cseg
    struct.pack_into("<H", hdr, 0x1E, 2)      # cmod
    struct.pack_into("<H", hdr, 0x22, segtab)
    struct.pack_into("<H", hdr, 0x26, restab)
    struct.pack_into("<H", hdr, 0x28, modtab)
    struct.pack_into("<H", hdr, 0x2A, imptab)
    struct.pack_into("<I", hdr, 0x2C, 0)      # nrestab
    hdr[0x32] = 9                             # align shift -> 512
    seg1 = bytes([0x9B, 0xD8, 0xC1, 0x90, 0x90,      # site 0: fwait+ESC
                  0x90, 0x9B, 0xD8, 0xC1, 0x90,      # site 5: nop+fwait
                  0x9B, 0x26, 0xD8, 0x07, 0x90]) + bytes([0x90] * 17)
    recs = bytes([4, 0]) + b"".join(struct.pack("<BBHHH", *r) for r in [
        (5, 7, 0, 5, 0),      # st5 alg3 add, t1=5 (plain)
        (5, 7, 5, 6, 0),      # t1=6 (nop+fwait)
        (5, 7, 10, 4, 0),     # t1=4 (fwait+ES:)
        (3, 1, 14, 2, 1),     # POINTER import: modref 2, ordinal 1
    ])
    seg2 = bytes(16)
    img = bytearray(b"MZ" + bytes(0x3E))
    struct.pack_into("<I", img, 0x3C, ne_off)
    img += hdr
    img += struct.pack("<HHHHHHHH", 1, len(seg1), 0, 0,
                       2, len(seg2), 0x80, 0)    # segtab: 2 entries
    img += b"\x05PROBE\x01\x00\x00"              # restab
    img += struct.pack("<HH", 1, 8)              # modtab -> imptab offsets
    img += b"\x00\x06KERNEL\x07WIN87EM"          # imptab: reserved '' + 2
    img += bytes(0x200 - len(img))               # pad to sector 1
    assert len(img) == 0x200
    img += seg1 + recs
    img += bytes(0x400 - len(img))               # pad to sector 2
    img += seg2 + bytes([0, 0])                  # seg2, zero fixups
    return bytes(img)


def selftest():
    d = synth_ne()
    ne = NE("<synthetic>", d)
    ok = True
    def chk(name, got, want):
        nonlocal ok
        mark = "ok " if got == want else "FAIL"
        if got != want:
            ok = False
        print(f"  [{mark}] {name}: {got!r}" + ("" if got == want else f" != {want!r}"))
    print("=== selftest (synthetic NE, host-side dry path) ===")
    chk("cseg", ne.cseg, 2)
    chk("modrefs", ne.modrefs(), ["KERNEL", "WIN87EM"])
    chk("imptab reserved-empty head", ne.imptab_raw(1), b"\x00")
    chk("resident", [n for n, _ in ne.resident_names()], ["PROBE"])
    segs = dict((o, (s, r)) for o, s, r in ne.segments())
    chk("seg2 fixup count", len(segs[2][1]), 0)
    a3 = [r for r in segs[1][1] if r["st"] == 5 and r["alg"] == 3]
    chk("alg3+st5 records", len(a3), 3)
    chk("all additive f2=0x07", sorted({r["f2"] for r in a3}), [7])
    shapes = {}
    for r in a3:
        shapes[r["t1"]] = site_shape(segs[1][0], r["soff"])
    chk("t1=5 -> fwait+ESC", shapes.get(5), "fwait+ESC")
    chk("t1=6 -> nop+fwait", shapes.get(6), "nop+fwait")
    chk("t1=4 -> fwait+ES:", shapes.get(4), "fwait+ES:")
    imp = [r for r in segs[1][1] if r["alg"] == 1]
    chk("import record (alg=1 modref=2 ord=1)",
        [(r["st"], r["t1"], r["t2"]) for r in imp], [(3, 2, 1)])
    # 002-r1 EOF guard: a fixup page exactly at EOF (the round-1 boot
    # shape: ord-4 page at offset 3084 == EOF of the 3,084-byte DLL)
    # and a record array cut mid-table must both yield `no table`,
    # never struct.error.
    cut1 = d[:0x200 + len(segs[1][0])]           # page header bytes cut off
    s1 = dict((o, r) for o, _, r in NE("<cut@eof>", cut1).segments())
    chk("EOF guard: page at EOF -> no table", s1[1], None)
    cut2 = d[:0x200 + len(segs[1][0]) + 2 + 8]   # header + 1 of 4 records
    s2 = dict((o, r) for o, _, r in NE("<cut-mid-table>", cut2).segments())
    chk("EOF guard: table cut mid-records -> no table", s2[1], None)
    print("  selftest " + ("PASS" if ok else "FAIL"))
    return ok


def main(argv):
    args = argv[1:]
    if "--selftest" in args:
        return 0 if selftest() else 1
    raw = "--raw" in args
    files = [a for a in args if not a.startswith("--")]
    if not files:
        print(__doc__)
        return 2
    expect = None
    for a in args:
        if a.startswith("--expect-total="):
            expect = int(a.split("=", 1)[1])
    ok = all(report(f, raw=raw) for f in files)
    if expect is not None:
        tot = 0
        for f in files:
            d = open(f, "rb").read()
            ne = NE(f, d)
            for _, seg, recs in ne.segments():
                if recs:
                    tot += sum(1 for r in recs if r["st"] == 5 and r["alg"] == 3)
        print(f"=== total across {len(files)} image(s): {tot} "
              f"(expected {expect}) ===")
        ok = ok and tot == expect
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
