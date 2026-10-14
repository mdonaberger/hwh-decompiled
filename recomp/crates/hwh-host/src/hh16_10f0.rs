//! HH16.EXE + UNLOCK.EXE seg 10f0 (NE segment row 31) — the sprite/image
//! engine: the image-buffer (gImageBuf) window manager, the sprite-record
//! cache list, the qwave sound-callback bind/dispose path, the sprite-table
//! get/load family, the cache-proxy (GetSprite/save+restore) wrappers, the
//! overlay (cursor) list, and the GPort save/restore-rect wrappers.
//!
//! # Provenance (both binaries, ported once citing both)
//!
//! HH16 seg-31 and UNLOCK seg-31 carry byte-level-equal code: capstone
//! CS_MODE_16 disassembly over both NE segments (HH16 @ file 0x53800 len
//! 0x6b82, UNLOCK @ 0x51c00 len 0x6a92; NE align shift 9, seg row 31 = label
//! 0x10f0 per `0x1000 + 8*(row-1)`; NE fixup blocks follow each segment's
//! data: `word count` + count×8B records `(type u8, flags u8, src u16,
//! tseg u16, toff u16)`, type 3 = far call/pointer at `src = call+1`) shows
//! all 89 decomp-defined function pairs with identical instruction streams;
//! the residual deltas are call-target address shifts plus 6 functions
//! where the two binaries' compilers fold 32-bit compares differently
//! (`mov ax,lo / or ax,hi / je` vs `cmp dword,0`: 008b, 26b7, 2870, 28db,
//! 370a, 3748). Every body below cites both binaries' offsets
//! (UNLOCK id in the ALIAS TABLE below).
//!
//! # Census — decomp-defined FUN_10f0_* bodies (89 in each binary)
//!
//! * LANDED elsewhere, not re-ported (4): `1651` (GPort copy-bits
//!   7-arg forwarder), `3e52` (blit dest builder), `3ef8` (animated-blit
//!   gate), `1ca9` (LoadSpritePtr parser) — PROGRESS rows 42-45 /
//!   framebuf + player + im08 laws.
//! * PORTED here, from decomp + raw asm (85): `0000 008b 0589 05ae 07c8
//!   080c 0848 085d 08a0 08c3 0992 09c8 09f0 0a10 0a51 0b3c 0b95 0bcf 0d55
//!   0dda 0ed7 0f44 110d 1126 11df 1270 12aa 14fb 15fc 1688 182d 18f4 1c55
//!   202a 2133 2232 2282 237b 24b9 24fd 25b7 2657 268d 26b7 2702 2745 2788
//!   27cb 2846 2870 28db 2a0f 2a32 2bb0 2be1 2c35 2cdb 2d55 3498 3524 35b3
//!   35f2 3621 368b 36b8 370a 3748 4116 42f3 438f 44c1 4518 4557 4eed 5b02
//!   5c82 5d2d 5f30 5f6a 63a6 66f0 67e0 6824 68c7 68e6`.
//!
//! # Census — Ghidra-unemitted bodies (122 prologue starts in each binary,
//! classified from raw asm, NOT ported here — no decomp body)
//!
//! * Real source-level bodies deferred with this census: `00c7` (cache
//!   sizing getter, fild/fstp of rec size, switch via cs:[bx+0x259]),
//!   `0261` (per-rec size setter, x87, calls 10a0:149a), `0c15` (image-ready
//!   test: 09f0 + `[0x2b3c] >= t`), `0c52` (load-and-lock: 0a51+08a0+0b95 +
//!   `[0x2b38]` deref), `0cb8` (`0bcf` thunk), `0cd1`/`0d0e` (slot set/get
//!   via 2a0f + rec+4 dword), `1491`/`14ca` (12aa/1651-style forwarders),
//!   `16b7`/`16e1` (draw-with-far-delta wrapper → 1010:2a91 gate +
//!   1018:06ff + 2a0f + size/delta locals + `[0x1498/0x149a]` fars),
//!   `1920/1973/19c6/1a3f/1a97/1c0f/2116` (dispose/purge family:
//!   1120_0fd1/0fe6/10c0_1450/10a8_03dd), `2a55/2a78/2ac3/2b12/2b61/2c0c`
//!   (make-rec variants), `2dd6` (`2d55` walk variant, end base+0xe458),
//!   `3014/3159/31ed/32e6` (menu/button-op plumbing: 1060_0042/5143/0665/
//!   486b, 1098_1cce, 1128_0060), `37d0` (3748 variant, type-1 filter),
//!   `3837` (1120_03cc/0436 context setter), `3a91` (`sprite id invalid`
//!   fatal wrapper), `3ad9/3cfe` (hot-rect scan: 10a0_0b83, 1118_0cfe/
//!   0f10, 1128_05bb/0652), `4052/415a/421d` (rect-offset variants),
//!   `45e4-5a70 range` (GButtonOp/panel setters — 1060_30b4/4e60/50d3/
//!   5110/5143/5170/519d/51b4/51cb/51e2/5271/5286/540a/55c7/5766/57c4,
//!   1050_1ac5, 10a0_04a7, 10e8_061e/0886/0865, 1090_0000/003a, 1098_16d0/
//!   1744/276d, 1030_0260/07b7, 1090_0c7d), `5d4c-6b4e range` (overlay/
//!   cursor ops — 64d7 full add/remove, 6689/6872/689d/6952/69e1/6a9e/
//!   6ac2/6ae9/6b0e/6b4e, 1088_0a8a/0aa8/0ac6, 1128_0000/0060/0432/0504/
//!   0652, 10e0_0cc1, 1020_0c15). All addressed by exact range in this
//!   census; a follow-up wave ports them from asm.
//! * Compiler residue (classify-only): none observed — every extra
//!   prologue begins a coherent body with the Borland smart prologue and a
//!   terminating `retf`; no pure thunk/data blobs found in row 31.
//!
//! # UNLOCK 10f0 ALIAS TABLE (wave-30, byte-verified)
//!
//! unlock_raw.c defines 89 `FUN_10f0_*` bodies whose ids are offset-shifted
//! against hh16_raw.c (Ghidra laid both binaries out separately). Start
//! shift UN+0x44 = HH through the 0545-2673 range, growing across the fold
//! cluster (+0x59 at 2817, +0x64 at 2877, +0x7b from 2994, +0x93/+0x94 at
//! 3405/36b4 — HH16's longer fold bodies pull it ahead), and a steady
//! +0xf0 from 3d62 to the segment end (67f6+0xf0=68e6). Every UNLOCK id in
//! the table below was matched to its ported body by normalized
//! instruction-stream comparison: per-body capstone CS_MODE_16
//! disassembly from the smart prologue (`8c d0 90 45 55 8b ec` — exactly
//! 211 occurrences in each binary = these 89 decomp bodies + the 122
//! unemitted census starts) to the terminating `retf`, with near
//! call/jmp/jcc targets → (prologue-start ordinal, delta-from-start) and
//! DGROUP-carrying words resolved through the twin map. Far-call fixups
//! follow `t1 → label 0x1000 + 8*(t1−1)` in BOTH binaries (UNLOCK's fixup
//! segment index = table row − 4: its 10f0 is table row 35 / fixup t1 31,
//! HH16's table row 31 / t1 31; the 245-248 `t1=1` records per binary are
//! the `1000:41cb` stack-check calls).
//!
//! DGROUP twin map (asm-derived, decomp-cross-checked; HH → UN):
//! * strings + the 0x2b38-0x2b66 scalars: −0x714 (0x2b38↔0x2424 image-buf
//!   far pair, 0x2ce5↔0x25d1 `s_ImageToRegion...`, 0x2e0b↔0x26f7
//!   `s_sprite_id_invalid`);
//! * rects/cache ends/sentinel: −0x918 (0x884a↔0x7f32 slot-table far
//!   pair, 0x884e↔0x7f36 sentinel, 0x8892/0x8896↔0x7f7a/0x7f7e cache
//!   ends, 0x62d2↔0x59ba rects, 0x6312↔0x59fa view rect);
//! * one lone pair 0xf74↔0x862 (−0x712; the hh16_10e0-documented sound
//!   scalar, referenced by 1ca9/1c65).
//!
//! Row classes: `exact` = every instruction word equal (57); `twin` =
//! equal modulo twin-mapped DGROUP words (23); `twin+div` = twin plus a
//! real build divergence (3); `fold` = the compilers folded 32-bit
//! compares / far arithmetic differently (6 — verified aliases; NO
//! UNLOCK-only bodies exist, nothing needed porting). Build divergences
//! (UNLOCK ships a smaller demo configuration; ported bodies keep the
//! HH16 constants — byte truth per binary):
//! * slot-table alloc 0xf9fc = 15999 slots vs HH16 0x1e45c = 30999
//!   (`0000`); valid-id bound 1..=15999 vs 1..=30999 (`2673` clear loop,
//!   `2817`/`2870`);
//! * ImageToRegion trace cap 0x3c8b (decomp `< 0x3c8c`) vs 0x752f
//!   (`< 30000`) (`0d11`/`0d55`, `1c11`/`1c55`).
//!
//! Same-offset id COINCIDENCES — id equality means nothing across the
//! binaries: UNLOCK 07c8 is free_newest (HH16 080c), 24b9 is wave_clear
//! (HH16 24fd), 66f0 is paint_overlays (HH16 67e0); only 0000 and 008b
//! are genuinely shared. The 2d55 entry once listed in the fold note
//! above does not fold — UNLOCK 2cda law-matches dispose_2d55 exactly
//! (asm wins).
//!
//! | UNLOCK id | UN 10f0 asm | HH16 id | seg-31 asm | class | decomp u/h | evidence |
//! |---|---|---|---|---|---|---|
//! | FUN_10f0_0000 | 0000-008a | FUN_10f0_0000 | 0000-008a | twin+div | u:30733 h:30928 | alloc UN 0xf9fc (15999 slots) vs HH 0x1e45c (30999) |
//! | FUN_10f0_008b | 008b-00c5 | FUN_10f0_008b | 008b-00c6 | fold | u:30785 h:30980 | UN `cmp dword [ds],0` vs HH `mov ax,[ds]/or ax,[ds+2]` |
//! | FUN_10f0_0545 | 0545-0569 | FUN_10f0_0589 | 0589-05ad | twin | u:30805 h:31000 | 3 twin words |
//! | FUN_10f0_056a | 056a-0783 | FUN_10f0_05ae | 05ae-07c7 | twin | u:30832 h:31027 | 16 twin words |
//! | FUN_10f0_0784 | 0784-07c1 | FUN_10f0_07c8 | 07c8-0805 | twin | u:30893 h:31088 | 6 twin words |
//! | FUN_10f0_07c8 | 07c8-07fd | FUN_10f0_080c | 080c-0841 | twin | u:30912 h:31107 | 5 twin words; SAME-OFFSET COINCIDENCE: UN 07c8 is free-NEWEST (HH 080c), not free_oldest_07c8 |
//! | FUN_10f0_0804 | 0804-0818 | FUN_10f0_0848 | 0848-085c | exact | u:30931 h:31126 | all words equal |
//! | FUN_10f0_0819 | 0819-085b | FUN_10f0_085d | 085d-089f | exact | u:30945 h:31140 | all words equal |
//! | FUN_10f0_085c | 085c-087e | FUN_10f0_08a0 | 08a0-08c2 | exact | u:30969 h:31164 | all words equal |
//! | FUN_10f0_087f | 087f-094d | FUN_10f0_08c3 | 08c3-0991 | twin | u:30988 h:31183 | 20 twin words |
//! | FUN_10f0_094e | 094e-0983 | FUN_10f0_0992 | 0992-09c7 | twin | u:31033 h:31228 | 4 twin words |
//! | FUN_10f0_0984 | 0984-09ab | FUN_10f0_09c8 | 09c8-09ef | twin | u:31052 h:31247 | 1 twin word |
//! | FUN_10f0_09ac | 09ac-09cb | FUN_10f0_09f0 | 09f0-0a0f | exact | u:31069 h:31264 | all words equal |
//! | FUN_10f0_09cc | 09cc-09ec | FUN_10f0_0a10 | 0a10-0a30 | twin | u:31084 h:31279 | 1 twin word |
//! | FUN_10f0_0a0d | 0a0d-0af7 | FUN_10f0_0a51 | 0a51-0b3b | twin | u:31100 h:31295 | 19 twin words |
//! | FUN_10f0_0af8 | 0af8-0b50 | FUN_10f0_0b3c | 0b3c-0b94 | twin | u:31142 h:31337 | 2 twin words |
//! | FUN_10f0_0b51 | 0b51-0b8a | FUN_10f0_0b95 | 0b95-0bce | twin | u:31165 h:31360 | 5 twin words |
//! | FUN_10f0_0b8b | 0b8b-0bd0 | FUN_10f0_0bcf | 0bcf-0c14 | twin | u:31184 h:31379 | 6 twin words |
//! | FUN_10f0_0d11 | 0d11-0d95 | FUN_10f0_0d55 | 0d55-0dd9 | twin+div | u:31206 h:31401 | trace cap UN 0x3c8b (decomp `< 0x3c8c`) vs HH 0x752f (`< 30000`) |
//! | FUN_10f0_0d96 | 0d96-0e92 | FUN_10f0_0dda | 0dda-0ed6 | exact | u:31234 h:31429 | all words equal |
//! | FUN_10f0_0e93 | 0e93-0eff | FUN_10f0_0ed7 | 0ed7-0f43 | exact | u:31307 h:31502 | all words equal |
//! | FUN_10f0_0f00 | 0f00-10c8 | FUN_10f0_0f44 | 0f44-110c | twin | u:31330 h:31525 | 4 twin words |
//! | FUN_10f0_10c9 | 10c9-10e1 | FUN_10f0_110d | 110d-1125 | exact | u:31441 h:31636 | all words equal |
//! | FUN_10f0_10e2 | 10e2-119a | FUN_10f0_1126 | 1126-11de | exact | u:31456 h:31651 | all words equal |
//! | FUN_10f0_119b | 119b-122b | FUN_10f0_11df | 11df-126f | exact | u:31486 h:31681 | all words equal |
//! | FUN_10f0_122c | 122c-1265 | FUN_10f0_1270 | 1270-12a9 | exact | u:31566 h:31761 | all words equal |
//! | FUN_10f0_1266 | 1266-144c | FUN_10f0_12aa | 12aa-1490 | exact | u:31583 h:31778 | all words equal |
//! | FUN_10f0_14b7 | 14b7-15b7 | FUN_10f0_14fb | 14fb-15fb | twin | u:31706 h:31900 | 1 twin word |
//! | FUN_10f0_15b8 | 15b8-160c | FUN_10f0_15fc | 15fc-1650 | exact | u:31746 h:31940 | all words equal |
//! | FUN_10f0_160d | 160d-1643 | FUN_10f0_1651 | 1651-1687 | exact | u:31765 h:31959 | all words equal (landed: GPort copy-bits 7-arg fwd) |
//! | FUN_10f0_1644 | 1644-1672 | FUN_10f0_1688 | 1688-16b6 | exact | u:31808 h:32002 | all words equal |
//! | FUN_10f0_17e9 | 17e9-18af | FUN_10f0_182d | 182d-18f3 | twin | u:31848 h:32042 | 2 twin words |
//! | FUN_10f0_18b0 | 18b0-18db | FUN_10f0_18f4 | 18f4-191f | exact | u:31901 h:32095 | all words equal |
//! | FUN_10f0_1c11 | 1c11-1c64 | FUN_10f0_1c55 | 1c55-1ca8 | twin+div | u:31920 h:32114 | trace cap UN 0x3c8b vs HH 0x752f |
//! | FUN_10f0_1c65 | 1c65-1fe5 | FUN_10f0_1ca9 | 1ca9-2029 | twin | u:31944 h:32138 | 2 twin words (landed: LoadSpritePtr parser) |
//! | FUN_10f0_1fe6 | 1fe6-20d1 | FUN_10f0_202a | 202a-2115 | exact | u:32277 h:32470 | all words equal |
//! | FUN_10f0_20ef | 20ef-21e0 | FUN_10f0_2133 | 2133-2224 | exact | u:32354 h:32547 | all words equal |
//! | FUN_10f0_21ee | 21ee-223d | FUN_10f0_2232 | 2232-2281 | exact | u:32468 h:32661 | all words equal |
//! | FUN_10f0_223e | 223e-2336 | FUN_10f0_2282 | 2282-237a | exact | u:32492 h:32685 | all words equal |
//! | FUN_10f0_2337 | 2337-2474 | FUN_10f0_237b | 237b-24b8 | exact | u:32547 h:32742 | all words equal |
//! | FUN_10f0_2475 | 2475-24b8 | FUN_10f0_24b9 | 24b9-24fc | exact | u:32596 h:32791 | all words equal |
//! | FUN_10f0_24b9 | 24b9-2572 | FUN_10f0_24fd | 24fd-25b6 | exact | u:32618 h:32813 | all words equal; SAME-OFFSET COINCIDENCE: UN 24b9 is wave_clear (HH 24fd), not stamp_loaded_24b9 |
//! | FUN_10f0_2573 | 2573-2612 | FUN_10f0_25b7 | 25b7-2656 | exact | u:32670 h:32865 | all words equal |
//! | FUN_10f0_2613 | 2613-2648 | FUN_10f0_2657 | 2657-268c | exact | u:32699 h:32894 | all words equal |
//! | FUN_10f0_2649 | 2649-2672 | FUN_10f0_268d | 268d-26b6 | exact | u:32716 h:32911 | all words equal |
//! | FUN_10f0_2673 | 2673-26a8 | FUN_10f0_26b7 | 26b7-2701 | fold | u:32732 h:32927 | UN `shl reg,2/les/add` vs HH `FUN_1000_3a24` far-arith; UN clears 15999 slots vs HH 30999 |
//! | FUN_10f0_26a9 | 26a9-26eb | FUN_10f0_2702 | 2702-2744 | exact | u:32756 h:32954 | all words equal |
//! | FUN_10f0_26ec | 26ec-272e | FUN_10f0_2745 | 2745-2787 | exact | u:32776 h:32974 | all words equal |
//! | FUN_10f0_272f | 272f-2771 | FUN_10f0_2788 | 2788-27ca | exact | u:32796 h:32994 | all words equal |
//! | FUN_10f0_2772 | 2772-27ec | FUN_10f0_27cb | 27cb-2845 | twin | u:32816 h:33014 | 2 twin words |
//! | FUN_10f0_27ed | 27ed-2816 | FUN_10f0_2846 | 2846-286f | exact | u:32850 h:33048 | all words equal |
//! | FUN_10f0_2817 | 2817-2876 | FUN_10f0_2870 | 2870-28da | fold | u:32867 h:33065 | UN `shl reg,2`+plain base vs HH far-arith; bound 15999 vs 30999; s_sprite_id_invalid 0x26f7/0x2e0b |
//! | FUN_10f0_2877 | 2877-2986 | FUN_10f0_28db | 28db-2a01 | fold | u:32890 h:33089 | UN plain slot arith vs HH far-arith; inner calls UN 2817/1c11/2772 = HH 2870/1c55/27cb |
//! | FUN_10f0_2994 | 2994-29b6 | FUN_10f0_2a0f | 2a0f-2a31 | exact | u:32950 h:33152 | all words equal |
//! | FUN_10f0_29b7 | 29b7-29d9 | FUN_10f0_2a32 | 2a32-2a54 | exact | u:32965 h:33167 | all words equal |
//! | FUN_10f0_2b35 | 2b35-2b65 | FUN_10f0_2bb0 | 2bb0-2be0 | exact | u:32980 h:33182 | all words equal |
//! | FUN_10f0_2b66 | 2b66-2b90 | FUN_10f0_2be1 | 2be1-2c0b | exact | u:33000 h:33202 | all words equal |
//! | FUN_10f0_2bba | 2bba-2c5f | FUN_10f0_2c35 | 2c35-2cda | exact | u:33016 h:33218 | all words equal |
//! | FUN_10f0_2c60 | 2c60-2cd9 | FUN_10f0_2cdb | 2cdb-2d54 | exact | u:33054 h:33256 | all words equal |
//! | FUN_10f0_2cda | 2cda-2d5a | FUN_10f0_2d55 | 2d55-2dd5 | exact | u:33088 h:33290 | all words equal |
//! | FUN_10f0_3405 | 3405-346c | FUN_10f0_3498 | 3498-34ff | exact | u:33121 h:33323 | all words equal |
//! | FUN_10f0_3491 | 3491-351f | FUN_10f0_3524 | 3524-35b2 | exact | u:33149 h:33351 | all words equal |
//! | FUN_10f0_3520 | 3520-355e | FUN_10f0_35b3 | 35b3-35f1 | exact | u:33180 h:33382 | all words equal |
//! | FUN_10f0_355f | 355f-358d | FUN_10f0_35f2 | 35f2-3620 | exact | u:33202 h:33404 | all words equal |
//! | FUN_10f0_358e | 358e-35f7 | FUN_10f0_3621 | 3621-368a | exact | u:33218 h:33420 | all words equal |
//! | FUN_10f0_35f8 | 35f8-3624 | FUN_10f0_368b | 368b-36b7 | exact | u:33246 h:33448 | all words equal |
//! | FUN_10f0_3625 | 3625-3676 | FUN_10f0_36b8 | 36b8-3709 | exact | u:33264 h:33466 | all words equal |
//! | FUN_10f0_3677 | 3677-36b3 | FUN_10f0_370a | 370a-3747 | fold | u:33285 h:33487 | UN `cmp dword` vs HH `mov/or` |
//! | FUN_10f0_36b4 | 36b4-3714 | FUN_10f0_3748 | 3748-37cf | fold | u:33305 h:33507 | fold inverted (UN `cmp dword`, HH `mov/or`); UN calls 085c/3625 = HH 08a0/36b8; walk end base+0xf9fc vs base+0xe45c |
//! | FUN_10f0_3d62 | 3d62-3e07 | FUN_10f0_3e52 | 3e52-3ef7 | exact | u:33338 h:33546 | all words equal (landed: blit dest builder) |
//! | FUN_10f0_3e08 | 3e08-3f61 | FUN_10f0_3ef8 | 3ef8-4051 | exact | u:33371 h:33579 | all words equal (landed: animated-blit gate) |
//! | FUN_10f0_4026 | 4026-4069 | FUN_10f0_4116 | 4116-4159 | exact | u:33439 h:33647 | all words equal |
//! | FUN_10f0_4203 | 4203-429e | FUN_10f0_42f3 | 42f3-438e | exact | u:33461 h:33669 | all words equal |
//! | FUN_10f0_429f | 429f-4350 | FUN_10f0_438f | 438f-4440 | exact | u:33490 h:33698 | all words equal |
//! | FUN_10f0_43d1 | 43d1-4427 | FUN_10f0_44c1 | 44c1-4517 | exact | u:33519 h:33727 | all words equal |
//! | FUN_10f0_4428 | 4428-4466 | FUN_10f0_4518 | 4518-4556 | exact | u:33545 h:33753 | all words equal |
//! | FUN_10f0_4467 | 4467-44f3 | FUN_10f0_4557 | 4557-45e3 | exact | u:33591 h:33801 | all words equal |
//! | FUN_10f0_4dfd | 4dfd-4e85 | FUN_10f0_4eed | 4eed-4f75 | exact | u:33622 h:33828 | all words equal |
//! | FUN_10f0_5a12 | 5a12-5b91 | FUN_10f0_5b02 | 5b02-5c81 | exact | u:33667 h:33873 | all words equal |
//! | FUN_10f0_5b92 | 5b92-5c3c | FUN_10f0_5c82 | 5c82-5d2c | exact | u:33760 h:33967 | all words equal |
//! | FUN_10f0_5c3d | 5c3d-5c5b | FUN_10f0_5d2d | 5d2d-5d4b | exact | u:33850 h:34057 | all words equal |
//! | FUN_10f0_5e40 | 5e40-5e79 | FUN_10f0_5f30 | 5f30-5f69 | twin | u:33885 h:34092 | 7 twin words |
//! | FUN_10f0_5e7a | 5e7a-5f65 | FUN_10f0_5f6a | 5f6a-6055 | twin | u:33909 h:34116 | 7 twin words |
//! | FUN_10f0_62b6 | 62b6-6348 | FUN_10f0_63a6 | 63a6-6438 | twin | u:33991 h:34198 | 7 twin words |
//! | FUN_10f0_6600 | 6600-66ef | FUN_10f0_66f0 | 66f0-67df | twin | u:34034 h:34241 | 5 twin words |
//! | FUN_10f0_66f0 | 66f0-6733 | FUN_10f0_67e0 | 67e0-6823 | exact | u:34158 h:34365 | all words equal; SAME-OFFSET COINCIDENCE: UN 66f0 is paint_overlays (HH 67e0), not overlays_paint_66f0 |
//! | FUN_10f0_6734 | 6734-6781 | FUN_10f0_6824 | 6824-6871 | exact | u:34183 h:34390 | all words equal |
//! | FUN_10f0_67d7 | 67d7-67f5 | FUN_10f0_68c7 | 68c7-68e5 | twin | u:34205 h:34412 | 1 twin word |
//! | FUN_10f0_67f6 | 67f6-6861 | FUN_10f0_68e6 | 68e6-6951 | twin | u:34224 h:34431 | 5 twin words |
//!
//! # ASM-vs-decomp corrections (byte-verified, HH16 bytes)
//!
//! * `0b3c` (cache-list insert) does **not** write `[0x8892]` — decomp
//!   line 31348 `*(undefined4 *)0x8892 = param_1` has no counterpart in
//!   the bytes (`0b3c-0b94` contains only `mov eax,[0x8892]` at 0x0b4e and
//!   four es:[bx] link stores). ASM WINS: `[0x8892]`/`[0x8896]` are written
//!   exactly once in the whole binary (init in `0000`, both = `ds:0x884e`),
//!   so `07c8`'s tail-sentinel test and `080c`'s head-sentinel test can
//!   never pass at runtime — the automatic free-oldest/free-newest path is
//!   permanently inert and cache nodes are reclaimed only through the
//!   explicit dispose path `085d → 05ae`.
//! * `1050:19ba` takes THREE args (msg: far, tag: far, flag: word — the
//!   flag push precedes the two ds:string pushes, `add sp,0xa`); the decomp
//!   renders the flag word as part of the string pointer.
//! * `0f44` calls `0b3c` with ONE dword (the record); the decomp's
//!   two-argument render `FUN_10f0_0b3c(iVar6,pcVar8)` is stack residue.
//! * `0dda`'s far-arg arithmetic discards the 64K carry: both `shl
//!   ax,cl`/`shl dx,cl` with `cl=0xffff` (shift count 31 → 0) fold the
//!   carry away; start = `(base.seg : base.off + pos.lo)` and the region
//!   arg far stays as passed (`(data.seg : data.off + size.lo)` for the
//!   0ed7 path). Ported as 16-bit wrapping adds exactly so.
//! * `0000` allocates the sprite-slot table with `10a8:060b(0x1e45c)`
//!   (31055 4-byte far slots, ids 1..30999 usable) and seeds both cache
//!   end pointers to `ds:0x884e`.
//! * `3748`'s walk end is `base.off + 0xe45c` (the `adc ax,0 / shl
//!   ax,cl` fold drops the +1 segment adjust; 14615 slots walked, not the
//!   full 31055 — byte truth, kept).
//! * `FUN_1000_41cb` is the Borland `__stkchk` stack-check prologue
//!   (wave-12 addendum); its garbled decomp args (`s_AnimateIdle...+5,
//!   unaff_BP+1`) are dropped everywhere. Likewise `FUN_1038_00d0/0105/
//!   0131` + `FUN_1000_4a6b` are the Borland EH try-frame push/test/pop;
//!   modeled as host calls, no engine state.
//! * `3524` adds `1138:030b(h,0)`'s word result into the DGROUP live-
//!   object counter at `ss:[0x10]`, then invokes the streamable vtable+0
//!   destructor slot with mode 3 (`lcall es:[bx]`, `add sp,6`).
//!
//! # Zero render delta
//!
//! Unwired infrastructure — lib.rs gains one `pub mod` line; nothing
//! outside this module's tests consumes it.

