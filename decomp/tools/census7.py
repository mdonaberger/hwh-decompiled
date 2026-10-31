#!/usr/bin/env python3
"""census7.py — hh16-p1-roll1 census for HH16.EXE ords 2-8 (gids 1008/
1010/1018/1020/1028/1030/1038), the census6.py laws carried to the
HH16.EXE side (NOT a mutation of census6.py — separate tool).

Laws carried forward UNCHANGED from census6/roll-6/7:
- class-1 prologue b8 ww ww 55 45 8b ec 1e 8e d8 (mov ax,DGROUP;
  push bp; inc bp; mov bp,sp; push ds; mov ds,ax);
- class-2 stub prologue 55 45 8b ec not preceded by the b8 form;
- fn span = prologue start .. first retf (cb: +1 / ca: +3);
- runs = the unspanned gaps, md5-tagged;
- CHECKSUM fns + runs == segment len (== ledger-143 gate);
- fixup-target histogram per target segment ord;
- import law: import bit = rflags byte1 bit0 (flg & 0x0100), NOT
  word4 bit0 (odd segment ordinals are legal targets); word@+4 =
  0-BASED modref (Borland quirk), word@+6 = import ordinal;
- FP-patch import class (roll-7 ord48): flg byte1 carries bits 1-2
  ON TOP of the import bit (0x0705 form) — sited at FWAIT/NOP bytes.

HH16.EXE deltas vs census6 (the EXE-side structural differences):
- image = iso_extract/HH16.EXE; EXE, not DLL: no LibEntry/C0D — the
  CRT spine is the C0W world in ord 1 (censused separately, 98.2%);
- gid law = 0x1000 + 8*(ord-1) (ord 2 -> 0x1008 ... ord 8 -> 0x1038),
  matching ledger-143 targets['HH16.EXE'].rows and the decomp
  hh16_raw.c FUN_<gid>_<off> tags;
- AUTO-DGROUP: every code seg carries the same b8-DGROUP class-1
  heads (TLINK resolves DGROUP into the EXE's auto-data segment);
- modref NAMES are decoded here (cmod = ne+0x1E, modref table
  ne+0x28, import-name table ne+0x2A, counted strings NOT
  NUL-terminated — the roll-6 ord45 law);
- REF_ORDS = (1,) — the only previously-censused HH16 segment (the
  CRT spine); twin tags vs ord 1 + within-set (ords 2-8) cross-tags;
- ledger-143 cross-check line per ord: CHECKSUM == ledger len gate.
"""
import struct, sys, hashlib, json
sys.path.insert(0, "decomp/tools")
from twin_map import ne_segments

try:
    from capstone import Cs, CS_ARCH_X86, CS_MODE_16
except ImportError:
    Cs = None

EXE = "iso_extract/HH16.EXE"
NEW_ORDS = (2, 3, 4, 5, 6, 7, 8)
REF_ORDS = (1,)
LEDGER = "decomp/target/ledger-143.json"
# census6 PRO3_ORDS/walk3 carried as an EMPTY set: HH16 ords 2-8 are
# BCC 4.52 app code (class-1/2 far frames); the class-3 RTL8 world
# lives in the ord-1 CRT spine (separate census). defs-not-on-prologue
# is the detector if an app-side class-3 pocket exists.
PRO3_ORDS = ()

# THE HH16.EXE PROLOGUE LAW (this roll's headline structural datum):
# HH16 code segments carry NO MAIN16 class-1 `b8 ww ww` DGROUP-reloc
# heads and NO class-2 `55 45 8b ec` stubs (census6 laws find ZERO).
# The EXE-side equivalents (measured at every decomp def, all 7 ords):
# - class-1E far head: `8c d0 90 45 55 8b ec 1e 8e d8`
#     mov ax,ss; nop; push bp; inc bp; mov bp,sp; push ds; mov ds,ax
#   (the b8-DGROUP form with SS-sourced segment: SS == DGROUP in the
#   EXE — the "HH16/UNLOCK 100% SS fixup-free" corpus law, REBUILD
#   twin-map section; MAIN16/UNMAIN16 are 100% DGROUP-relocated).
# - class-2E far stub: `45 55 8b ec` not preceded by 8c d0 90.
# - near frames: bare `55 8b ec` (data[i-1] != 0x45), `5d c3` tails.
# End-type law: far spans end at the first retf (cb +1 / ca +3) after
# their start; near spans end at the first `c3`. Every span is
# verified by linear decode (fndump7) — byte-scan ends that are
# instruction OPERANDS are the roll-6/7 retf-artifact class.

