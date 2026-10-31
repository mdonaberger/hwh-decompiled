#!/usr/bin/env python3
"""gen_comp_fix_sites.py - build the U-A comp/add-bit re-stamp manifest.

Unit U-A of readout 162's 300-row form-mismatch ladder (ticket 168): the
240-row-class comp/add-bit re-stamp closing the FM-A / FM-D D-disp /
FM-E / FM-F F-lit seats.  Selection + fix law per the machine truth
/tmp/FMCensus162/final300.json (H side) with the U side derived from
/tmp/FMCensus162/fm300.json through the same species law (162 sec 3: the
U rows carry identical shapes; per-binary manifests required by 162 sec
7.2).  Boundary adjudications (162 sec 2 vs final300 per-row fields):

  - ord-15 op15_0463 family  = final300 grp FM-D kind ext -> D-c, EXCLUDED
    (not D-disp: the subrecords bind the shifted pubdefs, a U-C job).
  - ord-40 op1_48a6 family   = FM-D kind ext -> D-b, EXCLUDED (U-B).
  - ord-24 loc2 fd54 seats 0x14c9/0x1503 = self-rel renders (T.t2 = 0,
    C.t2 = 0xfc2c), EXCLUDED as the standalone 2-row sub-unit (162 sec
    7.1); injected nothing there, flagged in the readout.
  - ord-21 six loc5 fd52 EXTDEF rows = final300 grp FM-E -> INCLUDED
    (FM-E all), route extdisp-inplace (the sec 2/6 table called them
    FM-D; final300 per-row fields win per the ticket contract).

Fix laws (measured; the 185 seat-ledword law replaces the tb+disp-1
fold for every SEGDEF-target row - boot-59-census-proven PURE ADDITIVE,
no -1: tgtB = (word_seat + tb + disp) & 0xFFFF, where word_seat is the
2-byte LE LEDATA image word AT the seat and tb is the fixing module's
contribution base IN THE TARGET segment (own-seg = pub-derived base;
foreign 0-B _FARDATA stub -> 0; foreign 0-B _TEXT stub -> the _TEXT
physical's MAP length; foreign with pubs -> pub-derived):

  route segdef-restamp  (FM-A same-seg rows, F-lit fd54 rows, F-c rows):
      [b0][mpo][0x50][idx][disp16][70 70]
      disp = (iso_t2 - word_seat - tb) & 0xFFFF.
      Render: stn from loc, add=0, tgtA = the seat's NE segment,
      tgtB = word + tb + disp = iso_t2 EXACT.  F-lit seats (word
      0xffff) reproduce the shipped disp byte-for-byte (closure
      preserved); F-c seats (word == iso_t2, the lit word rides the
      iso value) re-author disp = (-tb) & 0xFFFF and close the rows
      the ledword-blind pred had certified against a stamp that
      rendered 2*iso+1 (fixdiff 17/18/25 cand t2 e.g. 0x21c1).
  route segdisp-inplace (FM-D D-disp, FM-E seg rows):
      head+segidx preserved, disp = (iso_t2 - word - base) & 0xFFFF
      + the 70 70 THREAD pad.  Word-0xffff seats reproduce the
      shipped disp byte-for-byte.
  route extdisp-inplace (FM-E stray fd52 loc5 rows, if any surface):
      whole subrecord preserved, disp := old_disp - cell_start;
      EXTDEF-target rows keep their measured laws (loc2 pub+disp
      add=1; loc3/5 pub+disp-1) - UNCHANGED by the ledword law.

Group F-c (new, 185): anchored loc2 fd50 P=0 seg seat with
word == iso_t2 and C.t2 == word + tb (the census fd54 render).
The classifier's stray fallback may never outvote an anchored seat
(185: the blind stray cert hid the open 25:0x1a8f D-disp row from
the 176 manifest), and the UA2-stamped seats (175 R3 stubs) are
refused to U-A - U-A2's regen owns them.

Every index datum is emitted through obj_gate.omf_idx and parsed
through obj_gate._rd_idx (the wave-2.5 2-byte index law).

Usage:
    python3 decomp/skel43/gen_comp_fix_sites.py \
        [--census /tmp/FMCensus162] [--out decomp/skel43/comp_fix_sites.json]
"""
import argparse, importlib.util, json, os, re, struct, sys
from collections import defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REC_LEDATA = (0xA0, 0xA2)
REC_FIXUPP = 0x9C

DGROUP_NAMES = {"_DATA", "_BSS", "_CONST", "NULL", "_INIT_", "_INITEND_",
                "_EXIT_", "_EXITEND_", "_CVTSEG", "_SCNSEG", "_FPSEG",
                "_FARBSS", "_BSSEND", "DGROUP"}

# 175 R3: the UA2 cross-seg target ords (ord-27 -> NE seg 42 = the
# FAR_DATA physical, ord-41 -> NE seg 1 = the _TEXT physical).  A
# census FM-A row whose iso T.t1 is one of these is U-A2's row - U-A
# refuses it (static census test; no seat probe).
ORD_TARGET_UA2 = (42, 1)


def load_objgate():
    spec = importlib.util.spec_from_file_location(
        "obj_gate", os.path.join(REPO, "src2", "skel27", "obj_gate.py"))
    og = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(og)
    return og


OG = load_objgate()
_rd_idx = OG._rd_idx
omf_idx = OG.omf_idx


def records(d):
    """(type, body-without-checksum, checksum) per OMF record."""
    p, out = 0, []
    while p < len(d):
        t = d[p]
        ln = struct.unpack_from("<H", d, p + 1)[0]
        body = d[p + 3:p + 3 + ln]
        ck = body[-1] if body else None
        out.append((t, body[:-1], ck))
        p += 3 + ln
        if t in (0x8A, 0x8B):
            break
    return out


