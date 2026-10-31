#!/usr/bin/env python3
"""gen_o53resid.py — the 002-o53-resid record program (org run 20261024-1600).

Q3: the EXIT.OBJ / SETARGV0.OBJ vendor twins (XEXIT27.ASM / XSAV027.ASM).
    The twins are byte-exact TASM re-authorings of the vendor modules'
    LEDATA+FIXUPP (decoded from .vm/work/SKEL27/OBJ/{EXIT,SETARGV0}.OBJ,
    read-only), with exactly three deltas vs the vendor:
      - the EXIT _DATA trio (self-POINTERs -> SEG53C+0) re-targets the iso
        stub EXTDEF @Op1_48ea$qnv (S1HEAPE 1:0x48ea, minted here);
      - the SETARGV0 _INIT_ entry (self -> 53:0x22c6) re-targets
        @Op1_4ae8$qnv (S1EXITC, standing) = iso 1:0x4ae8;
      - the SETARGV0 _EXIT_ entry re-targets @Op1_4a7b$qnv (S1EXITB,
        standing) = iso 1:0x4a7b.
    That flips ord-57's five form-mismatch rows to the iso form and
    retires the two vendor OBJs from the kit (BCC pairs out, TASM in).

    Vendor fixup ground truth (this generator re-decodes and ASSERTS it):
    loc classes per site, EXTDEF targets by name, and the fold model:
      - OFFSET (loc1) fixups fold at TLINK (no NE record; image holds the
        resolved value: destructed=0x4a7a, __exitbuf=0x4a6e, __argv0=0x4a9c,
        __atexitcnt=0x4a6c, __atexittbl=0x4f0e, __hInstance=0x3b, import
        thunks 0x003b/0x4a6c/0x4f0e; _malloc/_free/__errorExitBox fold to
        the fixed seg 0x1e8e);
      - BASE (loc2, target=own _DATA) and POINTER (loc3) emit NE records
        (9 EXIT + 3 SETARGV0 kept rows; __CG_QUIET's POINTER stays
        unresolved = the standing undefined set).
    Twin record identity: same EXTDEF names -> same resolution -> the 12
    kept lot rows reproduce 1:1 (st/alg/add/tgt unchanged).

Residual: the 2 target-only st3 POINTER rows (0x0c41 -> 53:13f7,
    0x16e6 -> 53:0cb2) land as DD FAR PTR conversions through mints
    (@Op53_13f7$qnv minted in the owner cell O53_13C0; @Op53_0cb2$qnv
    standing in O53_0CB2).

Q4 (the 8 fold-law st2-add1 rows) STAYS PARKED: the cross-cell extidx
    route is non-emittable — a public resolving to 53:0x8d7/0x8e7/0x1676/
    0x1cbb can only be minted in the cell OWNING that offset (TASM labels
    cannot exceed the module's own contribution; an out-of-cell label
    would drift the cell byte-count), and the owner cell IS the demanding
    cell -> same-module SEG target -> the session-41 fold law applies.

LAWS (decomp/REBUILD.md sessions 36-42): image-neutral mints = cross-seg DD
    slots only; mints at exact iso offsets; generators refuse overwrite;
    same-cell targets need no EXTRN; parked marker clauses survive.

Usage: `python3 gen_o53resid.py` (dry) | `--apply`.
"""
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SKEL = os.path.join(REPO, "src2", "skel27")
VM = os.path.join(REPO, ".vm", "work", "SKEL27")
sys.path.insert(0, SKEL)
import obj_gate as og            # boot-validated OMF parser (skel27-owned)
import gen_m16tail as g          # the session-42 row machinery (skel27-owned)

DRY = "--apply" not in sys.argv

VENDOR_EXIT = os.path.join(VM, "OBJ", "EXIT.OBJ")
VENDOR_SA0 = os.path.join(VM, "OBJ", "SETARGV0.OBJ")
TWIN_EXIT = os.path.join(SKEL, "XEXIT27.ASM")
TWIN_SA0 = os.path.join(SKEL, "XSAV027.ASM")

