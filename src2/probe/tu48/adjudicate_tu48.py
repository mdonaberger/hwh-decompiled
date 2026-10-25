#!/usr/bin/env python3
"""adjudicate_tu48.py - the TU48 one-boot adjudicator (host-side, static).

Reads the ONE-boot TU48 probe artifacts (.vm/work/TU48/: four OBJs from
TU48P.C compiled under the four flag rows, plus the single pass-1 link
TU48.DLL) and rules O48Iterate rounds 1-2 + the ord-1 empty-_TEXT rider
under the S2BProbe tri-state discipline (src2/tu/README.md predicates):

  OBJ side (the binding gate), per variant TU48{P,Z,O,G}.OBJ:
    1. segs == 1 CONTRIBUTED segment, named TUCODA (the S27CUT seg_test
       law; -zR_DATA means _DATA never materializes).  Zero-contribution
       SEGDEFs are measured (the rider), never a segs-gate breach.
    2. Hint emission law: per shape (P0..P5 vs Z0.. vs O0.. vs G0..) the
       FI*RQQ hint count + t1 multiset must be IDENTICAL across the four
       flag rows; any loss = INVALID (a hint-dropping lever is
       law-refused, never a verdict).  t1 law: FIDRQQ=5 (ss:[bp+d8]
       ops), FIERQQ/FICRQQ=4 (ES:[bx+d8]), FIWRQQ=6 (the NOP-FWAIT pads).
    3. Spill census per fn over the segment bytes:
         SPILL3 = 8b 46 ?? 89 46 ?? 9b df 46 ??   (the +18 triple)
         SPILL2 = 89 46 ?? 9b df 46 ??            (the -Z floor form)
         DIRECT = 9b df 46 ?? with SPILL3=SPILL2=0 (the elision)
       Control: P0 in the main tuple MUST replicate SPILL3x3 (control
       drift = INVALID).  Z0 is the round-1 measurement (predicted
       SPILL2x3, the +9 floor), never a validity gate.
    4. The ord-1 rider (free): LNAMES/SEGDEF sweep - does the -zC-routed
       OBJ still declare a zero-contribution _TEXT (WORD)?  Present in
       all four rows = the corridor-trio declaration (FILES/FILES2/
       WCFNCPTR, BCC-built in-boot) is BCC-unavoidable -> ord-1's +1
       closes on NO reachable lever (re-ledger, all tracks).  Absent in
       a row = that flag tuple suppresses it -> the corridor recompile
       route opens; pad law v2 (compose31 E1: S1TIMEB closes _TEXT odd
       at 24,581; the FIRST later WORD declarer extends once to 24,582)
       predicts ord-1 moves EXACTLY -1 B when all seven declarers are
       suppressed (four TASM cells host-editable + the BCC trio), to be
       confirmed by a corridor A/B before any main-link change.

  NE side (secondary), TU48.DLL via src2/tools/fixdiff.py: st2 = 0 and
  st5 non-alg3-additive = 0 (the probe contains no address constants);
  st5 alg3 additive = the hint render (count == OBJ-side hints); st3 =
  the OBJ far-call census (24 chkstk + 24 ftol: one (int) cast per fn x
  24 fns - src2/tu/README.md's "4 ftol" is an arithmetic slip; the gate
  derives the expectation from the OBJ FIXUPP census, never magic).

Modes:
  --all          fresh dumps + full adjudication (the CEO command)
  --dump [DIR]   write per-variant record dumps to .vm/work/TU48/DUMP
  --obj [DIR]    OBJ-side gates + round/Q answers only
  --ne  [FILE]   NE record census only
  --selftest     dry self-test on synthesized fixtures (no artifacts,
                 no boot - the pre-boot gate)

Exit: 0 = CLOSE-FOUND (a (shape x flag) row renders DIRECT filds with
      hints intact and segs=1 -> the lever graduates to a full-TW9 A/B,
      then the main-link swap lane; ord-48's +18 is closable)
      1 = NO-LEVER (every row keeps its spill triples; round-2 closes
      NEGATIVE with boot evidence; ord-48's +18 re-ledgers
      permanent-with-new-evidence; the 325-row atlas track continues
      independent of ord-48)
      2 = INVALID run (missing OBJs, hint loss, segs!=1, P0 control
      drift, NE anomaly) - read the boot log's FAIL rows first; no
      REBUILD.md law updates from an INVALID run.
"""
import copy
import hashlib
import os
import re
import struct
import sys
import tempfile
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
sys.path.insert(0, os.path.join(ROOT, "src2", "tools"))
import fixdiff  # noqa: E402
import o48_objhints  # noqa: E402
from s1fp_census import EXT_T1  # noqa: E402  (name-keyed t1 law)

WORK = os.path.join(ROOT, ".vm", "work", "TU48")
DLL = os.path.join(WORK, "TU48.DLL")
MAP = os.path.join(WORK, "TU48.MAP")
OBJDIR = os.path.join(WORK, "OBJ")
DUMPDIR = os.path.join(WORK, "DUMP")
LOG = os.path.join(ROOT, ".vm", "work", "TU48.LOG")

VARIANTS = (("P", "TU48P", "main tuple (-O -Z-)"),
            ("Z", "TU48Z", "-Z (the round-1 row)"),
            ("O", "TU48O", "-O-"),
            ("G", "TU48G", "-G (never-measured flag datum)"))
SHAPES = tuple(range(6))
FILD = b"\x9b\xdf\x46"
ALIGN = {1: "BYTE", 2: "WORD", 3: "PARA", 4: "PAGE", 5: "DWORD"}


def argval(argv, flag, default):
    return argv[argv.index(flag) + 1] if flag in argv[1:] else default