def walk(path):
    """rawfix3 law: LEDATA-aware FIXUPP walk with the 2-byte index law.
    185 ledword law: each subrecord also carries the 2-byte LE image
    word AT its seat in the owning LEDATA record (TLINK renders it
    additively: tgtB = word + tb + disp mod 2^16).  A word that would
    run past the record end is None and fails that seat loudly (WARN
    here; render_pred refuses to predict it - no blind certs)."""
    res = []
    last = None
    for t, c, _ck in records(open(path, "rb").read()):
        if t in REC_LEDATA:
            si, q = _rd_idx(c, 0)
            last = (si, struct.unpack_from("<H", c, q)[0], q + 2, c)
        elif t == REC_FIXUPP:
            p = 0
            while p < len(c):
                b0 = c[p]
                if not b0 & 0x80:              # THREAD: always 1 B (OMF;
                    p += 1                     # rawfix3/obj_gate census law)
                    continue
                if p + 3 > len(c):
                    break
                loc = (b0 >> 2) & 0xF
                M = (b0 >> 6) & 1
                mpo = ((b0 & 3) << 8) | c[p + 1]
                fd = c[p + 2]
                Fp = (fd >> 7) & 1
                frame = (fd >> 4) & 7
                Tp = (fd >> 3) & 1
                targ = fd & 7
                q = p + 3
                tkind = tidx = disp = None
                if Fp:
                    if frame == 3:
                        q += 2
                    elif frame not in (4, 5):
                        _d, q = _rd_idx(c, q)
                if Tp == 0:
                    if targ == 3:
                        disp = struct.unpack_from("<H", c, q)[0]
                        q += 2
                        tkind = "abs"
                    else:
                        tidx, q = _rd_idx(c, q)
                        tkind = {0: "seg", 1: "grp", 2: "ext"}[targ & 3]
                        if targ <= 2:
                            disp = struct.unpack_from("<H", c, q)[0]
                            q += 2
                else:
                    if (targ & 3) == 3:
                        disp = struct.unpack_from("<H", c, q)[0]
                        q += 2
                        tkind = "abs7"
                    else:
                        tidx, q = _rd_idx(c, q)
                        tkind = {0: "seg", 1: "grp", 2: "ext"}[targ & 3]
                        if targ in (5, 7):
                            disp = struct.unpack_from("<H", c, q)[0]
                            q += 2
                if last is not None:
                    seg, loff, dstart, lbody = last
                    word = None
                    if dstart + mpo + 2 <= len(lbody):
                        word = struct.unpack_from("<H", lbody, dstart + mpo)[0]
                    else:
                        print(f"WARN {os.path.basename(path)}: seat word "
                              f"runs past LEDATA end (loff {loff:#x} mpo "
                              f"{mpo:#x}) - seat unrenderable", file=sys.stderr)
                    res.append({"seg_omf": seg, "ledata_off": loff,
                                "mpo": mpo, "int": loff + mpo, "raw": c[p:q],
                                "loc": loc, "M": M, "fd": fd,
                                "kind": tkind, "idx": tidx, "disp": disp,
                                "word": word})
                p = q
    return res


def dem(nm):
    return nm.lstrip("@").split("$")[0].lower()


def load_map(path):
    """objwalk law: Publics by Value -> {(ne_seg, img_off): name}.
    185 ledword law: also captures the MAP 'Start Length Name Class'
    segment table -> {SEGDEF name: physical length} (first row per
    name wins).  NAME keying, not NE ord: the live MAP carries two
    FAR_DATA rows at one ord (_FARDATA len 0 + SEG42D len 0x10) and
    many DGROUP rows at ord 43 - the boot-proven 0-B-stub tb is the
    stub's OWN-NAME row length (_FARDATA -> 0, _TEXT -> 0x5376).
    Returns (pubs, segtab)."""
    pubs = {}
    segtab = {}
    in_value = False
    in_segtab = False
    for ln in open(path, errors="replace"):
        if "Publics by Name" in ln:
            in_value = False
            in_segtab = False
            continue
        if "Publics by Value" in ln:
            in_value = True
            in_segtab = False
            continue
        if re.match(r"\s*Start\s+Length\s+Name\s+Class", ln):
            in_segtab = True
            continue
        m = re.match(r"\s+([0-9A-F]{4}):([0-9A-F]{4})\s+([0-9A-F]+)H\s+(\S+)\s+(\S+)\s*$",
                     ln)
        if m and in_segtab:
            segtab.setdefault(m.group(4), int(m.group(3), 16))  # grp3 = Length
            continue
        m = re.match(r" ([0-9A-F]{4}):([0-9A-F]{4})\s+(\S.*)", ln)
        if m and in_value:
            pubs.setdefault((int(m.group(1), 16), int(m.group(2), 16)),
                            m.group(3).split("(")[0].split("$")[0].lower())
    return pubs, segtab


def neord(s):
    if s == "_TEXT":
        return 1
    if s == "_FARDATA":
        # 178 (CEO, UA2 law): the 0-B _FARDATA stub SEGDEF absorbs
        # into the FAR_DATA physical = NE ord 42 (the C0WH/C0WU
        # precedent, live at MAP 002A:0000 in this very link; the
        # 147 U1/U2 probe measured this resolution for a 0-B stub).
        return 42
    if s in DGROUP_NAMES:
        return 43
    m = re.match(r"SEG(\d+)[CD]$", s) or re.match(r"SEG(\d+)$", s)
    return int(m.group(1)) if m else None


class Side:
    """Per-binary module table: bases from the side's MAP (objwalk law),
    subrecord walks per module."""

    def __init__(self, name, map_path, objdir, twin_prefix):
        """twin_prefix: the OTHER side's cell-stem prefix ('U' for the H
        side, 'H' for the U side) - the objwalk census law skips the
        twin cells so twin pubs never anchor against the wrong MAP."""
        self.name = name
        mp, self.segtab = load_map(map_path)
        self.by_name_all = {}
        for (s, o), n in mp.items():
            self.by_name_all.setdefault(n, []).append((s, o))
        self.by_name = {}
        for (s, o), n in mp.items():
            self.by_name.setdefault(n, (s, o))
        self.mods = {}
        for fn in sorted(os.listdir(objdir)):
            if not fn.endswith(".OBJ") or fn.startswith(twin_prefix):
                continue
            path = os.path.join(objdir, fn)
            try:
                mn = OG.parse_obj(path)
                fx = walk(path)
            except Exception as e:
                print(f"WARN parse fail {fn}: {e}", file=sys.stderr)
                continue
            bases = defaultdict(list)
            for sname, ioff, nm in mn.pubs:
                o = neord(sname)
                if o is None:
                    continue
                for (ms, mo) in self.by_name_all.get(dem(nm), []):
                    if ms == o:
                        bases[sname].append((mo - ioff, mo))
            bad = {}
            for s, cands in bases.items():
                vals = sorted(set(c for c, _ in cands))
                if len(vals) > 1:
                    # the 176 law: a pubdef-shift cell publishes the
                    # ORIGINAL name at a shifted seat, so the name
                    # hits several MAP entries; the true base is the
                    # candidate shared by the MOST pubs, ties broken
                    # by the earliest MAP address (module order).
                    from collections import Counter
                    cnt = Counter(c for c, _ in cands)
                    top = max(cnt.values())
                    tied = [c for c in vals if cnt[c] == top]
                    pick = min(tied)
                    bad[s] = (vals, pick)
                    bases[s] = [pick]
                else:
                    bases[s] = vals
            if bad:
                print(f"WARN base drift {self.name} {fn}: {bad}", file=sys.stderr)
            bases = {s: bs[0] for s, bs in bases.items()}
            segname_of = {i: sd["name"] for i, sd in mn.segdefs.items()}
            self.mods[fn[:-4]] = {"mn": mn, "bases": bases,
                                  "segname_of": segname_of, "fx": fx}

    def base_of(self, stem, seg_omf):
        m = self.mods.get(stem)
        if not m:
            return None
        return m["bases"].get(m["segname_of"].get(seg_omf))

    def seglen_of(self, stem, seg_omf):
        """185 tb law, foreign 0-B stub branch: the TARGET SEGDEF
        name's own MAP segment-table row length (the stub absorbs into
        the class physical / name-merges into the physical; its
        contribution base = its own-name row's length: _FARDATA -> 0,
        _TEXT -> 0x5376)."""
        m = self.mods.get(stem)
        if not m:
            return None
        tgt = m["segname_of"].get(seg_omf)
        return self.segtab.get(tgt) if tgt else None

    def pub_img(self, name):
        return self.by_name.get(dem(name))


