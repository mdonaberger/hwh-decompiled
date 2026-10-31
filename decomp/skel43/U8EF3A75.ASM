; U8EF3A75.ASM - UNLOCK.EXE ord-20 cell [0x38ef,0x3a75) (390 B of 16267; seg 20 gid 0x1098, window_manager (pump/clock)).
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
; zone md5 41332fdf3c5f1fc9ecf48335089e8b0d fixups 12 span 390 B
; DEBT CLASSES: st3 -> (1,*) CRT x150, (11,*) x2, (22,*) x7, (32,*) x3, (36,*) x7, (37,*) x14, (38,*) x22, (4,*) x1, (IMP,*) x172 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op20_* set); IMP:x212 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x41 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 003-exe-w6): TASM /ml /t; SEG20C group in both EXE RSPs target-offset order (this chain slots after the SEG19C cells and before the shrunk S43PB2B pad (now SEG21C..SEG25C); DEF ordinal 20 by first appearance); BYTE SEGDEF at the 0x38ef start; mints 0 (zero standing scaffolds - zero own publics).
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
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_054e$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op5_0000$qnv:FAR
        EXTRN   @Op6_0000$qnv:FAR

SEG20C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG20C

FN38ef:
        DB 08ch                                        ; 0x38ef
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x38f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x38fb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 066h, 00fh, 0bfh, 0c6h, 08dh, 055h, 0ffh, 066h ; 0x3900
        DB 00fh, 0bfh, 0d2h, 066h, 00fh, 0afh, 0c2h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 001h, 046h ; 0x3910
        DB 00ah, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 00ch, 0ebh, 04bh, 066h, 00fh, 0bfh ; 0x3920; st5@0x3924 IMPORT#2:113 RAW/DEBT
        DB 0c6h, 066h, 050h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x3930
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x393f 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 066h, 00fh, 0bfh, 0c6h, 066h, 00fh, 0a4h, 0c2h, 010h ; 0x3944
        DB 033h, 0dbh, 001h, 046h, 006h, 013h, 0dah, 0b9h, 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 008h, 066h ; 0x3950; st5@0x3958 IMPORT#2:113 RAW/DEBT
        DB 00fh, 0bfh, 0c6h, 066h, 00fh, 0a4h, 0c2h, 010h, 033h, 0dbh, 029h, 046h, 00ah, 01bh, 0dah, 0b9h ; 0x3960
        DB 0ffh, 0ffh, 0d3h, 0e3h, 001h, 05eh, 00ch, 04fh, 00bh, 0ffh, 07fh, 0b1h, 05fh, 05eh, 01fh, 05dh ; 0x3970; st5@0x3970 IMPORT#2:113 RAW/DEBT
        DB 04dh, 0cbh                                  ; 0x3980
FN3982:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x3982
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x398f 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 008h, 08bh, 046h, 006h, 0c1h, 0e0h, 003h, 005h ; 0x3994
        DB 01fh, 000h, 0bbh, 020h, 000h, 099h, 0f7h, 0fbh, 0c1h, 0e0h, 002h, 08bh, 0f8h, 066h, 00fh, 0bfh ; 0x39a0
        DB 0c7h, 066h, 00fh, 0bfh, 0d6h, 066h, 00fh, 0afh, 0c2h, 066h, 050h ; 0x39b0
        CALL    FAR PTR @Op22_054e$qnv                 ; 0x39bb 9a +st3 -> (22,0x054e) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 015h ; 0x39c0
        DB 056h, 057h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 00eh, 0e8h ; 0x39d0; e8 -> 0x38ef intra-cell
        DB 00dh, 0ffh, 083h, 0c4h, 00ch, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 05fh, 05eh, 08dh, 066h, 0feh ; 0x39e0
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x39f0
FN39f4:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h ; 0x39f4
        DB 000h                                        ; 0x3a00
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x3a01 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 08bh, 076h, 00ch, 08bh, 07eh, 00eh, 0ffh, 076h ; 0x3a06
        DB 016h, 0ffh, 076h, 014h, 057h, 056h, 00eh, 0e8h, 068h, 0ffh, 083h, 0c4h, 008h, 089h, 056h, 0fch ; 0x3a10; e8 -> 0x3982 intra-cell
        DB 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 042h    ; 0x0131 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0d9h, 006h, 043h, 00eh   ; 0x3a2a x87 hint (XL1628)
        DB 083h    ; 0x0140 (XL1628)
        DB 0ech, 008h    ; 0x0141 (XL1628)
        FP      @Op5_0000$qnv  09bh, 0ddh, 05eh, 0eeh   ; 0x3a32 x87 hint (XL1628)
        DB 06ah, 000h    ; 0x0147 (XL1628)
        FP      @Op6_0000$qnv  090h, 09bh, 0ffh, 076h, 01ah   ; 0x3a38 x87 hint (XL1628)
        DB 0ffh, 076h, 018h    ; 0x014e (XL1628)
        DB 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0ffh, 076h, 012h, 0ffh, 076h, 010h, 057h, 056h, 0ffh, 076h ; 0x3a40
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 02dh, 0fdh, 083h, 0c4h, 020h, 0ffh, 076h ; 0x3a50; e8 -> 0x3788 cross-cell
        DB 0fch, 0ffh, 076h, 0fah                      ; 0x3a60
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x3a64 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 05fh, 05eh, 08dh, 066h    ; 0x3a69
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x3a70

; DEBT rows:
;   0x3924 st5 -> IMPORT#2:113
;   0x3958 st5 -> IMPORT#2:113
;   0x3970 st5 -> IMPORT#2:113
;   0x3a2a st5 -> IMPORT#2:0
;   0x3a32 st5 -> IMPORT#2:0
;   0x3a38 st5 -> IMPORT#3:0

SEG20C  ENDS
        END
