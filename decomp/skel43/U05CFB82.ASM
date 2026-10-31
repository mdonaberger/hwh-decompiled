; U05CFB82.ASM - UNLOCK.EXE ord-20 cell [0x05cf,0x0b82) (1459 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 c4ffc52f15985665e34ac1d93f9afa80 fixups 42 span 1459 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x05cf start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op22_06c8$qnv:FAR
        EXTRN   @Op32_0695$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR
        EXTRN   @Op37_162f$qnv:FAR
        EXTRN   @Op37_1f68$qnv:FAR
        EXTRN   @Op38_0060$qnv:FAR
        EXTRN   @Op38_0e85$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op38_0f5f$qnv:FAR
        EXTRN   CREATEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEDC:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   GETACTIVEWINDOW:FAR
        EXTRN   GETDC:FAR
        EXTRN   GETDEVICECAPS:FAR
        EXTRN   REALIZEPALETTE:FAR
        EXTRN   RELEASEDC:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SELECTPALETTE:FAR
        EXTRN   SETWINDOWORGEX:FAR
        EXTRN   UNREALIZEOBJECT:FAR

        PUBLIC  @Op20_05cf$qnv
        PUBLIC  @Op20_0ae1$qnv
        PUBLIC  @Op20_0b24$qnv
SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN05cf:
@Op20_05cf$qnv:
        DB 08ch                                        ; 0x05cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x05d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 074h, 057h    ; 0x05e1
        CALL    FAR PTR GETACTIVEWINDOW                ; 0x05e8 9a +st3 -> IMPORT#3:60 EMITTED
        DB 00bh, 0c0h, 074h                            ; 0x05ed
        DB 04eh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 00ah, 000h, 074h, 044h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x05f0
        DB 077h, 00ah                                  ; 0x0600
        CALL    FAR PTR UNREALIZEOBJECT                ; 0x0602 9a +st3 -> IMPORT#1:150 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh ; 0x0607
        DB 006h, 026h, 0ffh, 077h, 00ah, 06ah, 000h    ; 0x0610
        CALL    FAR PTR SELECTPALETTE                ; 0x0617 9a +st3 -> IMPORT#3:282 EMITTED
        DB 089h, 046h, 0fch, 0c4h                      ; 0x061c
        DB 05eh, 006h, 026h, 083h, 07fh, 018h, 000h, 075h, 00ah, 0c4h, 05eh, 006h, 08bh, 046h, 0fch, 026h ; 0x0620
        DB 089h, 047h, 018h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h ; 0x0630
        CALL    FAR PTR REALIZEPALETTE                ; 0x063a 9a +st3 -> IMPORT#3:283 EMITTED
        DB 08dh                                        ; 0x063f
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0640
FN0646:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0646
        DB 0b8h, 002h, 000h                            ; 0x0650
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0653 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 066h, 083h, 07eh, 00ah, 000h ; 0x0658
        DB 074h, 00dh, 016h, 08dh, 046h, 00ah, 050h    ; 0x0660
        CALL    FAR PTR @Op22_06c8$qnv                 ; 0x0667 9a +st3 -> (22,0x06c8) EMITTED
        DB 083h, 0c4h, 004h, 0c4h                      ; 0x066c
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 006h, 000h, 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x0670
        DB 008h, 026h, 0ffh, 077h, 006h                ; 0x0680
        CALL    FAR PTR @Op37_162f$qnv                 ; 0x0685 9a +st3 -> (37,0x162f) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h          ; 0x068a
        DB 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h, 006h, 066h, 083h, 07eh, 00ah, 000h, 074h, 03dh ; 0x0690
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h, 0b1h, 0fah, 083h, 0c4h, 004h, 088h, 046h, 0fdh ; 0x06a0; e8 -> 0x015b cross-cell
        DB 080h, 07eh, 0fdh, 000h, 074h, 012h, 01eh, 068h, 040h, 05ah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x06b0
        CALL    FAR PTR @Op32_0695$qnv                 ; 0x06c0 9a +st3 -> (32,0x0695) EMITTED
        DB 083h, 0c4h, 008h, 066h, 06ah, 000h, 06ah, 001h, 0ffh, 076h, 00ch ; 0x06c5
        DB 0ffh, 076h, 00ah                            ; 0x06d0
        CALL    FAR PTR @Op37_1f68$qnv                 ; 0x06d3 9a +st3 -> (37,0x1f68) EMITTED
        DB 083h, 0c4h, 00ah, 08bh, 0f0h, 056h, 0ffh, 076h ; 0x06d8
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 077h, 0feh, 083h, 0c4h, 006h, 08bh, 056h, 00ch, 08bh, 046h ; 0x06e0; e8 -> 0x055f cross-cell
        DB 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06f0
FN06f9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x06f9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x0700
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0705 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 0c4h, 05eh          ; 0x070a
        DB 006h, 026h, 089h, 077h, 004h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 002h, 000h, 074h, 013h, 00bh ; 0x0710
        DB 0f6h, 074h, 00fh, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 056h ; 0x0720
        CALL    FAR PTR SELECTOBJECT                ; 0x072b 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0ebh, 002h, 033h, 0c0h, 0c4h, 05eh, 006h, 026h, 089h, 047h, 016h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0730
FN0740:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0740
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x074c 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 07eh, 00ah, 08bh, 076h, 016h, 0c4h, 05eh, 006h, 026h, 089h, 03fh, 08bh ; 0x0751
        DB 046h, 006h, 005h, 00ch, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0b9h ; 0x0760
        DB 008h, 000h                                  ; 0x0770
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x0772 9a +st3 -> (1,0x480f) EMITTED
        DB 0c4h, 05eh, 006h, 08bh, 046h, 014h, 026h, 089h, 047h ; 0x0777
        DB 014h, 0c4h, 05eh, 006h, 026h, 089h, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h ; 0x0780
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 016h, 000h, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h ; 0x0790
        DB 047h, 006h, 000h, 000h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 00ah, 000h, 000h, 0c4h ; 0x07a0
        DB 05eh, 006h, 026h, 0c7h, 047h, 018h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ah, 000h ; 0x07b0
        DB 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 01ch, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h ; 0x07c0
        DB 01eh, 000h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 01fh, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x07d0
        DB 006h, 026h, 0c7h, 047h, 02bh, 048h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02dh, 048h, 000h ; 0x07e0
        DB 083h, 0ffh, 002h, 075h, 01eh, 056h, 06ah, 058h ; 0x07f0
        CALL    FAR PTR GETDEVICECAPS            ; 0x07f8 9a +st3 -> GDI.50 E2-REBIND (step 2a; was the @OpIMP park)
        DB 0c4h, 05eh, 006h                            ; 0x07fd
        DB 026h, 089h, 047h, 02bh, 056h, 06ah, 05ah    ; 0x0800
        CALL    FAR PTR GETDEVICECAPS                ; 0x0807 9a +st3 -> IMPORT#1:80 EMITTED
        DB 0c4h, 05eh, 006h, 026h                      ; 0x080c
        DB 089h, 047h, 02dh, 00bh, 0f6h, 074h, 016h, 056h, 0c4h, 05eh, 00ch, 026h, 0ffh, 077h, 002h, 0c4h ; 0x0810
        DB 05eh, 00ch, 026h, 0ffh, 037h, 066h, 06ah, 000h ; 0x0820
        CALL    FAR PTR SETWINDOWORGEX                ; 0x0828 9a +st3 -> IMPORT#1:482 EMITTED
        DB 0ffh, 076h, 012h                            ; 0x082d
        DB 0ffh, 076h, 010h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 009h, 0feh, 083h, 0c4h, 008h ; 0x0830; e8 -> 0x0646 intra-cell
        DB 05fh, 05eh, 01fh, 05dh, 04dh, 0cbh          ; 0x0840
FN0846:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0846
        DB 0b8h, 006h, 000h                            ; 0x0850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0853 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 06ah, 000h                      ; 0x0858
        CALL    FAR PTR GETDC                ; 0x085c 9a +st3 -> IMPORT#3:66 EMITTED
        DB 08bh, 0f0h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 006h, 0c4h, 05eh, 00ah, 026h, 02bh, 047h ; 0x0861
        DB 002h, 089h, 046h, 0fah, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 004h, 0c4h, 05eh, 00ah, 026h, 02bh ; 0x0870
        DB 007h, 089h, 046h, 0f8h, 083h, 07eh, 012h, 001h, 075h, 002h, 0ebh, 000h, 056h ; 0x0880
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x088d 9a +st3 -> IMPORT#1:52 EMITTED
        DB 089h, 046h, 0fch, 0ffh, 076h, 0fch, 06ah, 000h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0892
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 06ah, 001h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h ; 0x08a0; e8 -> 0x0740 intra-cell
        DB 08eh, 0feh, 083h, 0c4h, 012h, 083h, 07eh, 012h, 001h, 075h, 014h, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x08b0
        DB 0f8h, 06ah, 001h, 06ah, 001h, 066h, 06ah, 000h ; 0x08c0
        CALL    FAR PTR CREATEBITMAP                ; 0x08c8 9a +st3 -> IMPORT#1:48 EMITTED
        DB 0ebh, 00ch, 056h                            ; 0x08cd
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h          ; 0x08d0
        CALL    FAR PTR CREATECOMPATIBLEBITMAP                ; 0x08d6 9a +st3 -> IMPORT#1:51 EMITTED
        DB 08bh, 0f8h, 057h, 0ffh, 076h                ; 0x08db
        DB 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 011h, 0feh, 083h, 0c4h, 006h, 06ah, 000h, 056h ; 0x08e0; e8 -> 0x06f9 intra-cell
        CALL    FAR PTR RELEASEDC                ; 0x08ee 9a +st3 -> IMPORT#3:68 EMITTED
        DB 00bh, 0ffh, 074h, 00bh, 083h, 07eh, 0fch, 000h, 074h, 005h, 0b8h, 001h, 000h ; 0x08f3
        DB 0ebh, 002h, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0900
FN090d:
        DB 08ch, 0d0h, 090h                            ; 0x090d
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0910
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0919 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 06ah                                  ; 0x091e
        DB 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 034h, 0fch, 083h, 0c4h, 006h, 0c4h, 05eh ; 0x0920; e8 -> 0x055f cross-cell
        DB 006h, 026h, 083h, 07fh, 002h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 016h, 000h ; 0x0930
        DB 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 016h ; 0x0940
        CALL    FAR PTR SELECTOBJECT                ; 0x0950 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 004h, 000h, 074h, 00ch, 0c4h ; 0x0955
        DB 05eh, 006h, 026h, 0ffh, 077h, 004h          ; 0x0960
        CALL    FAR PTR DELETEOBJECT                ; 0x0966 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h                ; 0x096b
        DB 07fh, 002h, 000h, 074h, 01dh, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ch, 000h, 074h, 013h, 0c4h ; 0x0970
        DB 05eh, 006h, 026h, 0ffh, 077h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 01ch ; 0x0980
        CALL    FAR PTR SELECTOBJECT                ; 0x098d 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 07fh, 01ah, 000h, 074h, 00ch, 0c4h, 05eh, 006h, 026h ; 0x0992
        DB 0ffh, 077h, 01ah                            ; 0x09a0
        CALL    FAR PTR DELETEOBJECT                ; 0x09a3 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 05eh, 006h, 026h, 083h, 03fh, 001h, 075h ; 0x09a8
        DB 016h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 002h, 000h, 074h, 00ch, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x09b0
        DB 077h, 002h                                  ; 0x09c0
        CALL    FAR PTR DELETEOBJECT                ; 0x09c2 9a +st3 -> IMPORT#1:69 EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 01fh, 000h ; 0x09c7
        DB 074h, 013h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 021h, 026h, 0ffh, 077h, 01fh ; 0x09d0
        CALL    FAR PTR @Op38_0060$qnv                 ; 0x09dd 9a +st3 -> (38,0x0060) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 006h, 000h, 074h, 013h ; 0x09e2
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 008h, 026h, 0ffh, 077h, 006h ; 0x09f0
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x09fb 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 083h, 07fh, 014h, 000h, 074h, 02ah, 0c4h, 05eh, 006h ; 0x0a00
        DB 026h, 08bh, 077h, 014h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 03ch, 002h, 083h ; 0x0a10; e8 -> 0x0c5b cross-cell
        DB 0c4h, 004h, 066h, 06ah, 000h, 056h          ; 0x0a20
        CALL    FAR PTR @Op38_0f5f$qnv                 ; 0x0a26 9a +st3 -> (38,0x0f5f) EMITTED
        DB 083h, 0c4h, 006h, 056h                      ; 0x0a2b
        CALL    FAR PTR @Op38_0e85$qnv                 ; 0x0a2f 9a +st3 -> (38,0x0e85) EMITTED
        DB 083h, 0c4h, 002h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0a34
FN0a3c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x0a3c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0a40
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a49 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah                                  ; 0x0a4e
        DB 02fh                                        ; 0x0a50
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x0a51 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh ; 0x0a56
        DB 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0fdh, 0f5h, 083h, 0c4h, 004h, 08bh, 056h, 0fch, 08bh ; 0x0a60; e8 -> 0x0066 cross-cell
        DB 046h, 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0a70
FN0a79:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x0a79
        DB 01eh, 08eh, 0d8h, 0b8h, 004h, 000h          ; 0x0a80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a86 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 006h, 00eh                ; 0x0a8b
        DB 0e8h, 0a9h, 0ffh, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 033h ; 0x0a90; e8 -> 0x0a3c intra-cell
        DB 0ffh, 076h, 008h, 056h, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x0aa0
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 083h, 0fch, 083h, 0c4h, 012h ; 0x0ab0; e8 -> 0x0740 intra-cell
        DB 00bh, 0f6h, 074h, 00fh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 056h ; 0x0ac0
        CALL    FAR PTR @Op38_0f5f$qnv                 ; 0x0acb 9a +st3 -> (38,0x0f5f) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0ad0
        DB 0cbh                                        ; 0x0ae0
FN0ae1:
@Op20_0ae1$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0ae1
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0aee 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0ffh, 076h, 008h, 0ffh, 076h, 006h    ; 0x0af3
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x0afa 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h                                        ; 0x0aff
        DB 0c4h, 004h, 08bh, 0f0h, 056h                ; 0x0b00
        CALL    FAR PTR GETDC                ; 0x0b05 9a +st3 -> IMPORT#3:66 EMITTED
        DB 089h, 046h, 0fch, 066h, 06ah, 000h          ; 0x0b0a
        DB 0ffh, 076h, 0fch, 056h, 090h, 00eh, 0e8h, 00bh, 000h, 083h, 0c4h, 008h, 05eh, 08dh, 066h, 0feh ; 0x0b10; e8 -> 0x0b24 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0b20
FN0b24:
@Op20_0b24$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b24
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b30 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 06ah, 000h, 01eh, 068h, 09ah ; 0x0b35
        DB 00dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02eh, 0ffh, 083h, 0c4h, 00eh, 01fh, 05dh ; 0x0b40; e8 -> 0x0a79 intra-cell
        DB 04dh, 0cbh                                  ; 0x0b50
FN0b52:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0b52
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b5e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 06ah, 002h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0b63
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0feh, 0feh, 083h, 0c4h, 00eh, 01fh, 05dh ; 0x0b70; e8 -> 0x0a79 intra-cell
        DB 04dh, 0cbh                                  ; 0x0b80

SEG20C  ENDS
        END
