#!/usr/bin/env python3
"""omfrec.py — full-fidelity OMF OBJ walker for the record-debt probe.

Walks one Borland TASM/BCC OBJ and returns a structured module dict:
segdefs, groups, extdefs, pubdefs, per-segment data images, and EVERY
fixup decoded to (loc, fixdata, frame method+datum, target method+datum,
site offset, site bytes).

Grammar (standard OMF + the Borland dialects proven in-kit):
  FIXUPP (0x9C) subrecords:
    thread:  bit7=0; bit6=T (0=frame,1=target); bits5-4=method;
             bits3-2=0; bits1-0=thread number.  1 byte total.
    fixup:   LOCAT 2 bytes: [1][M][loc3 loc2][loc1 loc0][off9 off8],
             then off7-0 byte  (M=1 fixup, 0=thread; loc: 0=lobyte,
             1=offset16, 2=base, 3=pointer32, 4=hibyte, 5=offset32,
             9=pointer32+, 13=off32+base32).
             fixdata: bits7-4=F frame method, bit6=P (2-byte disp),
             bit3=F' (frame rel. to target), bits2-0=T target method.
             frame datum (only F in 0..3 and F'=0): F=0 2B segidx,
             F=1 2B grpidx, F=2 1B extidx, F=3 2B absnum.
             F>=4: no datum (frame determined by target / absent).
             target datum by T: 4->2B segidx, 5->1B extidx + 1|2B disp
             (2 iff P), 6->1B extidx, 7->2B segidx + 1|2B disp,
             9->1B extidx + 2B disp, 13->2B grpidx, 0..3->none (thread).
  FIXUPP32 (0x9D) is counted, never decoded (M3 law: TLINK /Twd fatals).
  Record length INCLUDES the checksum byte (the kit framing law).

Used by proven_forms.py (the session-26 method: emit probe expectations
from the proven member OBJs) and by measure_recforms.py --obj.
"""
import struct

REC_NAMES = {
    0x80: "THEADR", 0x82: "LOHUCASE", 0x84: "LIDATA-EXT", 0x88: "COMENT",
    0x8A: "MODEND", 0x8B: "EXTDEF32", 0x8C: "EXTDEF", 0x90: "PUBDEF",
    0x91: "PUBDEF32", 0x96: "LNAMES", 0x98: "SEGDEF", 0x99: "SEGDEF32",
    0x9A: "GRPDEF", 0x9C: "FIXUPP", 0x9D: "FIXUPP32", 0xA0: "LEDATA",
    0xA1: "LIDATA", 0xB0: "COMDEF", 0xB6: "BAKEXT", 0x8E: "ALIAS",
}

LOC_NAMES = {0: "lobyte", 1: "offset16", 2: "base16", 3: "pointer32",
             4: "hibyte", 5: "offset32", 9: "pointer32b", 13: "ptr32hi"}

TGT_NAMES = {0: "thread0", 1: "thread1", 2: "thread2", 3: "thread3",
             4: "segidx", 5: "ext+disp", 6: "extidx", 7: "segidx+disp",
             9: "ext+disp16", 13: "grpidx"}


def iter_records(d):
    """Yield (type, body-bytes) over the record chain."""
    i, n = 0, len(d)
    while i + 4 <= n:
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if i + 3 + ln > n:
            break
        yield t, d[i + 3:i + 3 + ln - 1]          # strip checksum
        i += 3 + ln


class Obj:
    def __init__(self, path):
        self.path = path
        self.names = []          # LNAMES order
        self.segs = {}           # segidx -> {name, class, acbp, seglen}
        self.groups = {}         # grpidx -> {name, [segidx]}
        self.extdefs = []        # [name]
        self.pubdefs = []        # [(segidx, offset, name)]
        self.segdata = {}        # segidx -> bytearray
        self.fixups = []         # dicts, see module doc
        self.fixupp32 = 0
        self.threads = {"frame": {}, "target": {}}   # method -> datum bytes
        self.last_data = (None, 0)
        self.parse_errors = []
        self._parse()


def _parse(self):
    d = open(self.path, "rb").read()
    for t, b in iter_records(d):
        try:
            if t == 0x96:
                self._lnames(b)
            elif t == 0x98:
                self._segdef(b, big=False)
            elif t == 0x9A:
                self._grpdef(b)
            elif t in (0x8C, 0x8B):
                self._extdef(b)
            elif t in (0x90, 0x91):
                self._pubdef(b)
            elif t == 0xA0:
                self._ledata(b)
            elif t == 0xA1:
                self._lidata(b)
            elif t == 0x9C:
                self._fixupp(b)
            elif t == 0x9D:
                self.fixupp32 += 1
        except Exception as e:                       # noqa: BLE001
            self.parse_errors.append(f"{REC_NAMES.get(t, hex(t))}: {e}")


