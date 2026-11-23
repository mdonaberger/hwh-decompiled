#!/usr/bin/env python3
"""dump_mix_trace.py — the DSP accumulator capture at the OUTPUT stage
(org 2119). Breaks at SVctl32 0x1c0068bf (`shl ax,3` — the 11025 16-bit
emit; ax = the PRE-SHIFT mix, the accumulator the ticket calls the pop
site). Per hit records ax; on |ax| >= 4096 (a wrap) dumps the DSP work
ctx key fields (gain accumulator, amplitude dwords, resonator states).

Usage:
  dump_mix_trace.py --text "fox" --p 3 --name w03fox \
      [--dir /tmp/census/engine_win16] [--out /tmp/census] [--maxdump 8]

Output: <out>/mixtrace_<name>.txt (per-sample ax) + the ctx dumps at the
first --maxdump wrap hits + the PCM slice at DONE (census).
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

BP_INIT = 0x1C0063A3
BP_OUT = 0x1C0068C3          # AFTER the main shl ax,3 (pre-stosw): ax = the EMITTED word (wrapped); one hit per 11025/16 sample
CTX_FIELDS = [
    ("gain_acc_hi", 0x27E, 2), ("gain_delta_hi", 0x282, 2),
    ("amp5_acc_hi", 0x29E, 2), ("amp5_delta_hi", 0x2A2, 2),
    ("amp6_acc_hi", 0x2A6, 2), ("amp6_delta_hi", 0x2AA, 2),
    ("diff_prev_hi", 0x2B2, 2), ("out_prev", 0x2B4, 2),
    ("pitchacc", 0x27C, 4),
]
RES_BASES = [0x1B6, 0x1CA, 0x1DE, 0x1F2, 0x206, 0x21A, 0x22E, 0x242, 0x256]


def _pair(flag):
    for i, a in enumerate(sys.argv):
        if a == flag and i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        if a.startswith(flag + "="):
            return a[len(flag) + 1:]
    return None


TEXT = _pair("--text") or "fox"
PID = int(_pair("--p") or 0)
NAME = _pair("--name") or "utt"
DIR = _pair("--dir") or "/tmp/census/engine_win16"
OUT = _pair("--out") or "/tmp/census"
MAXDUMP = int(_pair("--maxdump") or 8)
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

    def word(self, addr):
        d = self.x(addr)
        return struct.unpack("<h", struct.pack("<I", d)[:2])[0]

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
    print("[dbg] set:", dbg.cmd("set $CanDeferOnBPByAddr=1")[:40])
    print("[dbg] break:", " | ".join(dbg.cmd("break *0x%x" % 0x1C0063A3).splitlines()))
    dbg.p.stdin.write(b"c\n")
    dbg.p.stdin.flush()

    conn, _ = srv.accept()
    (n,) = struct.unpack("<I", rx_exact(conn, 4))
    init = rx_exact(conn, n)
    rc, rate, bits, langs = struct.unpack_from("<iIII", init, 9)
    print("[host] init rc=%d rate=%d bits=%d langs=0x%x" % (rc, rate, bits, langs))
    if rc != 0:
        raise SystemExit("engine init failed")

    for pid_base, p, v in ((100, 4, PID), (200, 6, 1)):
        body = b"\x01" + struct.pack("<IH", pid_base + 1, 3) + struct.pack("<Hi", p, v)
        conn.sendall(struct.pack("<I", len(body)) + body)
    data = TEXT.encode()
    body = (b"\x01" + struct.pack("<IH", 301, 1)
            + struct.pack("<III", 0, 1, len(data)) + data)
    conn.sendall(struct.pack("<I", len(body)) + body)
    print("[host] speak %r (personality %d)" % (TEXT, PID))

    # wait for a stop whose EIP is the utterance-init bp (the deferred
    # bp resolves when SVctl32 loads; early stops are loader noise)
    ebx = None
    for _ in range(12):
        dbg.until(r"Stopped on breakpoint", timeout=240)
        dbg.until(r"Wine-dbg>", timeout=60)
        regs = dbg.cmd("info reg")
        m = re.search(r"EIP:([0-9A-Fa-f]{8})", regs) or re.search(
            r"[Ee][Ii][Pp][ :]*([0-9A-Fa-f]{8})", regs)
        eip = int(m.group(1), 16) if m else 0
        m = re.search(r"EBX:([0-9A-Fa-f]{8})", regs)
        cand = int(m.group(1), 16) if m else 0
        print("[stop] eip=0x%08x ebx=0x%08x" % (eip, cand))
        if eip == BP_INIT and cand:
            ebx = cand
            break
        dbg.p.stdin.write(b"c\n")
        dbg.p.stdin.flush()
    if ebx is None:
        dbg.kill()
        raise SystemExit("never stopped at the utterance-init bp")
    dbg.cmd("del break 1")
    dbg.cmd("break *0x%x" % BP_OUT)
    dbg.p.stdin.write(b"c\n")
    dbg.p.stdin.flush()

    trace = []
    dumps = []
    ndump = 0
    hits = 0
    deadline = time.time() + 900
    cur = b""
    done = False
    while time.time() < deadline and not done:
        try:
            dbg.until(r"Stopped on breakpoint", timeout=30)
            dbg.until(r"Wine-dbg>", timeout=30)
        except RuntimeError:
            break  # utterance finished (no more bp hits)
        regs = dbg.cmd("info reg")
        m = re.search(r"EAX:([0-9A-Fa-f]{8})", regs)
        ax = struct.unpack("<h", struct.pack("<I", int(m.group(1), 16))[:2])[0]
        trace.append(ax)
        hits += 1
        if abs(ax) >= 32000 and ndump < MAXDUMP:
            fields = {k: dbg.word(ebx + off) for k, off, _w in CTX_FIELDS}
            res = {}
            for rb in RES_BASES:
                res["%04x" % rb] = {
                    "y1": dbg.word(ebx + rb), "y2": dbg.word(ebx + rb + 2),
                    "a1": dbg.word(ebx + rb + 6), "a2": dbg.word(ebx + rb + 0xE),
                }
            dumps.append({"sample": hits - 1, "ax": ax, "fields": fields, "res": res})
            ndump += 1
            print("[wrap] sample %d ax %d" % (hits - 1, ax))
            for k, _off, _w in CTX_FIELDS:
                print("    %s = %d" % (k, fields[k]))
        dbg.p.stdin.write(b"c\n")
        dbg.p.stdin.flush()
        # collect PCM concurrently
        conn.settimeout(0)
        try:
            while True:
                (n,) = struct.unpack("<I", rx_exact(conn, 4))
                body = rx_exact(conn, n)
                if body[0] == 3:
                    evt = struct.unpack_from("<H", body, 1)[0]
                    if evt == 1:
                        cur += body[11:]
                    elif evt == 2:
                        done = True
                        break
        except (TimeoutError, socket.timeout):
            pass
        except (ConnectionError, struct.error, OSError) as e:
            print("[host] stream end: %s" % e)
            break

    print("[trace] %d hits (ax samples), %d wrap dumps" % (hits, ndump))
    with open(os.path.join(OUT, "mixtrace_%s.txt" % NAME), "w") as fh:
        fh.write("sample ax\n")
        for i, ax in enumerate(trace):
            fh.write("%d %d\n" % (i, ax))
    with open(os.path.join(OUT, "mixdump_%s.json" % NAME), "w") as fh:
        import json
        json.dump({"ebx": ebx, "bp": "0x1c0068c3 (after shl ax,3, the emitted word)",
                   "text": TEXT, "pid": PID, "dumps": dumps}, fh, indent=1)
    ints = [struct.unpack_from("<h", cur, i * 2)[0] for i in range(len(cur) // 2)]
    if ints:
        peak = max(abs(v) for v in ints)
        wraps = sum(1 for a, b in zip(ints[1:], ints[:-1]) if abs(a - b) > 32768)
        print("[census] %d samples peak %d wraps %d" % (len(ints), peak, wraps))
        with wave.open(os.path.join(OUT, "mixtrace_%s.wav" % NAME), "wb") as w:
            w.setnchannels(1); w.setsampwidth(2); w.setframerate(rate)
            w.writeframes(cur)
    try:
        body = b"\x01" + struct.pack("<IH", 999, 4)
        conn.sendall(struct.pack("<I", len(body)) + body)
    except OSError:
        pass
    dbg.kill()


if __name__ == "__main__":
    main()
