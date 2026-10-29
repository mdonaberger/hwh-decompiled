#!/usr/bin/env python3
"""ext53fix.py - the O53B band-TU EXTDEF rename pass.

BCC 4.52 C++ mangles `void far Name(void)` to `@Name$qv`; the corridor's
decompiler-label law is `@Name$qnv` (the TASM cell EXTDEF strings).
FIXUPP subrecords reference EXTDEFs by INDEX, not name, so renaming the
EXTDEF strings is byte-safe for LEDATA/FIXUPP and TLINK-neutral.

Usage:  python3 ext53fix.py IN.OBJ OUT.OBJ [--adj OFF:DELTA]...
        --adj OFF:DELTA  adds DELTA to the 16-bit word at code offset
            OFF.  SKIPPED when OFF carries a FIXUPP: offset-class
            fixups (loc1/fd54) are FOLDED by TLINK, which adds the
            module base to the LEDATA datum itself at link time - a
            manual adj would double-add (boot 20261029: full-link
            render 0x6c5 = 0x20d + 0x25c(adj) + 0x25c(TLINK) vs iso
            0x469).  The wired --adj rows stay in the pipeline
            unchanged; the skip is content-addressed, not arg-driven.
        --rot LO:HI[:N]  rotate the code bytes [LO,HI) left N bytes
                         (default N=1).
            BASM's si-preservation hoists the compiler's `push si` to
            fn entry; the vendor emits it after the chkstk call.  No
            control flow may cross the rotated window (self-relative
            displacements are invariant).
        --pub FROM:TO    renames the PUBDEF string FROM to TO (explicit
            map, repeatable).  The corridor public escape (readout 004):
            the cell st3 rows DD FAR PTR @Op53_02f0$qnv/@Op53_0349$qnv
            need corridor publics at 0x2f0/0x349; BCC cannot spell $qnv,
            and TASM 4.1 has NO ALIAS directive (probe falsifier: 9
            spellings x MASM+Ideal modes, all "Missing argument or <" /
            "Illegal instruction", rig obj/ALX*.LOG), so the TU's real
            publics (@fn2$quli/@fn3$qul) are renamed to the corridor
            spellings post-compile - the same string-rename law as the
            EXTDEF pass (TLINK matches EXTRNs by name).
        --pubdef NAME:OFF  synthesizes a PUBDEF record (grpidx 0, segidx
            1, given offset): the corridor names at positions BCC cannot
            place (mid-band data labels, secondary fn entries).
        --clonefix SRC:DST  clones the FIXUPP subrecord anchored at SRC
            verbatim and re-sites it at DST (e.g. the fn1 prologue
            DGROUP row cloned for fns 2/3).
        --prepend HEX   inserts the HEX bytes at LEDATA offset 0 of the
            first SEGDEF (band-leading data BCC cannot place in the code
            segment: file-scope asm lands in _DATA - measured).  Grows
            the SEGDEF len, re-splits LEDATA payloads (<=1020 B), shifts
            every FIXUPP data-record site and every PUBDEF offset by +N.
            Run FIRST in the row: later --clonefix/--pubdef/--adj args
            are FINAL (post-prepend) offsets.  Band 4 (readout 011).
        --rawfixup SITE:FD:TGT:DISP  synthesizes one fixup subrecord
            ([0x80|hi][lo][fd][tgt] + optional disp16; DISP=none for the
            4-byte form).  Band 2's a0->53 rows ride this (probe
            falsifier: no BCC/BASM/TASM form emits add=0 WITH the target
            offset).
Exit 0 = renamed/adjusted; exit 3 = nothing to rename (idempotent OK);
exit 4 = parse drift (record walk does not round-trip).
"""
import struct
import sys


def walk(d):
    """(type, body-minus-checksum, file-offset-of-body-start) records.
    OMF law (measured on BCC 4.52 + TASM 4.1 OBJs): [type][len16][body
    (len bytes, TRAILING CHECKSUM INCLUSIVE)] - the length field counts
    the checksum byte; advance = 3 + len; body reported WITHOUT it."""
    out, i = [], 0
    while i < len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        out.append((t, d[i + 3:i + 3 + ln - 1], i + 3))
        i += 3 + ln
    if i != len(d):
        raise ValueError(f"record walk overran by {len(d) - i} B")
    return out


