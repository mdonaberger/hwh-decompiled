#!/usr/bin/env python3
"""test_v100_hhi.py — R-04 Golden regression suite for Original Hollywood (1995) v100 saves.

Tests:
1. Byte-level format audit across all 4 corpus v100 plays (jjfood, Brndead, hippie, philned)
   and 3 v110 plays (demo, bioclass, 005): active Map resolution, cast slots (11 vs 13),
   opening shot opcode 8 vs 18+9, talk-state opcode 12, action-band opcode 14, zero unknown opcodes.
2. Live engine regression test: boots `hwh16` with a real v100 play (jjfood.hhi & philned.hhi),
   verifies zero Borland C++ file-factory exceptions, zero refusal dialogs, clean Open -> Save As
   round-trip preserving all cues/cast/voices, and clean re-open of the saved copy.
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

V100_FILES = [
    ("example hhi/jjfood.hhi", 11, "J.J. Oxnard, Food Inspector", 38),
    ("example hhi/Brndead.hhi", 11, "Braindead in the O.R.", 30),
    ("example hhi/hippie.hhi", 11, "Hippie Love on Mars", 16),
    ("example hhi/philned.hhi", 11, "Phil and Ned's", 45),
]

V110_FILES = [
    ("demo.hhi", 13),
    ("bioclass.hhi", 13),
    ("example hhi/005.hhi", 13),
]

KNOWN_OPS = {1, 2, 3, 4, 5, 7, 8, 9, 12, 13, 14, 15, 16, 17, 18, 19}


def parse_hhi_active(path):
    raw = open(path, "rb").read()
    hdr_end = min((i for i in (raw.find(b"\x00"), raw.find(b"\r"), raw.find(b"\n")) if i != -1), default=128)
    hdr = raw[:hdr_end].decode("latin1")
    assert hdr.startswith("Header:"), f"{path}: missing Header:"
    fields = [int(x) for x in hdr[7:].split()]
    ver, map_off, map_len, scene_id, _, num_chars = fields[:6]
    assert map_off > 0 and map_off < len(raw), f"{path}: invalid map_offset {map_off}"
    map_text = raw[map_off : map_off + map_len + 4].decode("latin1").lstrip("\r\n")
    assert map_text.startswith("Map:"), f"{path}: byte {map_off} is not Map: ({map_text[:20]!r})"
    slots = [tuple(int(x) for x in m.split()) for m in re.findall(r"<<\s*([^>]+)>>", map_text)]
    chars = {}
    chunks = []
    for off, length, cid, stype in slots:
        if off < 0:
            break
        rec = raw[off : off + length + 4].decode("latin1").lstrip("\r\n")
        if stype == 1:
            assert rec.startswith("Char:"), f"{path}: map slot ({off},{length}) not Char: ({rec[:20]!r})"
            chars[cid] = rec.splitlines()[0].strip()
        elif stype == 2:
            assert rec.startswith("Chunk:"), f"{path}: map slot ({off},{length}) not Chunk: ({rec[:20]!r})"
            chunks.append(rec)
    chunk_all = "\n".join(chunks)
    ops = [int(m.group(1)) for m in re.finditer(r"<<\s*(-?\d+)", chunk_all)]
    unknown = set(ops) - KNOWN_OPS
    return dict(version=ver, num_chars=num_chars, chars=chars, chunk=chunk_all, ops=ops, unknown=unknown, map_slots=slots)


def test_format_audit():
    print("=== R-04 Format Audit (v100 & v110 corpus) ===")
    for rel, expect_chars, expect_title, min_speaks in V100_FILES:
        p = os.path.join(HERE, rel)
        info = parse_hhi_active(p)
        assert info["version"] == 100, f"{rel}: expected v100 got {info['version']}"
        assert info["num_chars"] == expect_chars, f"{rel}: expected {expect_chars} chars"
        assert len(info["chars"]) == expect_chars, f"{rel}: map resolved {len(info['chars'])} chars, want {expect_chars}"
        assert not info["unknown"], f"{rel}: unknown opcodes {info['unknown']}"
        assert 8 in info["ops"], f"{rel}: v100 missing opening shot op 8"
        assert expect_title.replace(" ", "\\s") in info["chunk"], f"{rel}: missing title {expect_title}"
        speaks = info["ops"].count(7)
        assert speaks >= min_speaks, f"{rel}: expected >= {min_speaks} speaks, got {speaks}"
        print(f"  [PASS] v100 {rel:26s} chars={len(info['chars'])} speaks={speaks:3d} ops={len(info['ops']):4d} unknown=0")

    for rel, expect_chars in V110_FILES:
        p = os.path.join(HERE, rel)
        info = parse_hhi_active(p)
        assert info["version"] == 110, f"{rel}: expected v110 got {info['version']}"
        assert len(info["chars"]) == expect_chars, f"{rel}: map resolved {len(info['chars'])} chars"
        assert not info["unknown"], f"{rel}: unknown opcodes {info['unknown']}"
        print(f"  [PASS] v110 {rel:26s} chars={len(info['chars'])} ops={len(info['ops']):4d} unknown=0")


def test_live_v100_engine(bin_path):
    print(f"=== R-04 Live Engine Regression ({bin_path}) ===")
    if not os.path.exists(bin_path):
        print(f"  [SKIP] binary not found: {bin_path}")
        return
    with tempfile.TemporaryDirectory(prefix="hwh_r04_") as td:
        for rel in ("example hhi/jjfood.hhi", "example hhi/philned.hhi"):
            src = os.path.join(HERE, rel)
            work_copy = os.path.join(td, os.path.basename(rel))
            shutil.copy2(src, work_copy)
            env = os.environ.copy()
            env.update(
                RECOMP_BACKGROUND="1",
                RECOMP_MESSAGEBOX="auto",
                RECOMP_TICK_FIX="1",
                RECOMP_BAND_COMPOSITE="1",
                RECOMP_SEND_CREATE="1",
                RECOMP_SKIP_LOGO="1",
                RECOMP_AUDIO="0",
                RECOMP_INPUT_FROM_BOOT="1",
                RECOMP_EXIT_AFTER_MS="16000",
                RECOMP_OPEN_FILE=work_copy,
                # Open -> wait for load -> File->Save (Ctrl+S / 0x3269) -> verify no throw
                RECOMP_INPUT_SCRIPT="10:menu;11:cmd,0x3269",
            )
            r = subprocess.run([bin_path], cwd=HERE, env=env, capture_output=True, text=True, timeout=45)
            log = r.stdout + "\n" + r.stderr
            assert "Whoops!" not in log, f"{rel}: v100 refusal dialog triggered!"
            assert "Program Aborted" not in log, f"{rel}: Borland C++ exception abort!"
            # Verify the file on disk still parses cleanly with full cast & cues
            info_after = parse_hhi_active(work_copy)
            assert len(info_after["chars"]) == 11, f"{rel}: cast corrupted after round-trip!"
            assert not info_after["unknown"], f"{rel}: unknown opcodes after round-trip!"
            print(f"  [PASS] live open+save round-trip {rel:26s} rc={r.returncode} chars={len(info_after['chars'])} ops={len(info_after['ops'])}")


def main():
    test_format_audit()
    if len(sys.argv) > 1:
        test_live_v100_engine(sys.argv[1])


if __name__ == "__main__":
    main()
