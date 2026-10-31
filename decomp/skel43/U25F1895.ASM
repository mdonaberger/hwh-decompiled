; U25F1895.ASM - UNLOCK.EXE ord-3 cell [0x125f,0x1895) (1590 B of 11255; seg 3 gid 0x1010, module_utility (api band)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 11,255; fixup tables IDENTICAL (359/359); data differs at 124 B in 37 clusters of the per-binary DGROUP-immediate class (
;         [0x0074,0x0076) [0x0081,0x0087) [0x00aa,0x00b8) [0x00c1,0x00c7)
;         [0x00de,0x00e0) [0x00fa,0x00fc) [0x0116,0x0118) [0x0125,0x0127)
;         [0x036a,0x036c) [0x1060,0x106a) [0x110e,0x1110) [0x1125,0x1127)
;         [0x2476,0x2478) [0x2487,0x2489) [0x250f,0x2518) [0x25a4,0x25a6)
;         [0x2601,0x2617) [0x261f,0x262d) [0x2635,0x2637) [0x2646,0x2648)
;         [0x2657,0x2659) [0x2693,0x26b7) [0x26bf,0x26c1) [0x2924,0x2926)
;         [0x2946,0x2948) [0x2971,0x2973) [0x299c,0x299e) [0x2a3a,0x2a42)
;         [0x2a76,0x2a7e) [0x2aa3,0x2aa5) [0x2abf,0x2ac1) [0x2afb,0x2afd)
;         [0x2b37,0x2b4f) [0x2b8d,0x2b8f) [0x2b97,0x2b99) [0x2bd0,0x2bd2)
;         [0x2be1,0x2be3)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 54 fns (1E-class) 5,558 B + 34 runs 5,697 B = 11,255 checksum-true (both binaries, identical span tables); 359 fixups by-tgt 1:70 21:1 3:4 IMP:284; by-stype st2 2 / st3 309 / st5 48; 309 far-call sites.; 284 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 2482c8fd29fa77a64765bcae968b0165 fixups 52 span 1590 B
; DEBT CLASSES: st3 -> (1,*) CRT x70, (21,*) x1, (IMP,*) x238 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no publics this round); IMP:x284 -> @OpIMP umbrellas (IMPORT#0/#1/#2/#3 band, 4 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x48 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 002-exe-w5): TASM /ml /t; SEG03C group in both EXE RSPs target-offset order (this chain slots between the shrunk S43PA2 pad (now SEG02C only) and the new S43PA2B pad (SEG04C..SEG06C); DEF ordinal 3 by first appearance); BYTE SEGDEF at the 0x125f start; mints 0 (zero standing scaffolds - zero publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 002-exe-w5, org run 20261024-0800, lane ExeW5. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4831$qnv:FAR
        EXTRN   @OpIMP_0001$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR

SEG03C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG03C

FN125f:
        DB 08ch                                        ; 0x125f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 04eh, 000h ; 0x1260
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x126c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 033h, 0ffh, 083h, 07eh, 006h, 000h, 075h, 003h, 0e9h, 0bbh ; 0x1271
        DB 001h, 0ffh, 076h, 006h                      ; 0x1280
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1284 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 0c4h    ; 0x1289
        DB 05eh, 0f6h, 026h, 08bh, 047h, 00eh, 089h, 046h, 0f0h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h ; 0x1290
        DB 010h, 066h, 089h, 046h, 0eah, 0ffh, 076h, 006h ; 0x12a0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x12a8 9a +st3 -> IMPORT#2:19 EMITTED
        DB 00bh, 0f6h, 075h                            ; 0x12ad
        DB 03fh, 08bh, 046h, 0f0h, 089h, 046h, 0eeh, 066h, 083h, 07eh, 00ah, 002h, 075h, 006h, 083h, 07eh ; 0x12b0
        DB 0eeh, 004h, 074h, 014h, 066h, 083h, 07eh, 00ah, 001h, 075h, 006h, 083h, 07eh, 0eeh, 008h, 074h ; 0x12c0
        DB 007h, 066h, 083h, 07eh, 00ah, 000h, 075h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e6h ; 0x12d0
        DB 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 08ch, 000h ; 0x12e0
        DB 083h, 0feh, 001h, 075h, 009h, 066h, 083h, 07eh, 00ah, 000h, 075h, 002h, 0ebh, 066h, 083h, 0feh ; 0x12f0
        DB 004h, 075h, 028h, 089h, 076h, 0eeh, 066h, 083h, 07eh, 00ah, 000h, 074h, 007h, 066h, 083h, 07eh ; 0x1300
        DB 00ah, 002h, 075h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e6h, 0ebh, 00bh, 033h, 0c0h ; 0x1310
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 051h, 083h, 0feh, 008h, 075h, 028h ; 0x1320
        DB 089h, 076h, 0eeh, 066h, 083h, 07eh, 00ah, 000h, 074h, 007h, 066h, 083h, 07eh, 00ah, 001h, 075h ; 0x1330
        DB 00ah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0e6h, 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh ; 0x1340
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 024h, 083h, 0feh, 018h, 075h, 014h, 066h, 083h, 07eh ; 0x1350
        DB 00ah, 000h, 075h, 00dh, 089h, 076h, 0eeh, 066h, 0c7h, 046h, 0e6h, 000h, 000h, 000h, 000h, 0ebh ; 0x1360
        DB 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 006h, 00eh ; 0x1370
        DB 0e8h, 017h, 0f7h, 083h, 0c4h, 002h, 089h, 046h, 0f4h, 083h, 07eh, 0f4h, 000h, 075h, 003h, 0e9h ; 0x1380; e8 -> 0x0a9a cross-cell
        DB 0aah, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 006h, 00eh, 0e8h, 0c3h, 0f8h, 083h, 0c4h, 004h, 089h ; 0x1390; e8 -> 0x0c5f cross-cell
        DB 046h, 0fah, 083h, 07eh, 0fah, 000h, 075h, 013h, 0ffh, 076h, 0f4h ; 0x13a0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x13ab 9a +st3 -> IMPORT#1:69 EMITTED
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 0fah, 06ah, 00eh ; 0x13b0
        DB 016h, 08dh, 046h, 0d8h, 050h                ; 0x13c0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x13c5 9a +st3 -> IMPORT#1:82 EMITTED
        DB 066h, 0c7h, 046h, 0b0h, 028h, 000h          ; 0x13ca
        DB 000h, 000h, 066h, 00fh, 0bfh, 046h, 0dah, 066h, 089h, 046h, 0b4h, 066h, 00fh, 0bfh, 046h, 0dch ; 0x13d0
        DB 066h, 089h, 046h, 0b8h, 0c7h, 046h, 0bch, 001h, 000h, 08bh, 046h, 0eeh, 089h, 046h, 0beh, 066h ; 0x13e0
        DB 08bh, 046h, 0e6h, 066h, 089h, 046h, 0c0h, 066h, 0c7h, 046h, 0c4h, 000h, 000h, 000h, 000h, 066h ; 0x13f0
        DB 0c7h, 046h, 0c8h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 066h ; 0x1400
        DB 0c7h, 046h, 0d0h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d4h, 000h, 000h, 000h, 000h, 0ffh ; 0x1410
        DB 076h, 0fah, 08dh, 046h, 0b0h, 08ch, 0d2h, 0b9h, 028h, 000h ; 0x1420
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x142a 9a +st3 -> (1,0x4831) EMITTED
        DB 00eh                                        ; 0x142f
        DB 0e8h, 0fdh, 0fch, 083h, 0c4h, 02ah, 08bh, 0f8h, 00bh, 0ffh, 075h, 00bh, 033h, 0c0h, 05fh, 05eh ; 0x1430; e8 -> 0x1130 cross-cell
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 057h ; 0x1440
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1448 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h, 0f8h                            ; 0x144d
        DB 089h, 046h, 0f6h, 06ah, 000h                ; 0x1450
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1455 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch          ; 0x145a
        DB 0ffh, 076h, 0f4h, 06ah, 000h                ; 0x1460
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1465 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0f2h, 0ffh, 076h, 0fch          ; 0x146a
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1470 9a +st3 -> IMPORT#3:283 EMITTED
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 06ah, 000h, 0c4h, 05eh, 0f6h ; 0x1475
        DB 026h, 0ffh, 077h, 008h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 00eh, 0e8h, 033h, 0f5h, 083h, 0c4h ; 0x1480; e8 -> 0x09c1 cross-cell
        DB 004h, 0c4h, 05eh, 0f6h, 08bh, 056h, 0f6h, 026h, 003h, 017h, 003h, 0c2h, 0ffh, 076h, 0f8h, 050h ; 0x1490
        DB 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 06ah, 000h ; 0x14a0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x14a8 9a +st3 -> IMPORT#1:441 EMITTED
        DB 00bh, 0c0h, 075h                            ; 0x14ad
        DB 00eh, 057h                                  ; 0x14b0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x14b2 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x14b7
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x14b8 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0ffh, 0ffh                            ; 0x14bd
        DB 076h, 0fch, 0ffh, 076h, 0f2h, 06ah, 001h    ; 0x14c0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x14c7 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0fch                            ; 0x14cc
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x14cf 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0fch                ; 0x14d4
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x14d9 9a +st3 -> IMPORT#3:68 EMITTED
        DB 00bh, 0ffh                                  ; 0x14de
        DB 074h, 006h, 057h                            ; 0x14e0
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x14e3 9a +st3 -> IMPORT#2:19 EMITTED
        DB 0ffh, 076h, 0fah                            ; 0x14e8
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x14eb 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0ffh, 076h, 0f4h                            ; 0x14f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x14f3 9a +st3 -> IMPORT#1:69 EMITTED
        DB 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh ; 0x14f8
        DB 05dh, 04dh, 0cbh                            ; 0x1500
FN1503:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 044h, 000h ; 0x1503
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1510 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 033h, 0ffh, 0c7h, 046h, 0f6h, 000h ; 0x1515
        DB 000h, 083h, 07eh, 006h, 000h, 075h, 003h, 0e9h, 043h, 001h, 00bh, 0f6h, 075h, 032h, 066h, 08bh ; 0x1520
        DB 046h, 00ah, 066h, 089h, 046h, 0f0h, 066h, 083h, 07eh, 0f0h, 002h, 075h, 007h, 0c7h, 046h, 0f4h ; 0x1530
        DB 004h, 000h, 0ebh, 019h, 066h, 083h, 07eh, 0f0h, 001h, 075h, 007h, 0c7h, 046h, 0f4h, 008h, 000h ; 0x1540
        DB 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 08ch, 000h ; 0x1550
        DB 083h, 0feh, 001h, 075h, 009h, 066h, 083h, 07eh, 00ah, 000h, 075h, 002h, 0ebh, 066h, 083h, 0feh ; 0x1560
        DB 004h, 075h, 028h, 089h, 076h, 0f4h, 066h, 083h, 07eh, 00ah, 000h, 074h, 007h, 066h, 083h, 07eh ; 0x1570
        DB 00ah, 002h, 075h, 00ah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 0ebh, 00bh, 033h, 0c0h ; 0x1580
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 051h, 083h, 0feh, 008h, 075h, 028h ; 0x1590
        DB 089h, 076h, 0f4h, 066h, 083h, 07eh, 00ah, 000h, 074h, 007h, 066h, 083h, 07eh, 00ah, 001h, 075h ; 0x15a0
        DB 00ah, 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0f0h, 0ebh, 00bh, 033h, 0c0h, 05fh, 05eh, 08dh ; 0x15b0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ebh, 024h, 083h, 0feh, 018h, 075h, 014h, 066h, 083h, 07eh ; 0x15c0
        DB 00ah, 000h, 075h, 00dh, 089h, 076h, 0f4h, 066h, 0c7h, 046h, 0f0h, 000h, 000h, 000h, 000h, 0ebh ; 0x15d0
        DB 00bh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 076h, 006h, 06ah ; 0x15e0
        DB 00eh, 016h, 08dh, 046h, 0e2h, 050h          ; 0x15f0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x15f6 9a +st3 -> IMPORT#1:82 EMITTED
        DB 066h, 0c7h, 046h, 0bah, 028h                ; 0x15fb
        DB 000h, 000h, 000h, 066h, 00fh, 0bfh, 046h, 0e4h, 066h, 089h, 046h, 0beh, 066h, 00fh, 0bfh, 046h ; 0x1600
        DB 0e6h, 066h, 089h, 046h, 0c2h, 0c7h, 046h, 0c6h, 001h, 000h, 08bh, 046h, 0f4h, 089h, 046h, 0c8h ; 0x1610
        DB 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0cah, 066h, 0c7h, 046h, 0ceh, 000h, 000h, 000h, 000h ; 0x1620
        DB 066h, 0c7h, 046h, 0d2h, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0d6h, 000h, 000h, 000h, 000h ; 0x1630
        DB 066h, 0c7h, 046h, 0dah, 000h, 000h, 000h, 000h, 066h, 0c7h, 046h, 0deh, 000h, 000h, 000h, 000h ; 0x1640
        DB 0ffh, 076h, 006h, 08dh, 046h, 0bah, 08ch, 0d2h, 0b9h, 028h, 000h ; 0x1650
        CALL    FAR PTR @Op1_4831$qnv                  ; 0x165b 9a +st3 -> (1,0x4831) EMITTED
        DB 00eh, 0e8h, 0cch, 0fah, 083h, 0c4h, 02ah, 08bh, 0f8h, 00bh, 0ffh, 075h, 00bh, 033h, 0c0h, 05fh ; 0x1660; e8 -> 0x1130 cross-cell
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 057h ; 0x1670
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1679 9a +st3 -> IMPORT#2:18 EMITTED
        DB 089h, 056h                                  ; 0x167e
        DB 0fah, 089h, 046h, 0f8h, 083h, 07eh, 00eh, 000h, 074h, 022h, 06ah, 000h ; 0x1680
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x168c 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch, 0ffh, 076h, 00eh, 06ah, 000h ; 0x1691
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x169c 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0f6h, 0ffh, 076h, 0fch          ; 0x16a1
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x16a7 9a +st3 -> IMPORT#3:283 EMITTED
        DB 0ffh, 076h, 0fch, 0ffh                      ; 0x16ac
        DB 076h, 006h, 06ah, 000h, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 008h, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x16b0
        DB 0f8h, 00eh, 0e8h, 0fch, 0f2h, 083h, 0c4h, 004h, 0c4h, 05eh, 0f8h, 08bh, 056h, 0f8h, 026h, 003h ; 0x16c0; e8 -> 0x09c1 cross-cell
        DB 017h, 003h, 0c2h, 0ffh, 076h, 0fah, 050h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 06ah, 000h ; 0x16d0
        CALL    FAR PTR @OpIMP_0001$qnv                ; 0x16df 9a +st3 -> IMPORT#1:441 EMITTED
        DB 00bh, 0c0h, 075h, 00eh, 057h                ; 0x16e4
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x16e9 9a +st3 -> IMPORT#2:19 EMITTED
        DB 057h                                        ; 0x16ee
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x16ef 9a +st3 -> IMPORT#2:17 EMITTED
        DB 033h, 0ffh, 083h, 07eh, 0f6h, 000h, 074h, 01fh, 0ffh, 076h, 0fch, 0ffh ; 0x16f4
        DB 076h, 0f6h, 06ah, 001h                      ; 0x1700
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1704 9a +st3 -> IMPORT#3:282 EMITTED
        DB 0ffh, 076h, 0fch                            ; 0x1709
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x170c 9a +st3 -> IMPORT#3:283 EMITTED
        DB 06ah, 000h, 0ffh, 076h, 0fch                ; 0x1711
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1716 9a +st3 -> IMPORT#3:68 EMITTED
        DB 00bh, 0ffh, 074h, 006h, 057h                ; 0x171b
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1720 9a +st3 -> IMPORT#2:19 EMITTED
        DB 08bh, 0c7h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1725
FN1730:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 08ah, 000h ; 0x1730
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x173d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 06ah, 000h, 066h, 068h, 002h, 07fh, 000h, 000h ; 0x1742
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x174b 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x1750
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1751 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 074h ; 0x1756
        DB 0ffh, 050h, 06ah, 000h                      ; 0x1760
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1764 9a +st3 -> IMPORT#2:74 EMITTED
        DB 08bh, 0f0h, 03dh, 0ffh, 0ffh, 074h, 032h    ; 0x1769
        DB 056h, 090h, 00eh, 0e8h, 0c6h, 002h, 083h, 0c4h, 002h, 089h, 046h, 0fch, 056h ; 0x1770; e8 -> 0x1a3c cross-cell
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x177d 9a +st3 -> IMPORT#2:81 EMITTED
        DB 06ah, 000h, 066h, 068h, 000h, 07fh, 000h, 000h ; 0x1782
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x178a 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x178f
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1790 9a +st3 -> IMPORT#3:69 EMITTED
        DB 08bh, 046h, 0fch, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1795
        DB 0ebh, 01eh, 06ah, 013h, 00eh, 0e8h, 0aah, 0e8h, 083h, 0c4h, 002h, 06ah, 000h, 066h, 068h, 000h ; 0x17a0; e8 -> 0x0052 cross-cell; e8 -> 0x-23d3 cross-cell
        DB 07fh, 000h, 000h                            ; 0x17b0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x17b3 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x17b8
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x17b9 9a +st3 -> IMPORT#3:69 EMITTED
        DB 033h, 0c0h                                  ; 0x17be
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x17c0
FN17c8:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x17c8
        DB 08eh, 0d8h, 0b8h, 00ah, 000h                ; 0x17d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x17d5 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c7h, 046h, 0fch, 000h          ; 0x17da
        DB 000h, 033h, 0f6h, 066h, 0c7h, 046h, 0f8h, 000h, 000h, 000h, 000h, 033h, 0ffh, 06ah, 000h, 066h ; 0x17e0
        DB 068h, 002h, 07fh, 000h, 000h                ; 0x17f0
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x17f5 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x17fa
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x17fb 9a +st3 -> IMPORT#3:69 EMITTED
        DB 0ffh, 076h, 006h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 066h, 068h, 0c8h, 001h, 000h, 000h ; 0x1800
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x180f 9a +st3 -> IMPORT#2:60 EMITTED
        DB 08bh, 0f8h, 00bh, 0ffh, 074h, 02ah, 0ffh, 076h, 006h, 057h ; 0x1814
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x181e 9a +st3 -> IMPORT#2:61 EMITTED
        DB 08bh, 0f0h, 0ffh, 076h, 006h, 057h          ; 0x1823
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1829 9a +st3 -> IMPORT#2:65 EMITTED
        DB 089h, 056h                                  ; 0x182e
        DB 0f6h, 089h, 046h, 0f4h, 00bh, 0f6h, 074h, 00ch, 056h ; 0x1830
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1839 9a +st3 -> IMPORT#2:62 EMITTED
        DB 089h, 056h                                  ; 0x183e
        DB 0fah, 089h, 046h, 0f8h, 08bh, 046h, 0f8h, 00bh, 046h, 0fah, 074h, 017h, 066h, 0ffh, 076h, 0f4h ; 0x1840
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 090h, 00eh, 0e8h, 027h, 004h, 083h, 0c4h, 008h, 089h, 046h ; 0x1850; e8 -> 0x1c82 cross-cell
        DB 0fch, 0ebh, 009h, 06ah, 013h, 00eh, 0e8h, 0e9h, 0e7h, 083h, 0c4h, 002h, 00bh, 0f6h, 074h, 006h ; 0x1860; e8 -> 0x0052 cross-cell
        DB 056h                                        ; 0x1870
        CALL    FAR PTR @OpIMP_0002$qnv                ; 0x1871 9a +st3 -> IMPORT#2:63 EMITTED
        DB 06ah, 000h, 066h, 068h, 000h, 07fh, 000h, 000h ; 0x1876
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x187e 9a +st3 -> IMPORT#3:173 EMITTED
        DB 050h                                        ; 0x1883
        CALL    FAR PTR @OpIMP_0003$qnv                ; 0x1884 9a +st3 -> IMPORT#3:69 EMITTED
        DB 08bh, 046h, 0fch, 05fh, 05eh, 08dh, 066h    ; 0x1889
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x1890

SEG03C  ENDS
        END
