#!/usr/bin/env python3
"""st2_sidecar.py - the BandDrift43 st2/st3 seat injector (host-side, post-TASM).

The 117-band drift classes are NOT TASM-emit-able (TASM's own renders lose to
TLINK: OFFSET-of-external folds statically to a baked constant; MOV/DW SEG
renders the masked 00 00 image (class E needs 00 00 but TASM writes ff ff) or
the ff ff image (class A needs ff ff); and the same-segment far-call fold
rewrites `9a` idioms and drops the record).  Per the 111/113 sidecar law the
seats are authored as iso-verbatim DB literals in the stems and the NE-plane
records ride host-side FIXUPP subrecords injected AFTER TASM, BEFORE TLINK.

Manifest (decomp/skel43/st2_sites.json): {stem: {side, seg, lo, sites:
[{off, rel, name, cls}]}} with cls:
  a  loc=2 (BASE), fd=0x56 (EXTDEF, P=1) + 1-B idx, no disp
     -> NE `02 00 soff <seg> <targoff>`, img ff ff kept; NE P bit = 1 where
        the vendor record carries P=0 (1-bit informational residual, parked)
  e  loc=2 (BASE), fd=0x52 (EXTDEF + 16-bit disp 0x0000)
     -> NE `02 00 01 02 04 <seg> <targoff>`, img 00 00 kept (iso-true)
  (class b - the same-seg far-call records - is NOT injectable: TLINK71's
   fold rewrites the image and drops the record; those seats ride as
   iso-verbatim DB literals in the stems, parked - readout 117 §b.)

Subrecord form (the 111 law bit-6 SET): b0 = 0xC0 | (loc << 2) | ((mpo >> 8) & 3),
then mpo_lo, fd, datum(s).  EXTDEF reuse: an existing module EXTDEF of the same
name keeps its 1-B cumulative index (the 111 law); else one EXTDEF record is
appended before the first LEDATA (the fp_sidecar law).

Self-check re-parses the rewritten OBJ and asserts every site surfaces at
led_off + mpo with the expected loc/fd.
"""
import argparse, json, os, struct, sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                "..", "skel27"))
import obj_gate  # noqa: F401  (parse_obj parity with the st5 port)

REC_FIXUPP = 0x9C
REC_EXTDEF = 0x8C
REC_LEDATA = 0xA0
LOCS = {"a": 2, "e": 2, "b": 3, "f": 3}


def enc_for(cls, variant):
    """The rig-measured render laws (probe117, 2026-10-28):
      a (loc2 BASE, NE `02 00 soff <seg> <targoff>`, img ff ff kept):
         fd=0x56 (EXTDEF, P=1) + 1-B idx, NO disp - renders NE t2 = the
         EXTDEF's public offset (== iso t2) with the NE P bit set where the
         vendor record carries P=0; the f2 bit is informational for BASE
         fixups (the loader consumes the frame word only) - the residual
         1-bit tuple delta is parked (the fd54+disp variant overflows).
      e (loc2 BASE, NE `02 00 01 02 04 <seg> <off>`, img 00 00 kept):
         fd=0x52 (EXTDEF, P=0) + 1-B idx + 16-B disp 0x0000 - the EXTDEF+disp
         form; renders NE P=1 with the public offset in the target word.
      b (loc3 POINTER, NE `03 00 soff <seg> <off>`, img 9a ff ff 00 00 kept):
         fd=0x56 (EXTDEF, P=1) + 1-B idx, NO disp - TASM's own far-call shape;
         soff = the 9a + 1 (the offset WORD position, iso record placement).
         Injected records are NOT same-seg folded (probe117 b* evidence)."""
    return {"a": (0x56, 0, 0), "e": (0x52, 1, 0), "b": (0x56, 0, 0),
            "f": (0x50, 0, 0)}[cls]


def parse_records(data):
    recs, i = [], 0
    while i < len(data):
        t = data[i]
        ln = struct.unpack_from("<H", data, i + 1)[0]
        recs.append([t, data[i + 3:i + 3 + ln - 1]])
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    assert i == len(data), "trailing bytes after MODEND"
    return recs


