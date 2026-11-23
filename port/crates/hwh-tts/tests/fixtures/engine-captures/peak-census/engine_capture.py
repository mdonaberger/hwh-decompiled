#!/usr/bin/env python3
"""engine_capture.py — bp-mode engine captures for the peak census
(org 2119): per-utterance ring + events + arena + PCM + census, several
texts in ONE rig session (bp fires at each utterance init).

Usage:
  engine_capture.py --dir <engine-dir> --p <pid> --name <slug> \
      [--out /tmp/census] [--texts "a|b|c"]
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
CTX_BYTES = 0x140


def _pair(flag):
    for i, a in enumerate(sys.argv):
        if a == flag and i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        if a.startswith(flag + "="):
            return a[len(flag) + 1:]
    return None


TEXTS = (_pair("--texts") or "cafe|cabana|hello|fox|banana|The quick brown fox jumps over the lazy dog.").split("|")
DIR = _pair("--dir") or "/tmp/census/engine_win16"
PID = int(_pair("--p") or 0)
NAME = _pair("--name") or "utt"
OUT = _pair("--out") or "/tmp/census"
TAG = _pair("--tag") or "w"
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

    def dump(self, addr, nbytes):
        dwords = [self.x(addr + 4 * i) for i in range((nbytes + 3) // 4)]
        return b"".join(d.to_bytes(4, "little") for d in dwords)[:nbytes]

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


def utt_dumps(dbg, tag, slug):
    """At a stopped utterance-init bp: ring + arena state + event table."""
    regs = ""
    for _ in range(3):
        regs = dbg.cmd("info reg")
        if re.search(r"[Ee][Bb][Xx][ :]*[0-9A-Fa-f]{8}", regs):
            break
        dbg.p.stdin.write(b"c\n")
        dbg.p.stdin.flush()
        dbg.until(r"Stopped on breakpoint", timeout=90)
        dbg.until(r"Wine-dbg>", timeout=60)
    m = re.search(r"EBX:([0-9A-Fa-f]{8})", regs)
    ebx = int(m.group(1), 16)
    ctx = dbg.dump(ebx, CTX_BYTES)
    class_word = struct.unpack_from("<H", ctx, 0xE)[0]
    n_arena = struct.unpack_from("<H", ctx, 0xC2)[0]
    cursors = {k: struct.unpack_from("<I", ctx, o)[0]
               for k, o in (("c8", 0xC8), ("cc", 0xCC), ("d0", 0xD0), ("d4", 0xD4),
                            ("d8", 0xD8), ("dc", 0xDC), ("e0", 0xE0), ("e4", 0xE4))}
    print("[utt %s] ebx=0x%x class %d n %d" % (tag, ebx, class_word, n_arena))

    w_rm2 = struct.unpack_from("<I", ctx, 0x20)[0]
    base = (w_rm2 - 0x800) & ~3
    ring = dbg.dump(base, 2048 * 4)
    anchor = w_rm2 - base

    def rec_at(off):
        return (struct.unpack_from("<H", ring, off + 0x0C)[0],
                struct.unpack_from("<H", ring, off + 0x0E)[0],
                struct.unpack_from("<H", ring, off + 0x10)[0],
                struct.unpack_from("<I", ring, off + 0x12)[0],
                struct.unpack_from("<H", ring, off + 0x16)[0])

    def sane(off):
        code, dur, _s, _c, _f = rec_at(off)
        return code <= 0x6F and dur <= 4000

    start = anchor
    while start - 0x1A >= 0 and sane(start - 0x1A):
        start -= 0x1A
    records = []
    off = start
    total_frames = 0
    while off + 0x1A <= len(ring):
        code, dur, stress, cctx, rflags = rec_at(off)
        if code == 0xFF:
            break
        records.append((code, dur, stress, cctx, rflags))
        total_frames += (dur + 4) >> 3
        off += 0x1A
    print("[utt %s] ring: %d records, Σframes %d" % (tag, len(records), total_frames))
    with open(os.path.join(OUT, "engine%s_ring_%s_%s.bin" % (TAG, slug, tag)), "wb") as fh:
        fh.write(ring[start:off])

    extent = 0x20 * (4 + total_frames) + 8
    table_ptr = struct.unpack_from("<I", ctx, 0xFA)[0]
    blob = dbg.dump(table_ptr, min(extent + 0x800, 16384))
    term = blob.find(b"\xff\xff\xff")
    end = term if term >= 0 else len(blob)
    end -= end % 0x20
    print("[utt %s] events: %d bytes, %d events" % (tag, end, end // 0x20))
    with open(os.path.join(OUT, "engine%s_events_%s_%s.bin" % (TAG, slug, tag)), "wb") as fh:
        fh.write(blob[:end])
    with open(os.path.join(OUT, "engine%s_arena_%s_%s.txt" % (TAG, slug, tag)), "w") as fh:
        fh.write("class %d n %d\ncursors %r\n" % (class_word, n_arena, cursors))
        for k in ("c8", "cc", "d0", "d4", "d8", "dc", "e0", "e4"):
            fh.write("%s %s\n" % (k, dbg.dump(cursors[k], n_arena + 3).hex(" ") if cursors[k] else ""))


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
    print("[dbg] break:", " | ".join(dbg.cmd("break *0x%x" % BP_INIT).splitlines()))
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

    conn.settimeout(20)
    utt = 0
    for text in TEXTS:
        slug = re.sub(r"[^a-z0-9]+", "", text.lower())[:12] or "utt"
        data = text.encode()
        body = (b"\x01" + struct.pack("<IH", 301, 1)
                + struct.pack("<III", 0, 1, len(data)) + data)
        conn.sendall(struct.pack("<I", len(body)) + body)
        print("[host] speak %r (personality %d)" % (text, PID))
        # bp hit 1 for this utterance
        try:
            dbg.until(r"Stopped on breakpoint", timeout=120)
            dbg.until(r"Wine-dbg>", timeout=60)
        except RuntimeError as e:
            print("[dbg] no bp hit for %r: %s" % (text, e))
            break
        utt += 1
        utt_dumps(dbg, "u%d" % utt, slug)
        dbg.p.stdin.write(b"c\n")
        dbg.p.stdin.flush()
        # collect PCM until DONE
        cur = b""
        try:
            while True:
                (n,) = struct.unpack("<I", rx_exact(conn, 4))
                body = rx_exact(conn, n)
                if body[0] == 3:
                    evt = struct.unpack_from("<H", body, 1)[0]
                    if evt == 1:
                        cur += body[11:]
                    elif evt == 2:
                        pcm = cur
                        cur = b""
                        ints = [struct.unpack_from("<h", pcm, i * 2)[0] for i in range(len(pcm) // 2)]
                        peak, wraps, rms, clip = census(ints)
                        wav = os.path.join(OUT, "engine%s_pcm_%s_u%d.wav" % (TAG, slug, utt))
                        write_wav(wav, pcm, rate)
                        print("[census %s u%d] %d samples peak %d wraps %d rms %.0f clip %d -> %s"
                              % (slug, utt, len(ints), peak, wraps, rms, clip, wav))
                        break
        except (TimeoutError, socket.timeout, ConnectionError, struct.error, OSError) as e:
            print("[host] stream issue at %r: %s" % (text, e))
            break

    try:
        body = b"\x01" + struct.pack("<IH", 999, 4)
        conn.sendall(struct.pack("<I", len(body)) + body)
    except OSError:
        pass
    dbg.kill()


if __name__ == "__main__":
    main()
