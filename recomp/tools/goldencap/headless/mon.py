#!/usr/bin/env python3
"""mon.py — control the mac9 VM through the HMP monitor socket directly.
Robust framing: read raw bytes until the (qemu) prompt appears or the
stream goes silent (ANSI echo makes line-reads unreliable).

Usage:
  mon.py shot <path.png>
  mon.py mouse <dx> <dy>
  mon.py click
  mon.py key <qcode>[+qcode]     e.g. key cmd+o
  mon.py type <text>
  mon.py hmp <command...>
"""
import re, select, socket, sys, time

MON = "/tmp/mac9/mon.sock"
ANSI = re.compile(r"\x1b\[[0-9;?]*[A-Za-z]")

class HMP:
    def __init__(self):
        self.s = socket.socket(socket.AF_UNIX)
        self.s.settimeout(10)
        self.s.connect(MON)
        self.buf = b""
        self._read_until_quiet(1.0)  # swallow greeting

    def _read_until_quiet(self, quiet=0.35, hard=15.0):
        out = b""
        t0 = time.time()
        last = time.time()
        while time.time() - t0 < hard:
            r, _, _ = select.select([self.s], [], [], 0.1)
            if r:
                chunk = self.s.recv(65536)
                if not chunk:
                    break
                out += chunk
                last = time.time()
                if out.rstrip().endswith(b"(qemu)"):
                    break
            elif time.time() - last > quiet:
                break
        return out

    def cmd(self, line):
        self.s.sendall(line.encode() + b"\n")
        raw = self._read_until_quiet()
        txt = ANSI.sub("", raw.decode("utf-8", "replace"))
        lines = [l.rstrip() for l in txt.replace("\r", "\n").split("\n")]
        # drop echo of the command itself and bare prompts
        out = []
        for l in lines:
            if not l or l == "(qemu)":
                continue
            if l.strip().startswith(line.strip()[:20]) and "\x1b" not in raw.decode("utf-8", "replace"):
                continue
            out.append(l)
        return "\n".join(out).strip()

    def close(self):
        try:
            self.s.close()
        except Exception:
            pass

def kcode(c):
    special = {" ": "spc", "-": "minus", "=": "equal", ".": "dot", ",": "comma",
               "/": "slash", ";": "semicolon", "'": "apostrophe",
               "\t": "tab", "\n": "ret", "(": "shift-9", ")": "shift-0"}
    c = c.lower()
    if c in special:
        return special[c]
    if re.fullmatch(r"[a-z0-9]", c):
        return c
    raise ValueError("no mapping for %r" % c)

def main():
    h = HMP()
    what = sys.argv[1]
    if what == "shot":
        print(h.cmd("screendump %s" % sys.argv[2]) or "ok")
    elif what == "mouse":
        print(h.cmd("mouse_move %s %s" % (sys.argv[2], sys.argv[3])) or "ok")
    elif what == "click":
        h.cmd("mouse_button 1")
        time.sleep(0.07)
        print(h.cmd("mouse_button 0") or "ok")
    elif what == "key":
        print(h.cmd("sendkey " + " ".join(sys.argv[2].split("+"))) or "ok")
    elif what == "type":
        for ch in sys.argv[2]:
            h.cmd("sendkey " + kcode(ch))
            time.sleep(0.02)
        print("typed")
    else:
        print(h.cmd(" ".join(sys.argv[1:])))
    h.close()

if __name__ == "__main__":
    main()
