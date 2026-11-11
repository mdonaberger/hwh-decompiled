# DB0000 tail band (0x1c2f…0x2bf7) — the fixup law + per-fn import map

Round 140 (2026-11-11). Byte evidence: `iso_extract/HH16.EXE`, segment 3
(file 0x8a00, len 0x2bf7, md5 8d06bad7 = census7 roll-1). Fixups decode
per the census7 law (`src2/tools/twin_map.py::ne_segments` +
`census7.py::fix_targets`): the per-segment table rides IMMEDIATELY
AFTER the segment image — count word @0x8a00+0x2bf7 = 359 records,
record = `(flg2, soff2, w4_2, w6_2)`: import bit = `flg & 0x100`
(rflags byte1 bit0), modref = `w4 >> 1` (0-BASED), import ordinal /
target offset = `w6`. The `mov ax,N; lcall 0,0xffff` chk sites take
fixup `soff = N-site+2 → seg1:0x41cb` (the shared chk helper, inert).
The census7 record ordering is descending-soff; walk-as-measured spans
are unaffected.

Modref names (import-name table, counted strings, `cmod = ne+0x1E = 7`,
nameoff words `ne+0x28`, names `ne+0x2A`): 0 COMMDLG, 1 DDEML, 2 GDI,
3 KERNEL, 4 MMSYSTEM, 5 USER, 6 WIN87EM. The 39 WIN87EM FP-patch rows
(flg 0x0705, sited at `9b`/`90` bytes) = the roll-7 ord48 class, already
documented in `decomp/app/DB0000.CPP`; not repeated here.

## Per-fn import map (EVERY lcall in the band, fixup-anchored)

| fn span | site→fixup | target | wire (push order, low→high) |
|---|---|---|---|
| [0x1c2f,0x1c82) | 0x1c39→0x1c3d | seg1:0x41cb | chk(0) |
| | 0x1c67→0x1c69 | GDI.113 (flg 0x105, BYTE span) | `mov cx,0xffff; shl` byte-probe class (shape-cited, name [INFERENCE]) |
| [0x1c82,0x1cd0) | 0x1c8d→0x1c90 | seg1:0x41cb | chk(0x1c) |
| | 0x1c9c→0x1c9f | GDI.15 | push 2, push 0x428 → GetStockObject [INFERENCE] |
| | 0x1cab→0x1cae | GDI.18 | push si → SelectObject [INFERENCE] |
| | 0x1cbd→0x1cc0 | GDI.17 | push si → GetObject [INFERENCE] |
| [0x1ea6,0x1ef7) | 0x1eb1→0x1eb4 | seg1:0x41cb | chk(4) |
| | 0x1ee1→0x1ee4 | KERNEL.28 | push n(≤0x7fff), buf, fh → lseek/read pair [names per the Borland KERNEL ordinal map, INFERENCE] |
| [0x1f2a,0x1fae) | 0x1f35→0x1f38 | seg1:0x41cb | chk(8) |
| | 0x1f5a→0x1f5d | GDI.86 | push 0x7fff, buf, fh (flg 0x103) |
| | 0x1f94→0x1f97 | GDI.86 | push remaining, buf, fh |
| | 0x1f79→0x1f7b | GDI.113 (0x105) | byte-probe class |
| [0x1fbe,0x201f) | 0x1fc7→0x1fcb | seg1:0x41cb | chk(0xc); pure 32-bit field math |
| [0x201f,0x2046) | 0x2028→0x202d | seg1:0x41cb | chk(2); SIB[0x2092] 39-B literal pair |
| [0x2092,0x20b9) | 0x2098→0x20a0 | seg1:0x41cb | chk(2) |
| [0x2108,0x2139) | 0x2110→0x2116 | seg1:0x41cb | chk(2); tail `push cs; call 0x21d6` |
| [0x2167,0x219e) | 0x2171→0x2174 | seg1:0x41cb | chk(0); `push 0xcc0020` 6-word forwarder → 0x21d6 |
| [0x219e,0x21d6) | 0x21a8→0x21ab | seg1:0x41cb | chk(0); 6-word forwarder → 0x21d6 |
| [0x21d6,0x2280) | 0x21e0→0x21e4 | seg1:0x41cb | chk(0x14); composer |
| | →0x21ff | cs:0x2280 | near `push cs; call` |
| | →0x2210 | cs:0x2338 | near |
| | →0x2243 | cs:0x2360 | near |
| | →0x2258 | cs:0x255c | near |
| | →0x226d | cs:0x2584 | near |
| [0x2280,0x232d) | 0x2288→0x228e | seg1:0x41cb | chk(0x32) |
| | →0x22ad | cs:0x0096 | near (the band's 189-B fn) |
| | 0x22c5→0x22c8 | DDEML.7 | push 3, push h |
| | 0x22d5→0x22d8 | GDI.88 | push data, push b, push a, push ss:&block |
| | 0x2312→0x2315 | DDEML.377 | push h, push ss:&map(10 B) |
| [0x2338,0x2360) | 0x2342→0x2345 | seg1:0x41cb | chk(0) |
| | 0x234a→0x234d | DDEML.379 | push h; `or/jge` → 1/0 |
| [0x2360,0x2390) | 0x2368→0x236e | seg1:0x41cb | chk(0x7e) |
| | (request body) | DDEML.68 | push str, push inst (the 0x2379+ request arm) |
| [0x255c,0x2584) | 0x2566→0x2569 | seg1:0x41cb | chk(0); SIB[0x2338] twin |
| | 0x2571→0x2574 | DDEML.380 | push h; `or/jge` → 1/0 |
| [0x2584,0x25e7) | 0x258e→0x2592 | seg1:0x41cb | chk(2) |
| | 0x25aa→0x25ab | DDEML.378 | push si; `or/jge` init gate |
| | 0x25b6 (+1 = 0x25b7) | seg21:0x1241 | lcall seg21 (THE 21 lcall) → ax = str |
| | 0x25bf→0x25c0 | DDEML.34 | push 1, push str |
| | 0x25cf→0x25d0 | DDEML.68 | push si |
| | 0x25d8→0x25d9 | DDEML.51 | push [bp+6] |
| [0x25e7,0x2677) | 0x25f1→0x25f5 | seg1:0x41cb | chk(0x46) |
| | 0x25ff→0x2604 | KERNEL.51 | push [0x341c], 0xffff, 0xffff → dx:ax |
| | 0x2615→0x2618 | KERNEL.92 | push 0x7cc, ds, push [0x341c] → ax |
| | 0x2621→0x2626 | KERNEL.89 | push ax, [0x4fe2], [0x4fe4] |
| | 0x2638→0x263d | KERNEL.420 | push ss:&frame, 0xb0b, ds, data, w (add sp,0xc) |
| | 0x264c→0x2651 | KERNEL.92 | push ss:&frame, 0x191, push [0x4fe0] |
| | 0x2661→0x2666 | DDEML.75 | push p1, 0xffff, 0xffff; `<0 → ax 0xd` |
| [0x2680,0x26c9) | 0x2688→0x268d | seg1:0x41cb | chk(0) |
| | 0x269a→0x269d | KERNEL.53 | push [0x4fe0] |
| | 0x26b7→0x26ba | GDI.52 | push [0x4fe4], [0x4fe2] |
| [0x26c9,0x26ed) | 0x26d3→0x26d7 | seg1:0x41cb | chk(0x12) |
| | (map body) | DDEML.69 | push si (0x26e0 arm) |
| [0x2817,0x285b) | 0x2821→0x2824 | seg1:0x41cb | chk(0); `push 0xcc0020` 10-word forwarder → cs:0x285b |
| [0x2a91,0x2aa9) | 0x2a99→0x2a9e | seg1:0x41cb | chk(0); `mov ax,[0x7d6]` state getter |
| [0x2aa9,0x2b10) | 0x2ab3→0x2ab7 | seg1:0x41cb | chk(0x12) |
| | 0x2ac3→0x2ac7 | KERNEL.90 | push ss:&frame, push [0x4fe0] |
| | 0x2ad2→0x2ad5 | KERNEL.113 | push ss:&frame |
| | 0x2adc→0x2adf | KERNEL.114 | push ss:&frame |
| | 0x2aee→0x2af1 | KERNEL.109 | push 1,0,0,0, ss:&frame; `ax==0 && [0x7d6]==0 → 1` |
| [0x2b10,0x2b8b) | 0x2b1a→0x2b1e | seg1:0x41cb | chk(0x64) |
| | 0x2b52→0x2b55 | KERNEL.420 | push ss:&map(0x64), 0xb1d, ds:0x4fe6, ds:0x5018, ds:0x5018 (add sp,0x10) |
| | 0x2b68→0x2b6c | KERNEL.92 | push ss:&map, 0x192, push si |
| | 0x2b71→0x2b74 | DDEML.22 | push si, push 2 |
| | 0x2b78→0x2b79 | DDEML.23 | push ax |
| [0x2bb9,0x2bf7) | 0x2bc3→0x2bc7 | seg1:0x41cb | chk(0x3c) |
| | 0x2bd4→0x2bd8 | KERNEL.420 | push ss:&map(0x3c), 0xb4b, ds, push w (add sp,0xa) |
| | 0x2beb→0x2bef | KERNEL.92 | push ss:&map, 0x193, push [0x4fe0] |

## DDEML ordinal map (this band's ordinals; names [INFERENCE] per the
Windows 3.1 DDEML export order — the ordinal is the byte fact, the
name is the wire-shape-consistent citation)