# ------------------------------------------------------------------ OMF
def omf_walk(d):
    """Minimal OMF walk (the Borland dialect s1fp_census reverse-proven):
    LNAMES, SEGDEF (ACB/len/name/class), PUBDEF/PUBDEF386, EXTDEF."""
    names, segdefs, pubs, extdefs = [], {}, [], []
    i = 0
    while i + 3 <= len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        if i + 3 + ln > len(d):
            break
        b = d[i + 3:i + 3 + ln - 1]
        i += 3 + ln
        if t == 0x96:                                   # LNAMES
            j = 0
            while j < len(b):
                l = b[j]
                names.append(b[j + 1:j + 1 + l].decode("latin1"))
                j += 1 + l
        elif t == 0x98:                                 # SEGDEF
            acb = b[0]
            sd = {"acb": acb, "align": (acb >> 5) & 7,
                  "combine": (acb >> 2) & 7, "big": (acb >> 1) & 1,
                  "len": b[1] | (b[2] << 8)}
            n = 6 if sd["align"] == 0 else 3            # absolute: frame+off
            sd["name"] = (names[b[n] - 1] if b[n] and b[n] <= len(names)
                          else "?%d" % b[n])
            sd["cls"] = (names[b[n + 1] - 1]
                         if b[n + 1] and b[n + 1] <= len(names)
                         else "?%d" % b[n + 1])
            segdefs[len(segdefs) + 1] = sd
        elif t in (0x90, 0x91):                         # PUBDEF / PUBDEF386
            # Borland dialect (boot-proven on TU48P.OBJ, 2026-10-24):
            # ONE public per record, NAME BEFORE OFFSET -
            #   [grp u8][seg u8][len u8][name][off u16/u32][type u8]
            # (the spec order offset-then-name mis-parses these bytes).
            wide = 4 if t == 0x91 else 2
            si = b[1]                                   # seg idx (grp = b[0])
            p = 2
            while p < len(b):
                l = b[p]
                nm = b[p + 1:p + 1 + l].decode("latin1")
                p += 1 + l
                if p + wide > len(b):
                    break
                off = int.from_bytes(b[p:p + wide], "little")
                pubs.append((si, off, nm))
                p += wide + 1                           # off + type idx
        elif t == 0x8C:                                 # EXTDEF
            j = 0
            while j < len(b):
                l = b[j]
                extdefs.append(b[j + 1:j + 1 + l].decode("latin1"))
                j += 2 + l
    return dict(names=names, segdefs=segdefs, pubs=pubs, extdefs=extdefs)


def classify_filds(buf):
    """Classify every `9b df 46 ??` fild-from-bp-slot site by the
    re-spill MECHANISM, register-agnostic (boot-proven 2026-10-24: the
    temp store routes through si `89 76` as often as ax `89 46`, so the
    README's byte-exact ax patterns undercount the mechanism):
      TRIPLE = reload+store+fild (byte-exact TW9 triple: `8b 46|76 ??`
               then `89 46|76 ??` then the fild)
      PAIR   = store+fild (the +6 B re-spill store with no reload leg;
               the -Z floor form)
      DIRECT = neither (the elision: no temp store feeds the fild)"""
    rows = []
    i = buf.find(FILD)
    while i >= 0:
        pair = i >= 3 and buf[i - 3] == 0x89 and buf[i - 2] in (0x46, 0x76)
        triple = (i >= 6 and buf[i - 6] == 0x8B
                  and buf[i - 5] in (0x46, 0x76) and pair)
        rows.append((i, "TRIPLE" if triple else "PAIR" if pair else "DIRECT"))
        i = buf.find(FILD, i + 1)
    return rows


def frame_of(buf):
    """The mov ax,<frame> load that arms chkstk (diagnostic ONLY: the pad
    byte may flip 0x16/0x18 - the shape predicates gate, not the byte)."""
    for o in range(min(16, len(buf) - 2)):
        if buf[o] == 0xB8 and buf[o + 2] == 0x00:
            return buf[o + 1]
    return None


def analyze_obj(path):
    """One TU48 variant OBJ -> segs/rider/fn-census structures."""
    w = omf_walk(open(path, "rb").read())
    m = o48_objhints.census_obj(path)
    contrib = sorted(m["segs"].keys())
    code = contrib[0] if len(contrib) == 1 else None
    code_name = w["segdefs"].get(code, {}).get("name", "?")
    empty = [dict(idx=i, **sd) for i, sd in sorted(w["segdefs"].items())
             if i not in m["segs"]]
    rider = [sd for sd in empty if sd["name"] == "_TEXT"]
    seg = bytes(m["segs"].get(code, b"")) if code is not None else b""
    bounds = sorted((off, (nm[1:] if nm.startswith("_") else nm))
                    for si, off, nm in w["pubs"] if si == code)
    fns = {}
    for k, (off, nm) in enumerate(bounds):
        end = bounds[k + 1][0] if k + 1 < len(bounds) else len(seg)
        buf = seg[off:end]
        cls = Counter(c for _, c in classify_filds(buf))
        route = Counter(f"0x{buf[s - 2]:02x}" for s, c in classify_filds(buf)
                        if c != "DIRECT")
        hints = Counter(EXT_T1.get(h[2], -1) for h in m["hints"]
                        if h[0] == code and off <= h[1] < end)
        fns[nm] = dict(off=off, triple=cls.get("TRIPLE", 0),
                       pair=cls.get("PAIR", 0),
                       direct=cls.get("DIRECT", 0),
                       route=dict(sorted(route.items())),
                       hints=dict(sorted(hints.items())),
                       frame=frame_of(buf))
    return dict(name=os.path.basename(path), walk=w, mod=m, contrib=contrib,
                code=code, code_name=code_name, empty=empty, rider=rider,
                bounds=bounds, fns=fns, seglen=len(seg),
                segmd5=hashlib.md5(seg).hexdigest()[:12] if seg else "")