/// HH16 DGROUP — the DS every prologue holds (NE segment row 43;
/// label law 0x1000 + 8*(43-1)).
pub const DGROUP_SEG: u16 = 0x1150;

// ── DGROUP scalars (word/dword/byte, DS-relative, HH16 addresses) ──

/// `ds:0x2b38/0x2b3a` — the image-buffer object far pair (allocated by
/// [`seek_08c3`] through `10a8:03dd`, released by [`release_buf_0992`]).
/// Its fields `[0]`=off / `[2]`=seg are read directly by `0f44`/`1ca9`
/// (asm 0x1008/0x1069: `les bx,[0x2b38]`).
pub const DG_IMAGE_BUF: u16 = 0x2b38;
/// `ds:0x2b3c` dword — `gImageBufNext`, the window base (`0a51`).
pub const DG_IMAGE_BUF_NEXT: u16 = 0x2b3c;
/// `ds:0x2b40` dword — the latched seek time (`09c8` stores, `0a10` reads).
pub const DG_IMAGE_BUF_TIME: u16 = 0x2b40;
/// `ds:0x2b44` dword — the image-buffer lock count (`0b95` inc / `0bcf` dec).
pub const DG_IMAGE_BUF_LOCKS: u16 = 0x2b44;
/// `ds:0x2b48` dword — `gImageBufSize`, the window end (`0589` zeroes).
pub const DG_IMAGE_BUF_SIZE: u16 = 0x2b48;
/// `ds:0x2b4c` dword — the window start (`0589` zeroes; `0a51` bumps).
pub const DG_IMAGE_BUF_START: u16 = 0x2b4c;
/// `ds:0x2b50` byte — free-oldest-pending flag (`0a51` sets, `05ae` clears).
pub const DG_FREE_PENDING: u16 = 0x2b50;
/// `ds:0x2b54` byte — the cache-mode override read by `182d`
/// (`*(byte *)0x2b54` when `rec->0x53>>5 == 4`).
pub const DG_CACHE_MODE: u16 = 0x2b54;
/// `ds:0x2b5e` byte — cursor flag copied into a new overlay node +0x18
/// by [`overlay_add_5f6a`] (asm 0x6021).
pub const DG_CURSOR_FLAG: u16 = 0x2b5e;
/// `ds:0x2b60` word — handed to `1098:1a01` by [`redraw_frame_68e6`].
pub const DG_WORD_2B60: u16 = 0x2b60;
/// `ds:0x2b66` byte — cleared by [`reset_overlays_68c7`] (asm 0x68c7 tail).
pub const DG_BYTE_2B66: u16 = 0x2b66;
/// `ds:0x884a/0x884c` — the sprite-slot table far pair (`0000` allocates
/// 0x1e45c bytes = 31055 4-byte far slots; ids 1..=30999, `2870`).
pub const DG_SPRITE_SLOTS: u16 = 0x884a;
/// `ds:0x8892/0x8894` — cache-list newest end; init `ds:0x884e`, never
/// rewritten (see the ASM correction note).
pub const DG_CACHE_NEWEST: u16 = 0x8892;
/// `ds:0x8896/0x8898` — cache-list oldest end; init `ds:0x884e`, never
/// rewritten.
pub const DG_CACHE_OLDEST: u16 = 0x8896;
/// `ds:0x884e` — the doubly-linked cache sentinel record (its +0x44/+0x48
/// are the list ends; the records link through their own +0x44/+0x48).
pub const DG_CACHE_SENTINEL: u16 = 0x884e;
/// `ds:0x88a2/0x88a4` — the overlay (cursor) list head far pair
/// ([`init_overlays_5f30`] seeds the sentinel at `ds:0x88a8`).
pub const DG_OVERLAY_HEAD: u16 = 0x88a2;
/// `ds:0x88a6` word — overlay node counter ([`overlay_add_5f6a`]).
pub const DG_OVERLAY_COUNT: u16 = 0x88a6;
/// `ds:0x88a8` — the overlay sentinel record seeded by [`init_overlays_5f30`].
pub const DG_OVERLAY_SENTINEL: u16 = 0x88a8;
/// `ds:0x62d2/0x62d4` — the dirty-rects far pair handed to `1098:0e39`
/// by [`init_0000`] / [`redraw_frame_68e6`].
pub const DG_RECTS_FAR: u16 = 0x62d2;
/// `ds:0x6312/0x6314` — the view-rect far pair (handed to `1098:1fa3`,
/// `15fc`, `1090:0000` by [`redraw_frame_68e6`]/[`overlays_paint_66f0`]).
pub const DG_VIEW_FAR: u16 = 0x6312;
/// `ds:0xf74` word — the segment of the `10a0` globals the MOVI loader
/// ([`load_header_1ca9`], landed) stitches far pointers against.
pub const DG_WORD_F74: u16 = 0xf74;
/// `ds:0x10` dword — the live-object counter `3524` bumps (asm 0x3573
/// `add dword ss:[0x10], eax`).
pub const DG_LIVE_OBJECTS: u16 = 0x10;

/// Sprite-table bounds ([`sprite_ptr_2870`]): valid ids are 1..=30999.
pub const SPRITE_ID_MAX: u16 = 30999; // 0x7917
/// The [`init_0000`] slot-table allocation (31055 4-byte slots).
pub const SLOT_TABLE_BYTES: u32 = 0x1e45c;
/// The [`quit_3748`] walk extent (byte truth — see the correction note).
pub const QUIT_WALK_BYTES: u32 = 0xe45c;
/// Image-seek sizes above this fail [`window_alloc_0a51`] (asm 0x0a6e
/// `cmp dword [bp+6], 0x100000; jg`).
pub const WINDOW_MAX_SIZE: u32 = 0x100000;
/// [`load_image_1c55`]'s resource-id gate (asm 0x1c55 `cmp ax,0x7530`).
pub const RES_ID_MAX: u16 = 30000; // 0x7530

/// DGROUP scalars the ported bodies read or maintain directly
/// (maint.rs law: DGROUP-resident scalars = local state; far memory =
/// host trait).
#[derive(Clone, Debug, PartialEq, Eq, Default)]
pub struct DgroupState {
    /// `ds:0x2b38/0x2b3a` — image-buffer object ([`DG_IMAGE_BUF`]).
    pub image_buf: Far,
    /// `ds:0x2b3c` — window next offset ([`DG_IMAGE_BUF_NEXT`]).
    pub image_buf_next: u32,
    /// `ds:0x2b40` — latched seek time ([`DG_IMAGE_BUF_TIME`]).
    pub image_buf_time: u32,
    /// `ds:0x2b44` — lock count ([`DG_IMAGE_BUF_LOCKS`]).
    pub image_buf_locks: u32,
    /// `ds:0x2b48` — window size ([`DG_IMAGE_BUF_SIZE`]).
    pub image_buf_size: u32,
    /// `ds:0x2b4c` — window start ([`DG_IMAGE_BUF_START`]).
    pub image_buf_start: u32,
    /// `ds:0x2b50` — free-oldest pending ([`DG_FREE_PENDING`]).
    pub free_pending: u8,
    /// `ds:0x2b54` — cache-mode override ([`DG_CACHE_MODE`]).
    pub cache_mode: u8,
    /// `ds:0x2b5e` — cursor flag ([`DG_CURSOR_FLAG`]).
    pub cursor_flag: u8,
    /// `ds:0x2b60` ([`DG_WORD_2B60`]).
    pub word_2b60: u16,
    /// `ds:0x2b66` ([`DG_BYTE_2B66`]).
    pub byte_2b66: u8,
    /// `ds:0x884a/0x884c` — sprite-slot table ([`DG_SPRITE_SLOTS`]).
    pub sprite_slots: Far,
    /// `ds:0x8892/0x8894` — cache newest end ([`DG_CACHE_NEWEST`]).
    pub cache_newest: Far,
    /// `ds:0x8896/0x8898` — cache oldest end ([`DG_CACHE_OLDEST`]).
    pub cache_oldest: Far,
    /// `ds:0x88a2/0x88a4` — overlay head ([`DG_OVERLAY_HEAD`]).
    pub overlay_head: Far,
    /// `ds:0x88a6` — overlay count ([`DG_OVERLAY_COUNT`]).
    pub overlay_count: u16,
    /// `ds:0x62d2/0x62d4` — dirty-rects far ([`DG_RECTS_FAR`]).
    pub rects_far: Far,
    /// `ds:0x6312/0x6314` — view far ([`DG_VIEW_FAR`]).
    pub view_far: Far,
    /// `ds:0x10` — live-object counter ([`DG_LIVE_OBJECTS`]; `3524`).
    pub live_objects: u32,
}

/// A 16-bit far pointer (offset word low, segment word high — the order
/// every `push seg; push off` frame lays down).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct Far {
    pub off: u16,
    pub seg: u16,
}

impl Far {
    /// The asm 32-bit NULL compare (`cmp dword [bp+6],0`).
    pub const NULL: Far = Far { off: 0, seg: 0 };

    /// Same-segment address arithmetic (`mov ax,[bp+6]; add ax,N`); 16-bit
    /// offset wrap, segment kept — matches the binary's near-pointer adds
    /// (e.g. `0dda` base = `img + 0xc` with NO carry, asm 0x0e03).
    pub fn disp(self, disp: u16) -> Far {
        Far { off: self.off.wrapping_add(disp), seg: self.seg }
    }

    /// The binary's carry-folding far add (`adc` into the segment word is
    /// computed then destroyed by `shl ax/dx, cl=0xffff`): the offset wraps
    /// in 16 bits and the segment is kept. Used by `0dda`'s start/end math
    /// and `0f44`'s cache pointer build (asm 0x1019-0x1027).
    pub fn fold_add(self, add: u16) -> Far {
        self.disp(add)
    }

    /// Rebuild from the dx:ax / dword memory image (`(off | seg<<16)`).
    pub fn from(v: u32) -> Far {
        Far { off: v as u16, seg: (v >> 16) as u16 }
    }
}

impl From<Far> for u32 {
    fn from(f: Far) -> u32 {
        (u32::from(f.seg) << 16) | u32::from(f.off)
    }
}

/// A DGROUP-resident far pointer (`ds:off`) — the form every `push ds;
/// push imm16` argument takes.
pub fn dgm(off: u16) -> Far {
    Far { off, seg: DGROUP_SEG }
}

/// Every external effect of the ported bodies: generic far memory plus one
/// method per exact pushed-arg shape of each foreign callee (callee view:
/// `[bp+6]` = last push). Unwired by design; the tests drive a recording
/// implementation with a `BTreeMap` far-memory model.
pub trait Seg10f0Api {
    // ── generic far memory (the records the bodies poke through es:[bx]) ──

    /// Read `len` bytes at `src` (far reads are host-side per the DGROUP
    /// law; every `es:[bx+N]` access goes through here).
    fn far_read(&mut self, src: Far, len: u16) -> Vec<u8>;
    /// Write `data` at `dst`.
    fn far_write(&mut self, dst: Far, data: &[u8]);

    // ── 10a8 far-heap ──

    /// `FUN_10a8_060b(size: dword) -> dx:ax` — the big-block allocator
    /// ([`init_0000`] slot table 0x1e45c, [`overlay_add_5f6a`] node 0x1d).
    fn alloc_060b(&mut self, size: u32) -> Option<Far>;
    /// `FUN_10a8_03dd(size: dword) -> dx:ax` — the image-buffer allocator
    /// ([`seek_08c3`] fresh-buf path, [`get_sprite_0f44`] out-buf path).
    fn alloc_buf_03dd(&mut self, size: u32) -> Option<Far>;

    // ── 1120 image-buffer object methods (all take the buffer far pair) ──

    /// `FUN_1120_0fd1(buf)` — lock (asm 0x0bb6/0x2d3e/0x5bb6/0x0f9c).
    fn image_lock_0fd1(&mut self, buf: Far);
    /// `FUN_1120_0fe6(buf)` — unlock (asm 0x0913/0x0bf5/0x10d9).
    fn image_unlock_0fe6(&mut self, buf: Far);
    /// `FUN_1120_0e6c(buf, pos: dword)` — seek (asm 0x0923, 8-byte frame).
    fn image_seek_0e6c(&mut self, buf: Far, pos: u32);
    /// `FUN_1120_0e33(buf) -> dx:ax` — tell (asm 0x094f/0x0dda).
    fn image_tell_0e33(&mut self, buf: Far) -> u32;
    /// `FUN_1120_0ddd(buf)` — close/destroy (asm 0x09ab/0x34c1).
    fn image_close_0ddd(&mut self, buf: Far);
    /// `FUN_1120_0833(buf)` — free buffer ([`teardown_008b`], asm 0x00a5).
    fn image_free_0833(&mut self, buf: Far);
    /// `FUN_1120_103c(src, dst, size: dword)` — copy image bytes
    /// ([`get_sprite_0f44`] asm 0x10d1; src = the cache pointer).
    fn image_copy_103c(&mut self, src: Far, dst: Far, size: u32);
    /// `FUN_1120_1010(buf) -> ax` — the proxy mode word ([`cache_copy_2cdb`]
    /// asm 0x2d23, result `cwde`'d into the proxy's +4).
    fn image_mode_1010(&mut self, buf: Far) -> u16;
    /// `FUN_1120_1027(buf, mode: byte)` — set clip mode
    /// ([`dispose_2d55`] asm 0x2da2, 6-byte frame).
    fn image_clip_1027(&mut self, buf: Far, mode: u8);

    // ── 1118 rect/GPort helpers ──

    /// `FUN_1118_0de0(a: far, b: far, out: far) -> al` — rect intersect;
    /// returns the 8-byte rect it writes to the caller's local plus the
    /// `al` flag ([`op_apply_12aa`] asm 0x1301, [`overlays_paint_66f0`]
    /// asm 0x6743, 12-byte frames).
    fn rect_intersect_0de0(&mut self, a: Far, b: Far) -> ([u16; 4], u8);
    /// `FUN_1118_0c32(base: far, delta: far, out: far)` — the scaled
    /// blit dest builder ([`draw_sprite_14fb`] asm 0x158b: delta =
    /// base folded with `(x | y<<16)`); returns the 8-byte rect.
    fn blit_scaled_0c32(&mut self, base: Far, delta: Far) -> [u16; 4];
    /// `FUN_1118_0cfe(rect, dx: i16, dy: i16)` — offset a rect; the
    /// rect is the caller's 8-byte local ([`op_state_rect_42f3`] calls it
    /// with the negated +0x20/+0x1c words); returns the offset rect.
    fn rect_offset_0cfe(&mut self, rect: [u16; 4], dx: i16, dy: i16) -> [u16; 4];

    // ── 1090 batch scope ──

    /// `FUN_1090_0000(a: far, out: far)` — begin an update batch; returns
    /// the handle written to the caller's local ([`op_apply_12aa`] asm
    /// 0x135c, [`paint_slot_1126`] 0x115d, [`redraw_frame_68e6`] 0x6905).
    fn batch_begin_0000(&mut self, a: Far) -> Far;
    /// `FUN_1090_003a(out: far)` — end the batch (asm 0x11d0/0x1482/0x6938).
    fn batch_end_003a(&mut self, out: Far);

    // ── 1098 layers ──

    /// `FUN_1098_0e39(rects: far, out: far)` — probe: fills 10 bytes at
    /// `out`; [`init_0000`] consumes the four words as `(w0,w1,w2,w3)`
    /// (asm 0x0047; the 0000 formula is `((w3-w1)*8+0x1f)/0x20*4 * (w2-w0)`).
    fn probe_0e39(&mut self, rects: Far) -> [u16; 4];
    /// `FUN_1098_1bb9(slot: far, src: far)` — bind a layer slot
    /// ([`paint_slot_1126`] asm 0x119f, 8-byte frame).
    fn layer_bind_1bb9(&mut self, slot: Far, src: Far);
    /// `FUN_1098_1c62(slot: far, flag: word)` — set the slot's update flag
    /// (asm 0x11b5, 6-byte frame, literal 1).
    fn layer_flag_1c62(&mut self, slot: Far, flag: u16);
    /// `FUN_1098_2358(a: far, img: far, w: word, flag: word, y: word,
    /// x: word, c: dword, d: far)` — the 0x18-byte paint frame
    /// ([`load_into_11df`] asm 0x1254; arg order = push order reversed:
    /// last push = first arg).
    fn layer_paint_2358(
        &mut self,
        a: Far,
        img: Far,
        w: u16,
        flag: u16,
        y: u16,
        x: u16,
        c: u32,
        d: Far,
    );
    /// `FUN_1098_170a(rect, out: far)` — accumulate damage
    /// ([`op_apply_12aa`] asm 0x136f, out at ss:bp-0x3c); the rect is the
    /// caller's 8-byte local; returns the damage handle.
    fn layer_damage_170a(&mut self, rect: [u16; 4]) -> Far;
    /// `FUN_1098_1744(out: far)` — flush the damage batch (asm 0x1475).
    fn layer_flush_1744(&mut self, out: Far);
    /// `FUN_1098_202b(handle: far)` — invalidate a layer
    /// ([`overlays_paint_66f0`] asm 0x6762).
    fn layer_inval_202b(&mut self, handle: Far);
    /// `FUN_1098_1fa3(rect: far, view: far) -> dx:ax` — layer-or-view
    /// lookup ([`overlays_paint_66f0`] asm 0x6777; result stored to
    /// node+0x10/0x12).
    fn layer_lookup_1fa3(&mut self, rect: Far, view: Far) -> Far;
    /// `FUN_1098_1a01(probe: far, counter: far)` — recount dirty rects;
    /// returns the counter word the callee stores ([`redraw_frame_68e6`]
    /// asm 0x692b; the ported body stores it into `word_2b60`).
    fn layer_recount_1a01(&mut self, probe: Far) -> u16;

    // ── 1128 cursor/pointer module ──

    /// `FUN_1128_0000() -> dx:ax` — allocate a cursor object
    /// ([`paint_slot_1126`] asm 0x22a6).
    fn cursor_alloc_0000(&mut self) -> Option<Far>;
    /// `FUN_1128_0060(cursor: far)` — show/activate (asm 0x11c3/0x35b3).
    fn cursor_show_0060(&mut self, cursor: Far);
    /// `FUN_1128_0393(cursor: far, slot: far)` — bind cursor to slot
    /// ([`paint_slot_1126`] asm 0x2336).
    fn cursor_bind_0393(&mut self, cursor: Far, slot: Far);
    /// `FUN_1128_0432(cursor: far, rect: far)` — set cursor rect
    /// ([`paint_slot_1126`] asm 0x22da).
    fn cursor_rect_0432(&mut self, cursor: Far, rect: Far);
    /// `FUN_1128_0470(cursor: far, x: word, y: word)` — move
    /// (asm 0x235a; x/y = rec+0x14/+0x16 + the caller words).
    fn cursor_move_0470(&mut self, cursor: Far, x: u16, y: u16);

    // ── 1050 reporters ──

    /// `FUN_1050_19ba(msg: far, tag: far, flag: word)` — fatal reporter
    /// (3-arg law, see the correction note; `add sp,0xa`).
    fn fatal_19ba(&mut self, msg: Far, tag: Far, flag: u16);
    /// `FUN_1050_1ac5(msg: far)` — warning reporter
    /// ([`draw_sprite_14fb`] asm 0x15ed, 4-byte frame).
    fn warn_1ac5(&mut self, msg: Far);

    // ── 1000 Borland runtime ──

    /// `FUN_1000_480f(dst: far, src: far; cx = count)` — far memcpy
    /// (hh16_raw.c:5299; the count travels in CX, `add sp` excludes it).
    fn far_copy_480f(&mut self, dst: Far, src: Far, count: u16);
    /// `FUN_1000_4831(frame_off, cx)` — push-by-value helper: copies `cx`
    /// bytes of the caller's stack frame at `ss:frame_off` onto the
    /// argument stack (hh16_raw.c:5339; `frame_off` is the `[bp+N]`
    /// displacement, `ss` implied — used by
    /// [`gport_release_44c1`]/[`set_sprite_rect_4518`]/[`set_sprite_pos_4557`]).
    fn stack_args_4831(&mut self, frame_off: u16, count: u16);
    /// `FUN_1000_40be(ptr: far)` — far free ([`free_slot_2846`] asm 0x2864).
    fn mem_free_40be(&mut self, ptr: Far);
    /// `FUN_1000_3a24(lo, hi, cl) -> dx:ax` — 32-bit shift-left helper
    /// (hh16_raw.c:4271 `__lshl`); [`sprite_ptr_2870`] shifts `(id-1)`
    /// by 2, [`clear_slots_26b7`] shifts `i` by 2.
    fn shl_3a24(&mut self, lo: u16, hi: u16, count: u8) -> u32;
    /// `FUN_1000_4a6b(frame: far)` — push the EH try frame
    /// (hh16_raw.c:5461; [`draw_sprite_14fb`] asm 0x1528, ss:bp-0x36).
    fn eh_push_4a6b(&mut self, frame: Far);
    /// `FUN_1038_00d0(frame: far) -> al` — exception-active test
    /// (asm 0x1533, 6-byte frame incl. the `push ax`).
    fn eh_test_00d0(&mut self, frame: Far) -> u8;
    /// `FUN_1038_0105(frame: far)` — pop the try frame (asm 0x15d3).
    fn eh_pop_0105(&mut self, frame: Far);
    /// `FUN_1038_0131(frame: far)` — rethrow/END-NEW bookkeeping
    /// ([`load_gate_202a`] asm 0x20e3).
    fn eh_end_0131(&mut self, frame: Far);
    /// `FUN_1038_022a(img: far)` — begin a streamable op ([`load_region_0ed7`]
    /// asm 0x0efb, 4-byte frame).
    fn stream_begin_022a(&mut self, img: Far);

    // ── 10a0 resources ──

    /// `FUN_10a0_03ab(id: word) -> dx:ax` — load resource id
    /// ([`load_image_1c55`] asm 0x1c72; both words are stored, asm
    /// 0x1c7a/0x1c7d).
    fn res_load_03ab(&mut self, id: u16) -> Far;
    /// `FUN_1000_415e(size: word) -> dx:ax` — far alloc with the
    /// out-of-memory retry loop (hh16_raw.c:4732; the record ctors
    /// [`make_sprite1_2702`]/[`make_sprite2_2745`]/[`make_sprite3_2788`]
    /// use 0x54/0x44/0x46 bytes, asm 0x2714/0x2757/0x279a).
    fn mem_alloc_415e(&mut self, size: u16) -> Option<Far>;
    /// `FUN_10c0_1450(img: far)` — release a loaded resource
    /// ([`dispose_image_3498`] asm 0x34db, [`scan_hotspots_5b02`] 0x5c5f).
    fn res_release_1450(&mut self, img: Far);
    /// `FUN_10c0_1473(flag: word)` — set the resource-busy latch
    /// ([`sprite_get_28db`] asm 0x2925/0x2945: 0 then 1).
    fn res_busy_1473(&mut self, flag: u16);
    /// `FUN_10a0_18a2(res: far, buf: far, outPtr: far, outLine: far)` —
    /// decode a hotspot resource ([`scan_hotspots_5b02`] asm 0x5b84,
    /// 0x10 frame); returns the line word written to the third out local
    /// ([bp-0x16], tested against rec+0x10/0x12).
    fn res_hotspots_18a2(&mut self, res: Far) -> u16;

    // ── 10d0/10b0 region builders ──