def rename_extdef(body):
    """Rename @Name$qv -> @Name$qnv inside one EXTDEF body (checksum
    already stripped by walk(); the caller re-covers it)."""
    out = bytearray()
    j = 0
    n = 0
    while j < len(body):
        ln = body[j]
        name = body[j + 1:j + 1 + ln]
        if name.startswith(b"@") and name.endswith(b"$qv"):
            name = name[:-3] + b"$qnv"
            n += 1
        out += bytes([len(name)]) + name + b"\x00"
        j += 1 + ln + 1
    return bytes(out), n


def rename_pubdef(body, pubmap, wide=2):
    """Rename PUBDEF name strings per an explicit {from: to} map
    (checksum already stripped; base = [group idx][seg idx][frame if
    grouped], then name pairs [len][name][off], off = wide bytes)."""
    fwd = wide if wide == 4 else 2          # frame field rides gi != 0
    j = 2 + (fwd if body[0] else 0)         # skip gi + si (+ frame)
    out = bytearray(body[:j])
    n = 0
    while j < len(body):
        ln = body[j]
        name = body[j + 1:j + 1 + ln]
        key = name.decode("latin-1")
        if key in pubmap:
            name = pubmap[key].encode("latin-1")
            n += 1
        out += bytes([len(name)]) + name + body[j + 1 + ln:j + 1 + ln + wide]
        j += 1 + ln + wide
    return bytes(out), n


def shift_fixupp_sites(body, rots):
    """Re-site FIXUPP data-record offsets under rotate-left-N windows
    [lo, hi): a site s in [lo, lo+n) anchors a byte that moved RIGHT to
    s + (hi-lo-n); a site s in [lo+n, hi) anchors a byte that moved LEFT
    to s - n.  Boundary-inclusive (a site at lo anchors the byte that
    lands at hi-n; the old one-byte law is the n=1 interior case)."""
    out = bytearray()
    j = 0
    n = 0
    while j < len(body):
        b0 = body[j]
        if b0 & 0x80:
            site = ((b0 & 3) << 8) | body[j + 1]
            new = site
            for lo, hi, amt in rots:
                if lo <= site < lo + amt:
                    new = site + (hi - lo - amt)
                elif lo + amt <= site < hi:
                    new = site - amt
            if new != site:
                n += 1
                b0 = (b0 & 0xFC) | ((new >> 8) & 3)
                nb = bytes([b0, new & 0xFF]) + body[j+2:j+4]
            else:
                nb = body[j:j+4]
            out += nb
            j += 4
        else:
            out.append(b0)
            j += 1
    return bytes(out)


