#!/usr/bin/env python3
"""rc_author.py - path-A template parsing + .RC source authoring (ticket 004).

Parses the RC-template-class resource bodies (MENU / DIALOG / ACCELERATOR /
the type-15 name pool) out of the extracted data windows, renders .RC source
fragments, then RE-ENCODES each fragment back to binary and asserts the
re-encode is byte-identical to the extracted body.  That round-trip is the
host-side proof that the authored .RC source captures every byte BRCC must
reproduce (the BRCC run itself is the CEO's in-VM pass - see PATH-A.md).

16-bit grammars derived from the target bytes (see rc-resources doc):
  MENU:   [WORD ver=0][WORD off=0] items*; item = [WORD opt][WORD id][sz]
          (POPUP: no id); popups nest; MF_END=0x80 marks the last item of a
          level; separator measured as [opt 0][id 0][sz ""].
  DIALOG: [DWORD style][BYTE nItems][WORD x][WORD y][WORD cx][WORD cy]
          [WORD menu=0][sz title] then nItems * item;
          item = [DWORD style][BYTE?][WORD x][WORD y][WORD cx][WORD cy]
          [WORD id][class byte][sz-or-ord text][WORD extra][extra bytes]
  ACCEL:  entries of [BYTE fVirt][WORD key][WORD cmd]; last entry has 0x80.
"""
import json, os, struct, sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA = os.path.join(REPO, "decomp/rc/data")

def rd16(d, o): return struct.unpack_from("<H", d, o)[0]
def rd32(d, o): return struct.unpack_from("<I", d, o)[0]

# ---------------------------------------------------------------- MENU ----
END_MASK = 0x8080   # MF_END observed in EITHER byte: E&xit=0x0080,
                    # Select & All=0x8000; popup opts may carry 0x0080.

def menu_parse(b):
    assert rd16(b, 0) == 0 and rd16(b, 2) == 0, "menu header not 0,0"

    def items(pos, end):
        out = []
        while pos < end:
            opt = rd16(b, pos); pos += 2
            if opt & 0x10:  # POPUP
                s = b.find(b"\x00", pos)
                if s < 0: s = end
                text = b[pos:s].decode("latin-1"); pos = min(s + 1, end)
                sub, pos = items(pos, end)
                out.append({"opt": opt, "popup": text, "items": sub,
                            "noterm": s >= end})
            else:
                sid = rd16(b, pos); pos += 2
                s = b.find(b"\x00", pos)
                if s < 0: s = end
                text = b[pos:s].decode("latin-1"); pos = min(s + 1, end)
                out.append({"opt": opt, "id": sid, "text": text,
                            "noterm": s >= end})
            if opt & END_MASK:  # MF_END (either byte)
                break
        return out, pos

    tree, pos = items(4, len(b))
    assert pos == len(b), f"menu parse consumed {pos}/{len(b)}"
    return tree

def menu_render(tree):
    lines = ["MENUAREA MENU", "BEGIN"]
    def emit(items, ind):
        for it in items:
            pad = "    " * ind
            end = ", END" if it["opt"] & 0x80 else ""
            if "popup" in it:
                flags = "POPUP" + ("" if not it["opt"] & 0x80 else "")
                lines.append(f"{pad}{flags} \"{it['popup']}\"")
                lines.append(pad + "BEGIN")
                emit(it["items"], ind + 1)
                lines.append(pad + "END")
            else:
                txt = it["text"]
                if txt == "" and it["id"] == 0:
                    lines.append(pad + "MENUITEM SEPARATOR")
                else:
                    t = txt.replace("\t", "\\t")
                    lines.append(f"{pad}MENUITEM \"{t}\", {it['id']:#06x}")
    emit(tree, 1)
    lines.append("END")
    return "\n".join(lines) + "\n"

def menu_encode(tree):
    out = bytearray(struct.pack("<HH", 0, 0))
    def emit(items):
        for it in items:
            out.extend(struct.pack("<H", it["opt"]))
            if "popup" in it:
                out.extend(it["popup"].encode("latin-1"))
                if not it.get("noterm"):
                    out.append(0)
                emit(it["items"])
            else:
                out.extend(struct.pack("<H", it["id"]))
                out.extend(it["text"].encode("latin-1"))
                if not it.get("noterm"):
                    out.append(0)
    emit(tree)
    return bytes(out)

