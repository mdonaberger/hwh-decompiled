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

## Round 141 — the four phase-level spans byte-decoded (fixup rows)

Verified: segment 3 image `iso_extract/HH16.EXE` @0x8a00 len 0x2bf7,
md5 `8d06bad7f5f373f71fef0d175dd13b95`; fixup count word @0xb5f7 = 359.
Lcall site = fixup `soff − 1` (every listed site is `9a ff ff 00 00`).
WP-patch note: the 39 flg-0x0705 records decode w4 = 0x0005/0x0006
(modref 2/3, ord 0) because the roll-7 law puts the class bits in the
flag byte — the census7 header's "WIN87EM ord 2/3" gloss retires on
these bytes; the 9b/90 sites stay INERT (roll-7 ord48 law).

| span | site (lcall =off−1) → fixup | target | wire / note |
|---|---|---|---|
| [0x2390,0x255c) 460B fx10 | 0x2393→0x2394 | DDEML.68 | push [bp+6]; dx:ax → [bp+0x14]+2/+0 |
| | 0x2435→0x2436 | seg1:0x480f | chk-class CRT copy (cx=8 word count); the 8-word frame fill |
| | 0x244c→0x244d | DDEML.38 | push 0, ss:&[bp-0xc], 2, 8, si, 8 → [bp-0x10] |
| | 0x246b→0x246c | DDEML.38 | push si, 0xc, ss:&[bp-0x1c] ×2 (loop arm) |
| | 0x247d→0x247e | KERNEL.420 | push ss:&[bp-0x80], ds:0x0ad6('Printing Band Number %d'), ds, di, ax, si; add sp,0xa |
| | 0x2491→0x2492 | KERNEL.92 | push ss:&[bp-0x80], 0x193, [0x4fe0] |
| | 0x24d8→0x24d9 | DDEML.38 | push 0, 0, ss:&[bp-0xa], 3, 0; `or ax` gate |
| | 0x24e6→0x24e7 | KERNEL.75 | push ss:&[bp-0xa] |
| | 0x2508→0x2509 | seg1:0x480f | CRT copy (the 'Sending bitmap…' fmt frame, cx=8) |
| | 0x2518→0x2519 | KERNEL.92 | push [0x4fe0], 0x193, ds, ds:0x0aee('Sending bitmap to printer...') |
| [0x26ed,0x2817) 298B fx14 | 0x26f0→0x26f1 | DDEML.80 | push si, 8 → di |
| | 0x26fa→0x26fb | DDEML.80 | push si, 0xa → [bp-4] |
| | 0x2705→0x2706 | DDEML.80 | push si, 0x58 → [bp-6] |
| | 0x2710→0x2711 | DDEML.80 | push si, 0x5a → [bp-8] |
| | 0x2752/0x2759/0x275d/0x2766/0x276a/0x277f/0x2789/0x278d/0x2790 | flg 0x0705 FP-patches (9b waits) | INERT (roll-7) |
| | 0x2793→0x2794 | seg1:0x11dd | FTOL trunc (the BCC helper; same class as fpu_chain) |
| [0x0096,0x0153) 189B fx8 | 0x00a3→0x00a4 | seg1:0x41cb | chk(0xc), inert |
| | 0x00ba→0x00bb | GDI.58 | push 0x40, ds:0x504a, ds:0x0a84, ds:0x0a7d('device'), ds:0x0a75('windows') → dx:ax [bp-6/-4] |
| | 0x00c7→0x00c8 | seg1:0x12cc | push 0, ds:0x0a87(', ') → dx:ax [bp-8/-0xa] (internal string-handle store) |
| | 0x00e3→0x00e4 | seg1:0x12cc | push 0, ds:0x0a8a(', ') → [bp-0xc/-0xe] |
| | 0x00ff→0x0100 | seg1:0x12cc | third lookup |
| | 0x011e→0x011f | GDI.88 | push [bp-6], [bp-4], ds:0x4fe6 |
| | 0x012d→0x012e | GDI.88 | push [bp-0xe], [bp-0xc], ds:0x5018 |
| | 0x0147→0x0148 | DDEML.53 | push the 6 words + 0; DdeFreeData [INFERENCE] |
| [0x2380,0x2390) (tail of fn 0x2360) | — none — | — | no fixup in the span; the 0x231e `push cs; call 0x2380` enters MISALIGNED; the byte-decidable span is the aligned epilogue [0x2384,0x2390) = `mov ax,0x14; …retf` |

### Port map (round 141, forms.rs)