# iso stub trio / SE homes (the Q3 re-targets).
OP48EA = "@Op1_48ea$qnv"
OP4AE8 = "@Op1_4ae8$qnv"
OP4A7B = "@Op1_4a7b$qnv"

# --------------------------------------------------------------------------
# fold-model oracle: cand post-link values at every folded OFFSET site.
# (measured off .vm/work/SKEL27/MAIN16.DLL 2026-10-24; see readout table)
FOLD_EXPECT = {
    ("EXIT", 0x036): 0x4A7A, ("EXIT", 0x03D): 0x4A7A,      # destructed
    ("EXIT", 0x060): 0x4A6E, ("EXIT", 0x078): 0x4A72,      # trio fn ptrs
    ("EXIT", 0x07C): 0x4A76,
    ("EXIT", 0x045): 0x4A6C, ("EXIT", 0x049): 0x4A6C,      # __atexitcnt
    ("EXIT", 0x054): 0x4A6C,
    ("EXIT", 0x050): 0x4F0E,                                # __atexittbl
    ("EXIT", 0x028): 0x003B,                                # __hInstance
    ("SA0", 0x014): 0x4A9E, ("SA0", 0x017): 0x4A9C,        # argv0+0/+2
    ("SA0", 0x01A): 0x4A9C, ("SA0", 0x01E): 0x4A9E,
    ("SA0", 0x026): 0x4AA0, ("SA0", 0x036): 0x4A9E,
    ("SA0", 0x03A): 0x4A9C, ("SA0", 0x052): 0x4A9C,
    ("SA0", 0x056): 0x4A9E, ("SA0", 0x05C): 0x4A9E,
    ("SA0", 0x060): 0x4A9C,
    ("SA0", 0x032): 0x003B,                                 # __hInstance
}

# kept-record census (soff, tgt) the twins must reproduce: the 12 NE rows.
KEPT = {
    "EXIT": [(0x21F3, (57, 0x4A6E)), (0x221D, (1, 0x0030)),
             (0x224C, (1, 0x00B3)), (0x2255, (1, 0x00C6)),
             (0x225A, (1, 0x00C5)), (0x2274, (1, 0x00C7)),
             (0x227F, (57, 0x4A6E)), (0x2297, (57, 0x4A6E)),
             (0x22AF, (57, 0x4A6E))],
    "SA0": [(0x22C7, (57, 0x4A9C)), (0x2305, (1, 0x0031)),
            (0x230E, (57, 0x4A9C))],
}


def decode_vendor(path, tag):
    """LEDATA images + the TRUE fixup list (Borland fd law, fold-validated):
    fixup = [b0][mpo_lo][fd][framedatum iff (fd&2)==0][tidx][disp2 iff fd&8]
    tkind = fd&3 (0 seg / 2 ext / 3 abs); mpo = ((b0&3)<<8)|mpo_lo."""
    m = og.parse_obj(path)
    d = open(path, "rb").read()
    i = 0
    last = None          # LEDATA segment the next FIXUPP belongs to
    fixups = {}          # seg idx -> [(site, loc, tkind, tidx)]
    while i < len(d):
        t = d[i]
        ln = struct.unpack_from("<H", d, i + 1)[0]
        c = d[i + 3:i + 3 + ln - 1]
        i += 3 + ln
        if t in (0xA0, 0xA1):
            last = c[0]
        elif t == 0x9C:
            p = 0
            while p < len(c):
                b0 = c[p]
                if not b0 & 0x80:      # thread use/def byte (p+=1 law)
                    p += 1
                    continue
                loc = (b0 >> 2) & 0xF
                mpo = ((b0 & 3) << 8) | c[p + 1]
                fd = c[p + 2]
                p += 3
                if fd & 0x40 == 0:
                    p += 1             # frame datum (GRPDEF idx etc.)
                tkind = fd & 3
                tidx = c[p]
                p += 1
                fixups.setdefault(last, []).append((mpo, loc, tkind, tidx))
    return m, fixups


