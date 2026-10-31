#!/usr/bin/env python3
"""score_window.py — 2026-10-21 compile-window scorer (CompilePrep).

Host-side. Scores the 76-TU CMPWIN OBJs against each module's census
B-column span (p1-roll3 §1 / p1-roll4 §1) and the band-fixes re-render
predictions, flags every row that moved outside its expected band, and
names the collapse-risk varargs rows (RecFmt/ScanFields/ErrBuild7/
RecFail10) + the must-hold rows.

Usage:
  python3 decomp/tools/score_window.py [OBJ_DIR] [--json OUT]
OBJ_DIR default: ~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/CMPWIN/OBJ
With no OBJs present, prints the target table (the pending state).

Per-fn rows resolve from each OBJ's _TEXT PUBDEFs (far publics);
fn span = next pubdef offset - this one (last = seglen - off).
"""
import os, re, struct, sys, json

# ---- target table (census B column, printed values verbatim) ----------
# {file: (ord, [per-fn target B] or None (group accounting), module_note)}
T = {
 # ord 26 (gid 0x10c8) — EH flag: E=EH(-Vf), A=app(-Vs)
 'ZH0048': ('26E', [412], ''),            'DX025C': ('26A', [237,129,76], ''),
 'DY0432': ('26A', [251], ''),            'DZ05C4': ('26E', [221], ''),
 'EA06C5': ('26A', [89], ''),             'EB0B10': ('26E', [1219], 'MUST fn09~1219; RecFmt collapse-risk'),
 'ZI1124': ('26E', [412], ''),            'EC1354': ('26E', [435,144,259,138], ''),
 'ED1814': ('26E', [429], 'RecFmt/ErrBuild7/RecFail10 collapse-risk'),
 'EE19C1': ('26A', [24,21,32,141], ''),   'EF1AB7': ('26E', [87,88,114], ''),
 'EG1CA2': ('26E', [745], 'MUST fn25~745; ScanFields collapse-risk'),
 # ord 28 (gid 0x10d8)
 'FA0039': ('28E', [21,428], ''),         'FB02E2': ('28A', [180], ''),
 'FC0396': ('28E', [608], ''),            'ZJ05A6': ('28E', [412], ''),
 'FD07BA': ('28E', [988], 'RecFmt/ErrBuild7/RecFail10 collapse-risk'),
 'FE0B9B': ('28A', [299], 'ScanFields collapse-risk'),
 'ZK0D82': ('28E', [412], ''),            'FF0F96': ('28E', [463], 'RecFmt collapse-risk (header)'),
 # ord 29 (gid 0x10e0)
 'ZL0048': ('29E', [412], ''),            'FG025C': ('29A', [124], ''),
 'FH06E3': ('29A', [581], 'MUST fn06~233 fn07~273 (literal arms hold)'),
 'FI0928': ('29A', [297], ''),            'FJ0A51': ('29A', [744], 'MUST-MISS fn11~744; class A/B CLOSED: -Vf md5-identical to -Vs (b2cfb22e) = EH OFF confirmed, +66 render residual'),
 'FK0D39': ('29E', [369], ''),            'FL0F0A': ('29E', [396], ''),
 'FM10EC': ('29A', [679], 'MUST fn20~586'), 'FO13C4': ('29E', [300], ''),
 'FP15CC': ('29A', [167], ''),            'FQ18D0': ('29A', [275], ''),
 'FR19E3': ('29A', [253], 'RecFmt collapse-risk'),
 # ord 30 (gid 0x10e8)
 'ZM0048': ('30E', [412], ''),            'GY025C': ('30A', [385], ''),
 'FT03F9': ('30E', [302], 'MUST module~302 (fn06 literal arms)'),
 'FU0527': ('30A', [89], ''),             'ZN05E4': ('30E', [412], ''),
 'FV07F8': ('30E', [422], ''),            'FX0A1E': ('30E', [211], ''),
 'FY0B4C': ('30E', [238], 'RecFmt/ErrBuild7/RecFail10 collapse-risk'),
 'FZ0C3A': ('30A', [375], ''),            'HA0DB1': ('30A', [297], 'ScanFields collapse-risk'),
 'ZO0F96': ('30E', [412], ''),            'HB11AA': ('30E', [417], ''),
 'HC13D5': ('30E', [293], 'RecFmt collapse-risk'), 'HD1542': ('30E', [231], 'RecFmt collapse-risk'),
 'HE1629': ('30A', [451], 'ScanFields collapse-risk'), 'ZP18BA': ('30E', [412], ''),
 'HF1ACE': ('30A', [342], ''),            'HG1C24': ('30A', [123], ''),
 # ord 31 (gid 0x10f0)
 'ZC0048': ('31E', [412], ''),            'SC025C': ('31A', [305], 'switch-collapse class'),
 'SD03B7': ('31A', [266], ''),            'SI04C1': ('31A', [96], 'ANOMALY: 216-EH data but census EH=N'),
 'WD05F9': ('31E', [708], 'MUST fn06~708 (literal arms hold)'),
 'WS0995': ('31E', [1270], 'MUST fn07~1270'),
 # ord 38 (gid 0x1128)
 'WA0039': ('38E', [1229], ''),           'ZD053A': ('38E', [532], ''),
 'SF0772': ('38E', [612], ''),            'WB0AC5': ('38E', [1281], ''),
 'ZE0FF8': ('38E', [532], ''),            'VE120C': ('38E', [630], ''),
 'SC14F6': ('38A', [144], ''),            'LI1586': ('38A', [167], ''),
 'LA166F': ('38A', [1204], ''),
 # ord 39 (gid 0x1130)
 'ZF0048': ('39E', [412], ''),            'ST025C': ('39A', [260], ''),
 'SB0360': ('39A', [244], ''),            'SX0454': ('39A', [290], 'dispatch-collapse cousin class'),
 'SO05A8': ('39E', [293], 'p1roll3 §4.5 A/B cell: -Vf vs -WD one cheap re-run'),
 'SD06CD': ('39A', [54], ''),             'EC0703': ('39A', [141], ''),
 # monster re-renders (band-fixes 2026-10-21 predictions)
 'TT025C': ('31A', [561], 'RERENDER: predicted 561±40 (prior 894); band [521,601]'),
 'RP0667': ('25E', [1269], 'RERENDER: predicted 880-940 (prior 492); band [880,940] vs target 1269'),
 'PL0FF3': ('25E', [882], 'RERENDER: predicted 480-510 (prior 350); band [480,510] vs target 882'),
 'MC3A0': ('HH16-WS', [5765], 'R5: predicted module 5834 (R4 5880); rows Raise 377/Menu 2161/Popup 253'),
}
VARARGS = {'ED1814','EG1CA2','FD07BA','FE0B9B','FY0B4C','HA0DB1','HD1542','HE1629','FR19E3','EB0B10'}