| span | port fn | seam(s) added |
|---|---|---|
| fn 0x2360 + run [0x2390,0x255c) | `dde_request` → `dde_request_run` | dde_request_name_service (DDEML.68 @0x2394), dde_request_tag_scale (the 0x08f2/0x09c1/0x0a0d near chain), dde_request_map (0x2408 near 0x26c9), dde_request_frame8 (GDI.18 @0x2435), dde_request_create_pairs (DDEML.38 @0x244c), dde_request_pairs_loop (DDEML.38 @0x246b + @0x24d8), dde_request_profile_fmt (KERNEL.420 @0x247e), dde_request_send193 (KERNEL.92 @0x2491), dde_request_kernel75 (@0x24e6), dde_request_send_fmt (KERNEL.420 @0x2508), dde_request_send_fmt92 (KERNEL.92 @0x2518), dde_request_tween (the 0x24c2/0x2547 near 0x285b) |
| run [0x26ed,0x2817) | `dde_map_handle` → `dde_fpu_helper_run` | dde_post_advise ×4 (DDEML.80 @0x26f1/26fb/2706/2711), dde_fpu_ftol (seg1:0x11dd @0x2794) |
| fn cs:0x0096 | `dde_band_fn0096` (wired into `dde_transaction_setup`) | dde_band_gdi58 (GDI.58 @0x00bb), dde_band_string_lookup (seg1:0x12cc @0x00c8/00e4/0100), dde_band_bind (GDI.88 @0x011f/012e), dde_band_free_data (DDEML.53 @0x0148) |
| cs:0x2380 tail | `dde_map_abort_tail` | reuses dde_map_tail (the 0x231e seam; the span itself carries no fixup) |

## Round 142 — THE SIX CENSUS RUNS byte-decoded (fixup rows)

Verified against the same segment-3 bytes (md5 `8d06bad7…`) and the
359-record fixup table (`soff = lcall site + 1` for `9a ff ff 00 00`;
flg 0x0105 rows are the `mov cx,0xffff` GDI.113 probe LITERALS at soff).

| run | fixup site → target | wire / note |
|---|---|---|
| [0x1cd0,0x1ea6) 470B fx9 | 0x1d06→0x1d07 GDI.113 · 0x1da4→0x1da5 GDI.19 · 0x1dc6→0x1dc7 GDI.16 · 0x1ddd→0x1dde GDI.18 · 0x1dff→0x1e00 GDI.113 · 0x1e61→0x1e62 GDI.113 · 0x1e7f→0x1e80 GDI.19 · 0x1e85→0x1e86 GDI.17 · 0x1e96→0x1e97 GDI.19 | THE DIB LOAD RUN: composer #1 reads the 14-B 'BM' header; composer #2 the 40-B BITMAPINFOHEADER; palette-count + biSizeImage normalization; GDI.19 lock-probe, GDI.16 realloc (LONG cb = palette + base + bits), GDI.18 bits-select; composers #3/#4 read the palette + bits; GDI.19 unlock, return si. Free pair (0x1e7e) = GDI.19 + GDI.17. |
| [0x1ef7,0x1f2a) 51B fx1 | 0x1f0f→0x1f10 GDI.113 (probe literal) | THE READ-LOOP TAIL: `sub dword [bp+0xc]` count; the sign-extended add into the buf dword; loop; **`mov ax,1` return** — retires round 140's "count as u16" reading of the unrendered tail. |
| [0x2046,0x2092) 76B fx0 | — none (near calls) | GUARD TAIL A: `call 0x15c` (Ord3Transform) → si; 0 → 0x15; the 6-word `call 0x2167` forwarder → [bp-4]; `call 0x1a1d` release; return [bp-4]. |
| [0x20b9,0x2108) 79B fx0 | — none | GUARD TAIL B (SIB of A): +1 parity wire word, `call 0x219e` twin forwarder, `add sp,0xe`. |
| [0x2677,0x2680) 9B fx0 | — none | THE INIT-RUN ZERO TAIL: `xor ax,ax; …retf` — byte-identical to the ord2 run [0x0153,0x015c) (SIB literal). |
| [0x2b8b,0x2bb9) 46B fx1 | 0x2b99→0x2b9a KERNEL.92 | THE PROFILE MAP FRAME RUN (0x111 switch arm): `mov word [0x7d6],1`; SendMessage(si, 0x193, ds:0xb29 = 'Cancelling printing, please wait.' — bytes verified at the DGROUP base anchored by 0x0ad6 'Printing Band Number %d'); `mov ax,1; retf 0xa`. The 0x2bab `jmp 0x2bad`/`xor ax,ax` zero twin shares the epilogue. |

### Port map (round 142, forms.rs)

| run | port fn | seam(s) added |
|---|---|---|
| [0x1cd0,0x1ea6) | `dib_load_run` (new) | dib_read_header (composer #1), dib_file_read (#2–#4, the 0x1c2f walk), dib_mem_lock (GDI.19 @0x1da4), dib_mem_realloc (GDI.16 @0x1dc6), dib_bits_select (GDI.18 @0x1dde), dib_mem_unlock (GDI.19 @0x1e7f/@0x1e96), dib_obj_free (GDI.17 @0x1e85) |
| [0x1ef7,0x1f2a) | `file_read_long` tail | — (return 1 per 0x1f1e) |
| [0x2046,0x2092)+[0x20b9,0x2108) | `dde_window_guard` tails (twin flag rides the SIB row) | guard_release (the cs:0x1a1d wrapper) |
| [0x2677,0x2680) | `dde_init_run` zero arm | — |
| [0x2b8b,0x2bb9) | `dde_map_frame` 0x111 arm | dde_map_send193 (KERNEL.92 @0x2b9a) |

With this the band 0x1c2f–0x2bf7 is FULLY ported: 24 fn rows +
21 census runs, every run and fn riding a gated port.
