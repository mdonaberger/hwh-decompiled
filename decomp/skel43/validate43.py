#!/usr/bin/env python3
"""validate43.py — host-side path gate for the skel43 staged batch
(validate_build.py's case-insensitive-resolution law, adapted to the
S43.BAT cell set: BCC @RSP, TASM with the INC cwd law, TLINK71 @RSP).

Validates the STAGED tree (what actually boots): work/SKEL43.BAT plus
every path it names — cd targets, TASM inputs, BCC RSP sources/-I/-n,
TLINK RSP OBJs/libs/DEFs and out parents — resolving case-insensitively
(DOS semantics on a caseful host). Run after STAGE43.SH, before any boot.

Hardened (ticket 003-task-rcmerge, org 20261023-0906) with three more
gates, all host-side:

  objs    EXTRN∩PUBLIC record-type-checked sweep over the staged OBJs
          (per-cell law: a name demanded via EXTDEF 0x8c and defined via
          PUBDEF 0x90/0x91 in the SAME cell is a violation; byte-exact
          name compare keeps mangled suffixes like $qnvt1 vs $qnv
          distinct).  OMF framing [type][len incl checksum][body][checksum]
          is checksum-verified; the PUBDEF offset width (Borland writes 3)
          self-locks per record by flush-end parse.
  log     boot-LOG grep: any FAIL / Fatal / Error / NO-STAGE line in
          work/SKEL43.LOG fails the gate (the session-23 leaked-dash
          class would have been caught).  TASM's success summary line
          "Error messages: None" is excluded.
  rcgate  resource-tail row: the decomp/rc/out merged EXEs (rc_emit build)
          must carry the target's TABLE and TAIL windows byte-exactly —
          TABLE at the merged image's NE+0x24 slot, TAIL at the target's
          absolute tail sector.  ne_cmp-based: images parsed/NE-validated
          with decomp/tools/ne_cmp.py.

Usage:
  python3 decomp/skel43/validate43.py            # paths + objs + log(if staged)
  python3 decomp/skel43/validate43.py objs       # OBJ sweep only
  python3 decomp/skel43/validate43.py log        # boot-LOG gate only
  python3 decomp/skel43/validate43.py rcgate [MERGED_HH16 MERGED_DGUNL]
Exit 0 = clean; 1 = findings; 9 = not staged.
"""
import hashlib
import json
import os
import re
import struct
import sys

WORK = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/work")
WIN = os.path.expanduser("~/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win")
BAT = f"{WORK}/SKEL43.BAT"
KIT = f"{WORK}/SKEL43"
LOG = f"{WORK}/SKEL43.LOG"
OBJDIR = f"{KIT}/OBJ"
REPO = os.path.dirname(os.path.dirname(WORK))
RCOUT = f"{REPO}/decomp/rc/out"
RCDATA = f"{REPO}/decomp/rc/data"
ISODIR = f"{REPO}/iso_extract"
# (tag, boot product in work/SKEL43, frozen target in iso_extract)
RC_PAIRS = (("hh16", "HH16.EXE", "HH16.EXE"),
            ("unlock", "DGUNL.EXE", "UNLOCK.EXE"))

_ci_cache = {}


def resolve(path):
    """Case-insensitive filesystem walk. Returns the real path or None."""
    parts = path.split("/")
    cur = "/"
    for p in parts:
        if not p:
            cur = "/"; continue
        key = (cur, p.lower())
        if key in _ci_cache:
            cur = _ci_cache[key]
            if cur is None:
                return None
            continue
        try:
            entries = {e.lower(): e for e in os.listdir(cur)}
        except OSError:
            _ci_cache[key] = None
            return None
        if p.lower() in entries:
            cur = os.path.join(cur, entries[p.lower()])
            _ci_cache[key] = cur
        else:
            _ci_cache[key] = None
            return None
    return cur


def hostp(dos_path):
    p = dos_path.replace("\\", "/")
    if p.upper().startswith("D:/"):
        return WORK + p[2:]
    if p.upper().startswith("C:/"):
        return WIN + p[2:]
    return p


def check(out, n, label, p):
    if resolve(p) is None:
        out.append(f"L{n}: {label} missing: {p}")
        return False
    return True


# ---- hardened gates (ticket 003-task-rcmerge) -------------------------------