# ---- minimal standalone-OBJ OMF reader --------------------------------
def omf_records(buf):
    p = 0
    while p + 3 <= len(buf):
        t = buf[p]; ln = struct.unpack_from('<H', buf, p+1)[0]
        if ln == 0 or p + 3 + ln > len(buf): break
        yield t, buf[p+3:p+3+ln-1]  # payload excludes checksum
        p += 3 + ln
    # MODEND (0x8A/0x8B) ends the module; ignore trailing pad

def parse_obj(path):
    """Return {_TEXT_len, pubs=[(name, segname, off)], text_pubs sorted}."""
    buf = open(path, 'rb').read()
    lnames, segs = [], {}   # segidx -> (name, length)
    pubs = []; text_len = None; ledat = {}
    for t, pl in omf_records(buf):
        if t == 0x96:  # LNAMES
            p = 0; lnames = []
            while p < len(pl):
                n = pl[p]; lnames.append(pl[p+1:p+1+n].decode('latin1')); p += 1 + n
        elif t in (0x98, 0x99):  # SEGDEF / SEGDEF32
            p = 0
            attr = pl[p]; p += 1
            if attr & 0xE0 == 0:  # no ABS/4K: use alignment bits
                pass
            # ACBP byte: bit 2 (0x04) selects dword length? BCC16: length word
            if attr & 0x04:
                seglen = struct.unpack_from('<I', pl, p)[0]; p += 4
            else:
                seglen = struct.unpack_from('<H', pl, p)[0]; p += 2
            name_i, cls_i, ovl_i = pl[p], pl[p+1], pl[p+2]
            nm = lnames[name_i-1] if 0 < name_i <= len(lnames) else f'?{name_i}'
            segs[len(segs)+1] = (nm, seglen)
        elif t == 0xA0:  # LEDATA
            si = pl[0]; off = struct.unpack_from('<H', pl, 1)[0]
            ledat.setdefault(si, 0)
            ledat[si] = max(ledat[si], off + (len(pl) - 3))
        elif t in (0x90, 0x91):  # PUBDEF / PUBDEF32
            p = 0; p += 1  # group index
            si = pl[p]; p += 1
            base = 2 if t == 0x90 else 4
            nm, sl = segs.get(si, ('?', 0))
            while p + 1 <= len(pl):
                n = pl[p]
                if n == 0 or p + 1 + n + base > len(pl): break
                name = pl[p+1:p+1+n].decode('latin1'); p += 1 + n
                off = int.from_bytes(pl[p:p+base], 'little'); p += base
                pubs.append((name, nm, off))
        elif t in (0x8A, 0x8B):  # MODEND
            break
    if text_len is None:
        for si, (nm, sl) in segs.items():
            if nm == '_TEXT':
                text_len = max(sl, ledat.get(si, 0))
    tp = sorted([(off, name) for name, nm, off in pubs if nm == '_TEXT'])
    return text_len, tp, segs