    /// `FUN_10d0_103d(rgn: far, rect: far, id: word) -> dx:ax` — Windows
    /// ImageToRegion ([`image_region_0d55`] asm 0x0dc0, 0xa frame; the
    /// rect is the caller's `{0,0,rec->0xc,rec->0x10}` local).
    fn image_region_103d(&mut self, rgn: Far, rect: [u16; 4], id: u16) -> Far;
    /// `FUN_10b0_103e(rec: far)` — Mac scan-span region build over the
    /// 0x1e-byte record ([`load_region_0dda`] asm 0x0eb5).
    fn region_build_103e(&mut self, rec: RegionRec);

    // ── 1018 Hot# iteration ([`scan_hotspots_5b02`]) ──

    /// `FUN_1018_15f9(arg: dword, 'Hot#': dword) -> ax` — hotspot list
    /// count (asm 0x5b26, 8-byte frame).
    fn hot_count_15f9(&mut self, arg: u32) -> u16;
    /// `FUN_1018_15a1(arg: dword, 'Hot#': dword, i: word) -> dx:ax` — the
    /// i-th hotspot resource (asm 0x5b43, 0xa frame).
    fn hot_at_15a1(&mut self, arg: u32, i: u16) -> Far;
    /// `FUN_1018_11f7(mode: word, res: dword, 'Hot#': dword, id: word) ->
    /// dx:ax` — the hotspot-list iterator ([`scan_hots_window_5c82`] asm
    /// 0x5cd7; 0x12-byte frame with two pad words: mode 5 carries the
    /// resource id word, mode 1 restarts).
    fn hot_iter_11f7(&mut self, mode: u16, res: Far, id: u16) -> Far;

    // ── 10b8/1138/1110/1020/10e0/1080/1060 engine surfaces ──

    /// `FUN_1110_18e5() -> dx:ax` — engine tick clock
    /// ([`load_gate_202a`] 0x20c4, [`stamp_slot_2c35`] 0x2cc1,
    /// [`auto_advance_368b`] 0x369c).
    fn tick_18e5(&mut self) -> u32;
    /// `FUN_1020_0000() -> dx:ax` — the active script/queue handle
    /// ([`stamp_bounds_237b`] asm 0x238d).
    fn script_0000(&mut self) -> Far;
    /// `FUN_1020_0c15(flag: dword)` — request a repaint
    /// ([`overlays_paint_67e0`] asm tail, [`redraw_frame_68e6`] 0x6943;
    /// literal `push 0; push 0`).
    fn paint_0c15(&mut self, flag: u32);
    /// `FUN_10e0_0cc1()` — audio lock ([`wave_clear_24fd`] asm 0x250e).
    fn audio_lock_0cc1(&mut self);
    /// `FUN_1138_0000(a: word, b: word)` — region ctx init
    /// ([`dispose_stage_3524`] asm 0x353c with `(-1, -1)`).
    fn rgn_init_0000(&mut self, a: u16, b: u16);
    /// `FUN_1138_030b(h: far, flag: word) -> ax` — region release
    /// ([`dispose_stage_3524`] asm 0x3567, literal 0).
    fn rgn_release_030b(&mut self, h: Far, flag: u16) -> u16;
    /// `(h: far) lcall es:[bx]` with mode word — the streamable vtable+0
    /// destructor slot ([`dispose_stage_3524`] asm 0x358c, mode 3,
    /// `add sp,6`).
    fn stream_dtor_vcall(&mut self, h: Far, mode: u16);
    /// `FUN_10f0_3e52` — the LANDED blit-dest builder (PROGRESS row 43:
    /// `dest = viewobj_xy + cache[0x14]/[0x16]`, dims = sprite dims or the
    /// subrect 0x18/0x1a; hh16_raw.c:33543-33575). The ported callers
    /// `14fb`/`2282`/`66f0` receive the 8-byte dest rect it writes.
    fn blit_dest_3e52(&mut self, rec: Far, pos: Far) -> [u16; 4];
    /// `FUN_10f0_1ca9` — the LANDED LoadSpritePtr parser (PROGRESS row 45:
    /// Im08 header → cache; hh16_raw.c:32133-32466). The ported caller
    /// [`load_gate_202a`] invokes it inside the EH frame.
    fn load_header_1ca9(&mut self, rec: Far);
    /// `FUN_1080_06b7` — GPort draw with a by-value tail
    /// ([`gport_release_44c1`] asm 0x44dd-0x450c): frame low→high =
    /// `id` (rec->[0]), `h` (dword rec->0x24/0x26), then the two 8-byte
    /// `4831` copies — `[bp+0xa]` block first (`a`,`b`), then the
    /// `[bp+0x12]` block (`c`,`d`) — then the pre-pushed `[bp+0x1a]`
    /// dword (`e`).
    fn gport_draw_06b7(&mut self, id: u16, h: u32, a: u32, b: u32, c: u32, d: u32, e: u32);
    /// `FUN_1060_486b(h: far, rect: far)` — GPort save bits
    /// ([`op_button_state_12aa`] asm 0x13f3); the rect is the 16-byte
    /// long-rect [`op_state_rect_438f`] builds.
    fn gport_save_486b(&mut self, h: Far, rect: [i32; 4]);
    /// `FUN_1060_49b5(h: far, b: far, rect: far, a: far)` — GPort restore
    /// into region (asm 0x1417, 0x10 frame); `rect` = the 8-byte local.
    fn gport_restore_49b5(&mut self, h: Far, b: Far, rect: [u16; 4], a: Far);
    /// `FUN_1088_0aa8()` — audio trigger ([`overlay_add_5f6a`] asm 0x6034).
    fn audio_trigger_0aa8(&mut self);
    /// `FUN_1088_0a8a()` — end-of-overlay sweep
    /// ([`overlays_paint_66f0`] asm 0x67d4).
    fn overlay_sweep_0a8a(&mut self);
}

// ── far-memory convenience (LE, the binary's x86 byte order) ──

/// Read a LE u16 through [`Seg10f0Api::far_read`].
pub fn far_u16(api: &mut dyn Seg10f0Api, src: Far) -> u16 {
    let b = api.far_read(src, 2);
    u16::from_le_bytes([b[0], b[1]])
}

/// Read a LE u32 through [`Seg10f0Api::far_read`].
pub fn far_u32(api: &mut dyn Seg10f0Api, src: Far) -> u32 {
    let b = api.far_read(src, 4);
    u32::from_le_bytes([b[0], b[1], b[2], b[3]])
}

/// Write a LE u16 through [`Seg10f0Api::far_write`].
pub fn set_far_u16(api: &mut dyn Seg10f0Api, dst: Far, v: u16) {
    api.far_write(dst, &v.to_le_bytes());
}

/// Write a LE u32 through [`Seg10f0Api::far_write`].
pub fn set_far_u32(api: &mut dyn Seg10f0Api, dst: Far, v: u32) {
    api.far_write(dst, &v.to_le_bytes());
}

/// Read a byte through [`Seg10f0Api::far_read`].
pub fn far_u8(api: &mut dyn Seg10f0Api, src: Far) -> u8 {
    api.far_read(src, 1)[0]
}

/// Write a byte through [`Seg10f0Api::far_write`].
pub fn set_far_u8(api: &mut dyn Seg10f0Api, dst: Far, v: u8) {
    api.far_write(dst, &[v]);
}

// ── helpers over the sprite-slot table ──

/// The 4-byte slot far address for 1-based `id` (asm 0x2891-0x28ac:
/// `(id-1) << 2` via `1000:3a24`, offset folded against `[0x884a]`).
fn slot_ptr(api: &mut dyn Seg10f0Api, state: &DgroupState, id: u16) -> Far {
    let prod = api.shl_3a24(id.wrapping_sub(1), 0, 2);
    state.sprite_slots.fold_add(prod as u16)
}

/// `((rec->0x10 * 8 + 0x1f) / 0x20) * 4 * rec->0xc` — the row-stride
/// image size used by `05ae`/`0000`/`0f44` (asm 0x06ba-0x06d9, 32-bit
/// signed wraps exactly like the binary).
fn rec_stride(rec_bytes: &[u8]) -> i32 {
    let rd = |d: usize| -> i32 {
        i32::from_le_bytes([rec_bytes[d], rec_bytes[d + 1], rec_bytes[d + 2], rec_bytes[d + 3]])
    };
    let h = rd(0x10);
    let w = rd(0x0c);
    ((h.wrapping_mul(8).wrapping_add(0x1f) / 0x20).wrapping_mul(4)).wrapping_mul(w)
}

// ── image-buffer manager ──

/// `FUN_10f0_0000` — the sprite-engine init (hh16_raw.c:30925-30976; asm
/// 31:0x0000-0x008b; UNLOCK 10f0:0x0000).
///
/// 1. `10a8:060b(0x1e45c)` → `[0x884a/0x884c]` — the 31055-slot far-pointer
///    table (the dx:ax is stored unconditionally, asm 0x0020-0x0024).
/// 2. `[0x8892/0x8894] = [0x8896/0x8898] = ds:0x884e` — both cache ends
///    start at the sentinel (asm 0x0027-0x0039).
/// 3. `1098:0e39([0x62d2], ss:out)` — stack probe; the four words feed
///    `((w3-w1)*8+0x1f)/0x20*4 * (w2-w0)` (asm 0x004f-0x0074).
/// 4. `09c8(size)` — latch the seek time and seek (asm 0x007d).
pub fn init_0000(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    state.sprite_slots = api.alloc_060b(SLOT_TABLE_BYTES).unwrap_or(Far::NULL);
    let sentinel = Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG };
    state.cache_newest = sentinel;
    state.cache_oldest = sentinel;
    let w = api.probe_0e39(state.rects_far);
    let lo = ((w[3].wrapping_sub(w[1]) as i32).wrapping_mul(8).wrapping_add(0x1f) / 0x20)
        .wrapping_mul(4);
    let hi = (w[2].wrapping_sub(w[0])) as i16 as i32;
    latch_time_09c8(api, state, lo.wrapping_mul(hi) as u32);
}

/// `FUN_10f0_008b` — sprite-engine teardown (hh16_raw.c:30977-30996; asm
/// 31:0x008b-0x00c6; UNLOCK 10f0:0x008b): free the image buffer when the
/// far pair is non-zero, then [`release_buf_0992`].
pub fn teardown_008b(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if (state.image_buf.off | state.image_buf.seg) != 0 {
        api.image_free_0833(state.image_buf);
        state.image_buf = Far::NULL;
    }
    release_buf_0992(api, state);
}

/// `FUN_10f0_0589` — zero the image-buffer window
/// (hh16_raw.c:30997-31014; asm 31:0x0589-0x05ae; UNLOCK 0x0545):
/// `[0x2b4c] = [0x2b48] = 0; [0x2b50] = 0`.
pub fn reset_window_0589(state: &mut DgroupState) {
    state.image_buf_start = 0;
    state.image_buf_size = 0;
    state.free_pending = 0;
}

/// `FUN_10f0_05ae` — unlink a cache record (hh16_raw.c:31015-31084; asm
/// 31:0x05ae-0x07c8; UNLOCK 0x056a).
///
/// Guards run only when `rec->0x44` and the read `prev`/`next` are all
/// non-zero (the three `je 0x07c1` epilogue jumps): the is-oldest/newest
/// consistency fatals, the `next == prev` empty-cache reset through
/// [`reset_window_0589`], and the two window-edge adjustments — then the
/// splice writes at 0x078a (`next->0x44 = prev; prev->0x48 = next;
/// rec->0x44/0x48 = 0; rec->0x4c = -1`). `[0x8892]`/`[0x8896]` are compared
/// but never rewritten (see the correction note).
pub fn unlink_05ae(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let is_oldest = rec == state.cache_oldest;
    let is_newest = rec == state.cache_newest;
    if far_u32(api, rec.disp(0x44)) == 0 {
        return;
    }
    let prev = Far::from(far_u32(api, rec.disp(0x44)));
    let next = Far::from(far_u32(api, rec.disp(0x48)));
    if prev == Far::NULL || next == Far::NULL {
        return;
    }
    let both_ends = (is_oldest && is_newest) as u16;
    if both_ends != (next == prev) as u16 {
        api.fatal_19ba(dgm(0x2c26), dgm(0x2c42), both_ends);
    }
    if next == prev {
        reset_window_0589(state);
    } else {
        let rec_off = far_u32(api, rec.disp(0x4c));
        if (rec_off == state.image_buf_size) as u16 != is_oldest as u16 {
            api.fatal_19ba(dgm(0x2c52), dgm(0x2c74), is_oldest as u16);
        }
        let stride = rec_stride(&api.far_read(rec, 0x14));
        let size = stride.wrapping_add(rec_off as i32) as u32;
        if (size == state.image_buf_start) as u16 != is_newest as u16 {
            api.fatal_19ba(dgm(0x2c84), dgm(0x2ca6), is_newest as u16);
        }
        if is_oldest {
            let next_off = far_u32(api, next.disp(0x4c));
            if (next_off as i32) < (state.image_buf_size as i32) {
                state.free_pending = 0;
            }
            state.image_buf_size = next_off;
        } else if is_newest {
            if (rec_off as i32) > (state.image_buf_start as i32) {
                state.free_pending = 0;
            }
            let prev_all = api.far_read(prev, 0x14);
            state.image_buf_start =
                rec_stride(&prev_all).wrapping_add(far_u32(api, prev.disp(0x4c)) as i32) as u32;
        }
    }
    set_far_u32(api, next.disp(0x44), u32::from(prev));
    set_far_u32(api, prev.disp(0x48), u32::from(next));
    set_far_u32(api, rec.disp(0x48), 0);
    set_far_u32(api, rec.disp(0x44), 0);
    set_far_u32(api, rec.disp(0x4c), 0xffff_ffff);
}

/// `FUN_10f0_07c8` — free the oldest cache record when the list is
/// non-empty (hh16_raw.c:31085-31103; asm 31:0x07c8-0x080c; UNLOCK
/// 0x0784): the tail sentinel test (`[0x8898] == DS && [0x8896] ==
/// 0x884e`) rejects; with the init law of [`init_0000`] it rejects always
/// (correction note) — ported byte-exact.
pub fn free_oldest_07c8(api: &mut dyn Seg10f0Api, state: &mut DgroupState) -> u8 {
    if state.cache_oldest != Far::NULL
        && !(state.cache_oldest.seg == DGROUP_SEG && state.cache_oldest.off == DG_CACHE_SENTINEL)
    {
        unlink_05ae(api, state, state.cache_oldest);
        return 1;
    }
    0
}

/// `FUN_10f0_080c` — free the newest cache record when the head sentinel
/// test fails (hh16_raw.c:31104-31122; asm 31:0x080c-0x0848; UNLOCK 0x07c8).
pub fn free_newest_080c(api: &mut dyn Seg10f0Api, state: &mut DgroupState) -> u8 {
    if state.cache_newest.seg == DGROUP_SEG && state.cache_newest.off == DG_CACHE_SENTINEL {
        return 0;
    }
    unlink_05ae(api, state, state.cache_newest);
    1
}

/// `FUN_10f0_0848` — the sprite-specific post-unlink hook; the body is the
/// stack-check prologue only (hh16_raw.c:31123-31136; asm 31:0x0848-0x085d;
/// UNLOCK 0x0804). Kept as a named no-op call target.
pub fn noop_0848() {}

/// `FUN_10f0_085d` — dispose a loaded sprite record (hh16_raw.c:31137-31160;
/// asm 31:0x085d-0x08a0; UNLOCK 0x0819): `rec->2 == 1` twice — unlink then
/// the 0848 hook, re-reading the byte between (asm 0x0871/0x0888).
pub fn dispose_if_loaded_085d(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    if far_u8(api, rec.disp(2)) == 1 {
        unlink_05ae(api, state, rec);
    }
    if far_u8(api, rec.disp(2)) == 1 {
        noop_0848();
    }
}

/// `FUN_10f0_08a0` — drain the cache then reset the window
/// (hh16_raw.c:31161-31179; asm 31:0x08a0-0x08c3; UNLOCK 0x085c).
pub fn drain_08a0(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    while free_oldest_07c8(api, state) != 0 {}
    reset_window_0589(state);
}

/// `FUN_10f0_08c3` — seek the image buffer to byte `t`
/// (hh16_raw.c:31180-31224; asm 31:0x08c3-0x0992; UNLOCK 0x087f).
///
/// Backward seeks free oldest records until the window covers `t`
/// (asm 0x08d8-0x08f4). With no buffer the time allocates one via
/// `10a8:03dd` and `[bp+6]` keeps `t`; otherwise unlock → `0e6c(t)` →
/// relock when locked → `0e33` supplies the actual position. `[0x2b3c]`
/// tracks the buffer's position (0 when the buffer is NULL) and `dx:ax`
/// returns it.
pub fn seek_08c3(api: &mut dyn Seg10f0Api, state: &mut DgroupState, mut t: u32) -> u32 {
    if (t as i32) < (state.image_buf_next as i32) {
        loop {
            free_oldest_07c8(api, state);
            if state.free_pending != 0 {
                continue;
            }
            if (state.image_buf_start as i32) > (t as i32) {
                continue;
            }
            break;
        }
    }
    if state.image_buf == Far::NULL {
        state.image_buf = api.alloc_buf_03dd(t).unwrap_or(Far::NULL);
    } else {
        api.image_unlock_0fe6(state.image_buf);
        api.image_seek_0e6c(state.image_buf, t);
        if (state.image_buf_locks as i32) > 0 {
            api.image_lock_0fd1(state.image_buf);
        }
        t = api.image_tell_0e33(state.image_buf);
    }
    state.image_buf_next = if state.image_buf != Far::NULL { t } else { 0 };
    state.image_buf_next
}

/// `FUN_10f0_0992` — destroy the image buffer (hh16_raw.c:31225-31243;
/// asm 31:0x0992-0x09c8; UNLOCK 0x094e).
pub fn release_buf_0992(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if state.image_buf != Far::NULL {
        api.image_close_0ddd(state.image_buf);
        state.image_buf = Far::NULL;
    }
}

/// `FUN_10f0_09c8` — latch the seek time and seek
/// (hh16_raw.c:31244-31260; asm 31:0x09c8-0x09f0; UNLOCK 0x0984).
pub fn latch_time_09c8(api: &mut dyn Seg10f0Api, state: &mut DgroupState, t: u32) {
    state.image_buf_time = t;
    seek_08c3(api, state, t);
}

/// `FUN_10f0_09f0` — seek without re-latching the time
/// (hh16_raw.c:31261-31275; asm 31:0x09f0-0x0a10; UNLOCK 0x09ac).
pub fn seek_now_09f0(api: &mut dyn Seg10f0Api, state: &mut DgroupState, t: u32) {
    seek_08c3(api, state, t);
}

/// `FUN_10f0_0a10` — seek back to the latched time
/// (hh16_raw.c:31276-31291; asm 31:0x0a10-0x0a51; UNLOCK 0x09cc).
pub fn reseek_0a10(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    seek_08c3(api, state, state.image_buf_time);
}

/// `FUN_10f0_0a51` — carve `n` bytes out of the image-buffer window;
/// returns the window offset or `0xffffffff`
/// (hh16_raw.c:31292-31333; asm 31:0x0a51-0x0b3c; UNLOCK 0x0a0d).
///
/// Sizes over [`WINDOW_MAX_SIZE`] fail immediately. When the window has
/// not reached `n` yet, a [`seek_now_09f0`] that fails to advance the
/// position fails. The free loop clears the window (`[0x2b4c] = 0;
/// [0x2b50] = 1`) and then frees oldest/newest per the three signed
/// compares at 0x0aa9-0x0ad8 until `start + n <= size`; the success path
/// bumps `start` and fatals through `1050:19ba` when it passes `next`
/// (asm 0x0b1d, msg `gImageBufNext > gImageBufSize`).
pub fn window_alloc_0a51(api: &mut dyn Seg10f0Api, state: &mut DgroupState, n: u32) -> u32 {
    while (state.image_buf_next as i32) < (n as i32) {
        if n > WINDOW_MAX_SIZE {
            return 0xffff_ffff;
        }
        let saved = state.image_buf_next;
        seek_now_09f0(api, state, n);
        if (state.image_buf_next as i32) <= (saved as i32) {
            return 0xffff_ffff;
        }
    }
    loop {
        let done = if state.free_pending == 0 {
            (state.image_buf_start.wrapping_add(n) as i32) <= (state.image_buf_next as i32)
        } else {
            if (state.image_buf_start.wrapping_add(n) as i32) > (state.image_buf_size as i32) {
                if (state.image_buf_start.wrapping_add(n) as i32)
                    <= (state.image_buf_next as i32)
                    || n > state.image_buf_size
                {
                    free_oldest_07c8(api, state);
                } else {
                    free_newest_080c(api, state);
                }
                false
            } else {
                true
            }
        };
        if done {
            let res = state.image_buf_start;
            state.image_buf_start = state.image_buf_start.wrapping_add(n);
            if (state.image_buf_next as i32) < (state.image_buf_start as i32) {
                api.fatal_19ba(dgm(0x2cb6), dgm(0x2cd4), 0);
            }
            return res;
        }
        if state.free_pending == 0 {
            state.image_buf_start = 0;
            state.free_pending = 1;
        }
    }
}

/// `FUN_10f0_0b3c` — link a record into the cache list at the sentinel
/// end (hh16_raw.c:31334-31356; asm 31:0x0b3c-0x0b95; UNLOCK 0x0af8).
///
/// ASM LAW (correction note): reads the current `[0x8892]` as `old` but
/// never writes it back; the four stores are `old->0x48 = rec`,
/// `ds:0x884e->0x44 = rec`, `rec->0x44 = old`, `rec->0x48 = ds:0x884e`.
pub fn cache_link_0b3c(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let old = state.cache_newest;
    let sentinel = Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG };
    set_far_u32(api, old.disp(0x48), u32::from(rec));
    set_far_u32(api, sentinel.disp(0x44), u32::from(rec));
    set_far_u32(api, rec.disp(0x44), u32::from(old));
    set_far_u32(api, rec.disp(0x48), u32::from(sentinel));
}

/// `FUN_10f0_0b95` — take one image-buffer lock
/// (hh16_raw.c:31357-31375; asm 31:0x0b95-0x0bcf; UNLOCK 0x0b51).
pub fn lock_buf_0b95(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if state.image_buf != Far::NULL && state.image_buf_locks == 0 {
        api.image_lock_0fd1(state.image_buf);
    }
    state.image_buf_locks = state.image_buf_locks.wrapping_add(1);
}

/// `FUN_10f0_0bcf` — drop one image-buffer lock; on the 0→1 transition
/// seek back to the latched time (hh16_raw.c:31376-31397; asm
/// 31:0x0bcf-0x0d55; UNLOCK 0x0b8b).
pub fn unlock_buf_0bcf(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    state.image_buf_locks = state.image_buf_locks.wrapping_sub(1);
    if state.image_buf != Far::NULL && state.image_buf_locks == 0 {
        api.image_unlock_0fe6(state.image_buf);
    }
    if state.image_buf_locks == 0 {
        reseek_0a10(api, state);
    }
}

/// `FUN_10f0_0d55` — Windows ImageToRegion for a record
/// (hh16_raw.c:31398-31424; asm 31:0x0d55-0x0dda; UNLOCK 0x0d11).
///
/// Skipped when `rec->8` (the cached region) is non-zero. Rect = the
/// 8-byte local `{0, 0, rec->0xc, rec->0x10}` (asm 0x0d74-0x0d8b). Ids
/// `<= 0x752f` fatal (`ImageToRegion called on Windows for loaded
/// sprite`, asm 0x0d98 — the compare is `jg` past the fatal). The
/// `10d0:103d` result lands in `rec->8`.
pub fn image_region_0d55(api: &mut dyn Seg10f0Api, rec: Far, rgn: Far) {
    if far_u32(api, rec.disp(8)) == 0 {
        let id = far_u16(api, rec);
        if (id as i16) <= 0x752f {
            api.fatal_19ba(dgm(0x2ce5), dgm(0x2d17), u32::from(id) as u16);
        }
        let w = far_u16(api, rec.disp(0x10));
        let h = far_u16(api, rec.disp(0xc));
        let handle = api.image_region_103d(rgn, [0, 0, h, w], id);
        set_far_u32(api, rec.disp(8), u32::from(handle));
    }
}

/// `FUN_10f0_0dda` — build the Mac scan-span region record for a sprite
/// slice and hand it to [`image_region_0d55`]
/// (hh16_raw.c:31425-31498; asm 31:0x0dda-0x0ed7; UNLOCK 0x0d96).
///
/// Args `(rec, img: far, size: dword, data: far)`. `hdr = *(img)` (far
/// deref). `base = img + 0xc` when `hdr->0xa == 0`, else `img +
/// hdr->0x1c` (16-bit offset add, no carry). `pos = 0e33(img) - 0xc` or
/// `hdr->0x20` (dword). start = `base` fold-added with `pos.lo`; the
/// `data` far is fold-added with `size.lo` for the end pointer; the
/// 0x18-byte region record laid out per asm 0x0eb0 (`+8` base, `+0xc`
/// start, `+0x10` data, `+0x14` end, `+0x18 (i8)hdr->0xb`, `+0x1c
/// hdr->4`, `+0x1e rec->0x50`; the leading 8 bytes are stack residue the
/// callee owns) goes to `10b0:103e`, then `0d55(rec, data)`.
pub fn load_region_0dda(api: &mut dyn Seg10f0Api, rec: Far, img: Far, size: u32, data: Far) {
    let hdr = Far::from(far_u32(api, img));
    let base = if far_u8(api, hdr.disp(0xa)) == 0 {
        img.disp(0xc)
    } else {
        img.disp(far_u16(api, hdr.disp(0x1c)))
    };
    let pos = if far_u8(api, hdr.disp(0xa)) == 0 {
        api.image_tell_0e33(img).wrapping_sub(0xc)
    } else {
        far_u32(api, hdr.disp(0x20))
    };
    let start = base.fold_add(pos as u16);
    let end = data.fold_add(size as u16);
    let rec18 = RegionRec {
        base,
        start,
        data,
        end,
        kind: far_u8(api, hdr.disp(0xb)) as i8,
        w: far_u16(api, hdr.disp(4)),
        id: far_u16(api, rec.disp(0x50)),
    };
    api.region_build_103e(rec18);
    image_region_0d55(api, rec, data);
}

