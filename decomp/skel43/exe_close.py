#!/usr/bin/env python3
"""exe_close.py — the EXE-plane close window (RUN43 phase 5).

Lane ExeTail, 2026-10-31 (/tmp/ethandoff). After the TLINK link (phase 2)
and the two in-VM BRC binds (phases 3/4) the boot products
$WORK/SKEL43/{HH16,DGUNL}.EXE are 43/43 segment-byte-equal vs
iso_extract with LENGTH-EQUAL 11,264/14,848 B tails, and exactly three
residue classes keep the file md5 off the iso:

1. G-512 (the file-size/offset shift, BOTH EXEs): TLINK's compact
   144-B DOS stub (NE@0x90) vs the target's 592-B stub (NE@0x250) =
   448 B, PLUS the 64-B grid effect of the pre-body pad law (pad to
   align_up(nonres_end)+0x200: cand pad 925/925 B vs iso 989/957 B).
   Net: first body sector 4 vs 5, every segtable soff -1 sector, every
   rsrctab offSector -1, the tail 0x200 low (HH16 0x79200 v 0x79400,
   UNLOCK 0x76800 v 0x76a00), file size -512 B (507,392/500,224 v
   507,904/500,736). Measured 2026-10-31; the DOS bind path is
   structurally capped below the 592-B stub (readout 020 G4).
2. NE+0x38 word: BRC writes 3, the 1996 link left 4 (both EXEs;
   NE+0x3A ties at first_resource_sector-4: 969/949).
3. The vendor row-ORDER law planes (the SEGFIX class, session-50):
   every inline NE relocation table record-count-ties the iso but the
   row ORDER is the 1996 linker's FIXUPP encounter order - provably
   not a pass-through product of our OBJ set (144 §5 impossibility;
   readout 013-tailband16-cancel). The seg-43 slice IS the visible
   tail-window drift: HH16 329 B in [0x79402,0x7974c) (144/144 records
   multiset-equal, 1/144 position-equal), UNLOCK 426 B in
   [0x76a02,0x76e13) (140/140, 1/140). The segs 1-42 slices ride
   between the segment images (ne_cmp's per-seg data compare never
   windows them; byte-divergent tables, lengths tie). Resource DATA
   carries ZERO diffs - the BRC content law holds end to end.

The closure = the sanctioned link-stage law windows already encoded in
decomp/rc/rc_emit.py rebind (boot-77/78 CEO-proven md5==iso x2): stub
transplant + absolute-tail pad + names/table splice + SEGFIX per-table
poses (segs 1-42) + HEADLAW/band (hh16 seg-43) / FIXLAW (unlock seg-43)
+ NE+0x38/+0x3A rows + band/tail append. This driver runs rebind per
tag, gates the output (md5 == iso AND the ne_cmp structural law: 43/43
byte-equal + tail windows equal at EQUAL tail_start), and only then
atomically replaces the product (rebind refuses overwrite; tmp+rename).
Idempotent: an already-closed product short-circuits; rebind of a
closed image reproduces it byte-exact (round-trip proven, ds=0,
42/42 segfix skip).

Usage: exe_close.py --work $WORK/SKEL43   (rc != 0 aborts RUN43)
"""
import argparse
import hashlib
import os
import subprocess
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
RC_EMIT = os.path.join(REPO, "src2", "rc", "rc_emit.py")
PAIRS = [
    ("hh16", "HH16.EXE", os.path.join(REPO, "iso_extract", "HH16.EXE")),
    ("unlock", "DGUNL.EXE", os.path.join(REPO, "iso_extract", "UNLOCK.EXE")),
]


def md5f(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 16), b""):
            h.update(chunk)
    return h.hexdigest()


def ne_gate(iso, closed):
    """The ne_cmp structural law, in-process: 43/43 byte-equal segments +
    tail windows equal at EQUAL tail_start. Returns the summary line."""
    sys.path.insert(0, os.path.join(REPO, "src2", "tools"))
    import ne_cmp
    _, th, tsegs = ne_cmp.parse(iso)
    _, ch, csegs = ne_cmp.parse(closed)
    assert th["nseg"] == ch["nseg"] == 43, \
        f"nseg {th['nseg']}/{ch['nseg']} != 43"
    bad = [t["idx"] for t, c in zip(tsegs, csegs)
           if t["data"] != c["data"] or t["len"] != c["len"]
           or t["flags"] != c["flags"]]
    assert not bad, f"segment regressions: {bad}"
    assert th["tail_start"] == ch["tail_start"], \
        f"tail_start {ch['tail_start']:#x} != {th['tail_start']:#x} (G-512 open)"
    assert th["tail"] == ch["tail"], "tail window not byte-equal"
    return (f"segments byte-equal: 43/43, tail {len(th['tail'])}B "
            f"@0x{th['tail_start']:x} == iso (full match)")


def close(tag, exe, iso, work):
    prod = os.path.join(work, exe)
    want = md5f(iso)
    got = md5f(prod)
    if got == want:
        print(f"[close {tag}] {exe} already closed (md5 {got})")
        return 0
    tmp = prod + ".CLOSE.TMP"
    if os.path.exists(tmp):
        os.remove(tmp)
    r = subprocess.run([sys.executable, RC_EMIT, "rebind", tag, prod, tmp],
                       cwd=REPO).returncode
    assert r == 0, f"rebind {tag} rc {r}"
    try:
        assert md5f(tmp) == want, f"rebind {tag} output md5 != iso"
        law = ne_gate(iso, tmp)
        os.replace(tmp, prod)
    finally:
        if os.path.exists(tmp):
            os.remove(tmp)
    print(f"[close {tag}] {exe} CLOSED: {law}, md5 {md5f(prod)} == iso")
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--work", required=True,
                    help="the SKEL43 staging dir holding the boot products")
    a = ap.parse_args()
    try:
        for tag, exe, iso in PAIRS:
            close(tag, exe, iso, a.work)
    except (AssertionError, OSError, subprocess.CalledProcessError) as e:
        print(f"FATAL: EXE-plane close failed: {e}")
        return 9
    return 0


if __name__ == "__main__":
    sys.exit(main())
