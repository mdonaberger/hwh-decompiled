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
            DGROUP row cloned for fns 2/3).  Also carries SRC's LEDATA
            datum word to DST: the fd14 DGROUP fold is (grpseg,
            grp_base + datum AT the site), so a clone whose site holds
            a different word renders datum-shifted (boot-27/28 -1
            class, readout 014; byte-neutral when the words already
            match, band 2).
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
        --mfixup SITE:LOC:FD:TGT:DISP  the same synthesis with b0 bit6
            (0x40, the M-bit) SET - the shape TASM/BCC carry on every
            real row they emit (band-8 census: 0xC8 loc2 / 0xCC loc3 /
            0xD4 loc5).  Band 8's push-seg a1 rows (loc2 fd56 -> the
            EXTDEF's seg/offset pair) and the SCOPY@ DD row (loc3 fd56;
            the @-name is unspellable in C, so the EXTDEF rides --extdef
            synth) ride this.  Run order within the row is free; sites
            are FINAL offsets (post-prepend/trim).
        --trim N  cuts N bytes off the END of the first SEGDEF's LEDATA
            image and shrinks the SEGDEF len (the mirror of --prepend).
            Band 8's data-ender tail: bands b5/b8/b10 end mid-table, so
            the C -WD epilogue compiles in past the band end and the
            trim removes it.  Every FIXUPP site and PUBDEF offset must
            sit below the new length (rc 4 otherwise).  Run FIRST in the
            row: later --clonefix/--pubdef/--datum args are FINAL
            (in-band) offsets.  Band 8 (readout 017).
        --datum SITE:WORD  sets the 16-bit LEDATA word at an explicit
            fixup site (repeatable).  Band 10's iso rows fold words BCC
            never emits: the late-module DGROUP rows render grp_base +
            0x430 (57:3cfc = 0x38cc + 0x430, bands 9/10 census) and the
            a0->53 rows fold datum = target + site + 2 (band-2
            inverse-datum law).  TU bytes stay iso-verbatim (ffff
            placeholders); the auto prologue row emits 0000; clonefix's
            carry copies the source word - this pass overrides the word
            at FINAL offsets AFTER clonefix/rawfixup.  LEDATA-plane
            only: the NE image word parks ff ff regardless of datum
            (readout 014 fold law).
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
    mfixes = []    # (site, loc, fd, tgtidx, disp|None) M-bit fixup subrecords
                   # (band-8: b0 bit6 SET - the loc2-M1 a1/push-seg and the
                   # loc3 DD shapes TASM/BCC themselves emit; --rawfixup
                   # stays bit6-clear for the landed B1-B4/B6 rows)
    datums = []    # (site, word) explicit LEDATA word overrides (--datum)
    prep = None    # bytes to prepend at LEDATA offset 0 (band-4 leading run)
    trim = None    # bytes to cut off the segment tail (band-8 data-ender)
    segalign = None  # SEGDEF A-field override (band-5 odd-start slot law)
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
        elif rest[k] == "--datum" and k + 1 < len(rest):
            site, word = rest[k + 1].split(":")
            datums.append((int(site, 0), int(word, 0) & 0xFFFF))
            k += 2
        elif rest[k] == "--prepend" and k + 1 < len(rest):
            prep = bytes.fromhex(rest[k + 1].replace(":", ""))
            k += 2
        elif rest[k] == "--segalign" and k + 1 < len(rest):
            segalign = int(rest[k + 1], 0)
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
        elif rest[k] == "--mfixup" and k + 1 < len(rest):
            site, loc, fd, tgt, disp = rest[k + 1].split(":")
            mfixes.append((int(site, 0), int(loc, 0), int(fd, 0), int(tgt, 0),
                           None if disp.lower() == "none" else int(disp, 0) & 0xFFFF))
            k += 2
        elif rest[k] == "--trim" and k + 1 < len(rest):
            trim = int(rest[k + 1], 0)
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
    # pass -2: --segalign A (band-5 odd-start slot law, readout 012).
    # BCC emits the SEGDEF A-field = WORD (attr 0x48) for every -zC TU;
    # the vendor cells for odd-offset slots carry BYTE (attr 0x28:
    # O53_06FB@0x6fb, O53_10A5@0x10a5, O53_19B9@0x19b9).  TLINK pads a
    # WORD-aligned module landing at an odd chain offset (+1 B, smearing
    # every downstream module: chain 7385 vs 7383).  Patch the first
    # SEGDEF's A-field; no length, site, or offset moves.
    nsegalign = 0
    if segalign is not None:
        segdone = False
        out = bytearray()
        for t, b, fo in recs:
            if t == 0x98 and not segdone:
                segdone = True
                nb = bytearray(b)
                nb[0] = (nb[0] & 0x1F) | ((segalign & 7) << 5)
                b = bytes(nb)
                nsegalign = 1
            ln = len(b) + 1
            ck = (-(t + (ln & 0xFF) + (ln >> 8) + sum(b))) & 0xFF
            out += bytes([t]) + struct.pack("<H", ln) + b + bytes([ck])
        blob[:] = out
        print(f"ext53fix: segalign A-field -> {segalign}")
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
    # pass -1b: --trim N (band-8 data-ender tail).  Cuts N bytes off the
    # END of the first SEGDEF's LEDATA image and shrinks the SEGDEF len
    # (the mirror of --prepend: bands whose iso slice ends mid-table have
    # no fn tail for the C -WD epilogue to land on - the TU compiles to
    # band+4 and the trailing epilogue is trimmed).  Every FIXUPP site
    # and PUBDEF offset must sit below the new length (else rc 4 - a site
    # in the trim window would dangle).  Run BEFORE clonefix/rawfixup/
    # datum/pubdef: those args are FINAL offsets and all land in-band.
    ntrim = 0
    if trim:
        n = trim
        leds = [b for t, b, _ in recs if t == 0xA0]

        def cksum(t, body):
            ln = len(body) + 1
            return (-(t + (ln & 0xFF) + (ln >> 8) + sum(body))) & 0xFF

        full = bytearray()
        for b in leds:
            off = struct.unpack_from("<H", b, 1)[0]
            if len(full) != off:
                raise ValueError(f"trim: LEDATA gap at {off:#x}")
            full += b[3:]
        if len(full) <= n:
            print(f"ext53fix: trim {n} exceeds LEDATA {len(full)}")
            return 4
        newlen = len(full) - n
        for t, b, _ in recs:
            if t == 0x9C:
                j = 0
                while j < len(b):
                    b0 = b[j]
                    if not (b0 & 0x80):
                        j += 1
                        continue
                    site = ((b0 & 3) << 8) | b[j + 1]
                    if site >= newlen:
                        print(f"ext53fix: trim would strand fixup site "
                              f"{site:#x} (newlen {newlen:#x})")
                        return 4
                    j += 5 if b[j + 2] == 0x14 else 4
            elif t in (0x90, 0x91):
                gi = b[0]
                j = 2 + (2 if gi else 0)
                wide = 2 if t == 0x90 else 4
                while j < len(b):
                    ln2 = b[j]
                    p = j + 1 + ln2
                    off = int.from_bytes(b[p:p + wide], "little")
                    if off >= newlen:
                        print(f"ext53fix: trim would strand PUBDEF off "
                              f"{off:#x} (newlen {newlen:#x})")
                        return 4
                    j = p + wide
        del full[newlen:]
        chunks = [full[o:o + 1020] for o in range(0, len(full), 1020)]
        out = bytearray()
        segdone = leddone = False
        for t, b, fo in recs:
            rstart = fo - 3
            orig = blob[rstart:rstart + 3 + len(b) + 1]
            if t == 0x98 and not segdone:
                segdone = True
                nb = bytearray(b)
                ln = struct.unpack_from("<H", nb, 1)[0] - n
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
            else:
                out += orig
                continue
            out += bytes([t]) + struct.pack("<H", len(b) + 1) + b + bytes([cksum(t, b)])
        blob[:] = out
        ntrim = 1
        print(f"ext53fix: trimmed {n} B off the segment tail "
              f"(len {newlen + n:#x} -> {newlen:#x})")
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
    # [0x80|hi][lo][fd][tgtidx] (+ [disp-lo][disp-hi] when disp given);
    # an --mfixup subrecord is the SAME shape with b0 bit6 (0x40, the
    # M-bit TASM/BCC carry on every real row) SET - band-8's push-seg a1
    # (loc2 fd56) and SCOPY@ DD (loc3 fd56) rows.
    nfix = 0
    if clones or raws or mfixes:
        fixidx = max(i for i, (t, b, _) in enumerate(recs) if t == 0x9C)
        body = bytearray(recs[fixidx][1])
        # Insert point: keep the record's DESCENDING site order (TLINK
        # law, measured 20261029: out-of-order sites = "General error").
        # Default = append at END (band-5 law, readout 012: when NO
        # subrecord site exceeds every synth site - synth row @0x303 is
        # the record maximum - there is no anchor; a mid-record insert
        # at the exhausted scan position corrupts the record.  End
        # append parses clean; B2-B4 rows always find their anchor and
        # are unaffected).  The scan is SUBRECORD-ALIGNED (band-5 law,
        # readout 012): a byte-wise scan reads interior site-lo bytes
        # (>= 0x80) as fake b0s and breaks mid-row - measured on B5:
        # fake site 0x356 from the 0xdf lo-byte of row @0x223 shifted
        # the insert 2 B and shredded 4 rows.  Aligned steps: 5 B for
        # fd14, else 4 B (BCC emits no disp-carrying rows).
        at = len(body)
        j = 0
        while j < len(body):
            b0 = body[j]
            if not (b0 & 0x80):
                j += 1
                continue
            site = ((b0 & 3) << 8) | body[j + 1]
            step = 5 if body[j + 2] == 0x14 else 4
            if (all(c[0] < site for c in clones)
                    and all(r[0] < site for r in raws)
                    and all(m[0] < site for m in mfixes)):
                at = j + step
                break
            j += step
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
        for site, loc, fd, tgtidx, disp in mfixes:
            # b0 = 0xC0 | loc<<2 | mpo bits 9-8 - bit6 (0x40, the M-bit)
            # SET, the shape TASM emits for the a1 loc2/push-seg rows and
            # BCC for every row it emits (B4 census: 0xC8/0xCC/0xD4).
            sub = bytearray([0xC0 | (loc << 2) | ((site >> 8) & 3),
                             site & 0xFF, fd, tgtidx])
            if disp is not None:
                sub += struct.pack("<H", disp)
            insert += sub
            nfix += 1
        body[at:at] = insert
        recs[fixidx] = (recs[fixidx][0], bytes(body), recs[fixidx][2])

    # pass 2b3: clonefix DATUM carry.  The DGROUP fold law (readout 014,
    # rig-measured on TLINK 7.1.30.1): the NE record emitted for the
    # fd14 DGROUP rows is (grpseg, grp_base + the LEDATA word AT the
    # site) - the site's datum is the fixup addend.  A verbatim
    # subrecord clone therefore renders src + (dst_datum - src_datum):
    # the boot-27/28 form-mismatch class (7 sites: bands 3/4 carry db'd
    # ffff prologue placeholders where the BCC auto source rows carry
    # 0000; band-2's TU db'd 0000 - byte-neutral there).  Carry the
    # source site's datum word to every clone destination.
    ndatum = 0
    if clones:
        chunks = []   # (data-image off, payload, recs index) per LEDATA
        for i, (t, b, _) in enumerate(recs):
            if (t & 0x1F) == 0 and (t & 0x20):   # LEDATA (THEADR=0x80 is not)
                chunks.append((struct.unpack_from("<H", b, 1)[0], b[3:], i))

        def datum_rd(site):
            for off, pay, _ in chunks:
                if off <= site < off + len(pay) - 1:
                    k = site - off
                    return pay[k] | (pay[k + 1] << 8)
            return None

        def datum_wr(site, word):
            for off, pay, ri in chunks:
                if off <= site < off + len(pay) - 1:
                    k = site - off
                    nb = bytearray(recs[ri][1])
                    nb[3 + k] = word & 0xFF
                    nb[3 + k + 1] = (word >> 8) & 0xFF
                    recs[ri] = (recs[ri][0], bytes(nb), recs[ri][2])
                    return True
            return False

        for srcsite, dstsite in clones:
            w = datum_rd(srcsite)
            if w is None or not datum_wr(dstsite, w):
                print(f"ext53fix: clonefix datum carry "
                      f"{srcsite:#x}->{dstsite:#x} failed (LEDATA span)")
                return 4
            ndatum += 1

    # pass 2b4: --datum SITE:WORD (band-10, additive; runs AFTER the 2b3
    # carry so an explicit word overrides it).  Sets the LEDATA word at
    # FINAL offsets: the auto prologue row (BCC emits 0000, iso folds
    # grp_base + 0x430 -> 57:3cfc for the late modules) and the
    # rawfixup-site inverse datums (word = target + site + 2, band-2
    # law).  LEDATA-plane only - TLINK parks the NE image word at ff ff
    # regardless of the datum (readout 014), so the image stays
    # iso-exact and only the folded record changes.
    ndatumset = 0
    if datums:
        dchunks = [(struct.unpack_from("<H", b, 1)[0], i)
                   for i, (t, b, _) in enumerate(recs)
                   if (t & 0x1F) == 0 and (t & 0x20)]

        def datum_set(site, word):
            for off, ri in dchunks:
                b = recs[ri][1]
                if off <= site < off + len(b) - 3 - 1:
                    k = site - off
                    nb = bytearray(b)
                    nb[3 + k] = word & 0xFF
                    nb[3 + k + 1] = (word >> 8) & 0xFF
                    recs[ri] = (recs[ri][0], bytes(nb), recs[ri][2])
                    return True
            return False

        for site, word in datums:
            if not datum_set(site, word):
                print(f"ext53fix: datum set {site:#x}:{word:#x} "
                      "failed (LEDATA span)")
                return 4
            ndatumset += 1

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
    # [off16]; CHECKSUM = NEGATED BYTE SUM - BOOT #33 LAW: TLINK 7.1
    # validates PUBDEF record checksums; a ck=0 synth record is DISCARDED
    # and poisons the whole module's symbol resolution (48 own + 3
    # cross-band "Undefined symbol" - band 8 recall, bg_565/568).  The
    # proper checksum is computed here and handed to the final emit via
    # pubdef_cks (body-bytes keyed; empty for rows without --pubdef, so
    # existing wired rows emit unchanged).
    npubdef = 0
    pubdef_cks = {}
    if pubdefs:
        newrecs = []
        for name, off in pubdefs:
            nb = name.encode("latin1")
            # ecosystem shape (B1-final law): grp, seg, len, name, off16,
            # trailing TYPE-INDEX byte, cksum
            body = (bytes([0x00, 0x01, len(nb)]) + nb +
                    struct.pack("<H", off) + b"\x00")
            ck = (-(0x90 + (len(body) + 1 & 0xFF) + ((len(body) + 1) >> 8)
                    + sum(body))) & 0xFF
            pubdef_cks[bytes(body)] = ck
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
            ln = len(b) + 1
            if n:
                ck = (-(t + (ln & 0xFF) + (ln >> 8) + sum(b))) & 0xFF
            elif t == 0x90 and bytes(b) in pubdef_cks:
                # rename missed: still emit the proper synth checksum
                # (boot #33 law - ck=0 PUBDEF records poison the module)
                ck = pubdef_cks[bytes(b)]
        elif t == 0x90 and bytes(b) in pubdef_cks:
            # synthesized PUBDEF: emit the proper negated-sum checksum
            # (boot #33 law - TLINK 7.1 discards ck=0 PUBDEF records and
            # poisons the module's whole symbol resolution)
            ln = len(b) + 1
            ck = pubdef_cks[bytes(b)]
        else:
            ln = len(b) + 1
        out += bytes([t]) + struct.pack("<H", ln) + b + bytes([ck])
    open(dst, "wb").write(bytes(out))
    print(f"ext53fix: {total} extdef rename(s), {npub} pubdef rename(s), "
          f"{nadj} disp rebase(s), {nrot} rotate(s), {nskip} fixup-anchored skip(s), "
          f"{nfix} fixup synth(s), {ndatum} datum carry(s), "
          f"{ndatumset} datum set(s), "
          f"{npubdef} pubdef synth(s), {npre} prepend(s), "
          f"{nsegalign} segalign(s), {ntrim} trim(s)")
    return 0 if (total or npub or nadj or nrot or nskip or nfix or ndatum
                 or ndatumset
                 or npubdef or npre or nsegalign or ntrim) else 3


if __name__ == "__main__":
    sys.exit(main(sys.argv))
