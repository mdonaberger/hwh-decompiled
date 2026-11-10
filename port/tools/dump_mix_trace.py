#!/usr/bin/env python3
"""dump_mix_trace.py (round 120) — the engine's per-sample emitted words
at the output stage, for N utterances in ONE process.

WHY: the round-118 live capture (one utterance, fresh process) gave
7074 samples for p00 banana while the svref B5 reference (100 utterances
in one session) gives 7227 — and the PORT matches the live trace
byte-exactly. The engine's own two renders disagree, so something
carries across utterances. This tool captures the trace of EVERY
utterance in one session: if utterance 1 differs from utterance 2, the
engine carries render state (and the frozen references — rendered after
99 prior utterances — are not reproducible utterance-for-utterance).

  python3 dump_mix_trace.py --text banana --repeat 3

The per-utterance traces land as mixtrace_<name>[_uN].txt ("sample ax"
then one "index value" per emitted word).
"""
import os
import re
import socket
import struct
import subprocess
import sys
import time

ENGINE_DIR = "/tmp/b7/engine_win16"
WINEDBG = "/tmp/b5/Wine Stable.app/Contents/Resources/wine/bin/winedbg"
BP_INIT = 0x1C0063A3
BP_OUT = 0x1C0068C3


def pair(flag, default=None):
    for i, a in enumerate(sys.argv):
        if a == flag and i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        if a.startswith(flag + "="):
            return a[len(flag) + 1:]
    return default


TEXT = pair("--text", "banana")
PID = int(pair("--p", 0))
NAME = pair("--name", "utt")
OUT = pair("--out", "/tmp/census")
REPEAT = int(pair("--repeat", 1))
os.makedirs(OUT, exist_ok=True)


class Dbg:
    def __init__(self, argv, env):
        self.p = subprocess.Popen(
            [WINEDBG] + argv, env=env, cwd=ENGINE_DIR,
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
                                   % (pat, self.buf[-200:]))
            try:
                c = os.read(self.p.stdout.fileno(), 4096)
            except BlockingIOError:
                time.sleep(0.01)
                continue
            if not c:
                raise RuntimeError("winedbg closed; tail: %r" % self.buf[-200:])
            self.buf += c

    def cmd(self, line, timeout=240):
        self.p.stdin.write(line.encode() + b"\n")
        self.p.stdin.flush()
        return self.until(r"Wine-dbg>", timeout).strip()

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


def main():
    env = dict(os.environ)
    env["WINEPREFIX"] = os.path.expanduser("~/.wb5")
    env["WINEDEBUG"] = "-all"
    env["WINEDLLOVERRIDES"] = "mscoree,mshtml="

    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()

    dbg = Dbg([os.path.join(ENGINE_DIR, "svwebspeak-host.exe"),
               "--address", "%s:%d" % (addr, port),
               "--dir", "Z:" + ENGINE_DIR.replace("/", "\\"),
               "--rate", "11025", "--bits", "16"], env)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")

    conn, _ = srv.accept()
    conn.settimeout(120)
    rx_exact(conn, struct.unpack("<I", rx_exact(conn, 4))[0])  # init
    msg = 100

    def send(cmd, payload=b""):
        nonlocal msg
        msg += 1
        body = b"\x01" + struct.pack("<IH", msg, cmd) + payload
        conn.sendall(struct.pack("<I", len(body)) + body)

    send(3, struct.pack("<Hi", 4, PID))   # personality
    send(3, struct.pack("<Hi", 6, 1))     # language

    data = TEXT.encode()
    traces = []
    for utt in range(1, REPEAT + 1):
        send(1, struct.pack("<III", 0, utt, len(data)) + data)
        # the utterance-init bp (deferred: resolves when SVctl32 loads)
        for _ in range(12):
            dbg.until(r"Stopped on breakpoint", timeout=240)
            dbg.until(r"Wine-dbg>", timeout=60)
            regs = dbg.cmd("info reg")
            m = re.search(r"EIP:([0-9A-Fa-f]{8})", regs) or re.search(
                r"[Ee][Ii][Pp][ :]*([0-9A-Fa-f]{8})", regs)
            if m and int(m.group(1), 16) == BP_INIT:
                break
            dbg.cont()
        dbg.cmd("del break 1")
        dbg.cmd("break *0x%x" % BP_OUT)
        dbg.cont()
        trace = []
        deadline = time.time() + 2400
        while time.time() < deadline:
            try:
                dbg.until(r"Stopped on breakpoint", timeout=60)
                dbg.until(r"Wine-dbg>", timeout=60)
            except RuntimeError:
                break
            regs = dbg.cmd("info reg")
            m = re.search(r"EAX:([0-9A-Fa-f]{8})", regs)
            ax = struct.unpack("<h", struct.pack("<I", int(m.group(1), 16))[:2])[0]
            trace.append(ax)
            dbg.cont()
            # drain the PCM (non-blocking; EAGAIN is normal)
            conn.settimeout(0)
            try:
                while True:
                    body = rx_exact(conn, struct.unpack(
                        "<I", rx_exact(conn, 4))[0])
                    if body[0] == 3 and struct.unpack_from("<H", body, 1)[0] == 2:
                        break
            except (TimeoutError, socket.timeout, BlockingIOError):
                pass
            except (ConnectionError, struct.error, OSError):
                break
            conn.settimeout(120)
        traces.append(trace)
        print("[utt %d] %d emitted words" % (utt, len(trace)), flush=True)

    for i, tr in enumerate(traces):
        fn = os.path.join(OUT, "mixtrace_%s.txt" % NAME if len(traces) == 1
                          else os.path.join(OUT, "mixtrace_%s_u%d.txt" % (NAME, i + 1)))
        with open(fn, "w") as fh:
            fh.write("sample ax\n")
            for j, ax in enumerate(tr):
                fh.write("%d %d\n" % (j, ax))
        print("wrote %s (%d words)" % (fn, len(tr)))
    try:
        send(4)
    except OSError:
        pass
    conn.close()
    dbg.kill()
    return 0


if __name__ == "__main__":
    sys.exit(main())