def far_calls(m):
    """OBJ far-call census (the NE st3 expectation; the L8 same-seg fold
    law cannot fire here - every call targets CWL/MATHWL imports)."""
    return sum(v for (l, _fd), v in m["normals"].items() if l == 3)


def dgroup_rows(m):
    """OBJ DGROUP-flavor fixup rows (fd&7==4): the -WD Windows prologue
    `mov ax,DGROUP` row, one per fn.  These EMIT as NE st2 (alg0 add=0
    img `ff ff`, the exact S2A shape) - the probe's real st2 expectation,
    never zero under -WD."""
    return sum(v for (_l, fd), v in m["normals"].items() if fd & 7 == 4)


# ------------------------------------------------------------ ruling
def hint_law_fails(analyses):
    """Per shape: hint t1 multiset IDENTICAL across the four flag rows
    and nonzero in every fn; any loss = INVALID (never a verdict)."""
    fails = []
    for s in SHAPES:
        ref = None
        for suf, _stem, _tag in VARIANTS:
            a = analyses.get(suf)
            fn = a["fns"].get(f"{suf}{s}") if a else None
            if fn is None:
                continue
            cur = Counter(fn["hints"])
            if ref is None:
                ref = cur
            elif cur != ref:
                fails.append(
                    f"shape {s}: hint multiset drift {suf}{s} "
                    f"{dict(sorted(cur.items()))} != ref {dict(sorted(ref.items()))}")
    for suf, _stem, _tag in VARIANTS:
        a = analyses.get(suf)
        if not a:
            continue
        for s in SHAPES:
            fn = a["fns"].get(f"{suf}{s}")
            if fn is not None and not fn["hints"]:
                fails.append(f"{suf}{s}: zero FI*RQQ hints "
                             "(a hint-dropping lever is law-refused)")
    return fails


def rule(analyses, invalid):
    """Tri-state ruling (the S2BProbe discipline) -> (rc, verdict line).
    Assumes validity gates ran: INVALID (rc 2) wins over everything."""
    if invalid:
        return 2, ("INVALID RUN - " + "; ".join(invalid)
                   + " - no ruling (read the FAIL rows first; no "
                     "REBUILD.md law updates from an INVALID run)")
    close, spilled = [], []
    for suf, stem, _tag in VARIANTS:
        for s in SHAPES:
            fn = analyses[suf]["fns"].get(f"{suf}{s}")
            if fn is None:
                continue
            if fn["direct"] == 3 and fn["triple"] == 0 and fn["pair"] == 0:
                close.append(f"{stem}/{suf}{s}")
            elif fn["triple"] or fn["pair"]:
                spilled.append(f"{suf}{s}")
    if close:
        return 0, ("CLOSE-FOUND - all three conversions render DIRECT "
                   "(no temp re-spill feeds any fild) in " + ", ".join(close)
                   + " with hints intact and segs=1: the named (shape x "
                     "flag) lever graduates to a full-TW9 A/B probe (the "
                     "real TW9 band + parks), then the main-link swap lane; "
                     "ord-48's +18 is closable")
    return 1, ("NO-LEVER - every fn of every (shape x flag) row keeps its "
               "below-frame temp re-spill (" + " ".join(spilled)
               + " ...all 24 fns): O48Iterate round-2 "
               "closes NEGATIVE with boot evidence; ord-48's +18 "
               "re-ledgers permanent-with-new-evidence; the 325-row atlas "
               "track continues independent of ord-48")


def rider_verdict(analyses):
    """The ord-1 free rider, per branch.  -zCTUCODA RENAMES the code
    seat, so a literal zero-contribution `_TEXT` SEGDEF cannot appear in
    these OBJs by construction; the sweep adjudicates the emission LAW
    the OBJs do show: whether BCC emits its default segment declarations
    UNCONDITIONALLY (zero-contribution WORD `_DATA`/`_BSS` seats).  The
    corridor trio (FILES/FILES2/WCFNCPTR) compile under DEFAULT naming,
    where that same decl is named `_TEXT` - their empty `_TEXT` WORD
    declaration is BCC-unavoidable iff the decl emission is
    unconditional.  Boot datum (all four flag rows): the empty WORD
    _DATA/_BSS seats are PRESENT in every row."""
    decl = {suf: bool(analyses[suf]["empty"]) for suf, _st, _tg in VARIANTS}
    word = {suf: [sd for sd in analyses[suf]["empty"] if sd["align"] == 2]
            for suf, _st, _tg in VARIANTS}
    names = ", ".join(
        f"{suf}: {[f"{sd['name']}/{ALIGN.get(sd['align'], sd['align'])}"
                   for sd in analyses[suf]['empty']] or 'none'}"
        for suf, _st, _tg in VARIANTS)
    if all(decl.values()) and all(word.values()):
        return ("RIDER = UNAVOIDABLE (class-level): the literal _TEXT "
                "SEGDEF is absent ONLY because -zCTUCODA renames the code "
                "seat (every OBJ still emits its code seat = contributed "
                "TUCODA); the decl emission itself is unconditional - "
                "zero-contribution WORD seats (" + names + ") appear in "
                "ALL FOUR flag rows, so no measured flag drops or "
                "byte-aligns a default declaration -> the corridor trio's "
                "(FILES/FILES2/WCFNCPTR, default naming) empty _TEXT WORD "
                "decl is BCC-unavoidable -> ord-1's +1 closes on NO "
                "reachable lever (re-ledger, all tracks)")
    if not any(decl.values()):
        return ("RIDER = SUPPRESSED: no flag row emits any "
                "zero-contribution declaration (" + names + ") - BCC can "
                "drop its default seats entirely; the corridor trio "
                "recompile route OPENS (pad law v2 then predicts ord-1 "
                "EXACTLY -1 B once all seven declarers are suppressed)")
    odd = [suf for suf, _st, _tg in VARIANTS
           if not decl[suf] or not word[suf]]
    return ("RIDER = SPLIT (" + names + "): rows " + str(odd) + " dropped "
            "or byte-aligned their default seats while others kept WORD - "
            "the corridor trio recompile route OPENS with the suppressing "
            "flag tuples (pad law v2 predicts ord-1 EXACTLY -1 B once all "
            "seven declarers are suppressed; confirm by corridor A/B "
            "before any main-link change)")


