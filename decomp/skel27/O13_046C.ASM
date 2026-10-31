; O13_046C.ASM - MAIN16.DLL ord-13 cell [0x046c,0x06aa) (574 B of 7355; seg 13 gid 0x1060, the 4-fn chain [0x046c..0x060c) (046c/04f1/0563/05f0) + run [0x060c,0x06aa)).
; Segment md5 60b82c4f479b3c06838d8dfae787a4b1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 20: st2 x4, st3 x13, st5 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG13C block in
; S27CUT-A.RSP as the wave-W3C group AFTER the wave-W3B group (uniform cost-rank
; order; both after the W3A/W2 groups - all between the wave-W1B block at
; O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's SEG13C stub
; byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x046c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-ord48-w3a, org run 20261024-0207, lane Ord48W3a.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op13_04f1$qnv@0x04f1, @Op13_0563$qnv@0x0563, @Op13_0618$qnv@0x0618


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op13_00c8$qnv:FAR

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG13C

        PUBLIC  @Op13_04f1$qnv, @Op13_0563$qnv, @Op13_0618$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h      ; 0x046c | st2@ (57,0x0794) park @0x046d
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0479 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 075h, 062h, 0ffh, 076h, 008h, 0ffh; 0x047e
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h; 0x048c | st3@ (12,0x1b6f) park @0x048f
        DB 080h, 07fh, 008h, 000h, 074h, 04ah, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 014h, 000h; 0x049a
        DB 074h, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00eh, 0ebh, 007h, 0c4h, 05eh, 006h; 0x04a8
        DB 026h, 08bh, 047h, 010h, 089h, 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h; 0x04b6
        DB 00ah, 066h, 089h, 046h, 0f8h, 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h; 0x04c4
        DB 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h; 0x04d2
        DB 0c4h, 006h, 0c4h, 05eh, 0f8h, 026h, 0c6h, 047h, 00eh, 000h, 08dh, 066h, 0feh, 01fh; 0x04e0
        DB 05dh, 04dh, 0cbh                                                                 ; 0x04ee
@Op13_04f1$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h                 ; 0x04f1 | st2@ (57,0x0794) park @0x04f2
        DB 006h, 000h                                                                        ; 0x04fc
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x04fe st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 074h, 04fh, 0ffh, 076h, 008h, 0ffh; 0x0503
        DB 076h, 006h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h; 0x0511 | st3@ (12,0x1bb9) park @0x0514
        DB 080h, 07fh, 008h, 000h, 074h, 037h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 012h, 089h; 0x051f
        DB 046h, 0fch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f8h; 0x052d
        DB 0ffh, 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h; 0x053b
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f8h; 0x0549
        DB 026h, 0c6h, 047h, 00eh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh           ; 0x0557
@Op13_0563$qnv:
        DB 0b8h, 0ffh                                                                       ; 0x0563 | st2@ (57,0x0794) park @0x0564
        DB 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h, 000h                  ; 0x0565
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0570 st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 014h, 03ah, 046h, 00ah, 074h, 068h, 0c4h, 05eh; 0x0575
        DB 006h, 08ah, 046h, 00ah, 026h, 088h, 047h, 014h, 0c4h, 05eh, 006h, 026h, 080h, 07fh; 0x0583
        DB 008h, 000h, 074h, 054h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 009h, 000h, 074h, 04ah; 0x0591
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 014h, 000h, 074h, 009h, 0c4h, 05eh, 006h, 026h; 0x059f
        DB 08bh, 047h, 00eh, 0ebh, 007h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 010h, 089h, 046h; 0x05ad
        DB 0fch, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0f8h, 0ffh; 0x05bb
        DB 076h, 0fch, 0c4h, 05eh, 0f8h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h; 0x05c9
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 034h, 083h, 0c4h, 006h, 0c4h, 05eh, 0f8h, 026h; 0x05d7
        DB 0c6h, 047h, 00eh, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh; 0x05e5 | st2@ (57,0x0794) park @0x05f1
        DB 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                              ; 0x05f3
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x05fc st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 08ah, 047h, 014h, 01fh, 05dh, 04dh, 0cbh                 ; 0x0601
; MINTS TQ2Ledger16 (readout 027): @Op13_060c$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op13_060c$qnv
@Op13_060c$qnv:
        DD     FAR PTR @Op13_0618$qnv                                                       ; 0x060c st3@ (13,0x618) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x0610
        DD     FAR PTR @Op13_00c8$qnv                                                       ; 0x0614 st3@ (13,0xc8) EMITTED
@Op13_0618$qnv:
        DB 015h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h; 0x0618
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h; 0x0626
        DB 003h, 000h                                                                       ; 0x0634
        DD     FAR PTR @Op13_00c8$qnv                                                       ; 0x0636 st3@ (13,0xc8) EMITTED
        DB 005h, 000h, 046h, 000h, 041h, 06eh, 069h, 06dh, 061h, 074h, 069h, 06fh, 06eh, 042h; 0x063a
        DB 075h, 074h, 074h, 06fh, 06eh, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h; 0x0648 | st3@ (12,0x1c0f) park @0x064e
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0656 | st3@ (4,0x2908) park @0x0662
        DB 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0664 | st3@ (4,0x294a) park @0x0670
        DB 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh; 0x0672 | st3@ (4,0x294a) park @0x067e
        DB 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x0680
        DB 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h; 0x068e | st5@ (13,0x0662) park @0x0698
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh; 0x069c | st5@ (13,0x067e) park @0x06a8; st5@ (13,0x0670) park @0x06a0

SEG13C  ENDS
        END