# class-1E prologue: 8c d0 90 45 55 8b ec 1e 8e d8
def prologue_scan(data):
    hits = []
    i = 0
    while i < len(data) - 10:
        if (data[i] == 0x8C and data[i+1] == 0xD0 and data[i+2] == 0x90
                and data[i+3] == 0x45 and data[i+4] == 0x55
                and data[i+5] == 0x8B and data[i+6] == 0xEC
                and data[i+7] == 0x1E and data[i+8] == 0x8E and data[i+9] == 0xD8):
            hits.append(i)
            i += 3
        else:
            i += 1
    return hits

# class-2E stub: 45 55 8b ec not part of the class-1E form
def stub_scan(data, taken):
    hits = []
    i = 0
    while i < len(data) - 4:
        if data[i] == 0x45 and data[i+1] == 0x55 and data[i+2] == 0x8B and data[i+3] == 0xEC:
            if i >= 3 and data[i-3] == 0x8C and data[i-2] == 0xD0 and data[i-1] == 0x90:
                pass
            elif (i - 3) in taken or i in taken:
                pass
            else:
                hits.append(i)
        i += 1
    return hits

# near frames: bare 55 8b ec (not the far pair's tail)
def near_scan(data):
    hits = []
    i = 0
    while i < len(data) - 3:
        if data[i] == 0x55 and data[i+1] == 0x8B and data[i+2] == 0xEC:
            if i >= 1 and data[i-1] == 0x45:
                pass
            else:
                hits.append(i)
        i += 1
    return hits

def retf_scan(data, start, end):
    out = []
    for i in range(start, end):
        if data[i] == 0xCB:
            out.append((i, "cb"))
        elif data[i] == 0xCA:
            out.append((i, "ca%02x%02x" % (data[i+2], data[i+1])))
    return out

def load(ordn):
    return ne_segments(EXE)[1][ordn - 1]

def fpu_ofx86(data, start, end):
    """capstone-decode [start,end); return (fpu_mnemonics, of_prefixed) counts."""
    if Cs is None:
        return (None, None)
    md = Cs(CS_ARCH_X86, CS_MODE_16)
    fpu = []
    of = []
    for ins in md.disasm(data[start:end], start):
        if ins.mnemonic.startswith("f") and ins.mnemonic not in ("far",):
            fpu.append((ins.address, ins.mnemonic, ins.bytes.hex()))
        if ins.bytes[0] == 0x0F:
            of.append((ins.address, ins.mnemonic, bytes(ins.bytes).hex()))
    return (fpu, of)

def fixup_mask(s):
    mask = bytearray(len(s["data"]))
    for off, span in s["fixups"]:
        for k in range(off, min(off + span, len(mask))):
            mask[k] = 1
    return mask

def fix_targets(ordn):
    """The fixup-target decode (census6 law lifted verbatim; EXE image).
    -> dict soff -> (locflags, tgt) with tgt = ('IMPORT', modref/refoff)
    or (tgt_ord, tgt_off)."""
    d = open(EXE, "rb").read()
    e = struct.unpack_from("<I", d, 0x3C)[0]
    w = lambda o: struct.unpack_from("<H", d, e + o)[0]
    segtab = e + w(0x22)
    shift = 1 << (d[e + 0x32] or 9)
    so, ln, fl, mn = struct.unpack_from("<HHHH", d, segtab + (ordn - 1) * 8)
    off = so * shift
    cnt = struct.unpack_from("<H", d, off + ln)[0]
    out = {}
    for j in range(cnt):
        r = d[off + ln + 2 + j * 8: off + ln + 2 + j * 8 + 8]
        flg = struct.unpack_from("<H", r, 0)[0]
        soff = struct.unpack_from("<H", r, 2)[0]
        tt = struct.unpack_from("<H", r, 4)[0]
        off7 = struct.unpack_from("<H", r, 6)[0]
        # the import bit lives in rflags byte1 bit0, NOT word4 bit0
        # (odd segment ordinals are legal targets: DGROUP = ord 43).
        if flg & 0x0100:
            out[soff] = (flg, ("IMPORT", tt >> 1, off7))
        else:
            out[soff] = (flg, (tt, off7))
    return out