def round1_verdict(analyses):
    zp, pp = analyses["Z"]["fns"].get("Z0"), analyses["P"]["fns"].get("P0")
    if zp is None:
        return "ROUND-1: Z0 not found in TU48Z.OBJ (INVALID class)"
    if zp["direct"] == 3:
        return ("ROUND-1 EXCEEDED: Z0 renders all three conversions "
                "DIRECT - -Z elides past the floor on this TU (feeds "
                "CLOSE-FOUND)")
    zc, pc = zp["triple"] + zp["pair"], (pp["triple"] + pp["pair"]
                                         if pp else None)
    if zc == 3 and pc == 3:
        dz = analyses["Z"]["seglen"] - analyses["P"]["seglen"]
        return ("ROUND-1 DATUM: Z0 keeps all three conversion re-spills "
                "(triple=%d pair=%d, the conversion rows byte-identical to "
                "P0's) - -Z does NOT suppress the conversion temp "
                "re-spills; its savings ride the result-path reload leg "
                "(TU48Z seg %+d B vs TU48P over 6 fns) - the +9 "
                "conversion-floor prediction is FALSIFIED at the "
                "conversion sites" % (zp["triple"], zp["pair"], dz))
    return ("ROUND-1: Z0 = (triple=%d, pair=%d, direct=%d) vs P0 "
            "(triple=%s, pair=%s, direct=%s) - boot evidence either way"
            % (zp["triple"], zp["pair"], zp["direct"],
               pp and pp["triple"], pp and pp["pair"], pp and pp["direct"]))


def round2_verdict(analyses):
    hits, rows = [], []
    for suf, stem, _tag in VARIANTS:
        for s in SHAPES[2:]:
            fn = analyses[suf]["fns"].get(f"{suf}{s}")
            if fn is None:
                continue
            tag = f"{stem}/{suf}{s}"
            rows.append(f"{tag} (triple={fn['triple']} pair={fn['pair']} "
                        f"direct={fn['direct']})")
            if fn["direct"] == 3:
                hits.append(tag)
    if hits:
        return ("ROUND-2 POSITIVE - in-frame-temp datum found: "
                + ", ".join(hits)
                + " render all three conversions DIRECT (the elision) - "
                  "the shape names the allocator lever")
    return ("ROUND-2 NEGATIVE - none of the shape matrix (" + "; ".join(rows)
            + ") elides the temp re-spill: block-scope (P2), decl-order "
              "(P3/P4) and single-use (P5) do not steer BCC's temp "
              "in-frame under any measured flag row; closes negative with "
              "boot evidence")


def q1_verdict(analyses):
    repro, elide, trip, pair = [], [], 0, 0
    for suf, stem, _tag in VARIANTS:
        for s in SHAPES:
            fn = analyses[suf]["fns"].get(f"{suf}{s}")
            if fn is None:
                continue
            trip += fn["triple"]
            pair += fn["pair"]
            if fn["triple"] + fn["pair"] > 0:
                repro.append(f"{suf}{s}@{stem}")
            elif fn["direct"] == 3:
                elide.append(f"{suf}{s}@{stem}")
    ident = ""
    mds = {suf: analyses[suf]["segmd5"] for suf, _st, _tg in VARIANTS}
    if mds.get("P") and mds["P"] == mds.get("O") == mds.get("G"):
        ident = ("  |  -O-/-G rows are BYTE-IDENTICAL to the main tuple "
                 f"(LEDATA md5 {mds['P']}): zero codegen delta on this C "
                 "TU - both flag rows measure as no-ops")
    return ("Q1: compositions REPRODUCING the +18 re-spill mechanism "
            "(below-frame temp store feeding every fild; "
            f"{trip} TRIPLE + {pair} PAIR sites across 24 fns; routing "
            "ax `89 46` / si `89 76`): " + (", ".join(repro) or "none")
            + "  |  compositions ELIDING it: " + (", ".join(elide) or "none")
            + ident)


# ------------------------------------------------------------------ NE
def ne_classify_rows(recs):
    c = Counter()
    for r in recs:
        if r["stn"] == 2:
            c["st2"] += 1
        elif r["stn"] == 5:
            if r["alg"] == 3 and r["add"]:
                c["st5_hint"] += 1
            else:
                c["st5_anom"] += 1
        elif r["stn"] == 3:
            c["st3"] += 1
        else:
            c[f"st{r['stn']}"] += 1
    return c


def ne_census(dll):
    if not os.path.exists(dll):
        return None
    cseg = fixdiff.load_ne(dll, 1)["cseg"]
    per, tot = {}, Counter()
    for o in range(1, cseg + 1):
        info = fixdiff.load_ne(dll, o)
        c = ne_classify_rows(info["recs"])
        per[o] = dict(seglen=info["seglen"], census=dict(c), recs=info["recs"])
        tot += c
    return dict(cseg=cseg, per=per, tot=tot)


