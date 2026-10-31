#!/usr/bin/env python3
"""gen_ua2_sites.py - build the U-A2 cross-seg FM-A provider-stub manifest.

Unit U-A2 (175 Ruling 3; the 168 sec 2 / 175 R3 deferral): the 20
cross-seg FM-A rows per binary (ord-27 x5 -> tgt seg 42, ord-41 x15 ->
tgt seg 1) whose in-place closure died twice:

  - EXTDEF forms (fd56 / fd52+disp) render NE `02 04` add=1 ALWAYS
    (the 021 sec 2 rig matrix; the add bit is TARGET-METHOD-keyed).
  - the 147-era host-side stub-SEGDEF injection was swept out at the
    boot-44c falsifier (158) alongside the far-row M0 fold deaths; the
    sweeping note blames "stub collides with the resident export", but
    the two cited overflow rows are loc5/loc3 F1b/FI far rows
    (SEG12C:0256 Op1_41cb, SEG12C:058D Op10_1e29) - the M0-fold class,
    not loc2 fd50 rows.  The fd50+stub route was never individually
    falsified by a green campaign link.

The 175 ruling: closure = SOURCE-SIDE provider stubs.  This manifest
binds each seat's injected fd52 EXTDEF row (ext16fix's F3x output, the
only emitter of those anchors) to the IN-MODULE zero-length provider
SEGDEF that TASM now emits from the edited stems (decomp/skel43/
{H,U}048E843 + {H,U}018748E carry `_FARDATA SEGMENT PARA PUBLIC
'FAR_DATA'`; {H,U}0000E8 + {H,U}00E8A2D carry `_TEXT SEGMENT BYTE
PUBLIC 'CODE'`).  ua2_fix.py rewrites the subrecord in place:

    [b0][mpo][0x52][extidx][disp lo][disp hi]          (ext16fix F3x)
 -> [b0][mpo][0x50][stubidx][disp lo][disp hi][0x70][0x70]   (UA2 T0)

The disp16 law (185 seat-ledword additive, boot-59-census-proven, no
-1): a SEGDEF-target fd50 P=0 row renders `tgtB = (word_seat + tb +
disp) & 0xFFFF` where word_seat = the 2-byte LE LEDATA image word AT
the seat (all 40 seats carry 0xffff) and tb = the stub's contribution
base IN THE TARGET physical from the side MAP's "Start Length Name
Class" table (_FARDATA -> FAR_DATA len 0 -> tb 0, disp = iso + 1 KEPT
byte-identical; _TEXT -> name-merge into the _TEXT physical ->
tb = the MAP _TEXT length, disp REWRITTEN = (iso + 1 - tb) & 0xFFFF
- the kept 0x4fbb-class disp renders iso + tb (observed open, fixdiff
41), the rewrite closes it).  The old law `tgtB = 0 + disp - 1` was
the word-blind special case of this law at tb 0.  Law chain:
st2a0 same-seg calibration (021 sec 2), c32fix live 58/58, the 147
probe U1/U2 (fd50 + stub SEGDEF under the production flags), and the
vendor's own rows: the vendor seat modules contributed nonzero bytes
to their OWN segments yet rendered 42:0x0000 - the base term
MUST be the target-segment contribution, not the fixing module's
own-segment base.  The gen accepts BOTH tree states (176 live-regen
law): the pre-stamp ext16fix fd52 EXTDEF row and the previous boot's
ua2 fd50+stub stamp (idempotent regen; the t2 target is re-derived
per row and the multiset assert judges).

NE tgtA = the stub SEGDEF's physical:
  - `_FARDATA` (0 B, class FAR_DATA): TLINK absorbs zero-length SEGDEFs
    into their class physical with no ordinal and a base-0 alias - the
    C0WH/C0WU `_FARDATA` precedent is LIVE in this exact link (declared
    at RSP line 3, listed in the boot-50 MAP at 002A:0000 = ord 42's
    base; no 44th physical, ord 2 stayed SEG02C).  The 147 U1/U2 probe
    measured precisely this resolution for a 0-B stub SEGDEF.
  - `_TEXT` (0 B, class CODE): name-merges into the existing _TEXT
    physical (created by CGPADH/C0WH at the RSP head, lines 2-3; the
    ord-41 cells link ~185 lines later).  No creation-order hazard.
The rejected alternative for seg 42 - naming the stub `SEG42D` - would
let a worst-case TLINK create the physical at the stub module's RSP
position (S43H16.RSP line 129-130, BEFORE segs 28..41 first appear)
and shift every later ordinal; `_FARDATA` replicates an already-live
link fact instead.  ext16fix's SEAT_SEGNAME={42:'SEG42D'} is the MINT
law (provider-public lookup), independent of this stub naming.

Collateral plane (asserted by this generator + ua2_fix): LEDATA bodies
byte-identical (the L9 image law - the stub adds no bytes), EXTDEF
records byte-identical (budget 156 s5 - the orphaned @Op42_0000 /
@Op1_0000 entries stay defined-but-unreferenced, TLINK-clean per the
021 sec 3 precedent; the mints themselves still land each boot because
ext16fix re-injects fd52 before ua2_fix runs), only the 40 seat
subrecords change, no modref/import delta, no new physical (segment
count stays 43), DGROUP untouched (the stubs join no group).

Usage (production, the RUN43 host window immediately before ua2_fix.py,
after gen_comp_fix_sites.py/gen_c32_sites.py per the 176 live-regen law;
MAP inputs = the prior boot's /tmp/s43out copies, absent = keep the
checked-in manifest):
    python3 decomp/skel43/gen_ua2_sites.py
Rig mode (host-side, pre-boot; simulates the stub SEGDEF index as
len(segdefs)+1 - the deterministic TASM first-declaration-order law,
the stub is declared LAST in each edited stem):
    python3 decomp/skel43/gen_ua2_sites.py --rig --objdir /tmp/ua2rig/OBJ
"""
import argparse, importlib.util, json, os, re, struct, sys
from collections import Counter, defaultdict

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
REC_LEDATA = (0xA0, 0xA2)
REC_FIXUPP = 0x9C
REC_EXTDEF = 0x8C
REC_SEGDEF = (0x98, 0x99)

