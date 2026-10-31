; U241163E.ASM - UNLOCK.EXE ord-21 cell [0x1241,0x163e) (1021 B of 7537; seg 21 gid 0x10a0, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 7,537; fixup TABLES DIFFER (314/314 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x5f30, 0x0d8b, U -> 0x5e40, 0x0d82); data differs at 436 B in 93 clusters of the per-binary DGROUP-immediate class (
;         [0x0108,0x010e) [0x013e,0x0144) [0x0153,0x0159) [0x0168,0x016e)
;         [0x018d,0x018f) [0x019d,0x019f) [0x01a7,0x01a9) [0x01b5,0x01b7)
;         [0x01e2,0x01e4) [0x01f4,0x01f6) [0x0238,0x0245) [0x02b6,0x02b8)
;         [0x02ee,0x02f0) [0x0308,0x030a) [0x0322,0x0324) [0x0343,0x0345)
;         [0x0353,0x0355) [0x0366,0x0368) [0x038b,0x039c) [0x0419,0x0427)
;         [0x0518,0x051a) [0x0541,0x0547) [0x0592,0x0594) [0x05bc,0x05be)
;         [0x0622,0x0624) [0x063e,0x0640) [0x06d1,0x06d7) [0x06f0,0x06fa)
;         [0x0745,0x075a) [0x0764,0x076e) [0x077b,0x0785) [0x0792,0x079c)
;         [0x07a9,0x07b4) [0x07d6,0x07e7) [0x0834,0x0836) [0x0f94,0x0fa2)
;         [0x0feb,0x0ff1) [0x100b,0x1011) [0x1020,0x1022) [0x1098,0x10a4)
;         [0x10ed,0x10ef) [0x113c,0x1141) [0x11a6,0x11ac) [0x11c0,0x11c2)
;         [0x11cc,0x11d6) [0x1219,0x122a) [0x1237,0x1239) [0x1254,0x125d)
;         [0x1266,0x126b) [0x1540,0x1545) [0x154d,0x1557) [0x1567,0x1569)
;         [0x1575,0x157d) [0x1588,0x158a) [0x1596,0x159e) [0x15c3,0x15cd)
;         [0x15f1,0x15fb) [0x1626,0x1630) [0x165b,0x1665) [0x1689,0x1693)
;         [0x16b7,0x16c1) [0x16e2,0x16ec) [0x170d,0x1717) [0x1761,0x1763)
;         [0x1770,0x177a) [0x179f,0x17a9) [0x17d0,0x17da) [0x1801,0x180b)
;         [0x182c,0x1836) [0x185b,0x1865) [0x188a,0x1894) [0x18cd,0x18d7)
;         [0x18fe,0x1908) [0x1932,0x193c) [0x1963,0x196d) [0x19a1,0x19ab)
;         [0x19d3,0x19dd) [0x1a05,0x1a0f) [0x1a37,0x1a41) [0x1a69,0x1a73)
;         [0x1aa1,0x1aab) [0x1ad8,0x1ae2) [0x1b12,0x1b1c) [0x1b4c,0x1b56)
;         [0x1b83,0x1b8d) [0x1bba,0x1bc4) [0x1c64,0x1c6e) [0x1c96,0x1ca0)
;         [0x1cc8,0x1cd2) [0x1cf5,0x1d06) [0x1d12,0x1d18) [0x1d23,0x1d25)
;         [0x1d44,0x1d4e)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 97 fns (1E-class) 6,633 B + 9 runs 904 B = 7,537 checksum-true (both binaries, identical span tables); 314 fixups by-tgt 1:102 10:4 11:3 16:2 17:4 18:71 19:4 20:10 21:33 23:4 25:5 26:2 29:10 31:3 33:2 36:7 37:1 38:6 4:5 40:3 5:1 IMP:32; by-stype st2 9 / st3 268 / st5 37; 191 far-call sites.; 32 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 28a814250d4a9fcc90575887350a6621 fixups 77 span 1021 B
; DEBT CLASSES: st3 -> (1,*) CRT x102, (10,*) x3, (11,*) x3, (16,*) x2, (17,*) x4, (18,*) x3, (19,*) x4, (20,*) x10, (23,*) x4, (25,*) x5, (29,*) x10, (31,*) x3, (33,*) x2, (36,*) x7, (37,*) x1, (38,*) x6, (4,*) x5, (40,*) x3, (5,*) x1, (IMP,*) x2 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op21_* set); IMP:x32 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; 11 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x37 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w9): TASM /ml /t; SEG21C group in both EXE RSPs target-offset order (this chain slots exactly where the S43PB2E pad was - between the SEG20C cells and the SEG22C cells; ticket 001-exe-w9, the S43PB2E retirement - SEG21C was its only coverage; DEF ordinal 21 by first appearance); BYTE SEGDEF at the 0x1241 start; mints 3 (the EXT43 @Op21_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w9, org run 20261024-1400, lane ExeW9. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op10_0000$qnv:FAR
        EXTRN   @Op17_0a15$qnv:FAR
        EXTRN   @Op17_0a79$qnv:FAR
        EXTRN   @Op18_0105$qnv:FAR
        EXTRN   @Op18_013e$qnv:FAR
        EXTRN   @Op18_01e6$qnv:FAR
        EXTRN   @Op18_03fd$qnv:FAR
        EXTRN   @Op18_0448$qnv:FAR
        EXTRN   @Op18_045d$qnv:FAR
        EXTRN   @Op18_04a4$qnv:FAR
        EXTRN   @Op18_04b9$qnv:FAR
        EXTRN   @Op18_04ce$qnv:FAR
        EXTRN   @Op18_051e$qnv:FAR
        EXTRN   @Op18_0533$qnv:FAR
        EXTRN   @Op18_0574$qnv:FAR
        EXTRN   @Op18_05d5$qnv:FAR
        EXTRN   @Op18_060c$qnv:FAR
        EXTRN   @Op18_069d$qnv:FAR
        EXTRN   @Op18_15e2$qnv:FAR
        EXTRN   @Op18_15f7$qnv:FAR
        EXTRN   @Op18_160c$qnv:FAR
        EXTRN   @Op18_1621$qnv:FAR
        EXTRN   @Op18_1636$qnv:FAR
        EXTRN   @Op18_164b$qnv:FAR
        EXTRN   @Op18_1660$qnv:FAR
        EXTRN   @Op18_1675$qnv:FAR
        EXTRN   @Op18_168c$qnv:FAR
        EXTRN   @Op18_16a1$qnv:FAR
        EXTRN   @Op18_16d8$qnv:FAR
        EXTRN   @Op18_1700$qnv:FAR
        EXTRN   @Op18_1728$qnv:FAR
        EXTRN   @Op18_1750$qnv:FAR
        EXTRN   @Op18_1796$qnv:FAR
        EXTRN   @Op18_17cf$qnv:FAR
        EXTRN   @Op18_1808$qnv:FAR
        EXTRN   @Op18_1828$qnv:FAR
        EXTRN   @Op18_184b$qnv:FAR
        EXTRN   @Op18_186c$qnv:FAR
        EXTRN   @Op18_18ea$qnv:FAR
        EXTRN   @Op18_1948$qnv:FAR
        EXTRN   @Op1_415e$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op21_1d5c$qnv:FAR
        EXTRN   @Op40_0000$qnv:FAR
        EXTRN   FINDWINDOW:FAR

        PUBLIC  @Op21_1241$qnv
        PUBLIC  @Op21_15b0$qnv
        PUBLIC  @Op21_1609$qnv, @Op21_14b1$qnv, @Op21_1483$qnv, @Op21_145f$qnv, @Op21_143b$qnv, @Op21_1417$qnv, @Op21_13d8$qnv, @Op21_13c3$qnv, @Op21_13ae$qnv, @Op21_1315$qnv, @Op21_1285$qnv, @Op21_126f$qnv
        PUBLIC  @Op21_149a$qnv
        PUBLIC  @Op21_14ec$qnv
        PUBLIC  @Op21_14c8$qnv, @Op21_14d6$qnv
        PUBLIC  @Op21_15db$qnv

SEG21C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG21C

FN1241:
@Op21_1241$qnv:                          ; = FN1241 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1241
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x124d 9a +st3 -> (1,0x41cb) EMITTED
        DB 083h, 03eh, 064h, 00eh, 000h, 075h, 00fh, 01eh, 068h, 030h, 034h, 066h, 06ah, 000h ; 0x1252
        CALL    FAR PTR FINDWINDOW                ; 0x1260 9a +st3 -> IMPORT#3:50 EMITTED
        DB 0a3h, 064h, 00eh, 0a1h, 064h, 00eh, 01fh, 05dh, 04dh, 0cbh    ; 0x0024 (XL1628)
@Op21_126f$qnv:                         ; mint @ 0x126f (XL1628 provider round)
        DB 004h    ; 0x002e (XL1628)
        DB 000h, 090h, 020h, 00ah, 000h    ; 0x002f (XL1628)
        DD      FAR PTR @Op21_1285$qnv        ; 0x1275 DD +st3 (XL1628 X-plane)
        DB 043h, 047h, 061h, 06dh, 065h, 057h, 069h    ; 0x0038 (XL1628)
        DB 06eh, 064h, 020h, 02ah, 000h    ; 0x003f (XL1628)
@Op21_1285$qnv:                         ; mint @ 0x1285 (XL1628 provider round)
        DB 018h, 000h, 003h, 000h, 01ah, 000h, 001h, 000h, 055h, 010h, 024h    ; 0x0044 (XL1628)
        DB 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 043h ; 0x1290
        DB 047h, 061h, 06dh, 065h, 057h, 069h, 06eh, 064h, 000h    ; 0x005f (XL1628)
        DD      FAR PTR @Op21_1315$qnv        ; 0x12a9 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 003h    ; 0x006c (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x006f (XL1628)
        DD      FAR PTR @Op21_1315$qnv        ; 0x12b9 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h    ; 0x007c (XL1628)
        DB 000h    ; 0x007f (XL1628)
        DD      FAR PTR @Op18_18ea$qnv        ; 0x12c1 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15e2$qnv        ; 0x12c5 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_15f7$qnv        ; 0x12c9 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_160c$qnv        ; 0x12cd DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1621$qnv        ; 0x12d1 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1636$qnv        ; 0x12d5 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_164b$qnv        ; 0x12d9 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1660$qnv        ; 0x12dd DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1675$qnv        ; 0x12e1 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_168c$qnv        ; 0x12e5 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16a1$qnv        ; 0x12e9 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16d8$qnv        ; 0x12ed DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1700$qnv        ; 0x12f1 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1728$qnv        ; 0x12f5 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1750$qnv        ; 0x12f9 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1796$qnv        ; 0x12fd DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_17cf$qnv        ; 0x1301 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1808$qnv        ; 0x1305 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1828$qnv        ; 0x1309 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_184b$qnv        ; 0x130d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_186c$qnv        ; 0x1311 DD +st3 (XL1628 X-plane)
@Op21_1315$qnv:                         ; mint @ 0x1315 (XL1628 provider round)
        DB 018h, 000h, 003h, 000h, 01ah, 000h, 001h, 000h, 055h, 010h, 024h    ; 0x00d4 (XL1628)
        DB 000h, 030h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 043h ; 0x1320
        DB 046h, 069h, 06ch, 065h, 057h, 069h, 06eh, 064h, 000h    ; 0x00ef (XL1628)
        DD      FAR PTR @Op18_1948$qnv        ; 0x1339 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 003h    ; 0x00fc (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h    ; 0x00ff (XL1628)
        DD      FAR PTR @Op21_1285$qnv        ; 0x1349 DD +st3 (XL1628 X-plane)
        DB 000h, 000h, 000h    ; 0x010c (XL1628)
        DB 000h    ; 0x010f (XL1628)
        DD      FAR PTR @Op18_0105$qnv        ; 0x1351 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_013e$qnv        ; 0x1355 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_01e6$qnv        ; 0x1359 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_03fd$qnv        ; 0x135d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_0448$qnv        ; 0x1361 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_04a4$qnv        ; 0x1365 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_04b9$qnv        ; 0x1369 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_045d$qnv        ; 0x136d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_04ce$qnv        ; 0x1371 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_051e$qnv        ; 0x1375 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16a1$qnv        ; 0x1379 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_16d8$qnv        ; 0x137d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1700$qnv        ; 0x1381 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1728$qnv        ; 0x1385 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1750$qnv        ; 0x1389 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1796$qnv        ; 0x138d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_17cf$qnv        ; 0x1391 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_1808$qnv        ; 0x1395 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_0533$qnv        ; 0x1399 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_0574$qnv        ; 0x139d DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_069d$qnv        ; 0x13a1 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_05d5$qnv        ; 0x13a5 DD +st3 (XL1628 X-plane)
        DD      FAR PTR @Op18_060c$qnv        ; 0x13a9 DD +st3 (XL1628 X-plane)
        DB 000h    ; 0x016c (XL1628)
FN13ae:
@Op21_13ae$qnv:                         ; mint @ 0x13ae (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x016d (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13ba 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh                                        ; 0x13bf
        DB 05dh, 04dh, 0cbh                            ; 0x13c0
FN13c3:
@Op21_13c3$qnv:                         ; mint @ 0x13c3 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0182 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13cf 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x13d4
FN13d8:
@Op21_13d8$qnv:                         ; mint @ 0x13d8 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh    ; 0x0197 (XL1628)
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x13e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13e4 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x13e9
FN13ed:
        DB 08ch, 0d0h, 090h                            ; 0x13ed
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x13f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x13f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh                                  ; 0x13fe
        DB 04dh, 0cbh                                  ; 0x1400
FN1402:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1402
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x140e 9a +st3 -> (1,0x41cb) EMITTED
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x1413
FN1417:
@Op21_1417$qnv:                         ; mint @ 0x1417 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh    ; 0x01d6 (XL1628)
        DB 0d8h, 033h, 0c0h                            ; 0x1420
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1423 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 000h ; 0x1428
        DB 00eh, 0e8h, 0ceh, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1430; e8 -> 0x1402 intra-cell
FN143b:
@Op21_143b$qnv:                         ; mint @ 0x143b (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h    ; 0x01fa (XL1628)
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x1440
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1447 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh                      ; 0x144c
        DB 076h, 006h, 06ah, 001h, 00eh, 0e8h, 0aah, 0ffh, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1450; e8 -> 0x1402 intra-cell
FN145f:
@Op21_145f$qnv:                         ; mint @ 0x145f (XL1628 provider round)
        DB 08ch    ; 0x021e (XL1628)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x1460
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x146b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 06ah, 002h, 00eh, 0e8h, 086h, 0ffh, 083h, 0c4h, 006h, 01fh ; 0x1470; e8 -> 0x1402 intra-cell
        DB 05dh, 04dh, 0cbh                            ; 0x1480
FN1483:
@Op21_1483$qnv:                         ; mint @ 0x1483 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0242 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x148f 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh          ; 0x1494
FN149a:
@Op21_149a$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x149a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h          ; 0x14a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14a6 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh                ; 0x14ab
        DB 0cbh                                        ; 0x14b0
FN14b1:
@Op21_14b1$qnv:                         ; mint @ 0x14b1 (XL1628 provider round)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0270 (XL1628)
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14bd 9a +st3 -> (1,0x41cb) EMITTED
        DB 033h, 0c0h, 01fh, 05dh, 04dh, 0cbh    ; 0x0281 (XL1628)
@Op21_14c8$qnv:                         ; mint @ 0x14c8 (U-C pubdef re-pin)
        DD      FAR PTR @Op21_1d5c$qnv        ; 0x14c8 DD +st3 (XL1628 X-plane)
        DB 087h, 020h, 0fah, 0ffh    ; 0x028b (XL1628)
        DB 000h, 000h, 000h, 000h, 000h, 000h ; 0x14d0
@Op21_14d6$qnv:                         ; mint @ 0x14d6 (U-C pubdef re-pin)
        DB 000h, 000h, 000h, 000h, 0dch, 0ffh, 000h, 000h, 005h, 000h ; 0x14d6
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x14e0; st5@0x14ea (21,0x14c8) RAW/DEBT
FN14ec:
@Op21_14ec$qnv:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x14ec
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h ; 0x14f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x14f9 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0b8h                                  ; 0x14fe
        DB 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                ; 0x1500; st2@0x1500 (21,0x14c8) RAW/DEBT; st5@0x1503 (21,0x14d6) RAW/DEBT
        CALL    FAR PTR @Op40_0000$qnv                 ; 0x1505 9a +st3 -> (40,0x0000) EMITTED
        DB 06ah, 013h                                  ; 0x150a
        CALL    FAR PTR @Op1_415e$qnv                  ; 0x150c 9a +st3 -> (1,0x415e) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 00bh, 0c2h, 074h, 01ah, 0c7h, 046h ; 0x1511
        DB 0e8h, 00eh, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x1520; e8 -> 0x1531 intra-cell
        CALL    FAR PTR @Op10_0000$qnv                 ; 0x1529 9a +st3 -> (10,0x0000) EMITTED
        DB 083h, 0c4h                                  ; 0x152e
        DB 004h, 0c7h, 046h, 0e8h, 006h, 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 016h ; 0x1530; e8 -> 0x153c intra-cell
        DB 04eh, 063h, 0a3h, 04ch, 063h, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0ffh, 036h, 04eh, 063h, 0ffh ; 0x1540; st2@0x1546 (26,0x141c) RAW/DEBT; st5@0x1549 (26,0x141c) RAW/DEBT
        DB 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x1550
        DB 008h, 06ah, 001h, 06ah, 003h, 01eh, 068h, 0a0h, 00eh ; 0x1560
        CALL    FAR PTR @Op17_0a15$qnv                 ; 0x1569 9a +st3 -> (17,0x0a15) EMITTED
        DB 083h, 0c4h                                  ; 0x156e
        DB 008h, 08bh, 0f0h, 08ch, 01eh, 04ah, 063h, 0c7h, 006h, 048h, 063h, 0a0h, 00eh, 083h, 0feh, 0ffh ; 0x1570
        DB 074h, 01ch, 06ah, 001h, 06ah, 003h, 01eh, 068h, 066h, 00eh ; 0x1580
        CALL    FAR PTR @Op17_0a79$qnv                 ; 0x158a 9a +st3 -> (17,0x0a79) EMITTED
        DB 083h                                        ; 0x158f
        DB 0c4h, 008h, 08bh, 0f0h, 08ch, 01eh, 04ah, 063h, 0c7h, 006h, 048h, 063h, 070h, 00eh, 08bh, 0c6h ; 0x1590
        DB 08bh, 056h, 0dch, 036h, 089h, 016h, 014h, 000h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x15a0
FN15b0:
@Op21_15b0$qnv:                          ; = FN15B0 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x15b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15bc 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh ; 0x15c1
        DB 026h, 0ffh, 05fh, 00ch, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh ; 0x15d0
FN15db:
@Op21_15db$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x15db
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x15e0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x15e7 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 006h, 0ffh                      ; 0x15ec
        DB 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x15f0
        DB 05fh, 010h, 083h, 0c4h, 006h, 01fh, 05dh, 04dh, 0cbh ; 0x1600
FN1609:
@Op21_1609$qnv:                          ; = FN1609 (the SEG21C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x1609
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x1610
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1615 9a +st3 -> (1,0x41cb) EMITTED
        DB 08ah, 046h, 00ah, 050h, 0ffh, 076h          ; 0x161a
        DB 008h, 0ffh, 076h, 006h, 0ffh, 036h, 04eh, 063h, 0ffh, 036h, 04ch, 063h, 0c4h, 01eh, 04ch, 063h ; 0x1620
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh, 0cbh ; 0x1630

; DEBT rows:
;   0x1275 st3 -> (21,0x1285)
;   0x12a9 st3 -> (21,0x1315)
;   0x12b9 st3 -> (21,0x1315)
;   0x12c1 st3 -> (18,0x18ea)
;   0x12c5 st3 -> (18,0x15e2)
;   0x12c9 st3 -> (18,0x15f7)
;   0x12cd st3 -> (18,0x160c)
;   0x12d1 st3 -> (18,0x1621)
;   0x12d5 st3 -> (18,0x1636)
;   0x12d9 st3 -> (18,0x164b)
;   0x12dd st3 -> (18,0x1660)
;   0x12e1 st3 -> (18,0x1675)
;   0x12e5 st3 -> (18,0x168c)
;   0x12e9 st3 -> (18,0x16a1)
;   0x12ed st3 -> (18,0x16d8)
;   0x12f1 st3 -> (18,0x1700)
;   0x12f5 st3 -> (18,0x1728)
;   0x12f9 st3 -> (18,0x1750)
;   0x12fd st3 -> (18,0x1796)
;   0x1301 st3 -> (18,0x17cf)
;   0x1305 st3 -> (18,0x1808)
;   0x1309 st3 -> (18,0x1828)
;   0x130d st3 -> (18,0x184b)
;   0x1311 st3 -> (18,0x186c)
;   0x1339 st3 -> (18,0x1948)
;   0x1349 st3 -> (21,0x1285)
;   0x1351 st3 -> (18,0x0105)
;   0x1355 st3 -> (18,0x013e)
;   0x1359 st3 -> (18,0x01e6)
;   0x135d st3 -> (18,0x03fd)
;   0x1361 st3 -> (18,0x0448)
;   0x1365 st3 -> (18,0x04a4)
;   0x1369 st3 -> (18,0x04b9)
;   0x136d st3 -> (18,0x045d)
;   0x1371 st3 -> (18,0x04ce)
;   0x1375 st3 -> (18,0x051e)
;   0x1379 st3 -> (18,0x16a1)
;   0x137d st3 -> (18,0x16d8)
;   0x1381 st3 -> (18,0x1700)
;   0x1385 st3 -> (18,0x1728)
;   0x1389 st3 -> (18,0x1750)
;   0x138d st3 -> (18,0x1796)
;   0x1391 st3 -> (18,0x17cf)
;   0x1395 st3 -> (18,0x1808)
;   0x1399 st3 -> (18,0x0533)
;   0x139d st3 -> (18,0x0574)
;   0x13a1 st3 -> (18,0x069d)
;   0x13a5 st3 -> (18,0x05d5)
;   0x13a9 st3 -> (18,0x060c)
;   0x14c8 st3 -> (21,0x1d5c)
;   0x14ea st5 -> (21,0x14c8)
;   0x1500 st2 -> (21,0x14c8)
;   0x1503 st5 -> (21,0x14d6)
;   0x1546 st2 -> (26,0x141c)
;   0x1549 st5 -> (26,0x141c)

SEG21C  ENDS
        END