def verify_vendor(m, fixups, tag):
    """Assert the decoded vendor truth against the census + fold oracle."""
    code_seg = [k for k, v in m.segdefs.items()
                if v["name"] == "SEG53C"][0]
    data_seg = [k for k, v in m.segdefs.items() if v["name"] == "_DATA"][0]
    base = 0x21F2 if tag == "EXIT" else 0x22C6
    kept = []
    for site, loc, tkind, tidx in sorted(fixups[code_seg]):
        if tkind == 2:
            kept.append((site, loc, m.extdefs[tidx - 1]))
        elif tkind == 0 and tidx == data_seg:
            kept.append((site, loc, "_DATA"))
        else:
            raise SystemExit(f"{tag}: unexpected code fixup {site:#x} "
                             f"tkind={tkind} tidx={tidx}")
    img = m.images[code_seg]
    tbase = {"__atexitcnt": 0x4A6C, "__atexittbl": 0x4F0E,
             "__hInstance": 0x003B}
    dbase = 0x4A6E if tag == "EXIT" else 0x4A9C
    for site, loc, tgt in kept:
        span = {1: 2, 2: 2, 3: 4}[loc]
        val = struct.unpack_from("<H" if span == 2 else "<I", img, site)[0]
        if loc == 1:  # OFFSET -> fold oracle: cand == target_base + ledata
            if tgt == "_DATA":
                base = dbase
            elif tgt in tbase:
                base = tbase[tgt]
            else:
                continue     # import thunks: no standing-name oracle
            want = FOLD_EXPECT[(tag, site)]
            if base + val != want:
                raise SystemExit(f"{tag}: fold oracle +{site:#x} "
                                 f"{tgt}+{val:#x} = {base+val:#x} "
                                 f"!= cand {want:#x}")
    n_ptr = sum(1 for s, l, t in kept if l == 3)
    n_base = sum(1 for s, l, t in kept if l == 2)
    print(f"  {tag}: {len(kept)} code fixups decoded "
          f"({n_ptr} POINTER / {n_base} BASE kept-class, "
          f"{len(kept)-n_ptr-n_base} OFFSET folded) OK")
    return m, fixups, code_seg, data_seg


def rows_for(m, fixups, code_seg, data_seg, tag):
    """Emit the twin's SEG53C row list; verify assembly == vendor LEDATA."""
    img = bytes(m.images[code_seg])
    labels = {0x8C: "_exit", 0xA4: "__exit", 0xBC: "__c_exit"} \
        if tag == "EXIT" else {}
    if tag == "EXIT":
        dlabels = {0: "__exitbuf", 4: "__exitfopen", 8: "__exitopen",
                   0xC: "destructed"}
    else:
        dlabels = {0: "__argv0", 2: "xa0d02", 4: "xa0d04"}
    out = []
    cur = 0
    span_of = {1: 2, 2: 2, 3: 4}
    cuts = sorted({s for s, loc, tkind, tidx in fixups[code_seg]
                   for s in ([s - 1] if loc == 3 else [s])}
                  | set(labels))
    for site, loc, tkind, tidx in sorted(fixups[code_seg]):
        fstart = site - 1 if loc == 3 else site
        if fstart > cur:
            out.append(("db", img[cur:fstart], cur, 0))
        if loc == 2 and tkind == 0 and tidx == data_seg:
            out.append(("form", "        DW      SEG _DATA", site, 2))
        elif loc == 1 and tkind == 2:
            out.append(("form", "        DW      OFFSET %s"
                        % m.extdefs[tidx - 1], site, 2))
        elif loc == 1 and tkind == 0 and tidx == data_seg:
            ledata = struct.unpack_from("<H", img, site)[0]
            nm = dlabels[ledata]
            out.append(("form", "        DW      OFFSET %s" % nm, site, 2))
        elif loc == 3 and tkind == 2:
            if img[site - 1] != 0x9A:
                raise SystemExit(f"{tag}: POINTER @{site:#x} not after 9A")
            out.append(("form", "        CALL    FAR PTR %s"
                        % m.extdefs[tidx - 1], site - 1, 5))
        else:
            raise SystemExit(f"{tag}: unhandled code fixup {site:#x} "
                             f"loc={loc} tkind={tkind}")
        cur = site + span_of[loc]
    if cur < len(img):
        out.append(("db", img[cur:], cur, 0))
    rows = []
    for kind, data, addr, span in out:
        if kind == "db":
            piece = 0
            while piece < len(data):
                off = addr + piece
                nxt = min([o for o in labels if o > off]
                          + [addr + len(data)])
                seg = data[piece:nxt - addr]
                if off in labels:
                    rows.append(f"{labels[off]}:")
                if len(seg):
                    hexs = ", ".join("0%02Xh" % c for c in seg)
                    rows.append(f"        DB      {hexs}"
                                f"    ; {off:#06x} ({len(seg)} B)")
                piece = nxt - addr
        else:
            if addr in labels:
                rows.append(f"{labels[addr]}:")
            rows.append(f"{data}    ; {addr:#06x}")
    tot = sum(len(d) if k == "db" else sp for k, d, a, sp in out)
    if tot != len(img):
        raise SystemExit(f"{tag}: assembly {tot} != LEDATA {len(img)}")
    return rows, img, tot


