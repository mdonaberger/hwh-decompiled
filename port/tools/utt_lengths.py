#!/usr/bin/env python3
"""utt_lengths.py (round 120) — the engine's per-utterance PCM length
across a session: does the 1997 engine carry RENDER STATE across
utterances in one process?

The svref reference render (B5) spoke ~100 utterances in ONE process; the
round-118 live capture spoke ONE utterance in a fresh process — and their
lengths differ (7227 vs 7074 samples for p00 banana). If the lengths
DRIFT with the utterance index here, the engine's own state carries over
and the frozen references are not reproducible utterance-for-utterance.

  python3 utt_lengths.py --text banana --count 12
"""
import os
import socket
import struct
import subprocess
import sys
import time

ENGINE_DIR = "/tmp/b7/engine_win16"
WINELOADER = "/tmp/b5/Wine Stable.app/Contents/Resources/wine/bin/wine"


def pair(flag):
    for i, a in enumerate(sys.argv):
        if a == flag and i + 1 < len(sys.argv):
            return sys.argv[i + 1]
        if a.startswith(flag + "="):
            return a[len(flag) + 1:]
    return None


def main():
    text = pair("--text") or "banana"
    count = int(pair("--count") or 8)
    pid = int(pair("--p") or 0)
    env = dict(os.environ, WINEPREFIX=os.path.expanduser("~/.wb5"),
               WINEDEBUG="-all", WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    proc = subprocess.Popen(
        [WINELOADER, os.path.join(ENGINE_DIR, "svwebspeak-host.exe"),
         "--address", "127.0.0.1:%d" % port,
         "--dir", "Z:" + ENGINE_DIR.replace("/", "\\"),
         "--rate", "11025", "--bits", "16"],
        env=env, stdout=subprocess.DEVNULL, stderr=subprocess.STDOUT)
    srv.settimeout(120)
    conn, _ = srv.accept()
    conn.settimeout(120)

    def rx(n):
        buf = b""
        while len(buf) < n:
            c = conn.recv(n - len(buf))
            if not c:
                raise ConnectionError("host closed")
            buf += c
        return buf

    rx(struct.unpack("<I", rx(4))[0])  # init
    msg = 100

    def send(cmd, payload=b""):
        nonlocal msg
        msg += 1
        body = b"\x01" + struct.pack("<IH", msg, cmd) + payload
        conn.sendall(struct.pack("<I", len(body)) + body)

    def speak(t, utt, keep=False):
        send(1, struct.pack("<III", 0, utt, len(t)) + t.encode())
        pcm = b""
        while True:
            body = rx(struct.unpack("<I", rx(4))[0])
            if body[0] == 3:
                evt = struct.unpack_from("<H", body, 1)[0]
                if evt == 1:
                    pcm += body[11:]
                elif evt == 2:
                    return pcm if keep else len(pcm) // 2

    send(3, struct.pack("<Hi", 4, pid))   # personality
    send(3, struct.pack("<Hi", 6, 1))     # language
    lens = []
    renders = []
    for i in range(1, count + 1):
        t0 = time.time()
        pcm = speak(text, i, keep=True)
        n = len(pcm)
        renders.append(pcm)
        lens.append(n)
        print("utt %2d: %d samples (%.2fs)" % (i, n, time.time() - t0),
              flush=True)
    # dump every utterance's render (utt1 = fresh-process reference;
    # utt2+ carry the engine's cross-utterance state)
    out = pair("--dump")
    if out and renders:
        for _i, _r in enumerate(renders):
            _fn = out if len(renders) == 1 else "%s.u%d" % (out, _i + 1)
            with open(_fn, "wb") as fh:
                fh.write(_r)
            print("dumped utt%d -> %s (%d bytes)" % (_i + 1, _fn, len(_r)))
    # the ENGINE'S OWN run-to-run noise floor: render 1 vs render 2
    if len(renders) >= 2:
        a, b = renders[0], renders[1]
        m = min(len(a), len(b))
        first = next((i for i in range(m) if a[i] != b[i]), None)
        nd = sum(1 for i in range(m) if a[i] != b[i])
        print("engine vs itself (utt1 vs utt2): first diff %s, %d/%d = %.1f%% differ"
              % (first, nd, m, 100.0*nd/m))
        if first is not None:
            print("  utt1:", a[first:first+8])
            print("  utt2:", b[first:first+8])
    print("lengths:", lens)
    print("distinct:", sorted(set(lens)))
    try:
        send(4)
    except OSError:
        pass
    conn.close()
    proc.kill()
    return 0


if __name__ == "__main__":
    sys.exit(main())
