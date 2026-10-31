#!/usr/bin/env python3
"""omf_match.py — phase-1 RTL gate: match BC++ 4.52 CWL.LIB modules into
the targets' CRT band (NE segment ordinal 1) with a fixup-tolerant matcher.

OMF side (CWL.LIB, TLIB variant, established 2026-10-19 by direct parse):
  file = 0xF0 header pseudo-record at offset 0 (content: WORD page size,
  ...), then raw OMF module streams back to back; each module starts with
  THEADR (0x80) and ends with MODEND (0x8A/0x8B). The record length field
  INCLUDES the trailing checksum byte (advance = 3 + len).
  Borland emits the module name again as COMENT class 0xA3 (pascal string).
  Per module we keep, per OMF segment index, an offset-addressed image
  built from LEDATA (0xA0) / LIDATA (0xA1) records, the FIXUPP (0x9C)
  patch sites (pos+span in that image), and hole (gap) positions.

NE side (targets):
  Segment ordinal 1 image + its fixup table, which TLINK 7.1 writes
  directly AFTER the segment image: WORD count, then count * 8-byte
  records [flags:1][flags2:1][soff:2][tgtA:2][tgtB:2].
  Validation (see run log): every soff < seglen; the on-disk
  `9A FF FF 00 00` far-call operand sites appear as POINTER fixups
  (flags&3==3, span 4) at operand+1; 435*8+2 bytes exactly bridge
  seg1 image end -> next segment start in HH16.EXE.
  span by flags&3: 0=LOBYTE 1, 1=OFFSET16 2, 2=BASE 2, 3=POINTER 4.

Matcher: index the target by 8-grams with no fixup-relocated byte; seed
placements from the module's fixup/hole-free 8-grams; extend both
directions allowing inequality only where either side is a wildcard
(NE-relocated target byte, FIXUPP-patched or hole module byte).
Coverage = union of placements, longest-hard-match paints first.
"""
import argparse
import os
import re
import struct
from collections import Counter, defaultdict

# FIXUPP location type -> patch span
LOC_SPAN = {0: 1, 1: 2, 2: 2, 3: 4, 4: 1, 5: 4, 9: 4, 13: 6}
# NE flags&3 -> span
NE_SPAN = {0: 1, 1: 2, 2: 2, 3: 4}
NG = 8  # n-gram seed width


# ---------------------------------------------------------------- OMF side

def expand_lidata(buf, law):
    """Expand LIDATA iterated blocks. Block = [repeat:2][blockcount:2].
    blockcount>0 -> that many nested blocks follow; their concatenation is
    emitted `repeat` times. blockcount==0 -> leaf content; law 'len':
    content is `repeat` bytes emitted once; law 'byte': content is 1 byte
    emitted `repeat` times. Returns bytes or None if law doesn't fit."""
    ok = True

    def block(p, end):
        nonlocal ok
        if p + 4 > end:
            ok = False
            return b""
        rep, bc = struct.unpack_from("<HH", buf, p)
        p += 4
        if bc == 0:
            if law == "len":
                if p + rep > end:
                    ok = False
                    return b""
                return bytes(buf[p:p + rep])
            if p + 1 > end:
                ok = False
                return b""
            return bytes([buf[p]]) * rep
        pieces = []
        for _ in range(bc):
            b = block(p, end)
            if not ok:
                return b""
            pieces.append(b)
        return b"".join(pieces) * rep

    res = block(0, len(buf))
    return bytes(res) if (ok and res) else None