def parse_tc(s):
    """`stn,alg,add,seg:off` -> dict."""
    head, off = s.rsplit(":", 1)
    stn, alg, add, t1 = head.split(",")
    return {"stn": int(stn), "alg": int(alg), "add": int(add),
            "t1": int(t1), "t2": int(off, 16)}


def seg_tb(side, stem, m, sub, base):
    """The 185 tb law: the fixing module's contribution base IN THE
    TARGET segment.  Own-segment = the pub-derived cell base; foreign
    = pub-derived base in the target when the module has pubs there,
    else the target physical's MAP segment-table length (0-B _FARDATA
    stub -> 0; 0-B _TEXT stub -> the _TEXT physical length, name-
    merge law), else 0."""
    own = m["segname_of"].get(sub["seg_omf"])
    tgt = m["segname_of"].get(sub["idx"])
    if tgt == own:
        return base
    tb = side.base_of(stem, sub["idx"])
    if tb is None:
        tb = side.seglen_of(stem, sub["idx"])
    return 0 if tb is None else tb


def render_pred(side, m, sub, base, stem=None):
    """Predicted NE form of a subrecord AS IT IS - the 185 additive
    seat-ledword law for SEGDEF-target rows: t2 = (word_seat + tb +
    disp) & 0xFFFF (fd50 P=0) / (word_seat + tb) & 0xFFFF (fd54 P=1,
    disp-less; the old t2=None wildcard is GONE for seg rows - it
    blind-certified the F-c class).  word None (past record end) ->
    pred None: the seat is unrenderable, never certifiable.  EXTDEF-
    target rows keep their measured laws (loc2 pub+disp add=1; loc3/5
    pub+disp-1 / pub) - a None pred remains possible only for ext rows
    lacking a pub hit."""
    fd, loc = sub["fd"], sub["loc"]
    stn = {2: 2, 3: 3, 5: 5}.get(loc)
    if stn is None:
        return None
    P = (fd >> 2) & 1
    if sub["kind"] == "ext":
        if sub["idx"] is None or sub["idx"] > len(m["mn"].extdefs):
            return None
        extname = m["mn"].extdefs[sub["idx"] - 1]
        hit = side.pub_img(extname)
        if not hit:
            return None
        d = sub["disp"]
        if loc == 2:
            # loc2 EXTDEF law (measured, 162 sec 4): t2 = pub + disp,
            # the -1 fold never applies on loc2; NE add bit = 1.
            return {"stn": stn, "alg": 0, "add": 1, "t1": hit[0],
                    "t2": (hit[1] + (d or 0)) & 0xFFFF}
        # loc3/loc5 EXTDEF law (ext35fix): t2 = pub + disp - 1 when a
        # disp datum exists (P=0; the +1 authoring compensates), else
        # t2 = pub exactly (fd56 P=1 disp-less rows).
        t2 = hit[1] + (d - 1 if (P == 0 and d is not None) else 0)
        return {"stn": stn, "alg": 0, "add": 0, "t1": hit[0],
                "t2": t2 & 0xFFFF}
    if sub["kind"] != "seg":
        return None
    tgt = m["segname_of"].get(sub["idx"])
    t1 = neord(tgt)
    if t1 is None:
        return None
    word = sub.get("word")
    if word is None:
        return None                # seat word unrenderable: no blind certs
    tb = seg_tb(side, stem, m, sub, base)
    if P != 0 or sub["disp"] is None:
        # fd54 (P=1, disp-less): render = the LEDATA seat word + tb.
        return {"stn": stn, "alg": 0, "add": 0, "t1": t1,
                "t2": (word + tb) & 0xFFFF}
    return {"stn": stn, "alg": 0, "add": 0, "t1": t1,
            "t2": (word + tb + sub["disp"]) & 0xFFFF}


def pred_matches(pred, C, t2_too=True):
    if pred is None:
        return False
    if (pred["stn"], pred["alg"], pred["add"], pred["t1"]) != \
            (C["stn"], C["alg"], C["add"], C["t1"]):
        return False
    if pred["t2"] is None:
        return True                    # ext row lacking a pub hit only:
                                       # seg rows are always rendered now
    return pred["t2"] == C["t2"]


def pred_matches_strict(pred, C):
    """177 (CEO): the CLOSURE law's judge - a row is closed ONLY if
    the model PROVES the render equals iso, t2 included.  The
    pred_matches t2 wildcard (fd54 lit seats read the LEDATA word,
    which the model never reads) must NEVER certify closure: an
    untouched fd54 seat shape-matches the T row while its rendered
    t2 (the lit word) is the whole divergence (the F-c class)."""
    return pred is not None and pred.get("t2") is not None \
        and pred_matches(pred, C, t2_too=True)


def shape_ok(grp, sub):
    """Expected subrecord shape per U-A group (162 sec 4 sub-classes)."""
    if grp == "FM-A":
        return sub["loc"] == 2 and sub["kind"] == "ext" and \
            sub["fd"] in (0x56, 0x52)
    if grp == "D-disp":
        return sub["loc"] == 3 and sub["kind"] == "seg" and \
            sub["fd"] == 0x50 and (sub["fd"] >> 2) & 1 == 0
    if grp == "FM-E-seg":
        return sub["loc"] == 5 and sub["kind"] == "seg" and \
            sub["fd"] == 0x50 and (sub["fd"] >> 2) & 1 == 0
    if grp == "FM-E-ext":
        return sub["loc"] == 5 and sub["kind"] == "ext" and \
            sub["fd"] == 0x52 and (sub["fd"] >> 2) & 1 == 0
    if grp == "F-lit":
        return sub["loc"] == 2 and sub["kind"] == "seg" and \
            sub["fd"] == 0x54 and (sub["fd"] >> 2) & 1 == 1
    if grp == "F-c":
        return sub["loc"] == 2 and sub["kind"] == "seg" and \
            sub["fd"] == 0x50 and (sub["fd"] >> 2) & 1 == 0
    return False


