#!/usr/bin/env python3
"""QMP helper: send commands to the mac9 headless QEMU.
Usage: qmp.py status | shot <path.ppm> | key <qcode>[+qcode...] | type <text> |
       mouse <x> <y> | click | events <file>
"""
import json, socket, sys, time

SOCK = "/tmp/mac9/qmp.sock"

class QMP:
    def __init__(self):
        self.s = socket.socket(socket.AF_UNIX)
        self.s.connect(SOCK)
        self.f = self.s.makefile("rw")
        self.greeting = json.loads(self.f.readline())
        self.cmd("qmp_capabilities")

    def cmd(self, name, args=None):
        msg = {"execute": name}
        if args: msg["arguments"] = args
        self.f.write(json.dumps(msg) + "\n"); self.f.flush()
        while True:
            line = self.f.readline()
            if not line: raise RuntimeError("eof")
            r = json.loads(line)
            if "return" in r or "error" in r: return r

def kcode(c):
    special = {"return":"ret","esc":"esc","enter":"ret","tab":"tab","spc":"spc",
               "cmd":"meta_l","alt":"alt","ctrl":"ctrl","shift":"shift",
               "up":"up","down":"down","left":"left","right":"right",
               "delete":"backspace","backspace":"backspace","bs":"backspace",
               "dot":"dot","comma":"comma","minus":"minus","equal":"equal",
               "slash":"slash","semicolon":"semicolon","quote":"apostrophe",
               "space":"spc"}
    if c in special: return special[c]
    return c

def main():
    q = QMP()
    what = sys.argv[1] if len(sys.argv) > 1 else "status"
    if what == "status":
        print(json.dumps(q.cmd("query-status")))
    elif what == "shot":
        r = q.cmd("screendump", {"filename": sys.argv[2], "format": "png"})
        print(json.dumps(r))
    elif what == "key":
        keys = [kcode(k) for k in sys.argv[2].split("+")]
        down = [{"type":"key","data":{"down":True,"key":{"type":"qcode","data":k}}} for k in keys]
        up   = [{"type":"key","data":{"down":False,"key":{"type":"qcode","data":k}}} for k in reversed(keys)]
        q.cmd("input-send-event", {"events": down}); time.sleep(0.03)
        q.cmd("input-send-event", {"events": up})
        print("ok")
    elif what == "type":
        for ch in sys.argv[2]:
            keys = [kcode(ch.lower())]
            if ch.isupper() or ch in "~!@#$%^&*()_+{}|:\"<>?":
                keys = ["shift"] + [kcode(ch.lower())]
            down = [{"type":"key","data":{"down":True,"key":{"type":"qcode","data":k}}} for k in keys]
            up   = [{"type":"key","data":{"down":False,"key":{"type":"qcode","data":k}}} for k in reversed(keys)]
            q.cmd("input-send-event", {"events": down}); time.sleep(0.012)
            q.cmd("input-send-event", {"events": up}); time.sleep(0.012)
        print("typed")
    elif what == "mouse":
        x, y = int(sys.argv[2]), int(sys.argv[3])
        W, H = 1024, 768  # guest resolution
        qx = min(0x7FFF, max(0, x * 0x7FFF // (W - 1)))
        qy = min(0x7FFF, max(0, y * 0x7FFF // (H - 1)))
        q.cmd("input-send-event", {"events":[{"type":"abs","data":{"axis":"x","value":qx}},{"type":"abs","data":{"axis":"y","value":qy}}]})
        print("ok")
    elif what == "click":
        btn = sys.argv[2] if len(sys.argv) > 2 else "left"
        q.cmd("input-send-event", {"events":[{"type":"btn","data":{"down":True,"button":btn}}]})
        time.sleep(0.05)
        q.cmd("input-send-event", {"events":[{"type":"btn","data":{"down":False,"button":btn}}]})
        print("ok")
    elif what == "dblclick":
        x, y = int(sys.argv[2]), int(sys.argv[3])
        W, H = 1024, 768
        qx = min(0x7FFF, max(0, x * 0x7FFF // (W - 1)))
        qy = min(0x7FFF, max(0, y * 0x7FFF // (H - 1)))
        q.cmd("input-send-event", {"events":[{"type":"abs","data":{"axis":"x","value":qx}},{"type":"abs","data":{"axis":"y","value":qy}}]})
        for _ in range(2):
            q.cmd("input-send-event", {"events":[{"type":"btn","data":{"down":True,"button":"left"}}]})
            time.sleep(0.04)
            q.cmd("input-send-event", {"events":[{"type":"btn","data":{"down":False,"button":"left"}}]})
            time.sleep(0.09)
        print("ok")
    elif what == "raw":
        args = json.loads(sys.argv[2]) if len(sys.argv) > 2 else None
        print(json.dumps(q.cmd(sys.argv[2] if len(sys.argv) > 2 else "query-status", args)))
    elif what == "hmp":
        print(json.dumps(q.cmd("human-monitor-command", {"command-line": sys.argv[2]})))

if __name__ == "__main__":
    main()
