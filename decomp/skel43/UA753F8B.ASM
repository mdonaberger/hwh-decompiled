; UA753F8B.ASM - UNLOCK.EXE ord-20 cell [0x3a75,0x3f8b) (1302 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 bd337a0f5797443157b485ee7b73d053 fixups 42 span 1302 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x3a75 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w6, org run 20261024-0900, lane ExeW6. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_395c$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op36_0de0$qnv:FAR
        EXTRN   BITBLT:FAR
        EXTRN   CREATEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEBITMAP:FAR
        EXTRN   CREATECOMPATIBLEDC:FAR
        EXTRN   DELETEOBJECT:FAR
        EXTRN   REALIZEPALETTE:FAR
        EXTRN   SELECTOBJECT:FAR
        EXTRN   SELECTPALETTE:FAR
        EXTRN   SETVIEWPORTORGEX:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN3a75:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x3a75
        DB 028h, 000h                                  ; 0x3a80
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3a82 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 006h ; 0x3a87
        DB 0c4h, 05eh, 00eh, 026h, 02bh, 047h, 002h, 089h, 046h, 0e6h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h ; 0x3a90
        DB 004h, 0c4h, 05eh, 00eh, 026h, 02bh, 007h, 089h, 046h, 0e4h, 066h, 083h, 07eh, 020h, 000h, 074h ; 0x3aa0
        DB 010h, 0c4h, 05eh, 020h, 066h, 026h, 08bh, 007h, 0a8h, 001h, 074h, 005h, 0b8h, 001h, 000h, 0ebh ; 0x3ab0
        DB 002h, 033h, 0c0h, 088h, 046h, 0e3h, 066h, 083h, 07eh, 020h, 000h, 074h, 010h, 0c4h, 05eh, 020h ; 0x3ac0
        DB 066h, 026h, 08bh, 007h, 0a8h, 002h, 074h, 005h, 0b8h, 001h, 000h, 0ebh, 002h, 033h, 0c0h, 088h ; 0x3ad0
        DB 046h, 0e2h, 066h, 083h, 07eh, 01ch, 000h, 074h, 01bh, 016h, 08dh, 046h, 0ech, 050h, 0ffh, 076h ; 0x3ae0
        DB 01eh, 0ffh, 076h, 01ch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x3af0
        CALL    FAR PTR @Op36_0de0$qnv                 ; 0x3afa 9a +st3 -> (36,0x0de0) EMITTED
        DB 083h                                        ; 0x3aff
        DB 0c4h, 00ch, 0ebh, 013h, 08dh, 046h, 0ech, 016h, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0b9h ; 0x3b00
        DB 008h, 000h                                  ; 0x3b10
        CALL    FAR PTR @Op1_480f$qnv                  ; 0x3b12 9a +st3 -> (1,0x480f) EMITTED
        DB 08bh, 046h, 0eeh, 089h, 046h, 0f6h, 08bh, 046h, 0ech ; 0x3b17
        DB 089h, 046h, 0f4h, 08bh, 046h, 0f2h, 02bh, 046h, 0eeh, 089h, 046h, 0fch, 08bh, 046h, 0f0h, 02bh ; 0x3b20
        DB 046h, 0ech, 089h, 046h, 0fah, 066h, 083h, 07eh, 016h, 000h, 074h, 008h, 08bh, 046h, 0e6h, 005h ; 0x3b30
        DB 01fh, 000h, 0ebh, 006h, 08bh, 046h, 0fch, 005h, 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh ; 0x3b40
        DB 0c1h, 0e0h, 002h, 089h, 046h, 0f8h, 08bh, 046h, 0e6h, 0c1h, 0e0h, 003h, 005h, 01fh, 000h, 0bbh ; 0x3b50
        DB 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 089h, 046h, 0e8h, 066h, 083h, 07eh, 01ch, 000h ; 0x3b60; e8 -> 0x-412d cross-cell
        DB 074h, 069h, 080h, 07eh, 0e3h, 000h, 075h, 02bh, 08bh, 046h, 0e8h, 099h, 0c4h, 05eh, 00eh, 050h ; 0x3b70; e8 -> 0x0016 cross-cell
        DB 08bh, 046h, 0ech, 026h, 02bh, 007h, 052h, 099h, 059h, 05bh ; 0x3b80
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x3b8a 9a +st3 -> (1,0x395c) EMITTED
        DB 003h                                        ; 0x3b8f
        DB 046h, 012h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e2h, 003h, 056h, 014h, 089h, 056h, 014h ; 0x3b90; st5@0x3b96 IMPORT#2:113 RAW/DEBT
        DB 089h, 046h, 012h, 066h, 083h, 07eh, 016h, 000h, 074h, 031h, 080h, 07eh, 0e3h, 000h, 075h, 02bh ; 0x3ba0
        DB 08bh, 046h, 0f8h, 099h, 0c4h, 05eh, 00eh, 050h, 08bh, 046h, 0ech, 026h, 02bh, 007h, 052h, 099h ; 0x3bb0
        DB 059h, 05bh                                  ; 0x3bc0
        CALL    FAR PTR @Op1_395c$qnv                  ; 0x3bc2 9a +st3 -> (1,0x395c) EMITTED
        DB 003h, 046h, 016h, 083h, 0d2h, 000h, 0b9h, 0ffh, 0ffh ; 0x3bc7; st5@0x3bce IMPORT#2:113 RAW/DEBT
        DB 0d3h, 0e2h, 003h, 056h, 018h, 089h, 056h, 018h, 089h, 046h, 016h, 06ah, 000h ; 0x3bd0
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x3bdd 9a +st3 -> IMPORT#1:52 EMITTED
        DB 08bh, 0f8h, 06ah, 000h                      ; 0x3be2
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x3be6 9a +st3 -> IMPORT#1:52 EMITTED
        DB 089h, 046h, 0eah, 080h, 07eh                ; 0x3beb
        DB 01ah, 000h, 074h, 009h, 06ah, 000h          ; 0x3bf0
        CALL    FAR PTR CREATECOMPATIBLEDC                ; 0x3bf6 9a +st3 -> IMPORT#1:52 EMITTED
        DB 0ebh, 002h, 033h, 0c0h, 08bh                ; 0x3bfb
        DB 0f0h, 00bh, 0ffh, 00fh, 084h, 059h, 003h, 083h, 07eh, 0eah, 000h, 00fh, 084h, 051h, 003h, 083h ; 0x3c00
        DB 07eh, 0fch, 000h, 00fh, 08eh, 049h, 003h, 083h, 07eh, 0fah, 000h, 00fh, 08eh, 041h, 003h, 080h ; 0x3c10
        DB 07eh, 0e3h, 000h, 074h, 015h, 057h, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h ; 0x3c20
        DB 0c4h, 05eh, 00eh, 026h, 08bh, 007h, 0f7h, 0d8h, 0ebh, 010h, 057h, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x3c30
        DB 047h, 002h, 0f7h, 0d8h, 050h, 08bh, 046h, 0ech, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x3c40
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x3c4e 9a +st3 -> IMPORT#1:480 EMITTED
        DB 057h, 0ffh, 076h, 00ch, 06ah, 000h          ; 0x3c53
        CALL    FAR PTR SELECTPALETTE                ; 0x3c59 9a +st3 -> IMPORT#3:282 EMITTED
        DB 057h                                        ; 0x3c5e
        CALL    FAR PTR REALIZEPALETTE                ; 0x3c5f 9a +st3 -> IMPORT#3:283 EMITTED
        DB 066h, 083h, 07eh, 016h, 000h, 074h, 03ah, 080h, 07eh, 0e2h, 000h, 074h ; 0x3c64
        DB 017h, 0ffh, 076h, 0eah, 0c4h, 05eh, 00eh, 026h, 08bh, 047h, 002h, 0f7h, 0d8h, 050h, 0c4h, 05eh ; 0x3c70
        DB 00eh, 026h, 08bh, 007h, 0f7h, 0d8h, 0ebh, 012h, 0ffh, 076h, 0eah, 0c4h, 05eh, 00eh, 026h, 08bh ; 0x3c80
        DB 047h, 002h, 0f7h, 0d8h, 050h, 08bh, 046h, 0ech, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x3c90
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x3c9e 9a +st3 -> IMPORT#1:480 EMITTED
        DB 0ebh, 017h, 0ffh, 076h, 0eah, 08bh, 046h, 0eeh, 0f7h, 0d8h, 050h, 08bh, 046h ; 0x3ca3
        DB 0ech, 0f7h, 0d8h, 050h, 066h, 06ah, 000h    ; 0x3cb0
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x3cb7 9a +st3 -> IMPORT#1:480 EMITTED
        DB 00bh, 0f6h, 074h, 026h                      ; 0x3cbc
        DB 056h, 08bh, 046h, 0eeh, 0f7h, 0d8h, 050h, 08bh, 046h, 0ech, 0f7h, 0d8h, 050h, 066h, 06ah, 000h ; 0x3cc0
        CALL    FAR PTR SETVIEWPORTORGEX                ; 0x3cd0 9a +st3 -> IMPORT#1:480 EMITTED
        DB 056h, 0ffh, 076h, 00ch, 06ah, 000h          ; 0x3cd5
        CALL    FAR PTR SELECTPALETTE                ; 0x3cdb 9a +st3 -> IMPORT#3:282 EMITTED
        DB 056h                                        ; 0x3ce0
        CALL    FAR PTR REALIZEPALETTE                ; 0x3ce1 9a +st3 -> IMPORT#3:283 EMITTED
        DB 080h, 07eh, 0e3h, 000h, 074h, 034h, 0c4h, 05eh, 020h, 026h ; 0x3ce6
        DB 083h, 07fh, 004h, 000h, 075h, 01eh, 0ffh, 076h, 0e8h, 0ffh, 076h, 0e4h, 06ah, 001h, 06ah, 008h ; 0x3cf0; e8 -> 0xb3fa cross-cell
        DB 0ffh, 076h, 014h, 0ffh, 076h, 012h          ; 0x3d00
        CALL    FAR PTR CREATEBITMAP                ; 0x3d06 9a +st3 -> IMPORT#1:48 EMITTED
        DB 0c4h, 05eh, 020h, 026h, 089h                ; 0x3d0b
        DB 047h, 004h, 0ebh, 007h, 0c4h, 05eh, 020h, 026h, 08bh, 047h, 004h, 089h, 046h, 0e0h, 0ebh, 018h ; 0x3d10
        DB 0ffh, 076h, 0e8h, 0ffh, 076h, 0fah, 06ah, 001h, 06ah, 008h, 0ffh, 076h, 014h, 0ffh, 076h, 012h ; 0x3d20; e8 -> 0xb424 cross-cell
        CALL    FAR PTR CREATEBITMAP                ; 0x3d30 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0e0h, 066h, 083h, 07eh, 016h, 000h, 074h, 05ch, 080h ; 0x3d35
        DB 07eh, 0e2h, 000h, 074h, 038h, 0c4h, 05eh, 020h, 026h, 083h, 07fh, 006h, 000h, 075h, 022h, 08bh ; 0x3d40
        DB 046h, 0f8h, 0c1h, 0e0h, 003h, 050h, 0ffh, 076h, 0e4h, 06ah, 001h, 06ah, 001h, 0ffh, 076h, 018h ; 0x3d50
        DB 0ffh, 076h, 016h                            ; 0x3d60
        CALL    FAR PTR CREATEBITMAP                ; 0x3d63 9a +st3 -> IMPORT#1:48 EMITTED
        DB 0c4h, 05eh, 020h, 026h, 089h, 047h, 006h, 0ebh ; 0x3d68
        DB 007h, 0c4h, 05eh, 020h, 026h, 08bh, 047h, 006h, 089h, 046h, 0deh, 0ebh, 01ch, 08bh, 046h, 0f8h ; 0x3d70
        DB 0c1h, 0e0h, 003h, 050h, 0ffh, 076h, 0fah, 06ah, 001h, 06ah, 001h, 0ffh, 076h, 018h, 0ffh, 076h ; 0x3d80
        DB 016h                                        ; 0x3d90
        CALL    FAR PTR CREATEBITMAP                ; 0x3d91 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0deh, 0ebh, 054h, 080h, 07eh, 0e2h, 000h, 074h ; 0x3d96
        DB 035h, 0c4h, 05eh, 020h, 026h, 083h, 07fh, 006h, 000h, 075h, 01fh, 08bh, 046h, 0f8h, 0c1h, 0e0h ; 0x3da0
        DB 003h, 050h, 0ffh, 076h, 0e4h, 06ah, 001h, 06ah, 001h, 066h, 06ah, 000h ; 0x3db0
        CALL    FAR PTR CREATEBITMAP                ; 0x3dbc 9a +st3 -> IMPORT#1:48 EMITTED
        DB 0c4h, 05eh, 020h, 026h, 089h, 047h, 006h, 0ebh, 007h, 0c4h, 05eh, 020h, 026h, 08bh, 047h ; 0x3dc1
        DB 006h, 089h, 046h, 0deh, 0ebh, 019h, 08bh, 046h, 0f8h, 0c1h, 0e0h, 003h, 050h, 0ffh, 076h, 0fah ; 0x3dd0
        DB 06ah, 001h, 06ah, 001h, 066h, 06ah, 000h    ; 0x3de0
        CALL    FAR PTR CREATEBITMAP                ; 0x3de7 9a +st3 -> IMPORT#1:48 EMITTED
        DB 089h, 046h, 0deh, 00bh                      ; 0x3dec
        DB 0f6h, 074h, 010h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x3df0
        CALL    FAR PTR CREATECOMPATIBLEBITMAP                ; 0x3dfc 9a +st3 -> IMPORT#1:51 EMITTED
        DB 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0dch, 083h, 07eh, 0e0h, 000h, 00fh, 084h, 01ah, 001h ; 0x3e01
        DB 083h, 07eh, 0deh, 000h, 00fh, 084h, 012h, 001h, 057h, 0ffh, 076h, 0e0h ; 0x3e10
        CALL    FAR PTR SELECTOBJECT                ; 0x3e1c 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h, 046h, 0dah, 0ffh, 076h, 0eah, 0ffh, 076h, 0deh ; 0x3e21
        CALL    FAR PTR SELECTOBJECT                ; 0x3e2a 9a +st3 -> IMPORT#1:45 EMITTED
        DB 089h                                        ; 0x3e2f
        DB 046h, 0d8h, 083h, 07eh, 0dch, 000h, 074h, 00bh, 056h, 0ffh, 076h, 0dch ; 0x3e30
        CALL    FAR PTR SELECTOBJECT                ; 0x3e3c 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0ebh, 002h, 033h, 0c0h, 089h, 046h, 0d6h, 066h, 083h, 07eh, 016h, 000h, 075h, 021h, 0ffh ; 0x3e41
        DB 076h, 0eah, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 057h, 0ffh ; 0x3e50
        DB 076h, 0f6h, 0ffh, 076h, 0f4h, 066h, 068h, 008h, 000h, 033h, 000h ; 0x3e60
        CALL    FAR PTR BITBLT                ; 0x3e6b 9a +st3 -> IMPORT#1:34 EMITTED
        DB 083h, 07eh, 0dch, 000h, 074h, 023h, 056h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fch ; 0x3e70
        DB 0ffh, 076h, 0fah, 0ffh, 076h, 006h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 066h, 068h, 020h, 000h ; 0x3e80
        DB 0cch, 000h                                  ; 0x3e90
        CALL    FAR PTR BITBLT                ; 0x3e92 9a +st3 -> IMPORT#1:34 EMITTED
        DB 0ebh, 003h, 08bh, 076h, 006h, 056h, 0ffh, 076h, 0f6h ; 0x3e97
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 0eah, 0ffh, 076h, 0f6h, 0ffh ; 0x3ea0
        DB 076h, 0f4h, 066h, 068h, 086h, 000h, 0eeh, 000h ; 0x3eb0
        CALL    FAR PTR BITBLT                ; 0x3eb8 9a +st3 -> IMPORT#1:34 EMITTED
        DB 056h, 0ffh, 076h                            ; 0x3ebd
        DB 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 057h, 0ffh, 076h, 0f6h, 0ffh, 076h ; 0x3ec0
        DB 0f4h, 066h, 068h, 0c6h, 000h, 088h, 000h    ; 0x3ed0
        CALL    FAR PTR BITBLT                ; 0x3ed7 9a +st3 -> IMPORT#1:34 EMITTED
        DB 083h, 07eh, 0dch, 000h                      ; 0x3edc
        DB 074h, 023h, 0ffh, 076h, 006h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x3ee0
        DB 0fah, 056h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 066h, 068h, 020h, 000h, 0cch, 000h ; 0x3ef0
        CALL    FAR PTR BITBLT                ; 0x3efe 9a +st3 -> IMPORT#1:34 EMITTED
        DB 0ebh, 002h, 033h, 0f6h, 057h, 0ffh, 076h, 0dah ; 0x3f03
        CALL    FAR PTR SELECTOBJECT                ; 0x3f0b 9a +st3 -> IMPORT#1:45 EMITTED
        DB 0ffh, 076h, 0eah, 0ffh, 076h, 0d8h          ; 0x3f10
        CALL    FAR PTR SELECTOBJECT                ; 0x3f16 9a +st3 -> IMPORT#1:45 EMITTED
        DB 083h, 07eh, 0d6h, 000h, 074h                ; 0x3f1b
        DB 009h, 056h, 0ffh, 076h, 0d6h                ; 0x3f20
        CALL    FAR PTR SELECTOBJECT                ; 0x3f25 9a +st3 -> IMPORT#1:45 EMITTED
        DB 083h, 07eh, 0e0h, 000h, 074h, 00eh          ; 0x3f2a
        DB 080h, 07eh, 0e3h, 000h, 075h, 008h, 0ffh, 076h, 0e0h ; 0x3f30
        CALL    FAR PTR DELETEOBJECT                ; 0x3f39 9a +st3 -> IMPORT#1:69 EMITTED
        DB 083h, 07eh                                  ; 0x3f3e
        DB 0deh, 000h, 074h, 00eh, 080h, 07eh, 0e2h, 000h, 075h, 008h, 0ffh, 076h, 0deh ; 0x3f40
        CALL    FAR PTR DELETEOBJECT                ; 0x3f4d 9a +st3 -> IMPORT#1:69 EMITTED
        DB 083h, 07eh, 0dch, 000h, 074h, 008h, 0ffh, 076h, 0dch ; 0x3f52
        CALL    FAR PTR DELETEOBJECT                ; 0x3f5b 9a +st3 -> IMPORT#1:69 EMITTED
        DB 00bh, 0ffh, 074h, 006h, 057h                ; 0x3f60
        CALL    FAR PTR DELETEOBJECT                ; 0x3f65 9a +st3 -> IMPORT#1:69 EMITTED
        DB 083h, 07eh, 0eah, 000h, 074h, 008h          ; 0x3f6a
        DB 0ffh, 076h, 0eah                            ; 0x3f70
        CALL    FAR PTR DELETEOBJECT                ; 0x3f73 9a +st3 -> IMPORT#1:69 EMITTED
        DB 00bh, 0f6h, 074h, 006h, 056h                ; 0x3f78
        CALL    FAR PTR DELETEOBJECT                ; 0x3f7d 9a +st3 -> IMPORT#1:69 EMITTED
        DB 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3f82

; DEBT rows:
;   0x3b96 st5 -> IMPORT#2:113
;   0x3bce st5 -> IMPORT#2:113

SEG20C  ENDS
        END
