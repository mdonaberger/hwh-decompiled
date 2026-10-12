#!/usr/bin/env python3
"""Decode SCNE resources and the shot-op stage law for the recomp.

SCNE layout (verified against SCENES1/2/3.RF, 2026-10-12):
  u16be w0, u16be w1, u16be w2, u16be scene_id
  u16be ambience_snd_id     (1500 + scene_id — the scene's ambience sound;
                             SCENES2.RF carries snd 1535..1552 for scenes
                             35..52)
  u16be 0
  u16be 0x0100 (version)
  u16be 0
  name block:  u16be len, len-2 bytes, 00 terminator (pad byte when the
               block would be odd) — the LEN FIELD COUNTS THE WHOLE BLOCK
               INCLUDING the 2-byte length prefix, so the next block starts
               at block_start + len. The old parser skipped 16+2+len+2,
               one byte past the long block and mis-split the trailer.
  long block:  same encoding ("in the arcade")
  trailer:     exactly 8 bytes = 4 x u16be [A, X, A, Y]; A = 306 (0x132)
               everywhere except SCNE 62 (320). X spans 17..196, Y spans
               343..507 across the inventory. No consumer in the decomp —
               see the trailer section below; no heuristic decode.

Stage law (VM-proven 2026-10-12, demo-vm-capture + bioclass-vm-capture,
NCC over realized-palette Im08 luma):
  op-18 field0 = the shot's SCENE KEY: scene = field0 + 24, backdrop =
  Im08 family scene*10. Confirmed at feature 11 -> SCNE 35 bathroom 350,
  12 -> 36 arcade 360, 14 -> 38 living room 380, 20 -> 44 school locker
  440, 36 -> 60 classroom 600. Feature 68 -> scene 92: no SCNE, no Im08
  family — the stage CLEARS (demo VM ticks 3135..3227 are black between
  `<<18 68 0>>` and `<<18 20 ...>>`).
  The op-5 scene sounds (id >= 1500 = 1500 + scene) are the SCNE ambience
  pairing (decomp FUN_10f0_04c1, main16_raw.c:18491-92 preloads SCNE p1 +
  Im08 p1*10..p1*10+9). In the demo both >=1500 cues (`<<5 1538>>`,
  `<<5 1544>>`) co-fire with shot ops 14/20 mapping to the same scenes,
  so the op-5 cut is redundant there; the recomp keeps it behind
  bg_override for the play_hhi `--bg` pin.

Variant roles (byte-proven 2026-10-12 from the 8-byte Im08 headers of
all 51 families in SCENES1/2/3.RF; print with `--dump`):
  +0  500x250 backdrop anchored (11,7) (family 24: 500x247). Always
      present — this is the play backdrop (family = scene*10).
  +1  foreground overlay anchored to the stage bottom, drawn OVER the
      actors: 351 bathroom counter 421x232 @(90,25); 361 arcade cabinet
      row + air-hockey table 500x246 @(11,11); 381 living-room phone
      table 439x85 @(11,173); 441 a FULL 500x250 second framing of the
      locker hall @(11,7); 601 classroom front desk 500x92 @(11,165).
      Families 63..66 (ver 0x0000, amb 0) carry no +1.
  +2/+3  92x46 (SCENES1: 94x48) @(0,0) scene-picker thumbnails; never
      drawn in playback.
The four variants are NOT alternate camera framings. VM discrimination
on the demo close-up windows (arcade ticks 1470..2010, bath
1035..1455): the VM stage matches the +0 backdrop at scale 1.0 offset
(0,0) — best-window luma NCC living 0.8654, arcade 0.8161, bath 0.6442
(actor occlusion), school = 440 + full-frame 441. The demo "close-ups"
are the same wide backdrop 1:1 plus full-height actor sprites and the
+1 overlay; the engine blit is pure translation (FUN_10f0_3e52, no
StretchBlt) and no variant-selection path exists in playback.

Trailer [A,X,A,Y] — NO reader anywhere in the recovered decomp: the
only 'SCNE'/'Im08' 4CC references are the FUN_10f0_04c1 range preload
(main16_raw.c:18491-92) and the single-sprite loader
(hh16_raw.c:23078); the per-type loaders sit behind the unrecovered
jumptable at 10f0:02c4, so field-level consumption is unrecovered.
Inventory (51 records): A = 306 for every ver 0x0100 record except
SCNE 62 'movies' (320); records 63..66 are ver 0x0000 / amb 0; the
modal row is (306,17,306,507) on 34 of 51; SCNE 15 also carries
w3 = 30 != its own id. Picker-UI metadata is the plausible reading
(+2/+3 are picker thumbnails) but stays UNPROVEN — decode it only from
a recovered consumer, never by heuristic.

"""
import struct