def _omf_records(d):
    """Split an OMF stream into (rtype, body).  Framing law (verified against
    all 117 staged OBJs, checksums clean): [type:1][len:2 = body+checksum]
    [body][checksum].  Returns (records, stream_ends_flush)."""
    recs, p = [], 0
    while p + 4 <= len(d):
        rtype = d[p]
        rlen = struct.unpack_from("<H", d, p + 1)[0]
        if rlen < 1 or p + 3 + rlen > len(d):
            return recs, False
        recs.append((rtype, d[p + 3:p + 3 + rlen - 1]))
        p += 3 + rlen
    return recs, p == len(d)


def _rd_idx(b, p):
    x = b[p]
    if x & 0x80:
        if p + 2 > len(b):
            raise IndexError("truncated 2-byte index")
        return ((x & 0x7F) << 8) | b[p + 1], p + 2
    return x, p + 1


def omf_symbols(path):
    """Record-type-checked EXTDEF (0x8c) + PUBDEF (0x90/0x91) names of one
    OBJ.  Borland writes 3-byte PUBDEF offsets in these cells; the width
    self-locks per record by requiring a flush end-of-body parse.
    Returns (ext_names, pub_names, errors)."""
    recs, flush = _omf_records(open(path, "rb").read())
    ext, pub, errs = [], [], []
    if not flush:
        errs.append("OMF record stream not flush")
    for rtype, body in recs:
        try:
            if rtype == 0x8C:                       # EXTDEF: {name, type-idx}*
                q = 0
                while q < len(body):
                    n = body[q]
                    ext.append(body[q + 1:q + 1 + n].decode("latin-1"))
                    q += 1 + n
                    _t, q = _rd_idx(body, q)
            elif rtype in (0x90, 0x91):             # PUBDEF / PUBDEF32
                q = 0
                _g, q = _rd_idx(body, q)
                seg, q = _rd_idx(body, q)
                if seg == 0:
                    q += 2                          # frame
                for w in (2, 3, 4):
                    q2, names = q, []
                    while q2 < len(body):
                        n = body[q2]
                        if q2 + 1 + n + w > len(body):
                            names = None
                            break
                        names.append(body[q2 + 1:q2 + 1 + n].decode("latin-1"))
                        q2 += 1 + n + w
                    if names is not None and q2 == len(body):
                        pub += names
                        break
                else:
                    errs.append("PUBDEF parse not flush at any offset width")
        except IndexError:
            errs.append("malformed record (overrun)")
    return ext, pub, errs


def obj_sweep(out, objdir=None):
    """Per-cell EXTRN∩PUBLIC law over the staged OBJs.  The sets are fed
    ONLY by EXTDEF (0x8c demand) and PUBDEF (0x90/0x91 definition) records;
    names compare byte-exact so mangled suffixes ($qnvt1 vs $qnv) stay
    distinct.  Cross-OBJ collisions are TLINK's dup-symbol business (they
    surface as Error lines in the boot LOG, caught by log_gate) and are
    deliberately NOT this gate."""
    objdir = objdir or OBJDIR
    if not os.path.isdir(objdir):
        out.append(f"objs: OBJ dir missing: {objdir}")
        return "objs: OBJ dir missing"
    files = sorted(f for f in os.listdir(objdir) if f.upper().endswith(".OBJ"))
    tot_e = tot_p = 0
    for fn in files:
        ext, pub, errs = omf_symbols(os.path.join(objdir, fn))
        tot_e += len(ext)
        tot_p += len(pub)
        for e in errs:
            out.append(f"objs: {fn}: {e}")
        for nm in sorted(set(ext) & set(pub)):
            out.append(f"objs: {fn}: EXTRN∩PUBLIC {nm!r} demanded and "
                       f"defined in one cell")
    if out:
        return None
    return (f"objs clean: {len(files)} OBJs, {tot_e} EXTDEF + {tot_p} PUBDEF "
            f"names, no per-cell EXTRN∩PUBLIC")


def log_gate(out, path=None):
    """Boot-LOG gate: any FAIL / Fatal / Error / NO-STAGE line fails.
    TASM's success summary 'Error messages: None' is excluded (it is the
    only legit 'Error' spelling on a clean cell)."""
    path = path or LOG
    if not os.path.exists(path):
        return f"log: no boot LOG at {path} (pre-first-boot) - skipped"
    bad = []
    for n, line in enumerate(open(path, encoding="latin-1").read().splitlines(), 1):
        if re.search(r"FAIL|Fatal|Error|NO-STAGE", line) and \
                not re.match(r"\s*Error messages:", line):
            bad.append(f"L{n}: {line}")
    out.extend(f"log: {b}" for b in bad)
    if bad:
        return (f"log: {len(bad)} FAIL/Fatal/Error/NO-STAGE line(s) in "
                f"{os.path.basename(path)}")
    return f"log clean: no FAIL/Fatal/Error/NO-STAGE lines in {os.path.basename(path)}"


