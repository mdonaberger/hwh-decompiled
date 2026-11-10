#!/usr/bin/env python3
"""vox_probe.py — round 114: pin the VOX w1 (rate) and w3 (pitch) laws
against the REAL engine (the round-109 [VERIFY] retirees).

THE OPEN QUESTIONS (AUDIO-PARITY round 109 §5 + voice.rs)
  Q1  the engine rate law: duration(r) = own_dur * own_rate/r
      (PER-PERSONALITY anchor, measure_presets.py's reading) — vs the
      landed port law's FIXED `duration ∝ 150/rate` anchor.
  Q2  the VOX w1 landing: `vox_rate_engine_units` computes 15000/w1 with
      NO personality term. The game's own casting refutes it on paper:
      vt10 "fast talking" = Fast Fred (own rate 300) + w1 65 → 15000/65
      = 230 = 1.3× OWN duration (slower!) vs own-relative 300*100/65 =
      462 = 0.65× own. The engine decides.
  Q3  the w3 pitch word: raw engine pitch units (the w0-range 45..480
      corroborates) passed at obj+0x14 → SVSetPitch, vs any percent
      scale. Byte evidence: the event tables' pitch column (+0x18).

MODES
  rate   E1 (the rate curve + per-personality anchors on p00/p12/p19)
         + E2 (the w1 discriminator: the two candidate args for the
         game's own vt rows, measured durations vs own). Host protocol
         only — no debugger.
  pitch  E3: P_PITCH sweeps under the bp; the event tables' pitch column
         extracted per value (needs the round-113 rig's winedbg path).

Both default to the PINNED Gcenx wine (the wine-build law, round 113);
`import dump_engine_events` reuses its Dbg/wire helpers.
"""

import argparse
import json
import os
import socket
import struct
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import dump_engine_events as rig  # noqa: E402

GCENX_WINE = ("/tmp/b5/Wine Stable.app/Contents/Resources/wine/bin/wine")

P_PERSONALITY, P_RATE, P_PITCH, P_LANGUAGE = 4, 1, 2, 6
WORD = "banana"



class Host:
    """The speak/duration client (no debugger) — svhost.py's protocol."""

    def __init__(self, loader=None):
        engine_dir = "/tmp/b7/engine_win16"
        os.makedirs(engine_dir, exist_ok=True)
        import shutil
        for f in ("svwebspeak-host.exe", "SVctl32.DLL", "SVENG32.DLL",
                  "Svspan32.dll"):
            dst = os.path.join(engine_dir, f)
            if not os.path.exists(dst):
                shutil.copyfile(os.path.join(rig.ENGINE_SRC, f), dst)
        self.engine_dir = engine_dir
        loader = loader or (GCENX_WINE if os.path.exists(GCENX_WINE)
                            else rig.WINELOADER_DEFAULT)
        srv = socket.socket()
        srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        srv.bind(("127.0.0.1", 0))
        srv.listen(1)
        addr, port = srv.getsockname()
        env = dict(os.environ, WINEPREFIX=os.path.expanduser("~/.wb5"),
                   WINEDEBUG="-all", WINEDLLOVERRIDES="mscoree,mshtml=")
        self.proc = subprocess.Popen(
            [loader, os.path.join(engine_dir, "svwebspeak-host.exe"),
             "--address", "127.0.0.1:%d" % port,
             "--dir", "Z:" + engine_dir.replace("/", "\\"),
             "--rate", "11025", "--bits", "16"],
            env=env, stdout=open("/tmp/census/vox_host.log", "ab"),
            stderr=subprocess.STDOUT)
        srv.settimeout(300)
        self.conn, _ = srv.accept()
        self.conn.settimeout(120)
        (n,) = struct.unpack("<I", self._rx(4))
        self._rx(n)  # init message
        self._msg = 100

    def _rx(self, n):
        buf = b""
        while len(buf) < n:
            c = self.conn.recv(n - len(buf))
            if not c:
                raise ConnectionError("host closed")
            buf += c
        return buf

    def param(self, p, v):
        self._msg += 1
        self.conn.sendall(rig.param_wire(self._msg, p, v))

    def speak(self, text=WORD):
        self._msg += 1
        self.conn.sendall(rig.speak_wire(self._msg, text.encode()))
        pcm = b""
        while True:
            body = self._rx(struct.unpack("<I", self._rx(4))[0])
            if body[0] == 3:
                evt = struct.unpack_from("<H", body, 1)[0]
                if evt == 1:
                    pcm += body[11:]
                elif evt == 2:
                    return len(pcm) // 2  # sample count == duration evidence

    def close(self):
        try:
            self._msg += 1
            body = b"\x01" + struct.pack("<IH", self._msg, 4)  # CMD_SHUTDOWN
            self.conn.sendall(struct.pack("<I", len(body)) + body)
        except OSError:
            pass
        try:
            self.conn.close()
        except OSError:
            pass
        try:
            self.proc.kill()
        except OSError:
            pass


