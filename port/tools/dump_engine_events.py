#!/usr/bin/env python3
"""dump_engine_events.py — regenerate the engine event-table dumps the
hwh-tts ignored suite reads (round 113).

WHAT THIS REPRODUCES
  The 20261104-2119 rig (tests/fixtures/engine-captures/peak-census/
  engine_capture.py, the /tmp/b7 dump_events.py ancestor) drove the REAL
  1997 engine — svwebspeak-host.exe + SVctl32.DLL under wine — and dumped
  the fn+0x08-built event table at the utterance-init breakpoint:

    winedbg <host.exe> --address ... --dir ... --rate 11025 --bits 16
    set $CanDeferOnBPByAddr=1 ; break *0x1C0063A3
    per utterance: EBX -> ctx=dump(EBX,0x140); table=*(_ <ctx+0xFA)
    dump extent = 0x20*(4+ring Σframes)+8  (cap 16384)
    trim at first b"\\xff\\xff\\xff", rounded DOWN to a 0x20 multiple

  Output naming follows the tests' hardcoded reader path
  (crates/hwh-tts/src/sv/ctl.rs): /tmp/b7/engine_events_p{pid:02}_{word}.bin
  for pid 0..19 x {cafe,cabana,hello,fox,banana} — the same 100 utterances
  the frozen svref/svwin reference WAVs render (manifest.json).

SIMPLIFICATIONS vs the 2119 rig (documented, evidence-neutral here)
  * The ring walk exists only to size the dump; a short word's table is
    <= 0x1400 bytes (extent for banana ≈ 0x7C8, Choir-Boy-slowed ≈ 0x1200),
    so a fixed 0x3000 read with the same ffffff trim is a superset for
    every utterance this tool emits. Only the 5-word set is supported.
  * Ring/arena/PCM side dumps dropped (the suite reads none of them);
    PCM is still VALIDATED against svref/svwin/manifest.json per
    utterance — a length mismatch aborts the run.

USAGE
  python3 dump_engine_events.py [--pids 0,1,...] [--words a,b,c]
Defaults: the PINNED Gcenx wine-stable 11.0 build at /tmp/b5 (download:
the URL + sha256 in tests/fixtures/engine-captures/PROVENANCE.md) — the
WINE-BUILD LAW below makes it the only build that reproduces the frozen
w1c/w1e class; absent it, CrossOver wine with an explicit warning (all
rendered fields stay byte-exact either way). Personality param (4, pid)
and language param (6, 1) exactly as the 2119 rig sent them.
"""
import argparse
import json
import os
import re
import shutil
import socket
import struct
import subprocess
import sys
import time

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
ENGINE_SRC = os.path.join(REPO, "svtts", "bin")
SVREF_MANIFEST = os.path.join(REPO, "svref", "svwin", "manifest.json")
BP_INIT = 0x1C0063A3          # SVctl32 utterance-init (engine_capture.py)
DUMP_BYTES = 0x3000           # superset of every 5-word extent (header)
WORDS = ("cafe", "cabana", "hello", "fox", "banana")
WINEDBG_DEFAULT = ("/tmp/b5/Wine Stable.app/Contents/Resources/wine"
                   "/bin/winedbg")
CROSSOVER_WINEDBG = ("/Applications/CrossOver.app/Contents/SharedSupport"
                     "/CrossOver/lib/wine/i386-windows/winedbg.exe")
WINELOADER_DEFAULT = ("/Applications/CrossOver.app/Contents/SharedSupport"
                      "/CrossOver/bin/wineloader")