def _lnames(self, b):
    j = 0
    while j < len(b):
        l = b[j]
        self.names.append(b[j + 1:j + 1 + l].decode("latin1"))
        j += 1 + l


def _segdef(self, b, big):
    acbp = b[0]
    if big:                                          # SEGDEF32 (0x99)
        seglen = struct.unpack_from("<I", b, 1)[0]
        j = 5
    else:
        seglen = struct.unpack_from("<H", b, 1)[0]
        j = 3
    if (acbp >> 5) == 0:                             # A=0: absolute, frame word
        j += 2
    segname, classname = b[j], b[j + 1]
    self.segs[len(self.segs) + 1] = {
        "name": self.names[segname - 1] if segname <= len(self.names) else "?",
        "class": self.names[classname - 1] if classname <= len(self.names) else "?",
        "acbp": acbp, "align": acbp >> 5,
        "combine": (acbp >> 2) & 7, "seglen": seglen}


def _grpdef(self, b):
    gidx = len(self.groups) + 1
    gname = self.names[b[0] - 1] if b[0] <= len(self.names) else "?"
    members = []
    j = 1
    while j < len(b):
        if b[j] == 0xFF:
            # TASM form: FF + index (1 byte when < 0x100, else 2)
            if j + 3 <= len(b) and b[j + 2] == 0:
                members.append(struct.unpack_from("<H", b, j + 1)[0])
                j += 3
            else:
                members.append(b[j + 1])
                j += 2
        else:
            members.append(b[j] - 0x80 if b[j] >= 0x80 else b[j])
            j += 1
    self.groups[gidx] = {"name": gname, "segs": members}


def _extdef(self, b):
    j = 0
    while j < len(b):
        l = b[j]
        self.extdefs.append(b[j + 1:j + 1 + l].decode("latin1"))
        j += 2 + l


def _pubdef(self, b):
    grp, seg = b[0], b[1]
    j = 2
    if seg == 0:
        j += 2                                    # absolute frame word
    while j < len(b):
        l = b[j]
        name = b[j + 1:j + 1 + l].decode("latin1")
        j += 1 + l
        off = struct.unpack_from("<H", b, j)[0]
        j += 3                                    # off:2 + type index:1
        self.pubdefs.append((seg, off, name))


def _ledata(self, b):
    seg, off = b[0], struct.unpack_from("<H", b, 1)[0]
    img = self.segdata.setdefault(seg, bytearray())
    if off > len(img):
        img.extend(b"\x00" * (off - len(img)))
    img[off:off + len(b) - 3] = b[3:]
    self.last_data = (seg, off)


def _lidata(self, b):
    seg, off = b[0], struct.unpack_from("<H", b, 1)[0]
    span = self._lidata_span(b[3:])
    img = self.segdata.setdefault(seg, bytearray())
    if off + span > len(img):
        img.extend(b"\x00" * (off + span - len(img)))
    self._expand_lidata(img, off, b[3:])
    self.last_data = (seg, off)


@staticmethod
def _lidata_span(body):
    p, end = 0, len(body)
    total = 0
    while p < end:
        rep, blks = struct.unpack_from("<H", body, p)
        p += 4
        if blks == 0:
            total += rep
        else:
            q = p
            for _ in range(blks):
                q += 1
                s = body[q - 1]
                q += s
            total += rep * (q - p)
            p = q
    return total


@staticmethod
def _expand_lidata(img, off, body):
    p, end = 0, len(body)
    base = off
    while p < end:
        rep, blks = struct.unpack_from("<H", body, p)
        p += 4
        if blks == 0:
            img[base:base + rep] = bytes([body[p]]) * rep
            base += rep
            p += 1
        else:
            q = p
            unit = bytearray()
            for _ in range(blks):
                s = body[q]
                unit += body[q + 1:q + 1 + s]
                q += 1 + s
            p = q
            for _ in range(rep):
                img[base:base + len(unit)] = unit
                base += len(unit)