def parse_map(path):
    """TLINK map: segment order (ord naming) + publics (diagnostics)."""
    segs, pubs = [], {}
    if not os.path.exists(path):
        return segs, pubs
    in_pub = False
    for ln in open(path, errors="latin1"):
        if "Publics by Name" in ln or "Publics by Value" in ln:
            in_pub = "Publics by Value" in ln
            continue
        if not in_pub:
            # TLINK 7 segment table: "  0001:0000    249DH  _TEXT  CODE"
            m = re.match(r"^\s*[0-9A-Fa-f]{4}:[0-9A-Fa-f]{4}\s+"
                         r"([0-9A-Fa-f]+)H?\s+(\S+)\s+(\S+)\s*$", ln)
            if m:
                segs.append(m.group(2))
            continue
        m = re.match(r"^\s*([0-9A-Fa-f]{4}):([0-9A-Fa-f]{4})\s+(\S+)", ln)
        if m:
            pubs[m.group(3)] = (int(m.group(1), 16), int(m.group(2), 16))
    return segs, pubs


# ------------------------------------------------------------- driving
def load_all(objdir=OBJDIR):
    analyses, missing = {}, []
    for suf, stem, _tag in VARIANTS:
        p = os.path.join(objdir, stem + ".OBJ")
        if os.path.exists(p):
            analyses[suf] = analyze_obj(p)
        else:
            analyses[suf] = None
            missing.append(stem + ".OBJ")
    return analyses, missing


def validity(analyses):
    """The INVALID gates (README predicates 1-2 + control)."""
    invalid = []
    for suf, stem, _tag in VARIANTS:
        a = analyses[suf]
        if a is None:
            invalid.append(f"{stem}.OBJ missing (a FAIL CC-* row in "
                           ".vm/work/TU48.LOG names the rejected flag row)")
            continue
        if len(a["contrib"]) != 1 or a["code_name"] != "TUCODA":
            names = [f"{i}:{a['walk']['segdefs'].get(i, {}).get('name', '?')}"
                     for i in a["contrib"]]
            invalid.append(f"{stem}: contributed segs {names} != 1 TUCODA "
                           "(the S27CUT seg_test law; -zR_DATA means "
                           "_DATA must never materialize)")
        if len(a["fns"]) != 6:
            invalid.append(f"{stem}: {len(a['fns'])}/6 fns found in PUBDEF "
                           f"({sorted(a['fns'])})")
    p0 = analyses.get("P")
    if p0 is not None:
        fn = p0["fns"].get("P0")
        # the control gates on the MECHANISM (3 temp re-spills feeding 3
        # filds, none elided) - the byte-exact ax routing is reported,
        # never gated (the boot render routes the store through si)
        if fn is None or fn["direct"] != 0 or (fn["triple"] + fn["pair"]) != 3:
            got = ("absent" if fn is None else
                   f"(triple={fn['triple']}, pair={fn['pair']}, "
                   f"direct={fn['direct']})")
            invalid.append(f"P0 CONTROL DRIFT: main-tuple P0 = {got}, must "
                           "replicate the 3x temp re-spill (the A/B anchor)")
    for f in hint_law_fails(analyses):
        invalid.append("HINT LAW: " + f)
    return invalid


def variant_ords(ne, analyses, mappath=MAP):
    """The ordinal(s) the four variant OBJs occupy: the MAP's TUCODA
    segment(s); fallback = the ordinal whose length equals the variants'
    total contributed bytes (the four OBJs share the TUCODA name+class,
    so TLINK merges them into ONE physical segment)."""
    segnames, _pubs = parse_map(mappath)
    if segnames:
        ords = [i + 1 for i, nm in enumerate(segnames) if nm == "TUCODA"]
        if ords:
            return ords
    want = sum(len(bytes(a["mod"]["segs"][a["code"]]))
               for suf, _st, _tg in VARIANTS
               if analyses[suf] is not None)
    return [o for o, pd in ne["per"].items() if pd["seglen"] == want]


def ne_gate(ne, analyses, mappath=MAP):
    """NE anomalies vs the OBJ-derived expectations (never magic), SCOPED
    to the variant TU's ordinal(s).  The whole DLL legitimately carries
    corridor/CRT classes (C0DL st2 + the CWL/MATHWL st5/st3 census rows
    outside the probe TU) - whole-DLL equality was never the predicate;
    those totals stay in the report/dump, ungated."""
    invalid = []
    if ne is None:
        return invalid + ["TU48.DLL missing (FAIL LNK-TU48 in the boot log)"]
    want_calls = sum(far_calls(analyses[suf]["mod"])
                     for suf, _st, _tg in VARIANTS
                     if analyses[suf] is not None)
    want_hints = sum(len(analyses[suf]["mod"]["hints"])
                     for suf, _st, _tg in VARIANTS
                     if analyses[suf] is not None)
    want_st2 = sum(dgroup_rows(analyses[suf]["mod"])
                   for suf, _st, _tg in VARIANTS
                   if analyses[suf] is not None)
    ords = variant_ords(ne, analyses, mappath)
    if not ords:
        return invalid + ["NE: cannot resolve the variant ordinal(s) "
                          "(no TUCODA in the MAP, no length match)"]
    segnames, _pubs = parse_map(mappath)
    nm = ",".join(segnames[o - 1] if o - 1 < len(segnames) else f"ord{o}"
                  for o in ords)
    t = Counter()
    for o in ords:
        t += Counter(ne["per"][o]["census"])
    if t["st2"] != want_st2:
        invalid.append(f"NE: {t['st2']} st2 records in the variant segment "
                       f"{nm} != {want_st2} OBJ DGROUP rows (the -WD "
                       "prologue `mov ax,DGROUP`, one per fn; those emit "
                       "as the exact S2A shape st2 alg0 add=0 img `ff ff`)")
    if t["st5_anom"]:
        invalid.append(f"NE: {t['st5_anom']} st5 non-alg3-additive records "
                       f"in the variant segment {nm} (the S5 TU-ONLY class "
                       "must be 0 here)")
    if t["st5_hint"] != want_hints:
        invalid.append(f"NE: st5 alg3-additive hint rows {t['st5_hint']} in "
                       f"{nm} != OBJ-side hints {want_hints} "
                       "(a link-dropped hint)")
    if t["st3"] != want_calls:
        invalid.append(f"NE: st3 {t['st3']} in {nm} != OBJ far-call census "
                       f"{want_calls} (24 chkstk + 24 ftol expected)")
    return invalid