def emit_records(recs):
    out = bytearray()
    for t, body in recs:
        chk = (-sum(body)) & 0xFF
        out += bytes([t]) + struct.pack("<H", len(body) + 1) + body + bytes([chk])
    return bytes(out)


def extdef_names(body):
    names, p = [], 0
    while p < len(body):
        n = body[p]
        names.append(body[p + 1:p + 1 + n].decode("latin1"))
        p += 1 + n + 1
    return names


def walk_fixupps(recs):
    """yield (loc, fd, mpo_abs_hint) for every existing FIXUPP subrecord."""
    for t, body in recs:
        if t != REC_FIXUPP:
            continue
        q = 0
        while q < len(body):
            b0 = body[q]
            if not (b0 & 0x80):
                q += 1
                continue
            loc = (b0 >> 2) & 0xF
            if q + 3 > len(body):
                break
            fd = body[q + 2]
            F, frame = (fd >> 7) & 1, (fd >> 4) & 7
            T, targ = (fd >> 3) & 1, fd & 7
            q += 3
            if F:
                if frame == 3:
                    q += 2
                elif frame not in (4, 5):
                    _d, q = obj_gate._rd_idx(body, q)
            if T == 0:
                _d, q = obj_gate._rd_idx(body, q)
            elif (targ & 3) == 3:
                q += 2
            else:
                q += 1
            yield loc, fd


def seat_mpo(s):
    """fixup site: class b anchors at the offset WORD (9a + 1), others at rel."""
    return s["rel"] + 1 if s["cls"] == "b" else s["rel"]


def existing_seats(data):
    """set of (loc, fd, abspos) for every FIXUPP subrecord (exact walk); the
    subrecord mpo anchors to the immediately preceding LEDATA record."""
    out = set()
    cur_led = 0
    for t, body in parse_records(data):
        if t == REC_LEDATA:
            cur_led = struct.unpack_from("<H", body, 1)[0]
            continue
        if t != REC_FIXUPP:
            continue
        q = 0
        while q < len(body):
            b0 = body[q]
            if not (b0 & 0x80):
                q += 1
                continue
            loc = (b0 >> 2) & 0xF
            if q + 3 > len(body):
                break
            mpo = ((b0 & 3) << 8) | body[q + 1]
            fd = body[q + 2]
            F, frame = (fd >> 7) & 1, (fd >> 4) & 7
            T, P, targ = (fd >> 3) & 1, (fd >> 2) & 1, fd & 3
            q += 3
            if F:
                if frame == 3:
                    q += 2
                elif frame not in (4, 5):
                    q += 1
            # the measured TLINK/TASM dialect (probe117 + the 111 fd52 law):
            # the 16-bit displacement field rides ONLY fd=0x52, regardless of
            # the P bit; fd54/fd56 datums are index-only
            if targ in (0, 1, 2):
                _d, q = obj_gate._rd_idx(body, q)
                if fd in (0x50, 0x52, 0x54):
                    q += 2
            else:
                q += 2
                if fd in (0x52, 0x54):
                    q += 2
            out.add((loc, fd, cur_led + mpo))
    return out