def parse_lib(path):
    """Parse a TLIB library (0xF0 header pseudo-record + module streams) or a
    bare OMF object file (.OBJ = one module, THEADR..MODEND)."""
    d = open(path, "rb").read()
    notes = Counter()
    modules, cur = [], None
    lidata_law = Counter()
    if d[0] == 0xF0:
        hlen = struct.unpack_from("<H", d, 1)[0]
        notes["lib_page_size"] = struct.unpack_from("<H", d, 3)[0]
        i = 3 + hlen
    else:
        i = 0  # bare .OBJ
    stop = i

    def close():
        nonlocal cur
        if cur is not None:
            modules.append(cur)
            cur = None

    while i + 3 <= len(d):
        t = d[i]
        if t == 0x00 and cur is None:
            j = i
            while j < len(d) and d[j] == 0:
                j += 1
            notes["inter_module_zero_pad_runs"] += 1
            i = j
            continue
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if ln == 0 or i + 3 + ln > len(d):
            break
        content = d[i + 3:i + 3 + ln - 1]  # checksum = last byte of length
        if t == 0x80:  # THEADR
            close()
            nl = content[0]
            cur = dict(idx=len(modules), name=content[1:1 + nl].decode("latin1"),
                       pubs=[], segs=defaultdict(bytearray),
                       wild=defaultdict(set), extents=defaultdict(list),
                       nbytes=0, last_data=None, lib=os.path.basename(path))
        elif t in (0x8A, 0x8B):  # MODEND
            close()
        elif cur is None:
            notes["records_before_first_THEADR_skipped"] += 1
        elif t == 0x88:  # COMENT [flags][class][data]; class 0xA3 = module name
            if len(content) >= 3 and content[1] == 0xA3 and content[2] >= 1:
                nl = content[2]
                cur["name"] = content[3:3 + nl].decode("latin1")
        elif t == 0x90:  # PUBDEF (Borland): [grp][seg][frame if seg==0] then
            # entries {namelen, name, off WORD, type BYTE} — offset FOLLOWS
            # the name (mirrors the Borland LEDATA/FIXUPP field order)
            if len(content) >= 2:
                seg = content[1]
                p = 2 + (2 if seg == 0 else 0)
                end = len(content)
                while p + 1 <= end:
                    nl = content[p]; p += 1
                    if p + nl + 3 > end:
                        break
                    cur["pubs"].append(content[p:p + nl].decode("latin1")); p += nl + 3
        elif t == 0xA0:  # LEDATA: Borland 16-bit: [seg BYTE][off WORD][data]
            seg = content[0]
            off = struct.unpack_from("<H", content, 1)[0]
            data = content[3:]
            cur["segs"][seg].resize(max(len(cur["segs"][seg]), off + len(data)))
            cur["segs"][seg][off:off + len(data)] = data
            cur["extents"][seg].append((off, off + len(data)))
            cur["last_data"] = (seg, off, len(data))
            cur["nbytes"] += len(data)
        elif t == 0xA1:  # LIDATA: same header layout, iterated blocks
            seg = content[0]
            off = struct.unpack_from("<H", content, 1)[0]
            data = None
            for law in ("len", "byte"):
                data = expand_lidata(content[3:], law)
                if data is not None:
                    lidata_law[law] += 1
                    break
            if data is None:
                notes["LIDATA_unexpandable_skipped"] += 1
                cur["last_data"] = None
            else:
                cur["segs"][seg].resize(max(len(cur["segs"][seg]), off + len(data)))
                cur["segs"][seg][off:off + len(data)] = data
                cur["extents"][seg].append((off, off + len(data)))
                cur["last_data"] = (seg, off, len(data))
                cur["nbytes"] += len(data)
        elif t == 0x9C:  # FIXUPP — Borland 16-bit law (established empirically,
            # see decomp/target/phase1-rtl-gate.txt): subrecord byte0:
            #   bit0=1 -> thread (1 byte); bits5-2 = location type; bit3=0 -> a
            #   2-byte target datum, bit3=1 -> 1-byte datum. Then [mpo BYTE]
            #   [fixdata] [datum]. fixdata: F=bit7, frame=bits6-4, T=bit3,
            #   targ=bits2-0; datum size keyed to frame method (5 -> 1 byte,
            #   else 2). loc>5 bytes: 1-byte flag variants, skipped.
            p = 0
            while p < len(content):
                b = content[p]
                if b & 1:  # thread
                    p += 1
                    continue
                loc = (b >> 2) & 0xF
                if loc > 5:
                    p += 1
                    continue
                if p + 3 > len(content):
                    notes["FIXUPP_truncated_skipped"] += 1
                    break
                mpo = content[p + 1]
                fd = content[p + 2]
                F, frame, T, targ = (fd >> 7) & 1, (fd >> 4) & 7, (fd >> 3) & 1, fd & 7
                span = LOC_SPAN.get(loc)
                last = cur["last_data"]
                if span is None:
                    notes[f"FIXUPP_loc{loc}_ignored"] += 1
                elif last is None:
                    notes["FIXUPP_without_data_record_skipped"] += 1
                else:
                    seg, off, dlen = last
                    if mpo + span > dlen:
                        notes["FIXUPP_outside_data_record_skipped"] += 1
                    else:
                        cur["wild"][seg].update(range(off + mpo, off + mpo + span))
                p += 3
                if F:
                    p += 1 if frame == 5 else 2
                if T == 0:
                    p += 1 if frame == 5 else 2
                elif targ == 3:
                    p += 2
                if p > len(content):
                    notes["FIXUPP_overrun_resync"] += 1
                    break
            if p != len(content):
                notes["FIXUPP_subrecord_tail_mismatch"] += 1
            else:
                notes["FIXUPP_ok_records"] += 1
        else:
            notes[f"OMF_type_0x{t:02x}_skipped"] += 1
        i += 3 + ln
    stop = i
    close()
    # holes = interior positions never covered by any record extent
    for m in modules:
        m["holes"] = {}
        for seg, img in m["segs"].items():
            covered = bytearray(len(img))
            for a, b in m["extents"][seg]:
                covered[a:b] = b"\x01" * (b - a)
            m["holes"][seg] = set(p for p, c in enumerate(covered) if not c)
    return modules, notes, lidata_law, stop, len(d)