def rate_mode(a):
    h = Host()
    out = {"e1": {}, "e2": {}}
    print("== E1: the rate curve (samples of %r, 11025 Hz) ==" % WORD)
    for pid in a.pids:
        h.param(P_PERSONALITY, pid)
        h.param(P_LANGUAGE, 1)
        own = h.speak()
        row = {"own": own}
        print("p%02d own: %d samples" % (pid, own))
        for r in a.rates:
            h.param(P_PERSONALITY, pid)  # reset to preset, then override
            h.param(P_RATE, r)
            d = h.speak()
            row[r] = d
            print("  rate %3d: %6d  ratio %.3f" % (r, d, d / own))
        out["e1"][pid] = row

    print("== E2: the w1 discriminator (durations vs own) ==")
    # (pid, w1) pairs straight from the game's casting: vt10 fast talking
    # = Fast Fred + 65; vt8 husky male = Large Male + 150; vt1 female 1
    # = Female + 110; vt20/26 (180) as the extremes.
    for pid, w1 in a.w1cases:
        h.param(P_PERSONALITY, pid)
        own = h.speak()
        abs_arg = 15_000 // w1                     # the landed port law
        rel_arg = round(a.own_rates.get(pid, 150) * 100 / w1)  # relative
        row = {"own": own, "w1": w1}
        print("p%02d w1=%d: own %d; abs(15000/w1=%d) vs rel(%d):"
              % (pid, w1, own, abs_arg, rel_arg))
        for label, arg in (("abs", abs_arg), ("rel", rel_arg)):
            h.param(P_PERSONALITY, pid)
            h.param(P_RATE, max(20, min(500, arg)))
            d = h.speak()
            row[label] = (arg, d, d / own)
            print("  %s arg %3d: %6d  ratio %.3f  (percent predicts %.3f)"
                  % (label, arg, d, d / own, w1 / 100.0))
        out["e2"]["p%02d_w%d" % (pid, w1)] = row
    h.close()
    json.dump(out, open(a.out, "w"), indent=1)
    print("-> %s" % a.out)


def pitch_mode(a):
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    dbg.cmd("break *0x%x" % rig.BP_INIT)
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])

    msg = 100
    def param(p, v):
        nonlocal msg
        msg += 1
        conn.sendall(rig.param_wire(msg, p, v))

    def speak_dump():
        nonlocal msg
        msg += 1
        conn.sendall(rig.speak_wire(msg, WORD.encode()))
        dbg.until(r"Stopped on breakpoint", timeout=120)
        dbg.until(r"Wine-dbg>", timeout=60)
        regs = dbg.cmd("info reg")
        ebx = int(re.search(r"EBX:([0-9A-Fa-f]{8})", regs).group(1), 16)
        ptr = dbg.x(ebx + 0xFA)
        blob = dbg.dump(ptr, 0x800)
        term = blob.find(b"\xff\xff\xff")
        end = (term if term >= 0 else len(blob))
        end -= end % 0x20
        dbg.cont()
        while True:  # drain PCM
            body = rig.rx_exact(conn, struct.unpack(
                "<I", rig.rx_exact(conn, 4))[0])
            if body[0] == 3 and struct.unpack_from("<H", body, 1)[0] == 2:
                break
        return blob[:end]

    out = {}
    print("== E3: the pitch column (event +0x18, first 8 voiced rows) ==")
    for pid in a.pids:
        param(P_PERSONALITY, pid)
        param(P_LANGUAGE, 1)
        blob = speak_dump()
        own_col = [struct.unpack_from("<H", blob, i + 0x18)[0]
                   for i in range(0, min(len(blob), 8 * 0x20), 0x20)]
        row = {"own": own_col}
        print("p%02d own: %s" % (pid, own_col))
        for v in a.pitch_values:
            param(P_PERSONALITY, pid)
            param(P_PITCH, v)
            blob = speak_dump()
            col = [struct.unpack_from("<H", blob, i + 0x18)[0]
                   for i in range(0, min(len(blob), 8 * 0x20), 0x20)]
            row[v] = col
            print("  pitch %3d: %s" % (v, col))
        out["p%02d" % pid] = row
    conn.close()
    dbg.kill()
    json.dump(out, open(a.out, "w"), indent=1)
    print("-> %s" % a.out)