def fn_sizes(text_len, tp):
    out = []
    for i, (off, name) in enumerate(tp):
        end = tp[i+1][0] if i+1 < len(tp) else text_len
        out.append((name, off, end - off))
    return out

# ---- scoring -----------------------------------------------------------
def main():
    objdir = sys.argv[1] if len(sys.argv) > 1 and not sys.argv[1].startswith('-') \
        else os.path.expanduser('~/Developer/forge.mitch.science/hwh-decompiled/.vm/work/CMPWIN/OBJ')
    jsout = None
    if '--json' in sys.argv:
        jsout = sys.argv[sys.argv.index('--json') + 1]
    rows = []
    for stem in sorted(T):
        ordcls, targets, note = T[stem]
        tsum = sum(targets)
        path = os.path.join(objdir, stem + '.OBJ')
        row = {'file': stem, 'class': ordcls, 'target_B': targets,
               'target_sum': tsum, 'note': note}
        if not os.path.exists(path):
            row['state'] = 'PENDING'
            rows.append(row); continue
        tl, tp, segs = parse_obj(path)
        row['state'] = 'OK'
        row['obj_text'] = tl
        row['delta'] = tl - tsum
        fns = fn_sizes(tl, tp) if tp else []
        row['obj_fn_sizes'] = [(n, s) for n, o, s in fns]
        flags = []
        # re-render bands
        if 'RERENDER' in note:
            m = re.search(r'band \[(\d+),(\d+)\]', note)
            if m:
                lo, hi = int(m.group(1)), int(m.group(2))
                flags.append('IN-BAND' if lo <= tl <= hi else 'OUT-OF-BAND')
        # must-holds: whole-file rows
        if 'MUST' in note and 'module~' not in note:
            flags.append('MUST-HOLD' if abs(row['delta']) <= 8 else 'MUST-MISS')
        if 'module~' in note:
            m = re.search(r'module~(\d+)', note)
            flags.append('MUST-HOLD' if abs(tl - int(m.group(1))) <= 8 else 'MUST-MISS')
        if stem in VARARGS:
            flags.append('VARARGS-RISK')
        if 'CLASS-CONFLICT' in note: flags.append('CLASS-CONFLICT')
        if 'ANOMALY' in note: flags.append('EH-ANOMALY')
        row['flags'] = flags
        rows.append(row)
    # console table
    print(f"{'file':8s} {'class':8s} {'tgt':>6s} {'obj':>6s} {'d':>6s}  flags")
    for r in rows:
        o = r.get('obj_text', '-')
        print(f"{r['file']:8s} {r['class']:8s} {r['target_sum']:6d} "
              f"{str(o):>6s} {str(r.get('delta','-')):>6s}  {','.join(r.get('flags',[])) or r.get('state','')}")
    # FJ0A51 A/B cell (the class-conflict row; see compile-window §5)
    ab = os.path.join(objdir, 'FJ0A51F.OBJ')
    if os.path.exists(ab):
        tl, tp, segs = parse_obj(ab)
        base = next(r for r in rows if r['file'] == 'FJ0A51')
        print(f"FJ0A51F  29E-AB   {base['target_sum']:6d} {tl:6d} {tl-base['target_sum']:6d}  "
              f"A/B vs -Vs {base['obj_text']}: "
              + ('EH CLASS WINS (closer to 744)' if abs(tl-744) < abs(base['obj_text']-744)
                 else 'HEADER WINS (EH OFF; +66 is render residual)'))
        if jsout:
            rows.append({'file': 'FJ0A51F', 'class': '29E-AB', 'target_B': [744],
                         'target_sum': 744, 'obj_text': tl, 'delta': tl-744,
                         'note': 'A/B cell: -Vf vs the -Vs 810; rule in compile-window §5'})
    if jsout:
        json.dump({'objdir': objdir, 'rows': rows}, open(jsout, 'w'), indent=1)
        print(f"[json] {jsout}")

if __name__ == '__main__':
    main()