34 DdeFreeDataHandle · 38 DdeCreateMessageOfPairs · 45
DdeCreateStringHandle · 51 DdeMapString · 52 DdeFreeString · 53
DdeFreeData · 68 DdeNameService · 69 DdePostClose · 75
DdeClientTransaction · 80 DdePostAdvise · 377/378/379/380/381 =
WM_DDE_* transaction helpers.

## Band census (round 140, walk-as-measured; fns + runs = 0x2bf7)

fns: 0x1c2f 83B, 0x1c82 78B, 0x1ea6 81B, 0x1f2a 132B, 0x1fbe 97B,
0x201f 39B (SIB 0x2092), 0x2108 49B, 0x2167 55B, 0x219e 56B, 0x21d6
170B, 0x2280 173B, 0x2338 40B (SIB 0x255c), 0x2360 48B, 0x255c 40B,
0x2584 99B, 0x25e7 144B, 0x2680 73B, 0x26c9 36B, 0x2817 68B, 0x2a91
24B, 0x2aa9 103B, 0x2b10 123B, 0x2bb9 62B.
runs: 0x1cd0-0x1ea6, 0x1ef7-0x1f2a, 0x2046-0x2092, 0x20b9-0x2108,
0x2139-0x2167, 0x232d-0x2338, 0x2390-0x255c, 0x2584-0x255c —,
0x2677-0x2680, 0x26ed-0x2817 (the FPU-helper run, 14 fx, 9 FP-patch
sites — the roll-1 census rows), 0x285b-0x2a09 (the FPU tween),
0x2a09-0x2a91 (the DEVMODE fn + its continuation), 0x2b8b-0x2bb9.