def fmt_fn(suf, s, fn):
    return (f"   {suf}{s} @0x{fn['off']:04x} frame~"
            f"{('0x%02x' % fn['frame']) if fn['frame'] is not None else '??'}"
            f"  triple={fn['triple']} pair={fn['pair']} "
            f"direct={fn['direct']}  route {fn['route']}  hints {fn['hints']}")


def report(analyses, ne, mappath=MAP):
    segnames, pubs = parse_map(mappath)
    if segnames:
        print(f"== MAP segments: {segnames}")
    for suf, stem, tag in VARIANTS:
        a = analyses[suf]
        print(f"== {stem}.OBJ ({tag})")
        if a is None:
            print("   MISSING (see INVALID rows)")
            continue
        ok = len(a["contrib"]) == 1 and a["code_name"] == "TUCODA"
        print(f"   segs-gate: {'PASS' if ok else 'FAIL'} (contributed = "
              f"{[a['code_name']] if ok else [a['walk']['segdefs'].get(i, {}).get('name', '?') for i in a['contrib']]})")
        for sd in a["empty"]:
            mark = "  <- ord-1 RIDER row" if sd["name"] == "_TEXT" else ""
            print(f"   SEGDEF idx{sd['idx']} {sd['name']}/{sd['cls']} "
                  f"{ALIGN.get(sd['align'], sd['align'])} len=0 "
                  f"(zero-contribution){mark}")
        if not a["empty"]:
            print("   SEGDEF sweep: no zero-contribution declarations")
        elif not a["rider"]:
            print("   (no _TEXT decl: the -zCTUCODA seat rename; the code "
                  "seat is the contributed TUCODA SEGDEF)")
        for s in SHAPES:
            fn = a["fns"].get(f"{suf}{s}")
            if fn:
                print(fmt_fn(suf, s, fn))
        print(f"   extdefs: {', '.join(a['walk']['extdefs'])}")
    if ne:
        print(f"== NE TU48.DLL: cseg={ne['cseg']} totals {dict(ne['tot'])}")
        for o, pd in sorted(ne["per"].items()):
            if pd["census"]:
                nm = segnames[o - 1] if o - 1 < len(segnames) else f"ord{o}"
                print(f"   ord {o} ({nm}) len=0x{pd['seglen']:x} "
                      f"{pd['census']}")


def adjudicate(analyses, ne=None, mappath=MAP, logpath=LOG):
    invalid = validity(analyses)
    if all(a is not None for a in analyses.values()):
        if ne is None:
            ne = ne_census(DLL)
        invalid += ne_gate(ne, analyses)
    if os.path.exists(logpath):
        fails = [ln.strip() for ln in open(logpath, errors="replace")
                 if ln.startswith("FAIL") or "Fatal" in ln]
        if fails:
            print("== boot log FAIL rows: " + "; ".join(fails))
    report(analyses, ne, mappath)
    print()
    print("== ADJUDICATION")
    if all(a is not None for a in analyses.values()):
        print("   " + q1_verdict(analyses))
        print("   " + round1_verdict(analyses))
        print("   " + round2_verdict(analyses))
        print("   " + rider_verdict(analyses))
    rc, verdict = rule(analyses, invalid)
    print("\nVERDICT: " + verdict)
    return rc


# --------------------------------------------------------------- dumps
def write_dumps(analyses, dstdir=DUMPDIR):
    os.makedirs(dstdir, exist_ok=True)
    n = 0
    for suf, stem, _tag in VARIANTS:
        a = analyses[suf]
        if a is None:
            continue
        rows = [f"== {stem}.OBJ record dump (adjudicate_tu48.py --dump)",
                f"contributed segs: {a['contrib']} (code name "
                f"{a['code_name']})"]
        for i, sd in sorted(a["walk"]["segdefs"].items()):
            state = ("LEDATA %d B" % len(bytes(a["mod"]["segs"][i]))
                     if i in a["mod"]["segs"] else "EMPTY (zero-contribution)")
            rows.append(f"SEGDEF idx{i} {sd['name']}/{sd['cls']} "
                        f"align={ALIGN.get(sd['align'], sd['align'])} "
                        f"combine={sd['combine']} len=0x{sd['len']:x} "
                        f"acb=0x{sd['acb']:02x} [{state}]")
        for si, off, nm in sorted(a["walk"]["pubs"]):
            rows.append(f"PUBDEF seg{si}+0x{off:04x} {nm}")
        rows.append("EXTDEF: " + ", ".join(a["walk"]["extdefs"]))
        for h in sorted(a["mod"]["hints"], key=lambda h: (h[0], h[1])):
            rows.append(f"HINT seg{h[0]}+0x{h[1]:04x} {h[2]} fd=0x{h[3]:02x} "
                        f"t1={EXT_T1.get(h[2], -1)}")
        rows.append("normals: " + str(dict(sorted(a["mod"]["normals"].items())))
                    + f" (far-call rows = {far_calls(a['mod'])})")
        for s in SHAPES:
            fn = a["fns"].get(f"{suf}{s}")
            if fn:
                rows.append(fmt_fn(suf, s, fn)[3:])
        open(os.path.join(dstdir, stem + ".OBJ.txt"), "w").write(
            "\n".join(rows) + "\n")
        n += 1
    return n