# ---------------------------------------------------------------- NE side

def ne_seg_with_fixups(path, ordinal):
    d = open(path, "rb").read()
    ne = struct.unpack_from("<I", d, 0x3C)[0]
    assert d[ne:ne + 2] == b"NE", f"{path}: not NE"
    w = lambda o: struct.unpack_from("<H", d, ne + o)[0]
    cseg, segtab = w(0x1C), w(0x22)
    align = d[ne + 0x32] or 9
    assert 1 <= ordinal <= cseg, f"{path}: ordinal {ordinal} > {cseg} segs"
    sfo, slen = struct.unpack_from("<HH", d, ne + segtab + (ordinal - 1) * 8)
    soff = sfo * (1 << align)
    data = d[soff:soff + slen]
    e = soff + slen
    cnt = struct.unpack_from("<H", d, e)[0]
    recs = []
    for j in range(cnt):
        r = d[e + 2 + j * 8:e + 2 + j * 8 + 8]
        if len(r) < 8:
            break
        off = struct.unpack_from("<H", r, 2)[0]
        span = NE_SPAN.get(r[0] & 3, 2)
        if off + span <= slen:
            recs.append((off, span))
    return data, recs, cnt


# ---------------------------------------------------------------- matcher

def build_index(T, tmask):
    idx = defaultdict(list)
    for p in range(len(T) - NG + 1):
        if not any(tmask[p:p + NG]):
            idx[bytes(T[p:p + NG])].append(p)
    return idx


def match_module_seg(T, tmask, index, M, mmask):
    n, m = len(T), len(M)
    out = []
    if m < NG:
        return out
    for q in range(m - NG + 1):
        if any(mmask[q:q + NG]):
            continue
        cands = index.get(bytes(M[q:q + NG]))
        if not cands:
            continue
        for p in cands[:400]:
            tl, ql = p, q
            while tl > 0 and ql > 0 and (T[tl - 1] == M[ql - 1] or tmask[tl - 1] or mmask[ql - 1]):
                tl -= 1; ql -= 1
            tr, qr = p + NG, q + NG
            while tr < n and qr < m and (T[tr] == M[qr] or tmask[tr] or mmask[qr]):
                tr += 1; qr += 1
            if tr - tl < 16:
                continue
            hard = sum(a == b for a, b in zip(T[tl:tr], M[ql:qr]))
            out.append((tl, tr, ql, qr, hard))
    return out


def merge_placements(pls):
    """Merge overlapping placements (same module) into union ranges,
    keeping the first placement's module-side anchor and hard count."""
    pls = sorted(pls)
    merged = []
    for r in pls:
        if merged and r[0] <= merged[-1][1]:
            m = merged[-1]
            if r[1] > m[1]:
                m[1] = r[1]
                m[3] = r[3]
        else:
            merged.append(list(r))
    return merged


def ranges_from_mask(bits):
    rs, i, n = [], 0, len(bits)
    while i < n:
        if bits[i]:
            j = i
            while j < n and bits[j]:
                j += 1
            rs.append((i, j))
            i = j
        else:
            i += 1
    return rs


# ---------------------------------------------------------------- reports

def load_lst(path):
    txt = open(path, encoding="latin1").read()
    mods, cur = {}, None
    for line in txt.splitlines():
        m = re.match(r"^(\S+)\s+size = (\d+)\s*$", line)
        if m:
            cur = m.group(1)
            mods[cur] = {"size": int(m.group(2)), "blob": []}
        elif line.startswith("\t") and cur:
            mods[cur]["blob"].append(line.strip())
    return mods