def arena_mode(a):
    """E3b (round 116): dump the FINAL arena rows (8 areas × 19 bytes at
    their BASE pointers ctx+0xc8..) at the utterance-init bp — clean
    base-relative rows (no cursor aliasing), directly comparable to the
    port's ContourArena. Probes the inner>=3 cascade arms."""
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAttr=1" if False else "set $CanDeferOnBPByAddr=1")
    dbg.cmd("break *0x%x" % rig.BP_INIT)
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])

    msg = 100
    def param(p, v):
        nonlocal msg
        msg += 1
        conn.sendall(rig.param_wire(msg, p, v))

    def speak_arena(text):
        nonlocal msg
        msg += 1
        conn.sendall(rig.speak_wire(msg, text.encode()))
        dbg.until(r"Stopped on breakpoint", timeout=120)
        dbg.until(r"Wine-dbg>", timeout=60)
        regs = dbg.cmd("info reg")
        ebx = int(re.search(r"EBX:([0-9A-Fa-f]{8})", regs).group(1), 16)
        rows = {}
        for name, off in (("c8", 0xC8), ("cc", 0xCC), ("d0", 0xD0),
                          ("d4", 0xD4), ("d8", 0xD8), ("dc", 0xDC),
                          ("e0", 0xE0), ("e4", 0xE4)):
            base = dbg.x(ebx + off)
            rows[name] = dbg.dump(base, 19)
        dbg.cont()
        while True:
            body = rig.rx_exact(conn, struct.unpack(
                "<I", rig.rx_exact(conn, 4))[0])
            if body[0] == 3 and struct.unpack_from("<H", body, 1)[0] == 2:
                break
        return rows

    hexs = lambda b: b.hex(" ")
    for text in a.sentences:
        param(P_PERSONALITY, 0)
        param(P_LANGUAGE, 1)
        rows = speak_arena(text)
        e0 = rows["e0"]
        # the stress map: 0x20 bits over the first 16 slots
        n = e0.find(b"\xff")
        marks = "".join("S" if e0[i] & 0x20 else "."
                        for i in range(min(n, 16)))
        runs = re.findall(r"\.{4,}", marks)
        print("== %r" % text)
        print("   e0 %s" % hexs(e0))
        print("   marks %s  (inner>=3 runs: %d)" % (marks, len(runs)))
        for name in ("c8", "cc", "d0", "d4", "d8", "e4"):
            print("   %s %s" % (name, hexs(rows[name])))
    conn.close()
    dbg.kill()