class Classifier:
    """Species law over fm rows (162 sec 4); validated 300/300 against
    final300's per-row grp fields on the H side."""

    def __init__(self, side):
        self.side = side

    def anchored_at(self, soff):
        """Every (stem, m, sub, base) anchored at the exact soff (any
        shape/render) - the seat-ownership probe behind the 185 laws."""
        hits = []
        for stem, m in self.side.mods.items():
            for sub in m["fx"]:
                b = self.side.base_of(stem, sub["seg_omf"])
                if b is not None and b + sub["int"] == soff:
                    hits.append((stem, m, sub, b))
        return hits

    def fc_seat(self, fr):
        """The F-c signature (185): the unique anchored loc2 fd50 P=0
        seg seat whose LEDATA word == iso t2 and whose census C equals
        the additive fd54 render word+tb (the pre-stamp lit form's
        render: word == iso_t2, tb == base -> C = iso + base).  The
        live stamp on such a seat renders word+tb+disp = 2*iso+1 (the
        ledword-blind 176 stamp), so pred_matches-vs-C cannot anchor
        it - this probe is the anchor.  -> (stem, m, sub, base) or None.

        186 vacuous-signature hardening (boot-60 regression, ord 31):
        the signature passed VACUOUSLY on base-0 public seats with
        word 0x0000, T.t2 0x0000, C.t2 0x0000, tb 0 (word == T.t2 and
        C == word + tb both degenerate to 0 == 0).  Both guards now
        required: (a) the stem must be anchored - pub-derived base
        non-None (the stub stems are unanchored by construction);
        (b) the stamped seat's current disp must equal the 176 comp
        authoring law disp == (T.t2 - base + 1) & 0xFFFF (the real F-c
        seats carry exactly that boot-58b stamp; ext16fix mints carry
        disp = t2 + 1 against base-0 publics, FM-A cell stamps carry
        cell_start + 1 - all killed by (b))."""
        T, C = fr["T"], fr["C"]
        hits = []
        for stem, m, sub, b in self.anchored_at(fr["soff"]):
            if b is None:                       # (a) anchored stems only
                continue
            if not shape_ok("F-c", sub) or sub["word"] is None \
                    or sub["disp"] is None:
                continue
            if sub["disp"] != (T["t2"] - b + 1) & 0xFFFF:   # (b) 176 stamp
                continue
            tb = seg_tb(self.side, stem, m, sub, b)
            if sub["word"] == T["t2"] and \
                    C["t2"] == (sub["word"] + tb) & 0xFFFF:
                hits.append((stem, m, sub, b))
        return hits[0] if len(hits) == 1 else None

    def ua2_stub_seat(self, fr):
        """RETIRED (186 fix): the fd50-stub seat probe (anchored +
        stray scan) over-matched on stray fd50-stub lookalikes - the
        boot-61 window gen false-excluded 218 comp-owned rows via the
        classify d-(0,1) call.  The UA2 family is now refused by the
        static census test T.t1 in ORD_TARGET_UA2 (see classify)."""
        raise NotImplementedError("retired: use the static "
                                  "ORD_TARGET_UA2 census test")

    def anchored_hit(self, fr, target="C", strict=False):
        """Unique anchored subrecord at the row's seat rendering the
        given census side (C = the stale cand render; T = the iso
        row -> the seat is ALREADY closed on the live tree), else
        None.  strict = the 177 closure law: t2 must match exactly
        (no wildcard) - only a PROVEN iso render certifies a closure.
        179 stray law: a module unanchored in the MAP (the 0x187
        class) carries locate's base := soff - int derivation;
        anchored renders win, else a UNIQUE stray certifies.
        185 closure-stray law: a strict (closure) cert from a stray
        requires kind == "seg" - the derived base must be LOAD-BEARING
        (a SEGDEF-target row renders through tb = the derived base,
        so the cert actually places the seat); an EXTDEF-target row
        renders pub-anchored wherever it sits, so a derived-base cert
        from one is a lookalike coincidence (it blind-certified the
        open 25:0x1a8f D-disp row away from the 176 manifest)."""
        soff = fr["soff"]
        want = fr[target]
        anch = []
        stray = []
        for stem, m in self.side.mods.items():
            for sub in m["fx"]:
                b = self.side.base_of(stem, sub["seg_omf"])
                if b is not None:
                    if b + sub["int"] != soff:
                        continue
                    bucket = anch
                else:
                    if sub["int"] > soff:
                        continue
                    b = soff - sub["int"]
                    if strict and sub["kind"] != "seg":
                        continue      # 185: no load-bearing base, no cert
                    bucket = stray
                rp = render_pred(self.side, m, sub, b, stem)
                ok = pred_matches_strict(rp, want) if strict \
                    else pred_matches(rp, want)
                if ok:
                    bucket.append((stem, m, sub))
        hits = anch if anch else stray
        return hits[0] if len(hits) == 1 else None

    def classify(self, fr):
        """-> (grp-or-tentative or None, reason)."""
        T, C = fr["T"], fr["C"]
        if T["alg"] == 1:
            return None, "excl FM-B import-ordinal"
        if T["stn"] == 5 and C["stn"] == 2:
            return None, "excl FM-C PTR32-species"
        if T["stn"] == 3 and C["stn"] == 3:
            hit = self.anchored_hit(fr)
            if hit is None:
                return "D-disp?", "stn3 unanchored -> D-disp candidate (stray)"
            sub = hit[2]
            if shape_ok("D-disp", sub):
                return "D-disp", "D-disp"
            return None, f"excl stn3 ext-family (fd {sub['fd']:#x}, D-b/D-c)"
        if T["stn"] == 5 and C["stn"] == 5:
            hit = self.anchored_hit(fr)
            if hit is not None and hit[2]["kind"] == "ext":
                # 172 adjudication: the ord-21 op21_* fd52 pub-binding
                # rows are class (c) pubdef-shift = unit U-C, not U-A.
                return None, "excl FM-E ext pubdef-shift (U-C ord21)"
            if hit is None and self.anchored_hit(fr, "T", strict=True) is not None:
                # 176 closure law: a census FM-E-ext row whose seat
                # now renders the ISO (5,0,0,self) PTR32 row = a
                # prior unit (U-C's pubdef-shift cell) closed it;
                # the seat is not a TASM fd52 seat.  Unit U-C's
                # family per 172, and already tied - not U-A.
                return None, "excl FM-E ext closed by U-C (render==iso)"
            return "FM-E", "FM-E"
        if T["stn"] == 2 and C["stn"] == 2:
            if T["t1"] != C["t1"]:
                return None, "excl stn2 cross-seg"
            d = C["t2"] - T["t2"]
            if d in (0, 1):
                if T["t1"] in ORD_TARGET_UA2:
                    # 175 R3: T.t1 42/1 = the cross-seg UA2 family
                    # (ord-27 -> seg 42, ord-41 -> seg 1); U-A refuses,
                    # U-A2's live-regen owns the rows.  186 fix: STATIC
                    # census test.  The former seat probe (fd50-stub
                    # scan incl. strays) over-matched on stray
                    # fd50-stub lookalikes - the boot-61 window gen
                    # excluded 218 comp-owned rows (ords 10/13/14/31/
                    # 34/35 FM-A families reverted to their open TASM
                    # fd56 forms: TASM rebuilds the tree every boot,
                    # comp is their only re-stamper).
                    return None, "excl UA2 cross-seg family (175 R3)"
                return "FM-A", f"FM-A delta {d}"
            if T["t2"] == 0 and C["t2"] >= 0x8000:
                return None, "excl ord24 self-rel outlier"
            # 185 F-c probe BEFORE the F-lit shape test: the stamped
            # ledword seats no longer render the census C, so the
            # anchored_hit path below cannot see them.
            if self.fc_seat(fr) is not None:
                return "F-c", "F-c ledword seat (word==iso t2, C==fd54 render)"
            hit = self.anchored_hit(fr)
            if hit is None:
                return "F-lit?", "stn2 unanchored -> F-lit candidate (stray)"
            sub = hit[2]
            if shape_ok("F-lit", sub):
                return "F-lit", "F-lit"
            return None, f"excl stn2 non-lit family (fd {sub['fd']:#x}, F-c)"
        return None, "excl unclassified species"