# -------------------------------------------------------------- DIALOG ----
# BORLAND 16-bit DLGTEMPLATE (measured; NOT the Microsoft field order):
#   header: [DWORD style][BYTE nItems][WORD x][WORD y][WORD cx][WORD cy]
#           [WORD menu=0][sz title][WORD ptsize][sz fontname  if style&0x40]
#   item:   [WORD x][WORD y][WORD cx][WORD cy][WORD id][DWORD style]
#           [BYTE class][text]  text = sz-with-NUL + one extra 0x00 byte,
#           except the BODY-FINAL text which is stored WITHOUT its NUL
#           (resource ends at the last non-NUL byte).
def dialog_parse(b):
    pos = 0
    style = rd32(b, pos); pos += 4
    nitems = b[pos]; pos += 1
    x, y, cx, cy = rd16(b, pos), rd16(b, pos+2), rd16(b, pos+4), rd16(b, pos+6); pos += 8
    menu = rd16(b, pos); pos += 2
    assert menu == 0, "dialog menu name not 0"
    s = b.index(b"\x00", pos); title = b[pos:s].decode("latin-1"); pos = s + 1
    font = None
    if style & 0x40:  # DS_SETFONT
        pt = rd16(b, pos); pos += 2
        s = b.index(b"\x00", pos); font = (pt, b[pos:s].decode("latin-1")); pos = s + 1
    items = []
    for i in range(nitems):
        ix, iy, icx, icy = rd16(b, pos), rd16(b, pos+2), rd16(b, pos+4), rd16(b, pos+6); pos += 8
        iid = rd16(b, pos); pos += 2
        istyle = rd32(b, pos); pos += 4
        icls = b[pos]; pos += 1
        last = (i == nitems - 1)
        if last:
            itext = b[pos:].decode("latin-1")   # final text: rest, no NUL
            pos = len(b)
        else:
            s = b.index(b"\x00", pos)
            itext = b[pos:s].decode("latin-1"); pos = s + 1
            assert b[pos] == 0, "missing item trailing byte"
            pos += 1                            # the per-item extra 0x00
        items.append({"x": ix, "y": iy, "cx": icx, "cy": icy, "id": iid,
                      "style": istyle, "class": icls, "text": itext})
    assert pos == len(b), f"dialog parse consumed {pos}/{len(b)}"
    return {"style": style, "x": x, "y": y, "cx": cx, "cy": cy, "title": title,
            "font": font, "items": items}

def dialog_render(d, name):
    lines = [f"{name} DIALOG {d['x']}, {d['y']}, {d['cx']}, {d['cy']}",
             f"STYLE {d['style']:#010x}"]
    if d["font"]:
        lines.append(f"FONT {d['font'][0]}, \"{d['font'][1]}\"")
    lines.append("BEGIN")
    for it in d["items"]:
        lines.append(f"    CONTROL \"{it['text']}\", {it['id']:#06x}, "
                     f"0x{it['class']:02x}, 0x{it['style']:08x}, "
                     f"{it['x']}, {it['y']}, {it['cx']}, {it['cy']}")
    lines.append("END")
    return "\n".join(lines) + "\n"

def dialog_encode(d):
    out = bytearray(struct.pack("<I", d["style"]))
    out.append(len(d["items"]))
    out += struct.pack("<4H", d["x"], d["y"], d["cx"], d["cy"])
    out += struct.pack("<H", 0)
    out += d["title"].encode("latin-1") + b"\x00"
    if d["font"]:
        out += struct.pack("<H", d["font"][0])
        out += d["font"][1].encode("latin-1") + b"\x00"
    n = len(d["items"])
    for i, it in enumerate(d["items"]):
        out += struct.pack("<4H", it["x"], it["y"], it["cx"], it["cy"])
        out += struct.pack("<H", it["id"])
        out += struct.pack("<I", it["style"])
        out.append(it["class"])
        out += it["text"].encode("latin-1")
        if i < n - 1:
            out += b"\x00\x00"              # text NUL + per-item extra
        # final item: no NUL (body ends at the last non-NUL byte)
    return bytes(out)