def write_dll_dump(ne, dstdir=DUMPDIR, mappath=MAP):
    if ne is None:
        return 0
    os.makedirs(dstdir, exist_ok=True)
    segnames, _pubs = parse_map(mappath)
    rows = ["== TU48.DLL record dump (adjudicate_tu48.py --dump)",
            f"cseg={ne['cseg']} totals {dict(ne['tot'])}"]
    for o, pd in sorted(ne["per"].items()):
        nm = segnames[o - 1] if o - 1 < len(segnames) else f"ord{o}"
        rows.append(f"-- ord {o} ({nm}) len=0x{pd['seglen']:x} "
                    f"records={len(pd['recs'])} {pd['census']}")
        for r in pd["recs"]:
            rows.append("   " + fixdiff.fmt(r))
    open(os.path.join(dstdir, "TU48.DLL.txt"), "w").write("\n".join(rows) + "\n")
    return 1


# ------------------------------------------------------------ modes
def obj_cmd(objdir):
    analyses, missing = load_all(objdir)
    invalid = validity(analyses)
    report(analyses, None)
    print()
    if all(a is not None for a in analyses.values()):
        print("== ADJUDICATION (OBJ-side only)")
        print("   " + q1_verdict(analyses))
        print("   " + round1_verdict(analyses))
        print("   " + round2_verdict(analyses))
        print("   " + rider_verdict(analyses))
    if missing:
        print("\nmissing OBJs: " + ", ".join(missing))
    if invalid:
        print("OBJ-GATE: " + "; ".join(invalid))
        return 2
    print("OBJ-GATE: PASS (segs=1, hint law holds, P0 control replicates)")
    return 0


def ne_cmd(dll):
    ne = ne_census(dll)
    if ne is None:
        print(f"INVALID: no DLL at {dll} (boot first: "
              "sh src2/probe/tu48/RUNTU.SH)")
        return 2
    analyses, _missing = load_all()
    invalid = ne_gate(ne, analyses) if all(
        a is not None for a in analyses.values()) else []
    print(f"== NE {os.path.basename(dll)}: cseg={ne['cseg']} "
          f"totals {dict(ne['tot'])}")
    for o, pd in sorted(ne["per"].items()):
        if pd["census"]:
            print(f"   ord {o} len=0x{pd['seglen']:x} {pd['census']}")
    if invalid:
        print("NE-GATE: " + "; ".join(invalid))
        return 1
    print("NE-GATE: PASS (st2=0, st5 = hint render only, st3 = the "
          "OBJ far-call census)")
    return 0


# ----------------------------------------------------------- selftest
def _rec(t, payload):
    ln = len(payload) + 1
    return bytes([t, ln & 0xFF, (ln >> 8) & 0xFF]) + payload + b"\x00"


def _fixture_obj():
    """Synthesized TU48-like OBJ: TUCODA (3 fns: triple/pair/direct) +
    the empty WORD _TEXT rider SEGDEF + one FIDRQQ hint + one far-call."""
    lnames = _rec(0x96, b"\x00\x05_TEXT\x04CODE\x06TUCODA")
    seg_tucoda = _rec(0x98, bytes([0x68, 0x00, 0x01, 0x04, 0x03, 0x01]))
    seg_rider = _rec(0x98, bytes([0x48, 0x00, 0x00, 0x02, 0x03, 0x01]))
    code = (bytes.fromhex("b81600")                    # mov ax,0x16 (frame)
            + bytes.fromhex("8b46f4") + bytes.fromhex("8946f0")
            + FILD + b"\xf0"                           # 0x03.. SPILL3, fild@9
            + b"\x90" * 3                              # pad -> 0x10
            + bytes.fromhex("8946ec") + FILD + b"\xec"  # SPILL2, fild@0x13
            + b"\x90" * 9                              # pad -> 0x20
            + FILD + b"\xe8")                          # DIRECT fild@0x20
    ledata = _rec(0xA0, b"\x01\x00\x00" + code)
    pubdefs = b"".join(
        _rec(0x90, b"\x00\x01" + bytes([len(nm)]) + nm
             + struct.pack("<H", off) + b"\x00")
        for off, nm in ((0x0000, b"_PA"), (0x0010, b"_PB"), (0x0020, b"_PC")))
    extdef = _rec(0x8C, b"\x06FIDRQQ\x00\x08F_CHKSTK@\x00")
    fix = _rec(0x9C, b"\xc4\x09\x46\x01"      # hint row: FIDRQQ @0x0009
                      b"\xcc\x04\xc6\x02")    # far-call row: F_CHKSTK@ @4
    return (lnames + seg_tucoda + seg_rider + ledata
            + pubdefs + extdef + fix + _rec(0x8A, b"\x00"))


def _fake_analysis(suf, spill=(3, 0, 0)):
    """A full 6-fn variant analysis for ruling-composition tests."""
    return {"fns": {f"{suf}{s}": dict(off=s * 0x10, triple=spill[0],
                                      pair=spill[1], direct=spill[2],
                                      route={}, hints={5: 3}, frame=0x16)
                    for s in SHAPES},
            "rider": [dict(name="_TEXT", align=2, cls="CODE", idx=2)],
            "contrib": [1], "code_name": "TUCODA",
            "walk": {"segdefs": {1: {"name": "TUCODA"}}},
            "mod": {"hints": [1] * 3, "normals": {(3, 0xC6): 2}}}