def _fixupp(self, b):
    seg, base = self.last_data if self.last_data else (None, 0)
    p = 0
    while p < len(b):
        b1 = b[p]
        if not (b1 & 0x80):                          # THREAD subrecord
            if p + 1 > len(b):
                break
            is_tgt = bool(b1 & 0x40)
            method = (b1 >> 4) & 3
            tno = b1 & 3
            self.threads["target" if is_tgt else "frame"][method] = tno
            p += 1
            continue
        if p + 2 > len(b):
            break
        loc = (((b1 >> 4) & 3) << 2) | ((b1 >> 2) & 3)
        off = base + (((b1 & 3) << 8) | b[p + 1])
        if p + 3 > len(b):
            self.parse_errors.append("fixup cut before fixdata")
            break
        fd = b[p + 2]
        p += 3
        F = (fd >> 4) & 7
        fprime = bool(fd & 8)
        P = bool(fd & 0x40)
        T = fd & 7
        framedatum = None
        # Borland/TASM dialect (proven on DT27/T0000E8/S1DYNBND/PROBEFP):
        # index datums are ONE byte (segidx/grpidx/extidx); only the
        # absolute-frame form (F=3) and displacements widen.
        if F <= 3 and not fprime:
            if F == 3:
                framedatum = struct.unpack_from("<H", b, p)[0]
                p += 2
            else:
                framedatum = b[p]                     # F=0 segidx, 1 grpidx, 2 extidx
                p += 1
        tgt_n = 0
        if T == 4:
            tgt_n = 1                                 # segidx
        elif T == 5:
            tgt_n = 1 + (2 if P else 1)               # extidx + disp
        elif T == 6:
            tgt_n = 1                                 # extidx
        elif T == 7:
            tgt_n = 1 + (2 if P else 1)               # segidx + disp
        elif T == 9:
            tgt_n = 3                                 # extidx + disp16
        elif T == 13:
            tgt_n = 1                                 # grpidx
        tgtdatum = b[p:p + tgt_n]
        p += tgt_n
        self.fixups.append({
            "seg": seg, "off": off, "loc": loc, "locname": LOC_NAMES.get(loc, f"?{loc}"),
            "fixdata": fd, "F": F, "F'": int(fprime), "P": int(P), "T": T,
            "Tname": TGT_NAMES.get(T, f"?{T}"),
            "framedatum": framedatum,
            "tgt": tgtdatum.hex(" "),
            "site": bytes(self.segdata.get(seg, b"")[off:off + 6]).hex(" "),
        })


Obj._parse = _parse
Obj._lnames = _lnames
Obj._segdef = _segdef
Obj._grpdef = _grpdef
Obj._extdef = _extdef
Obj._pubdef = _pubdef
Obj._ledata = _ledata
Obj._lidata = _lidata
Obj._lidata_span = _lidata_span
Obj._expand_lidata = _expand_lidata
Obj._fixupp = _fixupp


def summarize(path, verbose=False):
    o = Obj(path)
    print(f"== {path}")
    for g, gd in sorted(o.groups.items()):
        print(f"   GROUP {g} {gd['name']} segs={gd['segs']}")
    for s, sd in sorted(o.segs.items()):
        print(f"   SEG {s} {sd['name']} class={sd['class']} len=0x{sd['seglen']:x}")
    if o.pubdefs:
        print("   PUBDEF: " + ", ".join(
            f"{n}@seg{s}+0x{o:x}" for s, o, n in o.pubdefs))
    if o.extdefs:
        print(f"   EXTDEF({len(o.extdefs)}): " + ", ".join(o.extdefs))
    if o.fixupp32:
        print(f"   FIXUPP32 rows: {o.fixupp32}  (M3: TLINK /Twd fatal)")
    if o.threads["frame"] or o.threads["target"]:
        print(f"   THREADS: {o.threads}")
    by = {}
    for f in o.fixups:
        by.setdefault((f["locname"], f["fixdata"], f["Tname"], f["framedatum"] is not None), []).append(f)
    for k in sorted(by, key=str):
        fs = by[k]
        f0 = fs[0]
        print(f"   FIXUP loc={f0['locname']:10s} fd=0x{f0['fixdata']:02x} "
              f"T={f0['Tname']:12s} framedatum={f0['framedatum']} n={len(fs)}"
              f"  e.g. seg{s0}+0x{f0['off']:04x} site={f0['site']}"
              if (s0 := f0['seg']) else "")
        if verbose:
            for f in fs:
                tgt = f["tgt"]
                nm = ""
                if f["T"] in (5, 6, 9) and f["tgt"]:
                    e = int(tgt.split()[0], 16)
                    if e <= len(o.extdefs):
                        nm = f" -> ext '{o.extdefs[e - 1]}'"
                print(f"        seg{f['seg']}+0x{f['off']:04x} fd=0x{f['fixdata']:02x} "
                      f"tgt=[{tgt}]{nm} site={f['site']}")
    for e in o.parse_errors:
        print(f"   PARSE-ERROR {e}")
    return o


if __name__ == "__main__":
    import sys
    verbose = "-v" in sys.argv
    rc = 0
    for p in [a for a in sys.argv[1:] if not a.startswith("-")]:
        summarize(p, verbose)
    sys.exit(rc)