class Dbg:
    """Interactive winedbg over pipes (the 2119 rig's Dbg, multi-dword x)."""

    def __init__(self, loader, winedbg, argv, env, cwd):
        # CrossOver's winedbg is a PE -> launch via wineloader; the Gcenx
        # tarball's is a Mach-O unix binary -> spawn directly (the 2119
        # rig's exact launch shape).
        direct = open(winedbg, "rb").read(2) != b"MZ"
        cmd = [winedbg] + argv if direct else [loader, winedbg] + argv
        self.p = subprocess.Popen(
            cmd, env=env, cwd=cwd,
            stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT, bufsize=0)
        import fcntl
        fcntl.fcntl(self.p.stdout.fileno(), fcntl.F_SETFL, os.O_NONBLOCK)
        self.buf = b""

    def until(self, pat, timeout=240):
        rx = re.compile(pat.encode())
        deadline = time.time() + timeout
        while True:
            m = rx.search(self.buf)
            if m:
                out = self.buf[:m.end()]
                self.buf = self.buf[m.end():]
                return out.decode(errors="replace")
            if time.time() > deadline:
                raise RuntimeError("timeout waiting for %r; tail: %r"
                                   % (pat, self.buf[-400:]))
            try:
                c = os.read(self.p.stdout.fileno(), 4096)
            except BlockingIOError:
                time.sleep(0.01)
                continue
            if not c:
                raise RuntimeError("winedbg closed waiting for %r; tail: %r"
                                   % (pat, self.buf[-400:]))
            self.buf += c

    def cmd(self, line, timeout=240):
        self.p.stdin.write(line.encode() + b"\n")
        self.p.stdin.flush()
        return self.until(r"Wine-dbg>", timeout).strip()

    def x(self, addr):
        out = self.cmd("x 0x%x" % addr)
        m = re.fullmatch(r"([0-9A-Fa-f]{8})", out.splitlines()[0].strip())
        if not m:
            raise RuntimeError("x 0x%x -> %r" % (addr, out[:200]))
        return int(m.group(1), 16)

    def dump(self, addr, nbytes):
        """Multi-dword `x/Nx` (8192 dwords/utterance max -> a few cmds)."""
        out = b""
        while len(out) < nbytes:
            n = min(1024, (nbytes - len(out) + 3) // 4)
            txt = self.cmd("x/%dx 0x%x" % (n, addr + len(out)))
            words = re.findall(r"\b([0-9A-Fa-f]{8})\b", txt)
            # first 8-hex token may be the address column; align by parity
            if len(words) % 2 == 1 and len(words) > n:
                words = words[1:]
            if len(words) < n:
                raise RuntimeError("x/%dx 0x%x -> %d words (%r...)"
                                   % (n, addr, len(words), txt[:120]))
            out += b"".join(int(w, 16).to_bytes(4, "little") for w in words[:n])
        return out[:nbytes]

    def cont(self):
        self.p.stdin.write(b"c\n")
        self.p.stdin.flush()

    def kill(self):
        try:
            self.p.stdin.write(b"quit\n")
            self.p.stdin.flush()
        except OSError:
            pass
        time.sleep(0.3)
        try:
            self.p.kill()
        except OSError:
            pass


def rx_exact(s, n):
    buf = b""
    while len(buf) < n:
        c = s.recv(n - len(buf))
        if not c:
            raise ConnectionError("host closed")
        buf += c
    return buf


def speak_wire(msg_id, data):
    body = b"\x01" + struct.pack("<IH", msg_id, 1) \
        + struct.pack("<III", 0, 1, len(data)) + data
    return struct.pack("<I", len(body)) + body


def param_wire(msg_id, param, value):
    body = b"\x01" + struct.pack("<IH", msg_id, 3) \
        + struct.pack("<Hi", param, value)
    return struct.pack("<I", len(body)) + body


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pids", default=",".join(str(i) for i in range(20)))
    ap.add_argument("--winedbg", default=None)
    ap.add_argument("--words", default=",".join(WORDS))
    ap.add_argument("--out", default="/tmp/b7")
    ap.add_argument("--loader", default=WINELOADER_DEFAULT)
    ap.add_argument("--prefix", default=None)
    ap.add_argument("--engine-dir", default="/tmp/b7/engine_win16")
    a = ap.parse_args()
    if a.winedbg is None:
        # WINE-BUILD LAW (round 113): w1c/w1e are fn08-unwritten stack
        # bytes whose content depends on the WINE BUILD. Only the pinned
        # Gcenx wine-stable 11.0 tarball (sha256 in fixtures
        # engine-captures/PROVENANCE.md) reproduces the frozen class
        # (w1c=0, w1e=0x20*(4+Σ)+8) — 9/9 vendored tables byte-exact.
        # CrossOver wine renders every LAW field byte-exact but leaves
        # different garbage at 0x1c..0x20.
        if os.path.exists(WINEDBG_DEFAULT):
            a.winedbg = WINEDBG_DEFAULT
        else:
            a.winedbg = CROSSOVER_WINEDBG
            print("[warn] pinned Gcenx winedbg absent; using CrossOver —"
                  " w1c/w1e bytes will DIVERGE from the frozen class"
                  " (all rendered fields stay byte-exact)")
    pids = [int(p) for p in a.pids.split(",")]
    words = a.words.split(",")
    if a.prefix is None:
        # a prefix built by a different wine build is a footgun — pair
        # each build with its own prefix
        a.prefix = (os.path.expanduser("~/.wb5") if a.winedbg == WINEDBG_DEFAULT
                    else os.path.expanduser("~/.wprobe"))
    os.makedirs(a.out, exist_ok=True)
    engine_dir = os.path.abspath(a.engine_dir)
    os.makedirs(engine_dir, exist_ok=True)
    for f in ("svwebspeak-host.exe", "SVctl32.DLL", "SVENG32.DLL",
              "Svspan32.dll"):
        dst = os.path.join(engine_dir, f)
        if not os.path.exists(dst):
            shutil.copyfile(os.path.join(ENGINE_SRC, f), dst)

    manifest = json.load(open(SVREF_MANIFEST))
    want_pcm = {("%02d" % f["personality"], f["word"]): f["pcm_bytes"]
                for f in manifest["files"].values()}
    voices = {("%02d" % f["personality"]): f["voice"]
              for f in manifest["files"].values()}

    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")

    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()

    argv = [os.path.join(engine_dir, "svwebspeak-host.exe"),
            "--address", "%s:%d" % (addr, port), "--dir", win_dir,
            "--rate", "11025", "--bits", "16"]
    dbg = Dbg(a.loader, a.winedbg, argv, env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    print("[dbg] break:", " | ".join(dbg.cmd("break *0x%x" % BP_INIT)
                                     .splitlines()))
    dbg.cont()

    srv.settimeout(300)
    conn, _ = srv.accept()
    (n,) = struct.unpack("<I", rx_exact(conn, 4))
    init = rx_exact(conn, n)
    rc, rate, bits, langs = struct.unpack_from("<iIII", init, 9)
    print("[host] init rc=%d rate=%d bits=%d langs=0x%x" % (rc, rate, bits, langs))
    if rc != 0:
        raise SystemExit("engine init failed rc=%d" % rc)
    conn.settimeout(60)

    msg = 100
    ok = bad = 0
    for pid in pids:
        # personality + language, exactly as the 2119 rig sent them
        msg += 1
        conn.sendall(param_wire(msg, 4, pid))
        msg += 1
        conn.sendall(param_wire(msg, 6, 1))
        for word in words:
            key = ("%02d" % pid, word)
            out_path = os.path.join(a.out, "engine_events_p%s_%s.bin" % key)
            conn.sendall(speak_wire(msg + 1, word.encode()))
            msg += 1
            try:
                dbg.until(r"Stopped on breakpoint", timeout=120)
                dbg.until(r"Wine-dbg>", timeout=60)
            except RuntimeError as e:
                print("[dbg] no bp hit p%02d %r: %s" % (pid, word, e))
                return 1
            regs = dbg.cmd("info reg")
            m = re.search(r"EBX:([0-9A-Fa-f]{8})", regs)
            if not m:
                print("[dbg] no EBX p%02d %r" % (pid, word))
                return 1
            table_ptr = dbg.x(int(m.group(1), 16) + 0xFA)
            blob = dbg.dump(table_ptr, DUMP_BYTES)
            term = blob.find(b"\xff\xff\xff")
            end = term if term >= 0 else len(blob)
            end -= end % 0x20
            with open(out_path, "wb") as fh:
                fh.write(blob[:end])
            # release the engine FIRST — PCM cannot stream while it sits
            # stopped at the bp (the 2119 rig's utt_dumps -> cont order)
            dbg.cont()
            # collect PCM; validate length against the frozen manifest
            pcm = b""
            while True:
                (n,) = struct.unpack("<I", rx_exact(conn, 4))
                body = rx_exact(conn, n)
                if body[0] == 3:
                    evt = struct.unpack_from("<H", body, 1)[0]
                    if evt == 1:
                        pcm += body[11:]
                    elif evt == 2:
                        break
            want = want_pcm.get(key)
            if want is None:
                # sentence captures (jrich & friends) have no manifest
                # row — not counted either way
                print("p%02d %-24r: %3d events, pcm %d (no manifest row —"
                      " sentence capture)" % (pid, word, end // 0x20, len(pcm)))
            else:
                mark = "ok" if want == len(pcm) else "MISMATCH want %s" % want
                if want == len(pcm):
                    ok += 1
                else:
                    bad += 1
                print("p%02d %-7s (%s): %3d events, pcm %d %s"
                      % (pid, word, voices.get(key[0], "?"), end // 0x20,
                         len(pcm), mark))
    conn.close()
    dbg.kill()
    print("done: %d ok, %d mismatch" % (ok, bad))
    return 0 if bad == 0 else 2


if __name__ == "__main__":
    sys.exit(main())