def identify(modules, lst):
    blobs = {k: "  ".join(v["blob"]) for k, v in lst.items()}
    ident = {}
    for m in modules:
        if not m["pubs"]:
            continue
        scored = sorted(
            ((sum(1 for p in m["pubs"] if p in b), k) for k, b in blobs.items()),
            reverse=True)
        if scored and scored[0][0] > 0:
            ident[id(m)] = scored[0][1] + ("" if scored[0][0] == len(m["pubs"]) else "?")
    return ident


def mod_disp(modules, ident, mid):
    mod = next(mm for mm in modules if id(mm) == mid)
    nm = ident.get(mid, mod["name"] or f"anon#{mod['idx']}")
    return f"{mod['lib'].replace('.LIB','').replace('.OBJ','').lower()}:{nm}"


def run_target(tag, path, ordinal, modules, ident, out):
    data, fixups, rawcnt = ne_seg_with_fixups(path, ordinal)
    n = len(data)
    tmask = bytearray(n)
    for off, span in fixups:
        for k in range(off, min(off + span, n)):
            tmask[k] = 1
    index = build_index(data, tmask)
    owner = [None] * n
    hardmask = bytearray(n)
    per_mod = defaultdict(int)
    per_mod_hard = defaultdict(int)
    placements_by_mod = defaultdict(list)

    for m in modules:
        here = []
        for seg in sorted(m["segs"]):
            img = m["segs"][seg]
            if len(img) < NG:
                continue
            mmask = bytearray(len(img))
            for p in m["wild"].get(seg, set()):
                if p < len(img):
                    mmask[p] = 1
            for p in m["holes"].get(seg, set()):
                if p < len(img):
                    mmask[p] = 1
            for pl in match_module_seg(data, tmask, index, img, mmask):
                here.append((pl[0], pl[1], pl[2], pl[3], pl[4], seg))
        if here:
            placements_by_mod[id(m)] = merge_placements(here)

    allpl = [(r[1] - r[0], mid, r) for mid, rs in placements_by_mod.items() for r in rs]
    allpl.sort(key=lambda t: -t[0])
    for _, mid, (tl, tr, ql, qr, hard, seg) in allpl:
        img = next(mm["segs"][seg] for mm in modules if id(mm) == mid)
        fresh = [i for i in range(tl, tr) if owner[i] is None]
        if not fresh:
            continue
        for i in fresh:
            owner[i] = mid
            qi = ql + i - tl
            if not tmask[i] and qi < len(img) and data[i] == img[qi]:
                hardmask[i] = 1
        per_mod[mid] += len(fresh)
    hard = sum(hardmask)
    cov = sum(1 for o in owner if o is not None)
    uncovered = ranges_from_mask(bytearray(0 if o is not None else 1 for o in owner))

    out.append(f"\n== {tag}: {path} seg{ordinal} (len 0x{n:x}, {n}B) ==")
    out.append(f"NE fixups: {rawcnt} records ({len(fixups)} in-range) -> "
               f"{sum(tmask)} wildcard bytes")
    out.append(f"CWL coverage of seg: {cov}/{n} = {100*cov/n:.1f}%  "
               f"(hard byte-equal non-wild: {hard} = {100*hard/n:.1f}%)")
    out.append(f"uncovered: {n-cov}B in {len(uncovered)} ranges")
    top = sorted(per_mod.items(), key=lambda kv: -kv[1])[:20]
    out.append(f"top {len(top)} modules by covered target bytes:")
    for mid, c in top:
        pls = placements_by_mod[mid][:3]
        ptxt = "  ".join(f"[T:0x{tl:04x}-0x{tr:04x}<-M:0x{ql:04x} hard={hard}]"
                         for tl, tr, ql, qr, hard, seg in pls)
        out.append(f"  {mod_disp(modules, ident, mid):22s} {c:5d}B  {ptxt}")
    out.append("uncovered ranges (largest 15):")
    for a, b in sorted(uncovered, key=lambda r: -(r[1] - r[0]))[:15]:
        out.append(f"  0x{a:04x}-0x{b:04x} ({b-a}B)")
    if len(uncovered) > 15:
        out.append(f"  ... +{len(uncovered)-15} smaller ranges")
    return dict(n=n, cov=cov, hard=hard, uncovered=uncovered, owner=owner,
                per_mod=per_mod, placements=placements_by_mod, data=data,
                tmask=tmask, fixups=fixups)