def _map_entries(rf, want):
    """Yield (rid, data_offset) for every `want`-type resource in rf."""
    with open(rf, 'rb') as f:
        header = f.read(256)
        dataOff, mapOff, dl, ml = struct.unpack_from('>IIII', header, 0)
        f.seek(mapOff)
        rm = f.read(ml)
        tlo = struct.unpack_from('>H', rm, 24)[0]
        n = struct.unpack_from('>H', rm, tlo)[0] + 1
        for i in range(n):
            code, cnt, refOff = struct.unpack_from('>4sHH', rm, tlo + 2 + i * 8)
            if code != want:
                continue
            rs = tlo + refOff
            for r in range(cnt + 1):
                rid = struct.unpack_from('>h', rm, rs + r * 12)[0]
                dhi = rm[rs + r * 12 + 5]
                dlo = struct.unpack_from('>H', rm, rs + r * 12 + 6)[0]
                yield rid, dataOff + ((dhi << 16) | dlo)


def read_res(rf, want, rid_want):
    for rid, doff in _map_entries(rf, want):
        if rid == rid_want:
            with open(rf, 'rb') as f:
                f.seek(doff)
                raw_len = struct.unpack('>I', f.read(4))[0]
                return f.read(raw_len)
    return None


def has_res(rf, want, rid_want):
    return any(rid == rid_want for rid, _ in _map_entries(rf, want))


def _block(d, off):
    """One length-prefixed pstring block: returns (text, next_off).

    len counts the whole block (prefix included); the text runs to the
    00 terminator inside it; a pad byte follows when the block is odd.
    """
    n = struct.unpack_from('>H', d, off)[0]
    raw = d[off + 2:off + n]
    text = raw.split(b'\x00', 1)[0].decode('mac_roman')
    return text, off + n


def decode(d):
    w = struct.unpack_from('>4H', d, 0)
    amb = struct.unpack_from('>H', d, 8)[0]
    z1 = struct.unpack_from('>H', d, 10)[0]
    ver = struct.unpack_from('>H', d, 12)[0]
    name, off = _block(d, 16)
    long, off = _block(d, off)
    rest = d[off:]
    trailer = [struct.unpack_from('>H', rest, i)[0] for i in range(0, len(rest), 2)]
    return dict(w=w, ambience=amb, z1=z1, ver=hex(ver), name=name, long=long, trailer=trailer)


# (rf, scene_id, shot-op fields observed while that scene is on stage).
# The stage scene IS the shot's field0 + 24 — every CASE below is a
# VM-verified pairing (backdrop family = scene*10; see module docstring).
CASES = [
    # demo: `<<18 14 ...>>` (Gary phone) puts the living room on stage;
    # VM ticks 315/585/2445 match Im08 380.
    ('iso_extract/SCENES2.RF', 38, ['18', '14', '1', '6', '57', '42', '1', '3', '7']),
    # demo: `<<18 11 ...>>` (Lilly) -> bathroom 350 @VM 1140/2715.
    ('iso_extract/SCENES2.RF', 35, ['18', '11', '1', '2', '122', '37', '2', '3', '4']),
    # demo: `<<18 12 ...>>` (Matt) -> arcade 360 @VM 1560/1815.
    ('iso_extract/SCENES2.RF', 36, ['18', '12', '1', '3', '156', '50', '1', '3', '4']),
    # demo: `<<18 20 ...>>` (school) -> locker hall 440 @VM 3242..end;
    # the preceding `<<18 68 0>>` (scene 92) CLEARS the stage.
    ('iso_extract/SCENES2.RF', 44, ['18', '20', '1', '6', '116', '59', '1', '0', '2']),
    # bioclass: `<<18 36 ...>>` -> classroom 600 @VM start..end (SCENES3).
    ('iso_extract/SCENES3.RF', 60, ['18', '36', '3', '10', '50', '8', '1', '0', '1']),
]

def im08_headers(rf):
    """rid -> (anchor_y, anchor_x, height, width) for every Im08 in rf.

    Header layout (44-byte sprite header, first 8 bytes, all u16be):
    +0 anchor_y, +2 anchor_x, +4 height, +6 width.
    """
    out = {}
    with open(rf, 'rb') as f:
        header = f.read(256)
        dataOff, mapOff, dl, ml = struct.unpack_from('>IIII', header, 0)
        f.seek(mapOff)
        rm = f.read(ml)
        tlo = struct.unpack_from('>H', rm, 24)[0]
        n = struct.unpack_from('>H', rm, tlo)[0] + 1
        for i in range(n):
            code, cnt, refOff = struct.unpack_from('>4sHH', rm, tlo + 2 + i * 8)
            if code != b'Im08':
                continue
            rs = tlo + refOff
            for r in range(cnt + 1):
                rid = struct.unpack_from('>h', rm, rs + r * 12)[0]
                dhi = rm[rs + r * 12 + 5]
                dlo = struct.unpack_from('>H', rm, rs + r * 12 + 6)[0]
                f.seek(dataOff + ((dhi << 16) | dlo))
                raw_len = struct.unpack('>I', f.read(4))[0]
                head = f.read(min(8, raw_len))
                if len(head) >= 8:
                    ay, ax, h, w = struct.unpack_from('>4H', head, 0)
                    out[rid] = (ay, ax, h, w)
    return out