/// The 0x1e-byte region-builder record [`load_region_0dda`] lays out at
/// ss:bp-0x22 (fields at +8/+0xc/+0x10/+0x14/+0x18/+0x1c/+0x1e per asm
/// 0x0e1c-0x0ead; the leading 8 bytes are uninitialized stack the callee
/// owns and are not modeled).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RegionRec {
    /// +0x08 — the image-data base far (`img + 0xc` / `img + hdr->0x1c`).
    pub base: Far,
    /// +0x0c — start = base fold-added with the position low word.
    pub start: Far,
    /// +0x10 — the caller's data far, unmodified.
    pub data: Far,
    /// +0x14 — end = data fold-added with `size.lo`.
    pub end: Far,
    /// +0x18 — `(i8)hdr->0xb` sign-extended.
    pub kind: i8,
    /// +0x1c — `hdr->4`.
    pub w: u16,
    /// +0x1e — `rec->0x50`.
    pub id: u16,
}

/// `FUN_10f0_0ed7` — begin a streamable op and load the region for a
/// record's cached image (hh16_raw.c:31499-31521; asm 31:0x0ed7-0x0f44;
/// UNLOCK 0x0e93): `1038:022a(rec->0x40)` then
/// `0dda(rec, rec->0x40, (i16)rec->0x50 * (i16)hdr->4, ptr)` where
/// `hdr = *(rec->0x40)`.
pub fn load_region_0ed7(api: &mut dyn Seg10f0Api, rec: Far, data: Far) {
    let img = Far::from(far_u32(api, rec.disp(0x40)));
    api.stream_begin_022a(img);
    let hdr = Far::from(far_u32(api, img));
    let size = (far_u16(api, rec.disp(0x50)) as i16 as i32)
        .wrapping_mul(far_u16(api, hdr.disp(4)) as i16 as i32);
    load_region_0dda(api, rec, img, size as u32, data);
}

/// `FUN_10f0_0f44` — GetSpriteImage: resolve a record's image bytes into
/// a fresh locked buffer, returning the pointer (the binary writes it
/// through the `out_ptr` stack slot; here it is the first return value,
/// with the allocated buffer second)
/// (hh16_raw.c:31522-31632; asm 31:0x0f44-0x110d; UNLOCK 0x0f00).
///
/// * size = `(i16)rec->0x50 * rec->0xc` (asm 0x0f62-0x0f6f).
/// * `outBuf != 0` → `10a8:03dd(size)`; non-null is locked
///   (`1120:0fd1`, asm 0x0f9c). `11df` passes the literal `(1,0)` dword
///   (asm 0x11f1), `2133` passes `(0,0)` — modeled by `want_buf`.
/// * `outPtr != 0` → [`lock_buf_0b95`] (modeled by `want_ptr`).
/// * Image-backed (`rec->0x40 != 0 && rec->0x53 & 1`): ptr = `*(rec->0x40)`.
/// * Cache-linked (`rec->0x44 != 0`): `rec->0x4c == -1` fatals
///   (`sprite data inconsistent`); ptr = `[0x2b38]` fold-added with
///   `rec->0x4c`.
/// * Otherwise (source present): `ptr = 0a51(size)` → `rec->0x4c/0x4e`;
///   when not `-1`: [`cache_link_0b3c`], rebuild ptr, and
///   [`load_region_0ed7`] — the decomp's two-argument `0b3c` call is
///   stack residue (correction note).
/// * ptr && buf → `1120:103c(ptr → buf, size)`, unlock, ptr = 0.
pub fn get_sprite_0f44(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    want_ptr: bool,
    want_buf: bool,
) -> (Far, Far) {
    let size = (far_u16(api, rec.disp(0x50)) as i16 as i32)
        .wrapping_mul(far_u32(api, rec.disp(0xc)) as i32) as u32;
    let mut buf = Far::NULL;
    if want_buf {
        buf = api.alloc_buf_03dd(size).unwrap_or(Far::NULL);
        if buf != Far::NULL {
            api.image_lock_0fd1(buf);
        }
    }
    if want_ptr {
        lock_buf_0b95(api, state);
    }
    let mut ptr;
    if far_u32(api, rec.disp(0x40)) != 0 && (far_u8(api, rec.disp(0x53)) & 1) != 0 {
        let img = Far::from(far_u32(api, rec.disp(0x40)));
        ptr = Far::from(far_u32(api, img));
    } else if far_u32(api, rec.disp(0x44)) != 0 {
        if far_u32(api, rec.disp(0x4c)) == 0xffff_ffff {
            api.fatal_19ba(dgm(0x2d3d), dgm(0x2d56), 0);
        }
        let bufobj = state.image_buf;
        ptr = bufobj.fold_add(far_u32(api, rec.disp(0x4c)) as u16);
    } else {
        ptr = Far::NULL;
        if far_u32(api, rec.disp(0x40)) != 0 {
            let off = window_alloc_0a51(api, state, size);
            set_far_u32(api, rec.disp(0x4c), off);
            if off != 0xffff_ffff {
                cache_link_0b3c(api, state, rec);
                let bufobj = state.image_buf;
                ptr = bufobj.fold_add(off as u16);
                load_region_0ed7(api, rec, ptr);
            }
        }
    }
    if ptr != Far::NULL && want_buf && buf != Far::NULL {
        api.image_copy_103c(ptr, buf, size);
        api.image_unlock_0fe6(buf);
        ptr = Far::NULL;
    }
    (ptr, buf)
}

/// `FUN_10f0_110d` — the image-buffer scope unlock thunk: `0bcf` after the
/// prologue (hh16_raw.c:31633-31647; asm 31:0x110d-0x1126; UNLOCK 0x10c9).
/// Callers push a dead 4-byte arg (asm 0x125c `push [bp+0xc]; push
/// [bp+0xa]` then `add sp,4`) the body never reads.
pub fn unlock_scope_110d(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    unlock_buf_0bcf(api, state);
}

/// `FUN_10f0_1126` — paint a slot's sprite into a rect
/// (hh16_raw.c:31648-31675; asm 31:0x1126-0x11df; UNLOCK 0x10e2).
///
/// Args `(a: far, rec: far, rect: far, src: far, update: byte)`.
/// `slot = *rect` with `off -= rec->0x14; seg -= rec->0x16`
/// (asm 0x1143-0x1154 — the two words are subtracted independently).
/// Then `1090:0000(a)`, `2282(rec)`; when the slot and its `[0]` are
/// non-zero: `1098:1bb9(slot, rec+0x40)`, `1098:1c62(slot, 1)` when
/// `update`, `1128:0060(slot)`; always `1090:003a(batch)`.
pub fn paint_slot_1126(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    rect: Far,
    src: Far,
    update: u8,
) {
    let mut pos = Far::from(far_u32(api, rect));
    pos.off = pos.off.wrapping_sub(far_u16(api, rec.disp(0x14)));
    pos.seg = pos.seg.wrapping_sub(far_u16(api, rec.disp(0x16)));
    let batch = api.batch_begin_0000(a);
    let cur = paint_slot_lookup_2282(api, state, rec, u32::from(pos));
    if cur != Far::NULL && far_u32(api, cur) != 0 {
        api.layer_bind_1bb9(cur, src);
        if update != 0 {
            api.layer_flag_1c62(cur, 1);
        }
        api.cursor_show_0060(cur);
    }
    api.batch_end_003a(batch);
}

/// `FUN_10f0_11df` — load a sprite image and paint it through the layer
/// slot (hh16_raw.c:31676-31756; asm 31:0x11df-0x1270; UNLOCK 0x119b).
///
/// Args `(a: far, rec: far, c: u32, d: far)` — the 12aa call pushes
/// `(d.lo, d.hi, c, ss, &rect, rec, a)` so `[bp+0x12]` is C's low word
/// and the `test byte [bp+0x12],1` flag test reads C's bit 0.
/// `0f44(rec, outPtr=ss:bp-6, outBuf=(1,0))` — the literal non-null
/// outBuf forces allocate+lock without a copy (asm 0x11f1 `push 1; push
/// 0`). On `img != 0` the `1098:2358` 0x18-byte frame is
/// `(a, img, rec->0x50, flag, rec+0x10 word, rec+0xc word, c, d)` with
/// `flag = (rec->0x53 & 4) != 0 && (c & 1) == 0` (asm 0x122c-0x1240).
/// Tail: [`unlock_scope_110d`] (dead rec arg pushed, asm 0x125c).
pub fn load_into_11df(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    c: u32,
    d: Far,
) {
    let (img, _buf) = get_sprite_0f44(api, state, rec, true, true);
    if img != Far::NULL {
        let flag = ((far_u8(api, rec.disp(0x53)) & 4) != 0 && (c & 1) == 0) as u16;
        let x = far_u16(api, rec.disp(0xc));
        let y = far_u16(api, rec.disp(0x10));
        let w = far_u16(api, rec.disp(0x50));
        api.layer_paint_2358(a, img, w, flag, y, x, c, d);
    }
    unlock_scope_110d(api, state);
}

/// `FUN_10f0_1270` — the END_DISPOSE draw: [`paint_slot_1126`] with
/// `src = rec + 0x40` and `update = 1` (hh16_raw.c:31757-31773; asm
/// 31:0x1270-0x12aa; UNLOCK 0x122c: the `add ax,0x40` at 0x1286).
pub fn dispose_draw_1270(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    rect: Far,
) {
    paint_slot_1126(api, state, a, rec, rect, rec.disp(0x40), 1);
}

/// Read an 8-byte rect (`[u16;4]`, LE) through far memory.
fn read_rect(api: &mut dyn Seg10f0Api, src: Far) -> [u16; 4] {
    let b = api.far_read(src, 8);
    [
        u16::from_le_bytes([b[0], b[1]]),
        u16::from_le_bytes([b[2], b[3]]),
        u16::from_le_bytes([b[4], b[5]]),
        u16::from_le_bytes([b[6], b[7]]),
    ]
}

/// `FUN_10f0_12aa` — the sprite-op apply
/// (hh16_raw.c:31774-31895; asm 31:0x12aa-0x14fb; UNLOCK 0x1266).
///
/// Args `(a: far, rec: far, b: far, op: word, c: dword, d: far)`.
/// `op == 3` returns immediately (asm 0x12bc). `dirty = rec->2 != 1`
/// (asm 0x12c4). Rect local (ss:bp-0x18): when `rec->0x1a != 0` →
/// `d ∩ b` (1118:0de0) when `d != 0`, else copy `b` (`1000:480f`, cx=8)
/// when `b != 0`; when `rec->0x1a == 0` → copy `d` when set. When neither
/// source exists the handle local is nulled (asm 0x133c) and nothing
/// runs. rect && dirty → [`Seg10f0Api::batch_begin_0000`] +
/// [`Seg10f0Api::layer_damage_170a`]. The `rec->2` switch: 1 → copy `b`
/// into the ignored ss:bp-0xa local (asm 0x1381) +
/// [`load_into_11df`]; 2 → [`op_state_rect_438f`] +
/// [`Seg10f0Api::gport_save_486b`] + [`Seg10f0Api::gport_restore_49b5`];
/// 3 → [`op_state_rect_42f3`] + [`dispose_draw_1270`]. Tail (rect &&
/// dirty): [`Seg10f0Api::layer_flush_1744`] + [`Seg10f0Api::batch_end_003a`].
/// The `ss:` local addresses appear in the host call log as `dgm(0)`
/// markers (they never escape the body).
pub fn op_apply_12aa(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    a: Far,
    rec: Far,
    b: Far,
    op: u16,
    c: u32,
    d: Far,
) {
    if op == 3 {
        return;
    }
    let dirty = far_u8(api, rec.disp(2)) != 1;
    let mut rect: Option<[u16; 4]> = None;
    if far_u16(api, rec.disp(0x1a)) != 0 {
        if d != Far::NULL {
            rect = Some(api.rect_intersect_0de0(d, b).0);
        } else if b != Far::NULL {
            api.far_copy_480f(dgm(0), b, 8); // ss:bp-0x18 ← b
            rect = Some(read_rect(api, b));
        }
    } else if d != Far::NULL {
        api.far_copy_480f(dgm(0), d, 8); // ss:bp-0x18 ← d
        rect = Some(read_rect(api, d));
    }
    let mut batch = Far::NULL;
    let mut damage = Far::NULL;
    if let Some(r) = rect {
        if dirty {
            batch = api.batch_begin_0000(a);
            damage = api.layer_damage_170a(r);
        }
    }
    match far_u8(api, rec.disp(2)) {
        1 => {
            api.far_copy_480f(dgm(0), b, 8); // ss:bp-0xa ← b (arg 11df ignores)
            load_into_11df(api, state, a, rec, c, d);
        }
        2 => {
            let h = Far::from((u32::from(far_u16(api, b.disp(2))) << 16)
                | u32::from(far_u16(api, b)));
            let save = op_state_rect_438f(api, rec, h);
            let handle = Far::from(far_u32(api, rec.disp(0x40)));
            api.gport_save_486b(handle, save);
            api.gport_restore_49b5(handle, b, rect.unwrap_or([0; 4]), a);
        }
        3 => {
            let h = Far::from((u32::from(far_u16(api, b.disp(2))) << 16)
                | u32::from(far_u16(api, b)));
            let out = op_state_rect_42f3(api, rec, h);
            let rect_far = Far {
                off: out[0],
                seg: out[1],
            };
            dispose_draw_1270(api, state, a, rec, rect_far);
        }
        _ => {}
    }
    if let Some(_) = rect {
        if dirty {
            api.layer_flush_1744(damage);
            api.batch_end_003a(batch);
        }
    }
}

/// The 7-byte cache-proxy record the binary keeps in the caller's frame:
/// `{dword rec @+0, word mode @+4, byte saved52 @+6}`
/// ([`proxy_init_2bb0`] / [`cache_copy_2cdb`] / [`dispose_2d55`]).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct ProxyObj {
    /// +0 — the bound sprite record.
    pub rec: Far,
    /// +4 — the clip mode (`0x100` = none; `image_mode_1010` otherwise).
    pub mode: u16,
    /// +6 — the saved `rec->0x52` byte.
    pub saved52: u8,
}

/// `FUN_10f0_14fb` — DrawSprite: load, blit, op-apply under the EH frame
/// (hh16_raw.c:31896-31935; asm 31:0x14fb-0x15fc; UNLOCK 0x14b7).
///
/// Args `(rec: far, pos: dword, dims: dword, scope: word, op: word,
/// c: dword, d: dword)` — `pos` is the (x,y) word pair, `dims` the
/// (w,h) word pair, `scope` the word pair handed to `12aa` as its `a`
/// dword. `rec == 0` → `1050:1ac5` (asm 0x15e9) + return. Otherwise:
/// [`proxy_init_2bb0`], `1000:4a6b` EH push, `1038:00d0` (the `push ax`
/// flag word is garbage the callee ignores, asm 0x152d) — when clear:
/// [`proxy_load_2be1`]; sign-extended `dims.lo == rec->0x10` &&
/// `dims.hi == rec->0xc` (asm 0x1554-0x1570 — the compare crosses the
/// pairs) → the landed `FUN_10f0_3e52(rec, pos, &dest)`; else
/// `1118:0c32(base=far(pos.lo,pos.hi), delta=far(pos.lo+w, pos.hi+h))`
/// (asm 0x1572-0x1590). Then [`op_apply_12aa`] with
/// `(scope-pair, rec2, &dest, op, c, d)`. Tail: `1038:0105` EH pop +
/// [`dispose_2d55`].
pub fn draw_sprite_14fb(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    dims: u32,
    scope: u32,
    op: u16,
    c: u32,
    d: u32,
) {
    if rec == Far::NULL {
        api.warn_1ac5(dgm(0x2d65));
        return;
    }
    let mut proxy = ProxyObj::default();
    proxy_init_2bb0(&mut proxy);
    let frame = dgm(0); // ss:bp-0x36 EH frame local
    api.eh_push_4a6b(frame);
    if api.eh_test_00d0(frame) == 0 {
        let rec2 = proxy_load_2be1(api, state, &mut proxy, rec, 0);
        let rd = api.far_read(rec, 0x14);
        let rdw = |o: usize| u32::from_le_bytes([rd[o], rd[o + 1], rd[o + 2], rd[o + 3]]);
        let base = Far::from(pos);
        // asm 0x1554/0x1563: `movsx [bp+0x10]` (dims.hi) vs rec->0x10 and
        // `movsx [bp+0xe]` (dims.lo) vs rec->0xc.
        if (dims >> 16) as u16 as i16 as i32 == rdw(0x10) as i32
            && (dims as u16) as i16 as i32 == rdw(0x0c) as i32
        {
            // dest rect → the ss:bp-0x12 local (12aa's `b`)
            api.blit_dest_3e52(rec2, base);
        } else {
            let delta = base.fold_add(dims as u16).fold_add((dims >> 16) as u16);
            api.blit_scaled_0c32(base, delta); // dest rect → the same local
        }
        op_apply_12aa(
            api,
            state,
            Far::from(u32::from(scope)),
            rec2,
            dgm(0), // ss:bp-0x12 dest rect local
            op,
            c,
            Far::from(d),
        );
    }
    api.eh_pop_0105(frame);
    dispose_2d55(api, state, &proxy);
}

/// `FUN_10f0_15fc` — DrawSprite variant: dims read from the record
/// (hh16_raw.c:31936-31953; asm 31:0x15fc-0x1651; UNLOCK 0x15b8).
///
/// Args `(rec: far, pos: dword, scope: word, op: word, c: dword,
/// d: dword)`; loads `rec->0xc / rec->0x10` into the dims dword
/// (asm 0x160e-0x161f) and forwards to [`draw_sprite_14fb`] with
/// `dims = {rec->0xc, rec->0x10}`, `scope-pair = (w_e, w_10)`,
/// `c = 0`, `d = (w_12 | c<<16)` (the 0x1a-byte frame, asm 0x1622-0x1643).
pub fn draw_sprite_rec_dims_15fc(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    scope_lo: u16,
    scope_hi: u16,
    op: u16,
    d: u32,
) {
    let dims = (u32::from(far_u16(api, rec.disp(0x10))) << 16) | u32::from(far_u16(api, rec.disp(0xc)));
    draw_sprite_14fb(
        api,
        state,
        rec,
        pos,
        dims,
        u32::from(scope_lo) | (u32::from(scope_hi) << 16),
        op,
        0,
        d,
    );
}

/// `FUN_10f0_1688` — DrawSprite wrapper: `c = 0` and `d = 0`
/// (hh16_raw.c:31997-32038; asm 31:0x1688-0x182d; UNLOCK 0x1644: the
/// `push 0` at 0x1699 and the 0x10-byte frame).
pub fn draw_sprite_1688(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
    scope_lo: u16,
    scope_hi: u16,
    op: u16,
) {
    draw_sprite_rec_dims_15fc(api, state, rec, pos, scope_lo, scope_hi, op, 0);
}

/// `FUN_10f0_182d` — the sprite dispose dispatcher
/// (hh16_raw.c:32039-32091; asm 31:0x182d-0x18f4; UNLOCK 0x17e9).
///
/// `(rec->0x53 & 8) && (rec->0x53 & 0x10) && rec->0x52 == 0` →
/// [`auto_advance_368b`]`(rec, 0)`. When `rec->3 == 0`: mode =
/// `rec->0x53 >> 5`, overridden by `[0x2b54]` when it equals 4
/// (asm 0x32059/0x3206b `0x2b54` reads); mode 2 →
/// [`dispose_stage_35b3`]; mode 3 → same only when the `&8`/`&0x10`/`0x52`
/// guards hold (asm 0x32085-0x32085 fall-through).
pub fn dispose_dispatch_182d(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let f53 = far_u8(api, rec.disp(0x53));
    if (f53 & 8) != 0 && (f53 & 0x10) != 0 && far_u8(api, rec.disp(0x52)) == 0 {
        auto_advance_368b(api, state, rec, 0);
    }
    if far_u8(api, rec.disp(3)) == 0 {
        let raw = f53 >> 5;
        let mode = if raw == 4 { state.cache_mode } else { raw };
        if mode == 2 {
            dispose_stage_obj_35b3(api, rec);
        } else if mode == 3 {
            let f53b = far_u8(api, rec.disp(0x53));
            if (f53b & 8) != 0 && (f53b & 0x10) != 0 && far_u8(api, rec.disp(0x52)) == 0 {
                dispose_stage_obj_35b3(api, rec);
            }
        }
    }
}

/// `FUN_10f0_18f4` — dispose when loaded (hh16_raw.c:32092-32110; asm
/// 31:0x18f4-0x1c55; UNLOCK 0x18b0): `rec->2 == 1` → [`dispose_dispatch_182d`].
pub fn dispose_loaded_18f4(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    if far_u8(api, rec.disp(2)) == 1 {
        dispose_dispatch_182d(api, state, rec);
    }
}

/// `FUN_10f0_1c55` — load a sprite resource id (hh16_raw.c:32111-32132;
/// asm 31:0x1c55-0x1ca9; UNLOCK 0x1c11): ids `<= 0x752f` (signed) go to
/// `10a0:03ab`; larger fatal (`Attempt to load sprite image id exceeding
/// kLastLoadedSpriteID`, flag = id) and return NULL.
pub fn load_image_1c55(api: &mut dyn Seg10f0Api, id: u16) -> Far {
    if (id as i16) <= 0x752f {
        api.res_load_03ab(id)
    } else {
        api.fatal_19ba(dgm(0x2d7c), dgm(0x2dba), id);
        Far::NULL
    }
}

/// `FUN_10f0_202a` — the sprite load gate (hh16_raw.c:32467-32541; asm
/// 31:0x202a-0x2133; UNLOCK 0x1fe6). Returns the "loaded" byte.
///
/// `*(word*)rec == 1` → 1. `rec->2 != 1` → 1. `rec->0x40 != 0 ||
/// rec->0x44 != 0` → 1. Otherwise: save `rec->0x52`, set it to 1, EH
/// push/test — clear → [`load_header_1ca9`]`(rec)` (landed) — EH pop,
/// stamp `rec->0x28/0x2a = 1110:18e5()`, restore `0x52`, `1038:0131`,
/// return `rec->0x40 != 0`.
pub fn load_gate_202a(api: &mut dyn Seg10f0Api, _state: &mut DgroupState, rec: Far) -> u8 {
    if far_u16(api, rec) == 1 {
        return 1;
    }
    if far_u8(api, rec.disp(2)) != 1 {
        return 1;
    }
    if far_u32(api, rec.disp(0x40)) != 0 || far_u32(api, rec.disp(0x44)) != 0 {
        return 1;
    }
    let saved = far_u8(api, rec.disp(0x52));
    set_far_u8(api, rec.disp(0x52), 1);
    let frame = dgm(0); // ss:bp-0x2e EH local
    api.eh_push_4a6b(frame);
    if api.eh_test_00d0(frame) == 0 {
        api.load_header_1ca9(rec);
    }
    api.eh_pop_0105(frame);
    let t = api.tick_18e5();
    set_far_u32(api, rec.disp(0x28), t);
    set_far_u8(api, rec.disp(0x52), saved);
    api.eh_end_0131(frame);
    (far_u32(api, rec.disp(0x40)) != 0) as u8
}

/// The wave-binding local of [`paint_slot_lookup_2282`]:
/// `{dword snd @+0, byte mode @+4}` — what `2133` stores and `2232`
/// consumes (`wav->4 = snd->3` is the saved mode byte).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Default)]
pub struct WaveBinding {
    /// +0 — the bound sound record.
    pub snd: Far,
    /// +4 — the saved `snd->3` mode byte.
    pub mode: u8,
}

/// `FUN_10f0_2133` — qwaveAddCallback: bind a sound record to a sprite
/// record (hh16_raw.c:32542-32657; asm 31:0x2133-0x2232; UNLOCK 0x20ef).
///
/// `*wav = snd; wav->4 = snd->3; snd->3 = 1`. When `snd->8 == 0 &&
/// snd->2 == 1`: proxy init + EH frame; clear test → [`proxy_load_2be1`],
/// [`get_sprite_0f44`]`(rec2, want_ptr, want_buf=false)` (asm 0x21bb
/// pushes the `(0,0)` outBuf), [`image_region_0d55`]`(rec2, ptr)` on a
/// non-null pointer, [`unlock_scope_110d`] (dead arg), EH pop, then
/// [`dispose_2d55`]. Returns `snd->8` (the dword at asm 0x2216).
pub fn wave_bind_2133(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    wav: &mut WaveBinding,
    snd: Far,
) -> Far {
    wav.snd = snd;
    wav.mode = far_u8(api, snd.disp(3));
    set_far_u8(api, snd.disp(3), 1);
    if far_u32(api, snd.disp(8)) == 0 && far_u8(api, snd.disp(2)) == 1 {
        let mut proxy = ProxyObj::default();
        proxy_init_2bb0(&mut proxy);
        let frame = dgm(0); // ss:bp-0x32
        api.eh_push_4a6b(frame);
        if api.eh_test_00d0(frame) == 0 {
            let rec2 = proxy_load_2be1(api, state, &mut proxy, snd, 0);
            let (ptr, _buf) = get_sprite_0f44(api, state, rec2, true, false);
            if ptr != Far::NULL {
                image_region_0d55(api, rec2, ptr);
            }
            unlock_scope_110d(api, state);
        }
        api.eh_pop_0105(frame);
        dispose_2d55(api, state, &proxy);
    }
    Far::from(far_u32(api, snd.disp(8)))
}