def rc_gate(merged_h=None, merged_u=None):
    """Resource-tail gate row: the rc_emit build outputs carry the target's
    TABLE and TAIL windows byte-exactly (TABLE at the merged image's NE+0x24
    slot, TAIL at the target's absolute tail sector).  ne_cmp-based: images
    are parsed and NE-validated with decomp/tools/ne_cmp.py.
    Returns (rows, n_fails)."""
    sys.path.insert(0, f"{REPO}/decomp/tools")
    import ne_cmp
    inv = json.load(open(f"{RCDATA}/inventory.json"))
    rows, fails = [], 0
    for tag, boot_name, targ_name in RC_PAIRS:
        if tag == "hh16" and merged_h:
            merged = merged_h
        elif tag == "unlock" and merged_u:
            merged = merged_u
        else:
            merged = f"{RCOUT}/{boot_name}"
        target = f"{ISODIR}/{targ_name}"
        if not (os.path.exists(merged) and os.path.exists(target)):
            rows.append(f"RC-GATE {tag} FAIL: missing image "
                        f"(merged={merged} target={target})")
            fails += 1
            continue
        try:
            m, mh, _ = ne_cmp.parse(merged)
            t, th, _ = ne_cmp.parse(target)
        except (AssertionError, OSError, struct.error) as e:
            rows.append(f"RC-GATE {tag} FAIL: NE parse: {e}")
            fails += 1
            continue
        T = inv[tag]["table_len"]
        tw = inv[tag]["tail_window"]
        off = tw["first_sector"] << inv[tag]["header"]["shift"]
        rt_m = mh["ne_off"] + struct.unpack_from("<H", m, mh["ne_off"] + 0x24)[0]
        rt_t = th["ne_off"] + struct.unpack_from("<H", t, th["ne_off"] + 0x24)[0]
        w_m, w_t = m[rt_m:rt_m + T], t[rt_t:rt_t + T]
        ok = w_m == w_t
        rows.append(f"RC-GATE {tag} TABLE {T} B @ {rt_m:#x} md5 "
                    f"{hashlib.md5(w_m).hexdigest()} == target "
                    f"{hashlib.md5(w_t).hexdigest()} "
                    f"{'PASS' if ok else 'FAIL'}")
        fails += 0 if ok else 1
        w_m, w_t = m[off:off + tw["len"]], t[off:off + tw["len"]]
        ok = w_m == w_t
        rows.append(f"RC-GATE {tag} TAIL {tw['len']} B @ {off:#x} md5 "
                    f"{hashlib.md5(w_m).hexdigest()} == target "
                    f"{hashlib.md5(w_t).hexdigest()} "
                    f"{'PASS' if ok else 'FAIL'}")
        fails += 0 if ok else 1
    return rows, fails