def modref_names():
    """HH16 modref table -> list of module names, 0-based indexable.
    cmod = ne+0x1E; modref table = ne+0x28 (words into the import-name
    table); import-name table = ne+0x2A. Borland counted strings are
    NOT NUL-terminated: each name runs to the next entry's offset."""
    d = open(EXE, "rb").read()
    e = struct.unpack_from("<I", d, 0x3C)[0]
    w = lambda o: struct.unpack_from("<H", d, e + o)[0]
    cmod = w(0x1E)
    modtab = e + w(0x28)
    imptab = e + w(0x2A)
    offs = sorted(struct.unpack_from("<H", d, modtab + 2 * i)[0]
                  for i in range(cmod))
    # the import-name table's end = the next NE table after it (entry
    # table ne+0x04 / resident-name ne+0x26, whichever lands past it):
    # the LAST modref name is bounded by that, not NUL.
    imptab_abs = e + w(0x2A)
    bounds = [e + w(0x04), e + w(0x26)]
    imptab_end = min((b for b in bounds if b > imptab_abs),
                     default=imptab_abs + 128)
    names = []
    for i, o in enumerate(offs):
        end = offs[i + 1] if i + 1 < len(offs) else imptab_end - imptab_abs
        nm = d[imptab_abs + o: imptab_abs + end].split(b"\0")[0]
        names.append(nm.decode("latin1"))
    return names

def fn_index(ordn):
    """function spans for a censused ord via the EXE walk:
    starts = class-1E (8c d0 90 ...) + class-2E (45 55 8b ec) + near
    (55 8b ec) + decomp defs not on any form (frameless helpers).
    Far spans end at the first retf byte (cb +1 / ca +3) after the
    start; near spans at the first `c3`. Returns (seg, spans)."""
    s = load(ordn)
    data = s["data"]
    pros = prologue_scan(data)
    stb = stub_scan(data, set(pros))
    nar = near_scan(data)
    # near forms that are actually inside a 1E/2E far form are dropped
    # (the far form's own 45 55 8b ec already claims them)
    far_taken = set()
    for st in pros:
        for k in range(st, st + 10):
            far_taken.add(k)
    for st in stb:
        for k in range(st, st + 4):
            far_taken.add(k)
    nar = [p for p in nar if p not in far_taken]
    rets = retf_scan(data, 0, len(data))
    far_ends = sorted(a + (1 if t == "cb" else 3) for a, t in rets)
    near_ends = sorted(i + 1 for i in range(len(data)) if data[i] == 0xC3)
    spans = []
    for st in pros + stb:
        e = min((e for e in far_ends if e > st), default=None)
        if e:
            spans.append((st, e, "2E" if st in stb else "1E"))
    for st in nar:
        e = min((e for e in near_ends if e > st), default=None)
        if e:
            spans.append((st, e, "N"))
    spans.sort()
    return s, spans