def stages_mode(a):
    """E3c (round 116): break INSIDE the contour pipeline — post-B (C's
    entry 0x1c00f8a0), post-C (D's entry 0x1c00fa10), post-D (E's entry
    0x1c00fd50) — dumping the rows at each stop. Decides the B2nd/C-tail/
    D-k1 questions no final-state capture can split."""
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    for bp in (0x1C00F8A0, 0x1C00FA10, 0x1C00FD50, 0x1C00FDF0, 0x1C0102F0, 0x1C007D90, 0x1C00F3E0, 0x1C0104D0):
        dbg.cmd("break *0x%x" % bp)
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])

    msg = 100
    def param(p, v):
        nonlocal msg
        msg += 1
        conn.sendall(rig.param_wire(msg, p, v))

    hexs = lambda b: b.hex(" ")
    names = (("c8", 0xC8), ("cc", 0xCC), ("d0", 0xD0), ("d4", 0xD4),
             ("d8", 0xD8), ("e0", 0xE0), ("e4", 0xE4))
    for text in a.sentences:
        param(P_PERSONALITY, 0)
        param(P_LANGUAGE, 1)
        msg += 1
        conn.sendall(rig.speak_wire(msg, text.encode()))
        print("== %r" % text)
        for label, ctx_off in (("post-B", 4), ("post-C", 4), ("post-D", 4),
                               ("post-E", 4), ("post-fill", 4),
                               ("walk-entry", 4), ("post-walk", 4),
                               ("post-interp", 4)):
            dbg.until(r"Stopped on breakpoint", timeout=120)
            dbg.until(r"Wine-dbg>", timeout=60)
            regs = dbg.cmd("info reg")
            # the staged heads read ctx from [esp+4] (C: movl 4(%esp),%edx;
            # D/E: movl 4(%esp),%eax) — and mid-pipeline the ctx+0xc8
            # fields still hold the AREA BASES (the pre-scan advance is
            # per-segment; single-segment sentences sit at base 0).
            esp = int(re.search(r"ESP:([0-9A-Fa-f]{8})", regs).group(1), 16)
            ebx = dbg.x(esp + ctx_off)
            row = {}
            for nm, off in names:
                base = dbg.x(ebx + off)
                row[nm] = dbg.dump(base, 19)
            # cc[0..] lives in the NEXT area after the cc cursor; the
            # cursors mid-pipeline sit at the segment base (no advance
            # yet) — dump the cc BASE via ctx+0xcc directly.
            print("  %s: cc %s" % (label, hexs(row["cc"])))
            print("       d4 %s" % hexs(row["d4"]))
            dbg.cont()
        while True:
            body = rig.rx_exact(conn, struct.unpack(
                "<I", rig.rx_exact(conn, 4))[0])
            if body[0] == 3 and struct.unpack_from("<H", body, 1)[0] == 2:
                break
    conn.close()
    dbg.kill()





def watch_mode(a):
    """E3d (round 117): the [VERIFY-walk-cc-decay] hunt — at the walk
    entry (cc not yet decayed), set a WRITE watchpoint on cc[f0] and
    catch the offender's EIP."""
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    dbg.cmd("break *0x1C007D90")  # the fn08 walk entry
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])
    conn.sendall(rig.param_wire(101, P_PERSONALITY, 0))
    conn.sendall(rig.param_wire(102, P_LANGUAGE, 1))
    conn.sendall(rig.speak_wire(103, b"a memorable misunderstanding"))
    dbg.until(r"Stopped on breakpoint", timeout=120)
    dbg.until(r"Wine-dbg>", timeout=60)
    regs = dbg.cmd("info reg")
    esp = int(re.search(r"ESP:([0-9A-Fa-f]{8})", regs).group(1), 16)
    ctx = dbg.x(esp + 4)
    cc_ptr = dbg.x(ctx + 0xCC)
    # NOTE: at the walk entry the terminator prescan has already RESET
    # the state words (word[ctx+0xf0] = 0) — the sentence's real f0 is
    # pinned by the arena (memorial f0 = 1).
    f0 = 1  # memorial's first-stress slot
    target = cc_ptr + f0
    print("[watch] ctx=%08x cc=%08x f0=%d target=%08x (byte %02x)"
          % (ctx, cc_ptr, f0, target, dbg.dump(target, 1)[0]))
    out = dbg.cmd("watch *0x%x" % target)
    print("[watch] set:", out.splitlines()[-1][:80] if out else "?")
    for hit in range(8):
        dbg.cont()
        try:
            dbg.until(r"Stopped on", timeout=90)
            dbg.until(r"Wine-dbg>", timeout=60)
        except RuntimeError as e:
            print("[watch] no further stop: %s" % e)
            break
        regs = dbg.cmd("info reg")
        eip = int(re.search(r"EIP:([0-9A-Fa-f]{8})", regs).group(1), 16)
        val = dbg.dump(target, 1)[0]
        print("[watch] hit %d: EIP=%08x cc[f0]=%02x" % (hit, eip, val))
        d = dbg.cmd("disassemble 0x%x, 0x%x" % (eip - 16, eip + 16))
        print("      " + " | ".join(l.strip() for l in d.splitlines()
                                    if l.strip() and "Wine-dbg" not in l)[:300])
        if val == 0x45:  # the decayed value — we have the writer
            print("[watch] THE DECAY WRITER ^^^")
            break
    conn.close()
    dbg.kill()




