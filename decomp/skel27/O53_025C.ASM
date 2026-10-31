; O53_025C.ASM - MAIN16.DLL ord-53 cell [0x025c,0x04d4) (632 B of 7383; seg 53 gid 0x11a0, the 3-fn chain [0x025c..0x0469) (025c/02f0/0349) + run [0x0469,0x047d) + fn [0x047d,0x04d4)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x4, st2+add x2, st3 x19; far-call sites 0.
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
; WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op53_02f0$qnv@0x02f0, @Op53_0349$qnv@0x0349


        .286

        EXTRN   @Op10_0895$qnv:FAR
        EXTRN   @Op52_025c$qnv:FAR
        EXTRN   @Op52_0325$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op40_0cad$qnv:FAR
        EXTRN   @Op40_25e6$qnv:FAR
        EXTRN   @Op40_260d$qnv:FAR
        EXTRN   @Op50_0c38$qnv:FAR
        EXTRN   @Op50_11e5$qnv:FAR
        EXTRN   @Op50_1220$qnv:FAR
        EXTRN   @Op50_125b$qnv:FAR
        EXTRN   @Op50_12a0$qnv:FAR
        EXTRN   @Op50_1419$qnv:FAR
        EXTRN   @Op50_1657$qnv:FAR
        EXTRN   @Op53_09a7$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_02f0$qnv, @Op53_0349$qnv

        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x025c | st2@ (57,0x38cc) park @0x025d | 0x0278
        DD      FAR PTR @Op1_4106$qnv    ; 0x0269 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h, 075h, 014h, 06Ah, 01Bh, 09Ah  ; 0x026d
        DD      FAR PTR @Op1_402a$qnv    ; 0x0277 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h  ; 0x027b
        DB 074h, 058h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh; 0x0286
        DB 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x0294
        CALL   FAR PTR @Op52_025c$qnv                                                        ; 0x029f st3@ (52,0x25c) EMITTED
        DB      083h, 0C4h, 014h, 0C4h, 05Eh, 006h  ; 0x02a4
        MOV     WORD PTR ES:[BX+2], SEG @Op53_09a7$qnv    ; 0x02aa EMITTED (m16tail) -> (53,0x09a7)
        DB      026h, 0C7h  ; 0x02b0
        DB 007h, 0afh, 009h, 0c4h, 05eh, 006h, 08bh, 046h, 016h, 026h, 089h, 047h, 019h, 0c4h; 0x02b2
        DB 05eh, 006h, 026h, 0ffh, 077h, 019h, 090h, 00eh, 0e8h, 0b2h, 001h, 083h, 0c4h, 002h; 0x02c0
        DB 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 006h, 026h; 0x02ce
        DB 0c6h, 047h, 014h, 000h, 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh; 0x02dc
        DB 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                                ; 0x02ea
@Op53_02f0$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x02f0 | 0x02f0 | st2@ (57,0x38cc) park @0x02f1 | 0x02fe
        DD      FAR PTR @Op1_4106$qnv    ; 0x02fd EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x0301
        DB      083h, 07Eh, 006h, 000h, 074h, 032h, 0C4h, 05Eh, 006h  ; 0x030c | 0x031a
        MOV     WORD PTR ES:[BX+2], SEG @Op53_09a7$qnv    ; 0x0315 EMITTED (m16tail) -> (53,0x09a7)
        DB      026h, 0C7h, 007h, 0AFh, 009h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h  ; 0x031b
        CALL   FAR PTR @Op52_0325$qnv                                                        ; 0x0328 st3@ (52,0x325) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x032d
        DB      006h, 09Ah  ; 0x033b
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x033d EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x0341
@Op53_0349$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0349 | st2@ (57,0x38cc) park @0x034a | 0x0357
        DD      FAR PTR @Op1_4106$qnv    ; 0x0356 EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h, 05Eh, 006h, 026h, 08Bh, 05Fh, 019h, 04Bh, 083h, 0FBh, 009h  ; 0x035a
        DB 00fh, 087h, 0fch, 000h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 069h, 004h, 0c4h, 05eh, 006h; 0x0365
        DB 026h, 0ffh, 077h, 010h, 06ah, 001h, 0ebh, 009h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h; 0x0373
        DB      010h, 06Ah, 000h, 0FFh, 036h, 04Eh, 04Fh, 0FFh, 036h, 04Ch, 04Fh, 09Ah  ; 0x0381 | 0x038f
        DD      FAR PTR @Op50_1657$qnv    ; 0x038d EMITTED (m16tail) -> (50,0x1657)
        DB      083h, 0C4h, 008h, 0E9h, 0CEh, 000h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h  ; 0x0391
        DB      010h, 0FFh, 036h, 04Eh, 04Fh, 0FFh, 036h, 04Ch, 04Fh, 09Ah  ; 0x039d
        DD      FAR PTR @Op50_0c38$qnv    ; 0x03a7 EMITTED (m16tail) -> (50,0x0c38)
        DB 083h, 0c4h, 006h, 0e9h, 0b4h, 000h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh; 0x03ab
        DB      09Ah  ; 0x03b9
        DD      FAR PTR @Op40_25e6$qnv    ; 0x03ba EMITTED (m16tail) -> (40,0x25e6)
        DB      083h, 0C4h, 004h, 0E9h, 0A1h, 000h, 0FFh, 036h, 052h  ; 0x03be
        DB      04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x03c7
        DD      FAR PTR @Op40_260d$qnv    ; 0x03cd EMITTED (m16tail) -> (40,0x260d)
        DB      083h, 0C4h, 004h, 0E9h  ; 0x03d1
        DB 08eh, 000h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 010h, 0ffh, 036h, 04eh, 04fh, 0ffh; 0x03d5
        DB      036h, 04Ch, 04Fh, 09Ah  ; 0x03e3
        DD      FAR PTR @Op50_11e5$qnv    ; 0x03e7 EMITTED (m16tail) -> (50,0x11e5)
        DB      083h, 0C4h, 006h, 0EBh, 075h, 0C4h  ; 0x03eb
        DB 05eh, 006h, 026h, 0ffh, 077h, 010h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh; 0x03f1
        DB      09Ah  ; 0x03ff
        DD      FAR PTR @Op50_1220$qnv    ; 0x0400 EMITTED (m16tail) -> (50,0x1220)
        DB      083h, 0C4h, 006h, 0EBh, 05Ch, 0C4h, 05Eh, 006h, 026h  ; 0x0404
        DB      0FFh, 077h, 010h, 0FFh, 036h, 04Eh, 04Fh, 0FFh, 036h, 04Ch, 04Fh, 09Ah  ; 0x040d | 0x041b
        DD      FAR PTR @Op50_125b$qnv    ; 0x0419 EMITTED (m16tail) -> (50,0x125b)
        DB      083h, 0C4h, 006h, 0EBh, 043h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 010h  ; 0x041d
        DB      0FFh, 036h, 04Eh, 04Fh, 0FFh, 036h, 04Ch, 04Fh, 09Ah  ; 0x0429
        DD      FAR PTR @Op50_12a0$qnv    ; 0x0432 EMITTED (m16tail) -> (50,0x12a0)
        DB      083h  ; 0x0436
        DB 0c4h, 006h, 0ebh, 02ah                                                            ; 0x0437
        CALL   FAR PTR @Op10_0895$qnv                                                        ; 0x043b st3@ (10,0x895) EMITTED
        DB      050h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x0440
        DD      FAR PTR @Op40_0cad$qnv    ; 0x044a EMITTED (m16tail) -> (40,0x0cad)
        DB 083h, 0c4h, 004h, 052h, 050h, 0ffh, 036h, 04eh, 04fh, 0ffh, 036h, 04ch, 04fh, 09ah; 0x044e
        DD      FAR PTR @Op50_1419$qnv    ; 0x045c EMITTED (m16tail) -> (50,0x1419)
        DB      083h, 0C4h, 00Ah, 0EBh, 000h, 01Fh, 05Dh, 04Dh, 0CBh, 070h  ; 0x0460
        DB 003h, 07bh, 003h, 097h, 003h, 0b1h, 003h, 0c4h, 003h, 009h, 004h, 022h, 004h, 0d7h; 0x046a
        DB 003h, 0f0h, 003h, 03bh, 004h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh; 0x0478 | st2@ (57,0x38cc) park @0x047e
        DB      0D8h, 033h, 0C0h, 09Ah  ; 0x0486
        DD      FAR PTR @Op1_4106$qnv    ; 0x048a EMITTED (m16tail) -> (1,0x4106)
        DB      08Bh, 05Eh, 006h, 04Bh, 083h, 0FBh  ; 0x048e
        DB 009h, 077h, 037h, 003h, 0dbh, 02eh, 0ffh, 0a7h, 0d4h, 004h, 0bah, 003h, 000h, 0ebh; 0x0494
        DB 02bh, 0bah, 003h, 000h, 0ebh, 026h, 0bah, 003h, 000h, 0ebh, 021h, 033h, 0d2h, 0ebh; 0x04a2
        DB 01dh, 033h, 0d2h, 0ebh, 019h, 0bah, 003h, 000h, 0ebh, 014h, 0bah, 003h, 000h, 0ebh; 0x04b0
        DB 00fh, 0bah, 002h, 000h, 0ebh, 00ah, 0bah, 002h, 000h, 0ebh, 005h, 0bah, 002h, 000h; 0x04be
        DB 0ebh, 000h, 08bh, 0c2h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x04cc

SEG53C  ENDS
        END