def calibration(results, modules, ident, out, lo=0x42C, hi=0x746):
    out.append(f"\n== CALIBRATION: HH16 float-scanner at seg1 0x{lo:04x}..0x{hi:04x} "
               f"({hi-lo}B, atlas: __scan_real @1000:0424) ==")
    r = results["HH16"]
    owner = r["owner"]
    owners = Counter(o for o in owner[lo:hi] if o is not None)
    out.append(f"module ownership in window: "
               f"{[(mod_disp(modules, ident, k), v) for k, v in owners.most_common(5)]} "
               f"({sum(1 for o in owner[lo:hi] if o is None)}B uncovered)")
    suspects = [m for m in modules
                if set(m["pubs"]) & {"__scanner", "__scantol", "__scan_real"}]
    for m in suspects:
        out.append(f"CWL suspect module '{m['name']}' pubs={m['pubs']} nbytes={m['nbytes']} "
                   f"segs={ {s: len(img) for s, img in m['segs'].items()} }")
    hits = []
    for mid, rs in r["placements"].items():
        for tl, tr, ql, qr, hard, seg in rs:
            if tl < hi and tr > lo:
                hits.append((max(tl, lo) - min(tr, hi), mid, (tl, tr, ql, qr, hard, seg)))
    hits.sort(key=lambda t: t[0])
    for ov, mid, (tl, tr, ql, qr, hard, seg) in hits[:6]:
        out.append(f"placement overlap: {mod_disp(modules, ident, mid)} "
                   f"[T:0x{tl:04x}-0x{tr:04x}<-M:0x{ql:04x} hard={hard}]")
    if hits and hits[0][0] == 0:
        out.append("=> window fully covered by CWL placements (list above).")
    win = r["data"][lo:hi]
    mod = next((m for m in suspects if "__scanner" in m["pubs"]), None)
    if mod is not None:
        img = mod["segs"][min(mod["segs"])]
        out.append(f"byte-diff: target[0x{lo:04x}:0x{hi:04x}] ({len(win)}B) vs "
                   f"CWL '{mod['name']}' image ({len(img)}B, image starts at its own 0):")
        n = min(len(win), len(img))
        same = sum(1 for k in range(n) if win[k] == img[k])
        divs = [k for k in range(n) if win[k] != img[k]]
        out.append(f"  aligned-at-0: same {same}/{n} = {100*same/n:.1f}%; "
                   f"first divergences: " + ", ".join(
                       f"+0x{k:03x}(abs 0x{lo+k:04x}) {win[k]:02x}!={img[k]:02x}"
                       for k in divs[:10]))
        best = (0, 0)
        for a in range(0, len(win) - 32):
            s = sum(1 for x, y in zip(win[a:a + 64], img[a:a + 64]) if x == y)
            if s > best[0]:
                best = (s, a)
        out.append(f"  best 64B window: {best[0]}/64 bytes equal at +0x{best[1]:x}")
        # how much of the cwl scanner module placed anywhere in seg1?
        for mid, rs in r["placements"].items():
            m2 = next(mm for mm in modules if id(mm) == mid)
            if m2 is mod:
                for tl, tr, ql, qr, hard, seg in rs:
                    out.append(f"  '{mod['name']}' placement in seg1: "
                               f"T:0x{tl:04x}-0x{tr:04x}<-M:0x{ql:04x} hard={hard} "
                               f"({100*hard/(tr-tl):.0f}% of placed span hard-equal)")


def family_fingerprint(tag, r, modules, ident, out):
    """Classify placements: byte-identical (modulo relocs) vs drifted vs
    different — the version verdict evidence."""
    ident_b = drift_b = diff_b = 0
    idn = drn = dfn = 0
    detail = []
    for mid, rs in r["placements"].items():
        m = next(mm for mm in modules if id(mm) == mid)
        img_all = b"".join(m["segs"][s] for s in sorted(m["segs"]))
        for tl, tr, ql, qr, hard, seg in rs:
            ln = tr - tl
            if ln < 64:
                continue
            ratio = hard / ln
            if ratio >= 0.97:
                ident_b += ln; idn += 1
            elif ratio >= 0.5:
                drift_b += ln; drn += 1
                detail.append((ratio, ln, mod_disp(modules, ident, mid),
                               f"T:0x{tl:04x}-0x{tr:04x}"))
            else:
                diff_b += ln; dfn += 1
                detail.append((ratio, ln, mod_disp(modules, ident, mid),
                               f"T:0x{tl:04x}-0x{tr:04x}"))
    out.append(f"\n== FAMILY FINGERPRINT {tag} ==")
    out.append(f"placements >=64B: identical(<3% byte delta, modulo relocs): "
               f"{idn} covering {ident_b}B;  drifted(50-97%): {drn} / {drift_b}B; "
               f"  diverged(<50% hard): {dfn} / {diff_b}B")
    detail.sort(key=lambda t: (t[0], -t[1]))
    if detail:
        out.append("drifted/diverged functions (ratio, span, module, target range):")
        for ratio, ln, nm, rng in detail[:24]:
            out.append(f"  {ratio:5.2f} {ln:5d}B  {nm:20s} {rng}")