def bisect_mode(a):
    """E3e (round 117): hardware watchpoints no-op under Rosetta —
    software bisection of the cc decay: per-record stops inside the fn08
    walk (0x1c007f1b) + the pass heads, dumping cc[0..4] at the FIXED
    base address captured at the walk entry."""
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    # order of firing: walk-entry, then per-record (0x1c007f1b)*N, then
    # interp, smoothing, prep, utt-init.
    for bp in (0x1C007D90, 0x1C007F1B, 0x1C00F3E0, 0x1C0104D0,
               0x1C00E390, 0x1C0063A3):
        dbg.cmd("break *0x%x" % bp)
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])
    conn.sendall(rig.param_wire(101, P_PERSONALITY, 0))
    conn.sendall(rig.param_wire(102, P_LANGUAGE, 1))
    conn.sendall(rig.speak_wire(103, b"a memorable misunderstanding"))
    hexs = lambda b: b.hex(" ")
    cc_base = None
    hit = 0
    while True:
        try:
            dbg.until(r"Stopped on breakpoint", timeout=90)
            dbg.until(r"Wine-dbg>", timeout=60)
        except RuntimeError as e:
            print("[bisect] stream ended: %s" % e)
            break
        regs = dbg.cmd("info reg")
        eip = int(re.search(r"EIP:([0-9A-Fa-f]{8})", regs).group(1), 16)
        if eip == 0x1C007D90:
            esp = int(re.search(r"ESP:([0-9A-Fa-f]{8})", regs).group(1), 16)
            ctx = dbg.x(esp + 4)
            cc_base = dbg.x(ctx + 0xCC)
            print("[bisect] walk-entry cc_base=%08x: cc %s"
                  % (cc_base, hexs(dbg.dump(cc_base, 5))))
        elif eip == 0x1C007F1B:
            if cc_base:
                print("[bisect] record %2d: cc %s"
                      % (hit, hexs(dbg.dump(cc_base, 5))))
            hit += 1
        elif eip == 0x1C0063A3:
            if cc_base:
                print("[bisect] UTT-INIT: cc %s" % hexs(dbg.dump(cc_base, 5)))
        else:
            if cc_base:
                print("[bisect] %08x: cc %s" % (eip, hexs(dbg.dump(cc_base, 5))))
        dbg.cont()
    conn.close()
    dbg.kill()