/// `FUN_10f0_2232` — re-dispose a held record (hh16_raw.c:32658-32681;
/// asm 31:0x2232-0x2282; UNLOCK 0x21ee): `rec = *holder`; when set:
/// `holder->4 != 2 → rec->3 = holder->4`; then [`dispose_loaded_18f4`].
/// The caller's holder is the [`WaveBinding`] local.
pub fn redispose_2232(api: &mut dyn Seg10f0Api, state: &mut DgroupState, binding: &WaveBinding) {
    if binding.snd != Far::NULL {
        if binding.mode != 2 {
            set_far_u8(api, binding.snd.disp(3), binding.mode);
        }
        dispose_loaded_18f4(api, state, binding.snd);
    }
}

/// `FUN_10f0_2282` — the paint-slot lookup (hh16_raw.c:32682-32738; asm
/// 31:0x2282-0x237b; UNLOCK 0x223e). Args `(rec: far, pos: dword)` —
/// `pos` is 1126's scroll-adjusted far (word pair). Returns the cursor.
///
/// `rec->2 == 2`: `1128:0000()`; when non-null and `*cursor != 0`:
/// `3e52(rec, pos, &rect)` + `1128:0432(cursor, &rect)`. Otherwise:
/// [`wave_bind_2133`]`(&wav, rec)`; when the movie handle and its `[0]`
/// are non-null: cursor alloc, `1128:0393(movi, cursor)`,
/// `1128:0470(cursor, rec->0x14 + pos.lo, rec->0x16 + pos.hi)`;
/// finally [`redispose_2232`] on the binding.
pub fn paint_slot_lookup_2282(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    rec: Far,
    pos: u32,
) -> Far {
    let mut cursor = Far::NULL;
    if far_u8(api, rec.disp(2)) == 2 {
        cursor = api.cursor_alloc_0000().unwrap_or(Far::NULL);
        if cursor != Far::NULL && far_u32(api, cursor) != 0 {
            api.blit_dest_3e52(rec, Far::from(pos)); // rect → ss:bp-0xe
            api.cursor_rect_0432(cursor, dgm(0)); // ss:bp-0xe rect local
        }
    } else {
        let mut binding = WaveBinding::default();
        let movi = wave_bind_2133(api, state, &mut binding, rec);
        if movi != Far::NULL && far_u32(api, movi) != 0 {
            cursor = api.cursor_alloc_0000().unwrap_or(Far::NULL);
            if cursor != Far::NULL && far_u32(api, cursor) != 0 {
                api.cursor_bind_0393(movi, cursor);
                let x = far_u16(api, rec.disp(0x14)).wrapping_add(pos as u16);
                let y = far_u16(api, rec.disp(0x16)).wrapping_add((pos >> 16) as u16);
                api.cursor_move_0470(cursor, x, y);
            }
        }
        redispose_2232(api, state, &binding);
    }
    cursor
}

/// `FUN_10f0_237b` — accumulate a sprite's dirty bounds into the record
/// (hh16_raw.c:32739-32787; asm 31:0x237b-0x24b9; UNLOCK 0x2337).
///
/// Args `(rec: far, rect: far-or-null)` (`rect` = 0x10 bytes = 4 longs:
/// {left, top, right, bottom} at +0/+4/+8/+0xc). `script = 1020:0000()`.
/// `rect == 0`: clear rec+0x30/0x34; if `rec->0x2c != script || rec->0x38
/// < rec->0xc` → `rec->0x38 = rec->0xc`; `rec->0x3c = rec->0x10`.
/// Else when `rec->0x2c == script`: min/min/max/max the four longs into
/// +0x30/+0x34/+0x3c/+0x38 (asm 0x23b1-0x2437). Else `1000:480f(rect →
/// rec+0x30, 0x10)`. Tail: `rec->0x2c = script`.
pub fn stamp_bounds_237b(api: &mut dyn Seg10f0Api, rec: Far, rect: Option<Far>) {
    let script = api.script_0000();
    match rect {
        None => {
            set_far_u32(api, rec.disp(0x34), 0);
            set_far_u32(api, rec.disp(0x30), 0);
            let script_id = u32::from(script);
            let last = far_u32(api, rec.disp(0x38));
            let bottom = far_u32(api, rec.disp(0xc));
            if far_u32(api, rec.disp(0x2c)) != script_id
                || (last as i32) < (bottom as i32)
            {
                set_far_u32(api, rec.disp(0x38), bottom);
            }
            let right = far_u32(api, rec.disp(0x10));
            set_far_u32(api, rec.disp(0x3c), right);
        }
        Some(r) => {
            if far_u32(api, rec.disp(0x2c)) == u32::from(script) {
                let rl = far_u32(api, r) as i32;
                if rl < far_u32(api, rec.disp(0x30)) as i32 {
                    set_far_u32(api, rec.disp(0x30), rl as u32);
                }
                let rt = far_u32(api, r.disp(4)) as i32;
                if rt < far_u32(api, rec.disp(0x34)) as i32 {
                    set_far_u32(api, rec.disp(0x34), rt as u32);
                }
                let rr = far_u32(api, r.disp(0xc)) as i32;
                if (far_u32(api, rec.disp(0x3c)) as i32) < rr {
                    set_far_u32(api, rec.disp(0x3c), rr as u32);
                }
                let rb = far_u32(api, r.disp(8)) as i32;
                if (far_u32(api, rec.disp(0x38)) as i32) < rb {
                    set_far_u32(api, rec.disp(0x38), rb as u32);
                }
            } else {
                let bytes = api.far_read(r, 0x10);
                api.far_write(rec.disp(0x30), &bytes);
            }
        }
    }
    set_far_u32(api, rec.disp(0x2c), u32::from(script));
}

/// `FUN_10f0_24b9` — stamp the loaded record's bounds
/// (hh16_raw.c:32788-32807; asm 31:0x24b9-0x24fd; UNLOCK 0x2475):
/// `2a32(id)` → non-null → [`stamp_bounds_237b`]`.
pub fn stamp_loaded_24b9(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16, rect: Option<Far>) {
    let rec = sprite_ready_2a32(api, state, id);
    if rec != Far::NULL {
        stamp_bounds_237b(api, rec, rect);
    }
}

/// `FUN_10f0_24fd` — clear a wave record and restamp bounds
/// (hh16_raw.c:32808-32861; asm 31:0x24fd-0x25b7; UNLOCK 0x24b9):
/// `10e0:0cc1()`, zero words +0..+0x25 (the exact store set at asm
/// 0x2513-0x259a: word[0], bytes 2/3, dwords 4/8/0xc/0x10/0x1c/0x20/0x24,
/// words 0x14/0x16/0x18/0x1a), then [`stamp_bounds_237b`]`(rec, None)`.
pub fn wave_clear_24fd(api: &mut dyn Seg10f0Api, rec: Far) {
    api.audio_lock_0cc1();
    set_far_u16(api, rec, 0);
    set_far_u8(api, rec.disp(2), 0);
    set_far_u8(api, rec.disp(3), 0);
    for off in [4u16, 8, 0xc, 0x10, 0x1c, 0x20, 0x24] {
        set_far_u32(api, rec.disp(off), 0);
    }
    for off in [0x14u16, 0x16, 0x18, 0x1a] {
        set_far_u16(api, rec.disp(off), 0);
    }
    stamp_bounds_237b(api, rec, None);
}

/// `FUN_10f0_25b7` — init a sprite (type 1) record
/// (hh16_raw.c:32862-32890; asm 31:0x25b7-0x2657; UNLOCK 0x2573):
/// [`wave_clear_24fd`], clear +0x40/+0x50, `0x53 |= 4; &= 0xfe; &= 0xfd`,
/// `+0x52 = 0`, `|= 8`, `|= 0x10`, `&= 0x1f`, `|= 0x80`, links
/// `+0x44/+0x48 = 0`, `+0x4c = -1`, `+2 = 1` (exact order, asm
/// 0x25d5-0x264e).
pub fn sprite_init_25b7(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u32(api, rec.disp(0x40), 0);
    set_far_u16(api, rec.disp(0x50), 0);
    let mut f53 = far_u8(api, rec.disp(0x53));
    f53 |= 4;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0xfe;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0xfd;
    set_far_u8(api, rec.disp(0x53), f53);
    set_far_u8(api, rec.disp(0x52), 0);
    let f53 = far_u8(api, rec.disp(0x53)) | 8;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) | 0x10;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) & 0x1f;
    set_far_u8(api, rec.disp(0x53), f53);
    let f53 = far_u8(api, rec.disp(0x53)) | 0x80;
    set_far_u8(api, rec.disp(0x53), f53);
    set_far_u32(api, rec.disp(0x44), 0);
    set_far_u32(api, rec.disp(0x48), 0);
    set_far_u32(api, rec.disp(0x4c), 0xffff_ffff);
    set_far_u8(api, rec.disp(2), 1);
}

/// `FUN_10f0_2657` — init a type 2 record (hh16_raw.c:32891-32907; asm
/// 31:0x2657-0x268d; UNLOCK 0x2613): [`wave_clear_24fd`], `+0x40 = 0`,
/// `+2 = 2`.
pub fn sprite_init2_2657(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u32(api, rec.disp(0x40), 0);
    set_far_u8(api, rec.disp(2), 2);
}

/// `FUN_10f0_268d` — init a type 3 record (hh16_raw.c:32908-32923; asm
/// 31:0x268d-0x26b7; UNLOCK 0x2649): [`wave_clear_24fd`], `+2 = 3`.
pub fn sprite_init3_268d(api: &mut dyn Seg10f0Api, rec: Far) {
    wave_clear_24fd(api, rec);
    set_far_u8(api, rec.disp(2), 3);
}

/// `FUN_10f0_26b7` — zero every slot pointer (hh16_raw.c:32924-32950;
/// asm 31:0x26b7-0x2702; UNLOCK 0x2673): `for i in 0..30999`:
/// `slot = [0x884a] fold+ (i << 2 via 1000:3a24)`; `*slot = 0`
/// (the dword write at asm 0x26c8-0x26e0).
pub fn clear_slots_26b7(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    for i in 0..SPRITE_ID_MAX {
        let prod = api.shl_3a24(i, 0, 2);
        let slot = state.sprite_slots.fold_add(prod as u16);
        set_far_u32(api, slot, 0);
    }
}

/// `FUN_1000_415e(size) -> dx:ax` + ctor wrapper shared by 2702/2745/2788:
/// alloc; non-null → run `ctor`.
fn alloc_ctor(api: &mut dyn Seg10f0Api, size: u16, ctor: fn(&mut dyn Seg10f0Api, Far)) -> Far {
    let rec = api.mem_alloc_415e(size).unwrap_or(Far::NULL);
    if rec != Far::NULL {
        ctor(api, rec);
    }
    rec
}

/// `FUN_10f0_2702` — make a type-1 record: `1000:415e(0x54)` +
/// [`sprite_init_25b7`] (hh16_raw.c:32951-32970; asm 31:0x2702-0x2745;
/// UNLOCK 0x26a9).
pub fn make_sprite1_2702(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x54, sprite_init_25b7)
}

/// `FUN_10f0_2745` — make a type-2 record: `415e(0x44)` +
/// [`sprite_init2_2657`] (hh16_raw.c:32971-32990; asm 31:0x2745-0x2788;
/// UNLOCK 0x26ec).
pub fn make_sprite2_2745(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x44, sprite_init2_2657)
}

/// `FUN_10f0_2788` — make a type-3 record: `415e(0x46)` +
/// [`sprite_init3_268d`] (hh16_raw.c:32991-33010; asm 31:0x2788-0x27cb;
/// UNLOCK 0x272f).
pub fn make_sprite3_2788(api: &mut dyn Seg10f0Api) -> Far {
    alloc_ctor(api, 0x46, sprite_init3_268d)
}

/// `FUN_10f0_27cb` — make a record by kind, warning on failure
/// (hh16_raw.c:33011-33044; asm 31:0x27cb-0x2846; UNLOCK 0x2772):
/// 1/2/3 → the three makers; NULL → `1050:19ba("MakeSpriteRec returning
/// nil", tag, kind)` (asm 0x2827; the 0x100000-style guard in the decomp
/// is the kinds outside 1..3 falling to the same warning with the kind
/// word).
pub fn make_sprite_27cb(api: &mut dyn Seg10f0Api, kind: u16) -> Far {
    let rec = match kind {
        1 => make_sprite1_2702(api),
        2 => make_sprite2_2745(api),
        3 => make_sprite3_2788(api),
        _ => Far::NULL,
    };
    if rec == Far::NULL {
        api.fatal_19ba(dgm(0x2de9), dgm(0x2e05), kind);
    }
    rec
}

/// `FUN_10f0_2846` — free a record (hh16_raw.c:33045-33061; asm
/// 31:0x2846-0x2870; UNLOCK 0x27ed): non-null → `1000:40be`.
pub fn free_slot_2846(api: &mut dyn Seg10f0Api, rec: Far) {
    if rec != Far::NULL {
        api.mem_free_40be(rec);
    }
}

/// `FUN_10f0_2870` — slot pointer for a sprite id (hh16_raw.c:33062-33085;
/// asm 31:0x2870-0x28db; UNLOCK 0x2817): ids outside `1..=30999` fatal
/// (`sprite id invalid`, flag = id) and return NULL; otherwise
/// [`slot_ptr`].
pub fn sprite_ptr_2870(api: &mut dyn Seg10f0Api, state: &DgroupState, id: u16) -> Far {
    if (id as i16) < 1 || id > SPRITE_ID_MAX {
        api.fatal_19ba(dgm(0x2e0b), dgm(0x2e1d), id);
        return Far::NULL;
    }
    slot_ptr(api, state, id)
}

/// `FUN_10f0_28db` — GetSpritePtr (hh16_raw.c:33086-33148; asm
/// 31:0x28db-0x2a0f; UNLOCK 0x2877). Args `(id: word, flags: word,
/// make: word)`.
///
/// `slot = 2870(id)`; `rec = *slot`. When NULL: `make == 0` → warn
/// (`sprite undefined`) unless `flags & 4`; `make != 0` → when
/// `flags & 2`: the busy latch `10c0:1473(0)` + [`load_image_1c55`] +
/// `10c0:1473(1)` gates on a non-null result, else the gate byte is 1;
/// when open: `rec = 27cb(make)` (the make word IS the record kind —
/// asm 0x295b pushes `[bp+0xa]`) and the slot stores it. Tail:
/// `rec != 0` → `rec->[0] = id`; `flags & 1` → [`load_gate_202a`];
/// failed and `!(flags & 4)` → warn (`LoadSpritePtr failed`).
pub fn sprite_get_28db(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    id: u16,
    flags: u16,
    make: u16,
) -> Far {
    let slot = sprite_ptr_2870(api, state, id);
    let mut rec = if slot != Far::NULL {
        Far::from(far_u32(api, slot))
    } else {
        Far::NULL
    };
    if rec == Far::NULL {
        if make == 0 {
            if flags & 4 == 0 {
                api.fatal_19ba(dgm(0x2e2e), dgm(0x2e3f), id);
            }
        } else {
            let go = if flags & 2 != 0 {
                api.res_busy_1473(0);
                let loaded = load_image_1c55(api, id);
                let ok = (loaded.off | loaded.seg) != 0;
                api.res_busy_1473(1);
                ok
            } else {
                true
            };
            if go {
                let made = make_sprite_27cb(api, make);
                if slot != Far::NULL {
                    set_far_u32(api, slot, u32::from(made));
                }
                rec = made;
            }
        }
    }
    if rec != Far::NULL {
        set_far_u16(api, rec, id);
        if flags & 1 != 0 && load_gate_202a(api, state, rec) == 0 && flags & 4 == 0 {
            api.fatal_19ba(dgm(0x2e4d), dgm(0x2e62), id);
        }
    }
    rec
}

/// `FUN_10f0_2a0f` — GetSpritePtr(id, 1, 1) (hh16_raw.c:33149-33163; asm
/// 31:0x2a0f-0x2a32; UNLOCK 0x2994).
pub fn sprite_load_2a0f(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16) -> Far {
    sprite_get_28db(api, state, id, 1, 1)
}

/// `FUN_10f0_2a32` — GetSpritePtr(id, 0, 1) (hh16_raw.c:33164-33178; asm
/// 31:0x2a32-0x2bb0; UNLOCK 0x29b7).
pub fn sprite_ready_2a32(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16) -> Far {
    sprite_get_28db(api, state, id, 0, 1)
}

/// `FUN_10f0_2bb0` — proxy init: `{rec = 0, mode = 0x100, saved52 = 2}`
/// (hh16_raw.c:33179-33197; asm 31:0x2bb0-0x2be1; UNLOCK 0x2b35).
pub fn proxy_init_2bb0(proxy: &mut ProxyObj) {
    *proxy = ProxyObj { rec: Far::NULL, mode: 0x100, saved52: 2 };
}

/// `FUN_10f0_2be1` — proxy load with id 0 (hh16_raw.c:33198-33213; asm
/// 31:0x2be1-0x2c35; UNLOCK 0x2b66): forwards `(proxy, rec, 0)` to
/// [`proxy_load_2c35`].
pub fn proxy_load_2be1(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    proxy: &mut ProxyObj,
    rec: Far,
    id: u16,
) -> Far {
    proxy_load_2c35(api, state, proxy, rec, id)
}

/// `FUN_10f0_2c35` — proxy load (hh16_raw.c:33214-33252; asm
/// 31:0x2c35-0x2cdb; UNLOCK 0x2bba): `rec == 0 → 2a32(id)`; live record
/// with `rec->2 != 1 || rec->0x44 == 0` → [`load_gate_202a`]; `rec->2 ==
/// 1` → [`cache_copy_2cdb`] else [`proxy_init_2bb0`]; stamp
/// `rec->0x28/0x2a` with the tick; returns the record.
pub fn proxy_load_2c35(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    proxy: &mut ProxyObj,
    mut rec: Far,
    id: u16,
) -> Far {
    if rec == Far::NULL {
        rec = sprite_ready_2a32(api, state, id);
    }
    if rec != Far::NULL && (far_u8(api, rec.disp(2)) != 1 || far_u32(api, rec.disp(0x44)) == 0) {
        load_gate_202a(api, state, rec);
    }
    if rec != Far::NULL && far_u8(api, rec.disp(2)) == 1 {
        cache_copy_2cdb(api, proxy, rec);
    } else {
        proxy_init_2bb0(proxy);
    }
    if rec != Far::NULL {
        let t = api.tick_18e5();
        set_far_u32(api, rec.disp(0x28), t);
    }
    rec
}

/// `FUN_10f0_2cdb` — bind a proxy to a record (hh16_raw.c:33253-33286;
/// asm 31:0x2cdb-0x2d55; UNLOCK 0x2c60): `proxy.rec = rec`; `saved52 =
/// rec->0x52`; `rec->0x52 = 1`; `rec->0x40 != 0` → `mode =
/// (i16)1120:1010(rec->0x40)` + lock, else `mode = 0x100`.
pub fn cache_copy_2cdb(api: &mut dyn Seg10f0Api, proxy: &mut ProxyObj, rec: Far) {
    proxy.rec = rec;
    proxy.saved52 = far_u8(api, rec.disp(0x52));
    set_far_u8(api, rec.disp(0x52), 1);
    if far_u32(api, rec.disp(0x40)) != 0 {
        let h = Far::from(far_u32(api, rec.disp(0x40)));
        proxy.mode = api.image_mode_1010(h) as i16 as u16;
        api.image_lock_0fd1(h);
    } else {
        proxy.mode = 0x100;
    }
}

/// `FUN_10f0_2d55` — proxy dispose (hh16_raw.c:33287-33319; asm
/// 31:0x2d55-0x3498; UNLOCK 0x2cda): record non-null →
/// `mode != 0x100 && rec->0x40 != 0` → `1120:1027(rec->0x40, mode.lo)`;
/// `saved52 != 2 → rec->0x52 = saved52`; [`dispose_dispatch_182d`].
pub fn dispose_2d55(api: &mut dyn Seg10f0Api, state: &mut DgroupState, proxy: &ProxyObj) {
    let rec = proxy.rec;
    if rec != Far::NULL {
        if proxy.mode != 0x100 && far_u32(api, rec.disp(0x40)) != 0 {
            let h = Far::from(far_u32(api, rec.disp(0x40)));
            api.image_clip_1027(h, proxy.mode as u8);
        }
        if proxy.saved52 != 2 {
            set_far_u8(api, rec.disp(0x52), proxy.saved52);
        }
        dispose_dispatch_182d(api, state, rec);
    }
}

/// `FUN_10f0_3498` — dispose a record's image (hh16_raw.c:33320-33347;
/// asm 31:0x3498-0x3524; UNLOCK 0x3405): `rec->0x40 != 0` →
/// `1120:0ddd` when `rec->0x53 & 1` (engine buffer) else `10c0:1450`
/// (loaded resource); `rec->0x40 = 0`; then [`noop_0848`].
pub fn dispose_image_3498(api: &mut dyn Seg10f0Api, rec: Far) {
    if far_u32(api, rec.disp(0x40)) != 0 {
        let h = Far::from(far_u32(api, rec.disp(0x40)));
        if far_u8(api, rec.disp(0x53)) & 1 != 0 {
            api.image_close_0ddd(h);
        } else {
            api.res_release_1450(h);
        }
        set_far_u32(api, rec.disp(0x40), 0);
    }
    noop_0848();
}

/// `FUN_10f0_3524` — dispose a stage record (hh16_raw.c:33348-33378; asm
/// 31:0x3524-0x35b3; UNLOCK 0x3491): `1138:0000(-1,-1)`; `rec->0x40 != 0`
/// → `h = rec->0x40`; non-null → `n = 1138:030b(h, 0)`,
/// `ss:[0x10] += (u16)n`, the streamable vtable+0 slot with mode 3
/// (`lcall es:[bx]`); `rec->0x40 = 0`. (The `ss:[0x14]` store in the tail
/// is the EH-frame restore, asm 0x35a8 — no modeled state.)
pub fn dispose_stage_3524(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    api.rgn_init_0000(0xffff, 0xffff);
    if far_u32(api, rec.disp(0x40)) != 0 {
        let h = Far::from(far_u32(api, rec.disp(0x40)));
        if h != Far::NULL {
            let n = api.rgn_release_030b(h, 0);
            state.live_objects = state.live_objects.wrapping_add(u32::from(n as u16));
            api.stream_dtor_vcall(h, 3);
        }
        set_far_u32(api, rec.disp(0x40), 0);
    }
}

/// `FUN_10f0_35b3` — release a record's cursor (hh16_raw.c:33379-33400;
/// asm 31:0x35b3-0x35f2; UNLOCK 0x3520): `rec->8 != 0` → `1128:0060`,
/// `rec->8 = 0`.
pub fn dispose_stage_obj_35b3(api: &mut dyn Seg10f0Api, rec: Far) {
    if far_u32(api, rec.disp(8)) != 0 {
        let cursor = Far::from(far_u32(api, rec.disp(8)));
        api.cursor_show_0060(cursor);
        set_far_u32(api, rec.disp(8), 0);
    }
}

/// `FUN_10f0_35f2` — dispose cursor + loaded record
/// (hh16_raw.c:33401-33416; asm 31:0x35f2-0x3621; UNLOCK 0x355f):
/// [`dispose_stage_obj_35b3`] then [`dispose_if_loaded_085d`].
pub fn dispose_cursor_and_image_35f2(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    dispose_stage_obj_35b3(api, rec);
    dispose_if_loaded_085d(api, state, rec);
}

/// `FUN_10f0_3621` — the sprite dispose op (hh16_raw.c:33417-33444; asm
/// 31:0x3621-0x368b; UNLOCK 0x358e): type 1 → [`dispose_image_3498`],
/// type 2 → [`dispose_stage_3524`]; `flag != 0` →
/// [`dispose_cursor_and_image_35f2`]; `rec->0x28 = t + 0xc0000000`
/// (asm 0x3679, the tombstone stamp).
pub fn dispose_op_3621(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far, flag: u8, t: u32) {
    match far_u8(api, rec.disp(2)) {
        1 => dispose_image_3498(api, rec),
        2 => dispose_stage_3524(api, state, rec),
        _ => {}
    }
    if flag != 0 {
        dispose_cursor_and_image_35f2(api, state, rec);
    }
    set_far_u32(api, rec.disp(0x28), t.wrapping_add(0xc000_0000));
}

/// `FUN_10f0_368b` — dispose at the current tick (hh16_raw.c:33445-33462;
/// asm 31:0x368b-0x36b8; UNLOCK 0x35f8): `1110:18e5()` +
/// [`dispose_op_3621`].
pub fn auto_advance_368b(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far, flag: u8) {
    let t = api.tick_18e5();
    dispose_op_3621(api, state, rec, flag, t);
}

/// `FUN_10f0_36b8` — dispose a slot's record (hh16_raw.c:33463-33483; asm
/// 31:0x36b8-0x370a; UNLOCK 0x3625): `*slot != 0` →
/// [`auto_advance_368b`]`(rec, 1)` + [`free_slot_2846`] + `*slot = 0`.
pub fn dispose_slot_36b8(api: &mut dyn Seg10f0Api, state: &mut DgroupState, slot: Far) {
    let rec = Far::from(far_u32(api, slot));
    if rec != Far::NULL {
        auto_advance_368b(api, state, rec, 1);
        free_slot_2846(api, rec);
        set_far_u32(api, slot, 0);
    }
}

