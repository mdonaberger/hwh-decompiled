# Wave-34 — Definitive Ghidra-Unemitted Body Inventory

Read-only recon. Sources: per-module census headers in recomp/crates/hwh-host/src/*.rs, cross-checked against recorded scan signatures (smart-far `8c d0 90 45 55 8b ec 1e 8e d8`; variants: plain `55 8b ec` in 1000, `b8 ff ff 45 55 8b ec` in MAIN16 1098).

Counts = portable source-level bodies (prologue-bearing, retf-terminated, coherent) not ported, not decomp-covered, not aliased.

## A. HH16.EXE / UNLOCK.EXE (twins; alias law in hh16_10f0.rs — one port serves both)
- seg 1000 — 17 portable: 1f35 (mkdir), 4aa2 (KERNEL return-addr patcher), 4eac (EnumTaskWindows cb), KERNEL wrappers 3e53 3f3d 4037 4fce 5052 50a1 5257 52a6 52f5, FILE helpers 0dd9 0e09 0e19, x87 loaders 0f44 10cf. STUB: 07c8. ALIASES (no work): the 120b…1f05 band minus 1f35, x87 continuations 0b22 0c15 0c8b 0d0a. (hh16_1000.rs:65-133)
- seg 1018 — 8: 1c25, 1c84, 1cb6, 1ceb, 1d2a, 1d5a, 1d99, 1e2d. (hh16_1020_1018.rs:140-146)
- seg 1020 — 40: HH16 ranges 20ba-211c (thing disposer), 2542-2585, 2586-260e + starts 260f 2653 275b 279c 27df 2818 2855 28ad 28cb 291d 2939 2987 29c1 29f5 2a27 2a5d 2acd 346c 3561 35d6 364c 373d 382d 391d 3a0e 3a96 3b1f 3ba7 3c30 (seg ends 0x3d49); UNLOCK-only 8 getters 1f14 1f39 1f5b 1f7d 1fbb 1fe3 2005 201d. Families: 10f0:4eed gate → 1651/1090/10e0; 1321/0b71/07bc disposer chain. (hh16_1020_1018.rs:94-110)
- seg 10f0 — 122 (largest; zero compiler residue): cache/record core 00c7 0261 0c15 0c52 0cb8 0cd1 0d0e 1491 14ca; draw wrappers 16b7 16e1; dispose/purge 1920 1973 19c6 1a3f 1a97 1c0f 2116; make-rec 2a55 2a78 2ac3 2b12 2b61 2c0c 2dd6; menu/button 3014 3159 31ed 32e6 37d0 3837 3a91; hot-rect 3ad9 3cfe; rect-offset 4052 415a 421d; GButtonOp/panel setters 45e4-5a70 (→1060_30b4/4e60/50d3/5110/5143/5170/519d/51b4/51cb/51e2/5271/5286/540a/55c7/5766/57c4, 1050_1ac5, 10a0_04a7, 10e8_061e/0886/0865, 1090_0000/003a, 1098_16d0/1744/276d, 1030_0260/07b7, 1090_0c7d); overlay/cursor 5d4c-6b4e (64d7, 6689 6872 689d 6952 69e1 6a9e 6ac2 6ae9 6b0e 6b4e; →1088, 1128, 10e0_0cc1, 1020_0c15). (hh16_10f0.rs:36-65)
- seg 10f8 — 54: roster trio 0088 00f1 01ec; 06be 07bf 08f5; 48 handler bodies = ANIM_HANDLERS table (hh16_10f8.rs:135-145): 096e 0a38 0ad7 0b64 0b8a 0bba 0be8 0c16 0c4a 0c7f 0cc7 0d01 0dbb 0df7 0e32 0e6e 0ea6 0eee 0f26 0f61 0f98 0fc3 0ff3 1031 1063 109f 10d6 110a 113e 1172 11a8 11d6 1207 123b 1269 129d 12d1 1316 1359 1389 13bb 13ed 141f 1451 1481 14ab 14dd 150d. Mechanical/table-driven. (hh16_10f8.rs:60-84)
- seg 10e0+10e8 — 32 portable + 2 stubs (0015 trace, 276c empty). 10e0 (18 portable): 0092-0106, 0189-02bc, 0311-039c, 0416-0467, 0576-0598, 0599-05d5, 0a5e-0a75, 0d2f-0d67, 0e17-0e8b, 1192-1214, 1215-123c, 262c-2691, 270a-276b, 2890-28f4, 28f5-296f, 2970-2ae4, 2ae5-2b6c. 10e8 (14): 01d3-02eb, 02ec-03c3, 03c4-04b5, 04b6-061d, 061e-06aa, 06ab-06d2, 06d3-0714, 07d3-0801, 0802-0864, 0865-0885, 0886-08a6, 08a7-0903, 0904-0941, 0942-0992. 16 verified-unreachable dead sites (no port). (hh16_10e0.rs:167-196)
- seg 1128+10c0 — 62: 1128 (22): 03c3-03ee, 03ee-0432, 0504-0534, 0534-0564, 0564-0594, 0594-05bb, 05bb-0620, 0620-0652, 0652-06dd, 06dd-074d, 074d-078b, 0bf0-0c33, 0cf8-0d24, 0e5c-0e85, 0f9b-0fbb, 1050-107b, 10a6-10d7, 134c-1390, 13be-1402, 1430-1470, 149a-1551, 1648-1674. 10c0 (40): 0000-01dc, 01dc-02ec, 02ec-04d7, 0512-053c, 060b-0657, 06c3-06eb, 0724-074e, 074e-0779, 0779-07e9, 07e9-082f, 082f-085c, 085c-08a0, 0929-097f, 09fd-0a3a, 0a3a-0a6e, 0a6e-0aa5, 0aa5-0acf, 0acf-0afc, 0b3a-0b6b, 0b6b-0b96, 0c59-0cbc, 0d6a-0dbc, 0dbc-0e35, 0e81-0ede, 0fde-101e, 12ec-1302, 1396-13e3, 14f4-158a, 158a-16c2, 16c2-171a, 171a-17af, 17af-17e3, 17e3-1928, 1928-1966, 1966-1a62, 1a62-1b8a, 1b8a-1c44, 1c44-1e40, 1e40-1ed2, 1ed2-1f3f. Families: prefs/INI engine, window/menu plumbing, drag-rgn/cursor. (hh16_1128_10c0.rs:33-58)
- CLOSED (zero residual): 1008t 1038 1050 1068 1090 1100 1108 1080 1098 10a8 10b0 10d0 1110 1118 1120 1130 1138 1088; 1018 decomp SKIP-seams modeled (hot_iter_11f7, find_14d8, hot_at_15a1, hot_count_15f9, init/fini 1648/165d/177a/1b5d/1b99).

## B. MAIN16.DLL (UNMAIN16 closed, seg_final wave-33)
- seg 1008 — 2: 0324-03c2, 0bb3-0bdd (seg1008.rs:46-56). FLAG: 0bde-0ef8 is decomp-emitted-but-unported (not unemitted; separate debt).
- seg 1070 — 42 portable + 1 retf thunk (0000, stub). INVENTORY (seg1070.rs:662-716): 0039 0084 00ad 015d 0235 028e 02b5 02e8 0315 036d 03c9 03f2 041b 0441 0470 0499 04c6 04ef 056c 063e 06fd 0780 0816 08a2 09bf 0b37 0c1e 0c5e 0c81 0ca9 0d03 0ee2 0fb4 1073 1169 11c2 14fe 1513 16ca 179c 185b. Families: 1020-dispatch one-liners, string-concat ctors (1108:0xfa8/f3c), node ctor/clone (vptr 0x0e2d), verb-string builders. Bounded-open; data tables 0x1c90-0x1d91.
- seg 1098+1128 — 66: 1098 (8): 0048-011a, 011a-01d9, 01d9-0282, 0387-04f4, 05f2-0716, 0a2b-0d44, 0d44-0f2b, 12c9-13ec (show-open dispatcher, switch table 0x1229-0x12c7 → 1445/158f/166c/1804/1b12). 1128 (58 retf-bounded ranges): full list seg1098_1128.rs:33-56 (0000-1b23 incl. 088f sibling dtor classified inline). Data excluded: 0000-0048, 13ed-1445, tail 1c13-1ed5.
- seg 10f8 — 18: 0048 011a 01d9 02f0 03cc 03fd 044d 078e 08b6 0978 0b56 0be7 126d 14bb 183e 1897 19ac 1a09 (seg10f8.rs:46-70). Vtable band 0x1970-0x19ab = data, excluded.
- seg 10e0/10e8 — 5 portable + 7 stub/thunks: 29: 198e (class-4 self-alloc ctor), 19e3, 1a98 portable; 0d39, 1a11/1a28/1a3f/1a56 stubs; 30: 122c (MOOD-proxy dtor), 1c0f, 1c24 portable; 0x1ca7 vtable = data. (seg10e0.rs:83-93)
- seg 1190+11b0 — ~27 portable (seg1190_11b0.rs UNEMITTED_CENSUS :3393+): 01d0 02a2 0361 04ae 06b9 0854 096c 0a88 0acb 0c03 0c51 0cbb 0d38 0e42 0e70 0e88; twins 12ca 139c 145f; dtor/copy 15da 167e; vtable members + path-clip 1784 1821 1849 1871 1a5a 1e72. Stubs: 0e2d 0f36 (bare stack probes). Remainder = data/thunk templates, jump tables, thin wrappers — sweep classifies.
- seg 1198 — ~3: 088f dtor sibling, 0x10e0 mode dispatcher, remaining ctors (seg1198.rs:65-70).
- seg 1150/1160/1168/1130 bands — ~10 (seg_tails_c.rs): 0870 0a2d 0ea8 (1150); 0b56, 183e 1897 18c0+ (1160); 072d 0761 0786+ + ctor twins (1168); 0307+ (1130); 045b/04ed neighbors, 0e19+ tail.
- CLOSED: 1028 1030 1038 1040 1048 1050 1058 1060 1068 10a0 10b8 10d0 1138 1148 1158; UNMAIN16 (seg_final, wave-33, 100% census).

## C. Totals
HH16/UNLOCK ≈ 335 (1000:17, 1018:8, 1020:40, 10f0:122, 10f8:54, 10e0+10e8:32, 1128+10c0:62); MAIN16 ≈ 173 (1008:2, 1070:42, 1098+1128:66, 10f8:18, 10e0/10e8:5, 1190+11b0:27, 1198:~3, tails bands:~10). GRAND TOTAL ≈ 508 portable unemitted bodies.

Wave-13 closure (2026-10-16): MAIN16 1018:0x269c-0x278f — the last
">0x100 wrapper-remain" body — landed as `movie_install_269c`
(seg1018.rs; help-topic movie-install handler, reach = the 0x0985/0x0988
registration relocs, EH chain-unlink + never-bound catch index decoded,
3 hand-computed tests). The BigWrappers band (0x1a40/0x1b1a/0x2583 +
the 15 small relays) is in the same closure.

## D. Proposed ≤10-lane split (biggest first)
1. HH16 10f0 — 122 (DGROUP twin map already in hh16_10f0.rs)
2. MAIN16 1128+1098 — 66 (show-open dispatcher anchor)
3. HH16 10c0+1128 — 62 (prefs/INI engine)
4. HH16 10f8 — 54 (48 mechanical ANIM_HANDLERS bodies)
5. HH16 1020 — 40 (incl. 8 UNLOCK-only getters)
6. HH16 10e0+10e8 — 32 (SndApi seams modeled)
7. MAIN16 1070 — 42 (op-list compiler; INVENTORY pins seams)
8. MAIN16 long tail: 1190/11b0 + 10f8 + 10e0/10e8 + 1198 — ~53
9. MAIN16 1150/1160/1168/1130 + 1008 — ~12
10. HH16 1000 residue (17) + stub/alias verification sweep

## E. Gates & deviations
GATE-1: 10f0 prologues 211/binary = 89 decomp + 122 unemitted — consistent. GATE-2: 10f8 68 = 14+54 — consistent. GATE-3: 1000 157 sites − decomp = 48 — consistent. DEVIATIONS: (1) RESOLVED (wave-35 D-lane): the 1108 window-proc was NOT ported when this note was written — it now is: SDLOGWINPROC (asm 0x20c..0xa22, decomp hh16_raw.c:35333) landed in recomp/crates/hwh-host/src/hh16_tails.rs beside the FUN_1108_0bbd sDlogCreate band (jump tables cs:0x9fc/0xa06 decoded; hand-computed WM_-leg pins in `mod sdlog_tests`); the earlier "though ported / overcount ~1" reading is void — the body was unported, and the hh16_tails seg-1108 banner now cites the landing; (2) seg1098_1128 counts are ranges not starts (gaps at 0772→088f, 0da1→0df9); (3) seg1070 INVENTORY self-declared bounded-open — fresh sweep below 0x18dd may add entries; (4) MAIN16 10e0/10e8 residuals derived from classified ranges only — verify before lane 8.