def tables_mode(a):
    """E3f (round 121): the ENGINE's event table for utterance 1 and
    utterance 2 in ONE session — does the fn08 table carry across
    utterances (the sticky-class law) or only the render?"""
    import re
    engine_dir = "/tmp/b7/engine_win16"
    win_dir = "Z:" + engine_dir.replace("/", "\\")
    env = dict(os.environ, WINEPREFIX=a.prefix, WINEDEBUG="-all",
               WINEDLLOVERRIDES="mscoree,mshtml=")
    srv = socket.socket()
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(("127.0.0.1", 0))
    srv.listen(1)
    addr, port = srv.getsockname()
    dbg = rig.Dbg(a.loader, a.winedbg,
                  [os.path.join(engine_dir, "svwebspeak-host.exe"),
                   "--address", "%s:%d" % (addr, port), "--dir", win_dir,
                   "--rate", "11025", "--bits", "16"],
                  env, engine_dir)
    dbg.until(r"Wine-dbg>", timeout=400)
    dbg.cmd("set $CanDeferOnBPByAddr=1")
    dbg.cmd("break *0x%x" % rig.BP_INIT)
    dbg.cont()
    srv.settimeout(300)
    conn, _ = srv.accept()
    conn.settimeout(120)
    rig.rx_exact(conn, struct.unpack("<I", rig.rx_exact(conn, 4))[0])
    msg = 100
    def param(p, v):
        nonlocal msg
        msg += 1
        conn.sendall(rig.param_wire(msg, p, v))
    hexs = lambda b: b.hex(" ")
    tables = []
    for utt in range(1, a.repeat + 1):
        param(P_PERSONALITY, 0)
        param(P_LANGUAGE, 1)
        msg += 1
        conn.sendall(rig.speak_wire(msg, WORD.encode()))
        dbg.until(r"Stopped on breakpoint", timeout=120)
        dbg.until(r"Wine-dbg>", timeout=60)
        regs = dbg.cmd("info reg")
        ebx = int(re.search(r"EBX:([0-9A-Fa-f]{8})", regs).group(1), 16)
        ptr = dbg.x(ebx + 0xFA)
        blob = dbg.dump(ptr, 0x3000)
        term = blob.find(b"\xff\xff\xff")
        end = (term if term >= 0 else len(blob))
        end -= end % 0x20
        tab = blob[:end]
        tables.append(tab)
        print("== utt %d: %d events" % (utt, end // 0x20))
        print("   first 3 rows:", hexs(tab[:0x60]))
        dbg.cont()
        while True:
            body = rig.rx_exact(conn, struct.unpack(
                "<I", rig.rx_exact(conn, 4))[0])
            if body[0] == 3 and struct.unpack_from("<H", body, 1)[0] == 2:
                break
    if len(tables) >= 2:
        a_, b_ = tables[0], tables[1]
        n = min(len(a_), len(b_))
        d = [i for i in range(0, n, 0x20) if a_[i:i+0x20] != b_[i:i+0x20]]
        print("TABLES DIFFER in %d records (of %d)" % (len(d), n // 0x20))
        for i in d[:6]:
            print("  rec %3d:" % (i // 0x20))
            print("    utt1:", hexs(a_[i:i+0x20]))
            print("    utt2:", hexs(b_[i:i+0x20]))
    conn.close()
    dbg.kill()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=("rate", "pitch", "arena", "stages", "watch", "bisect", "tables"))
    ap.add_argument("--sentences", default=(
        "the unbelievable calculator,a memorable misunderstanding,"
        "the alphabetical organizer,What the fuck did you just say"))
    ap.add_argument("--pids", default="0,12,19")
    ap.add_argument("--rates", default="75,100,120,150,175,200,230,300,400")
    ap.add_argument("--w1cases", default="12:65,19:65,2:150,1:110,12:180")
    ap.add_argument("--pitch-values",
                    default="45,60,90,120,150,200,250,300,350,400,450,480")
    ap.add_argument("--own-rates", default="",
                    help="pid:rate,... (E2's relative args; default "
                         "engine presets: 0:150,12:300,19:90,2:150,1:150)")
    ap.add_argument("--out", default="")
    ap.add_argument("--repeat", default="2")
    ap.add_argument("--winedbg", default=None)
    ap.add_argument("--loader", default=rig.WINELOADER_DEFAULT)
    ap.add_argument("--prefix", default=os.path.expanduser("~/.wb5"))
    a = ap.parse_args()
    a.pids = [int(p) for p in a.pids.split(",")]
    if a.mode == "rate":
        a.rates = [int(r) for r in a.rates.split(",")]
        a.w1cases = [tuple(int(x) for x in c.split(":"))
                     for c in a.w1cases.split(",")]
        a.own_rates = dict((int(k), int(v))
                           for kv in a.own_rates.split(",") if kv
                           for k, v in [kv.split(":")]) or \
            {0: 150, 1: 150, 2: 150, 12: 300, 19: 90}
        a.out = a.out or "/tmp/census/vox_rate_probe.json"
        os.makedirs(os.path.dirname(a.out), exist_ok=True)
        rate_mode(a)
    elif a.mode == "tables":
        a.repeat = int(a.repeat) if hasattr(a, "repeat") else 2
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        tables_mode(a)
    elif a.mode == "bisect":
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        bisect_mode(a)
    elif a.mode == "watch":
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        watch_mode(a)
    elif a.mode == "stages":
        a.sentences = a.sentences.split(",")
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        stages_mode(a)
    elif a.mode == "arena":
        a.sentences = a.sentences.split(",")
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        arena_mode(a)
    else:
        a.pitch_values = [int(v) for v in a.pitch_values.split(",")]
        if a.winedbg is None:
            a.winedbg = rig.WINEDBG_DEFAULT if os.path.exists(
                rig.WINEDBG_DEFAULT) else rig.CROSSOVER_WINEDBG
        a.out = a.out or "/tmp/census/vox_pitch_probe.json"
        os.makedirs(os.path.dirname(a.out), exist_ok=True)
        pitch_mode(a)
    return 0


if __name__ == "__main__":
    sys.exit(main())