def verdict(results, out, need=75.0):
    out.append("\n== VERDICT ==")
    okall = True
    for tag, r in results.items():
        pct = 100 * r["cov"] / r["n"]
        ok = pct >= need
        okall &= ok
        out.append(f"  {tag}: coverage {pct:.1f}% (hard {100*r['hard']/r['n']:.1f}%) "
                   f"-> {'>=75% PASS' if ok else 'BELOW 75%'}")
    if okall:
        out.append("=> 'BC++ 4.52 RTL = the targets' RTL family' (PASS)")
    else:
        out.append("=> partial/divergent; see per-target uncovered ranges and "
                   "calibration for the divergent functions.")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lib", action="append", default=None,
                    help="OMF .LIB/.OBJ to match (repeatable; defaults to the "
                         "BC++ 4.52 Windows-large tuple CWL+MATHWL+C0WL)")
    ap.add_argument("--lst", default=os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/CWL.LST"))
    ap.add_argument("--log", default="decomp/target/phase1-rtl-gate.txt")
    ap.add_argument("--target", action="append", default=None,
                    help="TAG:PATH:ORD (repeatable)")
    a = ap.parse_args()
    LIBD = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BORLAND/LIB")
    libs = a.lib or [f"{LIBD}/CWL.LIB", f"{LIBD}/MATHWL.LIB", f"{LIBD}/C0WL.OBJ"]
    targets = a.target or ["HH16:iso_extract/HH16.EXE:1",
                           "UNLOCK:iso_extract/UNLOCK.EXE:1",
                           "MAIN16:iso_extract/MAIN16.DLL:1"]
    out = ["phase-1 RTL gate: BC++ 4.52 OMF libraries vs target NE seg-1",
           f"libs: {', '.join(os.path.basename(x) for x in libs)}"]
    modules, notes, lidata_law, stop, fsize = [], Counter(), Counter(), 0, 0
    for lp in libs:
        ms, nt, lw, stp, fs = parse_lib(lp)
        tag = os.path.basename(lp)
        modules.extend(ms)
        out.append(f"lib {tag}: modules={len(ms)} data_bytes={sum(m['nbytes'] for m in ms)} "
                   f"walked=0x{stp:x}/0x{fs:x} notes={dict(nt)}")
        notes.update(nt)
        lidata_law.update(lw)
        stop += stp; fsize += fs
    ident = {}
    if os.path.exists(a.lst):
        lst = load_lst(a.lst)
        ident = identify(modules, lst)
        out.append(f"CWL.LST: {len(lst)} entries; modules identified via publics: {len(ident)}")
        both = [(lst[ident[id(m)]]["size"], m["nbytes"]) for m in modules
                if id(m) in ident and "?" not in ident[id(m)]]
        if both:
            agree = sum(1 for s, b in both if s == b)
            out.append(f"name mapping validation: LST size == walked data bytes for "
                       f"{agree}/{len(both)} modules")
    else:
        out.append(f"CWL.LST not present ({a.lst}); module names from COMENT 0xA3, "
                   f"identification by OMF publics only")
    out.append(f"total modules walked: {len(modules)}; identified by publics: {len(ident)}")
    out.append(f"OMF notes (all libs): {dict(notes)}")
    out.append(f"LIDATA expansion law: {dict(lidata_law)}")
    out.append(f"modules with data segs: {sum(1 for m in modules if m['segs'])}; "
               f"total module data bytes: {sum(m['nbytes'] for m in modules)}")
    results = {}
    for spec in targets:
        tag, path, ordn = spec.rsplit(":", 2)
        results[tag] = run_target(tag, path, int(ordn), modules, ident, out)
        family_fingerprint(tag, results[tag], modules, ident, out)
    calibration(results, modules, ident, out)
    verdict(results, out)
    log = "\n".join(out)
    print(log)
    if a.log:
        os.makedirs(os.path.dirname(a.log) or ".", exist_ok=True)
        with open(a.log, "w") as f:
            f.write(log + "\n")
        print(f"\nlog written: {a.log}")


if __name__ == "__main__":
    main()