def inject(data, sites, variant):
    """sites: [{rel, name, cls}] cell-relative; returns (newdata, n, idx)."""
    recs = parse_records(data)
    have = []
    nsegdef = 0
    for t, body in recs:
        if t == REC_EXTDEF:
            have += extdef_names(body)
        if t in (0x98, 0x74, 0x75):
            nsegdef += 1
    idx = {}
    newnames = []
    for s in sites:
        if s["name"] in have:
            idx[s["name"]] = have.index(s["name"]) + 1
        elif s["name"] not in idx:
            idx[s["name"]] = len(have) + len(newnames) + 1
            newnames.append(s["name"])
    # per-site idempotence (the fp/x skip law): every seat already carrying its
    # (loc, fd, mpo) subrecord = module done
    ex = existing_seats(data)
    todo = []
    for s in sites:
        fd, _disp, segd = enc_for(s["cls"], variant)
        loc = LOCS[s["cls"]]
        if (loc, fd, seat_mpo(s)) in ex:
            continue
        todo.append(s)
    if not todo:
        return data, 0, idx
    if any(enc_for(s["cls"], variant)[2] for s in todo) and nsegdef != 1:
        raise SystemExit(f"class-a seat but module has {nsegdef} SEGDEFs")
    if newnames:
        body = bytearray()
        for nm in newnames:
            nb = nm.encode("latin1")
            body += bytes([len(nb)]) + nb + b"\x00"
        li = next(i for i, (t, _b) in enumerate(recs) if t == REC_LEDATA)
        recs.insert(li, [REC_EXTDEF, bytes(body)])
    spans = [(struct.unpack_from("<H", b, 1)[0], len(b) - 3)
             for t, b in recs if t == REC_LEDATA]
    byled = {}
    for s in todo:
        mpo_abs = seat_mpo(s)
        for k, (off, dlen) in enumerate(spans):
            if off <= mpo_abs < off + dlen:
                byled.setdefault(k, []).append(s)
                break
        else:
            raise SystemExit(f"st2 site rel 0x{s['rel']:x} outside any LEDATA")
    for k, ss in sorted(byled.items(), reverse=True):
        li = [i for i, (t, b) in enumerate(recs) if t == REC_LEDATA][k]
        subs = bytearray()
        for s in sorted(ss, key=lambda x: seat_mpo(x)):
            mpo = seat_mpo(s) - spans[k][0]
            loc = LOCS[s["cls"]]
            fd, disp, segd = enc_for(s["cls"], variant)
            if mpo > 0x3FF:
                raise SystemExit("mpo overflow")
            b0 = 0xC0 | (loc << 2) | ((mpo >> 8) & 3)
            subs += bytes([b0, mpo & 0xFF, fd])
            if segd:
                # class a: the disp = the target symbol's segment offset =
                # the name hex (the @OpN_off naming law, the iso t2 word)
                import re as _re
                mm = _re.match(r"@Op\d+_([0-9a-fA-F]+)\$", s["name"])
                if not mm:
                    raise SystemExit(f"class-a name not hex-offset: {s['name']}")
                d = int(mm.group(1), 16)
                subs += bytes([0x01, d & 0xFF, (d >> 8) & 0xFF])
            elif s["cls"] == "f":
                # BandRec43-002 G2: self-seg POINTER (the iso same-seg far-call
                # form, boot-#24 law): target = the module's own SEGDEF, disp16
                # = the target offset in that segment (the name hex law).
                import re as _re
                mm = _re.match(r"@Op\d+_([0-9a-fA-F]+)\$", s["name"])
                if not mm:
                    raise SystemExit(f"class-f name not hex-offset: {s['name']}")
                d = int(mm.group(1), 16)
                subs += bytes([spans and 1 or 1, d & 0xFF, (d >> 8) & 0xFF])
            else:
                subs += obj_gate.omf_idx(idx[s["name"]])
                if disp:
                    subs += b"\x00\x00"
        recs.insert(li + 1, [REC_FIXUPP, bytes(subs)])
    return emit_records(recs), len(todo), idx


def selfcheck(data, sites, idx, variant):
    """every injected seat must surface as its (loc, fd, mpo) subrecord."""
    ex = existing_seats(data)
    miss = []
    for s in sites:
        fd, _d, _g = enc_for(s["cls"], variant)
        if (LOCS[s["cls"]], fd, seat_mpo(s)) not in ex:
            miss.append(hex(s["rel"]))
    if miss:
        raise SystemExit(f"self-check MISS: {miss}")
    return len(sites)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--work", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--manifest", default=os.path.join(
        os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
        "skel43", "st2_sites.json"))
    args = ap.parse_args()
    man = json.load(open(args.manifest))
    tot = done = 0
    for stem, v in sorted(man.items()):
        path = os.path.join(args.work, stem[:-4] + ".OBJ")
        if not os.path.exists(path):
            continue
        data = open(path, "rb").read()
        new, n, idx = inject(data, v["sites"], None)
        if n == 0:
            done += 1
            continue
        open(path, "wb").write(new)
        selfcheck(new, v["sites"], idx, None)
        tot += n
    print(f"st2 sidecar total: {tot} (skip-done modules: {done})")


if __name__ == "__main__":
    main()