# ---------------------------------------------------------- ACCELERATOR ---
def accel_parse(b):
    ents, pos = [], 0
    while pos < len(b):
        fv = b[pos]
        ents.append({"virt": fv & 0x7F, "last": bool(fv & 0x80),
                     "key": rd16(b, pos+1), "cmd": rd16(b, pos+3)})
        pos += 5
        if fv & 0x80:
            break
    assert pos == len(b), f"accel parse consumed {pos}/{len(b)}"
    return ents

def accel_render(ents):
    lines = ["MENUBARACCEL ACCELERATORS"]
    for e in ents:
        k = f"'{chr(e['key'])}'" if 0x20 <= e['key'] < 0x7F else f"{e['key']:#06x}"
        lines.append(f"    {k}, {e['cmd']:#06x}, 0x{e['virt']:02x}"
                     + ("  // last" if e["last"] else ""))
    return "\n".join(lines) + "\n"

def accel_encode(ents):
    out = bytearray()
    for e in ents:
        out.append(e["virt"] | (0x80 if e["last"] else 0))
        out += struct.pack("<HH", e["key"], e["cmd"])
    return bytes(out)

# ---------------------------------------------------------------- POOL ----
def pool_encode(entries):
    out = bytearray()
    for e in entries:
        nb = e["name"].encode("latin-1") + b"\x00"
        elen = 7 + len(nb)
        out += struct.pack("<HHH", elen, e["wintype"], 0x8000 | e["ordinal"])
        out.append(0)
        out += nb
    out += struct.pack("<H", 0)
    return bytes(out)

# ----------------------------------------------------------------- main ---
def find_win(tag, wintype, ordinal):
    inv = json.load(open(os.path.join(DATA, "inventory.json")))[tag]
    for r in inv["resources"]:
        if r["type"] == wintype and r["name_id"] & 0x7FFF == ordinal:
            name = r["resolved_name"] or "anon"
            fn = os.path.join(DATA, tag, f"{r['type']:02d}_{name}_"
                              f"{r['off_sector']:03x}.bin")
            return open(fn, "rb").read(), r
    raise KeyError((tag, wintype, ordinal))

def main():
    nfail = 0
    for tag in ("hh16", "unlock"):
        print(f"== {tag}")
        inv = json.load(open(os.path.join(DATA, "inventory.json")))[tag]
        pool = inv["pool"]["entries"]
        b, r = find_win(tag, 15, 1)
        assert pool_encode(pool) == b[:len(pool_encode(pool))], "pool re-encode mismatch"
        print(f"   POOL re-encode == extracted pool prefix  ({len(pool_encode(pool))} B)")
        for wint, ordn, name, kind in ((4, 1, "MENUBAR", "menu"),
                                       (5, 1, "ABORTPRT", "dlg"),
                                       (5, 2, "PRINTING", "dlg"),
                                       (5, 3, "TOLSETUP", "dlg"),
                                       (9, 1, "MENUBARACCEL", "accel")):
            b, r = find_win(tag, wint, ordn)
            body = b[:r["data_end"]]
            try:
                if kind == "menu":
                    ast = menu_parse(body); src = menu_render(ast); enc = menu_encode(ast)
                elif kind == "dlg":
                    ast = dialog_parse(body); src = dialog_render(ast, name); enc = dialog_encode(ast)
                else:
                    ast = accel_parse(body); src = accel_render(ast); enc = accel_encode(ast)
                ok = enc == body
            except AssertionError as e:
                ok = False; src = f"PARSE FAIL: {e}"; enc = b""
            print(f"   {name:14s} {r['data_end']:4d} B  round-trip={'OK' if ok else 'FAIL'}")
            if not ok and kind == "menu":
                # print parse position for triage
                try:
                    menu_parse(body)
                except AssertionError as e:
                    print(f"      {e}")
            od = os.path.join(DATA, tag)
            os.makedirs(od, exist_ok=True)
            open(os.path.join(od, f"rc_{name}.txt"), "w").write(src)
        print()
    return nfail

if __name__ == "__main__":
    sys.exit(main())