STEMS = {
    "H048E843": dict(ord=27, target=42, base0="@Op42_0000$qnv",
                     stub=("FARDATA", "PARA", "FAR_DATA")),
    "U048E843": dict(ord=27, target=42, base0="@Op42_0000$qnv",
                     stub=("FARDATA", "PARA", "FAR_DATA")),
    "H018748E": dict(ord=27, target=42, base0="@Op42_0000$qnv",
                     stub=("FARDATA", "PARA", "FAR_DATA")),
    "U018748E": dict(ord=27, target=42, base0="@Op42_0000$qnv",
                     stub=("FARDATA", "PARA", "FAR_DATA")),
    "H0000E8": dict(ord=41, target=1, base0="@Op1_0000$qnv",
                    stub=("TEXT", "BYTE", "CODE")),
    "U0000E8": dict(ord=41, target=1, base0="@Op1_0000$qnv",
                    stub=("TEXT", "BYTE", "CODE")),
    "H00E8A2D": dict(ord=41, target=1, base0="@Op1_0000$qnv",
                     stub=("TEXT", "BYTE", "CODE")),
    "U00E8A2D": dict(ord=41, target=1, base0="@Op1_0000$qnv",
                     stub=("TEXT", "BYTE", "CODE")),
}
# The OBJ SEGDEF name TASM emits for the stub directive (the .ASM spells
# the reserved-name form without the leading underscore; TASM stores the
# plain name).
STUB_OBJNAME = {"FARDATA": "_FARDATA", "TEXT": "_TEXT"}
WANT = {("H", 27): 5, ("H", 41): 15, ("U", 27): 5, ("U", 41): 15}
ORD_TARGET = {27: 42, 41: 1}


def _load_objgate():
    spec = importlib.util.spec_from_file_location(
        "obj_gate", os.path.join(REPO, "src2", "skel27", "obj_gate.py"))
    og = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(og)
    return og


def _load_fpsidecar():
    spec = importlib.util.spec_from_file_location(
        "fp_sidecar", os.path.join(REPO, "src2", "skel43", "fp_sidecar.py"))
    fp = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(fp)
    return fp


OG = _load_objgate()
FP = _load_fpsidecar()
omf_idx = OG.omf_idx
_rd_idx = OG._rd_idx


class Fail(Exception):
    pass