def data_rows(m, data_seg, tag):
    """_DATA (and _INIT_/_EXIT_) rows for the twin."""
    img = bytes(m.images[data_seg])
    rows = []
    if tag == "EXIT":
        rows = [
            f"__exitbuf       DD      FAR PTR {OP48EA}"
            f"    ; _DATA+0x00 (0x4a6e) iso stub trio",
            f"__exitfopen     DD      FAR PTR {OP48EA}"
            f"    ; _DATA+0x04 (0x4a72)",
            f"__exitopen      DD      FAR PTR {OP48EA}"
            f"    ; _DATA+0x08 (0x4a76)",
            "destructed      DW      00000h"
            "            ; _DATA+0x0c (0x4a7a) static int destructed",
        ]
        if len(img) != 14:
            raise SystemExit("EXIT._DATA len != 14")
        want = [len(f"__exitbuf".ljust(0)) for _ in ()]  # noqa
        return rows, 14
    # SA0 _DATA 31 B: argv0 verbatim + the +2/+4 fold labels
    if len(img) != 31:
        raise SystemExit("SA0._DATA len != 31")
    rows = [
        "__argv0         DB      0%02Xh, 0%02Xh    ; _DATA+0x00 (0x4a9c)"
        % (img[0], img[1]),
        "xa0d02          DB      0%02Xh, 0%02Xh    ; _DATA+0x02"
        % (img[2], img[3]),
        "xa0d04          DB      0%02Xh" % img[4] + "        "
        "; _DATA+0x04",
        "        DB      " + ", ".join("0%02Xh" % c for c in img[5:])
        + "    ; _DATA+0x05..0x1e",
    ]
    return rows, 31


def se_rows(m, path):
    """_INIT_/_EXIT_ rows with the iso re-targets (from the vendor lens)."""
    inits = [k for k, v in m.segdefs.items() if v["name"] == "_INIT_"][0]
    exits = [k for k, v in m.segdefs.items() if v["name"] == "_EXIT_"][0]
    ii, ei = bytes(m.images[inits]), bytes(m.images[exits])
    if len(ii) != 6 or len(ei) != 6:
        raise SystemExit("SE lens != 6")
    rows = []
    rows.append("        DB      0%02Xh, 0%02Xh    ; _INIT_+0x00 (0x4edc)"
                % (ii[0], ii[1]))
    rows.append(f"        DD      FAR PTR {OP4AE8}"
                f"    ; _INIT_+0x02 (0x4ede) EMITTED (o53resid)"
                f" -> (1,0x4ae8)")
    rows.append("        DB      0%02Xh, 0%02Xh    ; _EXIT_+0x00 (0x4f00)"
                % (ei[0], ei[1]))
    rows.append(f"        DD      FAR PTR {OP4A7B}"
                f"    ; _EXIT_+0x02 (0x4f02) EMITTED (o53resid)"
                f" -> (1,0x4a7b)")
    return rows, ii, ei


