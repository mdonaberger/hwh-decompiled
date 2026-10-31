; O7_0DA3.ASM - MAIN16.DLL ord-7 cell [0x0da3,0x0f37) (404 B of 6316; seg 7 gid 0x1030, the 4-fn chain [0x0da3..0x0f37) (0da3/0dcf/0e5e/0ea1)).
; Segment md5 481e9c5ec6e1e05b08a1bfacbe2032eb. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 13: st2 x4, st2+add x2, st3 x6, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG07C block in
; S27CUT-A.RSP as the wave-W2D group AFTER the W2A/W2B/W2C groups (all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ); LINK A ONLY; SEG27A.ASM's
; SEG07C stub byte retires (empty SEGDEF retained).
; BYTE SEGDEF (start 0x0da3 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-wave-w2d, org run 20261024-0025, lane WaveW2d.
; MINTS 004-st3-mint (fn=4, data=0, record-demand asserted):
;   @Op7_0da3$qnv@0x0da3, @Op7_0dcf$qnv@0x0dcf, @Op7_0e5e$qnv@0x0e5e
;   @Op7_0ea1$qnv@0x0ea1
; MINTS 092-mintall16 (fn=0, data=3; the 114-name carrier-vacate mint, iso-true):
;   @PoseDone7$qnv@0x0 (iso-true 0007:0da3)
;   @PoseSet7$qnvuslus@0x2c (iso-true 0007:0dcf)
;   @PoseGet7$qnv@0xbb (iso-true 0007:0e5e)


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op54_0e02$qnv:FAR

SEG07C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG07C

        PUBLIC  @Op7_0da3$qnv, @Op7_0dcf$qnv, @Op7_0e5e$qnv, @Op7_0ea1$qnv
        PUBLIC  @PoseDone7$qnv
        PUBLIC  @PoseSet7$qnvuslus
        PUBLIC  @PoseGet7$qnv

@Op7_0da3$qnv:
@PoseDone7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0da3 | st2@ (57,0x04e4) park @0x0da4
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0daf st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 01eh, 00ch; 0x0db4
        DB 04fh, 026h, 0ffh, 09fh, 0d4h, 004h, 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh     ; 0x0dc2
@Op7_0dcf$qnv:
@PoseSet7$qnvuslus:
        DB 0b8h                                                                             ; 0x0dcf
        DB 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h            ; 0x0dd0 | st2@ (57,0x04e4) park @0x0dd0
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ddc st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 056h, 066h, 0ffh, 076h, 00ch, 0c4h, 01eh, 00ch, 04fh, 026h; 0x0de1
        DB 0ffh, 09fh, 0bch, 004h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 089h, 057h, 006h; 0x0def
        DB 026h, 089h, 047h, 004h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 004h, 000h, 075h; 0x0dfd
        DB 037h, 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h, 068h, 000h, 000h, 068h; 0x0e0b | st2@ (7,0x0fe5) park @0x0e16
        DB 0ffh, 0ffh, 066h, 06ah, 000h, 066h, 0ffh, 076h, 00ch, 056h, 016h, 08dh, 046h, 0f6h; 0x0e19 | st5@ (7,0x0fe5) park @0x0e19
        DB 050h                                                                             ; 0x0e27
        CALL   FAR PTR @Op54_0e02$qnv                                                       ; 0x0e28 st3@ (54,0xe02) EMITTED
        DB 083h, 0c4h, 00ah, 08dh, 046h, 0f6h, 016h, 050h, 068h, 000h, 000h, 068h, 0b1h, 00fh; 0x0e2d | st2@ (7,0x0fb1) park @0x0e36
        CALL   FAR PTR @Op55_18c9$qnv                                                        ; 0x0e3b st3@ (55,0x18c9) EMITTED
        DB 083h, 0c4h, 01ah, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 066h, 026h, 08bh, 007h; 0x0e40
        DB 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh; 0x0e4e
        DB 04dh, 0cbh                                                                       ; 0x0e5c
@Op7_0e5e$qnv:
@PoseGet7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0e5e | st2@ (57,0x04e4) park @0x0e5f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0e6a st3@ (1,0x4106) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 00ch, 026h, 08bh, 077h, 00ah, 026h, 083h; 0x0e6f
        DB 047h, 00ah, 002h, 08eh, 0c0h, 026h, 08bh, 00ch, 08bh, 0c1h, 025h, 0ffh, 000h, 0c1h; 0x0e7d
        DB 0e0h, 008h, 08bh, 0d1h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 08bh; 0x0e8b
        DB 0c8h, 08bh, 0c1h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0e99
@Op7_0ea1$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0ea1 | st2@ (57,0x04e4) park @0x0ea2
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h                                          ; 0x0ea7
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0eae st3@ (1,0x4106) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h, 0fah, 0c4h, 05eh; 0x0eb3
        DB 0fah, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 006h, 026h, 083h; 0x0ec1
        DB 047h, 00ah, 002h, 0c4h, 05eh, 006h, 026h, 083h, 047h, 00ah, 002h, 066h, 08bh, 046h; 0x0ecf
        DB 0f6h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h; 0x0edd
        DB 0f6h, 066h, 0c1h, 0eah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h; 0x0eeb
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0f6h, 066h, 0c1h, 0eah, 010h, 066h; 0x0ef9
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h; 0x0f07
        DB 08bh, 056h, 0f6h, 066h, 0c1h, 0eah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h; 0x0f15
        DB 066h, 00bh, 0c2h, 066h, 089h, 046h, 0f6h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh; 0x0f23
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh                                                ; 0x0f31

SEG07C  ENDS
        END