def main():
    ref = {}
    for o in REF_ORDS:
        s, spans = fn_index(o)
        ref[o] = (s, spans)
    ref_fns = {}  # bytes -> [(ord, start, end)]
    for o, (s, spans) in ref.items():
        for st, en, _cls in spans:
            ref_fns.setdefault(bytes(s["data"][st:en]), []).append((o, st, en))

    ledger = json.load(open(LEDGER))
    led_len = {}
    for row in ledger["targets"]["HH16.EXE"]["rows"]:
        led_len[row["ord"]] = row["len"]

    # pass 1: walk all censused ords (needed for within-set twin tags)
    cens = {}
    for ordn in NEW_ORDS:
        s, spans = fn_index(ordn)
        cens[ordn] = (s, spans)
    set_fns = {}  # bytes -> [(ord, start)] within ords 2-8
    for o, (s, spans) in cens.items():
        for st, en, _cls in spans:
            set_fns.setdefault(bytes(s["data"][st:en]), []).append((o, st))
    names = modref_names()

    for ordn in NEW_ORDS:
        s = cens[ordn][0]
        data, fx = s["data"], s["fixups"]
        spans = cens[ordn][1]
        gd = "%04x" % s["gid"]
        dset = {}
        for line in open("decomp/hh16_raw.c"):
            if line.startswith("// ---- Function: FUN_"):
                tag = line.split()[3]
                g2, off2 = tag.split("_")[1], int(tag.split("_")[2], 16)
                dset.setdefault(g2, []).append(off2)
        dset = sorted(set(dset.get(gd, [])))
        mask = fixup_mask(s)
        tgt = fix_targets(ordn)
        nimp = sum(1 for v in tgt.values() if v[1][0] == "IMPORT")
        print(f"\n== ord {ordn} gid {s['gid']:#x} fileoff {s['off']:#x} len {len(data)} "
              f"md5 {hashlib.md5(bytes(data)).hexdigest()[:8]} fixups {len(fx)} imports {nimp}"
              + ("  [class-3 prologue walk]" if ordn in PRO3_ORDS else ""))
        pset = sorted(st for st, en, _cls in spans)
        print(f"   fns {len(spans)} starts: " + " ".join(f"{p:#06x}" for p in pset))
        print(f"   decomp defs {len(dset)}: " + " ".join(f"{p:#06x}" for p in dset))
        miss = [p for p in dset if p not in set(pset)]
        print(f"   defs-not-on-prologue: " + (" ".join(f"{p:#06x}" for p in miss) if miss else "none"))
        ovl = [(a, b) for a, b in zip(spans, spans[1:]) if b[0] < a[1]]
        print("   span overlaps: " + (" ".join(f"[{a[0]:#06x},{a[1]:#06x})x[{b[0]:#06x},{b[1]:#06x})" for a, b in ovl)
              if ovl else "none"))
        from collections import Counter as _C
        print("   forms: " + " ".join(f"{k}:{v}" for k, v in sorted(_C(c for _, _, c in spans).items())))
        tot = 0
        x87_tot, of_tot = 0, 0
        for st, en, cls in spans:
            fn = bytes(data[st:en])
            tot += en - st
            tag = ""
            if fn in ref_fns:
                tag = " TWIN[" + ",".join(f"ord{o}@{a:#06x}" for o, a, _ in ref_fns[fn]) + "]"
            sibs = [x for x in set_fns.get(fn, []) if not (x[0] == ordn and x[1] == st)]
            if sibs:
                tag += " SIB[" + ",".join(f"ord{o}@{a:#06x}" for o, a in sibs) + "]"
            fpu, ofs = fpu_ofx86(data, st, en)
            nf = len(fpu) if fpu is not None else -1
            nof = len(ofs) if ofs is not None else -1
            x87_tot += max(nf, 0)
            of_tot += max(nof, 0)
            fxn = sum(1 for o, sp in fx if st <= o < en)
            det = ""
            if ofs:
                det = " of:" + ",".join(f"{a:#x}:{m}({b})" for a, m, b in ofs[:8])
            print(f"   fn [{st:#06x},{en:#06x}) {en-st:5d}B {cls} fx{fxn:3d} fpu{nf:2d} of{nof:2d}{tag}{det}")
        # data runs: gaps not covered by fns
        covered = bytearray(len(data))
        for st, en, _cls in spans:
            for k in range(st, en):
                covered[k] = 1
        runs = []
        k = 0
        while k < len(data):
            if not covered[k]:
                j = k
                while j < len(data) and not covered[j]:
                    j += 1
                run = bytes(data[k:j])
                nfx = sum(1 for o, sp in fx if k <= o < j)
                tag = ""
                for o2 in NEW_ORDS + REF_ORDS:
                    if o2 == ordn:
                        continue
                    d2 = cens[o2][0]["data"] if o2 in cens else ref[o2][0]["data"]
                    i = bytes(d2).find(run)
                    if i >= 0:
                        tag += f" =ord{o2}@{i:#06x}"
                        break
                print(f"   run [{k:#06x},{j:#06x}) {j-k:5d}B fx{nfx:3d} md5 {hashlib.md5(run).hexdigest()[:8]}{tag}")
                k = j
            else:
                k += 1
        led = led_len.get(ordn)
        ok = "OK" if led == len(data) and tot + (len(data)-tot) == led else "MISMATCH"
        print(f"   CHECKSUM fns {tot} + runs {len(data)-tot} = {tot + (len(data)-tot)} / {len(data)}"
              f"   ledger {led} {ok}"
              f"   TOTAL fpu {x87_tot}  of-prefixed {of_tot}")
        # fixup-target summary: per-target-segment histogram + import list
        from collections import Counter
        hist = Counter()
        imps = []
        for soff, (flg, t) in sorted(tgt.items()):
            if t[0] == "IMPORT":
                imps.append((soff, flg, (t[1], t[2])))
                hist["IMPORT"] += 1
            else:
                hist[t[0]] += 1
        assert len(tgt) == len(fx), "target decode lost records"
        print("   fixup-target histogram: " + " ".join(
            f"{'IMPORT' if k=='IMPORT' else f'ord{k}'}:{v}" for k, v in sorted(hist.items(), key=lambda kv: str(kv[0]))))
        if imps:
            print(f"   modrefs ({len(names)}): " + " ".join(f"{i}={n}" for i, n in enumerate(names)))
            print("   IMPORT fixups: " + " ".join(
                f"{a:#x}(f{f},mod{m}={names[m] if m < len(names) else '?'},ord{oo})"
                for a, f, (m, oo) in imps))

if __name__ == "__main__":
    main()