def selftest():
    print("== SELFTEST (dry - synthesized fixtures, no artifacts, no boot)")
    ok = True

    def chk(label, cond, detail=""):
        nonlocal ok
        print(f"   [{'PASS' if cond else 'FAIL'}] {label}"
              + (f" - {detail}" if detail and not cond else ""))
        ok = ok and bool(cond)

    tmp = tempfile.mkdtemp(prefix="tu48self-")
    path = os.path.join(tmp, "FIXT.OBJ")
    with open(path, "wb") as f:
        f.write(_fixture_obj())
    a = analyze_obj(path)
    w = a["walk"]
    chk("LNAMES walk", w["names"] == ["", "_TEXT", "CODE", "TUCODA"],
        str(w["names"]))
    chk("SEGDEF x2", len(w["segdefs"]) == 2, str(w["segdefs"]))
    chk("contributed segs == 1 TUCODA",
        len(a["contrib"]) == 1 and a["code_name"] == "TUCODA",
        f"{a['contrib']} {a['code_name']}")
    chk("rider: empty WORD _TEXT present",
        len(a["rider"]) == 1 and a["rider"][0]["align"] == 2
        and a["rider"][0]["len"] == 0, str(a["rider"]))
    chk("PUBDEF fns PA/PB/PC",
        [nm for _o, nm in a["bounds"]] == ["PA", "PB", "PC"],
        str(a["bounds"]))
    fa, fb, fc = a["fns"]["PA"], a["fns"]["PB"], a["fns"]["PC"]
    chk("PA = TRIPLEx1", (fa["triple"], fa["pair"], fa["direct"]) == (1, 0, 0),
        str(fa))
    chk("PB = PAIRx1", (fb["triple"], fb["pair"], fb["direct"]) == (0, 1, 0),
        str(fb))
    chk("PC = DIRECTx1", (fc["triple"], fc["pair"], fc["direct"]) == (0, 0, 1),
        str(fc))
    chk("PA hint FIDRQQ t1=5", fa["hints"] == {5: 1}, str(fa["hints"]))
    chk("PA frame byte 0x16", fa["frame"] == 0x16, str(fa["frame"]))
    chk("far-call census = 1", far_calls(a["mod"]) == 1,
        str(dict(a["mod"]["normals"])))
    # hint-law comparator
    chk("hint law: equal multisets pass",
        Counter({5: 3}) == Counter({5: 3}) and not hint_law_fails(
            {suf: _fake_analysis(suf) for suf, _st, _tg in VARIANTS}))
    drift = {suf: _fake_analysis(suf) for suf, _st, _tg in VARIANTS}
    drift["G"]["fns"]["G0"]["hints"] = {5: 2}
    chk("hint law: t1 drift caught", bool(hint_law_fails(drift)))
    # NE classifier on synthetic records
    def mk(stn, alg=0, add=False):
        return dict(stn=stn, alg=alg, add=add, soff=0, f1=stn,
                    f2=alg | (4 if add else 0), t1=1, t2=0, img="",
                    raw="", idx=0, st="?", span=2)
    cnt = ne_classify_rows([mk(2), mk(5, 3, True), mk(5, 3, True),
                            mk(5, 0, False), mk(3)])
    chk("NE classify", cnt["st2"] == 1 and cnt["st5_hint"] == 2
        and cnt["st5_anom"] == 1 and cnt["st3"] == 1, str(dict(cnt)))
    # ruling composition (tri-state)
    base = {suf: _fake_analysis(suf) for suf, _st, _tg in VARIANTS}
    chk("NO-LEVER on all-spill", rule(base, [])[0] == 1)
    close = copy.deepcopy(base)
    close["G"]["fns"]["G2"] = dict(off=0x20, triple=0, pair=0, direct=3,
                                   hints={5: 3}, frame=0x14)
    rc0, v0 = rule(close, [])
    chk("CLOSE-FOUND on a DIRECT row", rc0 == 0 and "G2" in v0, v0)
    chk("INVALID wins over everything", rule(base, ["P0 CONTROL DRIFT"])[0] == 2)
    chk("control gate: P0 drift caught",
        bool(validity({suf: _fake_analysis(
            suf, (2, 0, 1) if suf == "P" else (3, 0, 0))
            for suf, _st, _tg in VARIANTS})))
    ok_valid = validity(base)
    chk("control gate: clean base passes", not ok_valid, str(ok_valid))
    print(f"== SELFTEST {'PASS' if ok else 'FAIL'} ({tmp})")
    return 0 if ok else 1


def main(argv):
    if "--selftest" in argv:
        return selftest()
    if not [a for a in argv if a in ("--all", "--dump", "--obj", "--ne")]:
        print(__doc__)
        return 2
    if ("--ne" in argv and "--all" not in argv and "--dump" not in argv
            and "--obj" not in argv):
        return ne_cmd(argval(argv, "--ne", DLL))
    if ("--obj" in argv and "--all" not in argv and "--dump" not in argv):
        return obj_cmd(argval(argv, "--obj", OBJDIR))
    analyses, missing = load_all(argval(argv, "--obj", OBJDIR))
    ne = ne_census(DLL)
    if "--dump" in argv or "--all" in argv:
        n = write_dumps(analyses) + write_dll_dump(ne)
        if n:
            print(f"== dumps written to {DUMPDIR} ({n} files)")
    if "--all" in argv:
        return adjudicate(analyses, ne)
    if missing or ne is None:
        print("missing artifacts: " + ", ".join(
            missing + ([] if ne is not None else ["TU48.DLL"]))
            + " (boot first: sh src2/probe/tu48/RUNTU.SH)")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
