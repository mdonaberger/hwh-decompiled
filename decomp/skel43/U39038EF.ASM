; U39038EF.ASM - UNLOCK.EXE ord-20 cell [0x3390,0x38ef) (1375 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
; NEAR TWIN (re-measured this round, the exe_twin.py law): equal len 16,267; fixup tables IDENTICAL (420/420); data differs at 294 B in 126 clusters of the per-binary DGROUP-immediate class (
;         [0x0034,0x003a) [0x0045,0x005a) [0x007b,0x0084) [0x009e,0x00a0)
;         [0x00b3,0x00b5) [0x00d8,0x00da) [0x0122,0x0124) [0x012c,0x012e)
;         [0x013a,0x013c) [0x03d7,0x03e9) [0x03f7,0x03f9) [0x0424,0x042a)
;         [0x0434,0x0436) [0x0446,0x044d) [0x0490,0x0495) [0x04ab,0x04ad)
;         [0x04f5,0x04f7) [0x06b8,0x06ba) [0x0b3f,0x0b41) [0x0c2e,0x0c37)
;         [0x0d6c,0x0d71) [0x0d99,0x0d9b) [0x0f6a,0x0f6c) [0x0f8c,0x0f9e)
;         [0x0fa7,0x0fb1) [0x0fbc,0x0fbe) [0x0fc6,0x0fc8) [0x1013,0x1015)
;         [0x1273,0x1275) [0x128e,0x1290) [0x129a,0x129c) [0x12ae,0x12b0)
;         [0x12bb,0x12bd) [0x12cd,0x12cf) [0x12e2,0x12e4) [0x12ee,0x12f0)
;         [0x130f,0x1315) [0x134c,0x134e) [0x135e,0x1360) [0x1398,0x139a)
;         [0x13bb,0x13bd) [0x13d5,0x13d7) [0x13ef,0x13f1) [0x1401,0x1403)
;         [0x1413,0x1415) [0x1425,0x1427) [0x1446,0x1448) [0x1487,0x1489)
;         [0x14a3,0x14a5) [0x14b7,0x14b9) [0x14e5,0x14e7) [0x14f2,0x14f4)
;         [0x14fe,0x1500) [0x1512,0x1514) [0x1533,0x1535) [0x1583,0x1585)
;         [0x15b1,0x15b3) [0x15e3,0x15e5) [0x1616,0x1618) [0x17da,0x17dc)
;         [0x1810,0x1812) [0x1825,0x1827) [0x1c25,0x1c27) [0x1c99,0x1c9b)
;         [0x2644,0x2646) [0x2662,0x2664) [0x267a,0x267c) [0x2698,0x269a)
;         [0x26b6,0x26b8) [0x26d4,0x26d6) [0x26fb,0x26fd) [0x271b,0x271d)
;         [0x273a,0x273c) [0x2746,0x274e) [0x2759,0x275f) [0x27c8,0x27ca)
;         [0x27fc,0x27fe) [0x2806,0x2808) [0x2810,0x2812) [0x281a,0x281c)
;         [0x2826,0x2828) [0x2941,0x2943) [0x2966,0x2970) [0x2989,0x298b)
;         [0x299a,0x299c) [0x29a5,0x29a7) [0x29b2,0x29b4) [0x29bd,0x29c7)
;         [0x29d2,0x29d4) [0x29dc,0x29de) [0x29e7,0x29e9) [0x29f4,0x29f6)
;         [0x2a22,0x2a24) [0x2a39,0x2a3b) [0x2a48,0x2a4a) [0x2a58,0x2a5a)
;         [0x2a73,0x2a75) [0x2a84,0x2a86) [0x2a93,0x2a95) [0x2adc,0x2ade)
;         [0x2b39,0x2b3b) [0x2b44,0x2b46) [0x2b54,0x2b56) [0x2ba3,0x2ba5)
;         [0x2bce,0x2bd0) [0x2bed,0x2bef) [0x2c37,0x2c39) [0x2c46,0x2c48)
;         [0x2c60,0x2c62) [0x2c6f,0x2c71) [0x2c9e,0x2ca0) [0x2cad,0x2caf)
;         [0x2ccf,0x2cd1) [0x2cde,0x2ce0) [0x2d01,0x2d03) [0x2d10,0x2d12)
;         [0x2d47,0x2d49) [0x2d58,0x2d5a) [0x2d77,0x2d79) [0x2d9f,0x2da1)
;         [0x2db1,0x2db3) [0x2dc1,0x2dc3) [0x2deb,0x2ded) [0x2e08,0x2e0a)
;         [0x2e17,0x2e19) [0x3a2d,0x3a2f)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 117 fns (1E-class) 15,655 B + 9 runs 612 B = 16,267 checksum-true (both binaries, identical span tables); 420 fixups by-tgt 1:150 11:2 20:2 22:7 32:3 36:7 37:14 38:22 4:1 IMP:212; by-stype st2 1 / st3 378 / st5 41; 378 far-call sites.; 212 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 fd141c6394416ebce2b92a4b2680b50b fixups 69 span 1375 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); WORD SEGDEF at the 0x3390 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

FP      MACRO   s1,b1,b2,b3,b4,b5,b6
        DB      b1
        IFNB    <b2>
        DB      b2
        ENDIF
        IFNB    <b3>
        DB      b3
        ENDIF
        IFNB    <b4>
        DB      b4
        ENDIF
        IFNB    <b5>
        DB      b5
        ENDIF
        IFNB    <b6>
        DB      b6
        ENDIF
        ENDM
        EXTRN   @Op1_11dd$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op36_0c32$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   @Op36_10f5$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR
        EXTRN   BITBLT:FAR
        EXTRN   CREATEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEDC:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETBITMAPBITS:FAR
        EXTRN   GETDEVICECAPS:FAR
        EXTRN   REALIZEPALETTE:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SELECTPALETTE:FAR
        EXTRN   SETVIEWPORTORGEX:FAR
        EXTRN   STRETCHDIBITS:FAR

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN3390:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 01ch, 000h ; 0x3390
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x339d 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0c7h, 046h, 0fah, 000h, 000h, 000h, 000h, 0c4h, 05eh, 00eh, 026h ; 0x33a2
        DB 08bh, 047h, 006h, 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 089h, 046h, 0f8h, 0c4h, 05eh, 00eh ; 0x33b0
        DB 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 089h, 046h, 0f6h, 08bh, 046h, 0f8h ; 0x33c0
        DB 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 089h ; 0x33d0
        DB 046h, 0f4h, 066h, 00fh, 0bfh, 046h, 0f4h, 066h, 00fh, 0bfh, 056h, 0f6h, 066h, 00fh, 0afh, 0c2h ; 0x33e0
        DB 066h, 089h, 046h, 0f0h, 0ffh, 076h, 006h    ; 0x33f0
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x33f7 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f8h, 00bh, 0ffh                      ; 0x33fc
        DB 00fh, 084h, 007h, 002h, 057h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h, 0c4h ; 0x3400
        DB 05eh, 00eh, 026h, 08bh, 007h, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x3410
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x341b 9a +st3 -> IMPORT#1:480 EMITTED
        DB 057h, 0ffh, 076h, 00ch, 06ah, 000h          ; 0x3420
        CALL    FAR PTR SELECTPALETTE                ; 0x3426 9a +st3 -> IMPORT#3:282 EMITTED
        DB 057h                                        ; 0x342b
        CALL    FAR PTR REALIZEPALETTE                ; 0x342c 9a +st3 -> IMPORT#3:283 EMITTED
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 007h, 089h, 046h, 0ech, 066h, 00fh, 0bfh, 046h, 0f4h, 066h ; 0x3431
        DB 00fh, 0bfh, 056h, 0f6h, 066h, 00fh, 0afh, 0c2h, 066h, 03dh, 000h, 000h, 001h, 000h, 00fh, 08eh ; 0x3440
        DB 021h, 001h, 066h, 00fh, 0bfh, 05eh, 0f4h, 066h, 0b8h, 000h, 000h, 001h, 000h, 066h, 099h, 066h ; 0x3450
        DB 0f7h, 0fbh, 08bh, 0f0h, 0ffh, 076h, 0f4h, 056h, 06ah, 001h, 06ah, 008h, 066h, 06ah, 000h ; 0x3460
        CALL    FAR PTR CREATEBITMAP                ; 0x346f 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0eeh, 083h, 07eh, 0eeh, 000h, 00fh, 084h, 0f1h, 000h, 066h ; 0x3474
        DB 0ffh, 076h, 0f0h                            ; 0x3480
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x3483 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h ; 0x3488
        DB 0fah, 066h, 083h, 07eh, 0fah, 000h, 00fh, 084h, 0ceh, 000h, 066h, 08bh, 046h, 0fah, 066h, 089h ; 0x3490
        DB 046h, 0e8h, 0e9h, 0bbh, 000h, 03bh, 076h, 0f6h, 07eh, 01eh, 08bh, 076h, 0f6h, 0ffh, 076h, 0eeh ; 0x34a0; e8 -> 0x-f73 cross-cell
        CALL    FAR PTR DELETEOBJECT                ; 0x34b0 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0ffh, 076h, 0f4h, 056h, 06ah, 001h, 06ah, 008h, 066h, 06ah, 000h ; 0x34b5
        CALL    FAR PTR CREATEBITMAP                ; 0x34c0 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0eeh, 057h, 0ffh, 076h, 0eeh    ; 0x34c5
        CALL    FAR PTR SELECTOBJECT                ; 0x34cc 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0e2h, 066h, 00fh, 0bfh, 046h, 0f4h, 066h, 00fh, 0bfh, 0d6h, 066h, 00fh, 0afh ; 0x34d1
        DB 0c2h, 066h, 089h, 046h, 0e4h, 057h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0ffh, 076h, 0ech ; 0x34e0
        DB 0ffh, 076h, 0f8h, 056h, 0ffh, 076h, 006h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0ffh, 076h ; 0x34f0
        DB 0ech, 066h, 068h, 020h, 000h, 0cch, 000h    ; 0x3500
        CALL    FAR PTR BITBLT                ; 0x3507 9a +st3 -> IMPORT#1:34 EMITTED
        DB 057h, 0ffh, 076h, 0e2h                      ; 0x350c
        CALL    FAR PTR SELECTOBJECT                ; 0x3510 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0ffh, 076h, 0eeh, 066h, 0ffh, 076h, 0e4h, 0ffh, 076h, 0eah, 0ffh ; 0x3515
        DB 076h, 0e8h                                  ; 0x3520; e8 -> 0x34be intra-cell
        CALL    FAR PTR GETBITMAPBITS                ; 0x3522 9a +st3 -> IMPORT#1:74 EMITTED
        DB 001h, 076h, 0ech, 029h, 076h, 0f6h, 08bh, 046h, 0e6h ; 0x3527
        DB 08bh, 056h, 0e4h, 003h, 056h, 0e8h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h ; 0x3530; e8 -> 0x354d intra-cell; st5@0x353a IMPORT#2:113 RAW/DEBT
        DB 0eah, 089h, 046h, 0eah, 089h, 056h, 0e8h, 057h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h ; 0x3540; e8 -> 0x-660 cross-cell
        DB 0d8h, 050h, 08bh, 046h, 0ech, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x3550
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x355b 9a +st3 -> IMPORT#1:480 EMITTED
        DB 083h, 07eh, 0f6h, 000h, 00fh, 08fh, 03dh, 0ffh, 0ffh, 076h, 0eeh ; 0x3560
        CALL    FAR PTR DELETEOBJECT                ; 0x356b 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0e9h, 092h, 000h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f6h, 06ah, 001h, 06ah, 008h, 066h, 06ah, 000h ; 0x3570
        CALL    FAR PTR CREATEBITMAP                ; 0x3580 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0eeh, 083h, 07eh, 0eeh, 000h, 074h, 077h, 057h, 0ffh ; 0x3585
        DB 076h, 0eeh                                  ; 0x3590
        CALL    FAR PTR SELECTOBJECT                ; 0x3592 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0eah, 057h, 0c4h, 05eh, 00eh, 026h, 0ffh ; 0x3597
        DB 077h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x35a0
        DB 006h, 0c4h, 05eh, 00eh, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 00eh, 026h, 0ffh, 037h, 066h, 068h ; 0x35b0
        DB 020h, 000h, 0cch, 000h                      ; 0x35c0
        CALL    FAR PTR BITBLT                ; 0x35c4 9a +st3 -> IMPORT#1:34 EMITTED
        DB 057h, 0ffh, 076h, 0eah                      ; 0x35c9
        CALL    FAR PTR SELECTOBJECT                ; 0x35cd 9a +st3 -> IMPORT#1:45 EMITTED
        DB 066h, 0ffh, 076h, 0f0h                      ; 0x35d2
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x35d6 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h                ; 0x35db
        DB 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 012h, 0ffh, 076h, 0eeh, 066h, 0ffh ; 0x35e0
        DB 076h, 0f0h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x35f0
        CALL    FAR PTR GETBITMAPBITS                ; 0x35f8 9a +st3 -> IMPORT#1:74 EMITTED
        DB 0ffh, 076h, 0eeh                            ; 0x35fd
        CALL    FAR PTR DELETEOBJECT                ; 0x3600 9a +st3 -> IMPORT#1:69 EMITTED
        DB 057h                                        ; 0x3605
        CALL    FAR PTR DELETEOBJECT                ; 0x3606 9a +st3 -> IMPORT#1:69 EMITTED
        DB 08bh, 056h, 0fch, 08bh, 046h                ; 0x360b
        DB 0fah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3610
FN361a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x361a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 04ah, 004h    ; 0x3620
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3627 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh                      ; 0x362c
        DB 00ch, 0ffh, 076h, 00eh, 057h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 046h, 0f4h, 050h ; 0x3630
        CALL    FAR PTR @Op36_0c32$qnv                 ; 0x363e 9a +st3 -> (36,0x0c32) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 083h, 07eh, 018h, 000h, 074h, 04bh, 016h, 08dh, 046h ; 0x3643
        DB 0ech, 050h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 012h, 0ffh, 076h, 010h ; 0x3650
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x365e 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h, 0c4h, 00ch, 08bh, 046h, 0ech, 089h, 046h, 0e4h, 08bh, 046h, 0eeh, 089h ; 0x3663
        DB 046h, 0e6h, 08bh, 046h, 0f0h, 089h, 046h, 0e8h, 08bh, 046h, 0f2h, 089h, 046h, 0eah, 016h, 08dh ; 0x3670; e8 -> 0x7d05 cross-cell
        DB 046h, 0f4h, 050h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 016h, 08dh, 046h, 0e4h, 050h ; 0x3680
        CALL    FAR PTR @Op36_10f5$qnv                 ; 0x368e 9a +st3 -> (36,0x10f5) EMITTED
        DB 083h, 0c4h, 00ch, 0ebh, 02bh, 08dh, 046h, 0ech, 016h, 050h, 0ffh, 076h, 012h ; 0x3693
        DB 0ffh, 076h, 010h, 0b9h, 008h, 000h          ; 0x36a0
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x36a6 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 046h, 0f4h, 089h, 046h                ; 0x36ab
        DB 0e4h, 08bh, 046h, 0f6h, 089h, 046h, 0e6h, 08bh, 046h, 0f8h, 089h, 046h, 0e8h, 08bh, 046h, 0fah ; 0x36b0; e8 -> 0x7d4a cross-cell
        DB 089h, 046h, 0eah, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh, 089h, 046h, 0fch, 08bh, 046h, 0f0h, 02bh ; 0x36c0
        DB 046h, 0ech, 08bh, 0f0h, 083h, 07eh, 0fch, 000h, 00fh, 08eh, 0a3h, 000h, 00bh, 0f6h, 00fh, 08eh ; 0x36d0
        DB 09dh, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 066h, 00fh, 0bfh, 046h, 00eh, 066h, 050h, 066h ; 0x36e0
        DB 00fh, 0bfh, 0c7h, 066h, 050h, 016h, 08dh, 086h, 0b4h, 0fbh, 050h, 00eh, 0e8h, 033h, 0f8h, 083h ; 0x36f0; e8 -> 0x2f32 cross-cell
        DB 0c4h, 010h, 0c6h, 046h, 0e2h, 000h, 0c6h, 046h, 0e1h, 000h, 0c6h, 046h, 0e0h, 000h, 066h, 08bh ; 0x3700
        DB 046h, 0e0h, 066h, 089h, 086h, 0dch, 0fbh, 0c6h, 046h, 0e2h, 0ffh, 0c6h, 046h, 0e1h, 0ffh, 0c6h ; 0x3710
        DB 046h, 0e0h, 0ffh, 066h, 08bh, 046h, 0e0h, 066h, 089h, 046h, 0d8h, 0ffh, 076h, 006h, 0ffh, 076h ; 0x3720
        DB 0eeh, 080h, 07eh, 01ch, 000h, 074h, 005h, 08bh, 046h, 0f0h, 0ebh, 003h, 08bh, 046h, 0ech, 050h ; 0x3730
        DB 0ffh, 076h, 0fch, 080h, 07eh, 01ch, 000h, 074h, 006h, 08bh, 0c6h, 0f7h, 0d8h, 0ebh, 002h, 08bh ; 0x3740
        DB 0c6h, 050h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 08bh, 046h, 0eah, 02bh, 046h, 0e6h, 050h, 08bh ; 0x3750
        DB 046h, 0e8h, 02bh, 046h, 0e4h, 050h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 016h, 08dh, 086h, 0b4h ; 0x3760; e8 -> 0x7d8f cross-cell
        DB 0fbh, 050h, 06ah, 000h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x3770
        CALL    FAR PTR STRETCHDIBITS                ; 0x377a 9a +st3 -> IMPORT#1:439 EMITTED
        DB 05fh                                        ; 0x377f
        DB 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3780
FN3788:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x3788
        DB 08eh, 0d8h, 0b8h, 032h, 000h                ; 0x3790
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3795 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 056h, 06ah          ; 0x379a
        DB 058h                                        ; 0x37a0
        CALL    FAR PTR GETDEVICECAPS                ; 0x37a1 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0f4h    ; 0x0416 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x37a9 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0f6h   ; 0x37ad x87 hint (XL1628)
        DB 056h, 06ah, 05ah    ; 0x0421 (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh   ; 0x37b4 x87 hint (XL1628)
        CALL    FAR PTR GETDEVICECAPS                ; 0x37b6 9a +st3 -> IMPORT#1:80 EMITTED
        DB 089h, 046h, 0f4h    ; 0x042b (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x37be x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0ech   ; 0x37c2 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0f6h   ; 0x37c6 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 076h, 01eh   ; 0x37ca x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0e4h   ; 0x37ce x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 046h, 0ech   ; 0x37d2 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 076h, 01eh   ; 0x37d6 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0dch   ; 0x37da x87 hint (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 0c4h, 05eh, 010h   ; 0x37de x87 hint (XL1628)
        DB 026h, 08bh, 047h, 002h, 089h, 046h, 0f4h    ; 0x0453 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x37ea x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e4h   ; 0x37ee x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x37f2 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0d6h, 0c4h, 05eh, 010h, 026h, 08bh, 047h ; 0x37f7
        DB 006h, 089h, 046h, 0f4h    ; 0x0470 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x3804 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e4h   ; 0x3808 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x380c 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0dah, 0c4h, 05eh, 010h, 026h, 08bh, 007h, 089h, 046h, 0f4h    ; 0x0481 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x381d x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0dch   ; 0x3821 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x3825 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0d4h, 0c4h, 05eh, 010h          ; 0x382a
        DB 026h, 08bh, 047h, 004h, 089h, 046h, 0f4h    ; 0x04a0 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x3837 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0dch   ; 0x383b x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x383f 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0d8h, 066h, 083h, 07eh, 018h, 000h, 074h, 070h, 0c4h, 05eh ; 0x3844
        DB 018h, 026h, 08bh, 047h, 002h, 089h, 046h, 0f4h    ; 0x04c0 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x3858 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e4h   ; 0x385c x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x3860 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0ceh, 0c4h, 05eh, 018h, 026h, 08bh, 047h, 006h, 089h ; 0x3865
        DB 046h, 0f4h    ; 0x04e0 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x3872 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0e4h   ; 0x3876 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x387a 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h                                        ; 0x387f
        DB 046h, 0d2h, 0c4h, 05eh, 018h, 026h, 08bh, 007h, 089h, 046h, 0f4h    ; 0x04f0 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x388b x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0dch   ; 0x388f x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x3893 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0cch, 0c4h, 05eh, 018h, 026h, 08bh ; 0x3898
        DB 047h, 004h, 089h, 046h, 0f4h    ; 0x0510 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dfh, 046h, 0f4h   ; 0x38a5 x87 hint (XL1628)
        FP      @Op5_0000$qnv  09bh, 0dch, 04eh, 0dch   ; 0x38a9 x87 hint (XL1628)
        CALL    FAR PTR @Op1_11dd$qnv                  ; 0x38ad 9a +st3 -> (1,0x11dd) EMITTED
        DB 089h, 046h, 0d0h, 08dh, 046h, 0cch, 08ch, 056h, 01ah, 089h, 046h, 018h, 08ah, 046h ; 0x38b2
        DB 01ch, 050h, 0ffh, 076h, 01ah, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 014h, 016h, 08dh ; 0x38c0
        DB 046h, 0d4h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 056h ; 0x38d0
        DB 00eh, 0e8h, 036h, 0fdh, 083h, 0c4h, 018h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x38e0; e8 -> 0x361a intra-cell

; DEBT rows:
;   0x353a st5 -> IMPORT#2:113
;   0x37a9 st5 -> IMPORT#2:0
;   0x37ad st5 -> IMPORT#2:0
;   0x37b4 st5 -> IMPORT#3:0
;   0x37be st5 -> IMPORT#2:0
;   0x37c2 st5 -> IMPORT#2:0
;   0x37c6 st5 -> IMPORT#2:0
;   0x37ca st5 -> IMPORT#2:0
;   0x37ce st5 -> IMPORT#2:0
;   0x37d2 st5 -> IMPORT#2:0
;   0x37d6 st5 -> IMPORT#2:0
;   0x37da st5 -> IMPORT#2:0
;   0x37de st5 -> IMPORT#3:0
;   0x37ea st5 -> IMPORT#2:0
;   0x37ee st5 -> IMPORT#2:0
;   0x3804 st5 -> IMPORT#2:0
;   0x3808 st5 -> IMPORT#2:0
;   0x381d st5 -> IMPORT#2:0
;   0x3821 st5 -> IMPORT#2:0
;   0x3837 st5 -> IMPORT#2:0
;   0x383b st5 -> IMPORT#2:0
;   0x3858 st5 -> IMPORT#2:0
;   0x385c st5 -> IMPORT#2:0
;   0x3872 st5 -> IMPORT#2:0
;   0x3876 st5 -> IMPORT#2:0
;   0x388b st5 -> IMPORT#2:0
;   0x388f st5 -> IMPORT#2:0
;   0x38a5 st5 -> IMPORT#2:0
;   0x38a9 st5 -> IMPORT#2:0

SEG20C  ENDS
        END