def parse_records(data, path):
    recs, i = [], 0
    while i < len(data):
        if i + 3 > len(data):
            raise Fail(f"{path}: truncated record header at {i:#x}")
        t = data[i]
        ln = struct.unpack_from("<H", data, i + 1)[0]
        if i + 3 + ln > len(data) or ln < 1:
            raise Fail(f"{path}: bad record length {ln} at {i:#x}")
        body = data[i + 3:i + 3 + ln]
        ck = body[-1]
        core = body[:-1]
        if (-sum(core)) & 0xFF != ck:
            raise Fail(f"{path}: checksum mismatch rec {t:#04x} at {i:#x}")
        recs.append((t, core))
        i += 3 + ln
        if t in (0x8A, 0x8B):
            break
    if i != len(data):
        raise Fail(f"{path}: trailing bytes after MODEND")
    return recs


def walk_fixupp(body, path):
    """THE canonical FIXUPP walk - fp_sidecar.walk_fixupps verbatim (the
    003 sec 4 law: raw is the truth; the F-conditional frame law of the
    gcf.walk class desyncs on fd02 datum rows).  Yields (start, end,
    mpo, (fd, tkind, tidx, disp)) per subrecord."""
    for p0, _loc, fd, end, mpo in FP.walk_fixupps(body):
        tkind = tidx = disp = None
        F, frame = (fd >> 7) & 1, (fd >> 4) & 7
        T, targ = (fd >> 3) & 1, fd & 7
        q = p0 + 3
        if frame in (0, 1, 2):
            _f, q = _rd_idx(body, q)
        elif F == 0 and frame == 3:
            q += 2
        if T == 0:
            if targ == 3:
                tkind = "abs"
                tidx = struct.unpack_from("<H", body, q)[0]
                q += 2
            else:
                tidx, q = _rd_idx(body, q)
                tkind = {0: "seg", 1: "grp", 2: "ext"}.get(targ, f"?{targ}")
        elif (targ & 3) == 3:
            q += 2
        if fd in (0x02, 0x04, 0x10, 0x12, 0x50, 0x52, 0xA6):
            disp = struct.unpack_from("<H", body, q)[0]
            q += 2
        yield p0, end, mpo, (fd, tkind, tidx, disp)


def extdef_names(body):
    out, p = [], 0
    while p < len(body):
        nl = body[p]
        out.append(body[p + 1:p + 1 + nl].decode("latin1"))
        p += 1 + nl + 1
    return out


def segdef_rows(recs, path):
    """[(idx, name, class, len, acbp)] via the LNAMES walk (1- and 2-byte
    index laws both parsed)."""
    names = []
    for t, b in recs:
        if t == 0x96:
            p = 0
            while p < len(b):
                nl = b[p]
                names.append(b[p + 1:p + 1 + nl].decode("latin1"))
                p += 1 + nl
    out = []
    for t, b in recs:
        if t in REC_SEGDEF:
            acbp = b[0]
            slen = struct.unpack_from("<H", b, 1)[0]
            p = 1
            if (acbp >> 5) == 0:       # A=0 frame-method word present
                p += 2
            p += 2                     # length word
            ni, p = _rd_idx(b, p)
            ci, p = _rd_idx(b, p)
            nm = names[ni - 1] if ni - 1 < len(names) else f"?n{ni}"
            cl = names[ci - 1] if ci - 1 < len(names) else f"?c{ci}"
            out.append((len(out) + 1, nm, cl, slen, acbp))
    return out


def segtab_of(path):
    """185 tb source: the MAP 'Start Length Name Class' segment table
    -> {SEGDEF name: physical length} (first row per name wins).
    NAME keying, not NE ord: the live MAP carries two FAR_DATA rows at
    one ord (_FARDATA len 0 + SEG42D len 0x10) - the boot-proven 0-B
    stub tb is the stub's OWN-NAME row length (_FARDATA -> 0, _TEXT ->
    0x5376)."""
    segtab = {}
    in_segtab = False
    for ln in open(path, errors="replace"):
        if "Publics by Name" in ln or "Publics by Value" in ln:
            in_segtab = False
            continue
        if re.match(r"\s*Start\s+Length\s+Name\s+Class", ln):
            in_segtab = True
            continue
        m = re.match(r"\s+([0-9A-F]{4}):([0-9A-F]{4})\s+([0-9A-F]+)H\s+(\S+)\s+(\S+)\s*$",
                     ln)
        if m and in_segtab:
            segtab.setdefault(m.group(4), int(m.group(3), 16))  # grp3 = Length
    return segtab