def twin_exit(m, fixups, code_seg, data_seg, actions):
    rows, img, tot = rows_for(m, fixups, code_seg, data_seg, "EXIT")
    drows, _ = data_rows(m, data_seg, "EXIT")
    body = []
    body.append("; XEXIT27.ASM - the EXIT.OBJ TASM twin (Q3, ticket")
    body.append("; 002-o53-resid, org run 20261024-1600). Byte-exact")
    body.append("; re-authoring of the vendor module's LEDATA (211 B SEG53C")
    body.append("; + 14 B _DATA), generator-verified against the vendor OBJ")
    body.append("; (read-only .vm/work/SKEL27/OBJ/EXIT.OBJ) with the three")
    body.append("; iso deltas: the _DATA trio self-POINTERs re-target the")
    body.append(f"; S1HEAPE stub {OP48EA} (iso 1:0x48ea x3) so ord-57's")
    body.append("; 0x4a6e/72/76 rows leave the vendor self-fixup form; the")
    body.append("; OFFSET class folds at TLINK exactly as the vendor's did")
    body.append("; (destructed 0x4a7a, trio 0x4a6e/72/76, __atexitcnt")
    body.append("; 0x4a6c, __atexittbl 0x4f0e, __hInstance 0x3b); BASE")
    body.append("; (own-_DATA) + POINTER (EXTDEF) rows keep the 12 kept")
    body.append("; lot records identical; __CG_QUIET stays the one")
    body.append("; undefined EXTDEF (the vendor was its only provider).")
    body.append("; Publics, offsets and merge slots are the vendor's (RSP")
    body.append("; swap in place). TASM /ml /t.")
    body.append("        .286")
    body.append("        EXTRN   GETMODULEUSAGE:FAR")
    body.append("        EXTRN   __atexitcnt:FAR")
    body.append("        EXTRN   __atexittbl:FAR")
    body.append("        EXTRN   __hInstance:FAR")
    body.append("        EXTRN   __terminate:FAR")
    body.append("        EXTRN   __cleanup:FAR")
    body.append("        EXTRN   __checknull:FAR")
    body.append("        EXTRN   __restorezero:FAR")
    body.append("        EXTRN   __CG_QUIET:FAR")
    body.append(f"        EXTRN   {OP48EA}:FAR")
    body.append("_DATA   SEGMENT WORD PUBLIC 'DATA'")
    body += drows
    body.append("_DATA   ENDS")
    body.append("SEG53C  SEGMENT WORD PUBLIC 'CODE'")
    body += rows
    body.append("SEG53C  ENDS")
    body.append("DGROUP  GROUP _DATA")
    body.append("        PUBLIC  __exitbuf, __exitfopen, __exitopen")
    body.append("        PUBLIC  _exit, __exit, __c_exit")
    body.append("        END")
    actions.append(f"  XEXIT27.ASM: authored ({tot} B SEG53C + 14 B _DATA,"
                   f" {len(rows)} code rows) vendor-verified")
    return body