/// `FUN_10f0_370a` — dispose by sprite id (hh16_raw.c:33484-33503; asm
/// 31:0x370a-0x3748; UNLOCK 0x3677): `2870(id)` non-null →
/// [`dispose_slot_36b8`].
pub fn dispose_id_370a(api: &mut dyn Seg10f0Api, state: &mut DgroupState, id: u16) {
    let slot = sprite_ptr_2870(api, state, id);
    if (slot.off | slot.seg) != 0 {
        dispose_slot_36b8(api, state, slot);
    }
}

/// `FUN_10f0_3748` — the quit sweep (hh16_raw.c:33504-33542; asm
/// 31:0x3748-0x3e52; UNLOCK 0x36b4): [`drain_08a0`]; when the slot table
/// is non-null, walk `slots .. slots+0xe45c` in 4-byte steps (the
/// carry-folding end computation, see the correction note) and
/// [`dispose_slot_36b8`] every non-null slot.
pub fn quit_3748(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    drain_08a0(api, state);
    if (state.sprite_slots.off | state.sprite_slots.seg) != 0 {
        let end = state.sprite_slots.fold_add(QUIT_WALK_BYTES as u16);
        let mut p = state.sprite_slots;
        loop {
            if far_u32(api, p) != 0 {
                dispose_slot_36b8(api, state, p);
            }
            p.off = p.off.wrapping_add(4);
            if p.off < end.off || (p.off == end.off && p.seg < end.seg) {
                continue;
            }
            break;
        }
    }
}

/// `FUN_10f0_4116` — offset a long-rect: `r[1] += p2; r[3] += p2;
/// r[0] += p3; r[2] += p3` (hh16_raw.c:33644-33665; asm 31:0x4116-0x42f3;
/// UNLOCK 0x4026; 32-bit wrapping exactly as the binary's 66-adds).
pub fn rect_offset_longs_4116(r: &mut [i32; 4], p2: i32, p3: i32) {
    r[1] = r[1].wrapping_add(p2);
    r[3] = r[3].wrapping_add(p2);
    r[0] = r[0].wrapping_add(p3);
    r[2] = r[2].wrapping_add(p3);
}

/// `FUN_10f0_42f3` — the int state-rect builder (hh16_raw.c:33666-33694;
/// asm 31:0x42f3-0x438f; UNLOCK 0x4203): out = `{h.hi, h.lo, h.hi +
/// rec->0xc, h.lo + rec->0x10}` (16-bit adds); `rec->0x1a != 0` →
/// `1118:0cfe(out, -(i16)rec->0x20, -(i16)rec->0x1c)`.
pub fn op_state_rect_42f3(api: &mut dyn Seg10f0Api, rec: Far, h: Far) -> [u16; 4] {
    let mut out = [
        h.seg,
        h.off,
        h.seg.wrapping_add(far_u16(api, rec.disp(0xc))),
        h.off.wrapping_add(far_u16(api, rec.disp(0x10))),
    ];
    if far_u16(api, rec.disp(0x1a)) != 0 {
        let dx = -(far_u16(api, rec.disp(0x20)) as i16);
        let dy = -(far_u16(api, rec.disp(0x1c)) as i16);
        out = api.rect_offset_0cfe(out, dx, dy);
    }
    out
}

/// `FUN_10f0_438f` — the long state-rect builder (hh16_raw.c:33695-33723;
/// asm 31:0x438f-0x44c1; UNLOCK 0x429f): out = `{(i32)h.hi, (i32)h.lo,
/// (i32)h.hi + rec->0xc, (i32)h.lo + rec->0x10}` (dword record reads);
/// `rec->0x1a != 0` → [`rect_offset_longs_4116`]`(-rec->0x20, -rec->0x1c)`
/// (dwords — an in-segment call).
pub fn op_state_rect_438f(api: &mut dyn Seg10f0Api, rec: Far, h: Far) -> [i32; 4] {
    let mut out = [
        i32::from(h.seg),
        i32::from(h.off),
        i32::from(h.seg).wrapping_add(far_u32(api, rec.disp(0xc)) as i32),
        i32::from(h.off).wrapping_add(far_u32(api, rec.disp(0x10)) as i32),
    ];
    if far_u16(api, rec.disp(0x1a)) != 0 {
        let dx = -(far_u32(api, rec.disp(0x20)) as i32);
        let dy = -(far_u32(api, rec.disp(0x1c)) as i32);
        rect_offset_longs_4116(&mut out, dx, dy);
    }
    out
}

/// `FUN_10f0_44c1` — GPort release (hh16_raw.c:33724-33747; asm
/// 31:0x44c1-0x4518; UNLOCK 0x43d1): when `rec->0x24 != 0` the by-value
/// tail is assembled — the `e` dword push, then `1000:4831` for the
/// `[bp+0x12]` block (`c`,`d`) and the `[bp+0xa]` block (`a`,`b`), then
/// the explicit `id`/`h` pushes — and `1080:06b7` runs.
pub fn gport_release_44c1(
    api: &mut dyn Seg10f0Api,
    rec: Far,
    a: u32,
    b: u32,
    c: u32,
    d: u32,
    e: u32,
) {
    if far_u32(api, rec.disp(0x24)) != 0 {
        api.stack_args_4831(0x12, 8); // ss:[bp+0x12] block → c, d
        api.stack_args_4831(0xa, 8); // ss:[bp+0xa] block → a, b
        let id = far_u16(api, rec);
        let h = far_u32(api, rec.disp(0x24));
        api.gport_draw_06b7(id, h, a, b, c, d, e);
    }
}

/// `FUN_10f0_4518` — GPort release with the sentinel `e`
/// (hh16_raw.c:33748-33794; asm 31:0x4518-0x4557; UNLOCK 0x4428): the
/// `0xffffffff` push opens the frame, the two `4831` copies follow, and
/// [`gport_release_44c1`]`(rec, a, b, c, d, -1)` runs.
pub fn set_sprite_rect_4518(api: &mut dyn Seg10f0Api, rec: Far, a: u32, b: u32, c: u32, d: u32) {
    api.stack_args_4831(0x12, 8);
    api.stack_args_4831(0xa, 8);
    gport_release_44c1(api, rec, a, b, c, d, 0xffff_ffff);
}

/// `FUN_10f0_4557` — set a stage record's position rect
/// (hh16_raw.c:33795-33824; asm 31:0x4557-0x4eed; UNLOCK 0x4467):
/// `2a32(id)`; type 2 → the new 8 bytes and the record's current +0xc
/// block are pushed (`4831` twice) into [`set_sprite_rect_4518`], then
/// `rec+0xc/0xe/0x10/0x12 = x1/y1/x2/y2`.
pub fn set_sprite_pos_4557(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    id: u16,
    x1: u16,
    y1: u16,
    x2: u16,
    y2: u16,
) {
    let rec = sprite_ready_2a32(api, state, id);
    if rec != Far::NULL && far_u8(api, rec.disp(2)) == 2 {
        let new = (x1, y1, x2, y2);
        api.stack_args_4831(0x8, 8); // ss:[bp+8] = the new words
        let old = api.far_read(rec.disp(0xc), 8);
        api.stack_args_4831(rec.off.wrapping_add(0xc), 8); // rec+0xc block
        let rd = |b: &[u8], o: usize| {
            u32::from_le_bytes([b[o], b[o + 1], b[o + 2], b[o + 3]])
        };
        set_sprite_rect_4518(
            api,
            rec,
            u32::from(new.0) | (u32::from(new.1) << 16),
            u32::from(new.2) | (u32::from(new.3) << 16),
            rd(&old, 0),
            rd(&old, 4),
        );
        set_far_u16(api, rec.disp(0xc), x1);
        set_far_u16(api, rec.disp(0xe), y1);
        set_far_u16(api, rec.disp(0x10), x2);
        set_far_u16(api, rec.disp(0x12), y2);
    }
}

/// `FUN_10f0_4eed` — the stage visibility test (hh16_raw.c:33825-33869;
/// asm 31:0x4eed-0x5b02; UNLOCK 0x4dfd): `rec->2 == 1 && !(rec->0x53 &
/// 4)` → 1; otherwise `h = (rec->2 == 2) ? rec->0x40 : 0` → 1 iff
/// `h != 0 && !(*h far deref … the dword at h+0x4b treated as a far
/// pointer … byte [ptr+0x32] & 0x10)`.
pub fn stage_visible_4eed(api: &mut dyn Seg10f0Api, rec: Far) -> u8 {
    if far_u8(api, rec.disp(2)) == 1 && far_u8(api, rec.disp(0x53)) & 4 == 0 {
        return 1;
    }
    let h = if far_u8(api, rec.disp(2)) == 2 {
        Far::from(far_u32(api, rec.disp(0x40)))
    } else {
        Far::NULL
    };
    if h != Far::NULL {
        let p = Far::from(far_u32(api, h.disp(0x4b)));
        if far_u8(api, p.disp(0x32)) & 0x10 == 0 {
            return 1;
        }
    }
    0
}

/// `FUN_10f0_5b02` — scan a 'Hot#' list resource
/// (hh16_raw.c:33870-33961; asm 31:0x5b02-0x5c82; UNLOCK 0x5a12).
///
/// Args `(res: far, out: Option<far>)`. `count = 1018:15f9(res,
/// 'Hot#')`. For i in 1..=count: `line = 1018:15a1(res, i, 'Hot#')`;
/// NULL → next. Pass gate: `out != NULL` passes unconditionally;
/// `out == NULL && res != NULL` runs `10a0:18a2(line)` (the returned
/// line word must lie within `res->0x10..=res->0x12`, signed) — asm
/// 0x5b5a-0x5bab. Passing lines: `1120:0fd1(line)`, walk
/// `entries = *(line)` to `end = line fold+ 0e33(line)` in 8-byte
/// entries (word id, word pad, dword value): id 0 skips; `out` with
/// `*out == id` → `out+0x14 = value`, found, break; else
/// `2a32(id)` → non-null `+0x14 = value`. After the walk
/// `10c0:1450(line)`; found stops the scan. Returns found.
pub fn scan_hotspots_5b02(
    api: &mut dyn Seg10f0Api,
    state: &mut DgroupState,
    res: Far,
    out: Option<Far>,
) -> u8 {
    let mut found = 0u8;
    let count = api.hot_count_15f9(u32::from(res));
    for i in 1..=count {
        let line = api.hot_at_15a1(u32::from(res), i);
        if line == Far::NULL {
            continue;
        }
        let pass = if out.is_none() {
            if res != Far::NULL {
                let y = api.res_hotspots_18a2(line) as i16;
                let lo = far_u16(api, res.disp(0x10)) as i16;
                let hi = far_u16(api, res.disp(0x12)) as i16;
                y >= lo && y <= hi
            } else {
                true
            }
        } else {
            true
        };
        if !pass {
            continue;
        }
        api.image_lock_0fd1(line);
        let end = line.fold_add(api.image_tell_0e33(line) as u16);
        let entries = Far::from(far_u32(api, line));
        let mut p = entries;
        while p.off < end.off {
            let id = far_u16(api, p);
            if id != 0 {
                let val = far_u32(api, p.disp(4));
                if let Some(o) = out {
                    if far_u16(api, o) == id {
                        set_far_u32(api, o.disp(0x14), val);
                        found = 1;
                        break;
                    }
                } else {
                    let r = sprite_ready_2a32(api, state, id);
                    if r != Far::NULL {
                        set_far_u32(api, r.disp(0x14), val);
                    }
                }
            }
            p.off = p.off.wrapping_add(8);
        }
        api.res_release_1450(line);
        if found != 0 {
            break;
        }
    }
    found
}

/// `FUN_10f0_5c82` — walk the 'Hot#' list for a record
/// (hh16_raw.c:33962-34051; asm 31:0x5c82-0x5d2d; UNLOCK 0x5b92).
///
/// `rec == NULL` → `1018:11f7(1, res, 'Hot#', 0)` until it returns NULL;
/// `rec != NULL` → `11f7(5, res, 'Hot#', *(u16*)rec)` per step. Each
/// non-null resource feeds [`scan_hotspots_5b02`]`(res, Some(rec))`;
/// found latches. Tail: `rec != NULL && !found` →
/// `rec->0x14 = rec->0x16 = 0`.
pub fn scan_hots_window_5c82(api: &mut dyn Seg10f0Api, state: &mut DgroupState, rec: Far) {
    let mut found = false;
    let mut res = Far::NULL;
    loop {
        res = if rec == Far::NULL {
            api.hot_iter_11f7(1, res, 0)
        } else {
            let id = far_u16(api, rec);
            api.hot_iter_11f7(5, res, id)
        };
        // asm 0x5ce5-0x5cf8: the 5b02 scan runs on every iteration,
        // INCLUDING the one that returned NULL — the loop-exit test
        // (asm 0x5d00) comes after the scan.
        if scan_hotspots_5b02(api, state, res, Some(rec)) != 0 {
            found = true;
        }
        if res == Far::NULL {
            break;
        }
    }
    if rec != Far::NULL && !found {
        set_far_u16(api, rec.disp(0x16), 0);
        set_far_u16(api, rec.disp(0x14), 0);
    }
}

/// `FUN_10f0_5d2d` — the record-less hotspot scan
/// (hh16_raw.c:34052-34088; asm 31:0x5d2d-0x5f30; UNLOCK 0x5c3d):
/// [`scan_hots_window_5c82`]`(NULL)` — the `5d2d` frame pushes a NULL
/// record (asm 0x5d45 stores the 0 dword at ss:bp-8).
pub fn scan_hots_all_5d2d(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    scan_hots_window_5c82(api, state, Far::NULL);
}

/// `FUN_10f0_5f30` — init the overlay list (hh16_raw.c:34089-34110; asm
/// 31:0x5f30-0x5f6a; UNLOCK 0x5e40): `[0x88a2/0x88a4] = ds:0x88a8`
/// (asm 0x5f41 stores **ds**, not the decomp's `unaff_SS` — correction
/// note), the sentinel node at `ds:0x88a8` gets `{+0: head, +4: head}`,
/// `[0x88a6] = 0`.
pub fn init_overlays_5f30(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    state.overlay_head = Far { off: DG_OVERLAY_SENTINEL, seg: DGROUP_SEG };
    set_far_u32(api, dgm(DG_OVERLAY_SENTINEL), u32::from(state.overlay_head));
    set_far_u32(api, dgm(DG_OVERLAY_SENTINEL).disp(4), u32::from(state.overlay_head));
    state.overlay_count = 0;
}

/// `FUN_10f0_5f6a` — add an overlay cursor node (hh16_raw.c:34111-34194;
/// asm 31:0x5f6a-0x63a6; UNLOCK 0x5e7a). Args `(spriteId: word, pos:
/// dword)`.
///
/// `node = 10a8:060b(0x1d)`; NULL → return NULL. Links: `node->4 =
/// [0x88a2]`, `node->0 = *head`, `*head->0... the head's first node's
/// +4 = node`, `*head = node` (asm 0x5f9e-0x5fd6); `node->0x19 dword =
/// 0`; `[0x88a6] += 1`; `node->8 = count`; `node->0xa = 0`; then
/// [`sprite_load_2a0f`]`(spriteId)` → `node->0xc/0xe`, `node->0x14 =
/// pos`, `node->0x18 = [0x2b5e]`, `node->0x10 dword = 0`; `1088:0aa8()`;
/// [`paint_overlay_6824`]`(node, 0)`. Returns the node.
pub fn overlay_add_5f6a(api: &mut dyn Seg10f0Api, state: &mut DgroupState, sprite_id: u16, pos: u32) -> Far {
    let node = api.alloc_060b(0x1d).unwrap_or(Far::NULL);
    if node == Far::NULL {
        return Far::NULL;
    }
    let head = state.overlay_head;
    let first = Far::from(far_u32(api, head));
    set_far_u32(api, node.disp(4), u32::from(head));
    set_far_u32(api, node, u32::from(first));
    set_far_u32(api, first.disp(4), u32::from(node));
    set_far_u32(api, head, u32::from(node));
    set_far_u32(api, node.disp(0x19), 0);
    state.overlay_count = state.overlay_count.wrapping_add(1);
    set_far_u16(api, node.disp(8), state.overlay_count);
    set_far_u16(api, node.disp(0xa), 0);
    let r = sprite_load_2a0f(api, state, sprite_id);
    set_far_u32(api, node.disp(0xc), u32::from(r));
    set_far_u32(api, node.disp(0x14), pos);
    set_far_u8(api, node.disp(0x18), state.cursor_flag);
    set_far_u32(api, node.disp(0x10), 0);
    api.audio_trigger_0aa8();
    paint_overlay_6824(api, state, node, 0);
    node
}

/// `FUN_10f0_63a6` — reset the overlay list (hh16_raw.c:34195-34235; asm
/// 31:0x63a6-0x66f0; UNLOCK 0x62b6): walk `head->4` while `!= head`:
/// save `next = node->4`; `node->0x10 != 0` → `1098:202b`;
/// `1120:0833(node)` frees the node; advance. Then `[0x88a6] = 0` and
/// the sentinel re-points at itself.
pub fn reset_overlays_63a6(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    if state.overlay_head != Far::NULL {
        let head = state.overlay_head;
        let mut p = Far::from(far_u32(api, head.disp(4)));
        while p != head {
            let next = Far::from(far_u32(api, p.disp(4)));
            if far_u32(api, p.disp(0x10)) != 0 {
                let handle = Far::from(far_u32(api, p.disp(0x10)));
                api.layer_inval_202b(handle);
            }
            api.image_free_0833(p);
            p = next;
        }
        state.overlay_count = 0;
        set_far_u32(api, head, u32::from(head));
        set_far_u32(api, head.disp(4), u32::from(head));
    }
}

/// `FUN_10f0_66f0` — paint the overlay list (hh16_raw.c:34236-34360; asm
/// 31:0x66f0-0x67e0; UNLOCK 0x6600). Args `(clip: dword, rect:
/// Option<dword>)`.
///
/// Walk `head->4` while `!= head`: `3e52(node->0xc/0xe pair, node->0x14,
/// &r)`; `rect != 0` → `1118:0de0(rect, &r)` — empty skips the node.
/// `node->0x10 != 0` → `1098:202b(node->0x10)`; `node->0x10/0x12 =
/// 1098:1fa3(&r, [0x6312])`; then `15fc` draws:
/// `(node->0xc/0xe far pair as rec, pos = node->0x14, scope = (0,0),
/// op = (i8)node->0x18 as dword, d = [0x6312] pair)` — the 0x16-byte
/// frame at asm 0x678a-0x67b8. `node = node->4`. Tail `1088:0a8a()`.
pub fn overlays_paint_66f0(api: &mut dyn Seg10f0Api, state: &mut DgroupState, _clip: u32, rect: Option<Far>) {
    let head = state.overlay_head;
    let mut p = Far::from(far_u32(api, head.disp(4)));
    while p != head {
        let rec_pair = (u32::from(far_u16(api, p.disp(0xe))) << 16)
            | u32::from(far_u16(api, p.disp(0xc)));
        let pos = far_u32(api, p.disp(0x14));
        let mut draw = true;
        let _r = api.blit_dest_3e52(Far::from(rec_pair), Far::from(pos));
        if let Some(rp) = rect {
            let (_, flag) = api.rect_intersect_0de0(rp, dgm(0));
            draw = flag != 0;
        }
        if draw {
            if far_u32(api, p.disp(0x10)) != 0 {
                let handle = Far::from(far_u32(api, p.disp(0x10)));
                api.layer_inval_202b(handle);
            }
            let hnd = api.layer_lookup_1fa3(dgm(0), state.view_far);
            set_far_u32(api, p.disp(0x10), u32::from(hnd));
            let op = far_u8(api, p.disp(0x18)) as i8 as u16;
            draw_sprite_rec_dims_15fc(
                api,
                state,
                Far::from(rec_pair),
                pos,
                0,
                0,
                op,
                u32::from(state.view_far),
            );
        }
        p = Far::from(far_u32(api, p.disp(4)));
    }
    api.overlay_sweep_0a8a();
}

/// `FUN_10f0_67e0` — paint overlays then request a repaint
/// (hh16_raw.c:34361-34386; asm 31:0x67e0-0x6824; UNLOCK 0x66f0):
/// `flag != 0` zeroes the clip pair; [`overlays_paint_66f0`] then
/// `1020:0c15(x, y)` with the (possibly zeroed) pair.
pub fn paint_overlays_67e0(api: &mut dyn Seg10f0Api, state: &mut DgroupState, clip: u32, rect: Option<Far>, x: u16, y: u16, flag: u8) {
    let (cx, cy) = if flag != 0 { (0, 0) } else { (x, y) };
    overlays_paint_66f0(api, state, clip, rect);
    api.paint_0c15(u32::from(cx) | (u32::from(cy) << 16));
}

/// `FUN_10f0_6824` — paint one overlay node (hh16_raw.c:34387-34408; asm
/// 31:0x6824-0x68c7; UNLOCK 0x6734): `local = node->0x14`;
/// `3e52(node->0xc/0xe pair, node->0x14 local, &dest)`; then
/// [`paint_overlays_67e0`] with the record's +0x18 byte as the flag and
/// the `(0,0)` clip.
pub fn paint_overlay_6824(api: &mut dyn Seg10f0Api, state: &mut DgroupState, node: Far, _flag: u8) {
    let pos = far_u32(api, node.disp(0x14));
    let rec_pair = (u32::from(far_u16(api, node.disp(0xe))) << 16)
        | u32::from(far_u16(api, node.disp(0xc)));
    api.blit_dest_3e52(Far::from(rec_pair), Far::from(pos));
    let flag = far_u8(api, node.disp(0x18));
    paint_overlays_67e0(api, state, 0, None, 0, 0, flag);
}

/// `FUN_10f0_68c7` — reset overlays + the module flag
/// (hh16_raw.c:34409-34425; asm 31:0x68c7-0x68e6; UNLOCK 0x67d7):
/// [`reset_overlays_63a6`] then `[0x2b66] = 0`.
pub fn reset_overlays_68c7(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    reset_overlays_63a6(api, state);
    state.byte_2b66 = 0;
}