def all_scne():
    """Every SCNE record across SCENES1/2/3: {scene_id: (rf_path, raw)}."""
    recs = {}
    for rf in ('iso_extract/SCENES1.RF', 'iso_extract/SCENES2.RF',
               'iso_extract/SCENES3.RF'):
        for rid, doff in _map_entries(rf, b'SCNE'):
            with open(rf, 'rb') as f:
                f.seek(doff)
                raw_len = struct.unpack('>I', f.read(4))[0]
                recs[rid] = (rf, f.read(raw_len))
    return recs


def dump_scene(rf, sid, d):
    """Full-record hex + field map for one SCNE (raw words, no guesses)."""
    print(f"=== SCNE {sid} ({rf}, {len(d)} bytes) ===")
    w = struct.unpack_from('>4H', d, 0)
    amb = struct.unpack_from('>H', d, 8)[0]
    z1 = struct.unpack_from('>H', d, 10)[0]
    ver = struct.unpack_from('>H', d, 12)[0]
    pad = struct.unpack_from('>H', d, 14)[0]
    print(f"  [0:8]   w0={w[0]:#06x} w1={w[1]:#06x} w2={w[2]:#06x} "
          f"scene_id={w[3]}"
          + ("  (w3 != record id)" if w[3] != sid else ""))
    amb_note = f" = 1500+{sid}" if amb == 1500 + sid else ""
    print(f"  [8:16]  ambience={amb}{amb_note}  z1={z1}  ver={ver:#06x}  pad={pad}")
    try:
        name, off = _block(d, 16)
        print(f"  [16:{off}] name block: len={struct.unpack_from('>H', d, 16)[0]} "
              f"{name!r}")
        long, off2 = _block(d, off)
        print(f"  [{off}:{off2}] long block: len={struct.unpack_from('>H', d, off)[0]} "
              f"{long!r}")
    except Exception as e:  # ver 0x0000 records: show raw instead of guessing
        print(f"  [16:..] block parse failed ({e}); raw words follow")
        off2 = 16
    trailer = struct.unpack_from('>4H', d, len(d) - 8)
    print(f"  [{len(d) - 8}:{len(d)}] trailer [A,X,A,Y] = {list(trailer)}")
    for i in range(0, len(d), 16):
        row = d[i:i + 16]
        hexs = ' '.join(f'{b:02x}' for b in row)
        print(f"  {i:04x}: {hexs}")


def dump_variants(rf, sid):
    """The scene's four Im08 variants with measured w/h/anchor."""
    inv = im08_headers(rf)
    fam = sid * 10
    cells = []
    for v, role in ((0, 'backdrop'), (1, 'fg overlay'), (2, 'thumb'), (3, 'thumb')):
        r = fam + v
        if r in inv:
            ay, ax, h, w = inv[r]
            cells.append(f"+{v} {w}x{h}@({ax},{ay}) [{role}]")
        else:
            cells.append(f"+{v} --")
    print(f"  Im08 family {fam}: " + '  '.join(cells))


def dump_trailers():
    """Trailer table across every SCNE record (see docstring: undecoded)."""
    recs = all_scne()
    print(f"{'SCNE':>4} {'w3':>3} {'ver':>6} {'amb':>5}   trailer [A,X,A,Y]")
    for rid in sorted(recs):
        rf, d = recs[rid]
        w3 = struct.unpack_from('>H', d, 6)[0]
        ver = struct.unpack_from('>H', d, 12)[0]
        amb = struct.unpack_from('>H', d, 8)[0]
        t = struct.unpack_from('>4H', d, len(d) - 8)
        print(f"{rid:>4} {w3:>3} {ver:#06x} {amb:>5}   {list(t)}")


if __name__ == '__main__':
    import sys
    args = sys.argv[1:]
    if args and args[0] == '--trailer':
        dump_trailers()
        raise SystemExit(0)
    if args and args[0] == '--dump':
        want = [int(a) for a in args[1:]] or [38, 39, 44, 35, 36, 60, 62]
        recs = all_scne()
        for sid in want:
            if sid not in recs:
                print(f"=== SCNE {sid}: NOT PRESENT in SCENES1/2/3 ===")
                continue
            rf, d = recs[sid]
            dump_scene(rf, sid, d)
            dump_variants(rf, sid)
        raise SystemExit(0)
    for rf, sid, shot in CASES:
        feature = int(shot[1])
        derived = feature + 24
        assert derived == sid, f"CASE drift: feature {feature} + 24 != SCNE {sid}"
        d = read_res(rf, b'SCNE', sid)
        info = decode(d)
        fam = sid * 10
        bg = 'present' if has_res(rf, b'Im08', fam) else 'MISSING'
        print(f"SCNE {sid}: name={info['name']!r} long={info['long']!r} "
              f"ambience={info['ambience']} -> Im08 family {fam} ({bg}) "
              f"w={info['w']} trailer={info['trailer']}")
        print(f"  shot: {shot} (field0={feature} -> SCNE {sid} = feature+24)")