def main(argv):
    args = argv[1:]
    if len(args) < 2:
        print(__doc__)
        return 2
    src, dst = args[0], args[1]
    adjs = []
    rots = []
    pubmap = {}
    pubdefs = []   # (name, off) synthesized PUBDEF records
    extdefs = []   # names for synthesized EXTDEF records (appended last)
    clones = []    # (srcsite, dstsite) copy an existing subrecord, re-site it
    raws = []      # (site, loc, fd, tgtidx, disp|None) raw fixup subrecords
    prep = None    # bytes to prepend at LEDATA offset 0 (band-4 leading run)
    rest = args[2:]
    k = 0
    while k < len(rest):
        if rest[k] == "--adj" and k + 1 < len(rest):
            off, delta = rest[k + 1].split(":")
            adjs.append((int(off, 0), int(delta, 0)))
            k += 2
        elif rest[k] == "--rot" and k + 1 < len(rest):
            flds = rest[k + 1].split(":")
            amt = int(flds[2], 0) if len(flds) > 2 else 1
            rots.append((int(flds[0], 0), int(flds[1], 0), amt))
            k += 2
        elif rest[k] == "--pub" and k + 1 < len(rest):
            frm, to = rest[k + 1].split(":")
            pubmap[frm] = to
            k += 2
        elif rest[k] == "--extdef" and k + 1 < len(rest):
            extdefs.append(rest[k + 1])
            k += 2
        elif rest[k] == "--pubdef" and k + 1 < len(rest):
            name, off = rest[k + 1].rsplit(":", 1)
            pubdefs.append((name, int(off, 0)))
            k += 2
        elif rest[k] == "--prepend" and k + 1 < len(rest):
            prep = bytes.fromhex(rest[k + 1].replace(":", ""))
            k += 2
        elif rest[k] == "--clonefix" and k + 1 < len(rest):
            srcsite, dstsite = rest[k + 1].split(":")
            clones.append((int(srcsite, 0), int(dstsite, 0)))
            k += 2
        elif rest[k] == "--rawfixup" and k + 1 < len(rest):
            site, loc, fd, tgt, disp = rest[k + 1].split(":")
            raws.append((int(site, 0), int(loc, 0), int(fd, 0), int(tgt, 0),
                         None if disp.lower() == "none" else int(disp, 0) & 0xFFFF))
            k += 2
        else:
            print(f"ext53fix: bad arg {rest[k]!r}")
            return 2
    blob = bytearray(open(src, "rb").read())
    try:
        recs = walk(bytes(blob))
    except ValueError as e:
        print(f"ext53fix: {e}")
        return 4
    # pass -1: --prepend (band-4 leading data run).  Insert N bytes at
    # LEDATA offset 0 of the first SEGDEF; grow its len; shift every
    # FIXUPP data-record site and every PUBDEF offset by +N; re-split the
    # LEDATA payloads at the 1020-B record capacity; recompute all
    # touched checksums (sum(type,len16,body,cksum) == 0 mod 256).
    npre = 0
    if prep:
        n = len(prep)

        def cksum(t, body):
            ln = len(body) + 1
            return (-(t + (ln & 0xFF) + (ln >> 8) + sum(body))) & 0xFF

        leds = [b for t, b, _ in recs if t == 0xA0]
        full = bytearray()
        for b in leds:
            off = struct.unpack_from("<H", b, 1)[0]
            if len(full) != off:
                raise ValueError(f"prepend: LEDATA gap at {off:#x}")
            full += b[3:]
        full[:0] = prep
        chunks = [full[o:o + 1020] for o in range(0, len(full), 1020)]
        out = bytearray()
        segdone = leddone = False
        for t, b, fo in recs:
            rstart = fo - 3
            orig = blob[rstart:rstart + 3 + len(b) + 1]
            if t == 0x98 and not segdone:
                segdone = True
                nb = bytearray(b)
                ln = struct.unpack_from("<H", nb, 1)[0] + n
                struct.pack_into("<H", nb, 1, ln)
                b = bytes(nb)
            elif t == 0xA0 and not leddone:
                leddone = True
                o = 0
                for pay in chunks:
                    body = leds[0][:1] + struct.pack("<H", o) + pay
                    out += (bytes([0xA0]) + struct.pack("<H", len(body) + 1)
                            + body + bytes([cksum(0xA0, body)]))
                    o += len(pay)
                continue
            elif t == 0xA0:
                continue
            elif t == 0x9C:
                nb = bytearray()
                j = 0
                while j < len(b):
                    b0 = b[j]
                    if b0 & 0x80:
                        site = (((b0 & 3) << 8) | b[j + 1]) + n
                        nb += bytes([(b0 & 0xFC) | ((site >> 8) & 3), site & 0xFF]) + b[j + 2:j + 4]
                        j += 4
                    else:
                        nb.append(b0)
                        j += 1
                b = bytes(nb)
            elif t in (0x90, 0x91):
                nb = bytearray(b)
                gi = b[0]
                j = 2 + (2 if gi else 0)
                wide = 2 if t == 0x90 else 4
                while j < len(nb):
                    ln2 = nb[j]
                    p = j + 1 + ln2
                    off = int.from_bytes(nb[p:p + wide], "little") + n
                    nb[p:p + wide] = off.to_bytes(wide, "little")
                    j = p + wide
                b = bytes(nb)
            else:
                out += orig
                continue
            out += bytes([t]) + struct.pack("<H", len(b) + 1) + b + bytes([cksum(t, b)])
        blob[:] = out
        npre = 1
        print(f"ext53fix: prepended {n} B at LEDATA 0")
        try:
            recs = walk(bytes(blob))
        except ValueError as e:
            print(f"ext53fix: {e}")
            return 4
    # pass 0: FIXUPP-anchored site census (data-record offset -> loc
    # class).  Sites carrying an offset-class FIXUPP (loc1/fd54 form)
    # are TLINK-folded: the linker adds the module base to the LEDATA
    # datum at link time, so a manual --adj there double-adds.
    fixloc = {}
    for t, b, _ in recs:
        if t != 0x9C:
            continue
        j = 0
        while j < len(b):
            b0 = b[j]
            if b0 & 0x80:
                fixloc[((b0 & 3) << 8) | b[j + 1]] = (b0 >> 2) & 7
                j += 4
            else:
                j += 1
    # pass 1: LEDATA code-image fixes (original offsets; code offsets are
    # relative to the module code image = LEDATA data after the lead byte)
    nadj = nrot = nskip = 0
    for t, b, fo in recs:
        if t != 0xA0:
            continue
        base = fo + 3                 # segidx(1) + off(2); code image follows
        for off, delta in adjs:
            if off in fixloc:
                print(f"ext53fix: adj {off:#x}:{delta:#x} SKIPPED "
                      f"(fixup-anchored loc{fixloc[off]}; TLINK folds the base)")
                nskip += 1
                continue
            p = base + off
            w = struct.unpack_from("<H", blob, p)[0]
            struct.pack_into("<H", blob, p, (w + delta) & 0xFFFF)
            nadj += 1
        for lo, hi, amt in rots:
            head = blob[base + lo:base + lo + amt]
            blob[base + lo:base + hi] = blob[base + lo + amt:base + hi] + head
            nrot += 1
    # pass 1b: FIXUPP sites inside a rotated window shift by -1 (the byte
    # a site anchors moved left one slot; sites at lo and outside are
    # untouched).  Re-encode the 10-bit data-record offset (b0 bits1-0 =
    # D9-D8, next byte = D7-D0) with borrow handling.
    if rots:
        try:
            recs2 = walk(bytes(blob))
        except ValueError as e:
            print(f"ext53fix: {e}")
            return 4
        out2 = bytearray()
        for t, b, fo in recs2:
            if t == 0x9C:
                b = shift_fixupp_sites(b, rots)
            out2 += bytes([t]) + struct.pack("<H", len(b) + 1) + b + bytes([0])
        blob[:] = out2
    # pass 2: EXTDEF rename (lengths shift AFTER literal fixes)
    try:
        recs = walk(bytes(blob))
    except ValueError as e:
        print(f"ext53fix: {e}")
        return 4

    # pass 2b: FIXUPP synthesis (clones + raw subrecords).  Subrecords are
    # appended to the LAST FIXUPP record.  A clone copies the template
    # subrecord verbatim and re-sites it; a raw subrecord is emitted as
    # [0x80|hi][lo][fd][tgtidx] (+ [disp-lo][disp-hi] when disp given).
    nfix = 0
    if clones or raws:
        fixidx = max(i for i, (t, b, _) in enumerate(recs) if t == 0x9C)
        body = bytearray(recs[fixidx][1])
        # Insert point: keep the record's DESCENDING site order (TLINK
        # law, measured 20261029: out-of-order sites = "General error").
        at = len(body)
        for j in range(0, len(body), 1):
            b0 = body[j]
            if not (b0 & 0x80):
                continue
            site = ((b0 & 3) << 8) | body[j + 1]
            at = j + (5 if body[j + 2] == 0x14 else 4)
            if all(s < site for s, *_ in [(c[0],) for c in clones] + [(r[0],) for r in raws]):
                break
        insert = bytearray()
        for srcsite, dstsite in clones:
            j = 0
            while j < len(body):
                b0 = body[j]
                if not (b0 & 0x80):
                    j += 1
                    continue
                site = ((b0 & 3) << 8) | body[j + 1]
                if site == srcsite:
                    # fd 0x14 rows (BCC -WD prologue DGROUP rows) are
                    # 5 bytes: [b0][site][14][tgt][02] - the trailing
                    # 0x02 is part of the row (B1-final law: B1's 4
                    # prologue rows each carry it).  Dropping it is
                    # TLINK-fatal (band-2 bisect, readout 006).
                    ln = 5 if body[j + 2] == 0x14 else 4
                    sub = bytearray(body[j:j + ln])
                    sub[0] = (sub[0] & 0xFC) | ((dstsite >> 8) & 3)
                    sub[1] = dstsite & 0xFF
                    insert += sub
                    nfix += 1
                    break
                j += 4
            else:
                print(f"ext53fix: clonefix src site {srcsite:#x} not found")
                return 4
        for site, loc, fd, tgtidx, disp in raws:
            # b0 = 0x80 | loc<<2 | mpo bits 9-8 (gate law: loc = (b0>>2)&0xF)
            sub = bytearray([0x80 | (loc << 2) | ((site >> 8) & 3),
                             site & 0xFF, fd, tgtidx])
            if disp is not None:
                sub += struct.pack("<H", disp)
            insert += sub
            nfix += 1
        body[at:at] = insert
        recs[fixidx] = (recs[fixidx][0], bytes(body), recs[fixidx][2])

    # pass 2b2: EXTDEF synthesis.  EXTDEF records: [len][name][typeidx=0];
    # inserted AFTER the last existing EXTDEF record so the new indices =
    # count+1, count+2, ... (fixup targets can reference them literally).
    nextdef = []
    if extdefs:
        last = max(i for i, (t, b, _) in enumerate(recs) if t == 0x8C)
        cnt = 0
        j = 0
        while j < len(recs[last][1]):
            cnt += 1
            j += 1 + recs[last][1][j] + 1
        newext = []
        for name in extdefs:
            nb = name.encode("latin1")
            newext.append((0x8C, bytes([len(nb)]) + nb + b"\x00", 0))
        recs[last+1:last+1] = newext
        nextdef = list(range(cnt + 1, cnt + 1 + len(extdefs)))
        print(f"ext53fix: extdef synth {list(zip(extdefs, nextdef))}")

    # pass 2c: PUBDEF synthesis (records appended before the MODEND).
    # Shape mirrors the ecosystem records: [grpidx=0][segidx=1][len][name]
    # [off16]; checksum = negated byte sum per the walk law.
    npubdef = 0
    if pubdefs:
        newrecs = []
        for name, off in pubdefs:
            nb = name.encode("latin1")
            # ecosystem shape (B1-final law): grp, seg, len, name, off16,
            # trailing TYPE-INDEX byte, cksum
            body = (bytes([0x00, 0x01, len(nb)]) + nb +
                    struct.pack("<H", off) + b"\x00")
            newrecs.append((0x90, body, 0))
            npubdef += 1
        for i, (t, b, _) in enumerate(recs):
            if t in (0x8A, 0x8B):     # MODEND/MODEND
                recs[i:i] = newrecs
                break
        else:
            recs.extend(newrecs)

    out = bytearray()
    total = 0
    npub = 0
    for t, b, _ in recs:
        ck = 0
        if t == 0x8C:
            old = b
            b, n = rename_extdef(b)
            total += n
            # recompute the checksum: sum(type,len,body,cksum) == 0 mod 256
            ln = len(b) + 1
            ck = (-(t + (ln & 0xFF) + (ln >> 8) + sum(b))) & 0xFF
        elif t in (0x90, 0x91) and pubmap:
            b, n = rename_pubdef(b, pubmap, wide=2 if t == 0x90 else 4)
            npub += n
            if n:
                ln = len(b) + 1
                ck = (-(t + (ln & 0xFF) + (ln >> 8) + sum(b))) & 0xFF
            else:
                ln = len(b) + 1
        else:
            ln = len(b) + 1
        out += bytes([t]) + struct.pack("<H", ln) + b + bytes([ck])
    open(dst, "wb").write(bytes(out))
    print(f"ext53fix: {total} extdef rename(s), {npub} pubdef rename(s), "
          f"{nadj} disp rebase(s), {nrot} rotate(s), {nskip} fixup-anchored skip(s), "
          f"{nfix} fixup synth(s), {npubdef} pubdef synth(s), {npre} prepend(s)")
    return 0 if (total or npub or nadj or nrot or nskip or nfix or npubdef or npre) else 3


if __name__ == "__main__":
    sys.exit(main(sys.argv))
