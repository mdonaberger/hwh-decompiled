; O53_04D4.ASM - MAIN16.DLL ord-53 cell [0x04d4,0x06fb) (551 B of 7383; seg 53 gid 0x11a0, run [0x04d4,0x04e8) + the 6-fn chain [0x04e8..0x06fb) (04e8/0572/05cb/05ff/0617/06a2)).
; Segment md5 0cb2b4dc6133372d06c8371d52c77446. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 25: st2 x6, st2+add x4, st3 x15; far-call sites 0.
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
; WORD SEGDEF (start 0x04d4 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=3, data=0, record-demand asserted):
;   @Op53_0572$qnv@0x0572, @Op53_05cb$qnv@0x05cb, @Op53_06a2$qnv@0x06a2


        .286

        EXTRN   @Op52_025c$qnv:FAR
        EXTRN   @Op52_0325$qnv:FAR
        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op44_2c56$qnv:FAR
        EXTRN   @Op53_0947$qnv:FAR
        EXTRN   @Op53_08e7$qnv:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  @Op53_0572$qnv, @Op53_05cb$qnv, @Op53_06a2$qnv

        DB 09eh, 004h, 0a3h, 004h, 0a8h, 004h, 0adh, 004h, 0b1h, 004h, 0bfh, 004h, 0c4h, 004h; 0x04d4
        DB 0b5h, 004h, 0bah, 004h, 0c9h, 004h, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x04e2 | st2@ (57,0x38cc) park @0x04e9
        DB      08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x04f0
        DD      FAR PTR @Op1_4106$qnv    ; 0x04f5 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h  ; 0x04f9
        DB      075h, 014h, 06Ah, 01Bh, 09Ah  ; 0x04fe
        DD      FAR PTR @Op1_402a$qnv    ; 0x0503 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h  ; 0x0507
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04eh, 066h, 0ffh, 076h, 012h, 066h, 0ffh; 0x050c
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h; 0x051a
        DB 0ffh, 076h, 006h                                                                  ; 0x0528
        CALL   FAR PTR @Op52_025c$qnv                                                        ; 0x052b st3@ (52,0x25c) EMITTED
        DB      083h, 0C4h, 014h, 0C4h, 05Eh, 006h  ; 0x0530
        MOV     WORD PTR ES:[BX+2], SEG @Op53_0947$qnv    ; 0x0536 EMITTED (m16tail) -> (53,0x0947)
        DB      026h, 0C7h  ; 0x053c
        DB 007h, 04fh, 009h, 0c4h, 05eh, 006h, 08bh, 046h, 016h, 026h, 089h, 047h, 019h, 090h; 0x053e
        DB 00eh, 0e8h, 0afh, 000h, 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h; 0x054c
        DB 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 014h, 001h, 066h, 036h, 0ffh, 006h, 010h, 000h; 0x055a
        DB 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                        ; 0x0568
@Op53_0572$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0572 | 0x0572 | st2@ (57,0x38cc) park @0x0573 | 0x0580
        DD      FAR PTR @Op1_4106$qnv    ; 0x057f EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x0583
        DB      083h, 07Eh, 006h, 000h, 074h, 032h, 0C4h, 05Eh, 006h  ; 0x058e | 0x059c
        MOV     WORD PTR ES:[BX+2], SEG @Op53_0947$qnv    ; 0x0597 EMITTED (m16tail) -> (53,0x0947)
        DB      026h, 0C7h, 007h, 04Fh, 009h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h  ; 0x059d
        CALL   FAR PTR @Op52_0325$qnv                                                        ; 0x05aa st3@ (52,0x325) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x05af
        DB      006h, 09Ah  ; 0x05bd
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x05bf EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x05c3
@Op53_05cb$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x05cb | 0x05cb | st2@ (57,0x38cc) park @0x05cc | 0x05d9
        DD      FAR PTR @Op1_4106$qnv    ; 0x05d8 EMITTED (m16tail) -> (1,0x4106)
        DB      0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 0C4h, 05Eh, 006h  ; 0x05dc
        DB      026h, 0FFh, 077h, 019h, 0FFh, 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah  ; 0x05e7
        DD      FAR PTR @Op44_2c56$qnv    ; 0x05f4 EMITTED (m16tail) -> (44,0x2c56)
        DB      083h, 0C4h, 00Ah, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h  ; 0x05f8 | 0x05f5 | st2@ (57,0x38cc) park @0x0600
        DB      055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x0603
        DD      FAR PTR @Op1_4106$qnv    ; 0x060c EMITTED (m16tail) -> (1,0x4106)
        DB      0B8h  ; 0x0610
        DB 001h, 000h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh; 0x0611 | st2@ (57,0x38cc) park @0x0618
        DB      08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x061f
        DD      FAR PTR @Op1_4106$qnv    ; 0x0624 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07Eh, 006h, 000h  ; 0x0628
        DB      075h, 014h, 06Ah, 01Bh, 09Ah  ; 0x062d
        DD      FAR PTR @Op1_402a$qnv    ; 0x0632 EMITTED (m16tail) -> (1,0x402a)
        DB      083h, 0C4h, 002h, 089h, 056h  ; 0x0636
        DB 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 04fh, 066h, 0ffh, 076h, 012h, 066h, 0ffh; 0x063b
        DB 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h; 0x0649
        DB 0ffh, 076h, 006h                                                                  ; 0x0657
        CALL   FAR PTR @Op52_025c$qnv                                                        ; 0x065a st3@ (52,0x25c) EMITTED
        DB 083h, 0c4h, 014h, 0c4h, 05eh, 006h                                                ; 0x065f
        MOV     WORD PTR ES:[BX+2], SEG @Op53_08e7$qnv    ; 0x0665 EMITTED (s2b) -> (53,0x08e7) site 0x0669
        DB 026h, 0c7h, 007h, 0efh, 008h, 0c4h, 05eh, 006h, 08bh, 046h, 016h, 026h, 089h, 047h, 019h, 0ffh; 0x066b
        DB 076h, 008h, 0ffh, 076h, 006h, 090h, 00eh, 0e8h, 0aah, 000h, 083h, 0c4h, 004h, 066h; 0x067b
        DB 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h, 066h, 036h, 0ffh, 006h, 010h; 0x0689
        DB 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                  ; 0x0697
@Op53_06a2$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 033h, 0C0h, 09Ah  ; 0x06a2 | st2@ (57,0x38cc) park @0x06a3 | 0x06b0
        DD      FAR PTR @Op1_4106$qnv    ; 0x06af EMITTED (m16tail) -> (1,0x4106)
        DB      056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h  ; 0x06b3
        DB 083h, 07eh, 006h, 000h, 074h, 032h, 0c4h, 05eh, 006h                              ; 0x06be
        MOV     WORD PTR ES:[BX+2], SEG @Op53_08e7$qnv    ; 0x06c7 EMITTED (s2b) -> (53,0x08e7) site 0x06cb
        DB 026h, 0c7h, 007h, 0efh, 008h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h      ; 0x06cd
        CALL   FAR PTR @Op52_0325$qnv                                                        ; 0x06da st3@ (52,0x325) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x06df
        DB      006h, 09Ah  ; 0x06ed
        DD      FAR PTR @Op1_3f8a$qnv    ; 0x06ef EMITTED (m16tail) -> (1,0x3f8a)
        DB      083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh  ; 0x06f3

SEG53C  ENDS
        END