def locate(side, fr, grp):
    """Find the unique (stem, m, sub, base) for one U-A row: anchored
    match first, then the stray scan (base := soff - int; anchored
    modules excluded - a stray is by construction an unanchored module;
    delta==base constrain for FM-E/D-disp).  FM-E rows try the seg
    shape first, then the ext shape (stray mint cells may be fd52)."""
    soff, C = fr["soff"], fr["C"]
    shapes = ["FM-E-seg", "FM-E-ext"] if grp == "FM-E" else [grp]
    hits = []
    for shape in shapes:
        for stem, m in side.mods.items():
            for sub in m["fx"]:
                if not shape_ok(shape, sub):
                    continue
                b = side.base_of(stem, sub["seg_omf"])
                if b is None or b + sub["int"] != soff:
                    continue
                if grp == "F-c":
                    # 185: the live stamp renders word+tb+disp (=
                    # 2*iso+1), not the census C - anchor on the F-c
                    # signature (word == iso t2, C == the fd54 render)
                    # instead of pred_matches.  186 hardening: anchored
                    # stem + the 176 comp authoring disp (kills the
                    # vacuous base-0 matches, boot-60 ord-31 regression).
                    keep = b is not None and \
                        sub["word"] == fr["T"]["t2"] and \
                        sub["disp"] is not None and \
                        sub["disp"] == (fr["T"]["t2"] - b + 1) & 0xFFFF and \
                        C["t2"] == (sub["word"] +
                                    seg_tb(side, stem, m, sub, b)) & 0xFFFF
                else:
                    keep = pred_matches(render_pred(side, m, sub, b, stem), C)
                if keep:
                    hits.append((stem, m, sub, b))
        if hits:
            break
    if len(hits) == 1:
        return hits[0], "anchored"
    if grp == "F-c":
        return None, "F-c: no unique anchored ledword seat"
    delta = C["t2"] - (fr["T"]["t2"] if fr["T"]["t1"] == C["t1"] else 0)
    hits = []
    for shape in shapes:
        for stem, m in side.mods.items():
            for sub in m["fx"]:
                if not shape_ok(shape, sub):
                    continue
                if side.base_of(stem, sub["seg_omf"]) is not None:
                    continue              # strays live in unanchored mods
                if sub["int"] > soff:
                    continue
                b = soff - sub["int"]
                if grp in ("FM-E", "D-disp") and b != delta:
                    continue
                t2_too = grp != "F-lit"   # fd54 render needs the img word
                if pred_matches(render_pred(side, m, sub, b, stem), C, t2_too):
                    hits.append((stem, m, sub, b))
        if hits:
            break
    uniq = {(h[0], h[2]["ledata_off"], h[2]["mpo"]) for h in hits}
    if len(uniq) == 1:
        h = hits[0]
        return (h[0], h[1], h[2], h[3]), f"stray(base={h[3]:#x})"
    return None, f"stray scan: {len(hits)} hits {sorted(uniq)[:4]}"