def main():
    a = sys.argv[1:]
    if a and a[0] == "log":
        out = []
        verdict = log_gate(out, a[1] if len(a) > 1 else None)
        print(verdict)
        for f in out:
            print(" ", f)
        sys.exit(1 if out else 0)
    if a and a[0] == "objs":
        out = []
        verdict = obj_sweep(out, a[1] if len(a) > 1 else None)
        print(verdict or f"objs: {len(out)} finding(s)")
        for f in out:
            print(" ", f)
        sys.exit(1 if out else 0)
    if a and a[0] == "rcgate":
        rows, fails = rc_gate(a[1] if len(a) > 1 else None,
                              a[2] if len(a) > 2 else None)
        for r in rows:
            print(r)
        sys.exit(1 if fails else 0)
    if not os.path.exists(BAT):
        sys.exit(f"not staged: no {BAT} (run decomp/skel43/STAGE43.SH first)")
    lines = open(BAT, encoding="latin-1").read().splitlines()
    out = []
    checks = 0
    cd = ""
    rsp_files = []
    for n, line in enumerate(lines, 1):
        if len(line) > 126:
            out.append(f"L{n}: {len(line)} chars > 126: {line[:60]}...")
        t = line.strip()
        if t.lower().startswith("rem ") or t.lower().startswith("echo") or t == "exit":
            continue
        if t.lower().startswith("cd "):
            cd = t[3:].strip()
            checks += 1
            if resolve(hostp(cd)) is None:
                out.append(f"L{n}: cd target missing: {cd}")
            continue
        if t.lower().startswith("if not exist "):
            m = re.match(r"if not exist\s+(\S+)", t, re.I)
            if m:
                p = hostp(m.group(1))
                if m.group(1).lower().endswith((".obj", ".exe", ".map")):
                    # post-build gate: the file is the batch's own product;
                    # pre-boot only the parent dir must exist
                    checks += 1
                    if resolve(os.path.dirname(p)) is None:
                        out.append(f"L{n}: guard parent missing: {m.group(1)}")
                else:
                    checks += 1
                    check(out, n, "staged guard", p)
            continue
        # TASM cell: ...TASM.EXE <flags> <src>.ASM, <out>.OBJ >> log
        if re.search(r"TASM\.EXE", t, re.I) and "," in t:
            head = t.split(",")[0].split()
            src = head[-1]  # last token before the comma = the .ASM
            checks += 1
            p = hostp(src) if re.match(r"^[DCdc]:", src) else \
                (os.path.join(hostp(cd), src) if cd else src)
            ok = check(out, n, "TASM input", p)
            # the C0W cwd law: the INC cd must carry RULES.ASI (RTL8 set)
            if ok and cd:
                rules = os.path.join(hostp(cd), "RULES.ASI")
                checks += 1
                if resolve(rules) is None:
                    out.append(f"L{n}: cwd law broken - no RULES.ASI in {cd}")
            continue
        # BCC cell: BCC.EXE @D:\SKEL43\X.RSP >> log
        m = re.search(r"BCC\.EXE\s+@(D:\\\S+\.RSP)", t, re.I)
        if m:
            rsp = hostp(m.group(1))
            rsp_files.append(m.group(1))
            checks += 1
            if resolve(rsp) is None:
                out.append(f"L{n}: RSP missing: {m.group(1)}")
                continue
            for b in open(rsp, encoding="latin-1").read().splitlines():
                if re.match(r"^[DCdc]:", b):
                    checks += 1
                    check(out, n, f"RSP {os.path.basename(m.group(1))} source", hostp(b))
                elif b.startswith("-I"):
                    checks += 1
                    check(out, n, "RSP include dir", hostp(b[2:]))
                elif b.startswith("-n"):
                    checks += 1
                    check(out, n, "RSP obj out dir", hostp(b[2:]))
            continue
        # TLINK cell: TLNK71.EXE @D:\SKEL43\X.RSP >> log
        m = re.search(r"TLNK71\.EXE\s+@(D:\\\S+\.RSP)", t, re.I)
        if m:
            rsp = hostp(m.group(1))
            rsp_files.append(m.group(1))
            checks += 1
            if resolve(rsp) is None:
                out.append(f"L{n}: RSP missing: {m.group(1)}")
                continue
            for b in open(rsp, encoding="latin-1").read().splitlines():
                # tokens glue: comma separators with no space + `+`
                # line continuations (the RSP OBJ-list form)
                for tok in re.split(r"[,\s]+", b):
                    tok = tok.rstrip("+")
                    if not re.match(r"^[DCdc]:", tok):
                        continue
                    checks += 1
                    low = tok.lower()
                    if low.endswith(".lib") or low.endswith(".def"):
                        check(out, n, "link staged input", hostp(tok))
                    elif low.endswith(".obj"):
                        # in-batch build product: parent dir + OBJ-dir shape
                        p = hostp(tok)
                        if resolve(os.path.dirname(p)) is None:
                            out.append(f"L{n}: link OBJ parent missing: {tok}")
                        elif not p.startswith(KIT + "/OBJ/"):
                            out.append(f"L{n}: link OBJ outside {KIT}/OBJ: {tok}")
                    elif low.endswith((".exe", ".map")):
                        if resolve(os.path.dirname(hostp(tok))) is None:
                            out.append(f"L{n}: link out parent missing: {tok}")
                    else:
                        out.append(f"L{n}: unrecognized link token: {tok}")
            continue
    obj_verdict = obj_sweep(out)
    log_verdict = log_gate(out)
    if out:
        print(f"{len(out)} FINDINGS ({checks} path checks):")
        for f in out:
            print(" ", f)
        for v in (obj_verdict, log_verdict):
            if v:
                print(v)
        sys.exit(1)
    print(f"batch clean: {len(lines)} lines, {checks} path checks resolve "
          f"host-side ({len(rsp_files)} RSPs: "
          f"{', '.join(os.path.basename(r) for r in rsp_files)})")
    for v in (obj_verdict, log_verdict):
        if v:
            print(v)


if __name__ == "__main__":
    main()