/// `FUN_10f0_68e6` — the redraw frame (hh16_raw.c:34426-34489; asm
/// 31:0x68e6-0x6b82; UNLOCK 0x67f6): `1090:0000([0x6312])`,
/// `1098:0e39([0x62d2])` probe, `1098:1a01(probe)` → `word_2b60`,
/// `1090:003a(batch)`, `1020:0c15(0)`.
pub fn redraw_frame_68e6(api: &mut dyn Seg10f0Api, state: &mut DgroupState) {
    let batch = api.batch_begin_0000(state.view_far);
    let probe = api.probe_0e39(state.rects_far);
    let _ = probe;
    state.word_2b60 = api.layer_recount_1a01(dgm(0)); // ss:bp-0x10 probe local
    api.batch_end_003a(batch);
    api.paint_0c15(0);
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Recording host: `BTreeMap` far memory + a call log of
    /// `name(arg summaries)`. Allocation addresses count up from
    /// 0x3000:0x10.
    struct Host {
        mem: std::collections::BTreeMap<(u16, u16), u8>,
        log: Vec<String>,
        next_alloc: u32,
        tick: u32,
        script: u32,
        eh_active: bool,
        tell: u32,
    }

    impl Host {
        fn new() -> Host {
            Host {
                mem: std::collections::BTreeMap::new(),
                log: Vec::new(),
                next_alloc: 0x10,
                tick: 0x1000,
                script: 0x77,
                eh_active: false,
                tell: 0,
            }
        }
        fn rd(&self, p: Far, n: u16) -> Vec<u8> {
            (0..n)
                .map(|i| *self.mem.get(&(p.seg, p.off.wrapping_add(i))).unwrap_or(&0))
                .collect()
        }
        fn wr(&mut self, p: Far, b: &[u8]) {
            for (i, v) in b.iter().enumerate() {
                self.mem.insert((p.seg, p.off.wrapping_add(i as u16)), *v);
            }
        }
        fn alloc(&mut self) -> Far {
            let f = Far { off: self.next_alloc as u16, seg: 0x3000 };
            self.next_alloc += 0x40;
            f
        }
        /// Place a record: id word, type byte, and arbitrary field writes.
        fn rec(&mut self, base: Far, f: &[(u16, &[u8])]) {
            for (off, bytes) in f {
                self.wr(base.disp(*off), bytes);
            }
        }
        fn u32at(&self, p: Far) -> u32 {
            let b = self.rd(p, 4);
            u32::from_le_bytes([b[0], b[1], b[2], b[3]])
        }
    }

    impl Seg10f0Api for Host {
        fn far_read(&mut self, src: Far, len: u16) -> Vec<u8> {
            self.rd(src, len)
        }
        fn far_write(&mut self, dst: Far, data: &[u8]) {
            self.wr(dst, data);
        }
        fn alloc_060b(&mut self, size: u32) -> Option<Far> {
            self.log.push(format!("060b({:#x})", size));
            Some(self.alloc())
        }
        fn alloc_buf_03dd(&mut self, size: u32) -> Option<Far> {
            self.log.push(format!("03dd({:#x})", size));
            Some(self.alloc())
        }
        fn image_lock_0fd1(&mut self, buf: Far) {
            self.log.push(format!("0fd1({:x})", u32::from(buf)));
        }
        fn image_unlock_0fe6(&mut self, buf: Far) {
            self.log.push(format!("0fe6({:x})", u32::from(buf)));
        }
        fn image_seek_0e6c(&mut self, buf: Far, pos: u32) {
            self.log.push(format!("0e6c({:x},{:#x})", u32::from(buf), pos));
            self.tell = pos;
        }
        fn image_tell_0e33(&mut self, buf: Far) -> u32 {
            self.log.push(format!("0e33({:x})", u32::from(buf)));
            self.tell
        }
        fn image_close_0ddd(&mut self, buf: Far) {
            self.log.push(format!("0ddd({:x})", u32::from(buf)));
        }
        fn image_free_0833(&mut self, buf: Far) {
            self.log.push(format!("0833({:x})", u32::from(buf)));
        }
        fn image_copy_103c(&mut self, src: Far, dst: Far, size: u32) {
            self.log
                .push(format!("103c({:x},{:x},{:#x})", u32::from(src), u32::from(dst), size));
        }
        fn image_mode_1010(&mut self, buf: Far) -> u16 {
            self.log.push(format!("1010({:x})", u32::from(buf)));
            7
        }
        fn image_clip_1027(&mut self, buf: Far, mode: u8) {
            self.log.push(format!("1027({:x},{})", u32::from(buf), mode));
        }
        fn rect_intersect_0de0(&mut self, a: Far, b: Far) -> ([u16; 4], u8) {
            self.log
                .push(format!("0de0({:x},{:x})", u32::from(a), u32::from(b)));
            ([1, 2, 3, 4], 1)
        }
        fn blit_scaled_0c32(&mut self, base: Far, delta: Far) -> [u16; 4] {
            self.log
                .push(format!("0c32({:x},{:x})", u32::from(base), u32::from(delta)));
            [9, 9, 9, 9]
        }
        fn rect_offset_0cfe(&mut self, rect: [u16; 4], dx: i16, dy: i16) -> [u16; 4] {
            self.log.push(format!("0cfe({:?},{},{})", rect, dx, dy));
            [
                rect[0].wrapping_add(dx as u16),
                rect[1].wrapping_add(dy as u16),
                rect[2].wrapping_add(dx as u16),
                rect[3].wrapping_add(dy as u16),
            ]
        }
        fn batch_begin_0000(&mut self, a: Far) -> Far {
            self.log.push(format!("1090_0000({:x})", u32::from(a)));
            self.alloc()
        }
        fn batch_end_003a(&mut self, out: Far) {
            self.log.push(format!("1090_003a({:x})", u32::from(out)));
        }
        fn probe_0e39(&mut self, rects: Far) -> [u16; 4] {
            self.log.push(format!("0e39({:x})", u32::from(rects)));
            [0x10, 0x20, 0x30, 0x50]
        }
        fn layer_bind_1bb9(&mut self, slot: Far, src: Far) {
            self.log.push(format!("1bb9({:x},{:x})", u32::from(slot), u32::from(src)));
        }
        fn layer_flag_1c62(&mut self, slot: Far, flag: u16) {
            self.log.push(format!("1c62({:x},{})", u32::from(slot), flag));
        }
        fn layer_paint_2358(
            &mut self,
            a: Far,
            img: Far,
            w: u16,
            flag: u16,
            y: u16,
            x: u16,
            c: u32,
            d: Far,
        ) {
            self.log.push(format!(
                "2358({:x},{:x},{},{},{},{},{:#x},{:x})",
                u32::from(a),
                u32::from(img),
                w,
                flag,
                y,
                x,
                c,
                u32::from(d)
            ));
        }
        fn layer_damage_170a(&mut self, rect: [u16; 4]) -> Far {
            self.log.push(format!("170a({:?})", rect));
            self.alloc()
        }
        fn layer_flush_1744(&mut self, out: Far) {
            self.log.push(format!("1744({:x})", u32::from(out)));
        }
        fn layer_inval_202b(&mut self, handle: Far) {
            self.log.push(format!("202b({:x})", u32::from(handle)));
        }
        fn layer_lookup_1fa3(&mut self, rect: Far, view: Far) -> Far {
            self.log.push(format!("1fa3({:x},{:x})", u32::from(rect), u32::from(view)));
            Far { off: 0x99, seg: 0x31 }
        }
        fn layer_recount_1a01(&mut self, probe: Far) -> u16 {
            self.log.push(format!("1a01({:x})", u32::from(probe)));
            5
        }
        fn cursor_alloc_0000(&mut self) -> Option<Far> {
            self.log.push("1128_0000()".into());
            let c = self.alloc();
            self.wr(c, &1u32.to_le_bytes()); // the ctor's non-null handle word
            Some(c)
        }
        fn cursor_show_0060(&mut self, c: Far) {
            self.log.push(format!("0060({:x})", u32::from(c)));
        }
        fn cursor_bind_0393(&mut self, a: Far, b: Far) {
            self.log.push(format!("0393({:x},{:x})", u32::from(a), u32::from(b)));
        }
        fn cursor_rect_0432(&mut self, c: Far, rect: Far) {
            self.log.push(format!("0432({:x},{:x})", u32::from(c), u32::from(rect)));
        }
        fn cursor_move_0470(&mut self, c: Far, x: u16, y: u16) {
            self.log.push(format!("0470({:x},{},{})", u32::from(c), x, y));
        }
        fn fatal_19ba(&mut self, msg: Far, tag: Far, flag: u16) {
            self.log.push(format!("19ba({:x},{:x},{})", msg.off, tag.off, flag));
        }
        fn warn_1ac5(&mut self, msg: Far) {
            self.log.push(format!("1ac5({:x})", msg.off));
        }
        fn far_copy_480f(&mut self, dst: Far, src: Far, count: u16) {
            self.log
                .push(format!("480f({:x},{:x},{})", u32::from(dst), u32::from(src), count));
        }
        fn stack_args_4831(&mut self, frame_off: u16, count: u16) {
            self.log.push(format!("4831({:#x},{})", frame_off, count));
        }
        fn mem_free_40be(&mut self, ptr: Far) {
            self.log.push(format!("40be({:x})", u32::from(ptr)));
        }
        fn shl_3a24(&mut self, lo: u16, hi: u16, count: u8) -> u32 {
            ((u32::from(hi) << 16) | u32::from(lo)) << count
        }
        fn mem_alloc_415e(&mut self, size: u16) -> Option<Far> {
            self.log.push(format!("415e({:#x})", size));
            Some(self.alloc())
        }
        fn eh_push_4a6b(&mut self, frame: Far) {
            self.eh_active = true;
            self.log.push(format!("4a6b({:x})", u32::from(frame)));
        }
        fn eh_test_00d0(&mut self, frame: Far) -> u8 {
            self.log.push(format!("00d0({:x})", u32::from(frame)));
            0
        }
        fn eh_pop_0105(&mut self, frame: Far) {
            self.eh_active = false;
            self.log.push(format!("0105({:x})", u32::from(frame)));
        }
        fn eh_end_0131(&mut self, frame: Far) {
            self.log.push(format!("0131({:x})", u32::from(frame)));
        }
        fn stream_begin_022a(&mut self, img: Far) {
            self.log.push(format!("022a({:x})", u32::from(img)));
        }
        fn res_load_03ab(&mut self, id: u16) -> Far {
            self.log.push(format!("03ab({})", id));
            Far { off: id, seg: 0x51 }
        }
        fn res_release_1450(&mut self, img: Far) {
            self.log.push(format!("1450({:x})", u32::from(img)));
        }
        fn res_busy_1473(&mut self, flag: u16) {
            self.log.push(format!("1473({})", flag));
        }
        fn res_hotspots_18a2(&mut self, res: Far) -> u16 {
            self.log.push(format!("18a2({:x})", u32::from(res)));
            0x22
        }
        fn image_region_103d(&mut self, rgn: Far, rect: [u16; 4], id: u16) -> Far {
            self.log
                .push(format!("103d({:x},{:?},{})", u32::from(rgn), rect, id));
            Far { off: 0x77, seg: 0x40 }
        }
        fn region_build_103e(&mut self, rec: RegionRec) {
            self.log.push(format!(
                "103e(base {:x}, start {:x}, data {:x}, end {:x}, kind {}, w {}, id {})",
                u32::from(rec.base),
                u32::from(rec.start),
                u32::from(rec.data),
                u32::from(rec.end),
                rec.kind,
                rec.w,
                rec.id
            ));
        }
        fn hot_count_15f9(&mut self, arg: u32) -> u16 {
            self.log.push(format!("15f9({:x})", arg));
            1
        }
        fn hot_at_15a1(&mut self, arg: u32, i: u16) -> Far {
            self.log.push(format!("15a1({:x},{})", arg, i));
            Far { off: 0x80, seg: 0x52 }
        }
        fn hot_iter_11f7(&mut self, mode: u16, res: Far, id: u16) -> Far {
            self.log.push(format!("11f7({}, {:x}, {})", mode, u32::from(res), id));
            if res == Far::NULL {
                Far { off: 0x90, seg: 0x52 }
            } else {
                Far::NULL
            }
        }
        fn tick_18e5(&mut self) -> u32 {
            self.tick += 1;
            self.tick
        }
        fn script_0000(&mut self) -> Far {
            Far { off: self.script as u16, seg: (self.script >> 16) as u16 }
        }
        fn paint_0c15(&mut self, flag: u32) {
            self.log.push(format!("0c15({:#x})", flag));
        }
        fn audio_lock_0cc1(&mut self) {
            self.log.push("0cc1()".into());
        }
        fn rgn_init_0000(&mut self, a: u16, b: u16) {
            self.log.push(format!("1138_0000({:#x},{:#x})", a, b));
        }
        fn rgn_release_030b(&mut self, h: Far, flag: u16) -> u16 {
            self.log.push(format!("030b({:x},{})", u32::from(h), flag));
            3
        }
        fn stream_dtor_vcall(&mut self, h: Far, mode: u16) {
            self.log.push(format!("vtor({:x},{})", u32::from(h), mode));
        }
        fn gport_draw_06b7(&mut self, id: u16, h: u32, a: u32, b: u32, c: u32, d: u32, e: u32) {
            self.log
                .push(format!("06b7({}, {:x}, {:x}, {:x}, {:x}, {:x}, {:x})", id, h, a, b, c, d, e));
        }
        fn gport_save_486b(&mut self, h: Far, rect: [i32; 4]) {
            self.log.push(format!("486b({:x},{:?})", u32::from(h), rect));
        }
        fn gport_restore_49b5(&mut self, h: Far, b: Far, rect: [u16; 4], a: Far) {
            self.log.push(format!(
                "49b5({:x},{:x},{:?},{:x})",
                u32::from(h),
                u32::from(b),
                rect,
                u32::from(a)
            ));
        }
        fn audio_trigger_0aa8(&mut self) {
            self.log.push("0aa8()".into());
        }
        fn overlay_sweep_0a8a(&mut self) {
            self.log.push("0a8a()".into());
        }
        fn blit_dest_3e52(&mut self, rec: Far, pos: Far) -> [u16; 4] {
            self.log.push(format!("3e52({:x},{:x})", u32::from(rec), u32::from(pos)));
            [7, 8, 9, 10]
        }
        fn load_header_1ca9(&mut self, rec: Far) {
            self.log.push(format!("1ca9({:x})", u32::from(rec)));
            // the landed parser fills rec->0x40 with the loaded image
            self.wr(rec.disp(0x40), &0x0055_3100u32.to_le_bytes());
        }
    }

    const S: u16 = 0x3000; // test record segment

    fn far(off: u16) -> Far {
        Far { off, seg: S }
    }

    /// LE bytes of a far pair (the memory image of `push seg; push off`).
    fn fle(f: Far) -> [u8; 4] {
        u32::from(f).to_le_bytes()
    }

    #[test]
    fn init_0000_allocs_slot_table_seeds_sentinels_and_latches() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.rects_far = far(0x900);
        init_0000(&mut h, &mut st);
        assert_eq!(h.log[0], "060b(0x1e45c)");
        assert_eq!(st.sprite_slots.seg, 0x3000);
        assert_eq!(
            (st.cache_newest, st.cache_oldest),
            (
                Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG },
                Far { off: DG_CACHE_SENTINEL, seg: DGROUP_SEG }
            )
        );
        // probe [0x10,0x20,0x30,0x50]: ((0x50-0x20)*8+0x1f)/0x20*4 * (0x30-0x10)
        //   = (0x181/0x20)*4 * 0x20 = 0xc*4*0x20 = 0x600
        assert_eq!(h.log[1], "0e39(30000900)");
        assert_eq!(st.image_buf_time, 0x600);
        // seek: no buffer → 03dd(0x600), next = t
        assert_eq!(h.log[2], "03dd(0x600)");
        assert!(st.image_buf != Far::NULL);
        assert_eq!(st.image_buf_next, 0x600);
    }

    #[test]
    fn cache_link_0b3c_splices_without_touching_the_head() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.cache_newest = dgm(DG_CACHE_SENTINEL);
        let rec = far(0x100);
        cache_link_0b3c(&mut h, &mut st, rec);
        // old (= sentinel)->0x48 = rec; sentinel->0x44 = rec
        assert_eq!(h.u32at(dgm(DG_CACHE_SENTINEL).disp(0x48)), u32::from(rec));
        assert_eq!(h.u32at(dgm(DG_CACHE_SENTINEL).disp(0x44)), u32::from(rec));
        // rec->0x44 = old; rec->0x48 = ds:0x884e
        assert_eq!(h.u32at(rec.disp(0x44)), u32::from(dgm(DG_CACHE_SENTINEL)));
        assert_eq!(h.u32at(rec.disp(0x48)), u32::from(dgm(DG_CACHE_SENTINEL)));
        // THE CORRECTION: [0x8892] itself is NOT rewritten
        assert_eq!(st.cache_newest, dgm(DG_CACHE_SENTINEL));
        assert!(h.log.is_empty());
    }

    #[test]
    fn unlink_05ae_splices_and_fatals_exactly() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        // three records a <-> b <-> c; unlink b (neither end)
        let a = far(0x10);
        let b = far(0x40);
        let c = far(0x70);
        h.rec(a, &[(0x48, &fle(b)), (0x0c, &4u32.to_le_bytes()), (0x10, &2u32.to_le_bytes())]);
        h.rec(
            b,
            &[
                (0x44, &fle(a)),
                (0x48, &fle(c)),
                (0x4c, &0x30u32.to_le_bytes()),
            ],
        );
        h.rec(c, &[(0x44, &fle(b))]);
        // size(b) = ((2*8+0x1f)/0x20*4)*4 + 0x30 = 0x10 + 0x30 = 0x40
        st.image_buf_size = 0x999; // != b->0x4c → no oldest fatal
        st.image_buf_start = 0x888; // != size(b) → no newest fatal
        unlink_05ae(&mut h, &mut st, b);
        // splice: a->0x48 = c; c->0x44 = a; b links zeroed; b->0x4c = -1
        assert_eq!(h.u32at(a.disp(0x48)), u32::from(c));
        assert_eq!(h.u32at(c.disp(0x44)), u32::from(a));
        assert_eq!(h.u32at(b.disp(0x44)), 0);
        assert_eq!(h.u32at(b.disp(0x48)), 0);
        assert_eq!(h.u32at(b.disp(0x4c)), 0xffff_ffff);
        assert!(h.log.is_empty());
        // now a size mismatch fatal: relink b (a <-> b <-> c) and give it
        // b->0x4c == size while b is not the oldest
        h.rec(
            b,
            &[
                (0x44, &fle(a)),
                (0x48, &fle(c)),
                (0x4c, &0x30u32.to_le_bytes()),
            ],
        );
        st.image_buf_size = 0x30;
        unlink_05ae(&mut h, &mut st, b);
        assert_eq!(h.log, vec!["19ba(2c52,2c74,0)".to_string()]);
        // window update for the newest end (b == [0x8892]): asm 0x0686-0x06b4
        // fires the 2c52 fatal iff (b->0x4c == [0x2b48]) != (b == [0x8896])
        // — b is at neither end, so b->0x4c must DIFFER from image_buf_size
        // to stay quiet; the 2c84 fatal (asm 0x06b7-0x0711) fires with the
        // [0x8892]-membership flag because stride(b)+b->0x4c != [0x2b4c].
        h.rec(
            b,
            &[
                (0x44, &fle(a)),
                (0x48, &fle(c)),
                (0x4c, &0x30u32.to_le_bytes()),
                (0x0c, &4u32.to_le_bytes()),
                (0x10, &2u32.to_le_bytes()),
            ],
        );
        let mut st2 = DgroupState::default();
        st2.cache_newest = b;
        st2.image_buf_size = 0x50; // != b->0x4c (0x30) → 2c52 fatal quiet
        st2.image_buf_start = 0x30; // != stride(b)+0x4c (0x40) → 2c84 fatal, flag 1
        h.log.clear();
        unlink_05ae(&mut h, &mut st2, b);
        assert_eq!(st2.image_buf_start, 0x10); // stride(a)+a->0x4c = 0x10+0
        assert_eq!(h.log, vec!["19ba(2c84,2ca6,1)".to_string()]);
    }

    #[test]
    fn sentinel_tests_07c8_080c_are_inert_after_init() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.cache_oldest = dgm(DG_CACHE_SENTINEL);
        st.cache_newest = dgm(DG_CACHE_SENTINEL);
        assert_eq!(free_oldest_07c8(&mut h, &mut st), 0);
        assert_eq!(free_newest_080c(&mut h, &mut st), 0);
        assert!(h.log.is_empty());
    }

    #[test]
    fn seek_08c3_allocs_once_and_threads_locks() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let t = seek_08c3(&mut h, &mut st, 0x200);
        assert_eq!(t, 0x200);
        assert_eq!(st.image_buf_next, 0x200);
        let buf = st.image_buf;
        h.log.clear();
        // locked seek: unlock → seek → relock (locks=1) → tell
        st.image_buf_locks = 1;
        let t2 = seek_08c3(&mut h, &mut st, 0x400);
        assert_eq!(
            h.log,
            vec![
                format!("0fe6({:x})", u32::from(buf)),
                format!("0e6c({:x},0x400)", u32::from(buf)),
                format!("0fd1({:x})", u32::from(buf)),
                format!("0e33({:x})", u32::from(buf)),
            ]
        );
        // the tell() result replaces t (asm 0x095c mov [bp+6], eax) and
        // lands in [0x2b3c] (asm 0x0978); the fixture's tell returns the
        // seek target 0x400.
        assert_eq!(t2, 0x400);
        assert_eq!(st.image_buf_next, 0x400);
    }

    #[test]
    fn window_alloc_0a51_carves_and_resets() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.image_buf = far(0x800);
        st.image_buf_next = 0x1000;
        st.image_buf_size = 0x1000;
        let off = window_alloc_0a51(&mut h, &mut st, 0x40);
        assert_eq!(off, 0);
        assert_eq!(st.image_buf_start, 0x40);
        // oversize fails
        assert_eq!(window_alloc_0a51(&mut h, &mut st, 0x100001), 0xffff_ffff);
        // second carve inside the window: no reset needed
        let off2 = window_alloc_0a51(&mut h, &mut st, 0x800);
        assert_eq!(off2, 0x40);
        assert_eq!(st.image_buf_start, 0x840);
        assert_eq!(st.free_pending, 0);
        // past the window: the outer loop (asm 0xa63) seeks first because
        // next (0x10) < n — the seek folds the fixture's tell (0x800) into
        // [0x2b3c] — then the reset path (start=0, pending=1) carves at 0
        // and the new start (0x800) equals next: no 2cb6 fatal (asm 0x0b16).
        st.image_buf_next = 0x10;
        let off3 = window_alloc_0a51(&mut h, &mut st, 0x800);
        assert_eq!(off3, 0);
        assert_eq!(st.image_buf_start, 0x800);
        assert_eq!(st.free_pending, 1);
        assert_eq!(st.image_buf_next, 0x800);
        assert!(h
            .log
            .iter()
            .any(|s| s == &format!("0e6c({:x},0x800)", u32::from(far(0x800)))));
    }

    #[test]
    fn lock_unlock_counts_and_reseeks_at_zero() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.image_buf = far(0x800);
        st.image_buf_time = 0x500;
        lock_buf_0b95(&mut h, &mut st);
        assert_eq!(st.image_buf_locks, 1);
        assert_eq!(h.log, vec![format!("0fd1({:x})", 0x3000_0800)]);
        lock_buf_0b95(&mut h, &mut st); // second lock: no relock
        h.log.clear();
        unlock_buf_0bcf(&mut h, &mut st); // 2→1: no unlock yet
        assert!(h.log.is_empty());
        unlock_buf_0bcf(&mut h, &mut st); // 1→0: unlock + reseek(0x500)
        assert_eq!(st.image_buf_locks, 0);
        // unlock at 1→0, then reseek → 08c3 unlocks again before seeking
        assert_eq!(
            h.log,
            vec![
                format!("0fe6({:x})", 0x3000_0800),
                format!("0fe6({:x})", 0x3000_0800),
                format!("0e6c({:x},0x500)", 0x3000_0800),
                format!("0e33({:x})", 0x3000_0800),
            ]
        );
    }

    #[test]
    fn image_region_0d55_gates_and_caches() {
        let mut h = Host::new();
        let rec = far(0x200);
        // id > 0x752f (signed) goes straight through
        h.rec(rec, &[(0, &0x7600u16.to_le_bytes()), (0xc, &4u32.to_le_bytes()), (0x10, &2u32.to_le_bytes())]);
        image_region_0d55(&mut h, rec, far(0x900));
        assert_eq!(h.log[0], "103d(30000900,[0, 0, 4, 2],30208)");
        assert_eq!(h.u32at(rec.disp(8)), u32::from(Far { off: 0x77, seg: 0x40 }));
        // cached → no calls
        h.log.clear();
        image_region_0d55(&mut h, rec, far(0x900));
        assert!(h.log.is_empty());
        // id <= 0x752f fatals with the id flag
        let rec2 = far(0x240);
        h.rec(rec2, &[(0, &5u16.to_le_bytes()), (0xc, &4u32.to_le_bytes()), (0x10, &2u32.to_le_bytes())]);
        image_region_0d55(&mut h, rec2, far(0x900));
        assert_eq!(h.log[0], "19ba(2ce5,2d17,5)");
    }

    #[test]
    fn load_region_0dda_builds_the_region_record() {
        let mut h = Host::new();
        let rec = far(0x100);
        let img = far(0x300);
        let hdr = far(0x400);
        h.rec(rec, &[(0, &0x7600u16.to_le_bytes()), (0x50, &9u16.to_le_bytes())]);
        h.wr(img, &fle(hdr)); // *img = hdr
        h.wr(hdr.disp(0xa), &[0]); // hdr->0xa == 0 → base = img+0xc, pos = tell-0xc
        h.wr(hdr.disp(4), &11u16.to_le_bytes());
        h.wr(hdr.disp(0xb), &[3]);
        h.tell = 0x40; // the fixture scripts 0e33's answer (pos = 0x40-0xc)
        load_region_0dda(&mut h, rec, img, 0x30, far(0x500));
        // base = (S, 0x30c); pos = tell(0x40) - 0xc = 0x34 → start = 0x340;
        // end = data fold+ size.lo(0x30) = 0x530
        assert_eq!(h.log[0], format!("0e33({:x})", u32::from(far(0x300))));
        assert_eq!(
            h.log[1],
            format!(
                "103e(base {:x}, start {:x}, data {:x}, end {:x}, kind 3, w 11, id 9)",
                u32::from(far(0x30c)),
                u32::from(far(0x340)),
                u32::from(far(0x500)),
                u32::from(far(0x530))
            )
        );
        assert_eq!(h.log[2], "103d(30000500,[0, 0, 0, 0],30208)"); // id = rec->0
    }

    #[test]
    fn get_sprite_0f44_load_path_links_and_copies() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let rec = far(0x100);
        // no image, not cached, source present
        h.rec(
            rec,
            &[
                (0x0c, &8u32.to_le_bytes()),   // width dwords
                (0x40, &fle(far(0x600))), // source
                (0x50, &2u16.to_le_bytes()),   // height word
            ],
        );
        st.image_buf = far(0x800);
        st.image_buf_next = 0x1000;
        st.image_buf_size = 0x1000;
        let (ptr, buf) = get_sprite_0f44(&mut h, &mut st, rec, true, true);
        // size = (i16)2 * 8 = 16
        assert_eq!(h.log[0], "03dd(0x10)");
        assert!(buf != Far::NULL);
        assert_eq!(h.log[1], format!("0fd1({:x})", u32::from(buf)));
        // window alloc succeeded → rec->0x4c = 0
        assert_eq!(h.u32at(rec.disp(0x4c)), 0);
        // cache linked; the pre-copy pointer was buf fold+ 0 (asm 0x1089)
        // but the copy consumed it → NULL returned (asm 0x10eb)
        assert_eq!(ptr, Far::NULL);
        // region load ran through 0ed7 (1038:022a on rec->0x40); the
        // fixture logs the far as its packed u32
        assert!(h.log.iter().any(|s| s == "022a(30000600)"));
        // copy into the out buffer + unlock; ptr cleared
        assert_eq!(
            h.log.last().unwrap(),
            &format!("0fe6({:x})", u32::from(buf))
        );
        // (the copy ran before the unlock)
        assert!(h
            .log
            .iter()
            .any(|s| s.starts_with(&format!("103c(30000800,{:x},0x10)", u32::from(buf)))));
    }

    #[test]
    fn op_apply_12aa_damage_and_branches() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let a = far(0x10);
        let b = far(0x20);
        let rec = far(0x100);
        h.rec(rec, &[(2, &[1u8])]); // sprite type → dirty = false
        h.wr(b, &1u16.to_le_bytes()); // rec->0x1a deref via b? no — b is the rect far
        op_apply_12aa(&mut h, &mut st, a, rec, b, 0, 0, Far::NULL);
        // op != 3; rec->0x1a == 0 && d == NULL → 480f copy + rect from b;
        // dirty false → no damage; kind 1 → copy + 11df (which loads)
        assert!(h.log.iter().any(|s| s == "480f(11500000,30000020,8)"));
        assert!(h.log.iter().any(|s| s.starts_with("1090_0000(")) == false);
        // op 3 returns with zero calls
        h.log.clear();
        op_apply_12aa(&mut h, &mut st, a, rec, b, 3, 0, Far::NULL);
        assert!(h.log.is_empty());
    }

    #[test]
    fn draw_sprite_14fb_full_frame() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        // NULL record → warning only
        draw_sprite_14fb(&mut h, &mut st, Far::NULL, 0, 0, 0, 0, 0, 0);
        assert_eq!(h.log, vec!["1ac5(2d65)".to_string()]);
        // real record: dims match → 3e52; then 12aa with scope pair
        let rec = far(0x100);
        h.rec(
            rec,
            &[
                (2, &[1u8]),
                (0x0c, &8u32.to_le_bytes()),
                (0x10, &2u32.to_le_bytes()),
            ],
        );
        h.log.clear();
        let dims = (u32::from(2u16) << 16) | u32::from(8u16); // {8, 2}
        draw_sprite_14fb(&mut h, &mut st, rec, 0x0011_0022, dims, 0x0033_0044, 0, 0, 0);
        assert_eq!(h.log[0], format!("4a6b(11500000)"));
        assert_eq!(h.log[1], format!("00d0(11500000)"));
        assert!(h.log.iter().any(|s| s.starts_with("03dd("))); // the load
        // asm 0x15a3 pushes the CALLER's pos dword as 3e52's second arg
        assert!(h.log.iter().any(|s| s.starts_with("3e52(30000100,110022")));
        // the 0105 EH pop (asm 0x15ce) precedes the 2d55 proxy dispose
        // (asm 0x15e2), whose clip lands last here
        assert!(h.log.iter().any(|s| s == "0105(11500000)"));
        assert_eq!(h.log.last().unwrap(), "1027(553100,7)");
        // mismatch → 0c32 with delta = pos+w, pos.h+h
        h.log.clear();
        draw_sprite_14fb(&mut h, &mut st, rec, 0x0011_0022, 0, 0, 0, 0, 0);
        // pos 0x00110022 renders as {:x} = 110022 (delta = pos + dims = pos)
        assert!(h.log.iter().any(|s| s == "0c32(110022,110022)"));
    }

    #[test]
    fn dispose_dispatch_182d_modes() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let rec = far(0x100);
        // 0x53 = (4<<5) | 8 | 0x10 → override byte 0x2b54 = 2 → 35b3 path
        h.rec(
            rec,
            &[
                (3, &[0u8]),
                (0x52, &[0u8]),
                (0x53, &[0x8cu8]),
                (8, &fle(far(0x77))),
            ],
        );
        st.cache_mode = 2;
        dispose_dispatch_182d(&mut h, &mut st, rec);
        assert_eq!(h.log, vec![format!("0060({:x})", u32::from(far(0x77)))]);
        assert_eq!(h.u32at(rec.disp(8)), 0);
        // mode 3 with the guard byte set → no dispose
        let mut st2 = DgroupState::default();
        st2.cache_mode = 3;
        h.rec(rec, &[(3, &[0u8]), (0x52, &[1u8]), (0x53, &[0x8cu8])]);
        h.log.clear();
        dispose_dispatch_182d(&mut h, &mut st2, rec);
        assert!(h.log.is_empty());
    }

    #[test]
    fn load_image_1c55_and_load_gate_202a() {
        let mut h = Host::new();
        assert_eq!(load_image_1c55(&mut h, 5), Far { off: 5, seg: 0x51 });
        assert_eq!(h.log, vec!["03ab(5)".to_string()]);
        load_image_1c55(&mut h, 30001);
        assert_eq!(h.log.last().unwrap(), "19ba(2d7c,2dba,30001)");

        // gate: already loaded (0x40 set) → 1, no calls
        let mut st = DgroupState::default();
        let rec = far(0x100);
        h.rec(rec, &[(2, &[1u8]), (0x40, &fle(far(0x600)))]);
        h.log.clear();
        assert_eq!(load_gate_202a(&mut h, &mut st, rec), 1);
        assert!(h.log.is_empty());
        // empty record: 0x52 dance + EH + 1ca9 + tick stamp + 0x40 check
        let rec2 = far(0x120);
        h.rec(rec2, &[(2, &[1u8]), (0x52, &[7u8])]);
        h.log.clear();
        assert_eq!(load_gate_202a(&mut h, &mut st, rec2), 1);
        assert_eq!(h.log[0], format!("4a6b(11500000)"));
        assert_eq!(h.log[1], format!("00d0(11500000)"));
        assert_eq!(h.log[2], format!("1ca9({:x})", u32::from(rec2)));
        assert_eq!(h.u32at(rec2.disp(0x28)), 0x1001); // tick stamped
        assert_eq!(h.u32at(rec2.disp(0x40)), 0x0055_3100); // 1ca9 test impl filled
        assert_eq!(far_u8(&mut h, rec2.disp(0x52)), 7); // restored
        assert_eq!(h.log.last().unwrap(), "0131(11500000)");
    }

    #[test]
    fn wave_bind_2133_and_redispose_2232() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let snd = far(0x100);
        h.rec(
            snd,
            &[
                (2, &[1u8]),
                (3, &[9u8]),
                // snd->8 non-null (asm 0x2169 jne 0x2213) short-circuits the
                // bind before the EH frame — no host traffic at all.
                (8, &fle(far(0x77))),
            ],
        );
        let mut binding = WaveBinding::default();
        let movi = wave_bind_2133(&mut h, &mut st, &mut binding, snd);
        assert_eq!(binding, WaveBinding { snd, mode: 9 });
        assert_eq!(far_u8(&mut h, snd.disp(3)), 1);
        assert!(h.log.is_empty());
        assert_eq!(movi, far(0x77)); // snd->8 (asm 0x2216)
        // dispose restores the saved mode (mode 9 != 2 → the store at
        // asm 0x226a) before 18f4
        redispose_2232(&mut h, &mut st, &binding);
        assert_eq!(far_u8(&mut h, snd.disp(3)), 9);
    }

    #[test]
    fn paint_slot_lookup_2282_type2_and_wave_paths() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        // type 2 record → cursor branch
        let rec = far(0x100);
        h.rec(rec, &[(2, &[2u8]), (0x14, &3u16.to_le_bytes()), (0x16, &4u16.to_le_bytes())]);
        let cur = paint_slot_lookup_2282(&mut h, &mut st, rec, 0x00aa_00bb);
        assert!(cur != Far::NULL);
        assert!(h.log.iter().any(|s| s == "3e52(30000100,aa00bb)"));
        assert_eq!(
            h.log.iter().filter(|s| s.starts_with("0432(")).count(),
            1
        );
        // wave path: snd->8 null → no cursor; binding disposed
        h.log.clear();
        let rec3 = far(0x140);
        h.rec(rec3, &[(2, &[1u8]), (3, &[9u8]), (8, &0u32.to_le_bytes())]);
        let cur2 = paint_slot_lookup_2282(&mut h, &mut st, rec3, 0);
        assert_eq!(cur2, Far::NULL);
        assert_eq!(far_u8(&mut h, rec3.disp(3)), 9); // 2232 restored via binding
    }

    #[test]
    fn stamp_bounds_237b_min_max() {
        let mut h = Host::new();
        let rec = far(0x100);
        let script = 0x77u32;
        h.rec(
            rec,
            &[
                (0x0c, &100u32.to_le_bytes()),
                (0x10, &200u32.to_le_bytes()),
                (0x2c, &script.to_le_bytes()),
                (0x30, &50u32.to_le_bytes()),
                (0x34, &40u32.to_le_bytes()),
                (0x38, &60u32.to_le_bytes()),
                (0x3c, &70u32.to_le_bytes()),
            ],
        );
        let r = far(0x200);
        h.rec(
            r,
            &[
                (0, &10u32.to_le_bytes()),
                (4, &20u32.to_le_bytes()),
                (8, &300u32.to_le_bytes()),
                (0xc, &90u32.to_le_bytes()),
            ],
        );
        stamp_bounds_237b(&mut h, rec, Some(r));
        assert_eq!(h.u32at(rec.disp(0x30)), 10); // left min
        assert_eq!(h.u32at(rec.disp(0x34)), 20); // top min
        assert_eq!(h.u32at(rec.disp(0x38)), 300); // bottom max
        assert_eq!(h.u32at(rec.disp(0x3c)), 90); // right max
        assert_eq!(h.u32at(rec.disp(0x2c)), script); // script latched
        assert!(h.log.is_empty());
    }

    #[test]
    fn sprite_init_25b7_flag_dance_exact() {
        let mut h = Host::new();
        let rec = far(0x100);
        h.rec(rec, &[(0x53, &[0xffu8]), (0x52, &[9u8]), (2, &[0u8])]);
        sprite_init_25b7(&mut h, rec);
        assert_eq!(far_u8(&mut h, rec.disp(0x53)), 0x9c); // ff:|4,&fe,&fd,|8,|10,&1f,|80
        assert_eq!(far_u8(&mut h, rec.disp(0x52)), 0);
        assert_eq!(far_u8(&mut h, rec.disp(2)), 1);
        assert_eq!(h.u32at(rec.disp(0x4c)), 0xffff_ffff);
        assert_eq!(far_u8(&mut h, rec.disp(3)), 0); // 24fd cleared
        assert_eq!(h.log[0], "0cc1()");
    }

    #[test]
    fn make_sprite_27cb_kinds_and_warn() {
        let mut h = Host::new();
        let r1 = make_sprite_27cb(&mut h, 1);
        assert_eq!(h.log[0], "415e(0x54)");
        assert_eq!(far_u8(&mut h, r1.disp(2)), 1);
        let r2 = make_sprite_27cb(&mut h, 2);
        assert_eq!(h.log[2], "415e(0x44)");
        assert_eq!(far_u8(&mut h, r2.disp(2)), 2);
        let r3 = make_sprite_27cb(&mut h, 3);
        assert_eq!(h.log[4], "415e(0x46)");
        assert_eq!(far_u8(&mut h, r3.disp(2)), 3);
        h.log.clear();
        assert_eq!(make_sprite_27cb(&mut h, 9), Far::NULL);
        assert_eq!(h.log, vec!["19ba(2de9,2e05,9)".to_string()]);
    }

    #[test]
    fn clear_slots_26b7_folds_the_carry_away() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = Far { off: 0xfff0, seg: 0x30 };
        clear_slots_26b7(&mut h, &mut st);
        // 30999 dword stores; the offsets wrap the segment without carry
        // (the `adc` result is destroyed by the `shl dx, cl=0xffff` fold):
        // 0xfff0+4i mod 0x10000 → 16384 distinct slot addresses
        assert_eq!(h.mem.len(), 65536);
        for i in [0u32, 4, 8, 0x1_0000 - 0x10, 0x10] {
            let off = (0xfff0u32.wrapping_add(i) & 0xffff) as u16;
            let b = h.rd(Far { off, seg: 0x30 }, 4);
            assert_eq!(b, [0, 0, 0, 0], "slot at {:04x}", off);
        }
    }

    #[test]
    fn sprite_get_28db_make_and_load() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = far(0x800);
        h.wr(far(0x800), &0u32.to_le_bytes());
        // 2a0f: flags=1 (load), make=1 → type 1 + gate
        let rec = sprite_load_2a0f(&mut h, &mut st, 7);
        assert_eq!(far_u16(&mut h, rec), 7); // id stamped
        assert_eq!(h.u32at(far(0x818)), u32::from(rec)); // slot stored
        assert_eq!(far_u8(&mut h, rec.disp(2)), 1);
        assert!(h.log.iter().any(|s| s == "415e(0x54)"));
        assert!(h.log.iter().any(|s| s.starts_with("1ca9("))); // gate loaded
        // 2a32 on the same id: exists → no make
        h.log.clear();
        let rec2 = sprite_ready_2a32(&mut h, &mut st, 7);
        assert_eq!(rec2, rec);
        assert!(h.log.is_empty());
        // undefined id with make=0 → the undefined warn
        h.log.clear();
        assert_eq!(sprite_get_28db(&mut h, &mut st, 9, 0, 0), Far::NULL);
        assert_eq!(h.log, vec!["19ba(2e2e,2e3f,9)".to_string()]);
    }

    #[test]
    fn proxy_lifecycle_2c35_2cdb_2d55() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = far(0x800);
        h.wr(far(0x800), &fle(Far::NULL));
        let mut proxy = ProxyObj::default();
        let rec = proxy_load_2c35(&mut h, &mut st, &mut proxy, Far::NULL, 5);
        assert_eq!(far_u16(&mut h, rec), 5);
        assert_eq!(proxy.rec, rec); // bound (type 1 → 2cdb)
        assert_eq!(proxy.saved52, 0);
        // the gate loaded via the 1ca9 test impl → rec->0x40 non-null →
        // 2cdb queried 1010 (mode 7) and locked; the fixture's 1ca9 fills
        // rec->0x40 with 0x0055_3100
        assert_eq!(proxy.mode, 7);
        assert_eq!(far_u8(&mut h, rec.disp(0x52)), 1);
        assert!(h.log.iter().any(|s| s == "1010(553100)"));
        assert!(h.log.iter().any(|s| s == "0fd1(553100)"));
        // now dispose: clip restore + saved52 restore + 182d
        h.log.clear();
        dispose_2d55(&mut h, &mut st, &proxy);
        assert_eq!(far_u8(&mut h, rec.disp(0x52)), 0); // saved52 restored
        assert!(h.log.iter().any(|s| s == "1027(553100,7)"));
    }

    #[test]
    fn dispose_chain_3621_and_quit_3748() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let rec = far(0x100);
        h.rec(
            rec,
            &[
                (2, &[1u8]),
                (0x28, &0u32.to_le_bytes()),
                (0x40, &fle(far(0x600))),
            ],
        );
        dispose_op_3621(&mut h, &mut st, rec, 1, 0x2222);
        // type 1 → 3498: 0x53&1 == 0 → 1450; then 35f2 → 085d → 05ae/0848
        assert_eq!(h.log[0], format!("1450({:x})", 0x3000_0600));
        assert_eq!(h.u32at(rec.disp(0x40)), 0);
        assert_eq!(h.u32at(rec.disp(0x28)), 0x2222u32.wrapping_add(0xc000_0000));
        // quit walk: end fold = base+0xe45c
        h.log.clear();
        st.sprite_slots = far(0x800);
        h.wr(far(0x818), &fle(rec)); // slot for id 7 = base + 6*4
        quit_3748(&mut h, &mut st);
        assert!(h.log.iter().any(|s| s == &format!("40be({:x})", u32::from(rec))));
    }

    #[test]
    fn state_rects_4116_42f3_438f() {
        let mut h = Host::new();
        let rec = far(0x100);
        h.rec(
            rec,
            &[
                (0x0c, &0x14u32.to_le_bytes()),
                (0x10, &0x28u32.to_le_bytes()),
                (0x1a, &0u16.to_le_bytes()),
                (0x1c, &0x30u32.to_le_bytes()),
                (0x20, &0x40u32.to_le_bytes()),
            ],
        );
        let hnd = Far { off: 0x22, seg: 0x11 };
        let r16 = op_state_rect_42f3(&mut h, rec, hnd);
        assert_eq!(r16, [0x11, 0x22, 0x11 + 0x14, 0x22 + 0x28]);
        let r32 = op_state_rect_438f(&mut h, rec, hnd);
        assert_eq!(r32, [0x11, 0x22, 0x11 + 0x14, 0x22 + 0x28]);
        // with the offset field: 42f3 delegates to 0cfe with negated 0x20/0x1c
        h.wr(rec.disp(0x1a), &1u16.to_le_bytes());
        let r16b = op_state_rect_42f3(&mut h, rec, hnd);
        assert_eq!(r16b[0], 0x11u16.wrapping_sub(0x40));
        assert_eq!(r16b[1], 0x22u16.wrapping_sub(0x30));
        let mut lr = [1i32, 2, 3, 4];
        rect_offset_longs_4116(&mut lr, 10, 20);
        assert_eq!(lr, [21, 12, 23, 14]);
    }

    #[test]
    fn gport_release_44c1_frame_order() {
        let mut h = Host::new();
        let rec = far(0x100);
        h.rec(rec, &[(0, &0x33u16.to_le_bytes()), (0x24, &0x0044_5500u32.to_le_bytes())]);
        gport_release_44c1(&mut h, rec, 1, 2, 3, 4, 5);
        assert_eq!(
            h.log,
            vec![
                "4831(0x12,8)".to_string(),
                "4831(0xa,8)".to_string(),
                "06b7(51, 445500, 1, 2, 3, 4, 5)".to_string(),
            ]
        );
        // h null → nothing
        h.wr(rec.disp(0x24), &0u32.to_le_bytes());
        h.log.clear();
        gport_release_44c1(&mut h, rec, 1, 2, 3, 4, 5);
        assert!(h.log.is_empty());
    }

    #[test]
    fn set_sprite_pos_4557_pushes_old_and_new() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = far(0x800);
        let rec = far(0x100);
        h.wr(far(0x818), &fle(rec)); // slot for id 7 = base + 6*4
        h.rec(
            rec,
            &[
                (2, &[2u8]),
                (0, &7u16.to_le_bytes()),
                (0xc, &0x1020_3040u32.to_le_bytes()),
                (0x10, &0x5060_7080u32.to_le_bytes()),
                // 44c1's gport draw gate reads rec->0x24 (asm: the
                // `cmp dword es:[bx+0x24],0` guard in front of 06b7)
                (0x24, &0x0044_5500u32.to_le_bytes()),
            ],
        );
        set_sprite_pos_4557(&mut h, &mut st, 7, 1, 2, 3, 4);
        // frame: new (0x8) then rec+0xc block, then 4518's pair and 44c1's
        // own pair before the draw (asm 0x4529..0x454d + 44c1's 4831s)
        assert_eq!(h.log[0], "4831(0x8,8)");
        assert_eq!(h.log[1], format!("4831(0x10c,8)"));
        assert_eq!(h.log[2], "4831(0x12,8)");
        assert_eq!(h.log[3], "4831(0xa,8)");
        assert_eq!(h.log[4], "4831(0x12,8)");
        assert_eq!(h.log[5], "4831(0xa,8)");
        assert!(h.log[6].starts_with("06b7(7,"));
        assert_eq!(far_u16(&mut h, rec.disp(0xc)), 1);
        assert_eq!(far_u16(&mut h, rec.disp(0xe)), 2);
        assert_eq!(far_u16(&mut h, rec.disp(0x10)), 3);
        assert_eq!(far_u16(&mut h, rec.disp(0x12)), 4);
    }

    #[test]
    fn stage_visibility_gate() {
        let mut h = Host::new();
        let rec = far(0x100);
        h.rec(rec, &[(2, &[1u8]), (0x53, &[0u8])]);
        assert_eq!(stage_visible_4eed(&mut h, rec), 1);
        h.wr(rec.disp(0x53), &[4u8]);
        assert_eq!(stage_visible_4eed(&mut h, rec), 0);
        // type 2 with a stage object whose far-deref bit is clear
        let stage = far(0x200);
        let inner = far(0x300);
        h.rec(rec, &[(2, &[2u8]), (0x40, &fle(stage))]);
        h.wr(stage.disp(0x4b), &fle(inner));
        h.wr(inner.disp(0x32), &[0u8]);
        assert_eq!(stage_visible_4eed(&mut h, rec), 1);
        h.wr(inner.disp(0x32), &[0x10u8]);
        assert_eq!(stage_visible_4eed(&mut h, rec), 0);
    }

    #[test]
    fn scan_hotspots_5b02_and_window_5c82() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = far(0x800);
        h.wr(far(0x800), &0u32.to_le_bytes());
        let res = far(0x100);
        h.rec(res, &[(0x10, &0x10u16.to_le_bytes()), (0x12, &0x30u16.to_le_bytes())]);
        let line = Far { off: 0x80, seg: 0x52 };
        // hot_at returns `line`; *(line) = entries far; walk one entry
        let entries = Far { off: 0x40, seg: 0x60 };
        let out = far(0x200);
        h.wr(line, &fle(entries));
        let mut entry_bytes = 7u16.to_le_bytes().to_vec();
        entry_bytes.extend(0u16.to_le_bytes());
        entry_bytes.extend(0xdead_beefu32.to_le_bytes());
        h.wr(entries, &entry_bytes);
        // out record: id 7, +0x14 slot
        h.wr(out, &7u16.to_le_bytes());
        // the walk end: tell(line)=0x40 + line.off(0x80) = 0xc0 — one entry fits
        let found = scan_hotspots_5b02(&mut h, &mut st, res, Some(out));
        assert_eq!(found, 1);
        assert_eq!(h.u32at(out.disp(0x14)), 0xdead_beef);
        assert!(h.log.iter().any(|s| s == "15f9(30000100)"));
        assert!(h.log.iter().any(|s| s == "15a1(30000100,1)"));
        // 5c82 walks from res = NULL: the first 11f7(5, NULL, *(u16*)out)
        // returns the scripted resource, the next returns NULL and stops
        // (asm 0x5c94..0x5d05; the mode-1 form only runs for a NULL
        // record). found latched → no zeroing of out+0x14/0x16.
        h.log.clear();
        scan_hots_window_5c82(&mut h, &mut st, out);
        assert_eq!(far_u16(&mut h, out.disp(0x14)), 0xbeef); // untouched by the tail
        assert!(h.log.iter().any(|s| s == "11f7(5, 0, 7)"));
        // the resource far packs as 0x00520090 → {:x} = 520090
        assert!(h.log.iter().any(|s| s == "11f7(5, 520090, 7)"));
    }

    #[test]
    fn overlay_lifecycle_5f30_5f6a_63a6_66f0() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        init_overlays_5f30(&mut h, &mut st);
        assert_eq!(st.overlay_head, dgm(DG_OVERLAY_SENTINEL));
        assert_eq!(h.u32at(dgm(DG_OVERLAY_SENTINEL)), u32::from(st.overlay_head));
        assert_eq!(st.overlay_count, 0);
        // add: 0x1d alloc, links, count, sprite load, audio, paint
        let node = overlay_add_5f6a(&mut h, &mut st, 7, 0x0011_0022);
        assert!(node != Far::NULL);
        assert_eq!(st.overlay_count, 1);
        assert_eq!(far_u16(&mut h, node.disp(8)), 1);
        assert_eq!(h.u32at(node.disp(0x14)), 0x0011_0022);
        assert!(h.log.iter().any(|s| s == "060b(0x1d)"));
        assert!(h.log.iter().any(|s| s == "0aa8()"));
        assert!(h.log.iter().any(|s| s.starts_with("3e52(")));
        // reset frees the node via 0833 and self-links the sentinel
        h.log.clear();
        reset_overlays_63a6(&mut h, &mut st);
        assert_eq!(st.overlay_count, 0);
        assert!(h.log.iter().any(|s| s == &format!("0833({:x})", u32::from(node))));
        assert_eq!(h.u32at(dgm(DG_OVERLAY_SENTINEL)), u32::from(st.overlay_head));
        // paint walk over the (now empty) list: just the sweep
        h.log.clear();
        overlays_paint_66f0(&mut h, &mut st, 0, None);
        assert_eq!(h.log, vec!["0a8a()".to_string()]);
    }

    #[test]
    fn redraw_frame_68e6_and_68c7() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.view_far = dgm(DG_VIEW_FAR);
        st.rects_far = far(0x900);
        redraw_frame_68e6(&mut h, &mut st);
        assert_eq!(h.log[0], format!("1090_0000({:x})", u32::from(dgm(DG_VIEW_FAR))));
        assert_eq!(h.log[1], format!("0e39({:x})", u32::from(far(0x900))));
        assert_eq!(h.log[2], "1a01(11500000)");
        assert_eq!(st.word_2b60, 5);
        assert_eq!(h.log.last(), Some(&"0c15(0x0)".to_string()));
        st.byte_2b66 = 9;
        reset_overlays_68c7(&mut h, &mut st);
        assert_eq!(st.byte_2b66, 0);
    }

    #[test]
    fn unlock_and_reseek_pair_0b95_0bcf_110d() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.image_buf = far(0x800);
        st.image_buf_time = 0x900;
        lock_buf_0b95(&mut h, &mut st);
        unlock_scope_110d(&mut h, &mut st);
        assert_eq!(st.image_buf_locks, 0);
        // the 1→0 transition unlocked and re-seeked (reseek → 08c3 with buf)
        assert!(h.log.iter().any(|s| s == &format!("0fe6({:x})", 0x3000_0800)));
        assert!(h.log.iter().any(|s| s == &format!("0e6c({:x},0x900)", 0x3000_0800)));
    }

    #[test]
    fn unlink_05ae_next_eq_prev_resets_window() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        let a = far(0x10);
        h.rec(a, &[(0x44, &fle(a)), (0x48, &fle(a))]);
        unlink_05ae(&mut h, &mut st, a);
        assert_eq!(st.image_buf_start, 0);
        assert_eq!(st.image_buf_size, 0);
        assert_eq!(st.free_pending, 0);
        // next == prev with the record at neither end → the empty-cache
        // assert fires before the reset (asm 0x0649-0x0667, flag = 0)
        assert_eq!(h.log, vec!["19ba(2c26,2c42,0)".to_string()]);
        // with the record at BOTH ends the flag matches and no fatal runs
        let mut st2 = DgroupState::default();
        st2.cache_newest = a;
        st2.cache_oldest = a;
        unlink_05ae(&mut h, &mut st2, a);
        assert_eq!((st2.image_buf_start, st2.image_buf_size, st2.free_pending), (0, 0, 0));
        assert!(h.log.len() == 1); // only the earlier fatal
    }

    #[test]
    fn dispose_id_370a_and_slot_null_guard() {
        let mut h = Host::new();
        let mut st = DgroupState::default();
        st.sprite_slots = far(0x800);
        h.wr(far(0x800), &0u32.to_le_bytes());
        dispose_id_370a(&mut h, &mut st, 5); // slot pointer non-null, *slot null → no-op
        assert!(h.log.is_empty());
    }
}