def iso_cross_rows(iso_dir, side, ordn):
    import fixdiff  # decomp/tools (path set in main)
    path = os.path.join(iso_dir, "HH16.EXE" if side == "H" else "UNLOCK.EXE")
    T = fixdiff.load_ne(path, ordn)
    out = []
    for r in T["recs"]:
        if (r["stn"] == 2 and r["alg"] == 0 and not r["add"]
                and r["t1"] == ORD_TARGET[ordn]):
            out.append(r)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--objdir", default=".vm/work/SKEL43/OBJ")
    ap.add_argument("--out", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "ua2_sites.json"))
    ap.add_argument("--iso-dir", default=os.path.join(REPO, "iso_extract"))
    ap.add_argument("--rig", action="store_true",
                    help="rig mode: simulate the stub SEGDEF index as "
                         "len(segdefs)+1 (pre-TASM OBJs lack the stub)")
    ap.add_argument("--maph", default="/tmp/s43out/HH16.MAP",
                    help="H-side MAP (the 185 tb source: segment table)")
    ap.add_argument("--mapu", default="/tmp/s43out/DGUNL.MAP",
                    help="U-side MAP")
    a = ap.parse_args()
    sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
    segtab = {"H": segtab_of(a.maph), "U": segtab_of(a.mapu)}
    for side in ("H", "U"):
        for ordn in (27, 41):
            stubname = next(STUB_OBJNAME[c["stub"][0]] for c in STEMS.values()
                            if c["ord"] == ordn)
            if segtab[side].get(stubname) is None:
                raise Fail(f"{side} MAP {a.maph if side == 'H' else a.mapu}: "
                           f"no segment-table row for stub {stubname!r} "
                           "- the 185 tb source is missing")

    seats = []
    report = []
    for stem, cfg in sorted(STEMS.items()):
        side = stem[0]
        ordn = cfg["ord"]
        # 185 tb: the stub's OWN-NAME MAP row length (_FARDATA -> 0,
        # _TEXT -> the _TEXT physical length) - the boot-proven
        # contribution base in the target physical.
        tb = segtab[side][STUB_OBJNAME[cfg["stub"][0]]]
        path = os.path.join(a.objdir, stem + ".OBJ")
        if not os.path.exists(path):
            raise Fail(f"{path}: staged OBJ missing")
        recs = parse_records(open(path, "rb").read(), path)
        exts = []
        for t, b in recs:
            if t == REC_EXTDEF:
                exts += extdef_names(b)
        ext_idx = {nm: i + 1 for i, nm in enumerate(exts)}
        if cfg["base0"] not in ext_idx:
            raise Fail(f"{stem}: base-0 EXTDEF {cfg['base0']} absent - "
                       "the ext16fix F3x anchor pass has not run")
        stubname = STUB_OBJNAME[cfg["stub"][0]]
        segdefs = segdef_rows(recs, path)
        stub = [r for r in segdefs
                if r[1] == stubname and r[2] == cfg["stub"][2] and r[3] == 0]
        if stub:
            stub_idx, stub_src = stub[0][0], "live"
        elif a.rig:
            stub_idx = len(segdefs) + 1
            stub_src = "rig-simulated (TASM first-declaration-order law)"
        else:
            raise Fail(
                f"{stem}: provider stub SEGDEF ({stubname} "
                f"{cfg['stub'][2]} len 0) absent from the staged OBJ - "
                "stage the edited stems (STAGE43) and re-run post-TASM")
        iso_rows = iso_cross_rows(a.iso_dir, side, ordn)
        iso_by_t2 = defaultdict(int)
        for r in iso_rows:
            iso_by_t2[r["t2"]] += 1
        claimed = defaultdict(int)
        found = 0
        last = None
        last_body = None
        for t, b in recs:
            if t in REC_LEDATA:
                last = (b[0], struct.unpack_from("<H", b, 1)[0])
                last_body = b
            elif t == REC_FIXUPP:
                for start, end, mpo, (fd, tkind, tidx, disp) in \
                        walk_fixupp(b, path):
                    is_stamp = fd == 0x50 and tkind == "seg" \
                        and disp is not None and tidx == stub_idx
                    is_ext = fd == 0x52 and tkind == "ext" \
                        and disp is not None and tidx == ext_idx[cfg["base0"]]
                    if not (is_stamp or is_ext):
                        continue
                    word = None
                    if last_body is not None and 3 + mpo + 2 <= len(last_body):
                        word = struct.unpack_from("<H", last_body, 3 + mpo)[0]
                    if word is None:
                        raise Fail(f"{stem}: seat mpo {mpo:#x} word runs "
                                   "past the LEDATA record end")
                    if is_stamp:
                        # 176 idempotent regen: the seat already carries
                        # a previous ua2 fd50+stub stamp.  A 185-law
                        # stamp renders iso (word+tb+disp); the word-
                        # blind 176 form kept disp = t2 + 1.
                        t2 = (word + tb + disp) & 0xFFFF
                        if iso_by_t2.get(t2, 0) < claimed[t2] + 1:
                            t2 = (disp - 1) & 0xFFFF
                    else:
                        t2 = (disp - 1) & 0xFFFF
                    if iso_by_t2.get(t2, 0) < claimed[t2] + 1:
                        raise Fail(
                            f"{stem}: seat row mpo {mpo:#x} disp "
                            f"{disp:#06x} claims iso ({cfg['target']},"
                            f"0x{t2:04x}) beyond the iso multiset")
                    claimed[t2] += 1
                    if word != 0xFFFF:
                        # the census law: all 40 seats carry 0xffff; a
                        # deviation must be loud (the 185 disp depends
                        # on the word term)
                        print(f"WARN {stem}: seat mpo {mpo:#x} LEDATA "
                              f"word {word:#x} != 0xffff - check the "
                              "ledword census", file=sys.stderr)
                    b0 = b[start]
                    # 185 authoring: disp := iso - word - tb.  _FARDATA
                    # (word 0xffff, tb 0): = iso + 1 = the KEPT ext16fix
                    # disp (byte-stable).  _TEXT (word 0xffff, tb = the
                    # _TEXT physical length): = iso + 1 - tb (REWRITE).
                    ndisp = (t2 - word - tb) & 0xFFFF
                    new = (bytes([b0, mpo & 0xFF, 0x50])
                           + omf_idx(stub_idx)
                           + struct.pack("<H", ndisp)
                           + bytes([0x70, 0x70]))
                    old = bytes(b[start:end])
                    seats.append({
                        "side": side, "stem": stem, "ord": ordn,
                        "seg": last[0], "ledata_off": last[1], "mpo": mpo,
                        "word": word, "tb": tb,
                        "route": "ua2-stubseg-fd50",
                        "old_bytes": old.hex(" "),
                        "new_bytes": new.hex(" "),
                        "idx": stub_idx, "stub_source": stub_src,
                        "stub": {"name": stubname, "class": cfg["stub"][2],
                                 "len": 0},
                        "extidx": tidx, "disp": ndisp,
                        "target": {"t1": cfg["target"], "t2": t2},
                        "render_pred": {"stn": 2, "alg": 0, "add": 0,
                                        "t1": cfg["target"],
                                        "t2": (word + tb + ndisp) & 0xFFFF},
                    })
                    found += 1
        if found == 0:
            raise Fail(f"{stem}: no base-0 seat rows found (neither the "
                       "ext16fix F3x fd52 form nor a previous ua2 fd50 "
                       "stamp - the F3x anchor pass or the prior boot's "
                       "ua2_fix must have run before gen_ua2_sites)")
        report.append((stem, ordn, found, stub_idx, stub_src))

    got = Counter((s["side"], s["ord"]) for s in seats)
    if dict(got) != WANT:
        raise Fail(f"seat census {dict(got)} != expected {WANT}")

    # the 40/40 acceptance at the law level: the predicted-render multiset
    # must EQUAL the iso cross-seg multiset per side/ord
    for side in ("H", "U"):
        predset = Counter()
        for s in seats:
            if s["side"] != side:
                continue
            rp = s["render_pred"]
            predset[(s["ord"], rp["t1"], rp["t2"])] += 1
        isoset = Counter()
        for ordn in (27, 41):
            for r in iso_cross_rows(a.iso_dir, side, ordn):
                isoset[(ordn, r["t1"], r["t2"])] += 1
        if predset != isoset:
            ponly = [k for k in predset if predset[k] > isoset.get(k, 0)]
            ionly = [k for k in isoset if isoset[k] > predset.get(k, 0)]
            raise Fail(f"{side}: predicted render multiset != iso "
                       f"(pred-only {ponly}, iso-only {ionly})")
        print(f"{side}: render_pred multiset == iso cross-seg rows "
              f"({sum(predset.values())} seats, "
              f"{len(predset)} distinct targets)")

    meta = {
        "unit": "U-A2 cross-seg FM-A provider-stub closure (175 R3; "
                "168 sec 2 deferral; readout 004-exe-ua2)",
        "laws": [
            "route ua2-stubseg-fd50: [b0][mpo][0x50][stubidx][disp16][70 "
            "70]; b0 preserved (loc2 + mpo hi bits)",
            "185 render law (T0 P0 SEGDEF-target, additive, no -1): "
            "tgtB = (word_seat + tb + disp) & 0xFFFF; word_seat = the "
            "2-B LE LEDATA image word at the seat (0xffff on all 40 "
            "seats); tb = the stub's contribution base in the TARGET "
            "physical from the side MAP segment table (_FARDATA -> "
            "FAR_DATA len 0 -> tb 0, disp = iso + 1 KEPT byte-identical; "
            "_TEXT -> name-merge -> tb = the _TEXT physical length "
            "(0x5376), disp REWRITTEN = (iso + 1 - tb) & 0xFFFF - the "
            "kept disp renders iso + tb, the observed-open fixdiff 41 "
            "rows; the rewrite closes them).  Law chain: st2a0 021 s2 "
            "same-seg calibration; c32fix boot 58/58; 147 probe U1/U2 "
            "fd50+stub under the production flags; vendor rows (own-seg "
            "bytes yet 42:0x0000 -> the base term is the TARGET-seg "
            "contribution)",
            "NE add bit = 0 (the T0 SEGDEF render; 021 s2 rig matrix)",
            "tgtA: _FARDATA (0 B) absorbs into the FAR_DATA physical = "
            "NE ord 42 (C0WH precedent, boot-50 MAP 002A:0000, no 44th "
            "physical); _TEXT (0 B) name-merges into NE ord 1 (created "
            "at the RSP head, S43H16.RSP lines 2-3)",
            "stub SEGDEF: TASM-emitted from the edited stems (last "
            "declaration -> idx = len(segdefs)+1 at TASM time); the "
            "production gen refuses a stub-absent tree",
            "176 live-regen: the gen accepts BOTH tree states - the "
            "pre-stamp ext16fix fd52 row AND the prior boot's ua2 "
            "fd50+stub stamp (idempotent regen; the t2 target is "
            "re-derived per row: a 185-law stamp renders iso, the "
            "word-blind 176 form kept disp = t2 + 1; the multiset "
            "assert judges end-to-end)",
            "70 70 THREAD tail: the 021 s3.1 obj_gate walk-law pad",
            "budget 156 s5: LEDATA + EXTDEF records byte-identical; the "
            "orphaned @Op42_0000/@Op1_0000 EXTDEFs stay defined-but-"
            "unreferenced (021 s3 precedent); the mints still land "
            "(ext16fix re-injects fd52 before ua2_fix each boot)",
        ],
        "stems": {k: {"ord": v["ord"], "target": v["target"],
                      "base0": v["base0"],
                      "stub": {"name": STUB_OBJNAME[v["stub"][0]],
                               "directive": "%s SEGMENT %s PUBLIC '%s'"
                                            % (STUB_OBJNAME[v["stub"][0]],
                                               v["stub"][1], v["stub"][2])}}
                  for k, v in STEMS.items()},
        "n_seats": len(seats),
        "per_side": {"H": sum(1 for s in seats if s["side"] == "H"),
                     "U": sum(1 for s in seats if s["side"] == "U")},
        "generated_by": "gen_ua2_sites.py (rig mode)" if a.rig
                        else "gen_ua2_sites.py (live tree)",
    }
    blob = json.dumps({"meta": meta, "seats": seats},
                      indent=1).encode() + b"\n"
    old = open(a.out, "rb").read() if os.path.exists(a.out) else None
    open(a.out, "wb").write(blob)
    print(f"gen_ua2_sites: wrote {a.out} ({len(seats)} seats)")
    for stem, ordn, found, sidx, src in report:
        print(f"  {stem}: ord {ordn} seats {found} stub_idx {sidx} "
              f"({src})")
    if old is not None:
        print("  byte-identical re-run: "
              + ("YES" if old == blob else "NO (tree drift)"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