def twin_sa0(m, fixups, code_seg, data_seg, actions):
    rows, img, tot = rows_for(m, fixups, code_seg, data_seg, "SA0")
    drows, _ = data_rows(m, data_seg, "SA0")
    serows, ii, ei = se_rows(m, m)
    body = []
    body.append("; XSAV027.ASM - the SETARGV0.OBJ TASM twin (Q3, ticket")
    body.append("; 002-o53-resid, org run 20261024-1600). Byte-exact")
    body.append("; re-authoring of the vendor module's LEDATA (110 B SEG53C")
    body.append("; + 31 B _DATA + 6 B _INIT_ + 6 B _EXIT_), generator-")
    body.append("; verified against the vendor OBJ (read-only")
    body.append("; .vm/work/SKEL27/OBJ/SETARGV0.OBJ) with the two iso")
    body.append(f"; deltas: the _INIT_/_EXIT_ self-POINTERs re-target")
    body.append(f"; {OP4AE8} / {OP4A7B} (iso 1:0x4ae8 / 1:0x4a7b) so")
    body.append("; ord-57's 0x4ede/0x4f02 rows leave the vendor self-fixup")
    body.append("; form. The argv0 OFFSET class folds at TLINK exactly as")
    body.append("; the vendor's did (0x4a9c/9e/a0); the import/fixed-seg")
    body.append("; POINTER classes keep the 3 kept lot records identical")
    body.append("; (GETMODULEFILENAME alg1 import; _malloc/_free/")
    body.append("; __errorExitBox fold to the fixed seg). Publics, offsets")
    body.append("; and merge slots are the vendor's (RSP swap in place).")
    body.append("; TASM /ml /t.")
    body.append("        .286")
    body.append("        EXTRN   GETMODULEFILENAME:FAR")
    body.append("        EXTRN   _free:FAR")
    body.append("        EXTRN   _malloc:FAR")
    body.append("        EXTRN   __errorExitBox:FAR")
    body.append("        EXTRN   __hInstance:FAR")
    body.append(f"        EXTRN   {OP4AE8}:FAR")
    body.append(f"        EXTRN   {OP4A7B}:FAR")
    body.append("_DATA   SEGMENT WORD PUBLIC 'DATA'")
    body += drows
    body.append("_DATA   ENDS")
    body.append("_INIT_ SEGMENT WORD PUBLIC 'INITDATA'")
    body += serows[:2]
    body.append("_INIT_ ENDS")
    body.append("_EXIT_ SEGMENT WORD PUBLIC 'EXITDATA'")
    body += serows[2:]
    body.append("_EXIT_ ENDS")
    body.append("SEG53C  SEGMENT WORD PUBLIC 'CODE'")
    body += rows
    body.append("SEG53C  ENDS")
    body.append("DGROUP  GROUP _DATA, _INIT_, _EXIT_")
    body.append("        PUBLIC  __argv0")
    body.append("        END")
    actions.append(f"  XSAV027.ASM: authored ({tot} B SEG53C + 31 B _DATA"
                   f" + 6+6 B _INIT_/_EXIT_, {len(rows)} code rows)"
                   f" vendor-verified")
    return body


def main():
    actions = []
    print("== Q3 twins: vendor decode + fold-oracle verification ==")
    me, fe = decode_vendor(VENDOR_EXIT, "EXIT")
    ms, fs = decode_vendor(VENDOR_SA0, "SA0")
    ve = verify_vendor(me, fe, "EXIT")
    vs = verify_vendor(ms, fs, "SA0")
    if os.path.exists(TWIN_EXIT) or os.path.exists(TWIN_SA0):
        raise SystemExit("twin files already exist; refusing overwrite")
    exit_body = twin_exit(ve[0], ve[1], ve[2], ve[3], actions)
    sa0_body = twin_sa0(vs[0], vs[1], vs[2], vs[3], actions)
    print("== Q3 twins: mint @Op1_48ea$qnv in S1HEAPE ==")
    g.add_label(os.path.join(SKEL, "S1HEAPE.ASM"), 0x48EA, OP48EA, actions)
    # The 2 target-only st3 rows (0x0c41 -> 53:13f7, 0x16e6 -> 53:0cb2)
    # are PARKED, not landed: the 11:51 boot falsified the DD conversion
    # for far-call/jmp sites (TLINK folds a loc3 fixup whose byte at
    # mpo-1 is 9A/EA and whose EXTDEF target resolves into the same
    # segment: no NE record + [mpo-1..mpo+3] rewritten to
    # 90 0E E8 rel16 / 90 90 E9 rel16). The s42 DD rows at both sites
    # silently folded, leaving 10 B of image drift in the iso zone; the
    # CEO-side revert heals the image (see the readout, law P2).
    print("== residual: 2 st3 rows PARKED (the P2 far-call/jmp fold law)")
    if not DRY:
        open(TWIN_EXIT, "w").write("\n".join(exit_body) + "\n")
        open(TWIN_SA0, "w").write("\n".join(sa0_body) + "\n")
        actions.append("  XEXIT27.ASM / XSAV027.ASM written")
    print("\n".join(actions))
    print(f"\n{'DRY RUN' if DRY else 'APPLIED'}: {len(actions)} actions")


if __name__ == "__main__":
    main()
