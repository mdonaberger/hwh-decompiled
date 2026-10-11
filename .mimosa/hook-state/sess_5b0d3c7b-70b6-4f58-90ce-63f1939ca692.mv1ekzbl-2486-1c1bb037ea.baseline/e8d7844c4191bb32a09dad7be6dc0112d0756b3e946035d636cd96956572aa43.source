#!/usr/bin/env python3
"""qmp.py — minimal QMP client for driving the golden-capture VM.

Usage:
  qmp.py screendump <path.ppm>            # capture screen
  qmp.py click <x> <y>                    # absolute click (1024x768 guest res)
  qmp.py move <x> <y>                     # absolute move
  qmp.py type <text>                      # type ASCII text
  qmp.py key <qcode> [down|up|tap]        # key event (e.g. 'ret', 'spc')
  qmp.py hmp <command...>                 # human-monitor-command passthrough
  qmp.py query-status | qmp.py info block ...
"""

import json
import os
import re
import socket
import sys
import time

SOCK = "/tmp/hwh-qmp.sock"
GUEST_W = int(os.environ.get("GUEST_W", "1024"))
GUEST_H = int(os.environ.get("GUEST_H", "768"))
ABS_MAX = 0x7FFF


class Qmp:
    def __init__(self, path=SOCK):
        self.s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self.s.connect(path)
        self.f = self.s.makefile("rw")
        self.greeting = self._read()
        self.execute("qmp_capabilities")

    def _read(self):
        while True:
            line = self.f.readline()
            if not line:
                raise RuntimeError("QMP socket closed")
            msg = json.loads(line)
            if "event" in msg:
                continue
            return msg

    def execute(self, cmd, **args):
        req = {"execute": cmd}
        if args:
            req["arguments"] = args
        self.f.write(json.dumps(req) + "\n")
        self.f.flush()
        return self._read()

    def close(self):
        self.f.close()
        self.s.close()


def abs_val(v, max_):
    return max(0, min(ABS_MAX, int(v * ABS_MAX / max_)))


def move(q, x, y):
    q.execute(
        "input-send-event",
        events=[
            {"type": "abs", "data": {"axis": "x", "value": abs_val(x, GUEST_W)}},
            {"type": "abs", "data": {"axis": "y", "value": abs_val(y, GUEST_H)}},
        ],
    )


def dblclick(q, x, y, settle=0.05):
    move(q, x, y)
    time.sleep(settle)
    for _ in range(2):
        q.execute("input-send-event", events=[{"type": "btn", "data": {"down": True, "button": "left"}}])
        time.sleep(0.06)
        q.execute("input-send-event", events=[{"type": "btn", "data": {"down": False, "button": "left"}}])
        time.sleep(0.12)


def click(q, x, y, settle=0.05):
    move(q, x, y)
    time.sleep(settle)
    q.execute(
        "input-send-event",
        events=[
            {"type": "btn", "data": {"down": True, "button": "left"}},
        ],
    )
    time.sleep(0.08)
    q.execute(
        "input-send-event",
        events=[
            {"type": "btn", "data": {"down": False, "button": "left"}},
        ],
    )


QCODES = {
    " ": "spc", "\n": "ret", "\t": "tab", "-": "minus", "=": "equal",
    ",": "comma", ".": "dot", "/": "slash", ";": "semicolon", "'": "apostrophe",
    "[": "bracket_left", "]": "bracket_right", "\\": "backslash", "`": "grave_accent",
}


def type_text(q, text, delay=0.03):
    for ch in text:
        qcode = QCODES.get(ch)
        shift = ch.isupper() or ch in "!@#$%^&*()_+{}|:\"<>?~"
        if ch.isalnum() and ch.isascii():
            qcode = ch.lower()
        if qcode is None:
            continue
        events = []
        if shift:
            events.append({"type": "key", "data": {"down": True, "key": {"type": "qcode", "data": "shift"}}})
        events.append({"type": "key", "data": {"down": True, "key": {"type": "qcode", "data": qcode}}})
        events.append({"type": "key", "data": {"down": False, "key": {"type": "qcode", "data": qcode}}})
        if shift:
            events.append({"type": "key", "data": {"down": False, "key": {"type": "qcode", "data": "shift"}}})
        q.execute("input-send-event", events=events)
        time.sleep(delay)


def key(q, qcode, mode="tap"):
    down = {"type": "key", "data": {"down": True, "key": {"type": "qcode", "data": qcode}}}
    up = {"type": "key", "data": {"down": False, "key": {"type": "qcode", "data": qcode}}}
    if mode == "down":
        q.execute("input-send-event", events=[down])
    elif mode == "up":
        q.execute("input-send-event", events=[up])
    else:
        q.execute("input-send-event", events=[down])
        time.sleep(0.05)
        q.execute("input-send-event", events=[up])


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    cmd = sys.argv[1]
    q = Qmp()
    try:
        if cmd == "screendump":
            r = q.execute("screendump", filename=sys.argv[2])
            print(json.dumps(r))
        elif cmd == "dblclick":
            dblclick(q, int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "click":
            click(q, int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "move":
            move(q, int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "type":
            type_text(q, sys.argv[2])
            print("ok")
        elif cmd == "key":
            k = sys.argv[2]
            if not re.fullmatch(r"[A-Za-z0-9_-]+", k):
                raise SystemExit(f"unsafe key name: {k!r}")
            key(q, k, sys.argv[3] if len(sys.argv) > 3 else "tap")
            print("ok")
        elif cmd == "hmp":
            if os.environ.get("QMP_ALLOW_HMP") != "1":
                raise SystemExit("hmp passthrough requires QMP_ALLOW_HMP=1 (explicit opt-in)")
            r = q.execute("human-monitor-command", **{"command-line": " ".join(sys.argv[2:])})
            print(json.dumps(r))
        else:
            r = q.execute(cmd, **{})
            print(json.dumps(r))
    finally:
        q.close()


if __name__ == "__main__":
    main()