def _enc_existing_idx(raw, p):
    """Copy the existing index datum bytes at raw[p:] (1- or 2-byte form
    via the wave-2.5 law)."""
    return raw[p:p + 2] if raw[p] & 0x80 else raw[p:p + 1]


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--census", default="/tmp/FMCensus162")
    ap.add_argument("--objdir", default=os.path.join(
        REPO, ".vm", "work", "SKEL43", "OBJ"))
    ap.add_argument("--maph", default="/tmp/s43out/HH16.MAP")
    ap.add_argument("--mapu", default="/tmp/s43out/DGUNL.MAP")
    ap.add_argument("--out", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "comp_fix_sites.json"))
    a = ap.parse_args()

    final300 = json.load(open(os.path.join(a.census, "final300.json")))
    fm300 = json.load(open(os.path.join(a.census, "fm300.json")))
    order_sites = json.load(open(os.path.join(
        REPO, "src2", "skel43", "order_sites.json")))

    print(f"loading H side ({a.maph})", file=sys.stderr)
    HS = Side("H", a.maph, a.objdir, "U")
    print(f"loading U side ({a.mapu})", file=sys.stderr)
    US = Side("U", a.mapu, a.objdir, "H")

    def norm_rows(prefix):
        rows = []
        for key in sorted((k for k in fm300 if k.startswith(prefix)),
                          key=lambda k: int(k[1:])):
            for fr in fm300[key]["fm"]:
                rows.append(dict(fr, ord=int(key[1:]),
                                 T=fr["T"] if isinstance(fr["T"], dict)
                                 else parse_tc(fr["T"]),
                                 C=fr["C"] if isinstance(fr["C"], dict)
                                 else parse_tc(fr["C"])))
        return rows

    h_rows, u_rows = norm_rows("H"), norm_rows("U")

    # ---- classifier validation on H against final300 (300/300) ----
    hc = Classifier(HS)
    final_by_key = {(r["ord"], r["soff"]): r for r in final300}
    mism = []
    for fr in h_rows:
        if hc.anchored_hit(fr, "T", strict=True) is not None:
            # 177 closure law: prior units closed this row on the
            # live tree (render==iso); classification is moot - the
            # classify() exclusion is the right answer, not drift.
            continue
        grp, why = hc.classify(fr)
        ref = final_by_key.get((fr["ord"], fr["soff"]))
        if ref is None:
            mism.append((fr["ord"], hex(fr["soff"]), grp, "NO-REF"))
            continue
        expect = ref["grp"]
        if ref["grp"] == "FM-D":
            expect = "D-disp" if ref.get("kind") != "ext" else None
        elif ref["grp"] == "FM-F":
            # 177 adjudication (CEO): species over label.  The F-c
            # seats (17:4 18:1 25:1) are loc2 fd54 SEGDEF own-seg =
            # the F-lit species; the census "non-lit" rel label
            # parked an INHERITED label, not a falsified route.
            # F-lit/F-c route + the pred==iso assert is the judge.
            t2v = fr["T"]["t2"] if isinstance(fr["T"], dict) else None
            expect = None if t2v == 0 else "F-lit"
        elif ref["grp"] == "FM-E":
            # 172: FM-E kind ext (ord-21 op21_*) = U-C pubdef-shift
            expect = None if ref.get("kind") == "ext" else "FM-E"
        elif ref["grp"] in ("FM-B", "FM-C"):
            expect = None
        got = grp.rstrip("?") if grp else None
        if got == "F-c" and expect == "F-lit":
            got = "F-lit"        # 185: F-c = the additive-era refinement
                                 # of the FM-F species (hard signature)
        if got != expect:
            # campaign-evolution law: a census row whose family is
            # EXCLUDED (expect None) and which no longer anchors in
            # the live tree (classify -> tentative "?") = a row
            # closed by a PRIOR unit (ext40disp/U-C/... restamped
            # the seat; the census C-side render is stale). Not
            # classifier drift; skip-with-count, no FATAL.
            if expect is None and grp and grp.endswith("?"):
                continue
            # 185 evolution law: the UA2-stamped seats (175 R3 stubs)
            # are U-A2's rows; U-A's refusal is the right answer.
            if grp is None and expect == "FM-A" and "UA2" in why:
                continue
            mism.append((fr["ord"], hex(fr["soff"]), got, expect))
    print(f"classifier cross-check vs final300: {len(mism)} mismatches / "
          f"{len(h_rows)} rows", file=sys.stderr)
    for mm in mism[:25]:
        print(f"  ord {mm[0]} seat {mm[1]}: law={mm[2]} final300={mm[3]}",
              file=sys.stderr)
    if mism:
        print("FATAL: classifier disagrees with the machine truth",
              file=sys.stderr)
        return 1

    manifest, excl, ostamp_hits = [], defaultdict(list), []
    nfail = 0
    nclosed_kept = 0
    # census-exclusion authority (the 175 ruling): a row whose
    # final300 family is excluded (D-b, F-c, FM-B, FM-C, FM-E-ext,
    # ord-24 self-rel, cross-seg) NEVER enters the manifest, even if
    # the live-tree classify drifts it to a U-A shape after a prior
    # unit's restamp (the 0xd66/0x306a class: ext40disp-restamped
    # D-b seats render unanchored -> D-disp? candidate).
    def census_expect(r):
        g = r["grp"]
        if g == "FM-D":
            return "D-disp" if r.get("kind") != "ext" else None
        if g == "FM-F":
            # 177 (CEO): species over label - F-c seats are the
            # F-lit species (loc2 fd54 SEGDEF own-seg); the route +
            # pred==iso assert is the judge.  The ord-24 self-rel
            # outliers (T t2 = 0000, parked per 021 rig) stay out.
            if str(r.get("T", "")).endswith(":0000"):
                return None
            return "F-lit"
        if g == "FM-E":
            return None if r.get("kind") == "ext" else "FM-E"
        if g in ("FM-B", "FM-C"):
            return None
        return g
    closed_prior = 0
    for side, side_name, rows in ((HS, "H", h_rows), (US, "U", u_rows)):
        cls = Classifier(side)
        for fr in rows:
            ref = final_by_key.get((fr["ord"], fr["soff"]))
            if ref is not None and census_expect(ref) is None:
                excl["excl census-authority (prior-unit family)"] \
                    .append(f"{side_name}{fr['ord']}:{fr['soff']:#06x}")
                closed_prior += 1
                continue
            closed = cls.anchored_hit(fr, "T", strict=True)
            if closed is not None:
                # 188 RC-geometry law (steering 6/7): closure-certified
                # census-candidate seats STAY in the manifest.  The comp
                # stamps are the DGROUP tile-order geometry input (the
                # 144 s3 splice-eq / s5 cross-tile gate consumes the
                # FIXUPP body shape; the RC Gate E finalizer regressed
                # at boot-60..62 when the stamp set shrank).  Author
                # from the certifying seat: disp = iso - word - tb, and
                # for word-0xffff seats that reproduces the 176-era disp
                # byte-for-byte (fixdiff- AND geometry-stable).
                cstem, cm, csub = closed
                if csub["kind"] == "ext":
                    # 188: an ext-native/mint closed form (render==iso):
                    # the iso row is EXTDEF-resolved (add=1) - a comp
                    # segdef stamp would flip the add bit.  The ext
                    # geometry belongs to the mint pass, not comp's
                    # stamp set (excluded at HEAD-era too; the rows
                    # stay fixdiff-closed via the mint manifest).
                    excl["closed ext-native (render==iso; mint geometry)"] \
                        .append(f"{side_name}{fr['ord']}:{fr['soff']:#06x}")
                    closed_prior += 1
                    continue
                if csub["word"] is None or csub["kind"] != "seg" \
                        or csub["fd"] != 0x50 or (csub["fd"] >> 2) & 1:
                    print(f"FATAL closed seat {cstem} ord {fr['ord']} "
                          f"{fr['soff']:#06x}: foreign closed form "
                          f"loc{csub['loc']} {csub['kind']} fd "
                          f"{csub['fd']:#04x} - not a comp stamp",
                          file=sys.stderr)
                    nfail += 1
                    continue
                if fr["T"]["t1"] in ORD_TARGET_UA2:
                    # a closed UA2-family seat (ord-27 stamps render iso)
                    # is U-A2's geometry - comp must not re-stamp it
                    # (ua2_fix owns the row; double stamps would fight).
                    excl["excl UA2 cross-seg family (175 R3)"] \
                        .append(f"{side_name}{fr['ord']}:{fr['soff']:#06x}")
                    continue
                cbase = side.base_of(cstem, csub["seg_omf"])
                if cbase is None:
                    cbase = fr["soff"] - csub["int"]
                grp = {2: "FM-A", 3: "D-disp", 5: "FM-E"}[csub["loc"]]
                hit, how = (cstem, cm, csub, cbase), \
                    "closed (188 geometry law)"
                nclosed_kept += 1
            else:
                grp, why = cls.classify(fr)
                if grp is None:
                    excl[why].append(f"{side_name}{fr['ord']}:{fr['soff']:#06x}")
                    continue
                grp = grp.rstrip("?")
                hit, how = locate(side, fr, grp)
                if hit is None:
                    print(f"FATAL locate {side_name} ord {fr['ord']} seat "
                          f"{fr['soff']:#06x} grp {grp}: {how}", file=sys.stderr)
                    nfail += 1
                    continue
            stem, m, sub, base = hit
            T, C = fr["T"], fr["C"]
            raw = sub["raw"]
            b0, mpobyte = raw[0], raw[1]
            note = f"{grp} {how}"
            # ---- route + new bytes + predicted render ----
            if grp == "FM-A":
                # The add-bit law is rig-measured (021 sec 2, /tmp/rig107
                # 7-encoding matrix): TLINK 7.1.30.1 keys the NE add bit on
                # the TARGET METHOD - EXTDEF rows render `02 04` whatever
                # their P bit / disp (fd52 disp=0000 measured `02 04`),
                # the T0 SEGDEF form is the only `02 00` render.  So the
                # fix is the st2a0 SEGDEF re-stamp, which requires the
                # target segment to exist as a SEGDEF in the module:
                # true for every same-seg FM-A row, false for the
                # cross-seg ords (27 -> seg 42, 41 -> seg 1), which no
                # in-place subrecord rewrite can close.
                seat_t1 = neord(m["segname_of"].get(sub["seg_omf"]))
                if seat_t1 != T["t1"]:
                    excl["cross-seg FM-A (iso tgtA=%d != cell seg %d; "
                         "no in-module target SEGDEF - EXTDEF forms render "
                         "02 04 per 021 sec 2 rig; CEO adjudication needed)"
                         % (T["t1"], seat_t1)].append(
                             f"{side_name}{fr['ord']}:{fr['soff']:#06x}")
                    continue
                route = "segdef-restamp"
                if sub["word"] is None:
                    print(f"FATAL {stem}: seat word unrenderable (185) "
                          f"ord {fr['ord']} {fr['soff']:#06x}", file=sys.stderr)
                    nfail += 1
                    continue
                disp = (T["t2"] - sub["word"] - base) & 0xFFFF
                new = bytes([b0, mpobyte, 0x50]) + omf_idx(sub["seg_omf"]) + \
                    struct.pack("<H", disp) + b"\x70\x70"
                segidx = sub["seg_omf"]
                pred = {"stn": 2, "alg": 0, "add": 0, "t1": seat_t1,
                        "t2": (sub["word"] + base + disp) & 0xFFFF}
                note += "; loc2 EXTDEF -> fd50 SEGDEF re-stamp (T0 add-bit law, 021 sec 2; 185 ledword disp)"
            elif grp in ("F-lit", "F-c"):
                if sub["word"] is None:
                    print(f"FATAL {stem}: seat word unrenderable (185) "
                          f"ord {fr['ord']} {fr['soff']:#06x}", file=sys.stderr)
                    nfail += 1
                    continue
                route = "segdef-restamp"
                # 185 authoring: disp := iso - word - base; the pred
                # renders word + tb + disp = iso EXACT.  F-lit seats
                # (word 0xffff) reproduce the shipped bytes; F-c seats
                # (word == iso) re-author disp = (-base) & 0xFFFF.
                disp = (T["t2"] - sub["word"] - base) & 0xFFFF
                new = bytes([b0, mpobyte, 0x50]) + _enc_existing_idx(raw, 3) + \
                    struct.pack("<H", disp) + b"\x70\x70"
                segidx = sub["idx"]
                pred = {"stn": sub["loc"], "alg": 0, "add": 0,
                        "t1": neord(m["segname_of"].get(sub["seg_omf"])),
                        "t2": (sub["word"] + base + disp) & 0xFFFF}
                note += ("; F-c fd50 re-stamp: word rides the iso value, "
                         "disp := iso - word - base" if grp == "F-c"
                         else "; fd54 lit+base -> fd50 disp re-stamp (185 ledword disp)")
            elif grp == "FM-E" and sub["kind"] == "ext":
                route = "extdisp-inplace"
                disp = (sub["disp"] - base) & 0xFFFF
                new = raw[:-2] + struct.pack("<H", disp)
                segidx = sub["idx"]
                extname = m["mn"].extdefs[sub["idx"] - 1]
                pimg = side.pub_img(extname)
                if pimg is None:
                    print(f"FATAL {stem}: ext {extname!r} not in {side.name} "
                          "MAP", file=sys.stderr)
                    nfail += 1
                    continue
                pred = {"stn": 5, "alg": 0, "add": 0, "t1": pimg[0],
                        "t2": (pimg[1] + disp - 1) & 0xFFFF}
                note += "; loc5 EXTDEF disp re-bind in place"
            else:  # D-disp / FM-E seg: fd50 in-place disp + pad
                route = "segdisp-inplace"
                if sub["word"] is None:
                    print(f"FATAL {stem}: seat word unrenderable (185) "
                          f"ord {fr['ord']} {fr['soff']:#06x}", file=sys.stderr)
                    nfail += 1
                    continue
                # 185 authoring: disp := iso - word - base (the old
                # disp - base folded the word implicitly; word-0xffff
                # seats reproduce the shipped bytes byte-for-byte).
                disp = (T["t2"] - sub["word"] - base) & 0xFFFF
                new = raw[:3] + _enc_existing_idx(raw, 3) + \
                    struct.pack("<H", disp) + b"\x70\x70"
                segidx = sub["idx"]
                pred = {"stn": sub["loc"], "alg": 0, "add": 0,
                        "t1": neord(m["segname_of"].get(sub["seg_omf"])),
                        "t2": (sub["word"] + base + disp) & 0xFFFF}
                note += "; fd50 disp := iso - word - base, 70 70 pad (185)"
            if pred != {"stn": T["stn"], "alg": T["alg"], "add": T["add"],
                        "t1": T["t1"], "t2": T["t2"]}:
                print(f"FATAL render {side_name} ord {fr['ord']} {stem} "
                      f"seat {fr['soff']:#06x}: pred {pred} != iso {T}",
                      file=sys.stderr)
                nfail += 1
                continue
            for ostem, oe in order_sites.items():
                if oe.get("side") == side_name and oe.get("seg") == pred["t1"] \
                        and oe.get("lo", 1) <= fr["soff"] <= oe.get("hi", 0):
                    note += f"; OVERLAP order_stamp {ostem}"
                    ostamp_hits.append(
                        f"{side_name} ord {fr['ord']} seat "
                        f"{fr['soff']:#06x} ({stem}) overlaps order_stamp "
                        f"cell {ostem} seg {oe.get('seg')} "
                        f"[{oe.get('lo'):#x},{oe.get('hi'):#x}]")
            manifest.append({
                "stem": stem, "side": side_name, "ord": fr["ord"],
                "soff": fr["soff"], "seg": sub["seg_omf"],
                "ledata_off": sub["ledata_off"], "mpo": sub["mpo"],
                "int": sub["int"], "base": base,
                "old_bytes": raw.hex(" "), "new_bytes": new.hex(" "),
                "route": route, "idx": segidx, "disp": disp,
                "tgt": f"{T['t1']}:{T['t2']:04x}", "grp": grp,
                "note": note})
    if nfail:
        print(f"FATAL: {nfail} rows failed locate/render", file=sys.stderr)
        return 1

    manifest.sort(key=lambda s: (s["side"], s["ord"], s["soff"]))
    dup = defaultdict(int)
    for s in manifest:
        dup[(s["stem"], s["ledata_off"], s["mpo"])] += 1
    d2 = {k: v for k, v in dup.items() if v > 1}
    if d2:
        print(f"FATAL duplicate seats: {sorted(d2)[:8]}", file=sys.stderr)
        return 1
    excl_n = {k: len(v) for k, v in excl.items()}
    per_grp = {}
    for s in manifest:
        per_grp[s["grp"]] = per_grp.get(s["grp"], 0) + 1
    out = {
        "meta": {
            "unit": "U-A comp/add-bit re-stamp (readout 162 ladder, ticket 168)",
            "n_seats": len(manifest),
            "per_side": {s: sum(1 for x in manifest if x["side"] == s)
                         for s in ("H", "U")},
            "per_route": {r: sum(1 for x in manifest if x["route"] == r)
                          for r in sorted({x["route"] for x in manifest})},
            "per_grp": per_grp,
            "closed_kept_188": nclosed_kept,
            "exclusions": dict(sorted(excl_n.items())),
            "order_stamp_overlap": ostamp_hits,
            "laws": {
                "render": "185 seat-ledword additive law (boot-59-census "
                          "proven, no -1): SEGDEF-target rows render "
                          "tgtB = (word_seat + tb + disp) & 0xFFFF; "
                          "fd54 P=1: (word + tb).  word_seat = the 2-B LE "
                          "LEDATA image word at the seat; tb = the fixing "
                          "module's contribution base IN THE TARGET seg "
                          "(own-seg = pub-derived base; foreign 0-B "
                          "_FARDATA stub -> 0; foreign 0-B _TEXT stub -> "
                          "the _TEXT physical's MAP length; foreign with "
                          "pubs -> pub-derived).  EXTDEF-target rows keep "
                          "their measured laws (loc2 pub+disp add=1; "
                          "loc3/5 pub+disp-1/pub) - UNCHANGED.",
                "segdef-restamp": "FM-A same-seg + F-lit + F-c: fd5X -> "
                          "[b0][mpo][0x50][omf_idx(seg)][disp16][70 70], "
                          "disp = (iso_t2 - word - tb) & 0xFFFF, t2 = "
                          "word + tb + disp = iso; word-0xffff seats "
                          "reproduce the shipped bytes (closure "
                          "preserved), F-c seats (word == iso_t2) "
                          "re-author disp = (-tb) & 0xFFFF",
                "segdisp-inplace": "fd50 disp = (iso_t2 - word - base) "
                          "& 0xFFFF + 70 70 pad; word-0xffff seats "
                          "byte-stable with the 176 shipped form",
                "extdisp-inplace": "loc5 fd52 disp -= cell_start in place (FM-E stray cells; ext law unchanged)",
                "closure": "177 strict closure under the additive pred: "
                          "word+tb+disp == iso (or word+tb for fd54).  "
                          "185 stray law: strays judge only when the "
                          "seat lives in NO anchored module; strict stray "
                          "certs require kind == seg (load-bearing base).",
                "188-rc-geometry": "Closure-certified census-candidate "
                          "seats STAY in the manifest: the comp stamps "
                          "(fd50 + 70 70 pad) are the DGROUP tile-order "
                          "geometry input consumed by the RC Gate E "
                          "finalizer (144 s3 splice-eq / s5 cross-tile "
                          "gate).  Boot-60..62 regressed when the stamp "
                          "set shrank (the seg-43 tail permuted: cand "
                          "0x79740 rows carried soff 0x1469/0x0672 where "
                          "iso has 0x001c/0x0024).  Authoring from the "
                          "certifying seat: disp = (iso - word - tb) & "
                          "0xFFFF - byte-identical to the 176-era stamps "
                          "for word-0xffff seats (the boot-59-green "
                          "geometry), fixdiff-stable under 185 for all.",
                "F-c": "anchored loc2 fd50 P=0 seg seat with word == "
                          "iso_t2 and C.t2 == word + tb (the fd54 "
                          "render): the 176 stamp rendered 2*iso+1; "
                          "re-authored to close.",
                "ua2-refusal": "census FM-A rows with iso T.t1 in (42, "
                          "1) = the cross-seg UA2 family (175 R3); U-A "
                          "refuses them statically (no seat probe - the "
                          "186 fd50-stub probe over-matched on stray "
                          "lookalikes and false-excluded 218 comp-owned "
                          "rows at the boot-61 window: TASM rebuilds the "
                          "tree every boot and comp is the sole "
                          "re-stamper of its FM-A families).",
            },
        },
        "seats": manifest,
    }
    with open(a.out, "w") as f:
        json.dump(out, f, indent=1)
    print(f"wrote {a.out}: {len(manifest)} seats "
          f"({out['meta']['per_side']}, "
          f"{nclosed_kept} closure-certified kept per 188 geometry law) ",
          file=sys.stderr)
    print(f"routes: {out['meta']['per_route']}", file=sys.stderr)
    print(f"exclusions: {excl_n}", file=sys.stderr)
    print(f"order_stamp overlaps: {len(ostamp_hits)}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
