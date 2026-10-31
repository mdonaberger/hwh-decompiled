#!/usr/bin/env python3
"""test_obj_gate.py — the ASM-mode grammar tests (ticket 004-task-
grammar-debt, 2026-10-22).

Proves, host-side:
  1. SYNTHETIC cell: mangled label definitions (@Op55_xxxx$qnv:),
     mangled EXTRN (NAME:FAR) and PUBLIC operands, the DW SEG|OFFSET
     masked-operand data form, parse + byte-gate + @Op<seg>_<off>$
     offset pinning against a synthesized minimal NE target.
  2. PINNING FAIL negative: a public whose label does not sit at its
     name's offset must print PINNING FAIL and exit 1.
  3. UNDEFINED PUBLIC negative: PUBLIC of a name with no label in the
     cell must GATE-ERROR.
  4. The real T3C2FD64 PUBLIC case: three restored mangled publics pin
     at cell-relative 0x87/0xae/0x11f = target 0x3cb6/0x3cdd/0x3d4e,
     cell GATED 0 (quoted in the ticket 004 readout).

Run:  python3 decomp/skel27/test_obj_gate.py        (cwd = repo root)
"""
import os
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
GATE = os.path.join(HERE, "obj_gate.py")
TARGET = os.path.join(HERE, "..", "..", "iso_extract", "MAIN16.DLL")

SYN_SRC = """; synthetic mangled-grammar probe (ticket 004)
        .286
        EXTRN   @Op1_0113$qnv:FAR
        EXTRN   sSelNoSpeak:NEAR
        PUBLIC  @Op55_0003$qnv
SEGX    SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEGX
        DB 000h, 001h, 002h
@Op55_0003$qnv:
        DB 0B8h
        DW SEG sSelNoSpeak
        call    FAR PTR @Op1_0113$qnv
        DB 0CBh
SEGX    ENDS
        END
"""
# img: 00 01 02 | b8 +2 masked | 9a +4 masked | cb  (12 B)
SYN_TGT = bytes([0x00, 0x01, 0x02, 0xB8, 0x5C, 0x1E,
                 0x9A, 0xFF, 0xFF, 0x00, 0x00, 0xCB])


def build_ne(path, seg, cseg=55, slot=55):
    """Minimal NE with one 512-aligned segment in ordinal `slot`
    (all ne_segment reads; segtab has `cseg` entries, only `slot`'s
    is populated)."""
    hdr = bytearray(1024)
    struct.pack_into("<I", hdr, 0x3C, 0x40)
    hdr[0x40:0x42] = b"NE"
    struct.pack_into("<H", hdr, 0x40 + 0x1C, cseg)
    struct.pack_into("<H", hdr, 0x40 + 0x22, 0x80)  # segtab @ ne+0x80
    hdr[0x40 + 0x32] = 0                            # shift -> 512
    ent = 0x40 + 0x80 + (slot - 1) * 8
    struct.pack_into("<H", hdr, ent, 2)             # sfo = 2 units
    struct.pack_into("<H", hdr, ent + 2, len(seg))
    with open(path, "wb") as f:
        f.write(bytes(hdr))
        f.write(seg)


def run_gate(args):
    return subprocess.run(
        [sys.executable, GATE] + args, capture_output=True, text=True)


def main():
    rc = 0
    tmp = tempfile.mkdtemp(prefix="objgate-test-")
    cell = os.path.join(tmp, "SYN.ASM")
    with open(cell, "w") as f:
        f.write(SYN_SRC)

    # 1. synthetic positive: parse + byte gate + pinning all pass
    ne = os.path.join(tmp, "SYN.DLL")
    build_ne(ne, SYN_TGT)
    r = run_gate(["--target", ne, "--ordinal", "55",
                  "--asm", f"{cell}=0x0000-0x000c"])
    out = r.stdout
    ok = (r.returncode == 0 and "GATED 0 (0 drift bytes)" in out
          and "'@Op55_0003$qnv': '0x0003'" in out
          and "extrns 2: @Op1_0113$qnv, sSelNoSpeak" in out
          and "PINNING FAIL" not in out)
    print(f"[{'PASS' if ok else 'FAIL'}] synthetic mangled cell: "
          f"rc={r.returncode}")
    for ln in out.splitlines():
        if ln.strip().startswith(("decomp/", "    publics", "    extrns",
                                  "GATED", "    GATED", "  SYN")):
            print("      " + ln.strip())
    rc |= 0 if ok else 1

    # 2. pinning negative: label NOT at the named offset
    bad = SYN_SRC.replace("@Op55_0003", "@Op55_0004")
    badcell = os.path.join(tmp, "BAD.ASM")
    with open(badcell, "w") as f:
        f.write(bad)
    r = run_gate(["--target", ne, "--ordinal", "55",
                  "--asm", f"{badcell}=0x0000-0x000c"])
    ok = (r.returncode == 1 and "PINNING FAIL" in r.stdout
          and "NOT GATED" in r.stdout)
    print(f"[{'PASS' if ok else 'FAIL'}] pinning fail negative: "
          f"rc={r.returncode}")
    for ln in r.stdout.splitlines():
        if "PINNING FAIL" in ln:
            print("      " + ln.strip())
    rc |= 0 if ok else 1

    # 3. undefined public negative
    und = SYN_SRC.replace("PUBLIC  @Op55_0003$qnv",
                          "PUBLIC  @NoSuchLabel$qnv")
    undcell = os.path.join(tmp, "UND.ASM")
    with open(undcell, "w") as f:
        f.write(und)
    r = run_gate(["--target", ne, "--ordinal", "55",
                  "--asm", f"{undcell}=0x0000-0x000c"])
    ok = r.returncode != 0 and "PUBLIC '@NoSuchLabel$qnv' is not a label" \
        in r.stderr
    print(f"[{'PASS' if ok else 'FAIL'}] undefined-public negative: "
          f"rc={r.returncode}")
    rc |= 0 if ok else 1

    # 4. the real T3C2FD64 PUBLIC case (+T55C single-public case)
    r = run_gate(["--target", TARGET, "--ordinal", "55",
                  "--segname", "SEG55C",
                  "--asm", f"{HERE}/T55C.ASM=0x0363-0x05ad",
                  "--asm", f"{HERE}/T3C2FD64.ASM=0x3c2f-0x3d64"])
    out = r.stdout
    pins = ["'@Op55_045d$qnv': '0x00fa'",
            "'@Op55_3cb6$qnv': '0x0087'",
            "'@Op55_3cdd$qnv': '0x00ae'",
            "'@Op55_3d4e$qnv': '0x011f'"]
    ok = (r.returncode == 0 and out.count("GATED 0 (0 drift bytes)") == 2
          and all(p in out for p in pins)
          and "PINNING FAIL" not in out)
    print(f"[{'PASS' if ok else 'FAIL'}] T55C+T3C2FD64 restored publics: "
          f"rc={r.returncode}")
    rc |= 0 if ok else 1

    print("GATE-TESTS:", "ALL PASS" if rc == 0 else "FAIL")
    return rc


if __name__ == "__main__":
    sys.exit(main())
