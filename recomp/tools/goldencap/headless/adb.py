#!/usr/bin/env python3
"""adb.py — absolute-target clicks over QEMU's ADB relative mouse.

The mac99 guest listens to the ADB mouse (HMP `mouse_set 2`), which only
accepts relative motion. This driver tracks the cursor position in a state
file and converts absolute targets into deltas.

Cursor position is initialized from INIT (or the state file if present).
Calibrate INIT after any drift.

Usage:
  adb.py moveabs X Y
  adb.py click X Y
  adb.py dblclick X Y
  adb.py pos            # print tracked position
  adb.py set X Y        # force-set tracked position (calibration)
"""

import json
import os
import socket
import sys
import time

SOCK = "/tmp/mac9/qmp.sock"
STATE = "/tmp/hwh-cursor.json"
INIT = (89, 7)  # calibrated: cursor rests on the Edit menu title after menu2


def read_pos():
    if os.path.exists(STATE):
        with open(STATE) as f:
            p = json.load(f)
            return p[0], p[1]
    return INIT


def write_pos(x, y):
    # predictable /tmp path: never follow pre-existing symlinks, tight perms
    fd = os.open(STATE, os.O_WRONLY | os.O_CREAT | os.O_TRUNC | os.O_NOFOLLOW, 0o600)
    with os.fdopen(fd, "w") as f:
        json.dump([x, y], f)


class Qmp:
    def __init__(self):
        self.s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self.s.connect(SOCK)
        self.f = self.s.makefile("rw")
        self._read()
        self._cmd("qmp_capabilities")

    def _read(self):
        while True:
            line = self.f.readline()
            if not line:
                raise RuntimeError("closed")
            msg = json.loads(line)
            if "event" in msg:
                continue
            return msg

    def _cmd(self, c, **args):
        req = {"execute": c}
        if args:
            req["arguments"] = args
        self.f.write(json.dumps(req) + "\n")
        self.f.flush()
        return self._read()

    def hmp(self, cmdline):
        return self._cmd("human-monitor-command", **{"command-line": cmdline})

    def screendump(self, path):
        return self._cmd("screendump", filename=path)

    def key(self, qcode, mode="tap"):
        down = {"type": "key", "data": {"down": True, "key": {"type": "qcode", "data": qcode}}}
        up = {"type": "key", "data": {"down": False, "key": {"type": "qcode", "data": qcode}}}
        if mode == "down":
            self._cmd("input-send-event", events=[down])
        elif mode == "up":
            self._cmd("input-send-event", events=[up])
        else:
            self._cmd("input-send-event", events=[down])
            time.sleep(0.04)
            self._cmd("input-send-event", events=[up])

    def close(self):
        self.f.close()
        self.s.close()


def mouse_move(q, dx, dy):
    q.hmp(f"mouse_move {int(dx)} {int(dy)}")


def mouse_button(q, state):
    q.hmp(f"mouse_button {state}")


# ── closed-loop cursor control ──────────────────────────────────────────
# ADB deltas arrive scaled (~0.5-0.6x) and large single deltas get dropped,
# so blind moves drift. Instead: step, template-match the cursor sprite,
# correct. Converges in 2-3 rounds.

import math
import tempfile

import numpy as np

TPL = None  # lazily loaded cursor sprite (grayscale numpy array)


def _load_tpl():
    global TPL
    if TPL is None:
        from PIL import Image
        tpl_path = os.path.join(os.path.dirname(__file__), "cursor_tpl.png")
        TPL = np.array(Image.open(tpl_path).convert("L"), dtype=float)
    return TPL


def find_cursor(img, tpl, search):
    x0, y0, x1, y1 = search
    th, tw = tpl.shape
    best = (1e18, x0, y0)
    for y in range(max(0, y0), min(img.shape[0] - th, y1)):
        for x in range(max(0, x0), min(img.shape[1] - tw, x1)):
            win = img[y:y + th, x:x + tw]
            d = ((win - tpl) ** 2).mean()
            if d < best[0]:
                best = (d, x, y)
    cx, cy = best[1] + tw // 2, best[2] + th // 2
    return best[0], cx, cy


def moveabs(q, tx, ty, max_rounds=4, tol=3):
    tpl = _load_tpl()
    for _ in range(max_rounds):
        fd, path = tempfile.mkstemp(suffix=".ppm")
        os.close(fd)
        q.screendump(path)
        from PIL import Image
        img = np.array(Image.open(path).convert("L"), dtype=float)
        os.unlink(path)
        win = 220
        search = (tx - win, ty - win, tx + win, ty + win)
        err, cx, cy = find_cursor(img, tpl, search)
        if err > 3000:
            err, cx, cy = find_cursor(img, tpl, (0, 0, img.shape[1], img.shape[0]))
        dx, dy = tx - cx, ty - cy
        if abs(dx) <= tol and abs(dy) <= tol:
            write_pos(tx, ty)
            return True
        sx, sy = dx * 1.4, dy * 1.4
        dist = max(abs(sx), abs(sy))
        n = max(1, math.ceil(dist / 10))
        for i in range(1, n + 1):
            ix = round(sx * i / n) - round(sx * (i - 1) / n)
            iy = round(sy * i / n) - round(sy * (i - 1) / n)
            mouse_move(q, ix, iy)
            time.sleep(0.02)
    write_pos(tx, ty)
    return False


def click(q, tx, ty, dbl=False, settle=0.08):
    moveabs(q, tx, ty)
    time.sleep(settle)
    mouse_button(q, 1)
    time.sleep(0.06)
    mouse_button(q, 0)
    if dbl:
        time.sleep(0.12)
        mouse_button(q, 1)
        time.sleep(0.06)
        mouse_button(q, 0)


def main():
    cmd = sys.argv[1]
    q = Qmp()
    try:
        if cmd == "pos":
            print(read_pos())
        elif cmd == "set":
            write_pos(int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "moveabs":
            moveabs(q, int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "click":
            click(q, int(sys.argv[2]), int(sys.argv[3]))
            print("ok")
        elif cmd == "dblclick":
            click(q, int(sys.argv[2]), int(sys.argv[3]), dbl=True)
            print("ok")
        elif cmd == "combo":
            mods = sys.argv[2].split(",")
            key_ = sys.argv[3]
            for m in mods:
                q.key(m, "down")
            time.sleep(0.05)
            q.key(key_, "down")
            time.sleep(0.05)
            q.key(key_, "up")
            for m in mods:
                q.key(m, "up")
            print("ok")
        elif cmd == "key":
            q.key(sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else "tap")
            print("ok")
        elif cmd == "screendump":
            print(q.screendump(sys.argv[2]))
        elif cmd == "hmp":
            print(q.hmp(" ".join(sys.argv[2:])))
        else:
            print(__doc__)
    finally:
        q.close()


if __name__ == "__main__":
    main()
