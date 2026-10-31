; O53_10A5.ASM - MAIN16.DLL ord-53 cell [0x10a5,0x13c0) (795 B of 7383; seg 53 gid 0x11a0, run [0x10a5,0x110b) + fn [0x110b,0x1175) + run [0x1175,0x129f) + fn [0x129f,0x13c0)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 38: st2 x4, st2+add x2, st3 x23, st5 x9; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG53C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform
; cost-rank order; both after the W3A/W2 groups - all between the wave-W1B
; block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27B.ASM's SEG53C
; stub byte retires AND THE SEG53C PARKING LOT VACATES (see w3c-manifest.md
; SS1: SKELD53C/EXT27AV/EXT27AM/EXIT/IOERROR/PERROR/PUTC/SETARGV0/SUBALLOC
; rows drop from the link; the five carrier publics join the documented
; unresolved set - see w3c-manifest.md SS1/SS3).
; BYTE SEGDEF (start 0x10a5 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op53_110b$qnv@0x110b, @Op53_129f$qnv@0x129f


        .286

        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1a28$qnvt1:FAR
        EXTRN   @Op52_13ec$qnv:FAR
        EXTRN   @Op53_1654$qnv:FAR
        EXTRN   @Op54_0f2e$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_030b$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   _sprintf:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op35_2171$qnv:FAR
        EXTRN   @Op44_0eec$qnv:FAR
        EXTRN   @Op4_2908$qnv:FAR
        EXTRN   @Op4_294a$qnv:FAR
        EXTRN   @Op8_1bbf$qnv:FAR
        EXTRN   @Op8_1bf3$qnv:FAR

SEG53C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_10a5$qnv, @Op53_10c1$qnv, @Op53_10cf$qnv
        PUBLIC  @Op53_10dd$qnv, @Op53_126b$qnv, @Op53_1279$qnv ; 111-lc54: st5 sidecar target mints (readout 111)

        PUBLIC  @Op53_110b$qnv, @Op53_129f$qnv

@Op53_10a5$qnv:
        DD      FAR PTR @Op4_2908$qnv    ; 0x10a5 EMITTED (m16tail) -> (4,0x2908)
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x10a9
        DD      FAR PTR @Op4_294a$qnv    ; 0x10b3 EMITTED (m16tail) -> (4,0x294a)
        DB      08Fh, 040h, 0EAh, 0FFh, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x10b7
@Op53_10c1$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x10c1 EMITTED (m16tail) -> (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x10c5
@Op53_10cf$qnv:
        DD      FAR PTR @Op4_294a$qnv    ; 0x10cf EMITTED (m16tail) -> (4,0x294a)
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x10d3
@Op53_10dd$qnv:
        DB 000h, 000h, 000h, 000h, 0cch, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x10dd
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x10eb | st5@ (53,0x10b3) park @0x10f1 | 111-lc54 EXCLUDED: DD-species site (img ff ff 00 00 = DD = st3 != st5) - stays parked (104 §5 L-C)
        DB 0ffh, 0ffh, 016h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 01eh, 000h, 005h, 000h ; 0x10f9 | st5@ (53,0x10c1) park @0x1101; st5@ (53,0x10a5) park @0x10f9
        DB 004h, 000h, 0ffh, 0ffh                                                            ; 0x1107
@Op53_110b$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 03ah, 004h, 09ah; 0x110b | st2@ (57,0x38cc) park @0x110c
        DD      FAR PTR @Op1_4106$qnv    ; 0x1119 EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x111d | 0x1119 | st5@ (53,0x10dd) park @0x1121; st2@ (53,0x09b8) park @0x111e
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x1123 st3@ (55,0x0) EMITTED
        DB 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch, 050h                        ; 0x1128
        CALL   FAR PTR @Op34_1a28$qnvt1                                                      ; 0x1132 st3@ (34,0x1a28) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0c8h, 089h, 046h, 0c6h, 0c4h, 05eh, 00ah, 026h, 08ah; 0x1137
        DB 047h, 056h, 0b4h, 000h, 050h, 0c4h, 05eh, 0c6h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh; 0x1145
        DB 077h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h, 054h, 06ah, 009h, 01eh, 068h, 0d7h; 0x1153
        DB 03ch, 016h, 08dh, 086h, 0c4h, 0fbh, 050h                                          ; 0x1161
        CALL   FAR PTR _sprintf                                                              ; 0x1168 st3@ (1,0x2bdf) EMITTED
        DB 083h, 0c4h, 012h, 089h, 046h, 0cah, 066h, 08bh, 046h, 0c6h, 066h, 089h, 046h, 0eah; 0x116d
        DB 066h, 083h, 07eh, 0eah, 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh, 076h; 0x117b
        DB 0eah                                                                              ; 0x1189
        CALL   FAR PTR @Op55_030b$qnv                                                        ; 0x118a st3@ (55,0x30b) EMITTED
        DB 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h, 001h, 006h, 010h, 000h, 0c7h; 0x118f
        DB 046h, 0d8h, 00eh, 000h, 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah, 0c4h, 05eh; 0x119d
        DB 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 006h; 0x11ab
        DB 000h, 0ebh, 000h, 083h, 07eh, 0cah, 0ffh, 075h, 032h, 066h, 06ah, 000h, 06ah, 000h; 0x11b9
        DB      06Ah, 000h, 06Ah, 005h  ; 0x11c7
        PUSH    SEG @Op8_1bf3$qnv    ; 0x11cb EMITTED (m16tail) -> (8,0x1bf3)
        DB      068h, 0FFh, 0FFh, 066h, 06Ah, 000h, 016h  ; 0x11ce | 0x11c7 | st5@ (8,0x1bf3) park @0x11cf
        DB 08dh, 046h, 0c4h, 050h                                                            ; 0x11d5
        CALL   FAR PTR @Op54_0f2e$qnv                                                        ; 0x11d9 st3@ (54,0xf2e) EMITTED
        DB      083h, 0C4h, 004h, 08Dh, 046h, 0C4h, 016h, 050h  ; 0x11de
        PUSH    SEG @Op8_1bbf$qnv    ; 0x11e6 EMITTED (m16tail) -> (8,0x1bbf)
        DB      068h, 0BFh, 01Bh  ; 0x11e9
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x11ec st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c7h, 046h, 0d8h, 016h, 000h, 016h, 08dh, 086h, 0c4h, 0fbh, 050h; 0x11f1
        DB 016h, 08dh, 046h, 0eeh, 050h                                                      ; 0x11ff
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x1204 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 046h, 0d8h, 01eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x1209
        DB 076h, 008h, 0ffh, 076h, 006h                                                      ; 0x1217
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x121c st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0d8h, 026h, 000h; 0x1221
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x122f
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x1238 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0d8h, 01eh, 000h, 083h, 046h, 0e6h, 004h, 083h, 056h; 0x123d
        DB 0e8h, 000h, 08bh, 046h, 0cch, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x124b
        DB      01Fh, 05Dh, 04Dh, 0CBh  ; 0x1259
        DD      FAR PTR @Op35_2171$qnv    ; 0x125d EMITTED (m16tail) -> (35,0x2171)
        DB      087h, 020h, 0FAh, 0FFh, 000h, 000h  ; 0x1261
        DB 000h, 000h, 000h, 000h                                                            ; 0x1267
@Op53_126b$qnv:
        DD     FAR PTR @Op53_1654$qnv                                                        ; 0x126b st3@ (53,0x1654) EMITTED
        DB 087h, 020h, 0f6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h; 0x126f
@Op53_1279$qnv:
        DB 000h, 000h, 000h, 000h; 0x1279
        DB 0d8h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h; 0x127d
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h; 0x128b | st5@ (53,0x125d) park @0x128d | 111-lc54 EXCLUDED: DD-species site (img ff ff 00 00 = DD = st3 != st5) - stays parked (104 §5 L-C)
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh                                                ; 0x1299
@Op53_129f$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 02ah, 000h, 09ah; 0x129f | st2@ (57,0x38cc) park @0x12a0
        DD      FAR PTR @Op1_4106$qnv    ; 0x12ad EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h, 0FFh, 0FFh, 0BBh, 0FFh, 0FFh  ; 0x12b1 | 0x12ad | st5@ (53,0x1279) park @0x12b5; st2@ (53,0x09b8) park @0x12b2
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x12b7 st3@ (55,0x0) EMITTED
        DB      066h, 0C7h, 046h, 0D4h, 000h, 000h, 000h, 000h, 06Ah, 019h, 09Ah  ; 0x12bc | 0x12ca
        DD      FAR PTR @Op1_402a$qnv    ; 0x12c7 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h, 0FCh, 089h, 046h, 0FAh, 00Bh, 0C2h, 074h, 033h  ; 0x12cb
        DB 0c7h, 046h, 0e4h, 00eh, 000h, 066h, 08bh, 046h, 00ah, 066h, 040h, 066h, 050h, 066h; 0x12d8
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0ffh, 076h, 0fch, 0ffh, 076h; 0x12e6
        DB 0fah                                                                              ; 0x12f4
        CALL   FAR PTR @Op52_13ec$qnv                                                        ; 0x12f5 st3@ (52,0x13ec) EMITTED
        DB 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 006h; 0x12fa
        DB 000h, 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0d6h, 089h, 046h; 0x1308
        DB 0d4h, 066h, 083h, 07eh, 0d4h, 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0d6h, 0ffh; 0x1316
        DB      076h, 0D4h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x1324
        DD      FAR PTR @Op44_0eec$qnv    ; 0x132f EMITTED (m16tail) -> (44,0x0eec)
        DB      083h, 0C4h, 00Ah, 06Ah, 01Bh, 09Ah  ; 0x1333
        DD      FAR PTR @Op1_402a$qnv    ; 0x1339 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h  ; 0x133d
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 00bh, 0c2h, 074h, 03dh, 0c7h, 046h, 0e4h, 01eh; 0x1340
        DB 000h, 066h, 06ah, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 054h, 066h, 08bh, 046h; 0x134e
        DB 00ah, 066h, 040h, 066h, 050h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h; 0x135c
        DB 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh, 0e8h, 0a1h, 0f2h, 083h, 0c4h; 0x136a
        DB 016h, 066h, 036h, 083h, 02eh, 010h, 000h, 003h, 0c7h, 046h, 0e4h, 016h, 000h, 0ebh; 0x1378
        DB 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h, 056h, 0d6h, 089h, 046h, 0d4h, 066h; 0x1386
        DB 083h, 07eh, 0d4h, 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0d6h, 0ffh, 076h, 0d4h; 0x1394
        DB      0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x13a2
        DD      FAR PTR @Op44_0eec$qnv    ; 0x13ab EMITTED (m16tail) -> (44,0x0eec)
        DB      083h  ; 0x13af
        DB 0c4h, 00ah, 08bh, 046h, 0d8h, 036h, 0a3h, 014h, 000h, 08dh, 066h, 0feh, 01fh, 05dh; 0x13b0
        DB 04dh, 0cbh                                                                        ; 0x13be

SEG53C  ENDS
        END
