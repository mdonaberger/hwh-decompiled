#!/usr/bin/env python3
"""engine_census.py — the six-voice peak census on the ENGINE (org 2119).

One rig session per (engine-dir, personality): the six census texts
(the standard word set + the pangram sentence) in one speak-loop, PCM
only (no breakpoints), per-utterance WAVs + census.

Usage:
  engine_census.py --dir /tmp/census/engine_win16 --p 19 --name w19 \
      [--out /tmp/census]

Leak recipe (the 1900 readout §6) must be applied BEFORE each session;
this script does NOT kill anything by itself.
"""

import os
import re
import shutil
import socket
import struct
import subprocess
import sys
import time
import fcntl
import wave

REPO = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled"
WINEDBG = "/tmp/b5/Wine Stable.app/Contents/Resources/wine/bin/winedbg"
ENGINE_SRC = os.path.join(REPO, "svtts", "bin")


def _pair(flag):
    for i, a in enumerate(sys.argv):
        if a == flag and i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        if a.startswith(flag + "="):
            return a[len(flag) + 1:]
    return None


TEXTS = [
    ("cafe", "cafe"),
    ("cabana", "cabana"),
    ("hello", "hello"),
    ("fox", "fox"),
    ("banana", "banana"),
    ("pangram", "The quick brown fox jumps over the lazy dog."),
]

DIR = _pair("--dir") or "/tmp/b7/engine"
PID = int(_pair("--p") or 0)
NAME = _pair("--name") or "utt"
OUT = _pair("--out") or "/tmp/census"
TAG = _pair("--tag") or "e"
os.makedirs(OUT, exist_ok=True)


class Dbg:
    def __init__(self, argv, env):
        self.p = subprocess.Popen(
            [WINEDBG] + argv, env=env, cwd=DIR,
            stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT, bufsize=0)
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
                raise RuntimeError("timeout waiting for %r; tail: %r" % (pat, self.buf[-400:]))
            try:
                c = os.read(self.p.stdout.fileno(), 4096)
            except BlockingIOError:
                time.sleep(0.01)
                continue
            if not c:
                raise RuntimeError("winedbg closed waiting for %r; tail: %r" % (pat, self.buf[-400:]))
            self.buf += c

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


def census(ints):
    peak = max((abs(v) for v in ints), default=0)
    wraps = sum(1 for a, b in zip(ints[1:], ints[:-1]) if abs(a - b) > 32768)
    rms = (sum(float(v) * v for v in ints) / len(ints)) ** 0.5 if ints else 0.0
    clip = sum(1 for v in ints if abs(v) >= 32700)
    return peak, wraps, rms, clip


def write_wav(path, pcm, rate):
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(pcm)


def main():
    for f in ("svwebspeak-host.exe", "SVctl32.DLL", "SVENG32.DLL", "Svspan32.dll"):
        dst = os.path.join(DIR, f)
        if not os.path.exists(dst):
            shutil.copyfile(os.path.join(ENGINE_SRC, f), dst)

    env = dict(os.environ)
    env["WINEPREFIX"] = "/tmp/b5/prefix"
    env["WINEDEBUG"] = "-all"

    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()

    argv = [os.path.join(DIR, "svwebspeak-host.exe"),
            "--address", "%s:%d" % (addr, port), "--dir", DIR,
            "--rate", "11025", "--bits", "16"]
    dbg = Dbg(argv, env)
    dbg.until(r"Wine-dbg>", timeout=240)
    dbg.p.stdin.write(b"c\n")
    dbg.p.stdin.flush()

    conn, _ = srv.accept()
    (n,) = struct.unpack("<I", rx_exact(conn, 4))
    init = rx_exact(conn, n)
    rc, rate, bits, langs = struct.unpack_from("<iIII", init, 9)
    print("[host] init rc=%d rate=%d bits=%d langs=0x%x" % (rc, rate, bits, langs))
    if rc != 0:
        dbg.kill()
        raise SystemExit("engine init failed")

    for pid_base, p, v in ((100, 4, PID), (200, 6, 1)):
        body = b"\x01" + struct.pack("<IH", pid_base + 1, 3) + struct.pack("<Hi", p, v)
        conn.sendall(struct.pack("<I", len(body)) + body)

    conn.settimeout(20)
    rows = []
    for slug, text in TEXTS:
        data = text.encode()
        body = (b"\x01" + struct.pack("<IH", 301, 1)
                + struct.pack("<III", 0, 1, len(data)) + data)
        conn.sendall(struct.pack("<I", len(body)) + body)
        print("[host] speak %r (personality %d)" % (text, PID))
        slices = []
        cur = b""
        deadline = time.time() + 120
        try:
            while time.time() < deadline:
                (n,) = struct.unpack("<I", rx_exact(conn, 4))
                body = rx_exact(conn, n)
                if body[0] == 3:
                    evt = struct.unpack_from("<H", body, 1)[0]
                    if evt == 1:
                        cur += body[11:]
                    elif evt == 2:
                        _seq, u = struct.unpack_from("<II", body, 3)
                        slices.append(cur)
                        cur = b""
                        break  # one utterance per census text
        except (TimeoutError, socket.timeout, ConnectionError, struct.error, OSError) as e:
            print("[host] stream issue at %r: %s" % (slug, e))
            break
        pcm = b"".join(slices)
        ints = [struct.unpack_from("<h", pcm, i * 2)[0] for i in range(len(pcm) // 2)]
        peak, wraps, rms, clip = census(ints)
        wav = os.path.join(OUT, "engine%s_pcm_p%02d_%s_%s.wav" % (TAG, PID, NAME, slug))
        write_wav(wav, pcm, rate)
        print("[census %sp%02d %s] %d samples %.2f s peak %d wraps %d rms %.0f clip %d -> %s"
              % (TAG, PID, slug, len(ints), len(ints) / rate, peak, wraps, rms, clip, wav))
        rows.append("%sp%02d %s %d %d %d %.0f" % (TAG, PID, slug, len(ints), peak, wraps, rms))
        time.sleep(0.5)

    print("[summary]")
    for r in rows:
        print("  " + r)
    try:
        body = b"\x01" + struct.pack("<IH", 999, 4)
        conn.sendall(struct.pack("<I", len(body)) + body)
    except OSError:
        pass
    dbg.kill()


if __name__ == "__main__":
    main()
